<%@ page import="java.util.Map" %>
<%@ page import="com.beebox.license.controller.LicenseController" %>
<%@ page import="java.util.List" %>
<%@ page import="com.beebox.license.service.LicenseDaoImp" %>
<%@ page import="com.beebox.license.entity.License" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<!-- Meta, title, CSS, favicons, etc. -->
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<title>Beebox | View License</title>
<link rel="icon" type="image/png" href="${pageContext.request.contextPath}/resources/img/tantis_logo.png">
<!-- Bootstrap -->
<link
	href="${pageContext.request.contextPath}/resources/vendors/bootstrap/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Font Awesome -->
<link
	href="${pageContext.request.contextPath}/resources/vendors/font-awesome/css/font-awesome.min.css"
	rel="stylesheet">
<!-- NProgress -->
<link href="${pageContext.request.contextPath}/resources/vendors/nprogress/nprogress.css"
	rel="stylesheet">
<!-- iCheck -->
<link href="${pageContext.request.contextPath}/resources/vendors/iCheck/skins/flat/green.css"
	rel="stylesheet">
<!-- Datatables -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.5.0/css/bootstrap-datepicker3.min.css">
<link rel="stylesheet" type="text/css"
	href="https://cdn.datatables.net/1.10.19/css/jquery.dataTables.min.css">
<!-- Custom Theme Style -->
<link href="${pageContext.request.contextPath}/resources/build/css/custom.min.css" rel="stylesheet">
    <title>Export Table to Excel</title>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>

    <script type="text/javascript">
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

	</script>
	<title>License View</title>
	<style>
		.highlight-yellow {
			background-color: yellow;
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
							height="50"/><span>&nbsp;Anvil License</span></a>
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
								</ul>
							</li>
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
										<li><a href="${pageContext.request.contextPath}/viewLicense">View Activation</a></li>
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
									src="${pageContext.request.contextPath}/resources/img/user.png"	alt="">
							</a>
								<ul class="dropdown-menu dropdown-usermenu pull-right">
									<li><a href="${pageContext.request.contextPath}/logout"><i	class="fa fa-sign-out pull-right"></i> Log Out</a></li>
								</ul></li>
						</ul>
					</nav>
				</div>
			</div>
			<!-- /top navigation -->

			<!-- page content -->
			<div class="right_col" role="main">
				<div class="">
					<div class="row">
						<div class="col-md-12 col-sm-12 col-xs-12">
							<form action="searchLicense" method="post" name="searchLicense"
								id="searchLicense">
								<div class="x_panel">
									<div class="x_title">
										<h2>
											Search License<span id="SecondsUntilExpire"></span>
										</h2>
										<ul class="nav navbar-right panel_toolbox">
											<li><a class="collapse-link"><i
													class="fa fa-chevron-up"></i></a></li>
											<li class="dropdown"><a href="#" class="dropdown-toggle"
												data-toggle="dropdown" role="button" aria-expanded="false"><i
													class="fa fa-wrench"></i></a>
												<ul class="dropdown-menu" role="menu">
													<li><a href="#">Settings 1</a></li>
													<li><a href="#">Settings 2</a></li>
												</ul></li>
											<li><a class="close-link"><i class="fa fa-close"></i></a></li>
										</ul>
										<div class="clearfix"></div>
									</div>
									<div class="x_content">
										<br />
										<div class="form-horizontal form-label-left input_mask">

											<div class="col-md-2 col-sm-2 col-xs-12 form-group">
												<a class="title" href="#">Company Name</a>
												<select class="form-control" id="companyId"  name="companyId">
													<option value="">Select</option>
												</select>
											</div>
											<div class="col-md-2 col-sm-2 col-xs-12 form-group">
												<a class="title" href="#">Seller Name</a>
												<select class="form-control" id="sellerCode" name="sellerCode">
												<option value="">Select</option>
											</select>
											</div>
											<div class="col-md-2 col-sm-2 col-xs-12 form-group">
												<a class="title" href="#">Product Name</a>
												<select class="form-control" id="productCode" name="productCode">
												<option value="">Select</option>
											</select>
											</div>
<%--											<div class="form-group">--%>
<%--												<label class="control-label col-md-3 col-sm-3 col-xs-12">--%>
<%--												</label>--%>
<%--												<div class="col-md-9 col-sm-9 col-xs-12">--%>
<%--													<span id="my-error-message-container1" style="display: none; color: red;"></span>--%>
<%--												</div>--%>
<%--											</div>--%>

<%--											<div class="ln_solid"></div>--%>
											<div class="form-group">
												<br>
													<a type="reset"
														href="${pageContext.request.contextPath}/viewLicense"
														onclick="window.location.reload();"
														class="btn btn-primary">Reset</a>
												<input type="submit"
														name="butn" value="Search" title="Search the Records"
														class="btn btn-success" onclick="return(validate());" />
												</div>
										</div>
									</div>
								</div>
							</form>
						</div>
					</div>
					<div class="clearfix"></div>
					<div class="row">
						<div class="col-md-12 col-sm-12 col-xs-12">
							<div class="x_panel">
								<div class="x_title">
									<h2>License List</h2>
									<ul class="nav navbar-right panel_toolbox">
										<li class="dropdown"><a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-expanded="false">
													<button onClick="exportTableToExcel()" class="btn btn-primary">Export to Excel</button>
												</form>
										</a></li>
									</ul>
									<ul class="nav navbar-right panel_toolbox">
										<li><a><b style="color:black; font-weight:bold;">Total Records:</b> <font color="red"><b>${fn:length(listLicense)}</b></font></a></li>
										<c:choose>
											<c:when test="${not empty expiredCount}">
												<!-- Display expiredCount from model -->
												<li><a><b style="color:black; font-weight:bold;">Expired Records:</b>
													<font color="red"><b>${expiredCount}</b></font>
												</a></li>
											</c:when>
											<c:otherwise>
												<!-- Fallback for expired count if model value is empty, handled by AJAX -->
												<li><a><b style="color:black; font-weight:bold;">Expired Records:</b>
													<font color="red"><b id="expiredCount">Loading...</b></font>
												</a></li>
											</c:otherwise>
										</c:choose>

										<c:choose>
											<c:when test="${not empty expiredSoonCount}">
												<!-- Display expiredSoonCount from model -->
												<li><a><b style="color:black; font-weight:bold;">Expiring Soon:</b>
													<font color="red"><b>${expiredSoonCount}</b></font>
												</a></li>
											</c:when>
											<c:otherwise>
												<!-- Fallback for expiring soon count if model value is empty, handled by AJAX -->
												<li><a><b style="color:black; font-weight:bold;">Expiring Soon:</b>
													<font color="red"><b id="expiredSoonCount">Loading...</b></font>
												</a></li>
											</c:otherwise>
										</c:choose>

									</ul>
									<div class="clearfix"></div>
								</div>
								<div class="x_content">
									<div class="table-responsive">
										<c:choose>
											<c:when test="${empty listLicense}">
												<br>
												<br>
												<br>
												<br>
												<h2 align="center" style="color: red;"	id="my-error-message-container">No Record Found</h2>
											</c:when>
											<c:otherwise>
												<table id="viewMemberList"
													class="table table-striped jambo_table bulk_action">
													<thead>
														<tr class="headings">
															<th class="column-title">No</th>
															<th class="column-title">Company Name</th>
															<th class="column-title">Product Name</th>
															<th class="column-title">Seller Name</th>
															<th class="column-title">User limit</th>
															<th class="column-title">Balance Limit</th>
															<th class="column-title">Valid Days</th>
															<th class="column-title">Balance Days</th>
															<th class="column-title">Activate From</th>
                                                            <th class="column-title">Expiry Date</th>
															<th class="column-title no-link last">Status</th>
														</tr>
													</thead>
													<tbody>
														<c:forEach var="license" items="${listLicense}"
															varStatus="status">
															<tr  id="row-${status.index}" class="">
																<td>${status.index + 1}</td>
																<td><a style="color: blue;" href="licenseUpdate/${fn:escapeXml(license.id)}">
																		${fn:escapeXml(license.companyId)}
																</a>
																</td>
																<td>${license.productCode}</td>
																<td>${license.sellerCode}</td>
																<td>${license.userLimit}</td>
																<td>${license.balanceUserLimit}</td>
																<td>${license.validDays}</td>
																<td class="balance-valid-days">${license.balanceDays}</td>
																<td>${license.activateFrom}</td>
																<td>${license.expirydate}</td>
																<td>${license.licenseStatus}</td>
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</c:otherwise>
										</c:choose>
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
					<a href="https://beebox.in/">Copyright � 2021 -	All Rights Reserved</a>
				</div>
				<div class="clearfix"></div>
			</footer>
			<!-- /footer content -->
		</div>
	</div>

	<!-- jQuery -->
	<script src="${pageContext.request.contextPath}/resources/vendors/jquery/dist/jquery.min.js"></script>
	<!-- Bootstrap -->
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
	<!-- jQuery validate -->
	<script type="text/javascript" charset="utf8"
		src="https://cdn.datatables.net/1.10.19/js/jquery.dataTables.js"></script>
	<!-- Custom Theme Scripts -->
	<script src="${pageContext.request.contextPath}/resources/build/js/custom.min.js"></script>
	<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
	<!-- jQuery -->
	<script type="text/javascript">

		 $(document).ready(function () {
		 	getCompanyDropdown();
			getProductDropdown();
			getSellerDropdown();
		 });

		function getCompanyDropdown() {
			   $.ajax({
					             url : "${pageContext.request.contextPath}/getAllCompany",
					              type : "get",
					       success : function(data) {
				                   $('#companyId').empty();
				                     $("#companyId").append("<option value=Select>Select</option>");
				         $.each(data, function(i, val) {
					                $("#companyId").append("<option value=" + val.companyId + ">" + val.companyName+ "</option>");
					          });
				       }
			  });
			}


		function getProductDropdown() {
			    $.ajax({
					url : "${pageContext.request.contextPath}/getAllProduct",
					type : "get",
					success : function(data) {
						$('#productCode').empty();
						$("#productCode").append("<option value=Select>Select</option>");
				            $.each(data, function(i, val) {
				               $("#productCode").append("<option value=" + val.productCode + ">" + val.productName+ "</option>");
				            });
				        }
			 });
			}

		function getSellerDropdown() {
			$.ajax({
				url : "${pageContext.request.contextPath}/getAllSeller",
				type : "get",
				success : function(data) {
					$('#sellerCode').empty();
					$("#sellerCode").append("<option value=Select>Select</option>");
					$.each(data, function(i, val) {
						$("#sellerCode").append("<option value=" + val.sellerCode + ">" + val.sellerName+ "</option>");
					});
				}
			});
		}
		 function fetchRecords() {
			 $.ajax({
				 url: "${pageContext.request.contextPath}/records",
				 type: "get",
				 dataType: "json",
				 success: function(data) {
					 console.log(data);
					 $('#expiredCount').text(data.expiredCount);
					 $('#expiredSoonCount').text(data.expiredSoonCount);
				 },
				 error: function(xhr, status, error) {
					 console.error("Error fetching records: ", status, error);
				 }
			 });
		 }
		 // Call the function when the document is ready
	$(document).ready(function() {
		fetchRecords();
	});

		$(document).ready(function() {
			$('#viewMemberList').DataTable({
				"bFilter" : false,
				"bLengthChange" : false,
				"bInfo" : false,
			});
		});
		$(".classdate").datepicker({
			calendarWeeks : true,
			todayHighlight : true,
			autoclose : true,
			format : 'dd-MM-yyyy',
		})
		function GetSelectedInfoType(ddlSuggestion) {
			$('#membershipNo').val("");
			var selectedValue = membershipDetails.value;
			if (selectedValue == "2") {
				$('#membershipNo').val("AM");
				$(".status").html("");
			}
		}
         $(document).ready(function() {
             // Retrieve selected values from the backend
             let selectedCompanyId = "${selectedCompanyId}";
             let selectedSellerCode = "${selectedSellerCode}";
             let selectedProductCode = "${selectedProductCode}";

             // Populate dropdowns with the selected values
             getProductDropdown(selectedProductCode);
             getSellerDropdown(selectedSellerCode);
             getCompanyDropdown(selectedCompanyId);  // Implement similar logic in this function
         });
         function getSellerDropdown(selectedSellerCode) {
             $.ajax({
                 url: "${pageContext.request.contextPath}/getAllSeller",
                 type: "get",
                 success: function(data) {
                     $('#sellerCode').empty();
                     $("#sellerCode").append("<option value=''>Select</option>");
                     $.each(data, function(i, val) {
                         // Set the selected option if it matches selectedSellerCode
                         let isSelected = (val.sellerCode === selectedSellerCode) ? "selected" : "";
                         $("#sellerCode").append("<option value='" + val.sellerCode + "' " + isSelected + ">" + val.sellerName + "</option>");
                     });
                 }
             });
         }
         function getProductDropdown(selectedProductCode) {
             $.ajax({
                 url: "${pageContext.request.contextPath}/getAllProduct",
                 type: "get",
                 success: function(data) {
                     $('#productCode').empty();
                     $("#productCode").append("<option value=''>Select</option>");
                     $.each(data, function(i, val) {
                         // Set the selected option if it matches selectedProductCode
                         let isSelected = (val.productCode === selectedProductCode) ? "selected" : "";
                         $("#productCode").append("<option value='" + val.productCode + "' " + isSelected + ">" + val.productName + "</option>");
                     });
                 }
             });
         }
         function getCompanyDropdown(selectedCompanyId) {
             $.ajax({
                 url: "${pageContext.request.contextPath}/getAllCompany", // Adjust the endpoint as needed
                 type: "get",
                 success: function(data) {
                     $('#companyId').empty();
                     $("#companyId").append("<option value=''>Select</option>");
                     $.each(data, function(i, val) {
                         // Set the selected option if it matches selectedCompanyId
                         let isSelected = (val.companyId === selectedCompanyId) ? "selected" : "";
                         $("#companyId").append("<option value='" + val.companyId + "' " + isSelected + ">" + val.companyName + "</option>");
                     });
                 }
             });
         }

    </script>
	<script>
			function exportTableToExcel() {
			var table = document.getElementById("viewMemberList");
			var workbook = XLSX.utils.table_to_book(table, {sheet: "Sheet1"});
			XLSX.writeFile(workbook, "license_data.xlsx");
		}
			// function validate() {
			// 	// Get dropdown elements
			// 	var companyIdElement = document.getElementById("companyId");
			// 	var sellerCodeElement = document.getElementById("sellerCode");
			// 	var productCodeElement = document.getElementById("productCode");
			//
			// 	// Get values
			// 	var companyId = companyIdElement.value;
			// 	var sellerCode = sellerCodeElement.value;
			// 	var productCode = productCodeElement.value;
			//
			// 	// Clear previous error message
			// 	var errorContainer = document.getElementById("my-error-message-container");
			// 	errorContainer.innerHTML = "";
			// 	errorContainer.style.display = "none";
			//
			// 	// Check if at least one field is filled
			// 	if (companyId === "" && sellerCode === "" && productCode === "") {
			// 		errorContainer.innerHTML = "At least one field must be filled!";
			// 		errorContainer.style.display = "block";
			//
			// 		return false; // Prevent form submission
			// 	}
			//
			// 	// If validation passes
			// 	return true; // Allow form submission
			// }
	</script>
	<script>
		document.addEventListener("DOMContentLoaded", function() {
			function highlightRows() {
				var rows = document.querySelectorAll("#viewMemberList tbody tr");
				rows.forEach(function(row) {
					var balanceDaysText = row.querySelector(".balance-valid-days").textContent.trim();
					var balanceDays = parseInt(balanceDaysText, 10);
					if (!isNaN(balanceDays) && balanceDays < 30 && balanceDays>0) {
						row.style.backgroundColor = '#F9EBAE';;
					}
					else if(balanceDays<=0){
						row.style.backgroundColor = '#FFB6B6';
					}
				});
			}
			highlightRows();
			var table = $('#viewMemberList').DataTable();
			table.on('draw', function() {
				highlightRows();
			});
		});

	</script>

</body>
</html>
