package com.training.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionFactory {
	
	private static Connection con=null;
	
	public static Connection getMySQLConnection()
	{
		final String URL="jdbc:mysql://localhost:3306/";
		final String DB="ducaterp?createDatabaseIfNotExist=true";
		final String USERNAME="root";
		final String PASSWORD="1234";
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(URL+DB,USERNAME,PASSWORD);
			System.out.println("Connected to MySQL succesfully!");
		} 
		catch (ClassNotFoundException e) {
			e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return con;
	}
}
