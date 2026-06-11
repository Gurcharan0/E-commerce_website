package book_system;


import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


class log_system{
	public void log_in(Connection conn , HttpServletRequest request , HttpServletResponse response) {
		try {
				String email_id = request.getParameter("email_id") ;
				String password = request.getParameter("pass") ;
				
				HttpSession session = request.getSession();
				
				if(email_id != null && password != null) {
					String query = "select * from user where email_id = ? and pass = ? " ;
					PreparedStatement ps = conn.prepareStatement(query);
					
					ps.setString(1, email_id);
					ps.setString(2, password);
					
					ResultSet rs = ps.executeQuery();
					
					while (rs.next()) {
						
						String s_check = rs.getString("role") ;
							if(s_check.equals("Admin")) {
								request.getRequestDispatcher("adminServlet").forward(request, response);
								
							}
							else {
								session.setAttribute("user_id", email_id);
								request.getRequestDispatcher("user").forward(request, response);
							}
						}
						
					}
		} catch (Exception e) {
			e.getStackTrace();
		}
		
	}
}

@WebServlet({"/log" , "/sign_in"})
public class log extends HttpServlet {
	
	protected void doGet(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			data_base obj_db = new data_base();
			
			Connection conn = obj_db.connect_database();

			request.getRequestDispatcher("log.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	protected void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			data_base obj_db = new data_base();
			Connection conn = obj_db.connect_database();
			
			log_system obj_log = new log_system();
			
			String path = request.getServletPath();
			System.out.println(path);
			
			if(path.equals("/sign_in")) {
				obj_log.log_in(conn, request, response);
			}
			
			response.sendRedirect("log");
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		
	}
}
