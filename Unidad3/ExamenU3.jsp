<%@ page contentType="text/html; charset=utf-8" language="java"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Examen U3</title>
</head>
<body>
<div style="text-align:center;">

<%
    String nombre = request.getParameter("nombre");

    // 👉 SI NO SE HA ENVIADO EL FORMULARIO
    if(nombre == null){
%>

    <form method="get">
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

<%
    } else {
        // 👉 PROCESAMIENTO
        String apPat = request.getParameter("apPat");
        String apMat = request.getParameter("apMat");
        String[] numeros = request.getParameterValues("num");

        // Validar números vacíos
        boolean datosValidos = true;

        for(int i=0; i<numeros.length; i++){
            if(numeros[i] == null || numeros[i].trim().equals("")){
                datosValidos = false;
            }
        }

        if(!datosValidos){
%>
            <h3 style="color:red;">Debes llenar los 10 números</h3>
            <a href="ExamenU3.jsp">Regresar</a>
<%
            return;
        }

        int mayor = Integer.parseInt(numeros[0]);
        int menor = Integer.parseInt(numeros[0]);
        boolean hayIguales = false;

        for(int i=0; i<numeros.length; i++){
            int num = Integer.parseInt(numeros[i]);

            if(num > mayor) mayor = num;
            if(num < menor) menor = num;

            for(int j=i+1; j<numeros.length; j++){
                if(numeros[i].equals(numeros[j])){
                    hayIguales = true;
                }
            }
        }
%>

        <h2>Resultado</h2>

        Nombre completo: <%=nombre%> <%=apPat%> <%=apMat%> <br><br>

<%
        if(apPat.equalsIgnoreCase(apMat)){
%>
            <b>Los apellidos SON iguales</b><br><br>
<%
        } else {
%>
            <b>Los apellidos NO son iguales</b><br><br>
<%
        }
%>

        Número mayor: <%=mayor%> <br>
        Número menor: <%=menor%> <br><br>

<%
        if(hayIguales){
%>
            <b>Hay números iguales</b>
<%
        } else {
%>
            <b>No hay números iguales</b>
<%
        }
%>

        <br><br>
        <a href="ExamenU3.jsp">Regresar</a>

<%
    }
%>

</div>
</body>
</html>