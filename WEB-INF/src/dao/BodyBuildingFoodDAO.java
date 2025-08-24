package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.BodyBuildingFood;
import model.EnergyFood;
import util.DBConnection;

public class BodyBuildingFoodDAO {
    private Connection com;
    private ResultSet rs;
    private PreparedStatement ps;

    public boolean save(BodyBuildingFood bbf) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "INSERT INTO bodybuilding_foods(name, calories, protein, description, image_path) VALUES (?, ?, ?, ?,?)";
            ps = com.prepareStatement(sql);
            ps.setString(1, bbf.getName());
            ps.setDouble(2,bbf.getCalories());
            ps.setDouble(3,bbf.getProtein());
            ps.setString(4,bbf.getDescription());
            ps.setString(5,bbf.getImage_path());
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public BodyBuildingFood getBodyBuildingFood(String id) {
    	BodyBuildingFood bbf = null;
        try {
            com = DBConnection.getConnection();
            System.out.println("ID in GET food" +id);
            String sql = "SELECT * FROM bodybuilding_foods WHERE id = ?";
            ps = com.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                bbf = new BodyBuildingFood();
                bbf.setId(rs.getInt("id"));
                bbf.setName(rs.getString("name"));
                bbf.setCalories(rs.getDouble("calories"));
                bbf.setProtein(rs.getDouble("protein"));
                bbf.setDescription(rs.getString("description"));
                bbf.setImage_path(rs.getString("image_path"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        System.out.println("New FOOD " +bbf.getCalories());

        return bbf;
    }

    public ArrayList<BodyBuildingFood> get() {
        ArrayList<BodyBuildingFood> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM bodybuilding_foods";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
            	BodyBuildingFood bbf = new BodyBuildingFood();
                bbf.setId(rs.getInt("id"));
                bbf.setName(rs.getString("name"));
                bbf.setCalories(rs.getDouble("calories"));
                bbf.setProtein(rs.getDouble("protein"));
                bbf.setDescription(rs.getString("description"));
                bbf.setImage_path(rs.getString("image_path"));
            
                list.add(bbf);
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
    public boolean edit(BodyBuildingFood bbf) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "UPDATE bodybuilding_foods SET name=?, calories=?, protein=?, description=?, image_path=? WHERE id=?";
            ps = com.prepareStatement(sql);
            ps.setString(1, bbf.getName());
            ps.setDouble(2, bbf.getCalories());
            ps.setDouble(3, bbf.getProtein());
            ps.setString(4, bbf.getDescription());
            ps.setString(5, bbf.getImage_path());
            ps.setInt(6, bbf.getId()); // better to use setInt instead of string concat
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
             PreparedStatement ps = com.prepareStatement("DELETE FROM bodybuilding_foods WHERE id=?")) {
            
            ps.setInt(1, Integer.parseInt(id));
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return flag;
    }


    // Get paginated ProtectiveFood records
      public ArrayList<BodyBuildingFood> getPaginated(int start, int total) {
          ArrayList<BodyBuildingFood> list = new ArrayList<>();
          String sql = "SELECT * FROM bodybuilding_foods LIMIT ? OFFSET ?";

          try (Connection com = DBConnection.getConnection();
               PreparedStatement ps = com.prepareStatement(sql)) {

              ps.setInt(1, total);
              ps.setInt(2, start);

              try (ResultSet rs = ps.executeQuery()) {
                  while (rs.next()) {
                	  BodyBuildingFood bbf = new BodyBuildingFood();
                	  bbf.setId(rs.getInt("id"));
                	  bbf.setName(rs.getString("name"));
                      bbf.setCalories(rs.getDouble("calories"));
                      bbf.setProtein(rs.getDouble("protein"));
                      bbf.setDescription(rs.getString("description"));
                      bbf.setImage_path(rs.getString("image_path"));
                      list.add(bbf);
                  }
              }

          } catch (Exception e) {
              e.printStackTrace();
          }
          return list;
      }

      // Count total records for ProtectiveFood
      public int getNoOfRecords() {
          int total = 0;
          String sql = "SELECT COUNT(*) FROM bodybuilding_foods";

          try (Connection com = DBConnection.getConnection();
               PreparedStatement ps = com.prepareStatement(sql);
               ResultSet rs = ps.executeQuery()) {

              if (rs.next()) {
                  total = rs.getInt(1);
              }

          } catch (SQLException e) {
              e.printStackTrace();
          }
          return total;
      }
      
}
