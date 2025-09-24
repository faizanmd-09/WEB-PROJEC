<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String uname=request.getParameter("un");
String pass=request.getParameter("pwd");
String add=request.getParameter("add");
String mob=request.getParameter("mob");
try{
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root","12345678");
	Statement statement=connection.createStatement();
	String query = "INSERT INTO `project`.`user` (`username`, `password`, `address`, `mobile`) VALUES ('"+uname+"','"+pass+"', '"+add+"', '"+mob+"')";
	statement.executeUpdate(query);
	response.sendRedirect("index.html");

}
catch(Exception e){
	System.out.println(e);
}

%>
</body>
</html> 