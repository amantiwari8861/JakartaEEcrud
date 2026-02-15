package com.training.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import org.mindrot.jbcrypt.BCrypt;

import com.training.dao.EmployeeDao;
import com.training.model.Employee;
import com.training.util.ConnectionFactory;

public class EmployeeDaoImpl implements EmployeeDao {

	private static boolean isTableCreated;
	private static String[] columns;
	static {
		isTableCreated = false;
		columns = null;
	}

	public EmployeeDaoImpl() {
		if (!isTableCreated)
			createTable();
	}

	private void createTable() {
		final String QUERY = """
				    create table if not exists Employees(
				        empId bigint primary key auto_increment,
				        name varchar(255),
				        age int,
				        gender char(1),
				        email varchar(50) not null unique,
				        password varchar(255) not null,
				        mobileNo bigint not null,
				        isFullTime boolean,
				        performanceScore float,
				        salary decimal(12,2),
				        dob date,
				        joinedAt datetime default current_timestamp
				    );
				""";

		try (Connection con = ConnectionFactory.getMySQLConnection(); Statement st = con.createStatement();) {
			st.execute(QUERY);
			System.out.println("Table Exists!");
			isTableCreated = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	// ================= ADD =================
	@Override
	public long addEmployee(Employee employee) {

		long empId = -1;

		final String QUERY = """
				    insert into employees
				    (name, age, gender,email,password,mobileNo, isFullTime, performanceScore, salary, dob)
				    values (?, ?, ?, ?, ?, ?, ?,?,?,?)
				""";

		try (Connection con = ConnectionFactory.getMySQLConnection();
				PreparedStatement ps = con.prepareStatement(QUERY, PreparedStatement.RETURN_GENERATED_KEYS);) {

			ps.setString(1, employee.getName());
			ps.setInt(2, employee.getAge());
			ps.setString(3, String.valueOf(employee.getGender()));
			ps.setString(4, employee.getEmail());
			ps.setString(5, BCrypt.hashpw(employee.getPassword(), BCrypt.gensalt(12)));
			ps.setLong(6, employee.getMobileNo());
			ps.setBoolean(7, employee.isFulltime());
			ps.setFloat(8, employee.getPerformanceScore());
			ps.setDouble(9, employee.getSalary());
			ps.setDate(10, java.sql.Date.valueOf(employee.getDob()));

			int rows = ps.executeUpdate();

			if (rows > 0) {
				ResultSet rs = ps.getGeneratedKeys();
				if (rs.next())
					empId = rs.getLong(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return empId;
	}

	// ================= UPDATE =================
	@Override
	public Employee updateEmployee(long id, Employee employee) {

		final String QUERY = """
				    update employees set
				    name=?,
				    age=?,
				    gender=?,
				    isFullTime=?,
				    performanceScore=?,
				    salary=?,
				    dob=?
				    where empId=?
				""";

		try (Connection con = ConnectionFactory.getMySQLConnection();
				PreparedStatement ps = con.prepareStatement(QUERY);) {

			ps.setString(1, employee.getName());
			ps.setInt(2, employee.getAge());
			ps.setString(3, String.valueOf(employee.getGender()));
			ps.setBoolean(4, employee.isFulltime());
			ps.setFloat(5, employee.getPerformanceScore());
			ps.setDouble(6, employee.getSalary());
			ps.setDate(7, java.sql.Date.valueOf(employee.getDob()));
			ps.setLong(8, id);

			int rows = ps.executeUpdate();

			if (rows > 0) {
				return getEmpById(id);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	// ================= DELETE =================
	@Override
	public boolean deleteEmployee(long id) {

		final String QUERY = "delete from employees where empId=?";

		try (Connection con = ConnectionFactory.getMySQLConnection();
				PreparedStatement ps = con.prepareStatement(QUERY);) {

			ps.setLong(1, id);

			int rows = ps.executeUpdate();
			return rows > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	// ================= GET BY ID =================
	@Override
	public Employee getEmpById(long id) {

		final String QUERY = "select * from employees where empId=?";

		try (Connection con = ConnectionFactory.getMySQLConnection();
				PreparedStatement ps = con.prepareStatement(QUERY);) {

			ps.setLong(1, id);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				return mapRowToEmployee(rs);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	// ================= GET ALL =================
	@Override
	public List<Employee> getAllEmployees() {

		List<Employee> list = new ArrayList<>();

		final String QUERY = "select * from employees";

		try (Connection con = ConnectionFactory.getMySQLConnection();
				PreparedStatement ps = con.prepareStatement(QUERY);
				ResultSet rs = ps.executeQuery();) {

			while (rs.next()) {
				list.add(mapRowToEmployee(rs));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	// ================= ROW MAPPER =================
	private Employee mapRowToEmployee(ResultSet rs) throws SQLException {

		return new Employee(rs.getLong("empId"), rs.getString("name"), rs.getInt("age"),
				rs.getString("gender").charAt(0), rs.getString("email"), rs.getString("password"),
				rs.getLong("mobileNo"), rs.getBoolean("isFullTime"), rs.getFloat("performanceScore"),
				rs.getDouble("salary"), rs.getDate("dob").toLocalDate(), rs.getTimestamp("joinedAt").toLocalDateTime());
	}

	@Override
	public Employee getEmpByEmail(String email) {
		final String QUERY = "select * from employees where email=?";

		try (Connection con = ConnectionFactory.getMySQLConnection();
				PreparedStatement ps = con.prepareStatement(QUERY);) {

			ps.setString(1, email);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				return mapRowToEmployee(rs);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public String[] getAllColumns() {

		if (columns == null) {
			final String QUERY = "select * from employees limit 1;";

			try (Connection con = ConnectionFactory.getMySQLConnection();
					PreparedStatement ps = con.prepareStatement(QUERY);) {

				ResultSet rs = ps.executeQuery();
				ResultSetMetaData rsmd = rs.getMetaData();
				columns = new String[rsmd.getColumnCount()];
				for (int i = 0; i < columns.length; i++) {
					columns[i]=rsmd.getColumnName(i+1);
				}

			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return columns;
	}
}
