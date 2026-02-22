<%@page import="cn.techtutorial.connection.DbCon"%>
<%@page import="cn.techtutorial.dao.ProductDao"%>
<%@page import="cn.techtutorial.model.*"%>
<%@page import="java.util.*"%>
<%@page import="java.text.DecimalFormat"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%
/* Backend Logic - Unchanged */
DecimalFormat dcf = new DecimalFormat("#.##");
request.setAttribute("dcf", dcf);
User auth = (User) request.getSession().getAttribute("auth");
if (auth != null) {
    request.setAttribute("person", auth);
}
ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart-list");
List<Cart> cartProduct = null;
if (cart_list != null) {
	ProductDao pDao = new ProductDao(DbCon.getConnection());
	cartProduct = pDao.getCartProducts(cart_list);
	double total = pDao.getTotalCartPrice(cart_list);
	request.setAttribute("total", total);
	request.setAttribute("cart_list", cart_list);
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<%@include file="/includes/head.jsp"%>
<title>KTMart - 3D Cyber Cart</title>
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;500;800&family=Dancing+Script:wght@700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* Futuristic Background */
    body {
        font-family: 'Outfit', sans-serif;
        background: linear-gradient(135deg, #050505, #0a192f, #112240);
        min-height: 100vh;
        color: #e6f1ff;
        overflow-x: hidden;
    }

    /* Floating Header Bar */
    .total-header {
        background: rgba(255, 255, 255, 0.03);
        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(20px);
        padding: 25px 40px;
        border-radius: 20px;
        margin-top: 30px;
        border: 1px solid rgba(255, 255, 255, 0.1);
        box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: relative;
        overflow: hidden;
    }

    /* Neon Glow Line */
    .total-header::before {
        content: '';
        position: absolute;
        top: 0; left: 0; width: 5px; height: 100%;
        background: linear-gradient(to bottom, #00f260, #0575e6);
        box-shadow: 0 0 20px #00f260;
    }

    .total-label {
        font-size: 0.9rem;
        text-transform: uppercase;
        letter-spacing: 2px;
        color: #8892b0;
    }

    .total-price {
        font-size: 2.5rem;
        font-weight: 800;
        color: #fff;
        text-shadow: 0 0 15px rgba(255, 255, 255, 0.5), 0 0 30px rgba(0, 242, 96, 0.5);
    }

    /* 3D List Item */
    .cart-item-3d {
        background: rgba(255, 255, 255, 0.05);
        margin: 25px 0;
        padding: 25px;
        border-radius: 16px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        border: 1px solid rgba(255, 255, 255, 0.05);
        transform-style: preserve-3d;
        transform: perspective(1000px);
        transition: all 0.4s ease;
        box-shadow: 0 10px 30px -10px rgba(2, 12, 27, 0.7);
        animation: floatIn 0.8s ease-out forwards;
        opacity: 0;
    }
    
    @keyframes floatIn {
        from { transform: translateY(50px); opacity: 0; }
        to { transform: translateY(0); opacity: 1; }
    }

    /* Staggered Animation for items */
    .cart-item-3d:nth-child(1) { animation-delay: 0.1s; }
    .cart-item-3d:nth-child(2) { animation-delay: 0.2s; }
    .cart-item-3d:nth-child(3) { animation-delay: 0.3s; }

    .cart-item-3d:hover {
        background: rgba(255, 255, 255, 0.08);
        transform: translateY(-5px) scale(1.01);
        box-shadow: 0 20px 40px -10px rgba(100, 255, 218, 0.1);
        border-color: rgba(100, 255, 218, 0.3);
    }

    .item-details h4 {
        margin: 0;
        font-weight: 700;
        font-size: 1.4rem;
        background: linear-gradient(90deg, #ccd6f6, #8892b0);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }
    
    .item-category {
        font-size: 0.85rem;
        color: #64ffda; /* Neon Teal */
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .item-price {
        font-size: 1.8rem;
        font-weight: 500;
        color: #ffd700;
        text-shadow: 0 0 10px rgba(255, 215, 0, 0.3);
    }

    /* Quantity Styling */
    .qty-wrapper {
        background: rgba(0, 0, 0, 0.3);
        border-radius: 50px;
        padding: 5px 10px;
        border: 1px solid rgba(255,255,255,0.1);
        display: inline-flex;
        align-items: center;
    }

    .qty-wrapper input {
        background: transparent;
        border: none;
        color: white;
        width: 40px;
        text-align: center;
        font-weight: bold;
        font-size: 1.1rem;
    }

    .btn-qty {
        color: #8892b0;
        font-size: 1.2rem;
        width: 30px;
        height: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        transition: 0.2s;
        text-decoration: none;
    }
    
    .btn-qty:hover { 
        background: rgba(100, 255, 218, 0.1);
        color: #64ffda;
    }

    /* Buttons */
    .btn-checkout {
        background: linear-gradient(90deg, #64ffda, #00bf8f);
        color: #0a192f;
        padding: 12px 35px;
        border-radius: 30px;
        font-weight: 800;
        text-transform: uppercase;
        border: none;
        box-shadow: 0 0 20px rgba(100, 255, 218, 0.4);
        transition: 0.3s;
        text-decoration: none;
        display: inline-block;
    }
    
    .btn-checkout:hover {
        transform: translateY(-3px);
        box-shadow: 0 0 30px rgba(100, 255, 218, 0.6);
        color: #0a192f;
    }

    .btn-buy-item {
        background: transparent;
        border: 2px solid #64ffda;
        color: #64ffda;
        padding: 6px 20px;
        border-radius: 20px;
        font-weight: 600;
        transition: 0.3s;
    }

    .btn-buy-item:hover {
        background: rgba(100, 255, 218, 0.1);
        box-shadow: 0 0 15px rgba(100, 255, 218, 0.3);
    }

    .btn-remove {
        color: #ff5f57;
        font-size: 1.5rem;
        transition: 0.3s;
        padding: 10px;
    }
    
    .btn-remove:hover {
        color: #ff3333;
        transform: rotate(90deg);
        text-shadow: 0 0 10px #ff3333;
    }

    /* Shayari Card */
    .shayari-card {
        text-align: center;
        margin-top: 60px;
        padding: 40px;
        background: rgba(0,0,0,0.4);
        border-radius: 20px;
        border: 1px solid rgba(255,215,0,0.2);
        position: relative;
        overflow: hidden;
        box-shadow: 0 0 50px rgba(0,0,0,0.5);
    }
    
    .shayari-card::before {
        content: '"';
        position: absolute;
        top: -20px; left: 20px;
        font-size: 10rem;
        color: rgba(255, 255, 255, 0.05);
        font-family: serif;
    }

    .shayari-text {
        font-family: 'Dancing Script', cursive;
        font-size: 2.2rem;
        background: linear-gradient(to right, #ffd700, #ffaa00);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        margin-bottom: 15px;
        line-height: 1.4;
    }
    
    /* Team Badge */
    .team-badge {
        margin-top: 25px;
        background: rgba(255,255,255,0.05);
        padding: 10px 25px;
        border-radius: 50px;
        display: inline-block;
        font-weight: 500;
        color: #a8b2d1;
        border: 1px solid rgba(255,255,255,0.1);
        letter-spacing: 1px;
        font-size: 0.9rem;
    }

    .team-badge span {
        color: #64ffda;
        font-weight: 700;
    }

    @media (max-width: 768px) {
        .cart-item-3d { flex-direction: column; text-align: center; gap: 20px; }
        .total-header { flex-direction: column; gap: 15px; text-align: center; }
        .total-header::before { width: 100%; height: 5px; top: 0; left: 0; }
    }
</style>
</head>
<body>
	<%@include file="/includes/navbar.jsp"%>

	<div class="container my-3 pb-5">
		
        <div class="total-header" data-tilt data-tilt-max="3">
            <div>
                <div class="total-label">Total Amount Payable</div>
                <div class="total-price">$ ${(total>0)?dcf.format(total):0}</div>
            </div>
            <a class="btn-checkout" href="cart-check-out">
                Secure Checkout <i class="fas fa-shield-alt ml-2"></i>
            </a>
        </div>

        <div class="mt-5">
            <%
            if (cart_list != null && cartProduct != null) {
                for (Cart c : cartProduct) {
            %>
            
            <div class="cart-item-3d" data-tilt data-tilt-max="5" data-tilt-scale="1.02">
                
                <div class="item-details" style="flex: 2;">
                    <h4><%=c.getName()%></h4>
                    <div class="item-category"><%=c.getCategory()%></div>
                </div>

                <div class="item-price mx-3" style="flex: 1;">
                    $<%= dcf.format(c.getPrice())%>
                </div>

                <div style="flex: 2;">
                    <form action="order-now" method="post" class="d-flex align-items-center justify-content-center gap-4">
                        <input type="hidden" name="id" value="<%= c.getId()%>">
                        
                        <div class="qty-wrapper">
                            <a class="btn-qty" href="quantity-inc-dec?action=dec&id=<%=c.getId()%>">
                                <i class="fas fa-minus"></i>
                            </a>
                            <input type="text" name="quantity" value="<%=c.getQuantity()%>" readonly>
                            <a class="btn-qty" href="quantity-inc-dec?action=inc&id=<%=c.getId()%>">
                                <i class="fas fa-plus"></i>
                            </a>
                        </div>

                        <button type="submit" class="btn btn-buy-item">Buy Now</button>
                    </form>
                </div>

                <div style="flex: 0.5; text-align: right;">
                    <a href="remove-from-cart?id=<%=c.getId() %>" class="btn-remove" title="Remove Item">
                        <i class="fas fa-times"></i>
                    </a>
                </div>

            </div>
            
            <%
                }
            } else {
            %>
            <div class="text-center mt-5" style="color: #8892b0;">
                <i class="fas fa-shopping-basket fa-3x mb-3"></i>
                <h3>Your cart is empty. Time to fill it up!</h3>
            </div>
            <%
            }
            %>
        </div>

        <div class="shayari-card" data-tilt>
            <p class="shayari-text">
                " Paisa wahi bachata hai, jo samajhdaari se kharch karta hai, <br>
                Fizool kharchi se shaan nahi, sirf jeb halki hoti hai. "
            </p>
            <div style="color: #ffd700; font-size: 0.9rem; letter-spacing: 2px; text-transform: uppercase;">
                — Smart Shopping Mantra
            </div>
            
            <div class="team-badge">
                Crafted by: <span>Kartik, Karan, Kartikey, Garv</span>
            </div>
        </div>

	</div>

	<%@include file="/includes/footer.jsp"%>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.0/vanilla-tilt.min.js"></script>
    <script>
        VanillaTilt.init(document.querySelectorAll("[data-tilt]"), {
            max: 5,
            speed: 400,
            glare: true,
            "max-glare": 0.1,
        });
    </script>
</body>
</html>