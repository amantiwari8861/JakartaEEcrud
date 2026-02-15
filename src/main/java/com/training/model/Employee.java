package com.training.model;

import java.time.LocalDate;
import java.time.LocalDateTime;

public class Employee 
{
	private long id;
	private String name;
	private int age;
	private char gender;
	private String email;
	private String password;
	private long mobileNo;
	private boolean isFulltime;
	private float performanceScore;
	private double salary;
	private LocalDate dob;
	private LocalDateTime joinedAt;
	
	
	public Employee() {
	}
	
	public Employee(long id, String name, int age, char gender, boolean isFulltime, float performanceScore,
			double salary, LocalDate dob, LocalDateTime joinedAt) {
		this.id = id;
		this.name = name;
		this.age = age;
		this.gender = gender;
		this.isFulltime = isFulltime;
		this.performanceScore = performanceScore;
		this.salary = salary;
		this.dob = dob;
		this.joinedAt = joinedAt;
	}
	
	public Employee(long id, String name, int age, char gender, boolean isFulltime, float performanceScore,
			double salary, LocalDate dob, LocalDateTime joinedAt, String email, long mobileNo, String password) {
		super();
		this.id = id;
		this.name = name;
		this.age = age;
		this.gender = gender;
		this.isFulltime = isFulltime;
		this.performanceScore = performanceScore;
		this.salary = salary;
		this.dob = dob;
		this.joinedAt = joinedAt;
		this.email = email;
		this.mobileNo = mobileNo;
		this.password = password;
	}

	

	public Employee(long id, String name, int age, char gender, String email, String password, long mobileNo,
			boolean isFulltime, float performanceScore, double salary, LocalDate dob, LocalDateTime joinedAt) {
		super();
		this.id = id;
		this.name = name;
		this.age = age;
		this.gender = gender;
		this.email = email;
		this.password = password;
		this.mobileNo = mobileNo;
		this.isFulltime = isFulltime;
		this.performanceScore = performanceScore;
		this.salary = salary;
		this.dob = dob;
		this.joinedAt = joinedAt;
	}

	public long getId() {
		return id;
	}
	public void setId(long id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public int getAge() {
		return age;
	}
	public void setAge(int age) {
		this.age = age;
	}
	public char getGender() {
		return gender;
	}
	public void setGender(char gender) {
		this.gender = gender;
	}
	public boolean isFulltime() {
		return isFulltime;
	}
	public void setFulltime(boolean isFulltime) {
		this.isFulltime = isFulltime;
	}
	public float getPerformanceScore() {
		return performanceScore;
	}
	public void setPerformanceScore(float performanceScore) {
		this.performanceScore = performanceScore;
	}
	public double getSalary() {
		return salary;
	}
	public void setSalary(double salary) {
		this.salary = salary;
	}
	public LocalDate getDob() {
		return dob;
	}
	public void setDob(LocalDate dob) {
		this.dob = dob;
	}
	public LocalDateTime getJoinedAt() {
		return joinedAt;
	}
	public void setJoinedAt(LocalDateTime joinedAt) {
		this.joinedAt = joinedAt;
	}
	
	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public long getMobileNo() {
		return mobileNo;
	}

	public void setMobileNo(long mobileNo) {
		this.mobileNo = mobileNo;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	@Override
	public String toString() {
		return "Employee [id=" + id + ", name=" + name + ", age=" + age + ", gender=" + gender + ", isFulltime="
				+ isFulltime + ", performanceScore=" + performanceScore + ", salary=" + salary + ", dob=" + dob
				+ ", joinedAt=" + joinedAt + ", email=" + email + ", mobileNo=" + mobileNo + ", password=" + password
				+ "]";
	}
}
