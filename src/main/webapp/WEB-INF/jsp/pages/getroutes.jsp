<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core"  prefix="c"%>
 <div class="d-flex flex-column align-items-center m-0   p-0 px-3 "  >
	<h3 class="text-center mb-3">Routes</h3>
	<table class="table table-hover table-bordered w-100 "  >
		<thead class="table-dark">
			<tr  >
				<th>From</th>
				<th>To</th>
				<th>Distance</th>
				<th>Modify</th>
				<th>Delete</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="route" items="${routes}">
				<tr >
					<td>${route.routeFrom}</td>
					<td>${route.routeTo}</td>
					<td>${route.distance}</td>
					<td><a
						href="${pageContext.request.contextPath}/routedashboard?page=updateroute&id=${route.id}"
						class="btn btn-primary btn-sm">Modify</a></td>
					<td><a
						href="${pageContext.request.contextPath}/route/delete/${route.id}"
						class="btn btn-danger btn-sm">Delete</a></td>
				</tr>
			</c:forEach>
		</tbody>
	</table>

</div>
 