package com.mvc.Controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mvc.dao.EnrollmentDao;
import com.mvc.model.EnrollmentData;

@WebServlet("/CourseServlet")
public class CourseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String courseName = request.getParameter("courseName");
		String durationValue = request.getParameter("courseDuration");
		String mode = request.getParameter("mode");

		int duration = Integer.parseInt(durationValue);

		EnrollmentData data = new EnrollmentData();

		data.setName(name);
		data.setEmail(email);
		data.setPhone(phone);
		data.setCourseName(courseName);
		data.setDuration(duration);
		data.setMode(mode);

		EnrollmentDao dao = new EnrollmentDao();

		boolean status = dao.addEnrollment(data);

		if (status) {
			
			List<EnrollmentData>students=dao.getAllEnrollments();
			request.setAttribute("students", students);

			request.getRequestDispatcher("success.jsp").forward(request, response);

		} else {
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Enrollment Failed!");

		}

	}

}
