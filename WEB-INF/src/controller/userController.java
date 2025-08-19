package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.userDAO;
import model.users;

@WebServlet("/UserController")
public class userController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		System.out.println("ID =" + id);
		String action = request.getParameter("action");
		System.out.println("Action =" + id);
		if (action.equals("LIST")) {
			ListUser(request, response);
		}else if (action.equals("EDIT")) {
			
			users use = udao.getUser(id);
			request.setAttribute("user", use);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/frontend/userLogin.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(udao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListUser(request, response);
			}
		
	}

	userDAO udao = new userDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String name = request.getParameter("name");
		String id = request.getParameter("id");

		users use = new users();
		use.setName(name);;

		if (id == null || id.trim().isEmpty()) {
		    // insert
		    if (udao.save(use)) {
		        request.setAttribute("MSG", "Successfully Saved!");
		    }
		}

		else {

			if (id != null && !id.trim().isEmpty()) {
			    use.setId(Integer.parseInt(id)); // safely convert id to int and set it on the student object
			    if(udao.edit(use)) //Edit
					
					request.setAttribute("MSG", "Successfully Edited");  
			}

			
		}
		

		ListUser(request, response);
	}

	private void ListUser(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ArrayList<users> list = udao.get();
		request.setAttribute("userList", list);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/userList.jsp");
		dispatcher.forward(request, response);
	}
}