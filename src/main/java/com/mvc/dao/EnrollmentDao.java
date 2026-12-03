package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mvc.model.EnrollmentData;

public class EnrollmentDao {
	
	public boolean addEnrollment(EnrollmentData data) {
		
		boolean status=false;
		
		String sql="INSERT INTO enrollments (name,email,phone,course_name,duration,mode) VALUES (?,?,?,?,?,?)";
		
		try(Connection conn=DBConnection.getConnection();
				PreparedStatement ps=conn.prepareStatement(sql)){
			ps.setString(1, data.getName());
			ps.setString(2, data.getEmail());
			ps.setString(3, data.getPhone());
			ps.setString(4, data.getCourseName());
			ps.setInt(5, data.getDuration());
			ps.setString(6, data.getMode());
			
			int result=ps.executeUpdate();
			
			if(result>0) {
				status=true;
			}
		}catch (SQLException e) {
			e.printStackTrace();
		}
		return status;
		
	}
	

public List<EnrollmentData> getAllEnrollments() {

    List<EnrollmentData> students = new ArrayList<>();

    String sql = "SELECT * FROM enrollments";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            EnrollmentData data = new EnrollmentData();

            //data.setId(rs.getInt("id"));
            data.setName(rs.getString("name"));
            data.setEmail(rs.getString("email"));
            data.setPhone(rs.getString("phone"));
            data.setCourseName(rs.getString("course_name"));
            data.setDuration(rs.getInt("duration"));
            data.setMode(rs.getString("mode"));

            students.add(data);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return students;
}


}
