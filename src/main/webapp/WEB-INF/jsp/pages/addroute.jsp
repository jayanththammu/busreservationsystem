<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<div class="d-flex flex-column align-items-center p-3 ">

	<h3 class="text-center mb-4">Add Route</h3>

	<form style="background:#f2f4f7;" action="${pageContext.request.contextPath}/route/add"
		method="POST" class="card  shadow rounded p-3 d-flex flex-column gap-3 text-dark w-50 ">

		<div class="mb-2 form-floating  ">
			<input type="text" id="from" class="form-control" name="routeFrom"
				placeholder="from" /> <label class="  " for="from">From</label>
		</div>

		<div class="mb-2  form-floating">
			<input type="text" id="to" class="form-control" name="routeTo"
				placeholder="Enter destination city" /> <label
				class="form-label fw-semibold" for="to">To</label>
		</div>

		<div class="mb-3 form-floating">
			<input type="number" id="distance" name="distance"
				class="form-control" placeholder="Enter distance in km" /> <label
				class="  fw-semibold" for="distance">Distance(km)</label>
		</div>

		<input class="btn btn-primary w-50 mx-auto" type="submit"
			value="Add Route" />

	</form>
</div>
