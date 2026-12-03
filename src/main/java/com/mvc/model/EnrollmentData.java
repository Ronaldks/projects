
package com.mvc.model;

public class EnrollmentData {

    private int id;
    private String name;
    private String email;
    private String phone;
    private String courseName;
    private int duration;
    private String mode;

    public EnrollmentData() {
    }

    public EnrollmentData(int id, String name, String email,
            String phone, String courseName, int duration, String mode) {

        this.id = id;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.courseName = courseName;
        this.duration = duration;
        this.mode = mode;
    }

    // Getters and Setters

    public int getId() {
        return id;
    }

    public void setId(int id) {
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

    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public int getDuration() {
        return duration;
    }

    public void setDuration(int duration) {
        this.duration = duration;
    }

    public String getMode() {
        return mode;
    }

    public void setMode(String mode) {
        this.mode = mode;
    }
}
