<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Feedback</title>
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet">
</head>

<body class="bg-dark">

<div class="container d-flex justify-content-center mt-5">
    <div class="card shadow-lg" style="width: 28rem;">
        <div class="card-header bg-primary text-white text-center fw-bold">
            Provide Feedback
        </div>

        <div class="card-body">

            <form action="${pageContext.request.contextPath}/user/feedback" method="post">

                <!-- Hidden Reservation ID -->
                <input type="hidden" name="reservationId" value="${id}">

                <div class="mb-3">
                    <label class="form-label">Driver Rating (1-5)</label>
                    <input type="number" name="driverRating" min="1" max="5"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Service Rating (1-5)</label>
                    <input type="number" name="serviceRating" min="1" max="5"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Overall Rating (1-5)</label>
                    <input type="number" name="overallRating" min="1" max="5"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Comments</label>
                    <textarea name="comments" rows="3"
                              class="form-control" placeholder="Write your feedback..."></textarea>
                </div>

                <div class="d-flex justify-content-between">
                    <a href="${pageContext.request.contextPath}/user"
                       class="btn btn-outline-secondary">Back</a>

                    <button type="submit" class="btn btn-success">
                        Submit Feedback
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
