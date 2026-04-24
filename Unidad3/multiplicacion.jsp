<%@ page contentType="text/html; charset=utf-8" language="java"%>
<%!
   double a,b,c;
   float m,n,l;
%>
<%!
  a = 12.345;
  b = 3.1415;
  c = a*b;
  m = 2.7136f;
  n = (float)9.876;
  l = m*n;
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
        <h2 style="color: #DA0F74;">Multiplicacion de double y float</h2>
        <h3 style="color: #1E9BFF;">double: a = <%=a%> * b = <%=b%> = <%=c%></h3>
        <h3 style="color: purple;">float m = <%=m%> * n = <%=n%> = <%=l%></h3>

        <a href="index.jsp">Regresar</a>
    </center>
</body>
</html>