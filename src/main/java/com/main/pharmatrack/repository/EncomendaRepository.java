/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.repository;

import com.main.pharmatrack.model.EncomendaDTO;
import com.main.pharmatrack.util.GeradorDeCodigosUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import org.springframework.http.HttpStatusCode;
import org.springframework.stereotype.Repository;
import org.springframework.web.server.ResponseStatusException;

/**
 *
 * @author farma
 */
@Repository
public class EncomendaRepository {

    public EncomendaDTO buscarPeloCodigo(String codigoRastreio) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_encomenda where codigo_rastreio = ?");) {
            stmt.setString(1, codigoRastreio);
            try (ResultSet rs = stmt.executeQuery();) {
                if (rs.next()) {
                    EncomendaDTO encomenda = new EncomendaDTO();
                    encomenda.setId(rs.getInt("id"));
                    encomenda.setCodigoRastreio(rs.getString("codigo_rastreio"));
                    encomenda.setStatus(rs.getString("status"));
                    encomenda.setCodigoPin(rs.getString("codigo_pin"));
                    encomenda.setTentativasPin(rs.getInt("tentativas_pin"));
                    encomenda.setEmailCliente(rs.getString("email_cliente"));
                    encomenda.setIdEntregador((Integer) rs.getObject("entregador_id"));
                    return encomenda;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
        throw new ResponseStatusException(HttpStatusCode.valueOf(404), "Encomenda inválida!!");
    }

    public EncomendaDTO buscarPeloId(Integer idEncomenda) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_encomenda where id = ?");) {
            stmt.setInt(1, idEncomenda);
            try (ResultSet rs = stmt.executeQuery();) {
                if (rs.next()) {
                    EncomendaDTO encomenda = new EncomendaDTO();
                    encomenda.setId(rs.getInt("id"));
                    encomenda.setCodigoRastreio(rs.getString("codigo_rastreio"));
                    encomenda.setStatus(rs.getString("status"));
                    encomenda.setCodigoPin(rs.getString("codigo_pin"));
                    encomenda.setTentativasPin(rs.getInt("tentativas_pin"));
                    encomenda.setEmailCliente(rs.getString("email_cliente"));
                    encomenda.setIdEntregador((Integer) rs.getObject("entregador_id"));
                    return encomenda;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
        throw new ResponseStatusException(HttpStatusCode.valueOf(404), "Encomenda inválida!!");
    }

    public EncomendaDTO cadastrarEncomenda(String emailCliente) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("insert into tb_encomenda (codigo_rastreio, email_cliente) values (?, ?) ", Statement.RETURN_GENERATED_KEYS);) {
            String codigoRastreio = GeradorDeCodigosUtil.gerarCodigo();
            stmt.setString(1, codigoRastreio);
            stmt.setString(2, emailCliente);

            int linhasAfetadas = stmt.executeUpdate();

            ResultSet rs = stmt.getGeneratedKeys();

            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro: Encomenda não cadastrada, tente novamente!");
            }

            if (rs.next()) {
                EncomendaDTO encomenda = new EncomendaDTO();
                encomenda.setId(rs.getInt(1));
                encomenda.setCodigoRastreio(codigoRastreio);
                encomenda.setEmailCliente(emailCliente);
                return encomenda;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<EncomendaDTO> buscarSemEntregador() {
        List<EncomendaDTO> lista = new ArrayList();
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_encomenda where entregador_id is null");) {
            try (ResultSet rs = stmt.executeQuery();) {
                while (rs.next()) {
                    EncomendaDTO encomenda = new EncomendaDTO();
                    encomenda.setId(rs.getInt("id"));
                    encomenda.setCodigoRastreio(rs.getString("codigo_rastreio"));
                    encomenda.setStatus(rs.getString("status"));
                    encomenda.setCodigoPin(rs.getString("codigo_pin"));
                    encomenda.setTentativasPin(rs.getInt("tentativas_pin"));
                    encomenda.setEmailCliente(rs.getString("email_cliente"));
                    encomenda.setIdEntregador((Integer) rs.getObject("entregador_id"));
                    lista.add(encomenda);
                }
                return lista;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public EncomendaDTO atribuirEntregador(Integer idEncomenda, Integer idEntregador) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("update tb_encomenda set entregador_id = ? where id = ?")) {
            stmt.setInt(1, idEntregador);
            stmt.setInt(2, idEncomenda);
            int linhasAfetadas = stmt.executeUpdate();
            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro ao alterar o dado, tente novamente!");
            }
            EncomendaDTO encomendaAtualizada = buscarPeloId(idEncomenda);
            return encomendaAtualizada;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public void deletarEncomenda(Integer idEncomenda) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("delete from tb_encomenda where id = ?");) {
            stmt.setInt(1, idEncomenda);
            int linhasAfetadas = stmt.executeUpdate();
            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro ao deletar a encomenda, tente novamente!");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<EncomendaDTO> buscarEncomendasPorEntregador(Integer idEntregador) {
        List<EncomendaDTO> lista = new ArrayList();
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_encomenda where entregador_id = ?");) {
            stmt.setInt(1, idEntregador);
            try (ResultSet rs = stmt.executeQuery();) {
                while (rs.next()) {
                    EncomendaDTO encomenda = new EncomendaDTO();
                    encomenda.setId(rs.getInt("id"));
                    encomenda.setCodigoRastreio(rs.getString("codigo_rastreio"));
                    encomenda.setStatus(rs.getString("status"));
                    encomenda.setCodigoPin(rs.getString("codigo_pin"));
                    encomenda.setTentativasPin(rs.getInt("tentativas_pin"));
                    encomenda.setEmailCliente(rs.getString("email_cliente"));
                    encomenda.setIdEntregador((Integer) rs.getObject("entregador_id"));
                    lista.add(encomenda);
                }
                return lista;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public EncomendaDTO atualizarStatusDaEncomenda(Integer idEncomenda, String novoStatus) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("update tb_encomenda set status = ? where id = ?");) {
            stmt.setString(1, novoStatus);
            stmt.setInt(2, idEncomenda);
            int linhasAfetadas = stmt.executeUpdate();
            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro ao alterar o dado, tente novamente!");
            }
            EncomendaDTO encomendaAtualizada = buscarPeloId(idEncomenda);
            return encomendaAtualizada;

        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public void salvarPin(Integer idEncomenda, String pin) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("update tb_encomenda set codigo_pin = ? where id = ?");) {
            stmt.setString(1, pin);
            stmt.setInt(2, idEncomenda);
            int linhasAfetadas = stmt.executeUpdate();
            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro ao alterar o dado, tente novamente!");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public EncomendaDTO incrementarTentativasPin(Integer idEncomenda) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("update tb_encomenda set tentativas_pin = tentativas_pin + 1 where id = ?");) {
            stmt.setInt(1, idEncomenda);
            int linhasAfetadas = stmt.executeUpdate();
            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro ao alterar o dado, tente novamente!");
            }
            
            EncomendaDTO encomendaAtualizada = buscarPeloId(idEncomenda);
            return encomendaAtualizada;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
    public List<EncomendaDTO> buscarTodas() {
        List<EncomendaDTO> lista = new ArrayList();
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_encomenda");) {
            try (ResultSet rs = stmt.executeQuery();) {
                while (rs.next()) {
                    EncomendaDTO encomenda = new EncomendaDTO();
                    encomenda.setId(rs.getInt("id"));
                    encomenda.setCodigoRastreio(rs.getString("codigo_rastreio"));
                    encomenda.setStatus(rs.getString("status"));
                    encomenda.setCodigoPin(rs.getString("codigo_pin"));
                    encomenda.setTentativasPin(rs.getInt("tentativas_pin"));
                    encomenda.setEmailCliente(rs.getString("email_cliente"));
                    encomenda.setIdEntregador((Integer) rs.getObject("entregador_id"));
                    lista.add(encomenda);
                }
                return lista;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
}
