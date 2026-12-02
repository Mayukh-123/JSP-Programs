package com.studentapp;

public class Student {
    private String name, roll, email, department;
    private int m1, m2, m3;
    private boolean marksEntered;

    public Student(String name, String roll, String email, String department) {
        this.name = name;
        this.roll = roll;
        this.email = email;
        this.department = department;
    }

    public String getName() { return name; }
    public String getRoll() { return roll; }
    public String getEmail() { return email; }
    public String getDepartment() { return department; }
    public int getM1() { return m1; }
    public int getM2() { return m2; }
    public int getM3() { return m3; }
    public int getTotal() { return m1 + m2 + m3; }
    public double getPercentage() { return getTotal() / 3.0; }
    public boolean isMarksEntered() { return marksEntered; }

    public String getResult() {
        return getPercentage() >= 40 ? "PASS" : "FAIL";
    }

    public void setMarks(int a, int b, int c) {
        m1 = a;
        m2 = b;
        m3 = c;
        marksEntered = true;
    }
}
