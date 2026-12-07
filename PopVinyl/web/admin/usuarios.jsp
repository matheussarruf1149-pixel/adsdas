
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Usuario"%>
<%@page import="java.text.SimpleDateFormat"%>

<%
    if (session.getAttribute("idUsuario") == null ||
        !"ADMIN".equals(session.getAttribute("tipoUsuario"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Usuario> usuarios =
            (List<Usuario>) request.getAttribute("usuarios");

    String contexto = request.getContextPath();

    SimpleDateFormat formatoData =
            new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Usuários | POP VINYL</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            background:
                radial-gradient(ellipse at 15% 0%, #ffffff 0%, transparent 45%),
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

        .header {
            position: sticky;
            top: 0;
            z-index: 10;
            width: 100%;
            min-height: 60px;
            padding: 0 max(calc((100% - 1100px) / 2), 28px);

            display: flex;
            align-items: center;
            justify-content: space-between;

            background: rgba(255, 255, 255, .72);
            border-bottom: 1px solid rgba(0, 0, 0, .07);

            backdrop-filter: saturate(180%) blur(24px);
            -webkit-backdrop-filter: saturate(180%) blur(24px);
        }

        .brand {
            font-size: 16px;
            font-weight: 650;
            letter-spacing: -.5px;
        }

        .brand span {
            color: #86868b;
            font-weight: 400;
        }

        .back {
            color: #6e6e73;
            font-size: 12px;
            transition: color .2s;
        }

        .back:hover {
            color: #1d1d1f;
        }

        /* CONTEÚDO */

        .admin-container {
            width: 100%;
            max-width: 1100px;
            margin: 0 auto;
            padding: 55px 28px 80px;
        }

        .page-heading {
            margin-bottom: 38px;
        }

        .eyebrow {
            margin-bottom: 12px;
            color: #86868b;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .page-heading h1 {
            font-size: clamp(32px, 5vw, 43px);
            font-weight: 600;
            letter-spacing: -1.8px;
        }

        .page-heading p {
            margin-top: 12px;
            color: #6e6e73;
            font-size: 14px;
        }

        /* PAINEL */

        .panel {
            padding: 28px;

            background: rgba(255, 255, 255, .68);
            border: 1px solid rgba(255, 255, 255, .9);
            border-radius: 15px;

            backdrop-filter: saturate(180%) blur(22px);
            -webkit-backdrop-filter: saturate(180%) blur(22px);

            box-shadow: 0 3px 18px rgba(0, 0, 0, .025);
        }

        .panel-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 25px;
        }

        .panel-heading h2 {
            font-size: 18px;
            font-weight: 600;
            letter-spacing: -.4px;
        }

        .panel-heading p {
            margin-top: 7px;
            color: #86868b;
            font-size: 12px;
        }

        .user-count {
            padding: 7px 11px;
            color: #6e6e73;
            background: rgba(0, 0, 0, .045);
            border-radius: 20px;
            font-size: 11px;
            white-space: nowrap;
        }

        /* TABELA */

        .table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            min-width: 750px;
            border-collapse: collapse;
        }

        th {
            padding: 13px 12px;
            color: #86868b;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: .6px;
            text-align: left;
            white-space: nowrap;
            border-bottom: 1px solid rgba(0, 0, 0, .09);
        }

        td {
            padding: 16px 12px;
            color: #424245;
            font-size: 12px;
            border-bottom: 1px solid rgba(0, 0, 0, .055);
        }

        tbody tr:last-child td {
            border-bottom: 0;
        }

        tbody tr:hover {
            background: rgba(0, 0, 0, .018);
        }

        .user-id {
            color: #86868b;
            font-variant-numeric: tabular-nums;
        }

        .user-name {
            color: #1d1d1f;
            font-weight: 600;
        }

        .user-email {
            color: #6e6e73;
        }

        .tipo {
            display: inline-block;
            padding: 5px 9px;
            border-radius: 20px;
            background: rgba(0, 0, 0, .055);
            color: #424245;
            font-size: 10px;
            font-weight: 600;
        }

        .tipo.admin {
            background: rgba(0, 113, 227, .09);
            color: #1769aa;
        }

        .status {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 11px;
            font-weight: 600;
        }

        .status::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: #34a853;
        }

        .status.inativo::before {
            background: #a1a1a6;
        }

        .status.inativo {
            color: #86868b;
        }

        .status.ativo {
            color: #347c48;
        }

        .date {
            color: #86868b;
            font-size: 11px;
            white-space: nowrap;
        }

        .empty-message {
            padding: 25px 0;
            color: #86868b;
            font-size: 13px;
            line-height: 1.6;
        }

        /* RESPONSIVO */

        @media (max-width: 650px) {
            .header {
                padding: 0 20px;
                min-height: 56px;
            }

            .admin-container {
                padding: 38px 18px 55px;
            }

            .panel {
                padding: 21px 17px;
            }

            .page-heading {
                margin-bottom: 28px;
            }

            .panel-heading {
                align-items: flex-start;
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<header class="header">
    <div class="brand">POP VINYL <span>/ ADMIN</span></div>

    <a class="back" href="<%= contexto %>/admin/dashboard.jsp">
        ← Voltar ao painel
    </a>
</header>

<main class="admin-container">

    <section class="page-heading">
        <div class="eyebrow">GERENCIAMENTO DA LOJA</div>
        <h1>Usuários</h1>
        <p>Consulte as contas cadastradas na POP VINYL.</p>
    </section>

    <section class="panel">

        <div class="panel-heading">
            <div>
                <h2>Usuários cadastrados</h2>
                <p>Informações das contas registradas na plataforma.</p>
            </div>

            <% if (usuarios != null) { %>
                <span class="user-count">
                    <%= usuarios.size() %>
                    <%= usuarios.size() == 1 ? "usuário" : "usuários" %>
                </span>
            <% } %>
        </div>

        <% if (usuarios != null && !usuarios.isEmpty()) { %>

            <div class="table-wrap">

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>NOME</th>
                            <th>E-MAIL</th>
                            <th>TIPO</th>
                            <th>STATUS</th>
                            <th>CADASTRO</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% for (Usuario usuario : usuarios) { %>

                            <tr>
                                <td class="user-id">
                                    #<%= usuario.getIdUsuario() %>
                                </td>

                                <td class="user-name">
                                    <%= usuario.getNome() %>
                                </td>

                                <td class="user-email">
                                    <%= usuario.getEmail() %>
                                </td>

                                <td>
                                    <span class="tipo <%= "ADMIN".equals(usuario.getTipo()) ? "admin" : "" %>">
                                        <%= usuario.getTipo() %>
                                    </span>
                                </td>

                                <td>
                                    <% if (usuario.isAtivo()) { %>
                                        <span class="status ativo">Ativo</span>
                                    <% } else { %>
                                        <span class="status inativo">Inativo</span>
                                    <% } %>
                                </td>

                                <td class="date">
                                    <%= usuario.getCriadoEm() != null
                                        ? formatoData.format(usuario.getCriadoEm())
                                        : "Não informado" %>
                                </td>
                            </tr>

                        <% } %>

                    </tbody>
                </table>

            </div>

        <% } else { %>

            <p class="empty-message">
                Nenhum usuário foi carregado. A listagem será exibida
                quando acessarmos esta tela pelo servlet administrativo.
            </p>

        <% } %>

    </section>

</main>

</body>
</html>
