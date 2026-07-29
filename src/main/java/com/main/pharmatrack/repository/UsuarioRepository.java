/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package com.main.pharmatrack.repository;

import com.main.pharmatrack.model.UsuarioDTO;
import com.main.pharmatrack.util.SenhaUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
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
public class UsuarioRepository {

    public void cadastrarUsuario(UsuarioDTO usuario) {
        try {
            Connection conn = Conexao.conectar();
            PreparedStatement stmt = null;
            String senhaHasheada = SenhaUtil.gerarHash(usuario.getSenha());

            stmt = conn.prepareStatement("insert into tb_usuario (nome, email, senha, role) values (?, ?, ?, ?)");
            stmt.setString(1, usuario.getNome());
            stmt.setString(2, usuario.getEmail());
            stmt.setString(3, senhaHasheada);
            stmt.setString(4, usuario.getRole());

            stmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public UsuarioDTO login(String email, String senha) {
        try {
            Connection conn = Conexao.conectar();
            PreparedStatement stmt = null;
            stmt = conn.prepareStatement("select * from tb_usuario where email = ?");

            stmt.setString(1, email);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String hashBanco = rs.getString("senha");
                if (SenhaUtil.verificarSenha(senha, hashBanco)) {
                    UsuarioDTO user = new UsuarioDTO();
                    user.setId(rs.getInt("id"));
                    user.setEmail(rs.getString("email"));
                    user.setNome(rs.getString("nome"));
                    user.setRole(rs.getString("role"));
                    return user;
                } else {
                    throw new ResponseStatusException(HttpStatusCode.valueOf(401), "Email ou senha incorretos!");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
        throw new ResponseStatusException(HttpStatusCode.valueOf(401), "Email ou senha incorretos!");
    }
    
    public UsuarioDTO buscarPeloId(Integer idUsuario) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_usuario where id = ?");) {
            stmt.setInt(1, idUsuario);
            try (ResultSet rs = stmt.executeQuery();) {
                if (rs.next()) {
                    UsuarioDTO user = new UsuarioDTO();
                    user.setId(rs.getInt("id"));
                    user.setNome(rs.getString("nome"));
                    user.setEmail(rs.getString("email"));
                    user.setSenha(rs.getString("senha"));
                    user.setRole(rs.getString("role"));
                    return user;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
        throw new ResponseStatusException(HttpStatusCode.valueOf(404), "Usuário não encontrado!");
    }
    
    public List<UsuarioDTO> buscarEntregador() {
        List<UsuarioDTO> lista = new ArrayList();
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_usuario where role = ?");) {
            stmt.setString(1, "ENTREGADOR");
            try (ResultSet rs = stmt.executeQuery();) {
                while (rs.next()) {
                    UsuarioDTO user = new UsuarioDTO();
                    user.setId(rs.getInt("id"));
                    user.setNome(rs.getString("nome"));
                    user.setEmail(rs.getString("email"));
                    user.setSenha(rs.getString("senha"));
                    user.setRole(rs.getString("role"));
                    lista.add(user);
                }
                return lista;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
}
