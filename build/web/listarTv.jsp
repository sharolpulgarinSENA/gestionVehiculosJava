<%--
    Document   : listarTv
    Created on : 4/10/2025, 02:00:23 PM
    Author     : wcastro
--%>

<!DOCTYPE html>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<%@page import="dao.tipoVehiDAO"%>
<%@page import="modelo.tipovehi"%>
<%@page import="java.util.ArrayList"%>

<html lang="es">
	<head>
		<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
		<meta charset="utf-8" />
		<title>SoWil Company</title>

		<meta name="description" content="Wilson Castro Gil" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />

		<%@include file="cssplantilla.jsp" %>
	</head>

	<body class="no-skin">
		<div id="navbar" class="navbar navbar-default ace-save-state">
			<div class="navbar-container ace-save-state" id="navbar-container">
				<button type="button" class="navbar-toggle menu-toggler pull-left" id="menu-toggler" data-target="#sidebar">
					<span class="sr-only">Toggle sidebar</span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
				</button>

				<div class="navbar-header pull-left">
					<a href="${ctx}/index.jsp" class="navbar-brand">
						<small>
							<i class="fa fa-book"></i>
							Gestión de Vehículos
						</small>
					</a>
				</div>

				<div class="navbar-buttons navbar-header pull-right" role="navigation">
					<ul class="nav ace-nav">
						<li class="grey dropdown-modal">
							<a data-toggle="dropdown" class="dropdown-toggle" href="#">
								<i class="ace-icon fa fa-tasks"></i>
								<span class="badge badge-grey">4</span>
							</a>
						</li>
					</ul>
				</div>
			</div>
		</div>

		<div class="main-container ace-save-state" id="main-container">
			<script type="text/javascript">
				try{ace.settings.loadState('main-container')}catch(e){}
			</script>

			<div id="sidebar" class="sidebar responsive ace-save-state">
				<script type="text/javascript">
					try{ace.settings.loadState('sidebar')}catch(e){}
				</script>

				<div class="sidebar-shortcuts" id="sidebar-shortcuts">
					<div class="sidebar-shortcuts-large" id="sidebar-shortcuts-large">
						<button class="btn btn-success">
							<i class="ace-icon fa fa-signal"></i>
						</button>
						<button class="btn btn-info">
							<i class="ace-icon fa fa-pencil"></i>
						</button>
						<button class="btn btn-warning">
							<i class="ace-icon fa fa-users"></i>
						</button>
						<button class="btn btn-danger">
							<i class="ace-icon fa fa-cogs"></i>
						</button>
					</div>
				</div>

				<ul class="nav nav-list">
					<li class="">
						<a href="${ctx}/index.jsp">
							<i class="menu-icon fa fa-tachometer"></i>
							<span class="menu-text"> Inicio </span>
						</a>
						<b class="arrow"></b>
					</li>

					<li class="active open">
						<a href="#" class="dropdown-toggle">
							<i class="menu-icon fa fa-book"></i>
							<span class="menu-text"> Gestionar Vehículos </span>
							<b class="arrow fa fa-angle-down"></b>
						</a>
						<b class="arrow"></b>

						<ul class="submenu">
							<li class="">
								<a href="${ctx}/listarVehi.jsp">
									<i class="menu-icon fa fa-caret-right"></i>
									Lista de Vehículos
								</a>
								<b class="arrow"></b>
							</li>
							<li class="">
								<a href="${ctx}/registrarVehi.jsp">
									<i class="menu-icon fa fa-caret-right"></i>
									Registrar Vehículo
								</a>
								<b class="arrow"></b>
							</li>
							<li class="active">
								<a href="${ctx}/listarTv.jsp">
									<i class="menu-icon fa fa-caret-right"></i>
									Lista Tipo Vehículo
								</a>
								<b class="arrow"></b>
							</li>
							<li class="">
								<a href="${ctx}/registrarTv.jsp">
									<i class="menu-icon fa fa-caret-right"></i>
									Registrar Tipo Vehículo
								</a>
								<b class="arrow"></b>
							</li>
						</ul>
					</li>
				</ul>

				<div class="sidebar-toggle sidebar-collapse" id="sidebar-collapse">
					<i id="sidebar-toggle-icon" class="ace-icon fa fa-angle-double-left ace-save-state" data-icon1="ace-icon fa fa-angle-double-left" data-icon2="ace-icon fa fa-angle-double-right"></i>
				</div>
			</div>

			<div class="main-content">
				<div class="main-content-inner">
					<div class="breadcrumbs ace-save-state" id="breadcrumbs">
						<ul class="breadcrumb">
							<li>
								<i class="ace-icon fa fa-home home-icon"></i>
								<a href="${ctx}/index.jsp">Inicio</a>
							</li>
							<li class="active">Lista Tipo Vehículo</li>
						</ul>
					</div>

					<div class="page-content">
						<div class="page-header">
							<h1>
								Gestión de Tipos de Vehículos
								<small>
									<i class="ace-icon fa fa-angle-double-right"></i>
									Listado de tipos de vehículos registrados
								</small>
							</h1>
						</div>

						<div class="row">
							<div class="col-xs-12">
								<div class="table-header">
									Tipos de Vehículos Registrados
								</div>

								<div>
									<table id="dynamic-table" class="table table-striped table-bordered table-hover">
										<thead>
											<tr>
												<th class="center">
													<label class="pos-rel">
														<input type="checkbox" class="ace" />
														<span class="lbl"></span>
													</label>
												</th>
												<th>ID</th>
												<th>Nombre Tipo Vehículo</th>
												<th>Acciones</th>
											</tr>
										</thead>
										<tbody>
											<%
												try {
													tipoVehiDAO tvDAO = new tipoVehiDAO();
													ArrayList<tipovehi> lista = tvDAO.seleccionar();

													if (lista != null && !lista.isEmpty()) {
														for(tipovehi tv : lista) {
											%>
											<tr>
												<td class="center">
													<label class="pos-rel">
														<input type="checkbox" class="ace" />
														<span class="lbl"></span>
													</label>
												</td>
												<td><%= tv.getIdtv() %></td>
												<td><%= tv.getNomtv() %></td>
												<td>
													<div class="hidden-sm hidden-xs action-buttons">
														<a class="blue" href="#" title="Ver">
															<i class="ace-icon fa fa-search-plus bigger-130"></i>
														</a>
														<a class="green" href="#" title="Editar">
															<i class="ace-icon fa fa-pencil bigger-130"></i>
														</a>
														<a class="red" href="#" title="Eliminar">
															<i class="ace-icon fa fa-trash-o bigger-130"></i>
														</a>
													</div>
												</td>
											</tr>
											<%
														}
													} else {
											%>
											<tr>
												<td colspan="4" class="center">No hay tipos de vehículos registrados</td>
											</tr>
											<%
													}
												} catch (Exception e) {
													e.printStackTrace();
											%>
											<tr>
												<td colspan="4" class="center text-danger">Error al cargar los datos: <%= e.getMessage() %></td>
											</tr>
											<%
												}
											%>
										</tbody>
									</table>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="footer">
				<div class="footer-inner">
					<div class="footer-content">
						<span class="bigger-120">
							Wilson Castro Gil &copy; SoWil-2025
						</span>
					</div>
				</div>
			</div>

			<a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
				<i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
			</a>
		</div>

		<!-- basic scripts -->
		<!--[if !IE]> -->
		<script src="assets/js/jquery-2.1.4.min.js"></script>
		<!-- <![endif]-->

		<!--[if IE]>
		<script src="assets/js/jquery-1.11.3.min.js"></script>
		<![endif]-->
		<script type="text/javascript">
			if('ontouchstart' in document.documentElement) document.write("<script src='assets/js/jquery.mobile.custom.min.js'>"+"<"+"/script>");
		</script>
		<script src="assets/js/bootstrap.min.js"></script>

		<!-- page specific plugin scripts -->
		<script src="${ctx}/assets/js/jquery.dataTables.min.js"></script>
		<script src="${ctx}/assets/js/jquery.dataTables.bootstrap.min.js"></script>
		<script src="${ctx}/assets/js/dataTables.buttons.min.js"></script>
		<script src="${ctx}/assets/js/buttons.flash.min.js"></script>
		<script src="${ctx}/assets/js/buttons.html5.min.js"></script>
		<script src="${ctx}/assets/js/buttons.print.min.js"></script>
		<script src="${ctx}/assets/js/buttons.colVis.min.js"></script>
		<script src="${ctx}/assets/js/dataTables.select.min.js"></script>

		<!-- ace scripts -->
		<script src="${ctx}/assets/js/ace-elements.min.js"></script>
		<script src="${ctx}/assets/js/ace.min.js"></script>

		<script type="text/javascript">
			jQuery(function($) {
				$('#dynamic-table').DataTable({
					bAutoWidth: false,
					"aoColumns": [
						{ "bSortable": false },
						null, null,
						{ "bSortable": false }
					],
					"aaSorting": [],
					select: {
						style: 'multi'
					}
				});
			});
		</script>
	</body>
</html>
