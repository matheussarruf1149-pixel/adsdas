
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("idUsuario") == null ||
        !"ADMIN".equals(session.getAttribute("tipoUsuario"))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String nomeAdmin = (String) session.getAttribute("nomeUsuario");
    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Painel Administrativo | POP VINYL</title>

    <link rel="stylesheet" href="<%= contexto %>/css/style.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            background:
                radial-gradient(ellipse at 15% 0%, rgba(255,255,255,.95), transparent 45%),
                #f5f5f7;
            color: #1d1d1f;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            -webkit-font-smoothing: antialiased;
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        /* HEADER */

        .admin-header {
            position: sticky;
            top: 0;
            z-index: 10;
            width: 100%;
            min-height: 62px;
            padding: 0 max(calc((100% - 1100px) / 2), 28px);

            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;

            background: rgba(255, 255, 255, .72);
            border-bottom: 1px solid rgba(0, 0, 0, .07);

            backdrop-filter: saturate(180%) blur(24px);
            -webkit-backdrop-filter: saturate(180%) blur(24px);
        }

        .admin-header h1 {
            font-size: 16px;
            font-weight: 650;
            letter-spacing: -.5px;
        }

        .admin-header h1 span {
            font-weight: 400;
            color: #86868b;
        }

        .admin-nav {
            display: flex;
            align-items: center;
            gap: 26px;
        }

        .admin-nav a {
            color: #6e6e73;
            font-size: 12px;
            transition: color .2s;
        }

        .admin-nav a:hover {
            color: #1d1d1f;
        }

        .admin-nav .logout {
            color: #1d1d1f;
            padding: 8px 15px;
            border: 1px solid rgba(0, 0, 0, .12);
            border-radius: 20px;
        }

        .admin-nav .logout:hover {
            background: rgba(0, 0, 0, .04);
        }

        /* CONTEÚDO */

        .admin-container {
            width: 100%;
            max-width: 1100px;
            margin: 0 auto;
            padding: 65px 28px 75px;
        }

        .welcome {
            margin-bottom: 55px;
        }

        .welcome .eyebrow {
            margin-bottom: 12px;
            color: #86868b;
            font-size: 12px;
            font-weight: 500;
            letter-spacing: .3px;
        }

        .welcome h2 {
            font-size: clamp(32px, 5vw, 46px);
            font-weight: 600;
            letter-spacing: -2px;
            line-height: 1.1;
        }

        .welcome p {
            margin-top: 13px;
            color: #6e6e73;
            font-size: 15px;
        }

        /* SEÇÕES */

        .section-title {
            margin-bottom: 18px;
            font-size: 19px;
            font-weight: 600;
            letter-spacing: -.5px;
        }

        .section-description {
            margin-top: -10px;
            margin-bottom: 22px;
            color: #86868b;
            font-size: 13px;
        }

        .admin-section {
            margin-bottom: 48px;
        }

        /* CARDS */

        .admin-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 16px;
        }

        .admin-card {
            position: relative;
            min-height: 180px;
            padding: 24px;

            display: flex;
            flex-direction: column;
            align-items: flex-start;

            background: rgba(255, 255, 255, .66);
            border: 1px solid rgba(255, 255, 255, .9);
            border-radius: 14px;

            backdrop-filter: saturate(180%) blur(22px);
            -webkit-backdrop-filter: saturate(180%) blur(22px);

            box-shadow: 0 2px 12px rgba(0, 0, 0, .025);

            transition:
                transform .22s ease,
                box-shadow .22s ease,
                background .22s ease;
        }

        .admin-card:hover {
            transform: translateY(-3px);
            background: rgba(255, 255, 255, .9);
            box-shadow: 0 12px 30px rgba(0, 0, 0, .07);
        }

        .admin-card .icon {
            width: 38px;
            height: 38px;
            margin-bottom: 23px;

            display: flex;
            align-items: center;
            justify-content: center;

            background: rgba(0, 0, 0, .045);
            border-radius: 11px;

            font-size: 18px;
            filter: grayscale(1);
        }

        .admin-card h3 {
            margin-bottom: 8px;
            font-size: 16px;
            font-weight: 600;
            letter-spacing: -.2px;
        }

        .admin-card p {
            max-width: 260px;
            color: #86868b;
            font-size: 12px;
            line-height: 1.6;
        }

        .card-arrow {
            position: absolute;
            top: 25px;
            right: 23px;
            color: #b5b5b9;
            font-size: 17px;
            transition: transform .2s, color .2s;
        }

        .admin-card:hover .card-arrow {
            color: #1d1d1f;
            transform: translateX(3px);
        }

        /* SEPARADOR */

        .section-divider {
            height: 1px;
            margin: 5px 0 45px;
            background: rgba(0, 0, 0, .07);
        }

        /* RODAPÉ */

        .admin-footer {
            padding: 25px;
            text-align: center;
            color: #a1a1a6;
            font-size: 11px;
            border-top: 1px solid rgba(0, 0, 0, .06);
        }

        /* RESPONSIVIDADE */

        @media (max-width: 800px) {
            .admin-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 550px) {
            .admin-header {
                padding: 14px 20px;
                flex-wrap: wrap;
            }

            .admin-nav {
                gap: 17px;
            }

            .admin-container {
                padding: 45px 20px 55px;
            }

            .admin-grid {
                grid-template-columns: 1fr;
            }

            .admin-card {
                min-height: 155px;
            }

            .welcome {
                margin-bottom: 42px;
            }
        }
    </style>
</head>

<body>

<header class="admin-header">

    <h1>POP VINYL <span>/ ADMIN</span></h1>

    <nav class="admin-nav">
        <a href="<%= contexto %>/index.jsp">Ver loja</a>
        <a class="logout" href="<%= contexto %>/logout">Sair</a>
    </nav>

</header>

<main class="admin-container">

    <section class="welcome">
        <div class="eyebrow">PAINEL ADMINISTRATIVO</div>

        <h2>
            Olá, <%= nomeAdmin != null ? nomeAdmin : "Administrador" %>.
        </h2>

        <p>Gerencie sua loja e acompanhe as atividades da plataforma.</p>
    </section>

    <section class="admin-section">

        <h3 class="section-title">Gerenciamento</h3>
        <p class="section-description">Administre os dados e operações da loja.</p>

        <div class="admin-grid">

            <a class="admin-card" href="<%= contexto %>/admin/produtos">
                <span class="card-arrow">↗</span>
                <div class="icon">💿</div>
                <h3>Produtos</h3>
                <p>Cadastre e consulte os discos disponíveis na loja.</p>
            </a>

            <a class="admin-card" href="<%= contexto %>/admin/albuns">
                <span class="card-arrow">↗</span>
                <div class="icon">♫</div>
                <h3>Álbuns</h3>
                <p>Gerencie álbuns, capas e artistas relacionados.</p>
            </a>

            <a class="admin-card" href="<%= contexto %>/admin/artistas">
                <span class="card-arrow">↗</span>
                <div class="icon">♬</div>
                <h3>Artistas</h3>
                <p>Cadastre artistas, fotografias e biografias.</p>
            </a>

            <a class="admin-card" href="<%= contexto %>/admin/usuarios">
                <span class="card-arrow">↗</span>
                <div class="icon">♙</div>
                <h3>Usuários</h3>
                <p>Consulte os usuários cadastrados na plataforma.</p>
            </a>

            <a class="admin-card" href="<%= contexto %>/admin/pedidos">
                <span class="card-arrow">↗</span>
                <div class="icon">▤</div>
                <h3>Pedidos</h3>
                <p>Consulte e acompanhe os pedidos dos clientes.</p>
            </a>

        </div>

    </section>

    <div class="section-divider"></div>

    <section class="admin-section">

        <h3 class="section-title">Visualização da loja</h3>
        <p class="section-description">Confira como o conteúdo aparece para os clientes.</p>

        <div class="admin-grid">

            <a class="admin-card" href="<%= contexto %>/produtos">
                <span class="card-arrow">↗</span>
                <div class="icon">▦</div>
                <h3>Catálogo</h3>
                <p>Visualize os produtos disponíveis na loja.</p>
            </a>

            <a class="admin-card" href="<%= contexto %>/artistas">
                <span class="card-arrow">↗</span>
                <div class="icon">♫</div>
                <h3>Artistas</h3>
                <p>Veja a página pública de artistas.</p>
            </a>

            <a class="admin-card" href="<%= contexto %>/albuns">
                <span class="card-arrow">↗</span>
                <div class="icon">▣</div>
                <h3>Álbuns</h3>
                <p>Confira os álbuns disponíveis para os clientes.</p>
            </a>

        </div>

    </section>

</main>

<footer class="admin-footer">
    POP VINYL © 2026 — Painel Administrativo
</footer>

</body>
</html>
