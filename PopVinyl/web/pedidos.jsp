
<%@page import="java.util.List"%>
<%@page import="model.Pedido"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Pedido> pedidos =
        (List<Pedido>) request.getAttribute("pedidos");

    NumberFormat moeda = NumberFormat.getCurrencyInstance(
        new Locale("pt", "BR")
    );
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Meus pedidos | POP VINYL</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .orders-header {
            padding: 60px 0 35px;
        }

        .orders-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 42px;
        }

        .orders-header p {
            color: var(--muted);
            margin-top: 10px;
        }

        .orders-list {
            display: flex;
            flex-direction: column;
            gap: 18px;
            padding-bottom: 80px;
        }

        .order-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            padding: 25px;
        }

        .order-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--border);
        }

        .order-number {
            font-size: 17px;
            font-weight: 800;
        }

        .order-date {
            color: var(--muted);
            font-size: 12px;
            margin-top: 6px;
        }

        .order-status {
            display: inline-block;
            padding: 8px 13px;
            border-radius: 30px;
            background: #f4f1ec;
            color: #555;
            font-size: 11px;
            font-weight: 800;
        }

        .status-PAGO,
        .status-ENTREGUE {
            background: #e8f6eb;
            color: #26733a;
        }

        .status-CANCELADO,
        .status-RECUSADO {
            background: #fff0ed;
            color: #bd3825;
        }

        .status-ENVIADO {
            background: #eaf1ff;
            color: #315caa;
        }

        .order-bottom {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            padding-top: 20px;
        }

        .order-total-label {
            color: var(--muted);
            font-size: 12px;
        }

        .order-total {
            font-size: 21px;
            font-weight: 800;
            margin-top: 5px;
        }

        .order-button {
            display: inline-block;
            padding: 11px 17px;
            border: 1px solid var(--border);
            border-radius: 5px;
            font-size: 12px;
            font-weight: 700;
            transition: .2s;
        }

        .order-button:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        .empty-orders {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            padding: 65px 25px;
            text-align: center;
        }

        .empty-orders h2 {
            font-family: 'Playfair Display', serif;
            margin-bottom: 12px;
        }

        .empty-orders p {
            color: var(--muted);
            margin-bottom: 22px;
        }

        @media (max-width: 550px) {
            .orders-header h1 {
                font-size: 34px;
            }

            .order-card {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<header class="header">
    <div class="container header-content">

        <a href="${pageContext.request.contextPath}/index.jsp" class="logo">
            POP <span>VINYL</span>
        </a>

        <nav class="navigation">
            <a href="${pageContext.request.contextPath}/index.jsp">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
            <a href="${pageContext.request.contextPath}/artistas">Artistas</a>
            <a href="${pageContext.request.contextPath}/albuns">Álbuns</a>
        </nav>

        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/carrinho" class="cart-button">
                Meu carrinho
            </a>
        </div>

    </div>
</header>

<main class="container">

    <section class="orders-header">
        <span class="eyebrow">SEU HISTÓRICO</span>
        <h1>Meus pedidos.</h1>
        <p>Acompanhe suas compras e confira os detalhes de cada pedido.</p>
    </section>

    <section class="orders-list">

        <%
            if (pedidos != null && !pedidos.isEmpty()) {

                for (Pedido pedido : pedidos) {

                    String status = pedido.getStatus() != null
                        ? pedido.getStatus()
                        : "AGUARDANDO_PAGAMENTO";

                    String statusFormatado = status
                        .replace("_", " ");
        %>

        <article class="order-card">

            <div class="order-top">

                <div>
                    <div class="order-number">
                        Pedido #<%= pedido.getIdPedido() %>
                    </div>

                    <div class="order-date">
                        Realizado em:
                        <%= pedido.getDataPedido() != null
                            ? pedido.getDataPedido()
                            : "Data não informada" %>
                    </div>
                </div>

                <span class="order-status status-<%= status %>">
                    <%= statusFormatado %>
                </span>

            </div>

            <div class="order-bottom">

                <div>
                    <div class="order-total-label">
                        Valor total
                    </div>

                    <div class="order-total">
                        <%= moeda.format(pedido.getValorTotal()) %>
                    </div>
                </div>

                <a
                    href="${pageContext.request.contextPath}/pagamento?idPedido=<%= pedido.getIdPedido() %>"
                    class="order-button"
                >
                    Ver detalhes
                </a>

            </div>

        </article>

        <%
                }

            } else {
        %>

        <div class="empty-orders">

            <h2>Você ainda não realizou pedidos.</h2>

            <p>
                Seus pedidos aparecerão aqui assim que você realizar sua primeira compra.
            </p>

            <a href="${pageContext.request.contextPath}/produtos"
               class="button button-primary">
                Explorar produtos
            </a>

        </div>

        <% } %>

    </section>

</main>

<footer class="footer">
    <div class="container footer-content">
        <strong>POP VINYL</strong>
        <p>© 2026 POP VINYL. Todos os direitos reservados.</p>
    </div>
</footer>

</body>
</html>
