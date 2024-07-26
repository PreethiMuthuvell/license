<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
		 pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<!-- Meta, title, CSS, favicons, etc. -->
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1">

	<title>Authorization</title>
	<link rel="icon" type="image/png" href="${pageContext.request.contextPath}/resources/img/tantis_logo.png">
	<script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
	<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
	<link href="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
	<script src="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>

	<!------ Include the above in your HEAD tag ---------->
	<script>
		function RemoveErrorMessageFromPage() {
			var IDofContainer = "my-error-message-container";
			document.getElementById(IDofContainer).innerHTML = "";
			document.getElementById(IDofContainer).style.display = "none";
		}

		function InsertErrorMessageIntoPage(content) {
			var IDofContainer = "my-error-message-container";
			document.getElementById(IDofContainer).style.display = "";
			document.getElementById(IDofContainer).innerHTML = content;
		}

		function validate() {
			RemoveErrorMessageFromPage();
			var str1 = document.getElementById("username").value;
			var str2 = document.getElementById("password").value;

			if (str1 === '') {
				InsertErrorMessageIntoPage("Please enter your username");
				return false;
			}

			if (str2 === '') {
				InsertErrorMessageIntoPage("Please enter your password");
				return false;
			} else {
				return true;
			}
		}

		window.onload = function() {
			document.body.style.overflow = 'hidden';
			var element = document.querySelector('.no-scroll');
			if (element) {
				element.style.overflow = 'hidden';
			}
		}
	</script>

	<style>
		html, body {
			margin: 0%;
			padding: 3%;
			height: 100%;
			width: 100%;
		}

		.login-block {
			width: 95%;
			height: 100%;
			display: flex;

		}

		.banner-sec {
			background: url('${pageContext.request.contextPath}/resources/img/icon.png') no-repeat center center;
			background-size: 73%;
			padding:1%;
			flex: 2;
			position: relative;
		}

		.signup__overlay {
			position: absolute;
			top: 0;
			left: 0;
			width: 100%;
			height: 100%;
			background-color: rgba(0, 0, 0, 0.33);
		}

		.login-sec {
			flex: 1;
			display: flex;
			flex-direction: column;
			justify-content: center;
			padding: 30px;
			background: #fff;
		}

		.login-sec h2 {
			margin-bottom: 30px;
			font-weight: 800;
			font-size: 30px;
			color: #333;
		}

		.login-sec .copy-text {
			text-align: center;
			margin-top: auto;
			font-size: 13px;
		}

		.login-sec .copy-text a {
			color:$vilotecolor;
		}
		.login-sec .copy-text i {
			color: $vilotecolor;
		}

		.container-login100-form-btn {
			text-align: center;
		}

		.wrap-input100 {
			margin-bottom: 20px;
		}

		.label-input100 {
			display: block;
			margin-bottom: 10px;
			font-size: 14px;
			color: #333;
		}

		.input100 {
			width: 100%;
			padding: 10px;
			font-size: 14px;
			border: 1px solid #ccc;
			border-radius: 4px;
		}
	</style>
</head>
<body>
<section class="login-block">
	<div class="banner-sec">
		<div class="signup__overlay"></div>
	</div>
	<div class="login-sec">
		<h2 class="text-center">Login</h2>
		<form action="welcome" name="welcometoezeepay" method="post" onsubmit="return validate();">
			<div class="wrap-input100">
				<span class="label-input100">Username</span>
				<input class="input100" type="text" name="userName" id="username">
			</div>
			<div class="wrap-input100">
				<span class="label-input100">Password</span>
				<input class="input100" type="password" id="password" name="password">
			</div>
			<div id="my-error-message-container" align="center" style="color: red"></div>
			<div class="container-login100-form-btn">
				<button class="btn btn-primary">Login</button>
			</div>
		</form>
		<div class="copy-text">
			Created <i class="fa fa-heart"></i> by <a href="https://bluelobster.io/">Blue Lobster</a>
		</div>
	</div>
</section>
</body>
</html>
