package book_system;


import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


class user_function{
	String user_check = "" ;
	
	public void cart(Connection conn , HttpServletRequest req) { 
		try {
			HttpSession session = req.getSession(false);
			if(session != null) {
				
					user_check = (String) session.getAttribute("user_id") ;
					int book_id = Integer.parseInt(req.getParameter("book_id")) ;
					String query = "select * from books where book_id = ? " ;					
					PreparedStatement ps = conn.prepareStatement(query) ;
					
					ps.setInt(1, book_id);
					
					ResultSet rs = ps.executeQuery();
					
					String book_name = "" ;
					String author = "" ;
					String category = "" ;
					Double price = 00.0 ;
					String book_cover_image_path = "" ;
					
					while (rs.next()) {
						book_name = rs.getString("book_name") ;
						author = rs.getString("author") ;
						category = rs.getString("category") ;
						price = rs.getDouble("price") ;
						book_cover_image_path = rs.getString("book_cover_image_path") ;
					}
					
					String query_2 = "INSERT INTO cart (book_name, author, category, price, book_cover_image_path, email_id, cart)\r\n"
								+ "VALUES ( ? , ? , ? , ? , ? , ? , ?) " ;
					PreparedStatement ps_2 = conn.prepareStatement(query_2) ;
					
					ps_2.setString(1, book_name);
					ps_2.setString(2, author);
					ps_2.setString(3,category );
					ps_2.setDouble(4, price);
					ps_2.setString(5, book_cover_image_path);
					ps_2.setString(6, user_check);
					ps_2.setString(7, "cart");
					
					ps_2.executeUpdate();
				
				}
		}
		catch (Exception e) {
			// TODO: handle exception
		}
		
	}

	public void show_cart(Connection conn , HttpServletRequest req) {
		try {
			
			String query = "select * from cart where email_id = ? " ;
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setString(1, user_check);
			ResultSet rs = ps.executeQuery(query) ;
			int count = 0 ;
			
			List<Map<String , String>> list_of_cart = new ArrayList<>() ; 
			
				while(rs.next()) {
					Map<String, String> row = new HashMap<>();
					
					row.put("cart_id", rs.getString("cart_id")) ;
					row.put("book_name", rs.getString("book_name")) ;
					row.put("author", rs.getString("author")) ;
					row.put("category", rs.getString("category")) ;
					row.put("price", String.valueOf(rs.getFloat("price"))) ;
					row.put("img_name" , rs.getString("book_cover_image_path"));
					count++;
					list_of_cart.add(row);
				}
				
				req.setAttribute("list_of_cart",list_of_cart);
				req.setAttribute("count_of_cart",count);
			
			
			
		} catch (Exception e) {
			e.getStackTrace();
		}
	}



}

@WebServlet({"/user","/add_cart"})

public class user extends HttpServlet {
	
	protected void doGet(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			data_base obj_db = new data_base();
			
			Connection conn = obj_db.connect_database();
		
			book_info obj_book = new book_info();

			obj_book.show_all_book(request, conn);
			
			user_function obj_user_fucnciton = new user_function();
			obj_user_fucnciton.show_cart(conn, request);
			
			request.getRequestDispatcher("user.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	protected void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			data_base obj_db = new data_base();
			Connection conn = obj_db.connect_database();
			
			user_function obj_user_fucnciton = new user_function();
			
			String path = request.getServletPath();
			System.out.println(path);
			
			if(path.equals("/add_cart")) {
				obj_user_fucnciton.cart(conn, request);
			}
			
			
			response.sendRedirect("user");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		
	}
}

