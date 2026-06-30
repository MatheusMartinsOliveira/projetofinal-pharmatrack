/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package com.main.pharmatrack.repository;

import com.main.pharmatrack.model.Conexao;
import com.main.pharmatrack.model.UserRequestDTO;
import com.main.pharmatrack.model.UsuarioDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import org.springframework.stereotype.Repository;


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
            
            stmt = conn.prepareStatement("insert into tb_usuario (nome, email, senha, role) values (?, ?, ?, ?)");
            stmt.setString(1, usuario.getNome());
            stmt.setString(2, usuario.getEmail());
            stmt.setString(3, usuario.getSenha());
            stmt.setString(4, usuario.getRole());
            
            stmt.executeUpdate();
            
        } catch(SQLException e) {
            e.printStackTrace();
        }
    }

        public UsuarioDTO login(String email, String senha) {
        UsuarioDTO user = new UsuarioDTO();
        try {
            Connection conn = Conexao.conectar();
            PreparedStatement stmt = null;
            ResultSet rs = null;
            
            stmt = conn.prepareStatement("select * from usuario where usuarios.email = ? and usuarios.senha = ?");
            stmt.setString(1, email);
            stmt.setString(2, senha);

            rs = stmt.executeQuery();
            if(rs.next()) {
                user.setId(rs.getInt("id"));
                user.setEmail(rs.getString("email"));
                user.setNome(rs.getString("nome"));
                user.setRole(rs.getString("role"));
            }
        } catch(SQLException e) {
            e.printStackTrace();
    } return user; 
}
    
}
