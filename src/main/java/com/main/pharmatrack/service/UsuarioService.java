/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.service;

import com.main.pharmatrack.model.UserRequestDTO;
import com.main.pharmatrack.model.UsuarioDTO;
import com.main.pharmatrack.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatusCode;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

/**
 *
 * @author farma
 */
@Service
public class UsuarioService {
    
    @Autowired UsuarioRepository repo;
    
    public void cadastrarUsuario(UsuarioDTO user) {
        if(user.getNome().equals("")){
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Erro: Campo nome não pode ser vazio!");
        }
        if(user.getEmail().equals("")){
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Erro: Campo email não pode ser vazio!");
        }
        if(user.getSenha().equals("")){
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Erro: Campo senha não pode ser vazio!");
        }
        
        repo.cadastrarUsuario(user);
    }
    
    public void login(UserRequestDTO user) {
        if(user.getEmail().isEmpty()) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Erro: Campo email vazio!");
        }
        if (user.getSenha().isEmpty()) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Erro: Campo senha vazio!");
        }
        repo.login(user.getEmail(), user.getSenha());
        
    }
}
