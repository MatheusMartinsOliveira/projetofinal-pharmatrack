/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.model;

import java.util.List;

/**
 *
 * @author farma
 */
public class RastreioResponseDTO {
    private EncomendaDTO encomenda;
    private List<HistoricoEncomendaDTO> historico;

    public RastreioResponseDTO() {
    }

    public RastreioResponseDTO(EncomendaDTO encomenda, List<HistoricoEncomendaDTO> historico) {
        this.encomenda = encomenda;
        this.historico = historico;
    }

    public EncomendaDTO getEncomenda() {
        return encomenda;
    }

    public void setEncomenda(EncomendaDTO encomenda) {
        this.encomenda = encomenda;
    }

    public List<HistoricoEncomendaDTO> getHistorico() {
        return historico;
    }

    public void setHistorico(List<HistoricoEncomendaDTO> historico) {
        this.historico = historico;
    }
    
    
}
