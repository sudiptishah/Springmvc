<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Glow Beauty Nepal - Add Product</title>
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #fca5a5;
                --primary-hover: #f87171;
                --bg-color: #fdf2f8;
                --text-dark: #4b5563;
            }

            body {
                font-family: 'Outfit', sans-serif;
                background: linear-gradient(135deg, #fce7f3 0%, #fbcfe8 100%);
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                margin: 0;
                padding: 20px;
            }

            .container {
                background: rgba(255, 255, 255, 0.85);
                backdrop-filter: blur(16px);
                padding: 40px;
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
                width: 100%;
                max-width: 500px;
            }

            h2 {
                text-align: center;
                color: var(--text-dark);
                margin-bottom: 30px;
                font-weight: 600;
            }

            .form-group {
                margin-bottom: 20px;
            }

            label {
                display: block;
                margin-bottom: 8px;
                color: var(--text-dark);
                font-weight: 500;
                font-size: 0.95rem;
            }

            input[type="text"],
            input[type="number"],
            textarea,
            input[type="file"] {
                width: 100%;
                padding: 12px;
                border: 2px solid #fce7f3;
                border-radius: 10px;
                background: rgba(255, 255, 255, 0.9);
                color: var(--text-dark);
                font-family: 'Outfit', sans-serif;
                box-sizing: border-box;
                transition: all 0.3s ease;
            }

            input:focus,
            textarea:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(252, 165, 165, 0.2);
            }

            textarea {
                resize: vertical;
                min-height: 100px;
            }

            button {
                width: 100%;
                padding: 14px;
                background: var(--primary);
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 1.1rem;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 4px 6px rgba(252, 165, 165, 0.3);
            }

            button:hover {
                background: var(--primary-hover);
                transform: translateY(-2px);
                box-shadow: 0 6px 12px rgba(252, 165, 165, 0.4);
            }

            .nav-links {
                text-align: center;
                margin-top: 20px;
            }

            .nav-links a {
                color: var(--primary-hover);
                text-decoration: none;
                font-weight: 500;
            }

            .nav-links a:hover {
                text-decoration: underline;
            }
        </style>
    </head>

    <body>

        <div class="container">
            <h2>✨ Glow Beauty Nepal</h2>
            <p style="text-align:center; color:#6b7280; margin-top:-20px; margin-bottom:20px;">Add Skincare Product</p>

            <c:if test="${not empty error}">
                <p style="color: red; text-align: center;">${error}</p>
            </c:if>

            <form action="${pageContext.request.contextPath}/products/add" method="POST" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="name">Product Name</label>
                    <input type="text" id="name" name="name" required placeholder="e.g. Glowing Vitamin C Serum">
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" required
                        placeholder="Describe the glowing benefits..."></textarea>
                </div>

                <div class="form-group">
                    <label for="price">Price (NPR)</label>
                    <input type="number" step="0.01" id="price" name="price" required placeholder="1500">
                </div>

                <div class="form-group">
                    <label for="offers">Offers / Discount</label>
                    <input type="text" id="offers" name="offers" placeholder="e.g. 10% Off">
                </div>

                <div class="form-group">
                    <label for="otherDetails">Other Details</label>
                    <input type="text" id="otherDetails" name="otherDetails" placeholder="e.g. 50ml, All skin types">
                </div>

                <div class="form-group">
                    <label for="image">Product Image (Uploads)</label>
                    <input type="file" id="image" name="image" accept="image/*" required>
                </div>

                <button type="submit">Upload Product</button>
            </form>

            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/products/list">View Catalog</a>
            </div>
        </div>

    </body>

    </html>