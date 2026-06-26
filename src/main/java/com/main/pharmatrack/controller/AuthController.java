/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.controller;

import com.main.pharmatrack.model.UserRequestDTO;
import com.main.pharmatrack.model.UsuarioDTO;
import com.main.pharmatrack.service.UsuarioService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

/**
 *
 * @author farma
 */
@RestController
public class AuthController {
    @Autowired UsuarioService service;
    
    @PostMapping("/registrar")
    public String registrar(@RequestBody UsuarioDTO user) {
        service.cadastrarUsuario(user);
        return "Usuário cadastrado com sucesso!";
    }
    @PostMapping("/")
    public String login(@RequestBody UserRequestDTO user) {
        service.login(user);
        return "Usuario logado!";
    }
    
}
