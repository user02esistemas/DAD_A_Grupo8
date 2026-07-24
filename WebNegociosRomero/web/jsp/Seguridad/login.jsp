<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("usuario") != null) {
        response.sendRedirect(request.getContextPath() + "/SrvDashboard");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar Sesión - Negocios Romero</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="<%=request.getContextPath()%>/css/estilos.css?v=20260717-ui3" rel="stylesheet">
    <link href="<%=request.getContextPath()%>/css/ui-tienda.css?v=20260717-blue" rel="stylesheet">

    <style>
        body {
            background: #f6f7f2;
        }

        .auth-page {
            min-height: 100vh;
            display: grid;
            grid-template-columns: minmax(0, 1.08fr) minmax(380px, .92fr);
            color: #17231f;
        }

        .auth-visual {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 30px clamp(24px, 5vw, 72px);
            color: #ffffff;
            background:
                linear-gradient(90deg, rgba(11, 31, 28, .90), rgba(11, 31, 28, .72) 52%, rgba(11, 31, 28, .32)),
                url("https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=1800&q=80");
            background-size: cover;
            background-position: center;
        }

        .auth-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 900;
        }

        .auth-brand-icon {
            width: 46px;
            height: 46px;
            display: grid;
            place-items: center;
            border-radius: 8px;
            background: rgba(255, 255, 255, .14);
            border: 1px solid rgba(255, 255, 255, .24);
        }

        .auth-copy {
            max-width: 680px;
            padding: 72px 0;
        }

        .auth-copy h1 {
            font-size: clamp(2.3rem, 4.7vw, 4.35rem);
            line-height: 1.03;
            font-weight: 950;
            letter-spacing: 0;
            margin-bottom: 18px;
        }

        .auth-copy p {
            color: #edf7f2;
            font-size: 1.08rem;
            max-width: 620px;
            margin-bottom: 24px;
        }

        .auth-feature-list {
            display: grid;
            gap: 10px;
            max-width: 580px;
        }

        .auth-feature {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 14px;
            background: rgba(255, 255, 255, .12);
            border: 1px solid rgba(255, 255, 255, .20);
            border-radius: 8px;
            backdrop-filter: blur(8px);
        }

        .auth-form-area {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: clamp(22px, 4vw, 56px);
            background: #ffffff;
        }

        .auth-form-box {
            width: 100%;
            max-width: 440px;
        }

        .auth-back {
            margin-bottom: 26px;
        }

        .auth-form-box h3 {
            font-weight: 900;
            color: #10231f;
            margin-bottom: 8px;
        }

        .auth-form-box .subtitle {
            color: #64748b;
            margin-bottom: 26px;
        }

        .auth-access-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 10px;
            border-radius: 999px;
            background: #eef7f3;
            color: #256f5b;
            font-size: 12px;
            font-weight: 800;
            margin-bottom: 14px;
        }

        .auth-secondary-actions {
            display: grid;
            gap: 10px;
            margin-top: 18px;
        }

        .auth-note {
            margin-top: 22px;
            padding: 14px;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            background: #f8fafc;
            color: #475569;
            font-size: 14px;
        }

        @media (max-width: 920px) {
            .auth-page {
                grid-template-columns: 1fr;
            }

            .auth-visual {
                min-height: auto;
                padding: 24px;
            }

            .auth-copy {
                padding: 38px 0 18px;
            }

            .auth-feature-list {
                display: none;
            }

            .auth-form-area {
                min-height: auto;
                padding: 28px 18px 38px;
            }
        }
    </style>
</head>

<body>

<main class="auth-page">
    <section class="auth-visual">
        <div class="auth-brand">
            <div class="auth-brand-icon">
                <i class="bi bi-cart-check"></i>
            </div>
            <div>
                Negocios Romero
                <div class="small fw-normal">Sistema comercial y delivery</div>
            </div>
        </div>

        <div class="auth-copy">
            <h1>Acceso seguro para tienda y clientes</h1>
            <p>
                Inicia sesión para comprar, atender ventas, gestionar inventario o revisar pedidos delivery según tu rol.
            </p>

            <div class="auth-feature-list">
                <div class="auth-feature">
                    <i class="bi bi-person-check"></i>
                    <span>Clientes consultan perfil, compras y seguimiento.</span>
                </div>
                <div class="auth-feature">
                    <i class="bi bi-shop"></i>
                    <span>Personal de tienda opera con usuarios creados por administración.</span>
                </div>
                <div class="auth-feature">
                    <i class="bi bi-truck"></i>
                    <span>Repartidores ven pedidos asignados y notificaciones.</span>
                </div>
            </div>
        </div>

        <small>© Negocios Romero</small>
    </section>

    <section class="auth-form-area">
        <div class="auth-form-box">
            <div class="auth-back">
                <a href="<%=request.getContextPath()%>/index.jsp" class="btn btn-outline-secondary">
                    <i class="bi bi-arrow-left"></i> Volver al inicio
                </a>
            </div>

            <span class="auth-access-pill">
                <i class="bi bi-shield-lock"></i> Acceso por rol
            </span>

            <h3>Iniciar sesión</h3>
            <p class="subtitle">
                Use sus credenciales para entrar al panel correspondiente.
            </p>

            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle"></i>
                    Usuario o contraseña incorrectos.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <% if (request.getParameter("logout") != null) { %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle"></i>
                    Sesión cerrada correctamente.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <% if (request.getParameter("sesion") != null) { %>
                <div class="alert alert-warning alert-dismissible fade show" role="alert">
                    <i class="bi bi-shield-exclamation"></i>
                    Debe iniciar sesión para acceder.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <form action="<%=request.getContextPath()%>/SrvLogin" method="POST" autocomplete="off">
                <div class="mb-3">
                    <label class="form-label">Usuario</label>
                    <div class="login-input-group">
                        <i class="bi bi-person"></i>
                        <input type="text"
                               name="txtUsuario"
                               class="form-control"
                               placeholder="Ingrese su usuario"
                               autocomplete="off"
                               required
                               autofocus>
                    </div>
                </div>

                <div class="mb-2">
                    <label class="form-label">Contraseña</label>
                    <div class="login-input-group">
                        <i class="bi bi-lock"></i>
                        <input type="password"
                               name="txtContrasenia"
                               class="form-control"
                               placeholder="Ingrese su contraseña"
                               autocomplete="current-password"
                               required>
                    </div>
                </div>

                <div class="login-help">
                    <span class="text-muted">Cliente o personal</span>
                    <a href="#" data-bs-toggle="modal" data-bs-target="#modalRecuperar">
                        ¿Olvidó su contraseña?
                    </a>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-primary btn-lg">
                        <i class="bi bi-box-arrow-in-right"></i>
                        Ingresar
                    </button>
                </div>
            </form>

            <div class="auth-secondary-actions">
                <a href="<%=request.getContextPath()%>/index.jsp?accion=registro#registro" class="btn btn-outline-primary">
                    <i class="bi bi-person-plus"></i> Registrarme como cliente
                </a>
            </div>

            <div class="auth-note">
                <strong>Personal de empresa:</strong> administrador, cajero y repartidor ingresan con usuarios creados por el administrador.
            </div>
        </div>
    </section>
</main>

<div class="modal fade" id="modalRecuperar" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="bi bi-key"></i>
                    Recuperar acceso
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <p class="mb-2">
                    Por seguridad, la recuperación de contraseña debe ser gestionada por el administrador.
                </p>

                <div class="alert alert-info mb-0">
                    Solicite que se restablezca su contraseña desde el módulo de usuarios.
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-dark" data-bs-dismiss="modal">
                    Entendido
                </button>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="<%=request.getContextPath()%>/js/funciones.js"></script>

</body>
</html>
