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
public class GeradorDeCodigosUtil {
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
    public static String gerarIdentificadorDaEncomenda(Integer idEncomenda) {
        StringBuilder codigo = new StringBuilder();
        Random random = new Random(idEncomenda);
        String caracteresValidos = "0123456789";
        codigo.append("#");
        for(int i = 0; i < 9; i++) {
            int indiceSorteado = random.nextInt(caracteresValidos.length());
            char caractereSorteado = caracteresValidos.charAt(indiceSorteado);
            codigo.append(caractereSorteado);
        }
        String codigoPronto = codigo.toString();
        return codigoPronto;
    }
    public static String gerarCodigoPin() {
        StringBuilder codigo = new StringBuilder();
        Random random = new Random();
        String caracteresValidos = "0123456789";
        
        for(int i = 0; i < 6; i++) {
            int indiceSorteado = random.nextInt(caracteresValidos.length());
            char caractereSorteado = caracteresValidos.charAt(indiceSorteado);
            codigo.append(caractereSorteado);
        } 
        String codigoPronto = codigo.toString();
        return codigoPronto;
    }
}
