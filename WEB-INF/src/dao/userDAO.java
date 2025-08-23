package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.users;
import model.Disease;

import util.DBConnection;

public class userDAO {
    private Connection com;
    private ResultSet rs;
    private PreparedStatement ps;

    public boolean save(users use) {
        boolean flag = false;
        try {
            com = DBConnection.getConnection();
            String sql = "INSERT INTO users(name,email,password,age,gender,height,weight,disease_id,preference,goals) VALUES (?,?,?,?,?,?,?,?,?,?)";
            ps = com.prepareStatement(sql);
            ps.setString(1, use.getName());
            ps.setString(2, use.getEmail());
            ps.setString(3, use.getPassword());
            ps.setInt(4, use.getAge());
            ps.setString(5, use.getGender());
            ps.setDouble(6, use.getHeight());
            ps.setDouble(7, use.getWeight());
            ps.setInt(8, use.getDisease_id());
            ps.setString(9, use.getPreference());
            ps.setInt(10, use.getGoals());

            
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the error properly
        }
        return flag;
    }

    public users getUser(String id) {
    	users use = null;
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM users";
            ps = com.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
            	use = new users();
            	use.setId(rs.getInt("id"));
            	use.setName(rs.getString("name"));
            	use.setEmail(rs.getString("email"));
            	use.setPassword(rs.getString("password"));
            	use.setAge(rs.getInt("age"));
            	use.setGender(rs.getString("gender"));
            	use.setHeight(rs.getDouble("height"));
            	use.setWeight(rs.getDouble("weight"));
            	use.setDisease_id(rs.getInt("disease_id"));
            	use.setGoals(rs.getInt("goals"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return use;
    }

    public ArrayList<users> get() {
        ArrayList<users> list = new ArrayList<>();
        try {
            com = DBConnection.getConnection();
            String sql = "SELECT * FROM users";
            ps = com.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
            	users use = new users();
                use.setId(rs.getInt("id"));
                use.setName(rs.getString("name"));
            	use.setEmail(rs.getString("email"));
            	use.setPassword(rs.getString("password"));
            	use.setAge(rs.getInt("age"));
            	use.setGender(rs.getString("gender"));
            	use.setHeight(rs.getDouble("height"));
            	use.setWeight(rs.getDouble("weight"));
            	use.setDisease_id(rs.getInt("disease_id"));
            	use.setPreference(rs.getString("preference"));
            	use.setGoals(rs.getInt("goals"));

                list.add(use);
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
	public boolean edit(users use) {
		// TODO Auto-generated method stub
		 boolean flag = false;
	        try {
	            com = DBConnection.getConnection();
	            System.out.println("Database connection in edit Method");
	            String sql = "Update users set name=? email=? password=? age=? gender=? height=? weight=? disease_id=?  preference_id=? goals=? where id=?";
	            ps = com.prepareStatement(sql);
	            ps.setString(1, use.getName());
	            ps.setString(2, use.getEmail());
	            ps.setString(3, use.getPassword());
	            ps.setInt(4, use.getAge());
	            ps.setString(5, use.getGender());
	            ps.setDouble(6, use.getHeight());
	            ps.setDouble(7, use.getWeight());
	            ps.setInt(8, use.getDisease_id());
	            ps.setString(9, use.getPreference());  // preference column
	            ps.setInt(10, use.getGoals());
	            ps.setInt(11, use.getId()); //+"" string pyaung ///  ps.setString(4, String.valueOf(stu.getId()));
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
	            String sql = "Delete From users where id=?";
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
