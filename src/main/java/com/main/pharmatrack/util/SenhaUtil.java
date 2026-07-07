/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.util;

import org.mindrot.jbcrypt.BCrypt;

/**
 *
 * @author farma
 */
public class SenhaUtil {
    public static String gerarHash(String senha) {
        String salt = BCrypt.gensalt();
        String hash = BCrypt.hashpw(senha, salt);
        return hash;
    }
    
    public static boolean verificarSenha(String senha, String hash) {
        boolean valido = BCrypt.checkpw(senha, hash);
        return valido;
    }
}
