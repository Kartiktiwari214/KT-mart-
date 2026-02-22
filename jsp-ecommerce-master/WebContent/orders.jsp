<%@page import="java.text.DecimalFormat"%>
<%@page import="cn.techtutorial.dao.OrderDao"%>
<%@page import="cn.techtutorial.connection.DbCon"%>
<%@page import="cn.techtutorial.dao.ProductDao"%>
<%@page import="cn.techtutorial.model.*"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
	<%
    /* Backend Logic - STRICTLY UNCHANGED */
	DecimalFormat dcf = new DecimalFormat("#.##");
	request.setAttribute("dcf", dcf);
	User auth = (User) request.getSession().getAttribute("auth");
	List<Order> orders = null;
	if (auth != null) {
	    request.setAttribute("person", auth);
	    OrderDao orderDao  = new OrderDao(DbCon.getConnection());
		orders = orderDao.userOrders(auth.getId());
	}else{
		response.sendRedirect("login.jsp");
	}
	ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart-list");
	if (cart_list != null) {
		request.setAttribute("cart_list", cart_list);
	}
	%>
<!DOCTYPE html>
<html lang="en">
<head>
<%@include file="/includes/head.jsp"%>
<title>KTMart - My Orders</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: radial-gradient(circle at center, #2b5876, #4e4376); /* Deep Royal Purple/Blue */
        min-height: 100vh;
        color: white;
        overflow-x: hidden;
    }

    .page-title {
        text-align: center;
        margin: 40px 0;
        font-size: 2.5rem;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 2px;
        text-shadow: 0 5px 15px rgba(0,0,0,0.3);
        border-bottom: 2px solid rgba(255,255,255,0.1);
        padding-bottom: 20px;
    }

    /* 3D Order Card */
    .order-card {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(10px);
        border-radius: 15px;
        margin-bottom: 25px;
        padding: 25px;
        border: 1px solid rgba(255,255,255,0.1);
        box-shadow: 0 15px 35px rgba(0,0,0,0.2);
        transform-style: preserve-3d;
        transform: perspective(1000px);
        transition: 0.3s;
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        justify-content: space-between;
    }

    .order-card:hover {
        background: rgba(255, 255, 255, 0.1);
        transform: scale(1.02) translateZ(20px);
        box-shadow: 0 20px 50px rgba(0,0,0,0.4);
        border-color: #00c6ff;
    }

    .order-info {
        flex: 1;
        min-width: 150px;
        text-align: center;
        margin: 5px;
    }

    .order-info label {
        display: block;
        font-size: 0.8rem;
        color: #aaa;
        margin-bottom: 5px;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .order-info span {
        font-size: 1.1rem;
        font-weight: 600;
        color: white;
    }
    
    .price-tag {
        color: #00ff88 !important;
        font-size: 1.3rem !important;
        text-shadow: 0 0 10px rgba(0, 255, 136, 0.4);
    }

    .btn-cancel {
        background: linear-gradient(135deg, #ff416c, #ff4b2b);
        color: white;
        border: none;
        padding: 10px 25px;
        border-radius: 50px;
        font-weight: bold;
        text-decoration: none;
        box-shadow: 0 5px 15px rgba(255, 75, 43, 0.4);
        transition: 0.3s;
        transform: translateZ(30px);
    }

    .btn-cancel:hover {
        transform: translateZ(40px) scale(1.1);
        color: white;
        box-shadow: 0 0 20px #ff4b2b;
    }

    /* Professional Instagram Section */
    .insta-section {
        margin-top: 60px;
        margin-bottom: 40px;
        text-align: center;
        transform-style: preserve-3d;
        transform: perspective(1000px);
    }

    .insta-card {
        background: linear-gradient(45deg, #405de6, #5851db, #833ab4, #c13584, #e1306c, #fd1d1d);
        padding: 3px; /* Border gradient */
        border-radius: 20px;
        display: inline-block;
        box-shadow: 0 10px 30px rgba(225, 48, 108, 0.5);
        transition: 0.5s;
    }

    .insta-content {
        background: #1a1a2e; /* Dark inner bg */
        padding: 30px 60px;
        border-radius: 17px;
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 15px;
    }

    .insta-icon {
        font-size: 3rem;
        background: -webkit-linear-gradient(#f09433, #e6683c, #dc2743, #cc2366, #bc1888);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        animation: pulse 2s infinite;
    }

    .insta-text {
        font-size: 1.5rem;
        font-weight: bold;
        color: white;
    }
    
    .insta-link {
        color: #fff;
        text-decoration: none;
        font-size: 1.1rem;
        border: 1px solid rgba(255,255,255,0.3);
        padding: 10px 30px;
        border-radius: 30px;
        transition: 0.3s;
    }
    
    .insta-link:hover {
        background: white;
        color: #e1306c;
    }

    .insta-card:hover {
        transform: rotateX(10deg) rotateY(10deg) scale(1.05);
    }

    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.1); }
        100% { transform: scale(1); }
    }
    
    .empty-msg {
        text-align: center;
        color: rgba(255,255,255,0.5);
        font-size: 1.5rem;
        margin-top: 50px;
    }
</style>
</head>
<body>
	<%@include file="/includes/navbar.jsp"%>
	
    <div class="container">
		
        <div class="page-title" data-tilt>My Order History</div>

        <div class="orders-container">
			<%
			if(orders != null && !orders.isEmpty()){
				for(Order o:orders){%>
                    
                    <div class="order-card" data-tilt data-tilt-max="5" data-tilt-glare data-tilt-max-glare="0.2">
                        
                        <div class="order-info">
                            <label>Order Date</label>
                            <span><%=o.getDate() %></span>
                        </div>
                        
                        <div class="order-info">
                            <label>Product Name</label>
                            <span><%=o.getName() %></span>
                        </div>
                        
                        <div class="order-info">
                            <label>Category</label>
                            <span><%=o.getCategory() %></span>
                        </div>
                        
                        <div class="order-info">
                            <label>Quantity</label>
                            <span><%=o.getQunatity() %></span>
                        </div>
                        
                        <div class="order-info">
                            <label>Total Price</label>
                            <span class="price-tag">$<%=dcf.format(o.getPrice()) %></span>
                        </div>
                        
                        <div class="order-info">
                            <label>Action</label>
                            <a class="btn-cancel" href="cancel-order?id=<%=o.getOrderId()%>">
                                <i class="fas fa-times-circle"></i> Cancel
                            </a>
                        </div>

					</div>
                    
				<%}
			} else {
			%>
                <div class="empty-msg">You haven't placed any orders yet.</div>
            <%
            }
			%>
		</div>

        <div class="insta-section">
            <div class="insta-card" data-tilt>
                <div class="insta-content">
                    <i class="fab fa-instagram insta-icon"></i>
                    <div class="insta-text">Connect with Founder</div>
                    <div style="color: #ccc; margin-bottom: 10px;">For Support & Updates</div>
                    <a href="https://www.instagram.com/kartik_tiwari216?igsh=YXVnNWcxanhkNXRr" target="_blank" class="insta-link">
                        @kartik_tiwari216 <i class="fas fa-external-link-alt ml-2"></i>
                    </a>
                </div>
            </div>
        </div>

	</div>
    
	<%@include file="/includes/footer.jsp"%>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.0/vanilla-tilt.min.js"></script>
    <script>
        VanillaTilt.init(document.querySelectorAll(".order-card, .insta-card, .page-title"), {
            max: 5,
            speed: 400,
            glare: true,
            "max-glare": 0.1,
        });
    </script>
</body>
</html>