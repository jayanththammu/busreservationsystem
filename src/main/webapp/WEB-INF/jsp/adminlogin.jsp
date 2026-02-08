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
<body class="bg-light">
	<c:if test="${not empty error}">

	<div class="alert alert-danger text-center">
	${error}
	</div>
	</c:if>

	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-4">
				<div class="card shadow">

					<div class="card-body">
						<h3 class="text-center mb-3">Login</h3>
						<form action="${pageContext.request.contextPath}/login" method="POST">
							<div class="mb-3">
								<input class="form-control" type="text" value="admin123"
									name="userName" readonly="readonly" />
							</div>
							<div class="mb-3">
								<input class="form-control" name="password" type="password" required/>
							</div>

							<input type="submit" value="Login" class="form-control" />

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