/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package edu.dmacc.curdt.petadoption;

/**
 *
 * @author curtc
 */
public class Pet {
    private int id;
    private String name;
    private String breed;
    private int age;
    private String imageUrl;
    
    public Pet (int id, String name, String breed, int age, String imageUrl) {
        this.id = id;
        this.name = name;
        this.breed = breed;
        this.age = age;
        this.imageUrl = imageUrl;
    }
    
    public int getId() {
        return id;
    }
    
    public String getName() {
        return name;
    }
    
    public String getBreed() {
        return breed;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getImageUrl() {
        return imageUrl;
    }
}
