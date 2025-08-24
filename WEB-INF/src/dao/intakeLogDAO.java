package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.intakeLog; // Make sure this class exists
import util.DBConnection;

public class intakeLogDAO {

    // Log a meal intake for a user
    public boolean logMeal(int userId, int mealItemId, String mealType) {
        boolean flag = false;
        Connection con = null;
        PreparedStatement ps = null;
        try {
            con = DBConnection.getConnection();
            String sql = "INSERT INTO intake_log (user_id, meal_item_id, meal_type, taken_at) VALUES (?, ?, ?, CURRENT_TIMESTAMP)";
            ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, mealItemId);
            ps.setString(3, mealType);
            int row = ps.executeUpdate();
            flag = row > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return flag;
    }

    // Get meals logged today by user and meal type
    public List<intakeLog> getTakenMeals(int userId, String mealType) {
        List<intakeLog> list = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            String sql = "SELECT * FROM intake_log WHERE user_id = ? AND meal_type = ? AND DATE(taken_at) = CURDATE()";
            ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, mealType);
            rs = ps.executeQuery();

            while (rs.next()) {
                intakeLog log = new intakeLog();
                log.setId(rs.getInt("id"));
                log.setUserId(rs.getInt("user_id"));
                log.setMealItemId(rs.getInt("meal_item_id"));
                log.setMealType(rs.getString("meal_type"));
                log.setTakenAt(rs.getTimestamp("taken_at"));
                list.add(log);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return list;
    }
}
