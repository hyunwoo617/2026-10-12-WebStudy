package com.sist.dao;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;
public class EmpDAO {
	   // 연결 객체 
	   private Connection conn;
	   // 송수신 객체 
	   private PreparedStatement ps;
	   // URL 
	   private final String URL="jdbc:oracle:thin:@localhost:1521:XE";    
	   // 메모리 한개 사용 => 메모리 절약 / 일관성 => 싱글턴 방식 
	   private static EmpDAO dao;// 
	   // 총페이지 / 페이지 나누기 / 조회 (LIKE)
	   // 1. 드라이버 등록 => 한번만 등록 => 생성자 
	   public EmpDAO()
	   {
		   try
		   {
			   Class.forName("oracle.jdbc.driver.OracleDriver");
		   }catch(Exception ex)
		   {
			   ex.printStackTrace();
		   }
	   }
	   // 2. 오라클 연결 
	   public void getConnection()
	   {
		   try
		   {
			   conn=DriverManager.getConnection(URL,"hr","happy");
			   // 오라클 => conn hr/happy 
		   }catch(Exception ex) {}
	   }
	   // 3. 오라클 닫기 
	   public void disConnection()
	   {
		   try
		   {
			   if(ps!=null) ps.close();
			   if(conn!=null) conn.close();
		   }catch(Exception ex) {}
	   }
	   // 실제 데이터 출력
	   public void empListData() {
		   try {
			   getConnection();
			   String sql="SELECT empno,ename,job,hiredate,sal "
			   		    + "FROM emp "
			   		    + "ORDER BY empno ASC";
			   ps=conn.prepareStatement(sql);
			   ResultSet rs=ps.executeQuery();
			   while(rs.next()) {
				   System.out.println("<tr>");
				   System.out.println("<td>"+rs.getInt(1)+"</td>");
				   System.out.println("<td>"+rs.getString(2)+"</td>");
				   System.out.println("<td>"+rs.getString(3)+"</td>");
				   System.out.println("<td>"+rs.getDate(4)+"</td>");
				   System.out.println("<td>"+rs.getInt(5)+"</td>");
				   System.out.println("<tr>");
			   }
			   rs.close();
		   } catch (Exception ex) {
			    ex.printStackTrace();
		   } finally {
			   disConnection();
		   }
	   }
	   public static void main(String[] args) {
		   EmpDAO dao=new EmpDAO();
		   dao.empListData();
	   }
}