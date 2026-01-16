<%@page import="java.sql.*" %>

<%             
String s1=request.getParameter("u1");
		try
		{
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con= DriverManager.getConnection("jdbc:mysql:///ajava68","root","root");
			Statement st=con.createStatement( );
			int x=st.executeUpdate("delete from insmarks Where URNO='"+s1+"'");
			if(x!=0)
			{
				response.sendRedirect("ShowAll.jsp");
			}
			else
			{
				out.println("data not deleted");
			}
			con.close( );
		}
		catch(Exception e)
		{
			out.println(e);
		}
%>             