package util;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	public static Connection getConnection(){
		Connection con = null;
		try{
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Driver is loaded");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3308/dietandnutrition","root","root");
			System.out.println("Database is connected");
		}catch(Exception e){
			e.printStackTrace();
		}
		return con;
	}
	public static void main(String [] args){
		Connection connection = DBConnection.getConnection();
	}
}
