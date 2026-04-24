<%@ page contentType="text/html; charset=utf-8" language="java"%>
<%!
  String name;
%>
<%
   name = request.getParameter("nom");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <center>
    <h2 style="color:#0E7DA1">Tu nombre es:</h2>
    <h3 style="color: #3b733b"><%=name%></h3>
    <a href="nombre-leer.jsp">Regresar</a>
</center>
</body>
</html> 