<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("usuario") != null) {
        response.sendRedirect(request.getContextPath() + "/SrvDashboard");
        return;
    }

    String dniRuc = request.getAttribute("dniRuc") != null ? request.getAttribute("dniRuc").toString() : "";
    String nombre = request.getAttribute("nombre") != null ? request.getAttribute("nombre").toString() : "";
    String direccion = request.getAttribute("direccion") != null ? request.getAttribute("direccion").toString() : "";
    String telefono = request.getAttribute("telefono") != null ? request.getAttribute("telefono").toString() : "";
    String correo = request.getAttribute("correo") != null ? request.getAttribute("correo").toString() : "";
    String username = request.getAttribute("username") != null ? request.getAttribute("username").toString() : "";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Crear Cuenta - Negocios Romero</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="<%=request.getContextPath()%>/css/estilos.css?v=20260717-ui3" rel="stylesheet">
    <link href="<%=request.getContextPath()%>/css/ui-tienda.css?v=20260717-blue" rel="stylesheet">
</head>
<body>

<div class="login-page">
    <div class="login-shell">
        <section class="login-visual">
            <div>
                <div class="login-visual-brand">
                    <div class="login-visual-icon">
                        <i class="bi bi-person-plus"></i>
                    </div>
                    <div>
                        <h4 class="mb-0 fw-bold">Negocios Romero</h4>
                        <small>Cuenta de cliente</small>
                    </div>
                </div>
            </div>

            <div>
                <h1>Compra en línea y sigue tu pedido</h1>
                <p>Crea tu cuenta para comprar productos, elegir delivery o recojo en tienda y revisar tus comprobantes.</p>
            </div>

            <div>
                <a href="<%=request.getContextPath()%>/index.jsp" class="btn btn-outline-light">
                    <i class="bi bi-house"></i> Volver al inicio
                </a>
            </div>
        </section>

        <section class="login-form-area">
            <div class="login-form-box">
                <h3>Crear cuenta</h3>
                <p class="subtitle">Registre sus datos para ingresar como cliente.</p>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <%=request.getAttribute("error")%>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <form action="<%=request.getContextPath()%>/SrvClienteRegistroPublico" method="POST" autocomplete="off">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label">DNI / RUC</label>
                            <div class="login-input-group">
                                <i class="bi bi-card-text"></i>
                                <input type="text" name="dniRuc" class="form-control" maxlength="11" value="<%=dniRuc%>" required>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Teléfono</label>
                            <div class="login-input-group">
                                <i class="bi bi-telephone"></i>
                                <input type="text" name="telefono" class="form-control" maxlength="15" value="<%=telefono%>" required>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Nombre / Razón Social</label>
                            <div class="login-input-group">
                                <i class="bi bi-person"></i>
                                <input type="text" name="nombre" class="form-control" value="<%=nombre%>" required>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Dirección</label>
                            <div class="login-input-group">
                                <i class="bi bi-geo-alt"></i>
                                <input type="text" name="direccion" class="form-control" value="<%=direccion%>" required>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Correo electrónico</label>
                            <div class="login-input-group">
                                <i class="bi bi-envelope"></i>
                                <input type="email" name="correo" class="form-control" value="<%=correo%>" required>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Usuario</label>
                            <div class="login-input-group">
                                <i class="bi bi-person-badge"></i>
                                <input type="text" name="username" class="form-control" value="<%=username%>" required>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Contraseña</label>
                            <div class="login-input-group">
                                <i class="bi bi-lock"></i>
                                <input type="password" name="contrasenia" class="form-control" required>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Confirmar contraseña</label>
                            <div class="login-input-group">
                                <i class="bi bi-shield-lock"></i>
                                <input type="password" name="confirmarContrasenia" class="form-control" required>
                            </div>
                        </div>
                    </div>

                    <div class="d-grid mt-4">
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="bi bi-check-circle"></i> Registrarme
                        </button>
                    </div>
                </form>

                <div class="login-footer-note">
                    <strong>¿Ya tiene una cuenta?</strong><br>
                    <a href="<%=request.getContextPath()%>/jsp/Seguridad/login.jsp">Iniciar sesión</a>
                </div>
            </div>
        </section>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
