<!DOCTYPE html>
<html lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<!-- Meta, title, CSS, favicons, etc. -->
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://www.springframework.org/tags" prefix="fn"%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<title>Beebox | Edit Company</title>
<link rel="icon" type="image/png"
	href="${pageContext.request.contextPath}/resources/img/beebox_logo.png">
<!-- Bootstrap -->
<link
	href="${contextPath}/resources/vendors/bootstrap/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Font Awesome -->
<link
	href="${contextPath}/resources/vendors/font-awesome/css/font-awesome.min.css"
	rel="stylesheet">
<!-- NProgress -->
<link href="${contextPath}/resources/vendors/nprogress/nprogress.css"
	rel="stylesheet">
<!-- iCheck -->
<link
	href="${contextPath}/resources/vendors/iCheck/skins/flat/green.css"
	rel="stylesheet">
<!-- bootstrap-wysiwyg -->
<link
	href="${contextPath}/resources/vendors/google-code-prettify/bin/prettify.min.css"
	rel="stylesheet">
<!-- Select2 -->
<link
	href="${contextPath}/resources/vendors/select2/dist/css/select2.min.css"
	rel="stylesheet">
<!-- Switchery -->
<link
	href="${contextPath}/resources/vendors/switchery/dist/switchery.min.css"
	rel="stylesheet">
<!-- starrr -->
<link href="${contextPath}/resources/vendors/starrr/dist/starrr.css"
	rel="stylesheet">
<!-- bootstrap-daterangepicker -->
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.5.0/css/bootstrap-datepicker3.min.css"
	rel="stylesheet">
<!-- Custom Theme Style -->
<link href="${contextPath}/resources/build/css/custom.min.css"
	rel="stylesheet">

</head>

<body class="nav-md">
	<div class="container body">
		<div class="main_container">
			<div class="col-md-3 left_col">
				<div class="left_col scroll-view">
					<div class="navbar nav_title" style="border: 0;">
						<a href="#" class="site_title"><img
							src="${pageContext.request.contextPath}/resources/img/tantis_logo.png"
							height="50" /><span>&nbsp;Anvil License</span></a>
					</div>

					<div class="clearfix"></div>
					<!-- sidebar menu -->
					<div id="sidebar-menu"
						class="main_menu_side hidden-print main_menu">
						<div class="menu_section">
							<ul class="nav side-menu">
								<li><a><i class="fa fa-home"></i> Company Info <span
										class="fa fa-chevron-down"></span></a>
									<ul class="nav child_menu">
										<li><a
											href="${pageContext.request.contextPath}/addCompanys">Add
												Company</a></li>
										<li><a
											href="${pageContext.request.contextPath}/viewCompany">View
												Company</a></li>
									</ul></li>
								<li><a><i class="fa fa-edit"></i>Seller Info <span
										class="fa fa-chevron-down"></span></a>
									<ul class="nav child_menu">
										<li><a href="${pageContext.request.contextPath}/addSellers">Add Seller</a></li>
										<li><a href="${pageContext.request.contextPath}/viewSeller">View Seller</a></li>
									</ul></li>
								<li>
									<a href="${pageContext.request.contextPath}/addProducts">
										<i class="fa fa-desktop"></i> Product Info
									</a>
								</li>
								<li><a><i class="fa fa-table"></i> Activation <span
										class="fa fa-chevron-down"></span></a>
									<ul class="nav child_menu">
										<li><a href="${pageContext.request.contextPath}/addLicenses">Add Activation</a></li>
										<li><a href="${pageContext.request.contextPath}/viewLicense">View
											Activation</a></li>
									</ul></li>
							</ul>
						</div>
					</div>
					<!-- /sidebar menu -->
				</div>
			</div>

			<!-- top navigation -->
			<div class="top_nav">
				<div class="nav_menu">
					<nav>
						<div class="nav toggle">
							<a id="menu_toggle"><i class="fa fa-bars"></i></a>
						</div>
						<ul class="nav navbar-nav navbar-right">
							<li class=""><a href="javascript:;"
								class="user-profile dropdown-toggle" data-toggle="dropdown"
								aria-expanded="false"> <img
									src="${pageContext.request.contextPath}/resources/img/user.png"
									alt="">
							</a>
								<ul class="dropdown-menu dropdown-usermenu pull-right">
									<li><a href="${pageContext.request.contextPath}/logout"><i
											class="fa fa-sign-out pull-right"></i> Log Out</a></li>
								</ul></li>
						</ul>
					</nav>
				</div>
			</div>
			<!-- /top navigation -->

			<!-- page content -->
			<div class="right_col" role="main">
				<div class="">
					<div class="clearfix"></div>
					<div class="row">
						<div class="col-md-12 col-sm-12 col-xs-12">
							<div class="x_panel">
								<div class="x_title">
									<h2>Edit Company <span class="required" style="color: red;">*</span></h2>
									<div class="clearfix"></div>
								</div>
                                <form method="POST" name="${pageContext.request.contextPath}/addCompany" id="addCompany" action="${pageContext.request.contextPath}/addCompany" >
									<div class="x_content">
										<br />
										<div class="col-md-6 col-xs-12">
											<div class="form-horizontal form-label-left">
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">Name
													</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control"
															name="name" maxlength="60" id="name"  value="${company.name}"
															>
														<span id="nameError" class="error"></span>
													</div>
												</div>
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">Code
													</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control"
															name="code" maxlength="60" id="code"  value="${company.code}"
															   onblur="checkCode()">
														<span id="codeError" class="error"></span>
													</div>
												</div>
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">
														Mobile No
													</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control"
															name="mobile" id="mobile" value="${company.mobile}"
															   onblur="checkPhone()">
														<span id="mobileError" class="error"></span>
													</div>
												</div>
												
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">Alternative No
													</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" name="mobile1" value="${company.mobile1}"
															id="mobile1" onblur="checkPhone1()" >
														<span id="mobile1Error" class="error"></span>
													</div>
												</div>
										
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">Email
														Id </label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" maxlength="60" value="${company.emailId}"
															name="emailId" id="emailId" >
														<span id="emailIdError" class="error"></span>

													</div>
												</div>

                                                <div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">Address
													</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<textarea class="form-control" name="address" rows="3"
															maxlength="300" id="address">${company.address}</textarea>
														<span id="addressError" class="error"></span>
													</div>
												</div>

												
												
												
											</div>
										</div>
										<div class="col-md-6 col-xs-12">

											<div class="form-horizontal form-label-left">		
												
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">City
														 </label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" name="city" value="${company.city}"
															maxlength="20" id="city" >
														<span id="cityError" class="error"></span>
													</div>
												</div>
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">Pincode
														 </label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" maxlength="60"
															name="pincode" id="pincode" value="${company.pincode}"
															>
														<span id="pincodeError" class="error"></span>
													</div>
												</div>
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">State Name
														 </label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" maxlength="60"
															name="state" id="state" value="${company.state}"
															placeholder="State">
														<span id="stateError" class="error"></span>
													</div>
												</div>
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">PAN
														</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" maxlength="60"
															name="panno" id="panno" value="${company.panno}"
															   onblur="checkPan()">
														<span id="pannoError" class="error"></span>
													</div>
												</div>
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">GSTIN
													</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" maxlength="60"
															name="gstin" id="gstin" value="${company.gstin}"
															   onblur="checkGst()">
														<span id="gstinError" class="error"></span>
													</div>
												</div>
												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">
														User Name </label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" maxlength="60"
															name="userName" id="userName"  value="${company.userName}"
															>
														<span id="userNameError" class="error"></span>
													</div>
												</div>

                                                <div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">
														User Contact </label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<input type="text" class="form-control" maxlength="60"
															name="userContact" id="userContact" value="${company.userContact}"
															>
														<span id="userContactError" class="error"></span>
													</div>
												</div>
												<input type="hidden" name="id" maxlength="60" id="id" value="${company.id}">

												<div class="form-group">
													<label class="control-label col-md-3 col-sm-3 col-xs-12">Status
													</label>
													<div class="col-md-9 col-sm-9 col-xs-12">
														<select class="form-control" id="statusc" name="statusc">
															<option value="">Select</option>
															<option value="Active" ${company.statusc == 'Active' ? 'selected' : ''}>Active</option>
															<option value="In Active" ${company.statusc == 'In Active' ? 'selected' : ''}>In Active</option>
														</select>
														<span id="statuscError" class="error"></span>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="clearfix"></div>
									<div class="ln_solid"></div>
									<div class="form-group">
										<div class="col-md-6 col-sm-6 col-xs-12 col-md-offset-3">
											<button class="btn btn-primary" onClick="window.location.href='${pageContext.request.contextPath}/viewCompany';"
												type="button">Cancel</button>
<%--											<button class="btn btn-primary"--%>
<%--												onClick="window.location.reload();" type="reset">Reset</button>--%>
											<button type="submit" class="btn btn-success">Submit</button>
										</div>
									</div>
								</form>
							</div>
						</div>
					</div>
				</div>
			</div>
			<!-- /page content -->

			<!-- footer content -->
			<footer>
				<div class="pull-right">
					<a href="https://beebox.in/">Copyright � 2021 -
						All Rights Reserved</a>
				</div>
				<div class="clearfix"></div>
			</footer>
			<!-- /footer content -->
		</div>
	</div>

	<!-- jQuery -->
	<script
		src="${contextPath}/resources/vendors/jquery/dist/jquery.min.js"></script>
	<!-- jQuery -->
	<script src="${contextPath}/resources/js/jquery.validate.js"></script>
	<!-- Bootstrap -->
	<script
		src="${contextPath}/resources/vendors/bootstrap/dist/js/bootstrap.min.js"></script>
	<!-- FastClick -->
	<script
		src="${contextPath}/resources/vendors/fastclick/lib/fastclick.js"></script>
	<!-- NProgress -->
	<script src="${contextPath}/resources/vendors/nprogress/nprogress.js"></script>
	<!-- bootstrap-progressbar -->
	<script
		src="${contextPath}/resources/vendors/bootstrap-progressbar/bootstrap-progressbar.min.js"></script>
	<!-- iCheck -->
	<script src="${contextPath}/resources/vendors/iCheck/icheck.min.js"></script>
	<!-- bootstrap-daterangepicker -->
	<script src="${contextPath}/resources/vendors/moment/min/moment.min.js"></script>
	<script
		src="${contextPath}/resources/vendors/bootstrap-daterangepicker/daterangepicker.js"></script>
	<!-- bootstrap-wysiwyg -->
	<script
		src="${contextPath}/resources/vendors/bootstrap-wysiwyg/js/bootstrap-wysiwyg.min.js"></script>
	<script
		src="${contextPath}/resources/vendors/jquery.hotkeys/jquery.hotkeys.js"></script>
	<script
		src="${contextPath}/resources/vendors/google-code-prettify/src/prettify.js"></script>
	<!-- jQuery Tags Input -->
	<script
		src="${contextPath}/resources/vendors/jquery.tagsinput/src/jquery.tagsinput.js"></script>
	<!-- Switchery -->
	<script
		src="${contextPath}/resources/vendors/switchery/dist/switchery.min.js"></script>
	<!-- Select2 -->
	<script
		src="${contextPath}/resources/vendors/select2/dist/js/select2.full.min.js"></script>
	<!-- Parsley -->
	<script
		src="${contextPath}/resources/vendors/parsleyjs/dist/parsley.min.js"></script>
	<!-- Autosize -->
	<script
		src="${contextPath}/resources/vendors/autosize/dist/autosize.min.js"></script>
	<!-- jQuery autocomplete -->
	<script
		src="${contextPath}/resources/vendors/devbridge-autocomplete/dist/jquery.autocomplete.min.js"></script>
	<!-- starrr -->
	<script src="${contextPath}/resources/vendors/starrr/dist/starrr.js"></script>
	<!-- Custom Theme Scripts -->
	<script type='text/javascript'
		src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.5.0/js/bootstrap-datepicker.min.js"></script>
	<script src="${contextPath}/resources/build/js/custom.min.js"></script>
<%--	<script type="text/javascript">--%>
<%--		$(".classdate").datepicker({--%>
<%--			calendarWeeks : true,--%>
<%--			todayHighlight : true,--%>
<%--			autoclose : true,--%>
<%--			format : 'dd-mm-yyyy',--%>
<%--		})--%>
<%--		$(document)--%>
<%--				.ready(--%>
<%--						function() {--%>
<%--							$("#updateMember")--%>
<%--									.validate(--%>
<%--											{--%>
<%--												rules : {--%>

<%--													membershipNo : "required",--%>
<%--													dateofbirth : "required",--%>
<%--													memberName : "required",--%>
<%--													category : "required",--%>
<%--													memberType : "required",--%>
<%--													address : "required",--%>
<%--													dateofenroll : "required",--%>
<%--													verify : "required",--%>
<%--													nationality : "required",--%>
<%--													validupto : "required",--%>
<%--													contactNo : "required",--%>
<%--													contactNo : {--%>
<%--														required : true,--%>
<%--														minlength : 10,--%>
<%--														maxlength : 10,--%>
<%--														number : true--%>
<%--													},--%>
<%--												},--%>
<%--												messages : {--%>
<%--													membershipNo : "Please enter your membership id",--%>
<%--													dateofbirth : "Please enter your date of birth",--%>
<%--													memberName : "Please enter your member name ",--%>
<%--													category : "Please select your category",--%>
<%--													memberType : "Please select your member type",--%>
<%--													address : "Please enter your address",--%>
<%--													dateofenroll : "Please enter your date of enroll",--%>
<%--													verify : "Please enter your verify",--%>
<%--													nationality : "Please enter your nationality",--%>
<%--													validupto : "Please enter your validupto",--%>
<%--													contactNo : "Please enter your mobile number",--%>
<%--													contactNo : {--%>
<%--														required : "Please enter a mobile number",--%>
<%--														minlength : "Please enter valid mobile number",--%>
<%--														maxlength : "Please enter maximum 10 number",--%>
<%--														number : "Enter number only"--%>
<%--													}--%>

<%--												},--%>
<%--												errorElement : "em",--%>
<%--												errorPlacement : function(--%>
<%--														error, element) {--%>
<%--													// Add the `help-block` class to the error element--%>
<%--													error--%>
<%--															.addClass("help-block");--%>

<%--													if (element.prop("type") === "checkbox") {--%>
<%--														error--%>
<%--																.insertAfter(element--%>
<%--																		.parent("label"));--%>
<%--													} else {--%>
<%--														error--%>
<%--																.insertAfter(element);--%>
<%--													}--%>
<%--												},--%>
<%--												highlight : function(element,--%>
<%--														errorClass, validClass) {--%>
<%--													$(element)--%>
<%--															.parents(--%>
<%--																	".col-sm-9")--%>
<%--															.addClass(--%>
<%--																	"has-error")--%>
<%--															.removeClass(--%>
<%--																	"has-success");--%>
<%--												},--%>
<%--												unhighlight : function(element,--%>
<%--														errorClass, validClass) {--%>
<%--													$(element)--%>
<%--															.parents(--%>
<%--																	".col-sm-9")--%>
<%--															.addClass(--%>
<%--																	"has-success")--%>
<%--															.removeClass(--%>
<%--																	"has-error");--%>
<%--												}--%>
<%--											});--%>
<%--						});--%>
<%--		$(document)--%>
<%--				.ready(--%>
<%--						function() {--%>
<%--							var selectedValue = memberType.value;--%>
<%--							if (selectedValue == "Yearly Member") {--%>
<%--								document.getElementById("associateMemberDiv").style.display = "block";--%>
<%--							} else {--%>
<%--								document.getElementById("associateMemberDiv").style.display = "none";--%>
<%--							}--%>
<%--							var selectedValue = memberInfoType.value;--%>

<%--							if (selectedValue == "Permanent Member") {--%>
<%--								document.getElementById("permanantMemberDiv").style.display = "block";--%>
<%--								document.getElementById("memberTypeDiv").style.display = "block";--%>
<%--							} else {--%>
<%--								document.getElementById("permanantMemberDiv").style.display = "none";--%>
<%--								document.getElementById("memberTypeDiv").style.display = "none";--%>
<%--							}--%>

<%--							var selectedValueotherUnionMember = otherUnionMember.value;--%>
<%--							if (selectedValueotherUnionMember == "Yes") {--%>
<%--								document.getElementById("otherUnionMemberDiv").style.display = "block";--%>
<%--							} else {--%>
<%--								document.getElementById("otherUnionMemberDiv").style.display = "none";--%>
<%--							}--%>
<%--						});--%>
<%--		function GetSelectedMemberType(ddlSuggestion) {--%>
<%--			var selectedValue = memberType.value;--%>
<%--			if (selectedValue == "Yearly Member") {--%>
<%--				document.getElementById("associateMemberDiv").style.display = "block";--%>
<%--			} else {--%>
<%--				document.getElementById("associateMemberDiv").style.display = "none";--%>
<%--			}--%>
<%--		}--%>

<%--		function GetSelectedInfoType(ddlSuggestion) {--%>
<%--			$('#membershipNo').val("");--%>
<%--			$("#memberType").prop("selectedIndex", 0);--%>
<%--			$('#memberType').prop('disabled', false);--%>
<%--			var selectedValue = memberInfoType.value;--%>
<%--			if (selectedValue == "Permanent Member") {--%>
<%--				document.getElementById("permanantMemberDiv").style.display = "block";--%>
<%--				//document.getElementById("permanantFundDiv").style.display = "block";--%>
<%--			} else {--%>
<%--				document.getElementById("permanantMemberDiv").style.display = "none";--%>
<%--				//document.getElementById("permanantFundDiv").style.display = "none";--%>
<%--			}--%>
<%--			if (selectedValue == "Associate Member") {--%>
<%--				$('#membershipNo').val("AM");--%>
<%--				$("#memberType").prop("selectedIndex", 2);--%>
<%--				$('#memberType').prop('disabled', true);--%>
<%--				$(".status").html("");--%>
<%--				document.getElementById("associateMemberDiv").style.display = "block";--%>
<%--			} else {--%>
<%--				document.getElementById("associateMemberDiv").style.display = "none";--%>
<%--			}--%>
<%--		}--%>

<%--		function GetSelectedOtherUnionType(ddlSuggestion) {--%>
<%--			var selectedValue = otherUnionMember.value;--%>
<%--			if (selectedValue == "Yes") {--%>
<%--				document.getElementById("otherUnionMemberDiv").style.display = "block";--%>
<%--			} else {--%>
<%--				document.getElementById("otherUnionMemberDiv").style.display = "none";--%>
<%--			}--%>
<%--		}--%>
<%--	</script>--%>
	<script>
		$(document).ready(function() {
			$("#addCompany").validate({
				rules: {
					name: {
						required: true,
						maxlength: 60
					},
					code: {
						required: true,
						maxlength: 60
					},
					mobile: {
						required: true,
						number: true,
						minlength: 10,
						maxlength: 10
					},
					mobile1: {
						required: true,
						number: true,
						minlength: 10,
						maxlength: 10
					},
					address: {
						required: true,
						maxlength: 300
					},
					statusc: {
						required: true,
						maxlength: 300
					},
					emailId: {
						required: true,
						maxlength: 60
					},
					city:{
						required: true,
						maxlength: 60
					},
					pincode:{
						required: true,
						maxlength: 60
					},
					state:{
						required: true,
						maxlength: 60
					},
					panno:{
						required: true,
						maxlength: 60
					},
					gstin:{
						required: true,
						maxlength: 60
					},
					userName:{
						required: true,
						maxlength: 60
					},
					userContact:{
						required: true,
						maxlength: 60
					},

				},
				messages: {
					name: {
						required: "Please enter the company name",
						maxlength: "Name can be a maximum of 60 characters"
					},
					code: {
						required: "Please enter the company code",
						maxlength: "Code can be a maximum of 60 characters"
					},
					mobile: {
						required: "Please enter the mobile number",
						number: "Please enter a valid mobile number",
						minlength: "Mobile number should be 10 digits",
						maxlength: "Mobile number should be 10 digits"
					},
					mobile1: {
						required: "Please enter the mobile number",
						number: "Please enter a valid mobile number",
						minlength: "Mobile number should be 10 digits",
						maxlength: "Mobile number should be 10 digits"
					},
					address: {
						required: "Please enter the address",
						maxlength: "Address can be a maximum of 300 characters"
					},
					statusc: {
						required: "Please enter the status",
						maxlength: "Status can be a maximum of 60 characters"
					},
					emailId: {
						email: "Please enter a valid email address",
						maxlength: "Email can be a maximum of 60 characters"
					},
					city: {
						city: "Please enter a city",
						maxlength: "Email can be a maximum of 60 characters"
					},
					pincode: {
						pincode: "Please enter a pincode",
						maxlength: "Email can be a maximum of 60 characters"
					},
					state: {
						email: "Please enter a state",
						maxlength: "Email can be a maximum of 60 characters"
					},
					panno: {
						email: "Please enter a panno",
						maxlength: "Email can be a maximum of 60 characters"
					},
					gstin: {
						email: "Please enter a gstin",
						maxlength: "Email can be a maximum of 60 characters"
					},
					userName: {
						email: "Please enter a userName",
						maxlength: "Email can be a maximum of 60 characters"
					},
					userContact: {
						email: "Please enter a userContact",
						maxlength: "Email can be a maximum of 60 characters"
					},
				},
				errorPlacement: function(error, element) {
					var errorMsg = element.attr('id') + "Error";
					error.appendTo("#" + errorMsg);
				}
			});
		});

		function checkGst() {
			const gstin = $('#gstin').val();
			const contextPath = '<%= request.getContextPath() %>';
			if (gstin) {
				$.ajax({
					url: `${contextPath}/checkgst`,
					type: 'GET',
					data: { gstin: gstin },
					success: function(data) {
						if (data) {
							alert("Gst already exists!");
						} else {
							console.log("Gst is unique.");
						}
					},
					error: function(xhr, status, error) {
						console.error('Error:', error);
					}
				});
			} else {
				console.log("Gst input is empty.");

			}
		}
		function checkCode() {
			const code = $('#code').val();
			const contextPath = '<%= request.getContextPath() %>';
			if (code) {
				$.ajax({
					url: `${contextPath}/checkcode`,
					type: 'GET',
					data: { code: code },
					success: function(data) {
						if (data) {
							alert("Code already exists!");
						} else {
							console.log("Code is unique.");
						}
					},
					error: function(xhr, status, error) {
						console.error('Error:', error);
					}
				});
			} else {
				console.log("Code input is empty.");

			}
		}

		function checkPhone() {
			const phone = $('#mobile').val();
			const contextPath = '<%= request.getContextPath() %>';
			if (phone) {
				$.ajax({
					url: `${contextPath}/checkphone`,
					type: 'GET',
					data: { phone: phone },
					success: function(data) {
						if (data) { // Check if the phone exists
							alert("Phone already exists!");
						} else {
							console.log("Phone number is unique.");
						}
					},
					error: function(xhr, status, error) {
						console.error('Error:', error);
					}
				});
			} else {
				console.log("Phone number input is empty.");
				$('#phoneDisplay').text("");
			}
		}
		function checkPhone1() {
			const phone = $('#mobile1').val();
			const contextPath = '<%= request.getContextPath() %>';
			if (phone) {
				$.ajax({
					url: `${contextPath}/checkphone1`,
					type: 'GET',
					data: { phone: phone },
					success: function(data) {
						if (data) { // Check if the phone exists
							alert("Phone already exists!");
						} else {
							console.log("Phone number is unique.");
						}
					},
					error: function(xhr, status, error) {
						console.error('Error:', error);
					}
				});
			} else {
				console.log("Phone number input is empty.");
				$('#phoneDisplay').text("");
			}
		}
		function checkPan() {
			const panno = $('#panno').val();
			const contextPath = '<%= request.getContextPath() %>';
			if (panno) {
				$.ajax({
					url: `${contextPath}/checkpan`,
					type: 'GET',
					data: { panno: panno },
					success: function(data) {
						if (data) { // Check if the pan exists
							alert("Pan Number already exists!");
						} else {
							console.log("Pan Number is unique.");
						}
					},
					error: function(xhr, status, error) {
						console.error('Error:', error);
					}
				});
			} else {
				console.log("Pan number input is empty.");
				$('#phoneDisplay').text("");
			}
		}



	</script>
	<style>
		.required {
			color: red;
		}
		.error {
			color: red;
			display: block;
		}
		.form-control {
			color: black;
		}
	</style>
</body>
</html>
