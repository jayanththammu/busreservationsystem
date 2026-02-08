
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reservation</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>

<body style="background: #567AC8">

	<div class="container d-flex justify-content-center mt-5 pt-4">

		<form class="form-card w-50 shadow-lg p-4 rounded bg-light"
			action="${PageContext.request.contextPath}/user/payment" method="GET">

			<!-- BUS DETAILS CARD -->
			<div class="card shadow-sm border-0 mb-4 rounded-4">
				<div class="card-header bg-primary text-white fw-bold text-center">
					Bus Details</div>

				<div class="card-body">
					<h5 class="card-title fw-bold text-dark mb-3">
						<i class="bi bi-bus-front-fill text-primary"></i> ${bus.busName}
					</h5>

					<p class="card-text mb-1">
						<strong>Route :</strong> <span class="text-dark">
							${bus.route.routeFrom} → ${bus.route.routeTo} </span>
					</p>

					<p class="card-text mb-1">
						<strong>Available Seats :</strong> <span class="badge bg-success">${bus.seats}</span>
					</p>

					<p class="card-text">
						<strong>Price :</strong> <span class="fw-bold text-primary">₹
							${bus.price}</span>
					</p>
				</div>
			</div>
			
			<input type="hidden" name="id" value="${bus.id}" />
			<input type="hidden" name="source" value="${bus.route.routeFrom}" />
			<input type="hidden" name="destination" value="${bus.route.routeTo}" />
			
			<!-- DATE INPUT -->
			<div class="form-floating mb-3">
				<input type="date" id="date" class="form-control" name="reservationDate" required /> <label
					for="date">Select Travel Date</label>
			</div>

			<!-- SEATS INPUT -->
			<div class="form-floating mb-4">
				<input type="number" id="seats" class="form-control" name="seats" min="1"
					required /> <label for="seats">Seats Requested</label>
			</div>

			<!-- BUTTON -->
			<div class="d-flex justify-content-center">
				<input type="submit" class="btn btn-success w-75 fw-bold"
					value="Proceed To Payment Page" />
			</div>

		</form>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
