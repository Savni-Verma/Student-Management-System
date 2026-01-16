<%@page import="java.sql.*" %>
<%
   String s1=request.getParameter("u1");
   String s2=request.getParameter("u2"); 
   try
   {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con= DriverManager.getConnection("jdbc:mysql:///ajava68","root","root");
			Statement st=con.createStatement( );
		ResultSet rs=st.executeQuery("select * from regis where UNAME=' "+s1+" ' AND UPASS=' "+s2+" ' ");
		if(rs.next( ))
                {
		    response.sendRedirect("menudemo.jsp");
		}
		else
		{
			response.sendRedirect("Login.jsp?s1=invalid user name and Password");
		}
			con.close( );
			}
		catch(Exception e)
		{
		out.println(e);
		}	 
%>
    
