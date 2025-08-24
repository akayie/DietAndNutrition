package controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import dao.ProtectiveFoodDAO;
import model.Preference;
import model.ProtectiveFood;

@WebServlet("/ProtectivefoodController")
@MultipartConfig

public class protectivefoodController extends HttpServlet {
	ProtectiveFoodDAO prdao = new ProtectiveFoodDAO();
	RequestDispatcher rd;
	private static final String SAVE_DIR = "uploads";
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		System.out.println("ID =" + id);
		String action = request.getParameter("action");
		System.out.println("Action =" + action);
		if (action.equals("LIST")) {
		    ListProtectivefood(request, response);
		}else if (action.equals("EDIT")) {
			
			ProtectiveFood pro = prdao.getProtectiveFood(id);
			request.setAttribute("food", pro);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/protectiveFoodForm.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(prdao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListProtectivefood(request, response);
			}
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    ProtectiveFood pro = new ProtectiveFood();

	    String name = request.getParameter("name");
	    String calories = request.getParameter("calories"+"");
	    String fiber = request.getParameter("fiber"+"");
	    String sugar = request.getParameter("sugar"+"");
	    String vitamin = request.getParameter("vitamin"+"");
	    String minerals=request.getParameter("minerals"+"");
	    String description = request.getParameter("description");
	    String id = request.getParameter("id"+"");

	    // handle file upload
	    String appPath = request.getServletContext().getRealPath("");
	    String savePath = appPath + File.separator + SAVE_DIR;

	    File fileSaveDir = new File(savePath);
	    if (!fileSaveDir.exists()) {
	        fileSaveDir.mkdirs();
	    }
	    
	    String FP =request.getParameter("image");
	    System.out.println("FP "+FP);

	    Part filePart = request.getPart("image");
	    System.out.println("File Path "+filePart);
	    
	    String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
	    System.out.println("File Name "+fileName);
	    
	    if(fileName.isEmpty()) {
		    pro.setImage_path(request.getParameter("oldImage"));
		    
		    }else {String filePath = savePath + File.separator + fileName;
		    filePart.write(filePath);

		    String relativePath = SAVE_DIR + "/" + fileName;
		    pro.setImage_path(relativePath);
		    	
		    }
	    
	    // set EnergyFood object
	    pro.setName(name);
	    pro.setCalories(Double.parseDouble(calories));
	    pro.setFiber(Double.parseDouble(fiber));
	    pro.setSugar(Double.parseDouble(sugar));
	    pro.setVitamin(vitamin);
	    pro.setMinerals(minerals);
	    pro.setDescription(description);
	   
	    
	    if (id == null || id.trim().isEmpty()) {
	        // insert
	        if (prdao.save(pro)) {
	            request.setAttribute("MSG", "Successfully Saved!");
	        }
	    } else {
	        pro.setId(Integer.parseInt(id));
	        if (prdao.edit(pro)) {
	            request.setAttribute("MSG", "Successfully Edited");
	        }
	    }

	    ListProtectivefood(request, response);
	}

	private void ListProtectivefood(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    int page = 1;
	    int recordsPerPage = 3; // change as needed

	    if (request.getParameter("page") != null) {
	        page = Integer.parseInt(request.getParameter("page"));
	    }

	    int start = (page - 1) * recordsPerPage;

	    // Fetch paginated records from DAO
	    ArrayList<ProtectiveFood> list = prdao.getPaginated(start, recordsPerPage);

	    // Get total number of records for pagination
	    int noOfRecords = prdao.getNoOfRecords();
	    int noOfPages = (int) Math.ceil(noOfRecords * 1.0 / recordsPerPage);

	    // Set attributes for JSP
	    request.setAttribute("protectiveFoodList", list);
	    request.setAttribute("noOfPages", noOfPages);
	    request.setAttribute("currentPage", page);

	    RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/protectiveFoodList.jsp");
	    dispatcher.forward(request, response);
	}

	
}