<!DOCTYPE html>
<html lang="en">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<!-- Meta, title, CSS, favicons, etc. -->
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

	<c:set var="contextPath" value="${pageContext.request.contextPath}" />
	<title>Beebox | Add Product</title>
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
	<link rel="stylesheet" type="text/css"
		  href="https://cdn.datatables.net/1.10.19/css/jquery.dataTables.min.css">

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
								<h2>Add Product</h2>
								<div class="clearfix"></div>
							</div>
							<form method="POST" name="addProduct" id="addProduct"
								  action="addProduct" >
								<div class="x_content">
									<br />
									<div class="col-md-6 col-xs-12">

										<div class="form-horizontal form-label-left">
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Name
													<span class="required">*</span>
												</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
													<input type="text" class="form-control"
														   name="name" maxlength="60" id="name"
													>
													<span id="nameError" class="error"></span>
												</div>
											</div>
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Code <span class="required">*</span>
												</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
													<input type="text" class="form-control"
														   name="code" maxlength="60" id="code"  onblur="checkCode()"
													>
													<span id="codeError" class="error"></span>
												</div>
											</div>


										</div>
									</div>
									<div class="col-md-6 col-xs-12">

										<div class="form-horizontal form-label-left">

											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Status  <span class="required">*</span>
												</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
													<select class="form-control" id="productStatus"
															name="productStatus">
														<option value="">Select</option>
														<option value="Active">Active</option>
														<option value="In Active">In Active</option>
													</select>
													<span id="productStatusError" class="error"></span>
												</div>
											</div>
										</div>
									</div>
								</div>
								<div class="clearfix"></div>
								<div class="ln_solid"></div>
								<div class="form-group">
									<div class="col-md-6 col-sm-6 col-xs-12 col-md-offset-3">
										<button class="btn btn-primary" onClick="history.go(0);"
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
				<div class="clearfix"></div>
				<div class="row">
					<div class="col-md-12 col-sm-12 col-xs-12">
						<div class="x_panel">
							<div class="x_title">
								<h2>Product List</h2>
								<ul class="nav navbar-right panel_toolbox">
									<li class="dropdown"><a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-expanded="false">
										<button onClick="exportTableToExcel()" class="btn btn-primary">Export to Excel</button>
									</a></li>
								</ul>
								<ul class="nav navbar-right panel_toolbox">
									<li><a><b>Total Records : <font color="red">${fn:length(listProduct)}</font></b></a></li>
								</ul>
								<div class="clearfix"></div>
							</div>
							<div class="x_content">
								<div class="table-responsive">
											<table id="viewMemberList"
												   class="table table-striped jambo_table bulk_action">
												<thead>
												<tr class="headings">
													<th class="column-title">No</th>
													<th class="column-title">Product Name</th>
													<th class="column-title">Code</th>
													<th class="column-title">License Sold</th>
													<th class="column-title no-link last">Status</th>
												</tr>
												</thead>
												<tbody>
												<c:forEach var="listProductTemp" items="${listProduct}"
														   varStatus="status">
													<tr>
														<td>${status.index + 1}</td>
														<td><a style="color: blue;" href="productUpdate/<c:out value='${listProductTemp.id}'/>">${listProductTemp.name}</a></td>
														<td>${listProductTemp.code}</td>
														<td>${listProductTemp.productSold}</td>
														<td>${listProductTemp.productStatus}</td>
													</tr>
												</c:forEach>
												</tbody>
											</table>
								</div>
							</div>
						</div>
					</div>
				</div>

			</div>
		</div>
		<!-- /page content -->

		<!-- footer content -->
		<footer>
			<div class="pull-right">
				<a href="https://www.ezeepayservices.com/">Copyright � 2021 -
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
<script
		src="${pageContext.request.contextPath}/resources/vendors/bootstrap/dist/js/bootstrap.min.js"></script>
<!-- FastClick -->
<script src="${pageContext.request.contextPath}/resources/vendors/fastclick/lib/fastclick.js"></script>
<!-- NProgress -->
<script src="${pageContext.request.contextPath}/resources/vendors/nprogress/nprogress.js"></script>
<!-- iCheck -->
<script src="${pageContext.request.contextPath}/resources/vendors/iCheck/icheck.min.js"></script>
<!-- Datatables -->
<script type='text/javascript'
		src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.5.0/js/bootstrap-datepicker.min.js"></script>

<!-- Custom Theme Scripts -->
<script src="${pageContext.request.contextPath}/resources/build/js/custom.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
<script type="text/javascript" charset="utf8"
		src="https://cdn.datatables.net/1.10.19/js/jquery.dataTables.js"></script>


<script>
	$(document).ready(function() {
		$("#addProduct").validate({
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
				address: {
					required: true,
					maxlength: 300
				},
				productStatus: {
					required: true,
					maxlength: 300
				},
			},
			messages: {
				name: {
					required: "Please enter the product name",
					maxlength: "Name can be a maximum of 60 characters"
				},
				code: {
					required: "Please enter the product code",
					maxlength: "Code can be a maximum of 60 characters"
				},
				mobile: {
					required: "Please enter the mobile number",
					number: "Please enter a valid mobile number",
					minlength: "Mobile number should be 10 digits",
					maxlength: "Mobile number should be 10 digits"
				},
				address: {
					required: "Please enter the address",
					maxlength: "Address can be a maximum of 300 characters"
				},
				productStatus: {
					required: "Please select the status",
					maxlength: "Status can be a maximum of 60 characters"
				},
			},
			errorPlacement: function(error, element) {
				var errorMsg = element.attr('id') + "Error";
				error.appendTo("#" + errorMsg);
			}
		});
	});

	function exportTableToExcel() {
		var table = document.getElementById("viewMemberList");
		var workbook = XLSX.utils.table_to_book(table, {sheet: "Sheet1"});
		XLSX.writeFile(workbook, "license_data.xlsx");
	}

	function checkCode() {
		const code = $('#code').val();
		const contextPath = '<%= request.getContextPath() %>';
		if (code) {
			$.ajax({
				url: `${contextPath}/checkProductCode`,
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
	$(document).ready(function() {
		$('#viewMemberList').DataTable({
			"bFilter": false,
			"bLengthChange": false,
			"bInfo": false,
		});
	});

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
