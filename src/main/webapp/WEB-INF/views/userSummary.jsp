<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<title>Registration Successful</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f2ede7;
}

/* ===== Summary Box ===== */
.summary-box {
    width: 420px;
    margin: auto;
    margin-top: 120px;
    padding: 30px;
    background: #e0f7ff; /* soft sky-blue background */
    border-radius: 10px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
    text-align: center;
}

.summary-box table {
    margin-top: 20px;
    width: 100%;
    border-collapse: collapse;
}

.summary-box th,
.summary-box td {
    padding: 12px 15px;
    border-bottom: 1px solid #b3e5fc; /* light blue border */
}

.summary-box th {
    color: #0288d1; /* sky-blue header text */
    font-weight: 600;
}

.summary-box td {
    color: #1a1a1a;
}

</style>

</head>

<body>

<div class="summary-box">

<h3>Registration Successful</h3>

<p>Your submitted details:</p>

<table class="table table-bordered">

<tr>
<th>Name</th>
<td>${user.name}</td>
</tr>

<tr>
<th>Email</th>
<td>${user.email}</td>
</tr>

<tr>
<th>Password</th>
<td>${user.password}</td>
</tr>

</table>

<a href="userRegister" class="btn btn-warning">Employee Registration</a>

</div>

</body>
</html>