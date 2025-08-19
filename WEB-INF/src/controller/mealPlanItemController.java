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

import dao.mealPlanItemDAO;
import model.mealPlanItem;

@WebServlet("/MealPlanItemController")
@MultipartConfig

public class mealPlanItemController extends HttpServlet {
	mealPlanItemDAO mdao = new mealPlanItemDAO();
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
			
			mealPlanItem mea = mdao.getmealPlanItem(id);
			request.setAttribute("food", mea);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/mealPlanItemForm.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(mdao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListmealPalnItem(request, response);
			}
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
		mealPlanItem mea = new mealPlanItem();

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
		    mea.setImage_path(request.getParameter("oldImage"));
		    
		    }else {String filePath = savePath + File.separator + fileName;
		    filePart.write(filePath);

		    String relativePath = SAVE_DIR + "/" + fileName;
		    mea.setImage_path(relativePath);
		    	
		    }
	    
	    // set EnergyFood object
	    mea.setName(name);
	    mea.setCalories(Double.parseDouble(calories));
	    mea.setProtein(Double.parseDouble(protein));
	    mea.setCarbs(Double.parseDouble(carbs));
	    mea.setFat(Double.parseDouble(fat));
	    mea.setDescription(description);
	   
	    
	    if (id == null || id.trim().isEmpty()) {
	        // insert
	        if (mdao.save(mea)) {
	            request.setAttribute("MSG", "Successfully Saved!");
	        }
	    } else {
	        mea.setId(Integer.parseInt(id));
	        if (mdao.edit(mea)) {
	            request.setAttribute("MSG", "Successfully Edited");
	        }
	    }

	    ListEnergyfood(request, response);
	}


	private void ListEnergyfood(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ArrayList<mealPlanItem> list = mdao.get();
		request.setAttribute("mealPlanItemList", list);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/mealPlanItemList.jsp");
		dispatcher.forward(request, response);
	}
}