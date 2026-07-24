<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des produits</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/styles.css">
</head>
<body>
    <div class="container">
        <h1>Liste des produits</h1>

        <div class="section-btn">
            <a class="btn-add" href="${pageContext.request.contextPath}/product/new">+ Ajouter un produit</a>
            <a class="btn-view" href="${pageContext.request.contextPath}/type">Voir les types</a>
        </div>


        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Libelle</th>
                    <th>Type</th>
                    <th>Prix</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td>${product.id}</td>
                        <td>${product.libelle}</td>
                        <td>
                            <c:if test="${not empty product.type}">
                                <span class="type-badge">${product.type.libelle}</span>
                            </c:if>
                        </td>
                        <td class="prix">${product.prix}</td>
                        <td class="actions">
                            <a class="edit" href="${pageContext.request.contextPath}/product/edit/${product.id}">Modifier</a>
                            <a class="delete" href="${pageContext.request.contextPath}/product/delete/${product.id}">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <c:if test="${empty products}">
            <div class="empty">Aucun produit pour l'instant.</div>
        </c:if>
    </div>
</body>
</html>