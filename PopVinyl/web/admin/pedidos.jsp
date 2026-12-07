
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="model.Pedido"%>

<%
    if (session.getAttribute("idUsuario") == null ||
        !"ADMIN".equals(session.getAttribute("tipoUsuario"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Pedido> pedidos = (List<Pedido>) request.getAttribute("pedidos");

    NumberFormat moeda = NumberFormat.getCurrencyInstance(
        new Locale("pt", "BR")
    );

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Pedidos | POP VINYL</title>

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

        /* TABELA */

        .table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            min-width: 700px;
            border-collapse: collapse;
        }

        th {
            padding: 14px 13px;
            color: #86868b;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: .7px;
            text-align: left;
            white-space: nowrap;
            border-bottom: 1px solid rgba(0, 0, 0, .09);
        }

        td {
            padding: 17px 13px;
            color: #424245;
            font-size: 12px;
            border-bottom: 1px solid rgba(0, 0, 0, .055);
            white-space: nowrap;
        }

        tbody tr:last-child td {
            border-bottom: 0;
        }

        tbody tr:hover {
            background: rgba(0, 0, 0, .018);
        }

        .order-number {
            color: #1d1d1f;
            font-weight: 600;
        }

        .order-client {
            color: #424245;
        }

        .order-value {
            color: #1d1d1f;
            font-weight: 600;
            font-variant-numeric: tabular-nums;
        }

        .order-date {
            color: #6e6e73;
        }

        /* STATUS */

        .status {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            background: rgba(0, 0, 0, .055);
            color: #55555a;
            font-size: 10px;
            font-weight: 600;
        }

        .status.pago,
        .status.entregue {
            background: rgba(52, 199, 89, .10);
            color: #347c48;
        }

        .status.aguardando-pagamento,
        .status.em-preparacao {
            background: rgba(255, 159, 10, .12);
            color: #946000;
        }

        .status.enviado {
            background: rgba(0, 113, 227, .09);
            color: #0066cc;
        }

        .status.cancelado {
            background: rgba(255, 59, 48, .09);
            color: #b42318;
        }

        /* VAZIO */

        .empty {
            padding: 35px 15px;
            color: #86868b;
            font-size: 13px;
            text-align: center;
            line-height: 1.6;
        }

        /* RODAPÉ */

        .admin-footer {
            padding: 25px;
            color: #a1a1a6;
            font-size: 11px;
            text-align: center;
        }

        /* RESPONSIVO */

        @media (max-width: 650px) {
            .header {
                min-height: 56px;
                padding: 0 20px;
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
        <h1>Pedidos</h1>
        <p>Consulte e acompanhe as compras realizadas na POP VINYL.</p>
    </section>

    <section class="panel">

        <div class="panel-heading">
            <h2>Pedidos realizados</h2>
            <p>Lista de pedidos registrados na plataforma.</p>
        </div>

        <% if (pedidos != null && !pedidos.isEmpty()) { %>

            <div class="table-wrap">

                <table>
                    <thead>
                        <tr>
                            <th>NÚMERO</th>
                            <th>CLIENTE</th>
                            <th>DATA</th>
                            <th>VALOR TOTAL</th>
                            <th>STATUS</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% for (Pedido pedido : pedidos) {
                            String status = pedido.getStatus() != null
                                ? pedido.getStatus() : "";

                            String classeStatus = status.toLowerCase()
                                .replace("_", "-");
                        %>

                            <tr>

                                <td class="order-number">
                                    #<%= pedido.getIdPedido() %>
                                </td>

                                <td class="order-client">
                                    Cliente #<%= pedido.getIdCliente() %>
                                </td>

                                <td class="order-date">
                                    <%= pedido.getDataPedido() != null
                                        ? pedido.getDataPedido()
                                        : "Não informada" %>
                                </td>

                                <td class="order-value">
                                    <%= moeda.format(pedido.getValorTotal()) %>
                                </td>

                                <td>
                                    <span class="status <%= classeStatus %>">
                                        <%= status.replace("_", " ") %>
                                    </span>
                                </td>

                            </tr>

                        <% } %>

                    </tbody>
                </table>

            </div>

        <% } else { %>

            <div class="empty">
                Nenhum pedido cadastrado ainda.
            </div>

        <% } %>

    </section>

</main>

<footer class="admin-footer">
    POP VINYL © 2026 — Painel Administrativo
</footer>

</body>
</html>
