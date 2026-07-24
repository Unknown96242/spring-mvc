<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Formulaire produit</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/styles.css">

</head>
<body>
    <div class="container">
        <h1>Fiche produit</h1>

        <form action="${pageContext.request.contextPath}/product" method="post">
            <input type="text" hidden name="id" value="${product.id}">

            <div class="form-group">
                <label for="libelle">Libelle</label>
                <input type="text" id="libelle" name="libelle" value="${product.libelle}" />
            </div>

            <div class="form-group">
                <label for="prix">Prix</label>
                <input type="number" id="prix" name="prix" value="${product.prix}" step="0.01" />
            </div>

            <div class="form-group">
                <label for="type">Type</label>
                <select id="type" name="typeId">
                    <option value="">-- Selectionner un type --</option>
                    <c:forEach var="type" items="${types}">
                        <option value="${type.id}"
                            ${product.type.id == type.id ? 'selected' : ''}>
                            ${type.libelle}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <button type="submit">Enregistrer</button>
        </form>
    </div>
</body>
</html>