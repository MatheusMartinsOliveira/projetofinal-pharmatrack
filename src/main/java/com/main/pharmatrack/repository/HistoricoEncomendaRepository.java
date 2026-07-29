/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.repository;

import com.main.pharmatrack.model.HistoricoEncomendaDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import org.springframework.stereotype.Repository;

/**
 *
 * @author farma
 */
@Repository
public class HistoricoEncomendaRepository {

    public List<HistoricoEncomendaDTO> buscarPorEncomenda(Integer idEncomenda) {
        try(Connection conn = Conexao.conectar(); PreparedStatement stmt = conn.prepareStatement("select * from tb_historico_encomenda where encomenda_id = ? order by data desc");) {
            stmt.setInt(1, idEncomenda);
            List<HistoricoEncomendaDTO> lista = new ArrayList<>();
            try (ResultSet rs = stmt.executeQuery();){
                
                while(rs.next()) {
                    HistoricoEncomendaDTO historico = new HistoricoEncomendaDTO();
                    historico.setId(rs.getInt("id"));
                    historico.setStatus(rs.getString("status"));
                    historico.setData(rs.getTimestamp("data").toLocalDateTime());
                    historico.setLocal(rs.getString("local"));
                    lista.add(historico);
                }
                return lista;
            }
        } catch(SQLException e) {
            e.printStackTrace();
        } return null;
    }

}
