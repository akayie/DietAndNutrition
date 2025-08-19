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

import dao.BodyBuildingFoodDAO;
import model.BodyBuildingFood;

@WebServlet("/BodyBuildingfoodController")
@MultipartConfig

public class bodybuildingfoodController extends HttpServlet {
	BodyBuildingFoodDAO bdao = new BodyBuildingFoodDAO();
	RequestDispatcher rd;
	private static final String SAVE_DIR = "uploads";
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		System.out.println("ID =" + id);
		String action = request.getParameter("action");
		System.out.println("Action =" + action);
		if (action.equals("LIST")) {
		    ListBodyBuildingfood(request, response);
		}else if (action.equals("EDIT")) {
			
			BodyBuildingFood bbf = bdao.getBodyBuildingFood(id);
			request.setAttribute("food", bbf);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/bodybuildingFoodForm.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(bdao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListBodyBuildingfood(request, response);
			}
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    BodyBuildingFood bbf = new BodyBuildingFood();

	    String name = request.getParameter("name");
	    String calories = request.getParameter("calories"+"");
	    String protein = request.getParameter("protein"+"");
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
		    bbf.setImage_path(request.getParameter("oldImage"));
		    
		    }else {String filePath = savePath + File.separator + fileName;
		    filePart.write(filePath);

		    String relativePath = SAVE_DIR + "/" + fileName;
		    bbf.setImage_path(relativePath);
		    	
		    }
	    
	    // set EnergyFood object
	    bbf.setName(name);
	    bbf.setCalories(Double.parseDouble(calories));
	    bbf.setProtein(Double.parseDouble(protein));
	    bbf.setDescription(description);
	   
	    
	    if (id == null || id.trim().isEmpty()) {
	        // insert
	        if (bdao.save(bbf)) {
	            request.setAttribute("MSG", "Successfully Saved!");
	        }
	    } else {
	        bbf.setId(Integer.parseInt(id));
	        if (bdao.edit(bbf)) {
	            request.setAttribute("MSG", "Successfully Edited");
	        }
	    }

	    ListBodyBuildingfood(request, response);
	}


	private void ListBodyBuildingfood(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ArrayList<BodyBuildingFood> list = bdao.get();
		request.setAttribute("bodybuildingFoodList", list);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/bodybuildingFoodList.jsp");
		dispatcher.forward(request, response);
	}
}