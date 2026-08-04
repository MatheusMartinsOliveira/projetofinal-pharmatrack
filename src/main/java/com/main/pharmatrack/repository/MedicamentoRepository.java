/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.repository;

import com.main.pharmatrack.model.MedicamentoDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import org.springframework.http.HttpStatusCode;
import org.springframework.stereotype.Repository;
import org.springframework.web.server.ResponseStatusException;

/**
 *
 * @author farma
 */
@Repository
public class MedicamentoRepository {
    public MedicamentoDTO cadastrarMedicamento(String nome, Integer quantidade, Integer idEncomenda) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("insert into tb_medicamento (nome, quantidade, encomenda_id) values (?, ?, ?) ", Statement.RETURN_GENERATED_KEYS);) {
            stmt.setString(1, nome);
            stmt.setInt(2, quantidade);
            stmt.setInt(3, idEncomenda);
            
            int linhasAfetadas = stmt.executeUpdate();

            ResultSet rs = stmt.getGeneratedKeys();

            if (linhasAfetadas == 0) {
                throw new ResponseStatusException(HttpStatusCode.valueOf(500), "Erro: Medicamento não cadastrada, tente novamente!");
            }

            if (rs.next()) {
                MedicamentoDTO medicamento = new MedicamentoDTO();
                medicamento.setIdMedicamento(rs.getInt(1));
                medicamento.setNomeMedicamento(nome);
                medicamento.setQuantidade(quantidade);
                medicamento.setIdEncomenda(idEncomenda);
                return medicamento;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    public MedicamentoDTO buscarPorEncomenda(Integer idEncomenda) {
        try (Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_medicamento where encomenda_id = ?");) {
            stmt.setInt(1, idEncomenda);
            try (ResultSet rs = stmt.executeQuery();) {
                if (rs.next()) {
                    MedicamentoDTO medicamento = new MedicamentoDTO();
                    medicamento.setIdMedicamento(rs.getInt("id"));
                    medicamento.setNomeMedicamento(rs.getString("nome"));
                    medicamento.setQuantidade(rs.getInt("quantidade"));
                    medicamento.setIdEncomenda(idEncomenda);
                    return medicamento;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
        throw new ResponseStatusException(HttpStatusCode.valueOf(404), "Medicamento não vinculado a essa encomenda!");
    }
}
