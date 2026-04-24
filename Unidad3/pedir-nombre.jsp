<%@ page contentType="text/html; charset=utf-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <center>
    <form action="nombre-leer.jsp" method="get">
        <table>
            <tr>
                <td>nombre:</td>
                <td><input type="text" name="nom" required="true" maxlength="30"></td>
            </tr>
            <tr>
                <td><center>
                    <input type="submit" name="Enviar">
                </center></td>
                <td>
                    <center>
                        <input type="reset" name="Borrar">
                    </center>
                </td>
            </tr>
        </table>
    </form>
    <a href="index.jsp">Regresar</a>
</center>
</body>
</html> 