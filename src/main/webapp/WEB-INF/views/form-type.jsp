<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Formulaire type</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/styles.css">
</head>
<body>
    <div class="container">
        <h1>Fiche type</h1>

        <form action="${pageContext.request.contextPath}/type" method="post">
            <input type="text" hidden name="id" value="${type.id}">

            <div class="form-group">
                <label for="libelle">Libelle</label>
                <input type="text" id="libelle" name="libelle" value="${type.libelle}" />
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <input type="text" id="description" name="description" value="${type.description}" />
            </div>

            <button type="submit">Enregistrer</button>
        </form>
    </div>
</body>
</html>