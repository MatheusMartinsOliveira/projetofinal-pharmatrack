/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.service;

import com.main.pharmatrack.model.EmailRequestDTO;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;

/**
 *
 * @author farma
 */
@Service
public class EmailService {
    @Value("${resend.api.key}")
    private String resendApiKey;
    
    private final RestClient restClient;
    
    public EmailService() {
        this.restClient = RestClient.builder()
                .baseUrl("https://api.resend.com")
                .build();
    }
    
    public void enviarEmail(String destinatario, String codigoRastreio) {
        EmailRequestDTO email = new EmailRequestDTO();
        email.setFrom("onboarding@resend.dev");
        email.setTo(destinatario);
        email.setSubject("Seu pedido foi registrado com sucesso!");
        email.setHtml("<p>Seu código de rastreio é: " + codigoRastreio + "</p>");
        restClient.post()
                .uri("/emails")
                .header("Authorization", "Bearer " + resendApiKey)
                .body(email)
                .retrieve()
                .body(String.class);
    }
    public void enviarEmailPin(String destinatario, String codigoPin) {
        EmailRequestDTO email = new EmailRequestDTO();
        email.setFrom("onboarding@resend.dev");
        email.setTo(destinatario);
        email.setSubject("Seu pedido está chegando!");
        email.setHtml("<p>Seu código PIN de confirmação de entrega é: " + codigoPin + "</p>");
        restClient.post()
                .uri("/emails")
                .header("Authorization", "Bearer " + resendApiKey)
                .body(email)
                .retrieve()
                .body(String.class);
    }
}
