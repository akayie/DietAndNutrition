package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import model.Preference;
import model.ProtectiveFood;
import util.DBConnection;

public class ProtectiveFoodDAO {
    private Connection com;
    private ResultSet rs;
    private PreparedStatement ps;

    public boolean save(ProtectiveFood pro) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "INSERT INTO protective_foods(name, calories, fiber, sugar, vitamin, minerals, description, image_path) VALUES (?, ?, ?, ?,?,?,?,?)";
            ps = com.prepareStatement(sql);
            ps.setString(1, pro.getName());
            ps.setDouble(2,pro.getCalories());
            ps.setDouble(3,pro.getFiber());
            ps.setDouble(4, pro.getSugar());
            ps.setString(5, pro.getVitamin());
            ps.setString(6, pro.getMinerals());
            ps.setString(7,pro.getDescription());
            ps.setString(8,pro.getImage_path());
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public ProtectiveFood getProtectiveFood(String id) {
    	ProtectiveFood pro = null;
        try {
            com = DBConnection.getConnection();
            System.out.println("ID in GET food" +id);
            String sql = "SELECT * FROM protective_foods WHERE id = ?";
            ps = com.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                pro = new ProtectiveFood();
                pro.setId(rs.getInt("id"));
                pro.setName(rs.getString("name"));
                pro.setCalories(rs.getDouble("calories"));
                pro.setFiber(rs.getDouble("fiber"));
                pro.setSugar(rs.getDouble("sugar"));
                pro.setVitamin(rs.getString("vitamin"));
                pro.setMinerals(rs.getString("minerals"));
                pro.setDescription(rs.getString("description"));
                pro.setImage_path(rs.getString("image_path"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        System.out.println("New FOOD " +pro.getCalories());

        return pro;
    }

    public ArrayList<ProtectiveFood> get() {
        ArrayList<ProtectiveFood> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM protective_foods";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
            	ProtectiveFood pro = new ProtectiveFood();
                pro.setId(rs.getInt("id"));
                pro.setName(rs.getString("name"));
                pro.setCalories(rs.getDouble("calories"));
                pro.setFiber(rs.getDouble("fiber"));
                pro.setSugar(rs.getDouble("sugar"));
                pro.setVitamin(rs.getString("vitamin"));
                pro.setMinerals(rs.getString("minerals"));
                pro.setDescription(rs.getString("description"));
                pro.setImage_path(rs.getString("image_path"));
            
                list.add(pro);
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
    public boolean edit(ProtectiveFood pro) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "UPDATE protective_foods SET name=?, calories=?, fiber=?, sugar=?, vitamin=?, minerals=?, description=?, image_path=? WHERE id=?";
            ps = com.prepareStatement(sql);
            ps.setString(1, pro.getName());
            ps.setDouble(2, pro.getCalories());
            ps.setDouble(3, pro.getFiber());
            ps.setDouble(4, pro.getSugar());
            ps.setString(5, pro.getVitamin());
            ps.setString(6, pro.getMinerals());
            ps.setString(7, pro.getDescription());
            ps.setString(8, pro.getImage_path());
            ps.setInt(9, pro.getId()); // better to use setInt instead of string concat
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
             PreparedStatement ps = com.prepareStatement("DELETE FROM protective_foods WHERE id=?")) {
            
            ps.setInt(1, Integer.parseInt(id));
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return flag;
    }


  // Get paginated ProtectiveFood records
    public ArrayList<ProtectiveFood> getPaginated(int start, int total) {
        ArrayList<ProtectiveFood> list = new ArrayList<>();
        String sql = "SELECT * FROM protective_foods LIMIT ? OFFSET ?";

        try (Connection com = DBConnection.getConnection();
             PreparedStatement ps = com.prepareStatement(sql)) {

            ps.setInt(1, total);
            ps.setInt(2, start);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProtectiveFood pro = new ProtectiveFood();
                    pro.setId(rs.getInt("id"));
                    pro.setName(rs.getString("name"));
                    pro.setCalories(rs.getDouble("calories"));
                    pro.setFiber(rs.getDouble("fiber"));
                    pro.setSugar(rs.getDouble("sugar"));
                    pro.setVitamin(rs.getString("vitamin"));
                    pro.setMinerals(rs.getString("minerals"));
                    pro.setDescription(rs.getString("description"));
                    pro.setImage_path(rs.getString("image_path"));
                    list.add(pro);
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
        String sql = "SELECT COUNT(*) FROM protective_foods";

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