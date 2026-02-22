<%@page import="cn.techtutorial.model.*"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%
/* Backend Logic - Strictly Unchanged */
User auth = (User) request.getSession().getAttribute("auth");
if (auth != null) {
	response.sendRedirect("index.jsp");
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
<title>KTMart - Kartik's World</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
    /* Global 3D Theme */
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        min-height: 100vh;
        overflow-x: hidden;
    }

    /* 3D Glass Card */
    .login-card {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(15px);
        border-radius: 20px;
        border: 1px solid rgba(255, 255, 255, 0.1);
        box-shadow: 0 25px 45px rgba(0,0,0,0.5);
        padding: 40px;
        color: white;
        transform-style: preserve-3d;
        transform: perspective(1000px);
    }

    /* Floating Elements inside Card */
    .card-header {
        background: transparent;
        border: none;
        font-size: 1.5rem; /* Thoda chhota kiya taaki lamba text fit ho */
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 1px;
        transform: translateZ(40px);
        text-shadow: 0 5px 15px rgba(0,0,0,0.5);
        margin-bottom: 20px;
        line-height: 1.4;
    }

    .form-group {
        margin-bottom: 20px;
        transform: translateZ(30px);
    }

    .form-group label {
        font-size: 0.9rem;
        color: #00c6ff;
        margin-bottom: 5px;
        display: block;
    }

    .form-control {
        background: rgba(255, 255, 255, 0.1) !important;
        border: none;
        border-radius: 30px;
        padding: 10px 20px;
        color: white !important;
        box-shadow: inset 0 2px 5px rgba(0,0,0,0.2);
        transition: 0.3s;
    }

    .form-control:focus {
        background: rgba(255, 255, 255, 0.2) !important;
        box-shadow: 0 0 10px #00c6ff;
        transform: scale(1.02);
    }

    ::placeholder { 
        color: rgba(255, 255, 255, 0.5) !important; 
    }

    /* 3D Button */
    .btn-login {
        background: linear-gradient(90deg, #00c6ff, #0072ff);
        border: none;
        border-radius: 30px;
        padding: 10px 40px;
        font-weight: 700;
        letter-spacing: 1px;
        color: white;
        margin-top: 10px;
        transform: translateZ(50px);
        box-shadow: 0 10px 20px rgba(0, 114, 255, 0.4);
        transition: 0.3s;
        width: 100%;
    }

    .btn-login:hover {
        transform: translateZ(60px) scale(1.05);
        background: linear-gradient(90deg, #0072ff, #00c6ff);
        box-shadow: 0 0 30px #00c6ff;
    }

    /* Owner Signature Style */
    .owner-signature {
        margin-top: 30px;
        font-size: 0.8rem;
        color: rgba(255,255,255,0.6);
        transform: translateZ(20px);
        border-top: 1px solid rgba(255,255,255,0.1);
        padding-top: 15px;
    }
    
    .owner-name {
        color: #ff0055;
        font-weight: bold;
        text-shadow: 0 0 10px rgba(255, 0, 85, 0.5);
    }
</style>
</head>
<body>
	<%@include file="/includes/navbar.jsp"%>

	<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
		
		<div class="col-md-6"> <div class="login-card" data-tilt data-tilt-max="10" data-tilt-speed="400" data-tilt-glare data-tilt-max-glare="0.5">
                
                <div class="card-header text-center">
                    <i class="fas fa-crown fa-2x mb-2" style="color: #ffd700;"></i><br>
                    Kartik Ki Website Par <br> Aapka Swagat Hai pihu ka dost hu	
                </div>
                
                <div class="card-body">
                    <form action="user-login" method="post">
                        
                        <div class="form-group">
                            <label><i class="fas fa-envelope"></i> Email Address</label> 
                            <input type="email" name="login-email" class="form-control" placeholder="Enter your email" required>
                        </div>
                        
                        <div class="form-group">
                            <label><i class="fas fa-lock"></i> Password</label> 
                            <input type="password" name="login-password" class="form-control" placeholder="Enter your password" required>
                        </div>
                        
                        <div class="text-center">
                            <button type="submit" class="btn btn-login">ENTER NOW</button>
                        </div>

                    </form>

                    <div class="text-center owner-signature">
                        Secure System Designed by <br>
                        <span class="owner-name">Kartik Tiwari</span> &copy; 2025
                    </div>
                </div>
            </div>
		</div>

	</div>

	<%@include file="/includes/footer.jsp"%>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.0/vanilla-tilt.min.js"></script>
    <script>
        VanillaTilt.init(document.querySelector(".login-card"), {
            max: 15,
            speed: 400,
            glare: true,
            "max-glare": 0.2,
        });
    </script>
</body>
</html>