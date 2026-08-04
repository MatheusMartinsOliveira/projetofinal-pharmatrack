/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.controller;

import com.main.pharmatrack.model.AtribuirEntregadorRequestDTO;
import com.main.pharmatrack.model.AtualizarStatusRequestDTO;
import com.main.pharmatrack.model.CadastroEncomendaRequestDTO;
import com.main.pharmatrack.model.EncomendaDTO;
import com.main.pharmatrack.model.MedicamentoDTO;
import com.main.pharmatrack.model.RastreioResponseDTO;
import com.main.pharmatrack.service.EncomendaService;
import com.main.pharmatrack.service.MedicamentoService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 *
 * @author farma
 */
@RestController
@RequestMapping("/api/encomenda")
public class EncomendaController {

    @Autowired
    private EncomendaService encomendaService;
    
    @Autowired
    private MedicamentoService medicamentoService;
    
    @GetMapping("/rastreio")
    public RastreioResponseDTO rastreio(@RequestParam("codigo") String codigoRastreio) {
        return encomendaService.rastrear(codigoRastreio);
    }

    @PostMapping("/cadastrar") 
    public EncomendaDTO cadastro(@RequestBody CadastroEncomendaRequestDTO encomenda, Integer idEncomenda, String nomeMedicamento, Integer quantidade){
        EncomendaDTO novaEncomenda = encomendaService.cadastrarEncomenda(encomenda.getEmailCliente(), encomenda.getNomeMedicamento(), encomenda.getQuantidade());
        return novaEncomenda;
    }
    
    @GetMapping("/pendentes")
    public List<EncomendaDTO> buscarSemEntregador() {
        return encomendaService.buscarSemEntregador();
    }
    
    @PutMapping("/atribuir")
    public EncomendaDTO atribuirEntregador(@RequestBody AtribuirEntregadorRequestDTO dados) {
        EncomendaDTO encomenda = encomendaService.atribuirEntregador(dados.getIdEncomenda(), dados.getIdEntregador());
        return encomenda;
    }
    
    @GetMapping("/encomendasentregadores")
    public List<EncomendaDTO> buscarEncomendasPorEntregador(@RequestParam("id") Integer idEntregador) {
        return encomendaService.buscarEncomendaPorEntregador(idEntregador);
    }
    @PutMapping("/atualizarstatus")
    public EncomendaDTO atualizarStatusDaEncomenda(@RequestBody AtualizarStatusRequestDTO dados) {
        EncomendaDTO encomenda = encomendaService.atualizarStatusDaEncomenda(dados.getIdEncomenda(), dados.getNovoStatus(), dados.getLocal(), dados.getIdEntregador(), dados.getCodigoPin());
        return encomenda;
    }
    @GetMapping("/encomendastotais")
    public List<EncomendaDTO> buscarTodas() {
        return encomendaService.buscarTodas();
    }
}
