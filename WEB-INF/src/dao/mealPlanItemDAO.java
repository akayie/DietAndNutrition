package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.users;
import model.mealPlanItem;

import util.DBConnection;

public class mealPlanItemDAO {
    private Connection com;
    private ResultSet rs;
    private PreparedStatement ps;

    public boolean save(mealPlanItem mea) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "INSERT INTO meal_plan_items(disease_id,energy_food_id,bodybuilding_food_id,protective_food_id,note,meal_time) VALUES (?,?,?,?,?,?)";
            ps = com.prepareStatement(sql);
            ps.setInt(1, mea.getDisease_id());
            ps.setInt(2, mea.getEnergyFood_id());
            ps.setInt(3, mea.getBodyBuildingFood_id());
            ps.setInt(4, mea.getProtectiveFood_id());
            ps.setString(5, mea.getNote());
            ps.setString(6, mea.getMeal_time());
            

            
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public mealPlanItem getmealplanitems(String id) {
    	mealPlanItem mea = null;
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM meal_plan_items where id="+id;
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            if (rs.next()) {
            	mea = new mealPlanItem();
            	mea.setId(rs.getInt("id"));
            	mea.setDisease_id(rs.getInt("disease_id"));
            	mea.setEnergyFood_id(rs.getInt("energy_food_id"));
            	mea.setBodyBuildingFood_id(rs.getInt("bodybuilding_food_id"));
            	mea.setProtectiveFood_id(rs.getInt("protective_food_id"));
            	mea.setNote(rs.getString("note"));
            	mea.setMeal_time(rs.getString("meal_time"));
            	
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return mea;
    }
	mealPlanItem mea;

    public ArrayList<mealPlanItem> get() {
        ArrayList<mealPlanItem> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM Meal_Plan_Items";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
            	mea= new mealPlanItem();

            	mea.setId(rs.getInt("id"));
            	mea.setDisease_id(rs.getInt("disease_id"));
            	mea.setEnergyFood_id(rs.getInt("energy_food_id"));
            	mea.setBodyBuildingFood_id(rs.getInt("bodybuilding_food_id"));
            	mea.setProtectiveFood_id(rs.getInt("protective_food_id"));
            	mea.setNote(rs.getString("note"));
            	mea.setMeal_time(rs.getString("meal_time"));

                list.add(mea);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } 
        return list;
    }

    // Utility method to close all DB resources safely
    private void closeResources() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (com != null) com.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
 //For Edit Method
	public boolean edit(mealPlanItem mea) {
		// TODO Auto-generated method stub
		 boolean flag = false;
	        try {
	            com = DBConnection.getConnection();
	            System.out.println("Database connection in edit Method");
	            String sql = "Update meal_plan_items set disease_id=?, energy_food_id=?, bodybuilding_food_id=?, protective_food_id=?, note=?, meal_time=?  where id=?";
	            ps = com.prepareStatement(sql);
	            ps.setInt(1, mea.getDisease_id());
	            ps.setInt(2, mea.getEnergyFood_id());
	            ps.setInt(3, mea.getBodyBuildingFood_id());
	            ps.setInt(4, mea.getProtectiveFood_id());
	            ps.setString(5, mea.getNote());
	            ps.setString(6, mea.getMeal_time());
	            ps.setInt(7, mea.getId()); //+"" string pyaung ///  ps.setString(4, String.valueOf(stu.getId()));
	            int row = ps.executeUpdate();
	            flag = row > 0;
	        } catch (Exception e) {
	            e.printStackTrace(); // Log the error properly
	        } 
	        return flag;
		
	}
//	FOr Delete Method
 	public boolean delete(String id) {
		// TODO Auto-generated method stub
 		 boolean flag = false;
	        try {
	            com = DBConnection.getConnection();
	            System.out.println("Database connection in delete Method");
	            String sql = "Delete From meal_plan_items where id=?";
	            ps = com.prepareStatement(sql);
	            ps.setString(1,id); //+"" string pyaung ///  ps.setString(4, String.valueOf(stu.getId()));
	            int row = ps.executeUpdate();
	            if(row>0)flag=true;
	        } catch (Exception e) {
	            e.printStackTrace(); // Log the error properly
	        } 
	        return flag;
	}
 	
}
