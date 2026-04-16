<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Product</title>

<!-- ✅ Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow p-4">
    
        <h2 class="text-center mb-4">Update Product</h2>

        <form action="${pageContext.request.contextPath}/update" method="post">

            <!-- Hidden ID -->
            <input type="hidden" name="id" value="${product.id}" />

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" class="form-control" name="name" value="${product.name}" required/>
            </div>

            <div class="mb-3">
                <label class="form-label">Price</label>
                <input type="text" class="form-control" name="price" value="${product.price}" required/>
            </div>

            <div class="mb-3">
                <label class="form-label">Quantity</label>
                <input type="text" class="form-control" name="quantity" value="${product.quantity}" required/>
            </div>

            <div class="d-flex justify-content-between">
                <a href="${pageContext.request.contextPath}/index" class="btn btn-secondary">
                    ⬅ Back
                </a>

                <input type="submit" value="Update Product" class="btn btn-primary"/>
            </div>

        </form>

    </div>

</div>

</body>
</html>