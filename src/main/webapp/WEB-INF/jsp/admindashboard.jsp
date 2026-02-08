 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>
.nav-link:hover {
    color: #0dcaf0 !important;
}

.dashboard-card {
    transition: transform 0.2s ease-in-out;
}

.dashboard-card:hover {
    transform: translateY(-5px);
}
</style>
</head>

<body class="bg-dark">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow px-3">
    <div class="container-fluid">
        <span class="navbar-brand fw-bold text-white">
            Bus Reservation System
        </span>

        <ul class="navbar-nav ms-auto d-flex flex-row gap-3">

            <li class="nav-item">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/admin/reservations">
                   <i class="bi bi-ticket-perforated"></i> Reservations
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/admin/feedback">
                   <i class="bi bi-chat-left-text"></i> Feedbacks
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/routedashboard">
                   <i class="bi bi-signpost-split"></i> Routes
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/bus">
                   <i class="bi bi-bus-front"></i> Buses
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link text-danger fw-semibold"
                   href="${pageContext.request.contextPath}/logout">
                   <i class="bi bi-box-arrow-right"></i> Logout
                </a>
            </li>
        </ul>
    </div>
</nav>

<div class="container mt-5">

    <h3 class="text-light text-center fw-bold mb-4">Admin Dashboard</h3>

    <div class="row g-4 justify-content-center">

        <div class="col-md-3">
            <div class="card dashboard-card border-0 shadow">
                <div class="card-body text-center">
                    <i class="bi bi-signpost-split text-primary fs-1"></i>
                    <h5 class="mt-2">Total Routes</h5>
                    <span class="badge bg-primary fs-5">${routecount}</span>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card dashboard-card border-0 shadow">
                <div class="card-body text-center">
                    <i class="bi bi-bus-front text-success fs-1"></i>
                    <h5 class="mt-2">Total Buses</h5>
                    <span class="badge bg-success fs-5">${buscount}</span>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card dashboard-card border-0 shadow">
                <div class="card-body text-center">
                    <i class="bi bi-ticket-perforated text-warning fs-1"></i>
                    <h5 class="mt-2">Total Reservations</h5>
                    <span class="badge bg-warning text-dark fs-5">
                        ${ReservationsCount}
                    </span>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card dashboard-card border-0 shadow">
                <div class="card-body text-center">
                    <i class="bi bi-chat-left-text text-info fs-1"></i>
                    <h5 class="mt-2">Total Feedback</h5>
                    <span class="badge bg-info text-dark fs-5">
                        ${feedbackCount}
                    </span>
                </div>
            </div>
        </div>

    </div>
</div>

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
 