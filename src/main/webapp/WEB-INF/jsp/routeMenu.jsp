<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<div class="d-flex flex-column m-0 py-3 px-3 bg-dark"
	style="min-height: 100vh;">
	<h4 class="text-center mb-4">Menu</h4>
	<ul class="list-group list-group-flush">
		<li class="list-group-item    bg-dark"><a
			href="${pageContext.request.contextPath}/dashboard"
			class="text-decoration-none text-white">Dashboard</a></li>

		<li
			class="list-group-item ${page eq 'pages/getroutes.jsp' ? 'active' :'bg-dark'}  "><a
			class="text-decoration-none text-white    "
			href="routedashboard?page=getroutes">Routes</a></li>

		<li
			class="list-group-item ${page eq 'pages/addroute.jsp' ? 'active' :'bg-dark'}"><a
			class="text-decoration-none text-white"
			href="routedashboard?page=addroute">Add</a></li>

		<li
			class="list-group-item disabled ${page eq 'pages/updateroute.jsp' ? 'active text-white' :' bg-dark text-secondary'}  ">
			 Modify</li>


	</ul>
</div>
