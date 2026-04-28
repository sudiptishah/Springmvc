<%@ page contentType="text/html;charset=UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
              <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a></li>
              <li class="nav-item"><a class="nav-link" href="#products">Featured</a></li>
              <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/products/list"
                  style="color:var(--primary-hover); font-weight:600;">Product Catalog</a></li>
              <li class="nav-item"><a class="nav-link" href="about.html">About</a></li>
              <li class="nav-item"><a class="nav-link" href="contact.html">Contact</a></li>
              <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/signup">Register</a>
              </li>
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
          <a href="#products" class="btn btn-dark">Featured</a>
          <a href="${pageContext.request.contextPath}/products/list" class="btn btn-outline-dark ms-2"
            style="border: 2px solid #343a40; font-weight: 500;">View Full Catalog</a>
          <a href="${pageContext.request.contextPath}/signup" class="btn btn-primary ms-2">Register</a>
        </div>
      </header>

      <!-- PRODUCTS SECTION -->
      <section id="products" class="container mt-5">
        <h2 class="text-center mb-5">Our Top Products</h2>
        <div class="row">
          <c:choose>
            <c:when test="${empty products}">
              <div class="col-12 text-center text-muted py-4">
                <p>No products available yet. Come back later!</p>
              </div>
            </c:when>
            <c:otherwise>
              <c:forEach var="product" items="${products}">
                <div class="col-md-4 col-lg-3 mb-4">
                  <div class="card product-card h-100 shadow-sm border-0"
                    style="border-radius: 15px; overflow: hidden; transition: transform 0.3s;">
                    <c:choose>
                      <c:when test="${not empty product.imagePath}">
                        <img src="${pageContext.request.contextPath}/uploads/${product.imagePath}" class="card-img-top"
                          style="height: 200px; object-fit: cover;">
                      </c:when>
                      <c:otherwise>
                        <img src="https://via.placeholder.com/200x200?text=No+Image" class="card-img-top"
                          style="height: 200px; object-fit: cover;">
                      </c:otherwise>
                    </c:choose>
                    <div class="card-body text-center d-flex flex-column">
                      <h5 class="fw-bold mb-2">${product.name}</h5>
                      <p class="text-muted small mb-3 flex-grow-1"
                        style="display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;">
                        ${product.description}</p>
                      <p class="fs-5 fw-semibold mb-3">Rs. ${product.price}</p>
                      <button class="btn btn-dark mt-auto w-100"
                        onclick="alert('Added ' + '${product.name}' + ' to cart!')">Add to Cart</button>
                      <!-- Buy Option -->
                      <button class="btn btn-outline-dark mt-2 w-100" style="border-width: 2px;"
                        onclick="window.location.href='${pageContext.request.contextPath}/login'">Buy Now</button>
                    </div>
                  </div>
                </div>
              </c:forEach>
            </c:otherwise>
          </c:choose>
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