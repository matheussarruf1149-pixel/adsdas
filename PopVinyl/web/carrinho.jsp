
<%@page import="java.util.List"%>
<%@page import="model.ItemCarrinho"%>
<%@page import="model.Produto"%>
<%@page import="model.Album"%>
<%@page import="dao.ProdutoDAO"%>
<%@page import="dao.AlbumDAO"%>
<%@page import="connection.Conexao"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<ItemCarrinho> itens =
        (List<ItemCarrinho>) request.getAttribute("itensCarrinho");

    BigDecimal total = BigDecimal.ZERO;

    Connection conexao = null;
    ProdutoDAO produtoDAO = null;
    AlbumDAO albumDAO = null;

    try {
        conexao = Conexao.conectar();
        produtoDAO = new ProdutoDAO(conexao);
        albumDAO = new AlbumDAO(conexao);
    } catch (Exception e) {
        application.log("Erro ao carregar produtos do carrinho", e);
    }

    boolean possuiProdutos = false;
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Meu carrinho | POP VINYL</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">

    <style>
        .cart-header {
            padding: 60px 0 35px;
        }

        .cart-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 42px;
        }

        .cart-header p {
            color: var(--muted);
            margin-top: 10px;
        }

        .cart-layout {
            display: grid;
            grid-template-columns: 1fr 320px;
            gap: 30px;
            padding-bottom: 80px;
        }

        .cart-items {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .cart-item {
            display: grid;
            grid-template-columns: 110px 1fr;
            gap: 22px;
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            padding: 18px;
        }

        .cart-item-image {
            width: 110px;
            height: 110px;
            background: #f0ede7;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            border-radius: 5px;
        }

        .cart-item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .cart-item-image span {
            color: var(--primary);
            font-size: 40px;
        }

        .cart-item-info h2 {
            font-size: 17px;
            margin-bottom: 8px;
        }

        .cart-item-info p {
            color: var(--muted);
            font-size: 12px;
            margin-bottom: 8px;
        }

        .cart-item-price {
            font-weight: 800;
            font-size: 16px;
            margin-bottom: 12px;
        }

        .cart-item-actions {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        .cart-item-actions input {
            width: 65px;
            padding: 8px;
            border: 1px solid var(--border);
            border-radius: 4px;
        }

        .cart-item-actions button {
            padding: 8px 12px;
            font-size: 11px;
        }

        .remove-button {
            background: transparent;
            border: none;
            color: var(--primary);
            cursor: pointer;
            font-weight: 700;
            font-size: 12px;
        }

        .cart-summary {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            padding: 25px;
            height: fit-content;
        }

        .cart-summary h2 {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            margin-bottom: 22px;
        }

        .summary-line {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            color: var(--muted);
            margin-bottom: 15px;
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            border-top: 1px solid var(--border);
            padding-top: 18px;
            margin-top: 18px;
            font-weight: 800;
            font-size: 17px;
        }

        .cart-summary .button {
            width: 100%;
            margin-top: 22px;
        }

        .empty-cart {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            padding: 65px 25px;
            text-align: center;
            grid-column: 1 / -1;
        }

        .empty-cart h2 {
            font-family: 'Playfair Display', serif;
            margin-bottom: 12px;
        }

        .empty-cart p {
            color: var(--muted);
            margin-bottom: 22px;
        }

        @media (max-width: 800px) {
            .cart-layout {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 500px) {
            .cart-item {
                grid-template-columns: 80px 1fr;
                gap: 13px;
                padding: 12px;
            }

            .cart-item-image {
                width: 80px;
                height: 80px;
            }

            .cart-header h1 {
                font-size: 34px;
            }
        }
    </style>
</head>

<body>

<header class="header">
    <div class="container header-content">

        <a href="<%= request.getContextPath() %>/index.jsp" class="logo">
            POP <span>VINYL</span>
        </a>

        <nav class="navigation">
            <a href="<%= request.getContextPath() %>/index.jsp">Início</a>
            <a href="<%= request.getContextPath() %>/produtos">Produtos</a>
            <a href="<%= request.getContextPath() %>/artistas">Artistas</a>
            <a href="<%= request.getContextPath() %>/albuns">Álbuns</a>
        </nav>

        <div class="header-actions">
            <a href="<%= request.getContextPath() %>/pedidos" class="header-link">
                Meus pedidos
            </a>
        </div>

    </div>
</header>

<main class="container">

    <section class="cart-header">
        <span class="eyebrow">SUA SELEÇÃO</span>
        <h1>Meu carrinho.</h1>
        <p>Confira seus discos antes de finalizar a compra.</p>
    </section>

    <section class="cart-layout">

        <div class="cart-items">

            <%
                if (itens != null && !itens.isEmpty() && produtoDAO != null) {

                    for (ItemCarrinho item : itens) {

                        Produto produto = produtoDAO.buscarPorId(item.getIdProduto());

                        if (produto == null) {
                            continue;
                        }

                        possuiProdutos = true;

                        BigDecimal subtotal = produto.getPreco()
                            .multiply(BigDecimal.valueOf(item.getQuantidade()));

                        total = total.add(subtotal);

                        Album album = albumDAO.buscarPorId(produto.getIdAlbum());
            %>

            <article class="cart-item">

                <div class="cart-item-image">

                    <% if (produto.getImagem() != null &&
                           !produto.getImagem().trim().isEmpty()) { %>

                        <img
                            src="<%= request.getContextPath() %>/<%= produto.getImagem() %>"
                            alt="Imagem do produto">

                    <% } else if (album != null &&
                                  album.getCapa() != null &&
                                  !album.getCapa().trim().isEmpty()) { %>

                        <img
                            src="<%= request.getContextPath() %>/<%= album.getCapa() %>"
                            alt="Capa do álbum">

                    <% } else { %>

                        <span>♫</span>

                    <% } %>

                </div>

                <div class="cart-item-info">

                    <h2>
                        <%= album != null ? album.getTitulo() : produto.getEdicao() %>
                    </h2>

                    <p>Versão: <%= produto.getEdicao() %></p>

                    <p>Código: <%= produto.getCodigo() %></p>

                    <p>Cor do vinil: <%= produto.getCorVinil() %></p>

                    <div class="cart-item-price">
                        R$ <%= subtotal.toString().replace(".", ",") %>
                    </div>

                    <div class="cart-item-actions">

                        <form action="<%= request.getContextPath() %>/item-carrinho"
                              method="POST">

                            <input type="hidden" name="acao" value="atualizar">

                            <input type="hidden" name="idItemCarrinho"
                                   value="<%= item.getIdItemCarrinho() %>">

                            <input
                                type="number"
                                name="quantidade"
                                value="<%= item.getQuantidade() %>"
                                min="1"
                                max="<%= produto.getEstoque() %>"
                                required>

                            <button type="submit" class="button button-outline">
                                Atualizar
                            </button>

                        </form>

                        <form action="<%= request.getContextPath() %>/item-carrinho"
                              method="POST">

                            <input type="hidden" name="acao" value="remover">

                            <input type="hidden" name="idItemCarrinho"
                                   value="<%= item.getIdItemCarrinho() %>">

                            <button type="submit" class="remove-button">
                                Remover
                            </button>

                        </form>

                    </div>

                </div>

            </article>

            <%
                    }
                }

                if (!possuiProdutos) {
            %>

            <div class="empty-cart">
                <h2>Seu carrinho está vazio.</h2>
                <p>Que tal encontrar alguns discos para sua coleção?</p>

                <a href="<%= request.getContextPath() %>/produtos"
                   class="button button-primary">
                    Explorar produtos
                </a>
            </div>

            <% } %>

        </div>

        <% if (possuiProdutos) { %>

        <aside class="cart-summary">

            <h2>Resumo do pedido</h2>

            <div class="summary-line">
                <span>Produtos</span>
                <span><%= itens.size() %> item(ns)</span>
            </div>

            <div class="summary-total">
                <span>Total</span>
                <span>R$ <%= total.toString().replace(".", ",") %></span>
            </div>

            <form action="<%= request.getContextPath() %>/checkout"
                  method="POST">

                <button type="submit" class="button button-primary">
                    Finalizar compra
                </button>

            </form>

        </aside>

        <% } %>

    </section>

</main>

<footer class="footer">
    <div class="container footer-content">
        <strong>POP VINYL</strong>
        <p>© 2026 POP VINYL. Todos os direitos reservados.</p>
    </div>
</footer>

<%
    if (conexao != null) {
        try {
            conexao.close();
        } catch (Exception e) {
            application.log("Erro ao fechar conexão", e);
        }
    }
%>

</body>
</html>
