package book_system;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Path;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
class book_info{
	
	public void show_all_book(HttpServletRequest req , Connection conn) {
		try {
			Statement s = conn.createStatement() ;
			String query = "select * from books" ;
			ResultSet rs = s.executeQuery(query) ;
			
			List<Map<String , String>> list_of_books = new ArrayList<>() ; 
			
			while(rs.next()) {
				Map<String, String> row = new HashMap<>();
				
				row.put("book_id", rs.getString("book_id")) ;
				row.put("book_name", rs.getString("book_name")) ;
				row.put("author", rs.getString("author")) ;
				row.put("category", rs.getString("category")) ;
				row.put("price", String.valueOf(rs.getFloat("price"))) ;
				row.put("img_name" , rs.getString("book_cover_image_path"));

				list_of_books.add(row);
			}
			
			req.setAttribute("list_of_books",list_of_books);
			
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
	
	public void add_book(HttpServletRequest req , Connection conn) {
		try {
			String book_name = req.getParameter("book_title") ;
			String book_author = req.getParameter("book_author") ;
			String book_category = req.getParameter("book_category") ;
			Float book_price = Float.parseFloat(req.getParameter("book_price"))  ;
			
			Part img = req.getPart("book_image") ;
			String img_name = img.getSubmittedFileName();
			
			String upload_img_path = "E:/eclip/book_system/src/main/webapp/image/"+ img_name ;
			
			FileOutputStream file_output = new FileOutputStream(upload_img_path) ;
			InputStream iStream = img.getInputStream();
			
			byte[] data = new byte[iStream.available()] ;
			iStream.read(data);
			file_output.write(data);
			file_output.close();
			
			String query = "INSERT INTO books(book_name, author, category, price , book_cover_image_path) VALUES (?, ?, ?, ?, ?)" ;
			PreparedStatement ps = conn.prepareStatement(query);
			
			ps.setString(1, book_name);
			ps.setString(2, book_author);
			ps.setString(3, book_category);
			ps.setFloat(4, book_price);
			ps.setString(5, img_name);
				
			ps.executeUpdate();
			
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void del(Connection conn , HttpServletRequest req) {
		try {
				int book_id = Integer.parseInt(req.getParameter("book_id")) ;
			
				String querry = "delete from books where book_id = ?" ;
				PreparedStatement ps = conn.prepareStatement(querry);
				ps.setInt(1, book_id);
				
				ps.execute();
			
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
}


@WebServlet({"/adminServlet" , "/delete_book" , "/add_book"})
@MultipartConfig(maxFileSize = 999999999)
public class admin_servlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			data_base obj_db = new data_base();
			
			Connection conn = obj_db.connect_database();
		
			book_info obj_book = new book_info();

			obj_book.show_all_book(request, conn);
			
			
			
			request.getRequestDispatcher("admin_book.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	protected void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			data_base obj_db = new data_base();
			Connection conn = obj_db.connect_database();
			
			book_info obj_book = new book_info();
			
			String path = request.getServletPath();
			System.out.println(path);
			
			if(path.equals("/add_book")) {
				obj_book.add_book(request, conn);
			}
			if(path.equals("/delete_book")) {
				obj_book.del(conn, request);
			}
			
			response.sendRedirect("adminServlet");
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		
	}
}
