<%@page import="java.sql.*" %>
<%
    String s22= request.getParameter("b2");
    if(s22!=null)
    {
        String s1=request.getParameter("u1");
        String s2=request.getParameter("u2");
        String s3=request.getParameter("u3");
        String s4=request.getParameter("u4");
        String s5=request.getParameter("u5");
        try
        {
                        Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con= DriverManager.getConnection("jdbc:mysql:///ajava68","root","root");
			Statement st=con.createStatement( );
			int x=st.executeUpdate("update insmarks set UNAME='"+s2+"',UPHY='"+s3+"',UCHE='"+s4+"',UMATHS='"+s5+"' where URNO='"+s1+"'");
			if(x!=0)
                        {
                        response.sendRedirect("ShowAll.jsp");
                        }
                        else
                        {
                        out.println("data not updated!!!");
                        }
			con.close( );
                         
		}
		catch(Exception e)
		{
			out.println(e);
		}
    }
    %>

<html>
<head>
<link rel="stylesheet" href="abc.css"/>
</head>
<body>
    <%@include file="Menu2.jsp" %>
<div id="mydata">
<center>
<form action="updatedemo.jsp">
<table cellpadding="12px">

<tr>
<td>Enter ROll NO. </td>
<td><input type="text" class="A" name= "u1" placeholder="Enter ROLL NO"></td>
</tr>

<tr>
<th colspan="2"><input type = "Submit" name="b1" class="B" value = "Search"></th>
</tr>
</table>
 </div>
</form>
<%
String s21= request.getParameter("b1");
if(s21!=null)  
{
    String s1=request.getParameter("u1");
    try
                {
                  Class.forName("com.mysql.cj.jdbc.Driver");
                  Connection con=DriverManager.getConnection("jdbc:mysql:///ajava68","root","root");
                  Statement st=con.createStatement();
                  ResultSet rs=st.executeQuery("select * from insmarks where URNO='"+s1+"'");
                  if(rs.next())
                  {
                      %>
                      <center>
                          <form action="updatedemo.jsp">
                          <table cellpadding ="12">
                              <tr>
                                  <td> URNO </td>
                                  <td><input type="text" name="u1" value=<%=rs.getString(1)%>></td>
                              </tr>
                              
                              <tr>
                                  <td> UNAME</td>
                                  <td><input type="text" name="u2" value=<%=rs.getString(2)%>></td>
                              </tr>
                              
                              <tr>
                                  <td> UPHY </td>
                                  <td><input type="text" name="u3" value=<%=rs.getString(3)%>></td>
                              </tr>
                              
                              <tr>
                                  <td> UCHE </td>
                                  <td><input type="text" name="u4" value=<%=rs.getString(4)%>></td>
                              </tr>
                              
                              <tr>
                                  <td> UMATHS </td>
                                  <td><input type="text" name="u5" value=<%=rs.getString(5)%>></td>
                              </tr>
                              <th colspan="2"><input type="submit" name="b2" value="Update" class="B"></th>
                          </tr> 
                              
                          </table>
                          </form>
                      </center>
            
                              <%
                  }
                  con.close();
                }
                catch(Exception e)
                {
                  out.println(e);    
                }
}
            %>    
</body>
</html>