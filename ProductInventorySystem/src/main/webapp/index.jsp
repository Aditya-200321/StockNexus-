<%@ page isELIgnored="false" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>

<!-- Bootstrap CSS -->
<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
rel="stylesheet">

<title>Product Inventory</title>

</head>

<body style="background-color:#b1e6bc">

<div class="container mt-5">

<h1 align="center" style="font-weight:bold;">Product Inventory</h1>

<a href="productform" class="btn btn-info" style="font-weight:bold;">
Add New Product
</a>

<table class="table table-bordered table-info mt-4">

<thead>
<tr>
<th>ID</th>
<th>Name</th>
<th>Price</th>
<th>Quantity</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<c:forEach var="p" items="${list}">
<tr>

<td>${p.id}</td>
<td>${p.name}</td>
<td>${p.price}</td>
<td>${p.quantity}</td>
<td>  
    <a href="edit/${p.id}">Edit</a> |
    <a href="delete/${p.id}" onclick="return confirm('Are you sure?')">Delete</a>
</td>

</tr>
</c:forEach>

</tbody>

</table>

</div>

</body>
</html>