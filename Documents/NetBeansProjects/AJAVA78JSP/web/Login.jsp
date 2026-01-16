<html>
<head>
<link rel="stylesheet" href="abc.css"/>
</head>
<body>
    <%@include file="Menu1.jsp" %>
<div id="mydata">
<center>
<form action="Login1.jsp">
    <%
        String s2=request.getParameter("s1");
        if(s2!=null)
        {
            %>
            <%=s2%>
      <%}%>
<table cellpadding="12px">

<tr>
<td>Enter Name </td>
<td><input type="text" class="A" name= "u1" placeholder="Enter Name"></td>
</tr>

<tr>
<td>Enter Pass </td>
<td><input type="text" class="A" name= "u2" placeholder="Enter Password"></td>
</tr>

<tr>
<th colspan="2"><input type = "Submit" class="B" value = "Login"></th>
</tr>
</table>
</div>
</form>
</center>
</body>
</html>
