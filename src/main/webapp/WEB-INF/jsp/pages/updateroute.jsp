<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>



<div class="d-flex flex-column align-items-center p-3">
	<h3 class="text-center mb-4">Modify</h3>
	<form
		action="${pageContext.request.contextPath}/route/update/${route.id}"
		method="POST"
		class="card  shadow rounded p-3 d-flex flex-column gap-3 text-dark w-50 ">
		<div class="mb-2 form-floating  ">
			<input type="text"	class="form-control" name="routeFrom" placeholder="From"
				value="${route.routeFrom}" />
			<label class="form-label">From</label> 
		</div>
		<div class="mb-2 form-floating  ">
			<input type="text"	class="form-control" name="routeTo" placeholder="To"
				value="${route.routeTo}" />
			<label class="form-label">To</label> 
		</div>
		<div class="mb-2 form-floating  ">
			<input type="number"	class="form-control" placeholder="From" name="distance"
				value="${route.distance}" />
			<label class="form-label">Distance</label> 
		</div>

		<input class="btn btn-primary w-50 mx-auto mb-4" type="submit" />

	</form>

</div>