<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
 
<body class="  m-0 p-0" style="background: #ACAEE2;min-height: 100vh;">

	
	<div class="container-fluid p-0  m-0">
	
	<div class="row  m-0   m-0" >
	<!-- Left section  -->
	<div class="col-3 p-0  "  >
	<jsp:include page="busmenu.jsp"></jsp:include>
	</div>
	<!-- Rightsection  -->
	<div class="col-9   m-0  mt-3 p-0  " style="max-height: 95vh;overflow-y:auto; "  >
	<!-- Bus  -->
	<jsp:include page="${page}"></jsp:include>
	</div>
	</div>
	
	</div>
	
	 
</body> 
 
 

</body>
</html>