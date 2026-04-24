<%@ page contentType="text/html; charset=utf-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Uso de float en JSP</title>
</head>
<%
  float euro;
  float libra;
  float yen;
%>
<body>
   <%
    euro = 20.40f;
    libra = (float)23.62;
    yen = (float)0.111;
   &>
   <center>
    <h2 style="color: red;">hoy es 17 de marzo de 2026 el tipo de divisa esta a:</h2>
    <h4 style="color: purple;"><%=euro%> pesos el euro</h4>
    <h4 style="color: purple;"><%=libra%> pesos la libra esterlina</h4>
    <h4 style="color: purple;"><%=yen%> peso el yen</h4>

    <a href="index.jsp">Regresar</a>
   </center>
</body>
</html>