/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.model;

/**
 *
 * @author farma
 */
public class EncomendaDTO {
    private Integer id;
    private String codigoRastreio;
    private String status;
    private String codigoPin;
    private Integer tentativasPin;
    private String emailCliente;
    private Integer idEntregador;

    public EncomendaDTO() {
    }

    public EncomendaDTO(Integer id, String codigoRastreio, String status, String codigoPin, Integer tentativasPin, String emailCliente, Integer idEntregador) {
        this.id = id;
        this.codigoRastreio = codigoRastreio;
        this.status = status;
        this.codigoPin = codigoPin;
        this.tentativasPin = tentativasPin;
        this.emailCliente = emailCliente;
        this.idEntregador = idEntregador;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getCodigoRastreio() {
        return codigoRastreio;
    }

    public void setCodigoRastreio(String codigoRastreio) {
        this.codigoRastreio = codigoRastreio;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getCodigoPin() {
        return codigoPin;
    }

    public void setCodigoPin(String codigoPin) {
        this.codigoPin = codigoPin;
    }

    public Integer getTentativasPin() {
        return tentativasPin;
    }

    public void setTentativasPin(Integer tentativasPin) {
        this.tentativasPin = tentativasPin;
    }

    public String getEmailCliente() {
        return emailCliente;
    }

    public void setEmailCliente(String emailCliente) {
        this.emailCliente = emailCliente;
    }

    public Integer getIdEntregador() {
        return idEntregador;
    }

    public void setIdEntregador(Integer idEntregador) {
        this.idEntregador = idEntregador;
    }
    
    
}
