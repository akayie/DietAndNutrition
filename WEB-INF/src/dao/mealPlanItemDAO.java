package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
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
            String sql = "INSERT INTO energy_foods(name, calories, protein, carbs, fat, description, image_path) VALUES (?, ?, ?, ?,?,?,?)";
            ps = com.prepareStatement(sql);
            ps.setString(1, mea.getName());
            ps.setDouble(2,mea.getCalories());
            ps.setDouble(3,mea.getProtein());
            ps.setDouble(4, mea.getCarbs());
            ps.setDouble(5, mea.getFat());
            ps.setString(6,mea.getDescription());
            ps.setString(7,mea.getImage_path());
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public mealPlanItem getEnergyFood(String id) {
    	mealPlanItem mea = null;
        try {
            com = DBConnection.getConnection();
            System.out.println("ID in GET food" +id);
            String sql = "SELECT * FROM energy_foods WHERE id = ?";
            ps = com.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
            	mea = new mealPlanItem();
            	mea.setId(rs.getInt("id"));
            	mea.setName(rs.getString("name"));
            	mea.setCalories(rs.getDouble("calories"));
            	mea.setProtein(rs.getDouble("protein"));
            	mea.setCarbs(rs.getDouble("carbs"));
            	mea.setFat(rs.getDouble("fat"));
            	mea.setDescription(rs.getString("description"));
            	mea.setImage_path(rs.getString("image_path"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        System.out.println("New FOOD " +mea.getCalories());

        return mea;
    }

    public ArrayList<mealPlanItem> get() {
        ArrayList<mealPlanItem> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM energy_foods";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
            	mealPlanItem mea = new mealPlanItem();
            	mea.setId(rs.getInt("id"));
            	mea.setName(rs.getString("name"));
            	mea.setCalories(rs.getDouble("calories"));
            	mea.setProtein(rs.getDouble("protein"));
            	mea.setCarbs(rs.getDouble("carbs"));
            	mea.setFat(rs.getDouble("fat"));
            	mea.setDescription(rs.getString("description"));
            	mea.setImage_path(rs.getString("image_path"));
            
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
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "UPDATE energy_foods SET name=?, calories=?, protein=?, carbs=?, fat=?, description=?, image_path=? WHERE id=?";
            ps = com.prepareStatement(sql);
            ps.setString(1, mea.getName());
            ps.setDouble(2, mea.getCalories());
            ps.setDouble(3, mea.getProtein());
            ps.setDouble(4, mea.getCarbs());
            ps.setDouble(5, mea.getFat());
            ps.setString(6, mea.getDescription());
            ps.setString(7, mea.getImage_path());
            ps.setInt(8, mea.getId()); // better to use setInt instead of string concat
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources(); // Always close connections
        }
        return flag;
    }

//	FOr Delete Method
    public boolean delete(String id) {
        boolean flag = false;
        try (Connection com = DBConnection.getConnection();
             PreparedStatement ps = com.prepareStatement("DELETE FROM energy_foods WHERE id=?")) {
            
            ps.setInt(1, Integer.parseInt(id));
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return flag;
    }


}
