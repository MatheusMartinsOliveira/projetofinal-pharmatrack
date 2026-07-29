/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.util;

import java.util.Random;

/**
 *
 * @author farma
 */
public class GeradorDeRastreioUtil {
    public static String gerarCodigo() {
        StringBuilder codigo = new StringBuilder();
        Random random = new Random();
        String caracteresValidos = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        
        for(int i = 0; i < 10; i++) {
            int indiceSorteado = random.nextInt(caracteresValidos.length());
            char caractereSorteado = caracteresValidos.charAt(indiceSorteado);
            codigo.append(caractereSorteado);
        } 
        String codigoPronto = codigo.toString();
        return codigoPronto;
    }
}
