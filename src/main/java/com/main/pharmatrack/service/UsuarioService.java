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

    @Autowired
    UsuarioRepository repo;
    @Autowired
    TokenService tokenService;

    public void cadastrarUsuario(UsuarioDTO user) {
        String mensagem = "";
        if (user.getNome().equals("")) {
            mensagem = "Erro: Campo nome não pode ser vazio!";
        }
        if (user.getEmail().equals("")) {
            mensagem = "Erro: Campo email não pode ser vazio!";
        }
        if (user.getSenha().equals("")) {
            mensagem = "Erro: Campo senha não pode ser vazio!";
        }
        if (user.getRole() == null || user.getRole().isEmpty()) {
            user.setRole("Cliente");
        }
        if (!mensagem.equals("")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), mensagem);
        }
        repo.cadastrarUsuario(user);
    }

    public String login(UserRequestDTO user) {
        String mensagem = "";
        if (user.getEmail() == null || user.getEmail().isEmpty()) {
            mensagem = "Erro: Campo email vazio!";
        }
        if (user.getSenha() == null || user.getSenha().isEmpty()) {
            mensagem = "Erro: Campo senha vazio!";
        }

        if (!mensagem.equals("")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), mensagem);
        }
        UsuarioDTO dadosLogado = repo.login(user.getEmail(), user.getSenha());
        if (dadosLogado == null) {
            throw new ResponseStatusException(
                    HttpStatusCode.valueOf(401),
                    "Email ou senha inválidos"
            );
        }
        return tokenService.gerarToken(dadosLogado);
    }
}
