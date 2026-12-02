package com.studentapp;

import java.util.*;

public class StudentStore {
    private static final Map<String, Student> students = new LinkedHashMap<>();

    public static synchronized boolean addStudent(Student s) {
        if (students.containsKey(s.getRoll())) return false;
        students.put(s.getRoll(), s);
        return true;
    }

    public static synchronized Student getStudent(String roll) {
        return students.get(roll);
    }

    public static synchronized List<Student> getAllStudents() {
        return new ArrayList<>(students.values());
    }
}
