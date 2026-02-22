<style>
    /* Navbar 3D Glass Effect */
    .navbar {
        background: rgba(255, 255, 255, 0.05) !important;
        backdrop-filter: blur(15px);
        -webkit-backdrop-filter: blur(15px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        box-shadow: 0 4px 30px rgba(0, 0, 0, 0.5);
        transition: 0.3s;
    }

    /* KTMart Brand Logo */
    .navbar-brand {
        font-weight: 800;
        font-size: 1.8rem;
        color: #fff !important;
        text-transform: uppercase;
        letter-spacing: 2px;
        text-shadow: 0 0 10px rgba(0, 198, 255, 0.7), 0 0 20px rgba(0, 198, 255, 0.5);
        transition: transform 0.3s;
    }

    .navbar-brand:hover {
        transform: scale(1.05) translateZ(10px);
        color: #00c6ff !important;
    }

    /* Navigation Links */
    .nav-link {
        color: rgba(255, 255, 255, 0.8) !important;
        font-weight: 500;
        margin: 0 10px;
        transition: all 0.3s ease;
        position: relative;
    }

    .nav-link:hover {
        color: #fff !important;
        transform: translateY(-2px);
        text-shadow: 0 0 8px rgba(255, 255, 255, 0.8);
    }

    /* Active/Hover Underline Effect */
    .nav-link::after {
        content: '';
        position: absolute;
        width: 0;
        height: 2px;
        bottom: 0;
        left: 0;
        background-color: #00c6ff;
        transition: width 0.3s;
    }

    .nav-link:hover::after {
        width: 100%;
    }

    /* Cart Badge */
    .badge-cart {
        background: linear-gradient(135deg, #ff0055, #ff4b2b);
        color: white;
        border-radius: 50%;
        padding: 5px 8px;
        font-size: 0.8rem;
        position: relative;
        top: -10px;
        left: -5px;
        box-shadow: 0 0 10px rgba(255, 0, 85, 0.6);
        animation: pulse-badge 2s infinite;
    }

    @keyframes pulse-badge {
        0% { box-shadow: 0 0 0 0 rgba(255, 0, 85, 0.7); }
        70% { box-shadow: 0 0 0 10px rgba(255, 0, 85, 0); }
        100% { box-shadow: 0 0 0 0 rgba(255, 0, 85, 0); }
    }

    /* Mobile Toggler */
    .navbar-toggler {
        border-color: rgba(255,255,255,0.5);
    }
    .navbar-toggler-icon {
        background-image: url("data:image/svg+xml;charset=utf8,%3Csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath stroke='rgba(255, 255, 255, 0.8)' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3E%3C/svg%3E") !important;
    }
</style>

<nav class="navbar navbar-expand-lg">
	<div class="container">
		<a class="navbar-brand" href="index.jsp">
            <i class="fas fa-cube mr-2"></i>KTMart
        </a>
		<button class="navbar-toggler" type="button" data-toggle="collapse"
			data-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
	
		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item">
                    <a class="nav-link" href="index.jsp"><i class="fas fa-home mr-1"></i> Home</a>
                </li>
				<li class="nav-item">
                    <a class="nav-link" href="cart.jsp">
                        <i class="fas fa-shopping-cart mr-1"></i> Cart 
                        <span class="badge badge-cart">${cart_list.size()}</span>
                    </a>
                </li>
				<%
				if (auth != null) {
				%>
				<li class="nav-item">
                    <a class="nav-link" href="orders.jsp"><i class="fas fa-box-open mr-1"></i> Orders</a>
                </li>
				<li class="nav-item">
                    <a class="nav-link" href="log-out"><i class="fas fa-sign-out-alt mr-1"></i> Logout</a>
                </li>
				<%
				} else {
				%>
				<li class="nav-item">
                    <a class="nav-link" href="login.jsp"><i class="fas fa-user mr-1"></i> Login</a>
                </li>
				<%
				}
				%>
			</ul>
		</div>
	</div>
</nav>