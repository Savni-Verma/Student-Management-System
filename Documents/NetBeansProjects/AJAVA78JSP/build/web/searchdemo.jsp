<%@page import="java.sql.*" %>

<html>
<head>
<link rel="stylesheet" href="abc.css"/>
</head>
<body>
<%@include file="Menu2.jsp" %>
<div id="mydata">
<center>
<form action="searchdemo.jsp">
<table cellpadding="12px">

<tr>
<td>Enter ROll NO. </td>
<td><input type="text" class="A" name= "u1" placeholder="Enter ROLL NO"></td>
</tr>

<tr>
<th colspan="2"><input type = "Submit"  name="b1" class="B" value = "Search"></th>
</tr>
<%
String s11=request.getParameter("b1");
if(s11!=null)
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
                          <table cellpadding ="12">
                              <tr>
                                  <td> URNO </td>
                                  <td><%=rs.getString(1)%></td>
                              </tr>
                              
                              <tr>
                                  <td> UNAME</td>
                                  <td><%=rs.getString(2)%></td>
                              </tr>
                              
                              <tr>
                                  <td> UPHY </td>
                                  <td><%=rs.getString(3)%></td>
                              </tr>
                              
                              <tr>
                                  <td> UCHE </td>
                                  <td><%=rs.getString(4)%></td>
                              </tr>
                              
                              <tr>
                                  <td> UMATHS </td>
                                  <td><%=rs.getString(5)%></td>
                              </tr> 
                          </table>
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

</table>
</div>
</form>
</center>
</body>
</html>