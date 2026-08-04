/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.service;

import com.main.pharmatrack.model.MedicamentoDTO;
import com.main.pharmatrack.repository.MedicamentoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author farma
 */
@Service
public class MedicamentoService {
    @Autowired
    private MedicamentoRepository medicamentoRepository;
    
    public MedicamentoDTO cadastrarMedicamento(Integer idEncomenda, String nome, Integer quantidade) {
        return medicamentoRepository.cadastrarMedicamento(nome, quantidade, idEncomenda);
    }
    public MedicamentoDTO buscarPorEncomenda(Integer idEncomenda) {
        return medicamentoRepository.buscarPorEncomenda(idEncomenda);
    }
}
