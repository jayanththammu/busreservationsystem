<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>


<div class="px-0 py-3 flex-column  bg-dark text-white  "
	style="min-height: 100vh;" >

	<h4 class=" mb-4  text-center  ">Bus Menu</h4>

	<ul class="list-group list-group-flush  ">

		<li
			class="list-group-item  ${page eq 'admindashboard.jsp' ?'active' :' bg-dark text-white' }    ">
			<a class="text-decoration-none text-white" href="/dashboard">Dashboard</a>
		</li>
		<li
			class="list-group-item ${page eq 'pages/bus/getbus.jsp' ?'active' :' bg-dark text-white' }  ">
			<a href="/bus?page=getbus" class="text-decoration-none text-white">Buses</a>
		</li>
		<li
			class="list-group-item  ${page eq 'pages/bus/addbus.jsp' ? 'active' :' bg-dark text-white' }    ">
			<a href="/bus?page=addbus" class="text-decoration-none text-white">Add
				Bus</a>
		</li>
		<li class="list-group-item  ${page eq 'pages/bus/updatebus.jsp' ? 'active text-white' :' bg-dark text-secondary disabled ' }  ">
		Modify</li>
	</ul>
</div>


