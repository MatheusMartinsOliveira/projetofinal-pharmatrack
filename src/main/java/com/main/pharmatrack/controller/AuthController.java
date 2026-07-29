/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.controller;

import com.main.pharmatrack.model.UserRequestDTO;
import com.main.pharmatrack.model.UserResponseDTO;
import com.main.pharmatrack.model.UsuarioDTO;
import com.main.pharmatrack.service.UsuarioService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;


/**
 *
 * @author farma
 */
@RestController
@RequestMapping("/api/autenticar")
public class AuthController {

    @Autowired
    private UsuarioService service;

    @PostMapping("/registro")
    public String registrar(@RequestBody UsuarioDTO user) {
        service.cadastrarUsuario(user);
        return "redirect:/login";
    }

    @PostMapping("/login")
    public UserResponseDTO login(@RequestBody UserRequestDTO user) {
        return service.login(user);
    }
    
    @GetMapping("/entregadores")
    public List<UsuarioDTO> buscarEntregador() {
        return service.buscarEntregador();
    }
}