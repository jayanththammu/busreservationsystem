<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login </title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body style="background: #567AC8">
	 

	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-4">
				<div class="card shadow">

					<div class="card-body">
						<h3 class="text-center mb-3">User Login </h3>
						<form action="${pageContext.request.contextPath}/user/login" method="POST">
							<div class="form-floating mb-3">
								<input class="form-control" type="text"  
									name="username" id="username" placeholder="Username" required="required"/>
								<label for="username">username</label>
							</div>
							<div class="form-floating mb-3">
								<input class="form-control" name="password" id="password" type="password" placeholder="" required/>
								<label for="password">password</label>
							</div>
							<div class="d-flex justify-content-center">
							<input type="submit" value="Login" class="btn btn-outline-primary w-50" />
							</div>

						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>