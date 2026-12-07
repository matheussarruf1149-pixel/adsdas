
<%@page import="model.Pedido"%>
<%@page import="model.Pagamento"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Pedido pedido = (Pedido) request.getAttribute("pedido");
    Pagamento pagamento = (Pagamento) request.getAttribute("pagamento");

    if (pedido == null) {
        response.sendRedirect(request.getContextPath() + "/pedidos");
        return;
    }

    NumberFormat moeda = NumberFormat.getCurrencyInstance(
        new Locale("pt", "BR")
    );

    String statusPedido = pedido.getStatus() != null
        ? pedido.getStatus()
        : "AGUARDANDO_PAGAMENTO";
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Pagamento | POP VINYL</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .payment-header {
            padding: 60px 0 35px;
        }

        .payment-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 42px;
        }

        .payment-header p {
            color: var(--muted);
            margin-top: 10px;
        }

        .payment-layout {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 30px;
            padding-bottom: 80px;
        }

        .payment-card,
        .order-summary {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            padding: 28px;
            height: fit-content;
        }

        .payment-card h2,
        .order-summary h2 {
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            margin-bottom: 22px;
        }

        .payment-option {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 18px;
            border: 1px solid var(--border);
            border-radius: 6px;
            margin-bottom: 13px;
            cursor: pointer;
            transition: .2s;
        }

        .payment-option:hover {
            border-color: var(--primary);
        }

        .payment-option input {
            accent-color: var(--primary);
            width: 17px;
            height: 17px;
        }

        .payment-option strong {
            display: block;
            font-size: 14px;
        }

        .payment-option small {
            display: block;
            color: var(--muted);
            font-size: 11px;
            margin-top: 5px;
        }

        .payment-option:has(input:checked) {
            border-color: var(--primary);
            background: #fff8f6;
        }

        .payment-card button {
            width: 100%;
            margin-top: 18px;
        }

        .summary-line {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            color: var(--muted);
            font-size: 13px;
            margin-bottom: 15px;
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            border-top: 1px solid var(--border);
            padding-top: 18px;
            margin-top: 18px;
            font-size: 17px;
            font-weight: 800;
        }

        .payment-success {
            background: #eaf8ed;
            color: #26733a;
            padding: 20px;
            border-radius: 6px;
            margin-bottom: 20px;
            font-size: 13px;
            line-height: 1.6;
        }

        .payment-success strong {
            display: block;
            margin-bottom: 5px;
        }

        .payment-pending {
            background: #fff5e6;
            color: #8b5a12;
            padding: 18px;
            border-radius: 6px;
            font-size: 13px;
            margin-bottom: 20px;
        }

        @media (max-width: 800px) {
            .payment-layout {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 500px) {
            .payment-header h1 {
                font-size: 34px;
            }

            .payment-card,
            .order-summary {
                padding: 20px;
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
            <a href="${pageContext.request.contextPath}/pedidos">Meus pedidos</a>
        </nav>

        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/logout" class="header-link">
                Sair
            </a>
        </div>

    </div>
</header>

<main class="container">

    <section class="payment-header">
        <span class="eyebrow">FINALIZE SUA COMPRA</span>
        <h1>Pagamento.</h1>
        <p>Escolha como deseja pagar pelo seu pedido.</p>
    </section>

    <section class="payment-layout">

        <div class="payment-card">

            <h2>Forma de pagamento</h2>

            <% if (pagamento != null &&
                   "APROVADO".equals(pagamento.getStatus())) { %>

                <div class="payment-success">
                    <strong>Pagamento aprovado!</strong>
                    Seu pedido foi registrado e o pagamento foi aprovado.
                    Código da transação: <%= pagamento.getCodigoTransacao() %>
                </div>

                <a href="${pageContext.request.contextPath}/pedidos"
                   class="button button-primary">
                    Ver meus pedidos
                </a>

            <% } else if (!"AGUARDANDO_PAGAMENTO".equals(statusPedido)) { %>

                <div class="payment-pending">
                    Este pedido não está aguardando pagamento.
                    Status atual: <%= statusPedido.replace("_", " ") %>.
                </div>

                <a href="${pageContext.request.contextPath}/pedidos"
                   class="button button-outline">
                    Voltar aos pedidos
                </a>

            <% } else { %>

                <form action="${pageContext.request.contextPath}/processar-pagamento"
                      method="POST">

                    <input
                        type="hidden"
                        name="idPedido"
                        value="<%= pedido.getIdPedido() %>"
                    >

                    <label class="payment-option">
                        <input
                            type="radio"
                            name="metodo"
                            value="PIX"
                            required
                        >

                        <span>
                            <strong>PIX</strong>
                            <small>Pagamento instantâneo</small>
                        </span>
                    </label>

                    <label class="payment-option">
                        <input
                            type="radio"
                            name="metodo"
                            value="CARTAO"
                            required
                        >

                        <span>
                            <strong>Cartão</strong>
                            <small>Pagamento com cartão de crédito ou débito</small>
                        </span>
                    </label>

                    <label class="payment-option">
                        <input
                            type="radio"
                            name="metodo"
                            value="BOLETO"
                            required
                        >

                        <span>
                            <strong>Boleto bancário</strong>
                            <small>Pagamento por boleto</small>
                        </span>
                    </label>

                    <button type="submit" class="button button-primary">
                        Confirmar pagamento
                    </button>

                </form>

            <% } %>

        </div>

        <aside class="order-summary">

            <h2>Resumo do pedido</h2>

            <div class="summary-line">
                <span>Número do pedido</span>
                <strong>#<%= pedido.getIdPedido() %></strong>
            </div>

            <div class="summary-line">
                <span>Status</span>
                <span><%= statusPedido.replace("_", " ") %></span>
            </div>

            <div class="summary-line">
                <span>Endereço de entrega</span>
                <span><%= pedido.getEnderecoEntrega() != null
                    ? pedido.getEnderecoEntrega()
                    : "Não informado" %></span>
            </div>

            <div class="summary-total">
                <span>Total</span>
                <span><%= moeda.format(pedido.getValorTotal()) %></span>
            </div>

        </aside>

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
