package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.Disease;
import util.DBConnection;

public class DiseaseDAO {
    private Connection com;
    private ResultSet rs;
    private PreparedStatement ps;

    public boolean save(Disease dis) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "INSERT INTO Diseases(name) VALUES (?)";
            ps = com.prepareStatement(sql);
            ps.setString(1, dis.getName());
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public Disease getDisease(String id) {
        Disease dis = null;
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM Diseases WHERE id = ?";
            ps = com.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                dis = new Disease();
                dis.setId(rs.getInt("id"));
                dis.setName(rs.getString("name"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return dis;
    }

    public ArrayList<Disease> get() {
        ArrayList<Disease> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM Diseases";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Disease dis = new Disease();
                dis.setId(rs.getInt("id"));
                dis.setName(rs.getString("name"));
                list.add(dis);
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
	public boolean edit(Disease dis) {
		// TODO Auto-generated method stub
		 boolean flag = false;
	        try {
	            com = DBConnection.getConnection();
	            System.out.println("Database connection in edit Method");
	            String sql = "Update Diseases set name=? where id=?";
	            ps = com.prepareStatement(sql);
	            ps.setString(1, dis.getName());
	            ps.setString(2, dis.getId() + ""); //+"" string pyaung ///  ps.setString(4, String.valueOf(stu.getId()));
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
	            String sql = "Delete From Diseases where id=?";
	            ps = com.prepareStatement(sql);
	            ps.setString(1,id); //+"" string pyaung ///  ps.setString(4, String.valueOf(stu.getId()));
	            int row = ps.executeUpdate();
	            flag = row > 0;
	        } catch (Exception e) {
	            e.printStackTrace(); // Log the error properly
	        } 
	        return flag;
	}
}
