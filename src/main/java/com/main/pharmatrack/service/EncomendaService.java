/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.service;

import com.main.pharmatrack.model.EncomendaDTO;
import com.main.pharmatrack.model.HistoricoEncomendaDTO;
import com.main.pharmatrack.model.RastreioResponseDTO;
import com.main.pharmatrack.model.UsuarioDTO;
import com.main.pharmatrack.repository.EncomendaRepository;
import com.main.pharmatrack.repository.HistoricoEncomendaRepository;
import com.main.pharmatrack.repository.UsuarioRepository;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatusCode;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClientException;
import org.springframework.web.server.ResponseStatusException;

/**
 *
 * @author farma
 */
@Service
public class EncomendaService {

    @Autowired
    private EncomendaRepository encomendaRepository;

    @Autowired
    private HistoricoEncomendaRepository historicoEncomendaRepository;
    
    @Autowired
    private EmailService emailService;
    
    @Autowired
    private UsuarioRepository userRepository;
    
    public RastreioResponseDTO rastrear(String codigoRastreio) {
        EncomendaDTO encomenda = encomendaRepository.buscarPeloCodigo(codigoRastreio);
        if(encomenda == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Algo falhou na busca. Tente novamente!");
        }
        List<HistoricoEncomendaDTO> historico = historicoEncomendaRepository.buscarPorEncomenda(encomenda.getId());
        for (HistoricoEncomendaDTO historicoEncomenda : historico) {
            historicoEncomenda.setEncomenda(encomenda);
        }
        RastreioResponseDTO rastreio = new RastreioResponseDTO();
        rastreio.setEncomenda(encomenda);
        rastreio.setHistorico(historico);
        return rastreio;
    }
    
    public EncomendaDTO cadastrarEncomenda(String emailCliente) {
        if(emailCliente == null || emailCliente.isEmpty()) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "O campo email é obrigatório. Tente novamente!");
        }
        if(!emailCliente.contains("@") || emailCliente.indexOf("@") == 0) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Formato de email inválido. Tente novamente!");
        }
        EncomendaDTO novaEncomenda = null;
        try {
            
        novaEncomenda = encomendaRepository.cadastrarEncomenda(emailCliente);
        emailService.enviarEmail(emailCliente, novaEncomenda.getCodigoRastreio());
        return novaEncomenda;
        } catch(RestClientException e) {
            if(novaEncomenda != null) {
                encomendaRepository.deletarEncomenda(novaEncomenda.getId());
            }
            e.printStackTrace();
            throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Email inválido, tente novamente!");
        }
    }
    public List<EncomendaDTO> buscarSemEntregador() {
        return encomendaRepository.buscarSemEntregador();
    }
    
    public EncomendaDTO atribuirEntregador(Integer idEncomenda, Integer idEntregador) {
        if(idEncomenda == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Encomenda inválida, tente novamente!");
        }
        if(idEntregador == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Entregador inválido, tente novamente!");
        }
        UsuarioDTO entregador = userRepository.buscarPeloId(idEntregador);
        if(!entregador.getRole().equals("ENTREGADOR")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(403), "Esse id não é de um entregador, tente novamente!");
        }
        
        return encomendaRepository.atribuirEntregador(idEncomenda, idEntregador);
    }
    
        public List<EncomendaDTO> buscarEncomendaPorEntregador(Integer idEntregador) {
        if(idEntregador == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Entregador inválido, tente novamente!");
        }
        UsuarioDTO entregador = userRepository.buscarPeloId(idEntregador);
        if(!entregador.getRole().equals("ENTREGADOR")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(403), "Esse id não é de um entregador, tente novamente!");
        }
        
        List<EncomendaDTO> encomenda = encomendaRepository.buscarEncomendasPorEntregador(idEntregador);
        return encomenda;
    }
        public EncomendaDTO atualizarStatusDaEncomenda(Integer idEncomenda, String novoStatus, String local, Integer idEntregador) {
            if(idEncomenda == null) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Encomenda inválida, tente novamente!");
            }
            if(idEntregador == null) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Entregador inválido, tente novamente!");
            }
            if(novoStatus == null || novoStatus.equals("")) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(400), "O novo status da encomenda deve ser preenchido! tente novamente!");
            }
            if(local == null || local.equals("")) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(400), "O local da encomenda deve ser preenchdio! tente novamente!");
            }
            EncomendaDTO encomenda = encomendaRepository.buscarPeloId(idEncomenda);
            if(!encomenda.getIdEntregador().equals(idEntregador)) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(403), "Essa encomenda não pertence a você, tente novamente!");
            }
            EncomendaDTO statusAtualizado = encomendaRepository.atualizarStatusDaEncomenda(idEncomenda, novoStatus);
            historicoEncomendaRepository.cadastrarHistorico(idEncomenda, novoStatus, local);
            return statusAtualizado;
        }
}
