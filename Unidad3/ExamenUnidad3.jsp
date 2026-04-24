<%@ page contentType="text/html; charset=utf-8" language="java"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Examen U3</title>
</head>
<body>
<div style="text-align:center;">

<form action="sultado.jsp" method="get">
    <table style="margin:auto;">

        <tr>
            <td>Nombre:</td>
            <td><input type="text" name="nombre" required></td>
        </tr>

        <tr>
            <td>Apellido Paterno:</td>
            <td><input type="text" name="apPat" required></td>
        </tr>

        <tr>
            <td>Apellido Materno:</td>
            <td><input type="text" name="apMat" required></td>
        </tr>

        <tr>
            <td colspan="2"><b>Ingresa 10 números (1-100)</b></td>
        </tr>

        <% for(int i=1; i<=10; i++){ %>
        <tr>
            <td>Número <%=i%>:</td>
            <td>
                <input type="number" name="num" min="1" max="100" required>
            </td>
        </tr>
        <% } %>

        <tr>
            <td><input type="submit" value="Enviar"></td>
            <td><input type="reset" value="Borrar"></td>
        </tr>

    </table>
</form>

</div>
</body>
</html>