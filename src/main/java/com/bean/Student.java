package com.bean;

public class Student {
    private int id;
    private String name, course, email;
    private double fees;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getCourse() { return course; }
    public void setCourse(String course) { this.course = course; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public double getFees() { return fees; }
    public void setFees(double fees) { this.fees = fees; }
}