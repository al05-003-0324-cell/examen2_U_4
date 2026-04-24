<%@ page contentType="text/html; charset=utf-8" language="java"%>
<%
    String edadStr = request.getParameter("edad");
    int edad = 0;

    try {
        if (edadStr != null) {
            edad = Integer.parseInt(edadStr);
        }
    } catch(Exception e) {
        edad = 0;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
</head>
<body>
    <div style="text-align:center;">
        <%
            if (edad >= 18) {
        %>
                <h2 style="color:green;">Bienvenido</h2>
        <%
            } else {
        %>
                <h2 style="color:red;">No puede ingresar, es menor de edad</h2>
        <%
            }
        %>

        <br>
        <a href="edad.jsp">Regresar</a>
    </div>
</body>
</html>