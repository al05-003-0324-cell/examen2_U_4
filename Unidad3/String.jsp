<%@ page contentType="text/html; charset=utf-8" language="java"%>
<%!
String mes, anio;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>uso de G-String</title>
</head>
<body>
    <%!
     String dia = "viernes 13";
     String mes = "marzo";

     String siglo = "xxi"
     mes = "marzo";
     anio = "2026";
    %>
    <center>
        <h2 style="color:blue">
            hoy es <%=dia%> de <%=mes%> del <%=anio> y Siglo <%=siglo%>
        </h2>
      <a href="./index.html">Regresar</a>
    </center>
</body>
</html>