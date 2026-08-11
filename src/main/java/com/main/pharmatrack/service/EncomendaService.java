/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.service;

import com.main.pharmatrack.model.EncomendaDTO;
import com.main.pharmatrack.model.HistoricoEncomendaDTO;
import com.main.pharmatrack.model.MedicamentoDTO;
import com.main.pharmatrack.model.RastreioResponseDTO;
import com.main.pharmatrack.model.UsuarioDTO;
import com.main.pharmatrack.repository.EncomendaRepository;
import com.main.pharmatrack.repository.HistoricoEncomendaRepository;
import com.main.pharmatrack.repository.UsuarioRepository;
import com.main.pharmatrack.util.GeradorDeCodigosUtil;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatusCode;
import org.springframework.stereotype.Service;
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

    @Autowired
    private MedicamentoService medicamentoService;

    public RastreioResponseDTO rastrear(String codigoRastreio) {
        EncomendaDTO encomenda = encomendaRepository.buscarPeloCodigo(codigoRastreio);
        if (encomenda == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Algo falhou na busca. Tente novamente!");
        }
        List<HistoricoEncomendaDTO> historico = historicoEncomendaRepository.buscarPorEncomenda(encomenda.getId());
        for (HistoricoEncomendaDTO historicoEncomenda : historico) {
            historicoEncomenda.setEncomenda(encomenda);
        }
        MedicamentoDTO medicamento = medicamentoService.buscarPorEncomenda(encomenda.getId());
        RastreioResponseDTO rastreio = new RastreioResponseDTO();
        rastreio.setEncomenda(encomenda);
        rastreio.setHistorico(historico);
        rastreio.setMedicamento(medicamento);
        return rastreio;
    }

    public EncomendaDTO cadastrarEncomenda(String emailCliente, String nomeMedicamento, Integer quantidade) {
        if (emailCliente == null || emailCliente.isEmpty()) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "O campo email é obrigatório. Tente novamente!");
        }
        if (!emailCliente.contains("@") || emailCliente.indexOf("@") == 0) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Formato de email inválido. Tente novamente!");
        }
        EncomendaDTO novaEncomenda = null;
        MedicamentoDTO novoMedicamento = null;
        try {

            novaEncomenda = encomendaRepository.cadastrarEncomenda(emailCliente);
            novoMedicamento = medicamentoService.cadastrarMedicamento(novaEncomenda.getId(), nomeMedicamento, quantidade);
            emailService.enviarEmail(emailCliente, novaEncomenda.getCodigoRastreio());
            if (novoMedicamento == null) {
                throw new RuntimeException("Erro ao cadastrar o medicamento");
            }
            return novaEncomenda;
        } catch (Exception e) {
            if (novaEncomenda != null) {
                encomendaRepository.deletarEncomenda(novaEncomenda.getId());
            }
            e.printStackTrace();
            throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro ao cadastrar, tente novamente!");
        }
    }

    public List<EncomendaDTO> buscarSemEntregador() {
        return encomendaRepository.buscarSemEntregador();
    }

    public EncomendaDTO atribuirEntregador(Integer idEncomenda, Integer idEntregador) {
        if (idEncomenda == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Encomenda inválida, tente novamente!");
        }
        if (idEntregador == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Entregador inválido, tente novamente!");
        }
        UsuarioDTO entregador = userRepository.buscarPeloId(idEntregador);
        if (!entregador.getRole().equals("ENTREGADOR")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(403), "Esse id não é de um entregador, tente novamente!");
        }

        return encomendaRepository.atribuirEntregador(idEncomenda, idEntregador);
    }

    public List<EncomendaDTO> buscarEncomendaPorEntregador(Integer idEntregador) {
        if (idEntregador == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Entregador inválido, tente novamente!");
        }
        UsuarioDTO entregador = userRepository.buscarPeloId(idEntregador);
        if (!entregador.getRole().equals("ENTREGADOR")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(403), "Esse id não é de um entregador, tente novamente!");
        }

        List<EncomendaDTO> encomenda = encomendaRepository.buscarEncomendasPorEntregador(idEntregador);
        return encomenda;
    }

    public EncomendaDTO atualizarStatusDaEncomenda(Integer idEncomenda, String novoStatus, String local, Integer idEntregador, String codigoPin) {
        if (idEncomenda == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Encomenda inválida, tente novamente!");
        }
        if (idEntregador == null) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Entregador inválido, tente novamente!");
        }
        if (novoStatus == null || novoStatus.equals("")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "O novo status da encomenda deve ser preenchido! tente novamente!");
        }
        if ((local == null || local.equals("")) && !novoStatus.equals("ENTREGUE")) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "O local da encomenda deve ser preenchido! tente novamente!");
        }

        EncomendaDTO encomenda = encomendaRepository.buscarPeloId(idEncomenda);
        if (!encomenda.getIdEntregador().equals(idEntregador)) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(403), "Essa encomenda não pertence a você, tente novamente!");
        }

        List<String> sequencia = List.of("EM SEPARAÇÃO", "EM TRANSFERÊNCIA", "EM ROTA DE ENTREGA", "ENTREGUE");
        if (sequencia.indexOf(novoStatus) != sequencia.indexOf(encomenda.getStatus()) + 1) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Transição de status inválida! Siga a ordem correta.");
        }

        if (novoStatus.equals("EM ROTA DE ENTREGA")) {
            String pin = GeradorDeCodigosUtil.gerarCodigoPin();
            encomendaRepository.salvarPin(idEncomenda, pin);
            emailService.enviarEmailPin(encomenda.getEmailCliente(), pin);
            EncomendaDTO statusAtualizado = encomendaRepository.atualizarStatusDaEncomenda(idEncomenda, novoStatus);
            historicoEncomendaRepository.cadastrarHistorico(idEncomenda, novoStatus, local);
            return statusAtualizado;

        } else if (novoStatus.equals("ENTREGUE")) {
            if (codigoPin == null || codigoPin.equals("")) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(400), "O campo PIN deve ser preenchido para confirmar a entrega, tente novamente!");
            }

            if (codigoPin.equals(encomenda.getCodigoPin())) {
                EncomendaDTO statusAtualizado = encomendaRepository.atualizarStatusDaEncomenda(idEncomenda, novoStatus);
                historicoEncomendaRepository.cadastrarHistorico(idEncomenda, novoStatus, local);
                return statusAtualizado;

            } else {
                EncomendaDTO encomendaComTentativaNova = encomendaRepository.incrementarTentativasPin(idEncomenda);

                if (encomendaComTentativaNova.getTentativasPin() >= 3) {
                    EncomendaDTO statusAtualizado = encomendaRepository.atualizarStatusDaEncomenda(idEncomenda, "ENTREGA RETIDA");
                    historicoEncomendaRepository.cadastrarHistorico(idEncomenda, "ENTREGA RETIDA", local);
                    throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Limite de tentativas de PIN esgotadas, entrega retida!");
                } else {
                    String novoPin = GeradorDeCodigosUtil.gerarCodigoPin();
                    encomendaRepository.salvarPin(idEncomenda, novoPin);
                    emailService.enviarEmailPin(encomenda.getEmailCliente(), novoPin);
                    throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Código PIN inválido, um novo código foi enviado para o cliente. Tente novamente!");
                }
            }

        } else {
            EncomendaDTO statusAtualizado = encomendaRepository.atualizarStatusDaEncomenda(idEncomenda, novoStatus);
            historicoEncomendaRepository.cadastrarHistorico(idEncomenda, novoStatus, local);
            return statusAtualizado;
        }
    }

    public List<EncomendaDTO> buscarTodas() {
        return encomendaRepository.buscarTodas();
    }
}
