/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.repository;

import com.main.pharmatrack.model.HistoricoEncomendaDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.sql.Date;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.http.HttpStatusCode;
import org.springframework.stereotype.Repository;
import org.springframework.web.server.ResponseStatusException;

/**
 *
 * @author farma
 */
@Repository
public class HistoricoEncomendaRepository {

    public List<HistoricoEncomendaDTO> buscarPorEncomenda(Integer idEncomenda) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_historico_encomenda where encomenda_id = ? order by data desc");) {
            stmt.setInt(1, idEncomenda);
            List<HistoricoEncomendaDTO> lista = new ArrayList<>();
            try (ResultSet rs = stmt.executeQuery();) {

                while (rs.next()) {
                    HistoricoEncomendaDTO historico = new HistoricoEncomendaDTO();
                    historico.setId(rs.getInt("id"));
                    historico.setStatus(rs.getString("status"));
                    historico.setData(rs.getTimestamp("data").toLocalDateTime());
                    historico.setLocal(rs.getString("local"));
                    lista.add(historico);
                }
                return lista;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public void cadastrarHistorico(Integer idEncomenda, String status, String local) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("insert into tb_historico_encomenda (status, data, local, encomenda_id) VALUES (?, ?, ?, ?)");) {
            LocalDateTime data = LocalDateTime.now();
            stmt.setString(1, status);
            stmt.setTimestamp(2, Timestamp.valueOf(data));
            stmt.setString(3, local);
            stmt.setInt(4, idEncomenda);
            int linhasAfetadas = stmt.executeUpdate();
            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro ao cadastrar o histórico, tente novamente!");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
