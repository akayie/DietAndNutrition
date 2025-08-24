package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.admin;
import util.DBConnection;

public class AdminDAO {

    // Get admin by email only
    public admin getByEmail(String email) {
        admin admin = null;
        String sql = "SELECT * FROM admin WHERE email = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                admin = mapResultSetToAdmin(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return admin;
    }

    // Get admin by email and password (for login)
    public admin getByEmailAndPassword(String email, String password) {
        admin admin = null;
        String sql = "SELECT * FROM admin WHERE email = ? AND password = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password); // Plain password for now
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                admin = mapResultSetToAdmin(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return admin;
    }

    private admin mapResultSetToAdmin(ResultSet rs) throws SQLException {
        admin admin = new admin();
        admin.setId(rs.getInt("id"));
        admin.setEmail(rs.getString("email"));
        admin.setPassword(rs.getString("password"));
        // No name field
        return admin;
    }
}
