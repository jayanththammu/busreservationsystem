<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body class="bg-dark">	
		<c:if test="${not empty error}" >
		
		</c:if>


		 	<div class="container   d-flex justify-content-center mt-4 pt-4">

		<form class="form-card w-50 shadow p-4 rounded bg-light"
			action="${PageContext.request.contextPath}/user/reg" method="POST">
			<div class="d-flex justify-content-between mb-3">
				<a href="${PageContext.request.contextPath}/user"
					class="btn  bg-dark text-white shadow-sm"> Home </a>
				<h4 class="h4 text-center  ">Register</h4>
				<span></span>
			</div>
			<div class="mb-3   ">
				<label class="form-label" for="firstName">First Name</label> <input
					class="form-control" type="text" id="firstName" name="firstName"
					placeholder="first name">
			</div>
			<div class="mb-3">
				<label class="form-label" for="lastName">Last Name</label> <input
					class="form-control" type="text" id="lastName" name="lastName"
					placeholder="last name">
			</div>
			<div class="mb-3">
				<label class="form-label" for="email">email</label> <input
					class="form-control" type="text" id="email" name="email"
					placeholder="email">
			</div>
			<div class="mb-3">
				<label class="form-label" for="username">Username</label> <input
					class="form-control" type="text" id="username" name="username"
					placeholder="username">
			</div>
			<div class="mb-3">
				<label class="form-label" for="password">password</label> <input
					class="form-control" type="password" id="password" name="password"
					placeholder="password">
			</div>
			<div class="mb-3">
				<label class="form-label" for="contact">contact</label> <input
					class="form-control" type="number" id="contact" name="contact"
					placeholder="contact">
			</div>
			<div class="d-flex justify-content-center">
				<input type="submit" class="btn btn-outline-primary w-50 "
					value="SignIn" />
			</div>

		</form>
	</div>
	


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>