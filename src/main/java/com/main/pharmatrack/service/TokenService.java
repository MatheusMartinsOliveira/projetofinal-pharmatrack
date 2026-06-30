/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.main.pharmatrack.service;

import com.main.pharmatrack.model.UsuarioDTO;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import java.util.Date;
import javax.crypto.SecretKey;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatusCode;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

/**
 *
 * @author farma
 */
@Service
public class TokenService {
    @Value("${api.security.token.secret}")
    private String secret;
    
    public SecretKey getKeySign() {
        byte [] keyBytes = Decoders.BASE64.decode(this.secret);
        return Keys.hmacShaKeyFor(keyBytes);
    }
    
    public String gerarToken(UsuarioDTO user) {
        if((user.getId() == null || user.getId() == 0 || user.getNome() == null || user.getNome().equals("") || user.getEmail() == null || user.getEmail().equals("") || user.getRole() == null || user.getRole().equals(""))) {
            throw new ResponseStatusException(HttpStatusCode.valueOf(400), "Um ou mais campos faltantes");
        }
        return Jwts.builder()
               .subject(user.getNome())
               .claim("id", user.getId())
               .claim("nome", user.getNome())
               .claim("role", user.getRole())
               .issuedAt(new Date())
               .expiration(new Date(System.currentTimeMillis() + 3000000))
               .signWith(this.getKeySign())
               .compact();
    }
    
    public UsuarioDTO extrairClaims(String token) {
        Claims claims = Jwts.parser().verifyWith(this.getKeySign()).build().parseSignedClaims(token).getPayload();
        UsuarioDTO user = new UsuarioDTO();
        user.setId(claims.get("id", int.class));
        user.setNome(claims.get("nome", String.class));
        user.setRole(claims.get("role", String.class));
        
        return user;
    }
    
    public boolean validarToken(String token) {
        try {
            Jwts.parser()
                    .setSigningKey(getKeySign())
                    .build()
                    .parseClaimsJws(token);
            return true;
        } catch (JwtException | IllegalArgumentException e) {
            return false;
        }
    }
}
