package com.sist.dao;
import java.util.*;
import java.sql.*;
public class MusicDAO {
   private Connection conn;
   private PreparedStatement ps;
   private final String URL="jdbc:oracle:thin:@localhost:1521:XE";
   
   public MusicDAO()
   {
	   try
	   {
		   Class.forName("oracle.jdbc.driver.OracleDriver");
	   }catch(Exception ex)
	   {
		   ex.printStackTrace();
	   }
   }
   public void getConnection()
   {
	   try
	   {
		   conn=DriverManager.getConnection(URL,"hr","happy");
	   }catch(Exception ex) {}
   }
   public void disConnection()
   {
	   try
	   {
		   if(ps!=null) ps.close();
		   if(conn!=null) conn.close();
	   }catch(Exception ex) {}
   }
   public void musicListData()
   {
	   try
	   {
		   getConnection();
		   String sql="SELECT mno,title,singer,album "
				     +"FROM genie_music "
				     +"ORDER BY mno ASC";
		   ps=conn.prepareStatement(sql);
		   ResultSet rs=ps.executeQuery();
		   while(rs.next())
		   {
			   System.out.println("<tr>");
			   System.out.println("<td>"+rs.getInt(1)+"</td>");
			   System.out.println("<td>"+rs.getString(2)+"</td>");
			   System.out.println("<td>"+rs.getString(3)+"</td>");
			   System.out.println("<td>"+rs.getString(4)+"</td>");
			   System.out.println("</tr>");
		   }
		   rs.close();
	   }catch(Exception ex)
	   {
		   ex.printStackTrace();
	   }
	   finally
	   {
		   disConnection();
	   }
   }
   public static void main(String[] args) {
	   MusicDAO dao=new MusicDAO();
	   dao.musicListData();
   }
}
