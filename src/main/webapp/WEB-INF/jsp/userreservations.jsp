<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Reservations</title>
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet">
</head>

<body class="bg-dark">

<div class="container mt-5">
   <div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="text-light mb-0">My Reservations</h3>

    <a href="${pageContext.request.contextPath}/user"
       class="btn btn-outline-light">
        ← Back to Dashboard
    </a>
</div>


    <div class="table-responsive">
        <table class="table table-dark table-hover table-bordered align-middle">
            <thead class="table-primary">
                <tr>
                    <th>ID</th>
                    <th>Status</th>
                    <th>Amount</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>From</th>
                    <th>To</th>
                    <th>Bus</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="reservation" items="${reservations}">
                    <tr>
                        <td>${reservation.id}</td>
                        <td>${reservation.reservationStatus}</td>
                        <td>₹${reservation.reservationAmount}</td>
                        <td>${reservation.reservationDate}</td>
                        <td>${reservation.reservationTime}</td>
                        <td>${reservation.source}</td>
                        <td>${reservation.destination}</td>
                        <td>${reservation.bus.busName}</td>

                        <td>
                           

                            <a href="${pageContext.request.contextPath}/user/feedback/${reservation.id}"
                               class="btn btn-sm btn-outline-success">Feedback</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
