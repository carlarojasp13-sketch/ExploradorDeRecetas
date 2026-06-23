<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle de receta</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>

    <div class="contenedor">

        <c:choose>
            <c:when test="${not empty mensaje}">
                <h1>Error</h1>
                <p>${mensaje}</p>
            </c:when>

            <c:otherwise>
                <h1>${nombreReceta}</h1>

                <h2>Ingredientes</h2>

                <ul>
                    <c:forEach var="ingrediente" items="${ingredientes}">
                        <li>${ingrediente}</li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>

        <a href="/recetas">Volver a recetas</a>

    </div>

</body>
</html>