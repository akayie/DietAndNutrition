package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.Preference;
import util.DBConnection;

public class PreferenceDAO {
    private Connection com;
    private ResultSet rs;
    private PreparedStatement ps;

    public boolean save(Preference pre) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "INSERT INTO Preference(name) VALUES (?)";
            ps = com.prepareStatement(sql);
            ps.setString(1, pre.getName());
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public Preference getPreference(String id) {
        Preference pre = null;
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM Preference WHERE id = ?";
            ps = com.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                pre = new Preference();
                pre.setId(rs.getInt("id"));
                pre.setName(rs.getString("name"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return pre;
    }

    public ArrayList<Preference> get() {
        ArrayList<Preference> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM Preference";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Preference pre = new Preference();
                pre.setId(rs.getInt("id"));
                pre.setName(rs.getString("name"));
                list.add(pre);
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
	public boolean edit(Preference pre) {
		// TODO Auto-generated method stub
		 boolean flag = false;
	        try {
	            com = DBConnection.getConnection();
	            System.out.println("Database connection in edit Method");
	            String sql = "Update Preference set name=? where id=?";
	            ps = com.prepareStatement(sql);
	            ps.setString(1, pre.getName());
	            ps.setString(2, pre.getId() + ""); //+"" string pyaung ///  ps.setString(4, String.valueOf(stu.getId()));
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
	            String sql = "Delete From Preference where id=?";
	            ps = com.prepareStatement(sql);
	            ps.setString(1,id); //+"" string pyaung ///  ps.setString(4, String.valueOf(stu.getId()));
	            int row = ps.executeUpdate();
	            flag = row > 0;
	        } catch (Exception e) {
	            e.printStackTrace(); // Log the error properly
	        } 
	        return flag;
	}

//Get paginated preferences
public ArrayList<Preference> get(int start, int total) {
 ArrayList<Preference> list = new ArrayList<>();
 try (Connection com = DBConnection.getConnection()) {
     String sql = "SELECT * FROM Preference LIMIT ? OFFSET ?";
     ps = com.prepareStatement(sql);
     ps.setInt(1, total);  // number of records per page
     ps.setInt(2, start);  // offset
     rs = ps.executeQuery();
     while (rs.next()) {
         Preference pre = new Preference();
         pre.setId(rs.getInt("id"));
         pre.setName(rs.getString("name"));
         list.add(pre);
     }
 } catch (Exception e) {
     e.printStackTrace();
 }
 return list;
}

//Count total records
public int getTotalRecords() {
 int total = 0;
 try (Connection com = DBConnection.getConnection()) {
     String sql = "SELECT COUNT(*) FROM Preference";
     ps = com.prepareStatement(sql);
     rs = ps.executeQuery();
     if (rs.next()) {
         total = rs.getInt(1);
     }
 } catch (SQLException e) {
     e.printStackTrace();
 }
 return total;
}
}
