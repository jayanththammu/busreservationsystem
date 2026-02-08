<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<div class="d-flex flex-column align-items-center m-0  p-3 ">
	<h3 class="text-center text-light  mb-3 ">Available Buses</h3>
	<table class="table table-hover table-bordered w-100  ">
		<thead class="table-dark">
			<tr>
				<th>bus</th>
				<th>busType</th>
				<th>driverName</th>
				<th>seats</th>
				<th>availableSeats</th>
				<th>arrivalTime</th>
				<th>departureTime</th>
				<th>price</th>
				<th>Route</th>
				<th>Modify</th>
				<th>Delete</th>

			</tr>
		</thead>
		<tbody>
			<c:forEach var="bus" items="${buses}">
				<tr>
					<td>${bus.busName}</td>
					<td>${bus.busType}</td>
					<td>${bus.driverName}</td>
					<td>${bus.seats}</td>
					<td>${bus.availableSeats}</td>
					<td>${bus.arrivalTime}</td>
					<td>${bus.departureTime}</td>
					<td>${bus.price}</td>
					<td>${bus.route.routeFrom}to ${bus.route.routeTo}</td>
					<td><a class="btn btn-primary"
						href="bus?page=updatebus&id=${bus.id}">Modify</a></td>

					<td><a class="btn btn-danger" href="bus/delete?id=${bus.id}">Delete</a></td>

				</tr>
			</c:forEach>

		</tbody>
	</table>
</div>
