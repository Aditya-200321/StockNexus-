<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="f" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product</title>

<!-- Bootstrap CSS -->
<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body style="background-color:#e2e2e2">

<div class="container mt-5">

<h2 align="center" style="font-weight:bold;">Add Product</h2>

<f:form action="add" method="post" modelAttribute="product">

<div class="form-group">
<label>Product Name</label>
<f:input path="name" class="form-control"/>
</div>

<br>

<div class="form-group">
<label>Price</label>
<f:input path="price" class="form-control"/>
</div>

<br>

<div class="form-group">
<label>Quantity</label>
<f:input path="quantity" class="form-control"/>
</div>

<br>

<button class="btn btn-success">Save Product</button>
<a href="index" class="btn btn-danger">Back</a>

</f:form>

</div>

</body>
</html>