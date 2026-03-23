<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
<title>User Registration</title>

<link rel="stylesheet" href="resources/style.css">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<h2>User Registration</h2>

<form:form action="register" method="post" modelAttribute="user">

<div class="mb-3">
<label>First Name</label>
<form:input path="firstName" class="form-control"/>
</div>

<div class="mb-3">
<label>Last Name</label>
<form:input path="lastName" class="form-control"/>
</div>

<div class="mb-3">
<label>Email</label>
<form:input path="email" class="form-control"/>
</div>

<div class="mb-3">
<label>Phone</label>
<form:input path="phone" class="form-control"/>
</div>

<div class="mb-3">
<label>Password</label>
<form:password path="password" class="form-control"/>
</div>

<button type="submit" class="btn btn-primary">Register</button>

</form:form>

</div>

</body>
</html>