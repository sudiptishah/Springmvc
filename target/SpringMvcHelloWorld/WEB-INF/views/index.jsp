<%@ page contentType="text/html;charset=UTF-8" %>
  <!doctype html>
  <html lang="en">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Glow Beauty Nepal</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <link rel="stylesheet" href="style.css">

  </head>

  <body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
      <div class="container">
        <a class="navbar-brand" href="#">Glow Beauty Nepal</a>
        <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menu">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="menu">
          <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="#products">Products</a></li>
            <li class="nav-item"><a class="nav-link" href="about.html">About</a></li>
            <li class="nav-item"><a class="nav-link" href="contact.html">Contact</a></li>
            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/signup">Register</a></li>
            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login">Login</a></li>
            <li class="nav-item"><a class="nav-link">🛒 (<span id="cart-count">0</span>)</a></li>
          </ul>
        </div>
      </div>
    </nav>

    <!-- HERO SECTION -->
    <header id="main-header" class="text-center py-5" style="background:#D6F0FF;">
      <div class="container">
        <h1>Enhance Your Natural Beauty</h1>
        <p>Premium cosmetic products made for confidence & glow</p>
        <a href="#products" class="btn btn-dark">Shop Now</a>
        <a href="${pageContext.request.contextPath}/signup" class="btn btn-primary ms-2">Register</a>
      </div>
    </header>

    <!-- PRODUCTS SECTION -->
    <section id="products" class="container mt-5">
      <h2 class="text-center mb-5">Our Top Products</h2>
      <div class="row">

        <!-- Product 1 -->
        <div class="col-md-4 col-lg-3 mb-4">
          <div class="card product-card">
            <img src="https://i.pinimg.com/736x/8b/ba/96/8bba96bb15c1a608199781dc8c1f19cb.jpg" class="card-img-top">
            <div class="card-body text-center">
              <h5>Liquid Foundation</h5>
              <p>Rs. 2200</p>
              <button class="btn btn-dark">Add to Cart</button>
            </div>
          </div>
        </div>

        <!-- Product 2 -->
        <div class="col-md-4 col-lg-3 mb-4">
          <div class="card product-card">
            <img src="https://i.pinimg.com/736x/17/5a/60/175a60d6a5547854238e801a1b82d93e.jpg" class="card-img-top">
            <div class="card-body text-center">
              <h5>Matte Lipstick</h5>
              <p>Rs. 1500</p>
              <button class="btn btn-dark">Add to Cart</button>
            </div>
          </div>
        </div>

        <!-- Product 3 -->
        <div class="col-md-4 col-lg-3 mb-4">
          <div class="card product-card">
            <img src="https://i.pinimg.com/1200x/25/c3/fa/25c3fa03659fefed01dd215f48901068.jpg" class="card-img-top">
            <div class="card-body text-center">
              <h5>Volume Mascara</h5>
              <p>Rs. 1800</p>
              <button class="btn btn-dark">Add to Cart</button>
            </div>
          </div>
        </div>

      </div>
    </section>

    <!-- FOOTER -->
    <footer class="text-white text-center p-3 mt-5 bg-dark">
      <h2>Contact Us</h2>
      <p>Glow Beauty Nepal<br>Kathmandu, Nepal<br>Email: contact@glowbeautynepal.com<br>Phone: +977-9800000000</p>
      <p>&copy; 2026 Glow Beauty Nepal. All rights reserved.</p>
    </footer>

  </body>

  </html>