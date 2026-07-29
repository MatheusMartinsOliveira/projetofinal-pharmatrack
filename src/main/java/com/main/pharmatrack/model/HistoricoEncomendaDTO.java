/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.model;

import java.time.LocalDateTime;

/**
 *
 * @author farma
 */
public class HistoricoEncomendaDTO {
    private Integer id;
    private String status;
    private LocalDateTime data;
    private String local;
    private EncomendaDTO encomenda;

    public HistoricoEncomendaDTO() {
    }

    public HistoricoEncomendaDTO(Integer id, String status, LocalDateTime data, String local, EncomendaDTO encomenda) {
        this.id = id;
        this.status = status;
        this.data = data;
        this.local = local;
        this.encomenda = encomenda;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public LocalDateTime getData() {
        return data;
    }

    public void setData(LocalDateTime data) {
        this.data = data;
    }

    public String getLocal() {
        return local;
    }

    public void setLocal(String local) {
        this.local = local;
    }

    public EncomendaDTO getEncomenda() {
        return encomenda;
    }

    public void setEncomenda(EncomendaDTO encomenda) {
        this.encomenda = encomenda;
    }

    
}
