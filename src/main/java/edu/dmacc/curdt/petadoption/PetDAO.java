/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package edu.dmacc.curdt.petadoption;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author curtc
 */
public class PetDAO {
   public List<Pet> getAllPets() {
        List<Pet> pets = new ArrayList<>();

        String sql = "SELECT * FROM pets";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            System.out.println("I'm connected to: " + conn.getCatalog());

            while (rs.next()) {
                Pet pet = new Pet(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("breed"),
                rs.getInt("age"),
                rs.getString("image_url")
            );
                pets.add(pet);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return pets;
    } 
}
