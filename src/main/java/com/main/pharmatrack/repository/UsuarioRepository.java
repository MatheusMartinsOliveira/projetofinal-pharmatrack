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


/**
 *
 * @author farma
 */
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
    
    public UserRequestDTO login(String email, String senha) {
        UserRequestDTO credenciais = new UserRequestDTO();
        
        try {
            Connection conn = Conexao.conectar();
            PreparedStatement stmt = null;
            ResultSet rs = null;
            
            stmt = conn.prepareStatement("select * from tb_usuario where email = ? and senha = ?");
            stmt.setString(1, email);
            stmt.setString(2, senha);
            stmt.executeQuery();
        } catch(SQLException e){
            e.printStackTrace();
        } return credenciais;
    }
    
}
