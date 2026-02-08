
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


<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="card shadow-lg border-0" style="width: 26rem; border-radius: 15px;">
        <div class="card-body text-center p-4">

            <!-- Success Icon -->
            <div class="mb-3">
                <i class="bi bi-check-circle-fill text-success" style="font-size: 3rem;"></i>
            </div>

            <h4 class="text-success fw-bold">Payment Successful</h4>
            <p class="text-muted">Your reservation has been confirmed</p>

            <hr>

            <div class="text-start px-3">
                <p><strong>Status:</strong> ${reservation.reservationStatus}</p>
                <p><strong>Amount Paid:</strong> ₹${reservation.reservationAmount}</p>
                <p><strong>Date:</strong> ${reservation.reservationDate}</p>
                <p><strong>Time:</strong> ${reservation.reservationTime}</p>
                <p><strong>From:</strong> ${reservation.source}</p>
                <p><strong>To:</strong> ${reservation.destination}</p>
                <p><strong>User:</strong> ${reservation.user.username}</p>
                <p><strong>Bus:</strong> ${reservation.bus.busName}</p>
            </div>

            <div class="mt-3">
                <a href="/user" class="btn btn-primary w-100">Go to Dashboard</a>
            </div>

        </div>
    </div>
</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
