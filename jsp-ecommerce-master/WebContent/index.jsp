<%@page import="cn.techtutorial.connection.DbCon"%>
<%@page import="cn.techtutorial.dao.ProductDao"%>
<%@page import="cn.techtutorial.model.*"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%
/* Backend Logic - Strictly Unchanged */
User auth = (User) request.getSession().getAttribute("auth");
if (auth != null) {
    request.setAttribute("person", auth);
}
ProductDao pd = new ProductDao(DbCon.getConnection());
List<Product> products = pd.getAllProducts();
ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart-list");
if (cart_list != null) {
	request.setAttribute("cart_list", cart_list);
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>KTMart - 3D Store</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
    /* 3D Environment Setup */
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364); /* Deep 3D Background */
        min-height: 100vh;
        color: white;
        overflow-x: hidden;
    }

    .navbar {
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(10px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }
    
    .page-title {
        text-align: center;
        margin: 50px 0;
        font-size: 3rem;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 2px;
        background: -webkit-linear-gradient(#00c6ff, #0072ff);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        text-shadow: 0 10px 20px rgba(0,0,0,0.3);
    }

    /* 3D Card Container */
    .product-card {
        position: relative;
        background: rgba(255, 255, 255, 0.05); /* Glass effect */
        border-radius: 20px;
        overflow: hidden;
        border-top: 1px solid rgba(255, 255, 255, 0.2);
        border-left: 1px solid rgba(255, 255, 255, 0.2);
        box-shadow: 20px 20px 50px rgba(0, 0, 0, 0.5);
        backdrop-filter: blur(5px);
        transform-style: preserve-3d; /* Key for 3D elements inside */
        transform: perspective(1000px);
        margin-bottom: 30px;
        transition: 0.5s;
    }

    .product-card .card-content {
        padding: 20px;
        text-align: center;
        transform-style: preserve-3d;
    }

    /* Floating Image */
    .product-card .img-box {
        position: relative;
        width: 100%;
        height: 220px;
        transform: translateZ(40px); /* Pushes image towards user */
        transition: 0.5s;
        margin-bottom: 15px;
        overflow: hidden;
        border-radius: 15px;
    }

    .product-card .img-box img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
    }

    /* Floating Text */
    .product-card h3 {
        font-size: 1.4rem;
        color: #fff;
        font-weight: 600;
        transform: translateZ(30px); /* Pushes text */
        margin-bottom: 5px;
    }

    .product-card .price {
        font-size: 1.2rem;
        color: #00c6ff;
        font-weight: 700;
        transform: translateZ(25px);
    }

    .product-card .category {
        font-size: 0.9rem;
        color: #aaa;
        transform: translateZ(20px);
        margin-bottom: 20px;
        font-style: italic;
    }

    /* 3D Buttons */
    .action-buttons {
        transform: translateZ(50px); /* Buttons pop out most */
        display: flex;
        justify-content: center;
        gap: 10px;
    }

    .btn-3d {
        padding: 8px 20px;
        border-radius: 30px;
        border: none;
        font-weight: 600;
        text-transform: uppercase;
        font-size: 0.8rem;
        transition: 0.3s;
        cursor: pointer;
        text-decoration: none;
    }

    .btn-cart {
        background: linear-gradient(90deg, #ff8a00, #e52e71);
        color: white;
        box-shadow: 0 5px 15px rgba(229, 46, 113, 0.4);
    }

    .btn-buy {
        background: linear-gradient(90deg, #00c6ff, #0072ff);
        color: white;
        box-shadow: 0 5px 15px rgba(0, 114, 255, 0.4);
    }

    .btn-3d:hover {
        transform: scale(1.1);
        color: white;
    }

    /* Empty State */
    .empty-msg {
        color: rgba(255,255,255,0.7);
        font-size: 1.5rem;
        transform: translateZ(20px);
    }
</style>
</head>
<body>

<%@include file="/includes/navbar.jsp"%>

<div class="container">
    <div class="page-title" data-tilt>KTMart Collection</div>
    
    <div class="row g-4 justify-content-center">
        <%
        if (products != null && !products.isEmpty()) {
            for (Product p : products) {
        %>
        <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="product-card" data-tilt data-tilt-max="15" data-tilt-speed="400" data-tilt-glare data-tilt-max-glare="0.3">
                <div class="card-content">
                    <div class="img-box">
                        <img src="product-image/<%=p.getImage() %>" alt="<%=p.getName() %>">
                    </div>
                    <h3><%=p.getName() %></h3>
                    <p class="category"><%=p.getCategory() %></p>
                    <p class="price">₹<%=p.getPrice() %></p>
                    
                    <div class="action-buttons">
                        <a class="btn-3d btn-cart" href="add-to-cart?id=<%=p.getId()%>">
                            <i class="fas fa-shopping-cart"></i> Add
                        </a>
                        <a class="btn-3d btn-buy" href="order-now?quantity=1&id=<%=p.getId()%>">
                            <i class="fas fa-bolt"></i> Buy
                        </a>
                    </div>
                </div>
            </div>
        </div>
        <%
            }
        } else {
        %>
        <div class="col-12 text-center mt-5">
            <h4 class="empty-msg">No products available in the vault.</h4>
        </div>
        <%
        }
        %>
    </div>
</div>

<br><br>
<%@include file="/includes/footer.jsp"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"></script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.0/vanilla-tilt.min.js"></script>

<script>
    // Initialize Tilt explicitly if auto-init doesn't work for dynamically loaded content
    VanillaTilt.init(document.querySelectorAll(".product-card"), {
        max: 15,
        speed: 400,
        glare: true,
        "max-glare": 0.3,
        scale: 1.05 // Slight zoom on hover
    });
</script>

</body>
</html>