<%@ page contentType="text/html; charset=utf-8" language="java"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
</head>
<body>
<div style="text-align:center;">

<%
String nombre = request.getParameter("nombre");
String apPat = request.getParameter("apPat");
String apMat = request.getParameter("apMat");
String[] numeros = request.getParameterValues("num");

if(nombre == null || apPat == null || apMat == null || numeros == null){
%>
    <h3 style="color:red;">Error: Datos incompletos</h3>
    <a href="examen_u3.jsp">Regresar</a>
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

Nombre completo: <%=nombre%> <%=apPat%> <%=apMat%><br><br>

<%
if(apPat.equalsIgnoreCase(apMat)){
%>
<b>Apellidos iguales</b><br><br>
<%
} else {
%>
<b>Apellidos diferentes</b><br><br>
<%
}
%>

Mayor: <%=mayor%><br>
Menor: <%=menor%><br><br>

<%
if(hayIguales){
%>
<b>Hay números repetidos</b>
<%
} else {
%>
<b>No hay números repetidos</b>
<%
}
%>

<br><br>
<a href="examen_u3.jsp">Regresar</a>

</div>
</body>
</html>