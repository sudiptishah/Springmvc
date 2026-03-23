<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<title>User Registration</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body {
    background: #D6F0FF; /* soft sky blue */
}

.register-box {
    width: 420px;
    margin: auto;
    margin-top: 100px;
    padding: 30px;
    background: #A0D8FF; /* sky blue box */
    border-radius: 10px;
    box-shadow: 0 8px 20px rgba(0, 102, 204, 0.15); /* subtle blue shadow */
}

.register-box h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #004080; /* deep sky blue for heading */
}

</style>

</head>

<body>

<div class="register-box">

<h2>User Registration</h2>

<form action="userRegister" method="post">

<div class="mb-3">
<label>Name</label>
<input type="text" name="name" class="form-control" required>
</div>

<div class="mb-3">
<label>Email</label>
<input type="email" name="email" class="form-control" required>
</div>

<div class="mb-3">
<label>Password</label>
<input type="password" name="password" class="form-control" required>
</div>

<button class="btn btn-primary w-100">Register</button>

</form>

</div>

</body>
</html>