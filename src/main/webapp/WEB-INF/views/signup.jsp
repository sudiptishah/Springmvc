<%@ page contentType="text/html;charset=UTF-8" language="java" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Registration</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>

    <body>
        <div class="card">
            <h1>User Registration</h1>

            <p id="errorMessage" style="color: red; display: none;"></p>

            <form id="signupForm">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" required>

                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" required>

                <label for="address">Address</label>
                <input type="text" id="address" name="address" required>

                <label for="contactNumber">Contact Number</label>
                <input type="tel" id="contactNumber" name="contactNumber" required>

                <label for="password">Password</label>
                <input type="password" id="password" name="password" required minlength="6"
                    placeholder="At least 6 characters"
                    style="padding: 8px; border: 1px solid #ccc; border-radius: 4px; width: 100%; box-sizing: border-box; margin-bottom: 5px;">
                <small style="color: #666; font-size: 0.8em; margin-bottom: 15px; display: block;">* Must be at least 6
                    characters</small>

                <button type="submit">Create My Account</button>
            </form>

            <p style="text-align: center; margin-top: 15px;">
                Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a>
            </p>
        </div>

        <script>
            document.getElementById('signupForm').addEventListener('submit', function (e) {
                e.preventDefault();

                const data = {
                    name: document.getElementById('name').value,
                    email: document.getElementById('email').value,
                    address: document.getElementById('address').value,
                    contactNumber: document.getElementById('contactNumber').value,
                    password: document.getElementById('password').value
                };

                fetch('${pageContext.request.contextPath}/api/users/register', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(data)
                })
                    .then(response => response.json())
                    .then(result => {
                        if (result.status === 'success') {
                            window.location.href = '${pageContext.request.contextPath}/login';
                        } else if (result.status === 'error') {
                            const message = result.message || 'Please fix the errors.';
                            const errEl = document.getElementById('errorMessage');
                            errEl.innerText = message;
                            errEl.style.display = 'block';
                        } else {
                            let errString = '';
                            if (result.errors) {
                                for (const key in result.errors) {
                                    errString += result.errors[key] + '\n';
                                }
                            }
                            const errEl = document.getElementById('errorMessage');
                            errEl.innerText = errString || 'Validation error.';
                            errEl.style.display = 'block';
                        }
                    })
                    .catch(err => {
                        const errEl = document.getElementById('errorMessage');
                        errEl.innerText = 'An unexpected error occurred. Please try again.';
                        errEl.style.display = 'block';
                    });
            });
        </script>
    </body>

    </html>