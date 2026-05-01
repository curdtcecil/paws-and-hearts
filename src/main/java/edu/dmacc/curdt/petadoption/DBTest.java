/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package edu.dmacc.curdt.petadoption;

import java.util.List;

/**
 *
 * @author curtc
 */
public class DBTest {
    public static void main(String[] args) {
        
    PetDAO dao = new PetDAO();
    System.out.println("Pet count: " + dao.getAllPets().size());
    }
   }
