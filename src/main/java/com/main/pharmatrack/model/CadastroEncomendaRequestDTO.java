/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.model;

/**
 *
 * @author farma
 */
public class CadastroEncomendaRequestDTO {
    private String emailCliente;
    private String nomeMedicamento;
    private Integer quantidade;

    public CadastroEncomendaRequestDTO() {
    }

    public CadastroEncomendaRequestDTO(String emailCliente, String nomeMedicamento, Integer quantidade) {
        this.emailCliente = emailCliente;
        this.nomeMedicamento = nomeMedicamento;
        this.quantidade = quantidade;
    }

    public String getEmailCliente() {
        return emailCliente;
    }

    public void setEmailCliente(String emailCliente) {
        this.emailCliente = emailCliente;
    }

    public String getNomeMedicamento() {
        return nomeMedicamento;
    }

    public void setNomeMedicamento(String nomeMedicamento) {
        this.nomeMedicamento = nomeMedicamento;
    }

    public Integer getQuantidade() {
        return quantidade;
    }

    public void setQuantidade(Integer quantidade) {
        this.quantidade = quantidade;
    }

    
}
