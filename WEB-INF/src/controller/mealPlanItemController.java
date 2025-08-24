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
import javax.servlet.http.HttpSession;

import dao.mealPlanItemDAO;
import dao.DiseaseDAO;
import dao.EnergyFoodDAO;
import dao.BodyBuildingFoodDAO;
import dao.ProtectiveFoodDAO;

import model.Disease;
import model.EnergyFood;
import model.FormDataMealPlanItem;
import model.BodyBuildingFood;
import model.ProtectiveFood;

import model.mealPlanItem;

@WebServlet("/MealPlanItemController")
public class mealPlanItemController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		System.out.println("in the doGEt method");

		String id = request.getParameter("id");
		System.out.println("ID =" + id);
		String action = request.getParameter("action");
		System.out.println("Action =" + action);
		

			if (action.equals("EDIT")) {
			System.out.println("action edit");
			int mid=Integer.parseInt(request.getParameter("id").trim());
			System.out.println("Meal Item ID In Edit="+id);
			DiseaseDAO ddao=new DiseaseDAO();
			EnergyFoodDAO edao = new EnergyFoodDAO();
			BodyBuildingFoodDAO bdao = new BodyBuildingFoodDAO();
			ProtectiveFoodDAO pdao = new ProtectiveFoodDAO();
			mealPlanItem mea = mdao.getmealplanitems(id);
			ArrayList<String> formList=new ArrayList<String>();
			formList.add(mea.getId()+"");
			Disease d = ddao.getDisease(mea.getDisease_id() + "");
			EnergyFood e = edao.getEnergyFood(mea.getEnergyFood_id() + "");
			BodyBuildingFood b = bdao.getBodyBuildingFood(mea.getBodyBuildingFood_id() + "");
			ProtectiveFood p = pdao.getProtectiveFood(mea.getProtectiveFood_id() + "");
			FormDataMealPlanItem mpObj=new FormDataMealPlanItem();
			mpObj.setMpId(mid);
			mpObj.setdId(mea.getDisease_id());
			mpObj.seteId(mea.getEnergyFood_id());
			mpObj.setbId(mea.getBodyBuildingFood_id());
			mpObj.setpId(mea.getProtectiveFood_id());
			mpObj.setDiseaseName(d.getName());
			mpObj.setEnergyFoodName(e.getName());
			mpObj.setBodyFoodName(b.getName()); 
			mpObj.setProtectiveFoodName(p.getName());
			mpObj.setMealTime(mea.getMeal_time());
			mpObj.setNote(mea.getNote());
			/*
			 * int mid=Integer.parseInt(request.getParameter("id").trim()); String
			 * diseasename=request.getParameter("diseasename"); String
			 * energy=request.getParameter("energy"); String
			 * body=request.getParameter("body"); String
			 * protect=request.getParameter("protect"); String
			 * note=request.getParameter("note"); String
			 * mealtime=request.getParameter("mealtime"); System.out.println(((Object)
			 * mid).getClass().getName()); System.out.print("disease name:"+diseasename);
			 * 
			 * mealPlanItem mea = mdao.getmealplanitems(id);
			 */
			
			request.setAttribute("mealItems", mpObj);
			RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/editmealPlanitemform.jsp");
			dispatcher.forward(request, response);
		}
		else if(action.equals("save")) {
			System.out.println("in the save/Edit method");
			String disease_id = request.getParameter("diseaseid" );
			System.out.println("disease_id:"+disease_id);
			String energyFood_id = request.getParameter("energyFood_id" );
			String bodyBuildingFood_id = request.getParameter("bodyBuildingFood_id" );
			String protectiveFood_id = request.getParameter("protectiveFood_id" );

			String note = request.getParameter("note");
			System.out.println("note:"+note);
			String meal_time = request.getParameter("meal_time");

			
			System.out.println("energyFood_id=" + energyFood_id);
			System.out.println("bodyBuildingFood_id=" + bodyBuildingFood_id);
			System.out.println("protectiveFood_id=" +protectiveFood_id);

			String mealid = request.getParameter("id");
			System.out.println("MPIID"+mealid);
			mealPlanItem mea = new mealPlanItem();
			mea.setDisease_id(Integer.parseInt(disease_id));
			mea.setEnergyFood_id(Integer.parseInt(energyFood_id));
			mea.setBodyBuildingFood_id(Integer.parseInt(bodyBuildingFood_id));
			mea.setProtectiveFood_id(Integer.parseInt(protectiveFood_id));

			mea.setNote(note);
			mea.setMeal_time(meal_time);
					
			if (mealid == null || mealid.trim().isEmpty()) {
				 
						
		        mdao.save(mea);
		        request.setAttribute("MSG", "Successfully Saved!");
			    }
			

			else {

				if (mealid != null && !mealid.trim().isEmpty()) {
				    mea.setId(Integer.parseInt(mealid)); // safely convert id to int and set it on the student object
				    if(mdao.edit(mea)) //Edit
						
						request.setAttribute("MSG", "Successfully Edited");  
				}

				
			}
			

			ListmealPlanItem(request, response);
		}
		else if(action.equals("DELETE")) //Delete
			if(mdao.delete(id)) {
				request.setAttribute("MSG", "Successfully Deleted");
				ListmealPlanItem(request, response);
			}
		
	}

	mealPlanItemDAO mdao = new mealPlanItemDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		System.out.println("in the dopost method");
		String disease_id = request.getParameter("diseaseid" );
		System.out.println("disease_id:"+disease_id);
		String energyFood_id = request.getParameter("energyFood_id" );
		String bodyBuildingFood_id = request.getParameter("bodyBuildingFood_id" );
		String protectiveFood_id = request.getParameter("protectiveFood_id" );

		String note = request.getParameter("note");
		System.out.println("note:"+note);
		String meal_time = request.getParameter("meal_time");

		
		System.out.println("energyFood_id=" + energyFood_id);
		System.out.println("bodyBuildingFood_id=" + bodyBuildingFood_id);
		System.out.println("protectiveFood_id=" +protectiveFood_id);

		String id = request.getParameter("id");
		System.out.println("MPIID"+id);
		mealPlanItem mea = new mealPlanItem();
		mea.setDisease_id(Integer.parseInt(disease_id));
		mea.setEnergyFood_id(Integer.parseInt(energyFood_id));
		mea.setBodyBuildingFood_id(Integer.parseInt(bodyBuildingFood_id));
		mea.setProtectiveFood_id(Integer.parseInt(protectiveFood_id));

		mea.setNote(note);
		mea.setMeal_time(meal_time);
				
		if (id == null || id.trim().isEmpty()) {
			 
					
	        mdao.save(mea);
	        request.setAttribute("MSG", "Successfully Saved!");
		    }
		

		else {

			if (id != null && !id.trim().isEmpty()) {
			    mea.setId(Integer.parseInt(id)); // safely convert id to int and set it on the student object
			    if(mdao.edit(mea)) //Edit
					
					request.setAttribute("MSG", "Successfully Edited");  
			}

			
		}
		

		ListmealPlanItem(request, response);
	}

	private void ListmealPlanItem(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ArrayList<mealPlanItem> list = mdao.get();
		request.setAttribute("mealPlanItemList", list);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/view/admin/mealPlanitemList.jsp");
		dispatcher.forward(request, response);
	}
	
	
}