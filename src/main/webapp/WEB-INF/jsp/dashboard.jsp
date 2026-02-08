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
<link href="${pageContext.request.contextPath}/css/userDashboard.css"
	rel="stylesheet">
</head>
<body>



	<nav class="navbar navbar-expand-lg   shadow text-white">
		<div class="container-fluid">
			<div class="d-flex align-items-center gap-2">
				<span class="navbar-brand fw-semibold text-white"> Bus
					Reservation System </span> <a href="/user/reservations"
					class="nav-link text-white p-2"> My Reservations </a>
			</div>

			<ul class="navbar-nav">

				<li class="navbar-item "><a class="nav-link text-white"
					href="${PageContext.request.contextPath}/login">Admin Login</a>
				<li class="navbar-item"><a class="nav-link text-white"  href="${PageContext.request.contextPath}/user/reg">Register</a></li>
				<li class="navbar-item"><a class="nav-link text-white"	href=${isAuthenticated ?'/logout' : '/user/login'}>${isAuthenticated ?"Logout" :"Login"}</a>
			</ul>
		</div>
	</nav>

	<div
		class="container-fluid    py-5 d-flex justify-content-center top  ">

		<div class="   card p-4 shadow bg-light" style="width: 350px;">

			<div class="mb-3">

				<form action="${PageContext.request.contextPath}/user/bus/get">

					<div class="mb-3">
						<label class="form-label  fw-semibold">From</label> <input
							type="text" class="form-control"
							placeholder="Enter from location" name="routeFrom">
					</div>


					<div class="mb-4">
						<label class="form-label  fw-semibold">To</label> <input
							type="text" class="form-control" placeholder="Enter To location"
							name="routeTo">
					</div>

					<div class="d-flex justify-content-center">
						<input type="submit" class="btn btn-primary  ">
					</div>
				</form>
			</div>

		</div>
	</div>

 

	<c:if test="${not empty buses}">

		<div class="container bg-light text-dark p-3 mt-4 rounded">
			<div class="row g-3">
				<c:forEach var="bus" items="${buses}">
					<div class="col-md-4 col-sm-6">
						<div class="card shadow-sm">
							<div class="card-body">
								<div class="d-flex justify-content-between align-items-center">
									<h5 class="card-title fw-bold">${bus.busName}</h5>
									<span class="text-muted small">${bus.route.routeFrom} →
										${bus.route.routeTo}</span>
								</div>
								<hr>

								<p class="mb-1">
									<strong>Arrival:</strong> ${bus.arrivalTime}
								</p>
								<p class="mb-1">
									<strong>Departure:</strong> ${bus.departureTime}
								</p>
								<p class="mb-0">
									<strong>Seats:</strong> ${bus.availableSeats} / ${bus.seats}
								</p>

								<div class="mt-3">
									<a
										href="${pageContext.request.contextPath}/user/reserve?id=${bus.id}"
										class="btn btn-primary btn-sm w-100">Book Now</a>
								</div>
							</div>
						</div>
					</div>
				</c:forEach>
			</div>
		</div>


	</c:if>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>