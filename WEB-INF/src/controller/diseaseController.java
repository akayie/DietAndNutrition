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
import dao.DiseaseDAO;
import model.Disease;

@WebServlet("/DiseaseController")
public class diseaseController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		System.out.println("ID =" + id);
		String action = request.getParameter("action");
		System.out.println("Action =" + id);
		if (action.equals("LIST")) {
		    ListDisease(request, response);
		}else if (action.equals("EDIT")) {
			
			Disease disease = ddao.getDisease(id);
			request.setAttribute("disease", disease);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/diseaseForm.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(ddao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListDisease(request, response);
			}
		
	}

	DiseaseDAO ddao = new DiseaseDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String name = request.getParameter("name");
		String id = request.getParameter("id");

		Disease dis = new Disease();
		dis.setName(name);;

		if (id == null || id.trim().isEmpty()) {
		    // insert
		    if (ddao.save(dis)) {
		        request.setAttribute("MSG", "Successfully Saved!");
		    }
		}

		else {

			if (id != null && !id.trim().isEmpty()) {
			    dis.setId(Integer.parseInt(id)); // safely convert id to int and set it on the student object
			    if(ddao.edit(dis)) //Edit
					
					request.setAttribute("MSG", "Successfully Edited");  
			}

			
		}
		

		ListDisease(request, response);
	}

	private void ListDisease(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ArrayList<Disease> list = ddao.get();
		request.setAttribute("diseaseList", list);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/diseaseList.jsp");
		dispatcher.forward(request, response);
	}
}