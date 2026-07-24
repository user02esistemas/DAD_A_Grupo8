<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Control.UsuarioControl"%>
<%@page import="Control.ClienteControl"%>
<%@page import="DTO.UsuarioDTO"%>
<%@page import="DTO.ClienteDTO"%>
<%!
    private String limpiar(String valor) {
        return valor == null ? "" : valor.trim();
    }

    private UsuarioDTO buscarUsuario(UsuarioControl controlUsuario, String username) throws Exception {
        List<UsuarioDTO> usuarios = controlUsuario.listar("");

        if (usuarios != null) {
            for (UsuarioDTO usuario : usuarios) {
                if (usuario.getUsername() != null && usuario.getUsername().equalsIgnoreCase(username)) {
                    return usuario;
                }
            }
        }

        return null;
    }

    private boolean existeCliente(ClienteControl controlCliente, String dniRuc, String correo) throws Exception {
        List<ClienteDTO> clientes = controlCliente.listar("");

        if (clientes != null) {
            for (ClienteDTO cliente : clientes) {
                if (cliente.getDniRuc() != null && cliente.getDniRuc().equalsIgnoreCase(dniRuc)) {
                    return true;
                }

                if (!correo.isEmpty()
                        && cliente.getCorreo() != null
                        && cliente.getCorreo().equalsIgnoreCase(correo)) {
                    return true;
                }
            }
        }

        return false;
    }
%>
<%
    if (session.getAttribute("usuario") != null) {
        response.sendRedirect(request.getContextPath() + "/SrvDashboard");
        return;
    }

    request.setCharacterEncoding("UTF-8");

    String accion = request.getParameter("accion") != null ? request.getParameter("accion") : "";
    boolean mostrarRegistro = "registro".equalsIgnoreCase(accion);
    String errorRegistro = null;
    String dniRuc = limpiar(request.getParameter("dniRuc"));
    String nombre = limpiar(request.getParameter("nombre"));
    String direccion = limpiar(request.getParameter("direccion"));
    String telefono = limpiar(request.getParameter("telefono"));
    String correo = limpiar(request.getParameter("correo"));
    String username = limpiar(request.getParameter("username"));

    if ("POST".equalsIgnoreCase(request.getMethod()) && mostrarRegistro) {
        try {
            String contrasenia = request.getParameter("contrasenia");
            String confirmarContrasenia = request.getParameter("confirmarContrasenia");

            if (dniRuc.isEmpty() || nombre.isEmpty() || direccion.isEmpty()
                    || telefono.isEmpty() || correo.isEmpty() || username.isEmpty()
                    || contrasenia == null || contrasenia.trim().isEmpty()
                    || confirmarContrasenia == null || confirmarContrasenia.trim().isEmpty()) {

                errorRegistro = "Complete todos los campos obligatorios.";

            } else if (!contrasenia.equals(confirmarContrasenia)) {
                errorRegistro = "Las contraseñas no coinciden.";

            } else {
                UsuarioControl controlUsuario = new UsuarioControl();
                ClienteControl controlCliente = new ClienteControl();

                if (buscarUsuario(controlUsuario, username) != null) {
                    errorRegistro = "El nombre de usuario ya existe. Ingrese otro.";
                } else if (existeCliente(controlCliente, dniRuc, correo)) {
                    errorRegistro = "Ya existe un cliente registrado con ese DNI/RUC o correo.";
                } else {
                    UsuarioDTO usuario = new UsuarioDTO(0, username, contrasenia, correo, true, 4);
                    boolean usuarioRegistrado = controlUsuario.insertar(usuario);

                    if (!usuarioRegistrado) {
                        errorRegistro = "No se pudo crear el usuario cliente.";
                    } else {
                        UsuarioDTO usuarioCreado = buscarUsuario(controlUsuario, username);

                        if (usuarioCreado == null) {
                            errorRegistro = "Usuario creado, pero no se pudo vincular con el cliente.";
                        } else {
                            ClienteDTO cliente = new ClienteDTO(0, dniRuc, nombre, direccion, telefono, correo, usuarioCreado.getIdUsuario());
                            boolean clienteRegistrado = controlCliente.insertar(cliente);

                            if (!clienteRegistrado) {
                                errorRegistro = "No se pudo crear el perfil de cliente.";
                            } else {
                                ClienteDTO clienteCreado = controlCliente.buscarPorUsuarioOCorreo(usuarioCreado.getIdUsuario(), correo);

                                session.setAttribute("idUsuario", usuarioCreado.getIdUsuario());
                                session.setAttribute("usuario", usuarioCreado.getUsername());
                                session.setAttribute("correo", usuarioCreado.getCorreo());
                                session.setAttribute("idRol", usuarioCreado.getIdRol());

                                if (clienteCreado != null) {
                                    session.setAttribute("idCliente", clienteCreado.getIdCliente());
                                    session.setAttribute("nombreCliente", clienteCreado.getNombre());
                                    session.removeAttribute("clienteSinVinculo");
                                }

                                response.sendRedirect(request.getContextPath() + "/SrvClientePerfil?registro=ok");
                                return;
                            }
                        }
                    }
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            errorRegistro = "No se pudo completar el registro. Revise los datos ingresados.";
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Negocios Romero</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="<%=request.getContextPath()%>/css/estilos.css?v=20260717-ui3" rel="stylesheet">
    <link href="<%=request.getContextPath()%>/css/ui-tienda.css?v=20260717-blue" rel="stylesheet">
    <style>
        body {
            background: #f6f7f2;
        }

        .public-landing {
            min-height: 100vh;
            color: #17231f;
        }

        .landing-hero {
            min-height: 78vh;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            background:
                linear-gradient(90deg, rgba(11, 31, 28, .88), rgba(11, 31, 28, .68) 48%, rgba(11, 31, 28, .22)),
                url("https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=1800&q=80");
            background-size: cover;
            background-position: center;
            color: #ffffff;
            padding: 24px clamp(18px, 5vw, 72px) 44px;
        }

        .landing-nav {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
        }

        .landing-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 900;
            font-size: 1.15rem;
        }

        .landing-brand-icon {
            width: 44px;
            height: 44px;
            display: grid;
            place-items: center;
            border-radius: 8px;
            background: rgba(255, 255, 255, .14);
            border: 1px solid rgba(255, 255, 255, .24);
        }

        .landing-nav-actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .landing-copy {
            max-width: 760px;
            padding: 80px 0 36px;
        }

        .landing-copy h1 {
            font-size: clamp(2.35rem, 5vw, 4.8rem);
            line-height: 1.02;
            font-weight: 950;
            letter-spacing: 0;
            margin-bottom: 18px;
        }

        .landing-copy p {
            color: #eef7f2;
            font-size: clamp(1rem, 1.5vw, 1.2rem);
            max-width: 660px;
            margin-bottom: 26px;
        }

        .landing-actions {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .landing-strip {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 12px;
            max-width: 860px;
        }

        .landing-strip-item {
            background: rgba(255, 255, 255, .13);
            border: 1px solid rgba(255, 255, 255, .22);
            border-radius: 8px;
            padding: 14px;
            backdrop-filter: blur(8px);
        }

        .landing-strip-item i {
            font-size: 1.35rem;
        }

        .landing-section {
            padding: 42px clamp(18px, 5vw, 72px);
        }

        .landing-section-title {
            max-width: 760px;
            margin-bottom: 22px;
        }

        .landing-section-title h2 {
            font-weight: 900;
            color: #10231f;
            margin-bottom: 8px;
            letter-spacing: 0;
        }

        .landing-section-title p {
            color: #64748b;
            margin-bottom: 0;
            font-size: 1.02rem;
        }

        .landing-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .landing-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            min-height: 154px;
        }

        .landing-card i {
            font-size: 1.6rem;
            color: #256f5b;
        }

        .landing-flow {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 14px;
        }

        .landing-step {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 18px;
        }

        .landing-step-number {
            width: 34px;
            height: 34px;
            border-radius: 8px;
            display: grid;
            place-items: center;
            background: #256f5b;
            color: #ffffff;
            font-weight: 900;
            margin-bottom: 14px;
        }

        .landing-band {
            background: #10231f;
            color: #ffffff;
            padding: 34px clamp(18px, 5vw, 72px);
        }

        .landing-band-inner {
            display: grid;
            grid-template-columns: 1.2fr .8fr;
            gap: 24px;
            align-items: center;
        }

        .landing-band p {
            color: #d9e2ec;
            margin-bottom: 0;
        }

        .landing-access-list {
            display: grid;
            gap: 10px;
        }

        .landing-access-item {
            display: flex;
            align-items: center;
            gap: 10px;
            background: rgba(255, 255, 255, .08);
            border: 1px solid rgba(255, 255, 255, .14);
            border-radius: 8px;
            padding: 12px 14px;
        }

        .landing-register-wrap {
            max-width: 980px;
            margin: 0 auto;
        }

        .landing-register-box {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: clamp(18px, 4vw, 32px);
            box-shadow: 0 18px 42px rgba(15, 35, 31, .10);
        }

        @media (max-width: 860px) {
            .landing-hero {
                min-height: auto;
                padding-bottom: 28px;
            }

            .landing-copy {
                padding: 48px 0 28px;
            }

            .landing-strip,
            .landing-grid,
            .landing-flow,
            .landing-band-inner {
                grid-template-columns: 1fr;
            }

            .landing-actions .btn,
            .landing-nav-actions .btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>

<main class="public-landing">
    <section class="landing-hero">
        <nav class="landing-nav">
            <div class="landing-brand">
                <div class="landing-brand-icon">
                    <i class="bi bi-cart-check"></i>
                </div>
                <div>
                    Negocios Romero
                    <div class="small fw-normal">Abarrotes, atención y delivery</div>
                </div>
            </div>

            <div class="landing-nav-actions">
                <a href="<%=request.getContextPath()%>/jsp/Seguridad/login.jsp" class="btn btn-outline-light">
                    <i class="bi bi-box-arrow-in-right"></i> Iniciar sesión
                </a>
                <a href="<%=request.getContextPath()%>/index.jsp?accion=registro#registro" class="btn btn-light fw-bold">
                    <i class="bi bi-person-plus"></i> Registrarse
                </a>
            </div>
        </nav>

        <div class="landing-copy">
            <h1><%=mostrarRegistro ? "Crea tu cuenta y compra más rápido" : "Negocios Romero, tu bodega de confianza"%></h1>
            <p>
                <%=mostrarRegistro
                        ? "Registra tus datos una sola vez y accede a compras, comprobantes y seguimiento de delivery desde tu perfil."
                        : "Encuentra productos de primera necesidad, realiza tus pedidos en línea y recibe una atención cercana, ordenada y segura."%>
            </p>
            <div class="landing-actions">
                <a href="<%=request.getContextPath()%>/index.jsp?accion=registro#registro" class="btn btn-light btn-lg fw-bold">
                    <i class="bi bi-person-plus"></i> Registrarme como cliente
                </a>
                <a href="<%=request.getContextPath()%>/jsp/Seguridad/login.jsp" class="btn btn-outline-light btn-lg">
                    <i class="bi bi-box-arrow-in-right"></i> Iniciar sesión
                </a>
            </div>
        </div>

        <div class="landing-strip">
            <div class="landing-strip-item">
                <i class="bi bi-basket2"></i>
                <div class="fw-bold mt-2">Compra práctica</div>
                <small>Selecciona productos y confirma tu pedido desde tu cuenta.</small>
            </div>
            <div class="landing-strip-item">
                <i class="bi bi-truck"></i>
                <div class="fw-bold mt-2">Delivery programado</div>
                <small>Elige fecha disponible y revisa el avance de la entrega.</small>
            </div>
            <div class="landing-strip-item">
                <i class="bi bi-receipt"></i>
                <div class="fw-bold mt-2">Historial claro</div>
                <small>Consulta compras, pagos y comprobantes cuando lo necesites.</small>
            </div>
        </div>
    </section>

    <% if (mostrarRegistro) { %>
        <section class="landing-section" id="registro">
            <div class="landing-register-wrap">
                <div class="landing-register-box">
                    <div class="mb-4">
                        <h2 class="fw-bold mb-1">Crear cuenta de cliente</h2>
                        <p class="text-muted mb-0">Tus compras y pedidos quedarán asociados solo a tu perfil.</p>
                    </div>

                    <% if (errorRegistro != null) { %>
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="bi bi-exclamation-triangle"></i>
                            <%=errorRegistro%>
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    <% } %>

                    <form action="<%=request.getContextPath()%>/index.jsp?accion=registro#registro" method="POST" autocomplete="off">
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

                            <div class="col-md-6">
                                <label class="form-label">Nombre / Razón Social</label>
                                <div class="login-input-group">
                                    <i class="bi bi-person"></i>
                                    <input type="text" name="nombre" class="form-control" value="<%=nombre%>" required>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Correo electrónico</label>
                                <div class="login-input-group">
                                    <i class="bi bi-envelope"></i>
                                    <input type="email" name="correo" class="form-control" value="<%=correo%>" required>
                                </div>
                            </div>

                            <div class="col-12">
                                <label class="form-label">Dirección</label>
                                <div class="login-input-group">
                                    <i class="bi bi-geo-alt"></i>
                                    <input type="text" name="direccion" class="form-control" value="<%=direccion%>" required>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">Usuario</label>
                                <div class="login-input-group">
                                    <i class="bi bi-person-badge"></i>
                                    <input type="text" name="username" class="form-control" value="<%=username%>" required>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">Contraseña</label>
                                <div class="login-input-group">
                                    <i class="bi bi-lock"></i>
                                    <input type="password" name="contrasenia" class="form-control" required>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">Confirmar contraseña</label>
                                <div class="login-input-group">
                                    <i class="bi bi-shield-lock"></i>
                                    <input type="password" name="confirmarContrasenia" class="form-control" required>
                                </div>
                            </div>
                        </div>

                        <div class="d-flex flex-wrap gap-2 justify-content-end mt-4">
                            <a href="<%=request.getContextPath()%>/jsp/Seguridad/login.jsp" class="btn btn-outline-secondary">
                                <i class="bi bi-box-arrow-in-right"></i> Ya tengo cuenta
                            </a>
                            <button type="submit" class="btn btn-primary px-4">
                                <i class="bi bi-check-circle"></i> Registrarme
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </section>
    <% } else { %>
        <section class="landing-section">
            <div class="landing-section-title">
                <h2>Compra para tu día a día</h2>
                <p>Una experiencia pensada para clientes que buscan rapidez, orden y seguimiento sin complicarse.</p>
            </div>

            <div class="landing-grid">
                <div class="landing-card">
                    <i class="bi bi-basket2"></i>
                    <h5 class="fw-bold mt-3">Abarrotes y productos esenciales</h5>
                    <p class="text-muted mb-0">Encuentra productos para el hogar, limpieza, consumo diario y pedidos frecuentes.</p>
                </div>
                <div class="landing-card">
                    <i class="bi bi-geo-alt"></i>
                    <h5 class="fw-bold mt-3">Recojo o delivery</h5>
                    <p class="text-muted mb-0">Elige recoger en tienda o solicita entrega si tu dirección está dentro de cobertura.</p>
                </div>
                <div class="landing-card">
                    <i class="bi bi-shield-check"></i>
                    <h5 class="fw-bold mt-3">Atención confiable</h5>
                    <p class="text-muted mb-0">Tus datos, compras y pedidos se mantienen organizados en una cuenta personal.</p>
                </div>
            </div>
        </section>

        <section class="landing-section pt-0">
            <div class="landing-section-title">
                <h2>Cómo funciona</h2>
                <p>El proceso es directo para que el cliente pueda comprar y revisar su pedido sin depender de llamadas o consultas manuales.</p>
            </div>

            <div class="landing-flow">
                <div class="landing-step">
                    <div class="landing-step-number">1</div>
                    <h6 class="fw-bold">Crea tu cuenta</h6>
                    <p class="text-muted mb-0">Registra tus datos de contacto y dirección principal.</p>
                </div>
                <div class="landing-step">
                    <div class="landing-step-number">2</div>
                    <h6 class="fw-bold">Elige productos</h6>
                    <p class="text-muted mb-0">Agrega productos disponibles y revisa el total antes de confirmar.</p>
                </div>
                <div class="landing-step">
                    <div class="landing-step-number">3</div>
                    <h6 class="fw-bold">Define entrega</h6>
                    <p class="text-muted mb-0">Selecciona recojo en tienda o delivery programado según cobertura.</p>
                </div>
                <div class="landing-step">
                    <div class="landing-step-number">4</div>
                    <h6 class="fw-bold">Haz seguimiento</h6>
                    <p class="text-muted mb-0">Consulta el estado de tu compra y la entrega desde tu perfil.</p>
                </div>
            </div>
        </section>

        <section class="landing-band">
            <div class="landing-band-inner">
                <div>
                    <h2 class="fw-bold mb-2">Un acceso para cada necesidad</h2>
                    <p>Los clientes se registran desde esta página. El personal de tienda ingresa con cuentas internas entregadas por administración.</p>
                </div>
                <div class="landing-access-list">
                    <div class="landing-access-item">
                        <i class="bi bi-person"></i>
                        <span>Cliente: compras, comprobantes y pedidos.</span>
                    </div>
                    <div class="landing-access-item">
                        <i class="bi bi-shop"></i>
                        <span>Personal: ventas, almacén y atención en tienda.</span>
                    </div>
                    <div class="landing-access-item">
                        <i class="bi bi-truck"></i>
                        <span>Repartidor: entregas asignadas y confirmación.</span>
                    </div>
                </div>
            </div>
        </section>
    <% } %>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
