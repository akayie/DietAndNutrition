package dao;

import java.sql.*;
import util.DBConnection;

public class DietLogDAO {
	public boolean logStatus(int userId, String foodName, String status){
	    boolean flag = false;
	    try(Connection con = DBConnection.getConnection()){
	        String sql = "INSERT INTO diet_log(user_id, date, food_name, status) VALUES(?, CURDATE(), ?, ?)";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, userId);
	        ps.setString(2, foodName);
	        ps.setString(3, status);
	        flag = ps.executeUpdate() > 0;
	    } catch(Exception e){
	        e.printStackTrace();
	    }
	    return flag;
	}
	public int getProgress(int userId){
	    int totalMeals = 3; // breakfast, lunch, dinner
	    int takenCount = 0;

	    try(Connection con = DBConnection.getConnection()){
	        String sql = "SELECT COUNT(*) FROM diet_log WHERE user_id=? AND DATE(date)=CURDATE()";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, userId);
	        ResultSet rs = ps.executeQuery();
	        if(rs.next()){
	            takenCount = rs.getInt(1);
	        }
	    } catch(Exception e){
	        e.printStackTrace();
	    }

	    return (int) Math.round((takenCount / (double) totalMeals) * 100);
	}

}
