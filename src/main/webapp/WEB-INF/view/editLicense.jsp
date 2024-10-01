<html lang="en">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<!-- Meta, title, CSS, favicons, etc. -->
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>



	<c:set var="contextPath" value="${pageContext.request.contextPath}" />
	<title>Beebox | Edit License</title>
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
	<style>
	#viewUserList th {
	font-size: 17px;
		height: 30px;
	}
	#viewUserList td {
	font-size: 13px;
	}
	</style>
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
								<h2>Edit License <span class="required" style="color: red;">*</span></h2>
								<div class="clearfix"></div>
							</div>
							<form method="POST" name="${pageContext.request.contextPath}/addLicense" id="addLicense"
								  action="${pageContext.request.contextPath}/addLicense" >
								<div class="x_content">
									<br />
									<div class="col-md-6 col-xs-12">
									<div class="form-horizontal form-label-left">
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Company</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
<%--													<select class="form-control" id="companyId" name="companyId" disabled>--%>
<%--&lt;%&ndash;														<c:forEach var="company" items="${companyList}">&ndash;%&gt;--%>
<%--&lt;%&ndash;															<option value="${company.id}" ${company.id eq license.companyId ? 'selected' : ''}>${company.name}</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;														</c:forEach>&ndash;%&gt;--%>
<%--	                                                <option value=${company.name}></option>--%>
<%--													</select>--%>
	                                              <%--<select class="form-control" id="companyId" name="companyId">
		                                          <option value="${license.companyId}" selected>${license.companyId}</option>
	                                              </select>--%>
	<select class="form-control" id="companyId" name="companyId">
		<c:forEach var="company" items="${companyList}">
			<!-- Set the product ID in value, but display the product name -->
			<option value="${company.id}" ${company.id eq license.companyId ? 'selected' : ''}>${company.name}</option>
		</c:forEach>
	</select>
													<span id="companyIdError" class="error"></span>
												</div>
											</div>
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Seller Code</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
<%--													<select class="form-control" id="sellerCode" name="sellerCode" disabled>--%>
<%--&lt;%&ndash;														<c:forEach var="seller" items="${sellerList}">&ndash;%&gt;--%>
<%--&lt;%&ndash;															<option value="${seller.code}" ${seller.code eq license.sellerCode ? 'selected' : ''}>${"abc"}</option>&ndash;%&gt;--%>
<%--															<option value="abc">abc</option>--%>
<%--&lt;%&ndash;														</c:forEach>&ndash;%&gt;--%>
<%--													</select>--%>
	                                        <%--<select class="form-control" id="sellerCode" name="sellerCode" >
		                                    <option value="${license.sellerCode}" selected>${license.sellerCode}</option>
	                                        </select>--%>
	<select class="form-control" id="sellerCode" name="sellerCode">
		<c:forEach var="seller" items="${sellerList}">
			<!-- Set the product ID in value, but display the product name -->
			<option value="${seller.code}" ${seller.code eq license.sellerCode ? 'selected' : ''}>${seller.name}</option>
		</c:forEach>
	</select>
													<span id="sellerCodeError" class="error"></span>
												</div>
											</div>
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Product Code</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
<%--													<select class="form-control" id="productCode" name="productCode" disabled>--%>
<%--														<c:forEach var="product" items="${productList}">--%>
<%--															<option value="${product.code}" ${product.code eq license.productCode ? 'selected' : ''}>${product.name}</option>--%>
<%--														</c:forEach>--%>
<%--													</select>--%>
<%--	                                            <select class="form-control" id="productCode" name="productCode">--%>
<%--		                                        <option value="${license.productCode}" selected>${license.productCode}</option>--%>
<%--	                                            </select>--%>
													<select class="form-control" id="productCode" name="productCode">
														<c:forEach var="product" items="${productList}">
															<!-- Set the product ID in value, but display the product name -->
															<option value="${product.code}" ${product.code eq license.productCode ? 'selected' : ''}>${product.name}</option>
														</c:forEach>
													</select>
													<span id="productCodeError" class="error"></span>
												</div>
											</div>
										<div class="form-group">
											  <label class="control-label col-md-3 col-sm-3 col-xs-12">
											     License Key </label>
											     	  <div class="col-md-9 col-sm-9 col-xs-12">
											           <input type="text" class="form-control" maxlength="60"
														 name="licenseKeyDisplay" id="licenseKey" value="${license.key}"
															  disabled >
											          </div>
										</div>
									</div>
									</div>
									<div class="col-md-6 col-xs-12">
										<div class="form-horizontal form-label-left">
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">User Limit</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
													<input type="text" class="form-control" maxlength="60" value="${license.userLimit}"
														   name="userLimit" id="userLimit" >
													<span id="userLimitError" class="error"></span>
												</div>
											</div>

											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">
													Valid Days </label>
												<div class="col-md-9 col-sm-9 col-xs-12">
													<input type="text" class="form-control" maxlength="60"
														   name="validDays" id="validDays" value="${license.validDays}">
													<span id="validDaysError" class="error"></span>
												</div>
											</div>
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Activate From</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
													<input type="text" class="form-control classdate" maxlength="60" value="${license.activateFrom}"
														   name="activateFromDisplay" id="activateFrom" disabled>

													<!-- Hidden input to submit the value -->
													<input type="hidden" name="activateFrom" value="${license.activateFrom}">

													<span id="activateFromError" class="error"></span>
												</div>
											</div>
											<input type="hidden" class="form-control" maxlength="60" value="${license.id}"	name="id" id="id">
											<input type="hidden" class="form-control" maxlength="60" value="${license.key}"	name="key" id="key" >
											<%--<input type="hidden" name="sellerCode" value="${license.sellerCode}">--%>
											<div class="form-group">
												<label class="control-label col-md-3 col-sm-3 col-xs-12">Status
												</label>
												<div class="col-md-9 col-sm-9 col-xs-12">
													<select class="form-control" id="licenseStatus" name="licenseStatus">
														<option value="">Select</option>
														<option value="Active" ${license.licenseStatus == 'Active' ? 'selected' : ''}>Active</option>
														<option value="In Active" ${license.licenseStatus == 'In Active' ? 'selected' : ''}>In Active</option>
													</select>
													<span id="licenseStatusError" class="error"></span>
												</div>
											</div>
										</div>
									</div>
								</div>
								<div class="clearfix"></div>
								<div class="ln_solid"></div>
								<div class="form-group">
									<div class="col-md-6 col-sm-6 col-xs-12 col-md-offset-3">
										<button class="btn btn-primary" onClick="window.location.href='${pageContext.request.contextPath}/viewLicense';"
												type="button">Cancel</button>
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
								<h2>User List</h2>
								<ul class="nav navbar-right panel_toolbox">
									<li class="dropdown">
										<a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-expanded="false">
											<button onClick="exportTableToExcel()" class="btn btn-primary">Export to Excel</button>
										</a>
									</li>
								</ul>
								<div class="clearfix"></div>
							</div>
							</div>
							<div class="x_content">
								<div class="table-responsive">
									<table id="viewUserList"
										   class="table table-striped jambo_table bulk_action">
										<thead>
										<tr class="headings">
											<th class="column-title">No</th>
											<th class="column-title">Machine Name</th>
											<th class="column-title">Mac Address Id</th>
											<th class="column-title">Activate From</th>
											<th class="column-title no-link last">Status</th>
										</tr>
										</thead>
										<tbody>
										<c:forEach var="user" items="${userLimitsList}"
												   varStatus="status">
											<tr  id="row-${status.index}" class="">
												<td>${status.index + 1}</td>
												<td>${user.machineName}</td>
												<td>${user.macAddressId}</td>
												<td>${user.entDate}</td>
												<td>${user.status}</td>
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
<script type="text/javascript">

	// $(document).ready(function () {
	// 	console.log("ready!");
	// 	getCompanyDropdown();
	// 	getProductDropdown();
	// 	getSellerDropdown();
	// });

	function getCompanyDropdown() {
		$.ajax({
			url: "${pageContext.request.contextPath}/getAllCompany",
			type: "get",
			success: function (data) {
				$('#companyId').empty();
				$.each(data, function (i, val) {
					var selected = (val.companyId == '${license.companyId}') ? 'selected' : '';
					$("#companyId").append("<option value=" + val.companyId + " " + selected + ">" + val.companyName + "</option>");
				});
			}
		});
	}

	function getProductDropdown() {
		$.ajax({
			url: "${pageContext.request.contextPath}/getAllProduct",
			type: "get",
			success: function (data) {
				$('#productCode').empty();
				$.each(data, function (i, val) {
					$("#productCode").append("<option value=" + val.productId + ">" + val.productName + "</option>");
				});
			}
		});
	}

	function getSellerDropdown() {
		$.ajax({
			url: "${pageContext.request.contextPath}/getAllSeller",
			type: "get",
			success: function (data) {
				$('#sellerCode').empty();
				$.each(data, function (i, val) {
					$("#sellerCode").append("<option value=" + val.sellerId + ">" + val.sellerName + "</option>");
				});
			}
		});
	}
	$(document).ready(function() {
		$("#addLicense").validate({
			rules: {
				companyId:{
					required: true
				},
				sellerCode: {
					required: true,
					maxlength: 60
				},
				productCode: {
					required: true,
					maxlength: 60
				},
				generateBtn: {
					required: true
				},
				userLimit: {
					required: true,
				},
				validDays: {
					required: true,
				},
				activateFrom: {
					required: true,
				},

				licenseStatus: {
					required: true,
				},

			},
			messages: {
				companyId:{
					required: "Please enter the company name"
				},
				sellerCode: {
					required: "Please enter the seller name"
				},
				productCode: {
					required: "Please enter the product name"
				},
				generateBtn: {
					required: "Please click generate button"
				},
				userLimit: {
					required: "Please enter user limit",
				},
				validDays: {
					required: "Please enter valid days",
				},
				activateFrom: {
					required: "Please enter activate date",
				},
				licenseStatus: {
					required: "Please select the status",
				},
			},
			errorPlacement: function(error, element) {
				var errorMsg = element.attr('id') + "Error";
				if ($("#" + errorMsg).length) {
					error.appendTo("#" + errorMsg);
				} else {
					error.insertAfter(element);
				}
			}
		});
	});
	function exportTableToExcel() {
		var table = document.getElementById("viewUserList");
		var workbook = XLSX.utils.table_to_book(table, {sheet: "Sheet1"});
		XLSX.writeFile(workbook, "user_data.xlsx");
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
	select.error {
		color: black;
	}
	select.error option {
		color: black;
	}
	.error {
		display: block !important;
		color: red;
	}
	.form-control {
		color: black;
	}
</style>
</style>
</body>
</html>