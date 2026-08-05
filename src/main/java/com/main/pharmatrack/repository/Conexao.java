/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.repository;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 *
 * @author farma
 */
public class Conexao {
    private static final String url = System.getenv("DB_URL");
    private static final String user = System.getenv("DB_USER");;
    private static final String senha = System.getenv("DB_PASSWORD");;
    private static Connection conn = null;

    public Conexao() {
    }
    
    public static synchronized Connection conectar(){
        try {
            if(conn == null || conn.isClosed()){
                conn = DriverManager.getConnection(url, user, senha);
            }
        } catch(SQLException e){
            e.printStackTrace();
        } return conn;
    }
}
