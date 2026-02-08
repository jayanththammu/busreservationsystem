<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="d-flex flex-column align-items-center p-3">
	<h3 class="text-center text-white mb-4">Update</h3>
	<form action="${PageContext.request.contextPath}/updatebus"
		method="POST"
		class="card  shadow rounded p-3 d-flex flex-column gap-3 text-dark w-75 ">
		<input type="hidden" name="id" value="${bus.id}">
		<div class="mb-3 form-floating">

			<input class="form-control" id="bus" type="text"
				value="${bus.busName}" name="busName" placeholder="bus" /> <label
				for="bus">Bus</label>
		</div>
		<div class="mb-3 form-floating">
			<input class="form-control" id="busType" type="text"
				value="${bus.busType}" name="busType" placeholder="bus Type" /> <label
				for="busType">Bus Type</label>
		</div>
		<div class="mb-3 form-floating">
			<input class="form-control" id="driverName" type="text"
				name="driverName" value="${bus.driverName}"
				placeholder="driver Name" /> <label for="driverName">Driver
				Name</label>
		</div>
		<div class="mb-3 form-floating">
			<input class="form-control" id="seats" type="number" name="seats"
				value="${bus.seats}" placeholder="driver Name" /> <label
				for="seats">seats</label>
		</div>
		<div class="mb-3 form-floating">
			<input class="form-control" id="availableSeats" type="number"
				name="availableSeats" value="${bus.availableSeats}"
				placeholder="available Seats" /> <label for="availableSeats">availableSeats</label>
		</div>
		<div class="mb-3 form-floating">
			<input class="form-control" type="time" id="arrivalTime"
				placeholder="arrival Time" name="arrivalTime"
				value="${bus.arrivalTime}" /> <label for="arrivalTime">arrivalTime</label>
		</div>

		<div class="mb-3 form-floating">
			<input class="form-control" type="time" id="departureTime"
				placeholder="departure Time" name="departureTime"
				value="${bus.departureTime}" /> <label for="departureTime">departureTime</label>
		</div>
		<div class="mb-3 form-floating">
			<input class="form-control" type="number" id="price" name="price"
				placeholder="Price" value="${bus.price}" /> <label id="price">price</label>
		</div>

		<div class="mb-3 py-1 form-floating">
			<select id="route" class="form-control" name="routeId">

				<c:forEach var="route" items="${routes}">

					<option value="${route.id}"
						${bus !=null && bus.route != null && bus.route.id==route.id?'selected="selected"':''}>
						${route.routeFrom}-${route.routeTo}</option>

				</c:forEach>
			</select> <label for="route">Route</label>
		</div>

		<div class="d-flex justify-content-center">
			<input type="submit"
				class="btn btn-primary w-50 mx-auto mb-4 text-center" value="Update" />
		</div>

	</form>
</div>
>
