/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.model;

/**
 *
 * @author farma
 */
public class AtualizarStatusRequestDTO {
    private Integer idEncomenda;
    private String novoStatus;
    private String local;
    private Integer idEntregador;
    private String codigoPin;
    
    public AtualizarStatusRequestDTO() {
    }

    public AtualizarStatusRequestDTO(Integer idEncomenda, String novoStatus, String local, Integer idEntregador, String codigoPin) {
        this.idEncomenda = idEncomenda;
        this.novoStatus = novoStatus;
        this.local = local;
        this.idEntregador = idEntregador;
        this.codigoPin = codigoPin;
    }

    public Integer getIdEncomenda() {
        return idEncomenda;
    }

    public void setIdEncomenda(Integer idEncomenda) {
        this.idEncomenda = idEncomenda;
    }

    public String getNovoStatus() {
        return novoStatus;
    }

    public void setNovoStatus(String novoStatus) {
        this.novoStatus = novoStatus;
    }

    public String getLocal() {
        return local;
    }

    public void setLocal(String local) {
        this.local = local;
    }

    public Integer getIdEntregador() {
        return idEntregador;
    }

    public void setIdEntregador(Integer idEntregador) {
        this.idEntregador = idEntregador;
    }

    public String getCodigoPin() {
        return codigoPin;
    }

    public void setCodigoPin(String codigoPin) {
        this.codigoPin = codigoPin;
    }
    
    
}
