package dao;


import java.util.List;

import model.Student;

public interface StudentDAO {

    /**
     * Save a new student to the database
     */
    void saveStudent(Student student);

    /**
     * Update an existing student
     */
    void updateStudent(Student student);

    /**
     * Delete a student by ID
     */
    void deleteStudent(int id);

    /**
     * Get a student by ID
     */
    Student getStudentById(int id);

    /**
     * Get all students
     */
    List<Student> getAllStudents();
}