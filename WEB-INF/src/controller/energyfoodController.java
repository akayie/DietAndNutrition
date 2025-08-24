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

import dao.EnergyFoodDAO;
import model.EnergyFood;

@WebServlet("/EnergyfoodController")
@MultipartConfig

public class energyfoodController extends HttpServlet {
	EnergyFoodDAO edao = new EnergyFoodDAO();
	RequestDispatcher rd;
	private static final String SAVE_DIR = "uploads";
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		System.out.println("ID =" + id);
		String action = request.getParameter("action");
		System.out.println("Action =" + action);
		if (action.equals("LIST")) {
		    ListEnergyfood(request, response);
		}else if (action.equals("EDIT")) {
			
			EnergyFood ene = edao.getEnergyFood(id);
			request.setAttribute("food", ene);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/energyFoodForm.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(edao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListEnergyfood(request, response);
			}
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    EnergyFood ene = new EnergyFood();

	    String name = request.getParameter("name");
	    String calories = request.getParameter("calories"+"");
	    String protein = request.getParameter("protein"+"");
	    String carbs = request.getParameter("carbs"+"");
	    String fat = request.getParameter("fat"+"");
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
		    ene.setImage_path(request.getParameter("oldImage"));
		    
		    }else {String filePath = savePath + File.separator + fileName;
		    filePart.write(filePath);

		    String relativePath = SAVE_DIR + "/" + fileName;
		    ene.setImage_path(relativePath);
		    	
		    }
	    
	    // set EnergyFood object
	    ene.setName(name);
	    ene.setCalories(Double.parseDouble(calories));
	    ene.setProtein(Double.parseDouble(protein));
	    ene.setCarbs(Double.parseDouble(carbs));
	    ene.setFat(Double.parseDouble(fat));
	    ene.setDescription(description);
	   
	    
	    if (id == null || id.trim().isEmpty()) {
	        // insert
	        if (edao.save(ene)) {
	            request.setAttribute("MSG", "Successfully Saved!");
	        }
	    } else {
	        ene.setId(Integer.parseInt(id));
	        if (edao.edit(ene)) {
	            request.setAttribute("MSG", "Successfully Edited");
	        }
	    }

	    ListEnergyfood(request, response);
	}
	private void ListEnergyfood(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    int page = 1;
	    int recordsPerPage = 4; // change as needed

	    if (request.getParameter("page") != null) {
	        page = Integer.parseInt(request.getParameter("page"));
	    }

	    int start = (page - 1) * recordsPerPage;

	    // Fetch paginated records from DAO
	    ArrayList<EnergyFood> list = edao.getPaginated(start, recordsPerPage);

	    // Get total number of records for pagination
	    int noOfRecords = edao.getNoOfRecords();
	    int noOfPages = (int) Math.ceil(noOfRecords * 1.0 / recordsPerPage);

	    // Set attributes for JSP
	    request.setAttribute("energyFoodList", list);
	    request.setAttribute("noOfPages", noOfPages);
	    request.setAttribute("currentPage", page);

	    RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/energyFoodList.jsp");
	    dispatcher.forward(request, response);
	    
	}
//
//	private void ListEnergyfood(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		ArrayList<EnergyFood> list = edao.get();
//		request.setAttribute("energyFoodList", list);
//		RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/energyFoodList.jsp");
//		dispatcher.forward(request, response);
//	}
}