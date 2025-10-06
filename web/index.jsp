<%-- 
    Document   : index
    Created on : 30/03/2025, 07:50:40 PM
    Author     : wcastro
--%>

<!DOCTYPE html>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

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
		<div id="navbar" class="navbar navbar-default          ace-save-state">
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
					<li class="active">
						<a href="${ctx}/index.jsp">
							<i class="menu-icon fa fa-tachometer"></i>
							<span class="menu-text"> Inicio </span>
						</a>
						<b class="arrow"></b>
					</li>

					<li class="open">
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
							<li class="">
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
							<li class="active">Dashboard</li>
						</ul>
					</div>

					<div class="page-content">
						<div class="page-header">
							<h1>
								Sistema de Gestión de Vehículos
								<small>
									<i class="ace-icon fa fa-angle-double-right"></i>
									Panel de Control
								</small>
							</h1>
						</div>

						<div class="row">
							<div class="col-xs-12">
								<div class="row">
									<div class="col-sm-6 col-md-3">
										<div class="widget-box widget-color-blue2 light-border">
											<div class="widget-header">
												<h5 class="widget-title bigger lighter">
													<i class="ace-icon fa fa-car"></i>
													Vehículos
												</h5>
											</div>

											<div class="widget-body">
												<div class="widget-main">
													<div class="row">
														<div class="col-xs-6">
															<div class="bigger-110 text-center">Gestionar</div>
														</div>
														<div class="col-xs-6">
															<div class="center">
																<a href="${ctx}/listarVehi.jsp" class="btn btn-primary btn-sm">
																	<i class="ace-icon fa fa-list"></i>
																	Ver Lista
																</a>
															</div>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>

									<div class="col-sm-6 col-md-3">
										<div class="widget-box widget-color-green light-border">
											<div class="widget-header">
												<h5 class="widget-title bigger lighter">
													<i class="ace-icon fa fa-plus"></i>
													Registrar
												</h5>
											</div>

											<div class="widget-body">
												<div class="widget-main">
													<div class="row">
														<div class="col-xs-6">
															<div class="bigger-110 text-center">Nuevo</div>
														</div>
														<div class="col-xs-6">
															<div class="center">
																<a href="${ctx}/registrarVehi.jsp" class="btn btn-success btn-sm">
																	<i class="ace-icon fa fa-plus"></i>
																	Vehículo
																</a>
															</div>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>

									<div class="col-sm-6 col-md-3">
										<div class="widget-box widget-color-orange light-border">
											<div class="widget-header">
												<h5 class="widget-title bigger lighter">
													<i class="ace-icon fa fa-tags"></i>
													Tipos
												</h5>
											</div>

											<div class="widget-body">
												<div class="widget-main">
													<div class="row">
														<div class="col-xs-6">
															<div class="bigger-110 text-center">Ver</div>
														</div>
														<div class="col-xs-6">
															<div class="center">
																<a href="${ctx}/listarTv.jsp" class="btn btn-warning btn-sm">
																	<i class="ace-icon fa fa-list"></i>
																	Tipos
																</a>
															</div>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>

									<div class="col-sm-6 col-md-3">
										<div class="widget-box widget-color-red light-border">
											<div class="widget-header">
												<h5 class="widget-title bigger lighter">
													<i class="ace-icon fa fa-plus-circle"></i>
													Nuevo Tipo
												</h5>
											</div>

											<div class="widget-body">
												<div class="widget-main">
													<div class="row">
														<div class="col-xs-6">
															<div class="bigger-110 text-center">Crear</div>
														</div>
														<div class="col-xs-6">
															<div class="center">
																<a href="${ctx}/registrarTv.jsp" class="btn btn-danger btn-sm">
																	<i class="ace-icon fa fa-plus"></i>
																	Tipo
																</a>
															</div>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>

								<div class="row">
									<div class="col-xs-12">
										<div class="panel panel-default">
											<div class="panel-heading">
												<h3 class="panel-title">
													<i class="ace-icon fa fa-info-circle"></i>
													Bienvenido al Sistema de Gestión de Vehículos
												</h3>
											</div>
											<div class="panel-body">
												<p class="lead">
													Este sistema te permite gestionar de manera eficiente tu flota de vehículos.
												</p>
												<hr>
												<h4>Funcionalidades disponibles:</h4>
												<ul class="list-unstyled">
													<li><i class="ace-icon fa fa-check green"></i> <strong>Registrar Vehículos:</strong> Añade nuevos vehículos a tu flota</li>
													<li><i class="ace-icon fa fa-check green"></i> <strong>Listar Vehículos:</strong> Visualiza todos los vehículos registrados</li>
													<li><i class="ace-icon fa fa-check green"></i> <strong>Gestionar Tipos:</strong> Administra los tipos de vehículos</li>
													<li><i class="ace-icon fa fa-check green"></i> <strong>Reportes:</strong> Genera reportes de tu flota</li>
												</ul>
												<hr>
												<p>
													<a href="${ctx}/listarVehi.jsp" class="btn btn-primary">
														<i class="ace-icon fa fa-arrow-right"></i>
														Comenzar
													</a>
												</p>
											</div>
										</div>
									</div>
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

						&nbsp; &nbsp;
						<span class="action-buttons">
							<a href="#">
								<i class="ace-icon fa fa-twitter-square light-blue bigger-150"></i>
							</a>

							<a href="#">
								<i class="ace-icon fa fa-facebook-square text-primary bigger-150"></i>
							</a>

							<a href="#">
								<i class="ace-icon fa fa-rss-square orange bigger-150"></i>
							</a>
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

		<!-- ace scripts -->
		<script src="assets/js/ace-elements.min.js"></script>
		<script src="assets/js/ace.min.js"></script>
	</body>
</html>