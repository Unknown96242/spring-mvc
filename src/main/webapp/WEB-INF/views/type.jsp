<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des types</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/styles.css">
</head>
<body>
    <div class="container">
        <h1>Liste des types</h1>


        <div class="section-btn">
            <a class="btn-add" href="${pageContext.request.contextPath}/type/new">+ Ajouter un type</a>
            <a class="btn-view" href="${pageContext.request.contextPath}/product">Voir les Produits</a>
        </div>


        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Libelle</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="type" items="${types}">
                    <tr>
                        <td>${type.id}</td>
                        <td>${type.libelle}</td>
                        <td>${type.description}</td>

                        <td class="actions">
                            <a class="edit" href="${pageContext.request.contextPath}/type/edit/${type.id}">Modifier</a>
                            <a class="delete" href="${pageContext.request.contextPath}/type/delete/${type.id}">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <c:if test="${empty types}">
            <div class="empty">Aucun type pour l'instant.</div>
        </c:if>
    </div>
</body>
</html>