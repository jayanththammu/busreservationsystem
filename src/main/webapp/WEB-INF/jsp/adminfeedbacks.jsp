<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Feedbacks (Admin)</title>
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet">

<style>
.table-hover tbody tr:hover {
    background-color: rgba(255,255,255,0.08);
}
.card-header-custom {
    background: linear-gradient(135deg, #0d6efd, #0dcaf0);
}
</style>
</head>

<body class="bg-dark">

<div class="container mt-5">

   <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="text-light mb-0 fw-bold">All Feedbacks (Admin)</h3>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-outline-light">
            ← Back to Admin Dashboard
        </a>
   </div>

   <div class="card bg-dark border-secondary shadow">
       <div class="card-header card-header-custom text-white fw-bold">
           Feedback Overview
       </div>

       <div class="card-body p-0">
           <div class="table-responsive">
               <table class="table table-dark table-hover table-bordered align-middle mb-0">
                   <thead class="table-primary text-center">
                       <tr>
                           <th>ID</th>
                           <th>User</th>
                           <th>Bus</th>
                           <th>Reservation ID</th>
                           <th>Driver Rating</th>
                           <th>Service Rating</th>
                           <th>Overall Rating</th>
                           <th>Comments</th>
                           <th>Date</th>
                           <th>Time</th>
                       </tr>
                   </thead>

                   <tbody>
                       <c:forEach var="feedback" items="${feedbacks}">
                           <tr class="text-center">
                               <td>${feedback.id}</td>
                               <td class="fw-semibold">
                                   ${feedback.user.username}
                               </td>
                               <td>${feedback.bus.busName}</td>
                               <td>${feedback.reservation.id}</td>
                               <td>${feedback.driverRating}</td>
                               <td>${feedback.serviceRating}</td>
                               <td>${feedback.overallRating}</td>
                               <td class="text-start">
                                   ${feedback.comments}
                               </td>
                               <td>${feedback.feedbackDate}</td>
                               <td>${feedback.submittedAt}</td>
                           </tr>
                       </c:forEach>
                   </tbody>
               </table>
           </div>
       </div>
   </div>
</div>

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
