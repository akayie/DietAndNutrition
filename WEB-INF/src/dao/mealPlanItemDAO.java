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


 	
 // mealPlanItemDAO.java
 	public ArrayList<mealPlanItem> getByDisease(int diseaseId) {
 	    ArrayList<mealPlanItem> list = new ArrayList<>();
 	    Connection con = null;
 	    PreparedStatement ps = null;
 	    ResultSet rs = null;

 	    try {
 	        con = DBConnection.getConnection();
 	        String sql = "SELECT * FROM meal_plan_items WHERE disease_id=?";
 	        ps = con.prepareStatement(sql);
 	        ps.setInt(1, diseaseId);
 	        rs = ps.executeQuery();

 	        while (rs.next()) {
 	            mealPlanItem m = new mealPlanItem();
 	            m.setId(rs.getInt("id"));
 	            m.setDisease_id(rs.getInt("disease_id"));
 	            m.setEnergyFood_id(rs.getInt("energy_food_id"));
 	            m.setBodyBuildingFood_id(rs.getInt("bodybuilding_food_id"));
 	            m.setProtectiveFood_id(rs.getInt("protective_Food_id"));
 	            m.setMeal_time(rs.getString("meal_time"));
 	            m.setNote(rs.getString("note"));
 	            list.add(m);
 	        }
 	    } catch (Exception e) {
 	        e.printStackTrace();
 	    } finally {
 	        try {
 	            if (rs != null) rs.close();
 	            if (ps != null) ps.close();
 	            if (con != null) con.close();
 	        } catch (Exception e) { e.printStackTrace(); }
 	    }
 	    return list;
 	}


 	public int getCountByType(String mealType, int diseaseId) {
 	    int count = 0;
 	    try {
            com = DBConnection.getConnection();
 	        String sql = "SELECT COUNT(*) FROM meal_plan_items WHERE meal_time = ? AND disease_id = ?";
 	        PreparedStatement ps = com.prepareStatement(sql);
 	        ps.setString(1, mealType);
 	        ps.setInt(2, diseaseId);
 	        ResultSet rs = ps.executeQuery();
 	        if(rs.next()) {
 	            count = rs.getInt(1);
 	        }
 	    } catch(Exception e) {
 	        e.printStackTrace();
 	    }
 	    return count;
 	}
 	  public boolean logMeal(int userId, int mealItemId, String mealType) {
 	        try {
 	            com = DBConnection.getConnection();

 	            // Check for existing log to prevent duplicate entries
 	            String checkSql = "SELECT COUNT(*) FROM intake_log WHERE user_id = ? AND meal_item_id = ? AND log_date = CURDATE()";
 	            PreparedStatement checkStmt = com.prepareStatement(checkSql);
 	            checkStmt.setInt(1, userId);
 	            checkStmt.setInt(2, mealItemId);
 	            ResultSet rs = checkStmt.executeQuery();

 	            if (rs.next() && rs.getInt(1) > 0) {
 	                return false; // Already logged today
 	            }

 	            // Insert new log
 	            String sql = "INSERT INTO intake_log (user_id, meal_item_id, meal_type, log_date) VALUES (?, ?, ?, CURDATE())";
 	            PreparedStatement ps = com.prepareStatement(sql);
 	            ps.setInt(1, userId);
 	            ps.setInt(2, mealItemId);
 	            ps.setString(3, mealType);
 	            return ps.executeUpdate() > 0;
 	        } catch(Exception e) {
 	            e.printStackTrace();
 	        }
 	        return false;
 	    }

	

}
