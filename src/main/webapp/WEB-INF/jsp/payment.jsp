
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

    <form class="form-card w-50 shadow-lg p-4 rounded-4 bg-light"
          action="${pageContext.request.contextPath}/user/payment" method="POST">

        <!-- PAYMENT CARD -->
        <div class="card shadow border-0 rounded-4 mb-4">

            <div class="card-header bg-primary text-white fw-bold text-center py-3 fs-5">
                <i class="bi bi-wallet2"></i> Payment Summary
            </div>

            <div class="card-body px-4">

                <h5 class="card-title fw-bold text-dark mb-3">
                    <i class="bi bi-bus-front-fill text-primary"></i> ${bus.busName}
                </h5>

                <div class="mb-2">
                    <strong>Route :</strong>
                    <span class="text-dark ms-1">
                        ${bus.route.routeFrom} → ${bus.route.routeTo}
                    </span>
                </div>

                <div class="mb-2">
                    <strong>Seats Requested :</strong>
                    <span class="badge bg-success ms-1">${seatsrequested}</span>
                </div>

                <div class="mb-3">
                    <strong>Date :</strong>
                    <span class="badge bg-info ms-1">${date}</span>
                </div>

                <hr>

                <div class="d-flex justify-content-between align-items-center mt-3">
                    <h6 class="fw-bold">Total Amount :</h6>
                    <h5 class="fw-bold text-primary">
                        ₹ ${bus.price * seatsrequested}
                    </h5>
                </div>

            </div>
        </div>

        <!-- PAY BUTTON -->
        <div class="d-flex justify-content-center">
            <input type="submit"
                   class="btn btn-success w-75 fw-bold py-2"
                   value="Proceed to Pay" />
        </div>
	<input type="hidden" name="seats" value="${seatsrequested}"/>
	 <input type="hidden" name="busId" value="${bus.id}" />
	 
	<input type="hidden" name="source" value="${bus.route.routeFrom}" />
	 <input type="hidden" name="destination" value="${bus.route.routeTo}" />
	 <input type="hidden" name="reservationDate" value="${date}" />
	 <input type="hidden" name="reservationAmount" value="${bus.price * seatsrequested}" />
			
 

    </form>
</div>
	 

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
