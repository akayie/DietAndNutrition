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
import dao.PreferenceDAO;
import model.Preference;

@WebServlet("/PreferenceController")
public class preferenceController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		System.out.println("ID =" + id);
		String action = request.getParameter("action");
		System.out.println("Action =" + id);
		if (action.equals("LIST")) {
		    ListPreference(request, response);
		}else if (action.equals("EDIT")) {
			
			Preference preference = pdao.getPreference(id);
			request.setAttribute("preference", preference);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/preferenceForm.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(pdao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListPreference(request, response);
			}
		
	}

	PreferenceDAO pdao = new PreferenceDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String name = request.getParameter("name");
		String id = request.getParameter("id");

		Preference pre = new Preference();
		pre.setName(name);;

		if (id == null || id.trim().isEmpty()) {
		    // insert
		    if (pdao.save(pre)) {
		        request.setAttribute("MSG", "Successfully Saved!");
		    }
		}

		else {

			if (id != null && !id.trim().isEmpty()) {
			    pre.setId(Integer.parseInt(id)); // safely convert id to int and set it on the student object
			    if(pdao.edit(pre)) //Edit
					
					request.setAttribute("MSG", "Successfully Edited");  
			}

			
		}
		

		ListPreference(request, response);
	}

	private void ListPreference(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    int page = 1;
	    int recordsPerPage = 5; // change as needed

	    if (request.getParameter("page") != null) {
	        page = Integer.parseInt(request.getParameter("page"));
	    }

	    int start = (page - 1) * recordsPerPage;

	    ArrayList<Preference> list = pdao.get(start, recordsPerPage);
	    int noOfRecords = pdao.getTotalRecords();
	    int noOfPages = (int) Math.ceil(noOfRecords * 1.0 / recordsPerPage);

	    request.setAttribute("preferenceList", list);
	    request.setAttribute("noOfPages", noOfPages);
	    request.setAttribute("currentPage", page);

	    RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/preferenceList.jsp");
	    dispatcher.forward(request, response);
	}
}