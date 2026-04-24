<%@ page contentType="text/html; charset=utf-8" language="java"%>
<%!
  int pormedio = 100;
  String universidad = UT de la costa;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title></title>
</head>
<body>
    <center>
        <h1 style="color: #111CCB;">Uso de if en JSP</h1>
<%!
   if(promedio > 90){
%>
<h3 style="color: #8A0A39;">Obtuviste una beca $20,000 USD</h3>
<%!
   }else{
%>
<h3 style="color: #E7081C;">No obtuvistes la beca</h3>
<%!
   }else{
%>
<h3 style=</h3>
        
        <a href="index.jsp">Regresar</a>
    </center>
</body>
</html>