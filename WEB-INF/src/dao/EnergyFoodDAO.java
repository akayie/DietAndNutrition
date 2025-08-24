package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.EnergyFood;
import model.ProtectiveFood;
import util.DBConnection;

public class EnergyFoodDAO {
    private Connection com;
    private ResultSet rs;
    private PreparedStatement ps;

    public boolean save(EnergyFood ene) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "INSERT INTO energy_foods(name, calories, protein, carbs, fat, description, image_path) VALUES (?, ?, ?, ?,?,?,?)";
            ps = com.prepareStatement(sql);
            ps.setString(1, ene.getName());
            ps.setDouble(2,ene.getCalories());
            ps.setDouble(3,ene.getProtein());
            ps.setDouble(4, ene.getCarbs());
            ps.setDouble(5, ene.getFat());
            ps.setString(6,ene.getDescription());
            ps.setString(7,ene.getImage_path());
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public EnergyFood getEnergyFood(String id) {
    	EnergyFood ene = null;
        try {
            com = DBConnection.getConnection();
            System.out.println("ID in GET food" +id);
            String sql = "SELECT * FROM energy_foods WHERE id = ?";
            ps = com.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                ene = new EnergyFood();
                ene.setId(rs.getInt("id"));
                ene.setName(rs.getString("name"));
                ene.setCalories(rs.getDouble("calories"));
                ene.setProtein(rs.getDouble("protein"));
                ene.setCarbs(rs.getDouble("carbs"));
                ene.setFat(rs.getDouble("fat"));
                ene.setDescription(rs.getString("description"));
                ene.setImage_path(rs.getString("image_path"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        System.out.println("New FOOD " +ene.getCalories());

        return ene;
    }

    public ArrayList<EnergyFood> get() {
        ArrayList<EnergyFood> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM energy_foods";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
            	EnergyFood ene = new EnergyFood();
                ene.setId(rs.getInt("id"));
                ene.setName(rs.getString("name"));
                ene.setCalories(rs.getDouble("calories"));
                ene.setProtein(rs.getDouble("protein"));
                ene.setCarbs(rs.getDouble("carbs"));
                ene.setFat(rs.getDouble("fat"));
                ene.setDescription(rs.getString("description"));
                ene.setImage_path(rs.getString("image_path"));
            
                list.add(ene);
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
    public boolean edit(EnergyFood ene) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "UPDATE energy_foods SET name=?, calories=?, protein=?, carbs=?, fat=?, description=?, image_path=? WHERE id=?";
            ps = com.prepareStatement(sql);
            ps.setString(1, ene.getName());
            ps.setDouble(2, ene.getCalories());
            ps.setDouble(3, ene.getProtein());
            ps.setDouble(4, ene.getCarbs());
            ps.setDouble(5, ene.getFat());
            ps.setString(6, ene.getDescription());
            ps.setString(7, ene.getImage_path());
            ps.setInt(8, ene.getId()); // better to use setInt instead of string concat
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

    // Get paginated ProtectiveFood records
      public ArrayList<EnergyFood> getPaginated(int start, int total) {
          ArrayList<EnergyFood> list = new ArrayList<>();
          String sql = "SELECT * FROM energy_foods LIMIT ? OFFSET ?";

          try (Connection com = DBConnection.getConnection();
               PreparedStatement ps = com.prepareStatement(sql)) {

              ps.setInt(1, total);
              ps.setInt(2, start);

              try (ResultSet rs = ps.executeQuery()) {
                  while (rs.next()) {
                	  EnergyFood ene = new EnergyFood();
                	  ene.setId(rs.getInt("id"));
                      ene.setName(rs.getString("name"));
                      ene.setCalories(rs.getDouble("calories"));
                      ene.setProtein(rs.getDouble("protein"));
                      ene.setCarbs(rs.getDouble("carbs"));
                      ene.setFat(rs.getDouble("fat"));
                      ene.setDescription(rs.getString("description"));
                      ene.setImage_path(rs.getString("image_path"));
                      list.add(ene);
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
          String sql = "SELECT COUNT(*) FROM energy_foods";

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
