
package com.example.student.model;

import java.sql.Timestamp;

public class Student {

    private long id;
    private String name;
    private String email;
    private String phone;
    private String course;
    private Timestamp createdAt;

    public Student() {
    }

    public Student(String name, String email,
                   String phone, String course) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.course = course;
    }

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
