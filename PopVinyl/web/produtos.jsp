
<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Produtos | POP VINYL</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .catalog-header {
            padding: 65px 0 35px;
        }

        .catalog-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 45px;
        }

        .catalog-header p {
            color: var(--muted);
            margin-top: 12px;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 28px;
            padding-bottom: 80px;
        }

        .product-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            overflow: hidden;
            transition: transform .2s, box-shadow .2s;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0,0,0,.07);
        }

        .product-image {
            height: 260px;
            background: #f0ede7;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .product-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .product-placeholder {
            font-size: 65px;
            color: var(--primary);
        }

        .product-info {
            padding: 22px;
        }

        .product-code {
            color: var(--primary);
            font-size: 10px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .product-info h2 {
            font-size: 19px;
            margin: 9px 0;
        }

        .product-edition {
            color: var(--muted);
            font-size: 12px;
            margin-bottom: 15px;
        }

        .product-price {
            font-size: 23px;
            font-weight: 800;
            margin-bottom: 7px;
        }

        .product-stock {
            color: var(--muted);
            font-size: 12px;
            margin-bottom: 18px;
        }

        .product-info form {
            display: flex;
            gap: 10px;
        }

        .product-info button {
            flex: 1;
        }

        .empty-products {
            grid-column: 1 / -1;
            text-align: center;
            padding: 70px 20px;
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
        }

        .empty-products h2 {
            font-family: 'Playfair Display', serif;
            margin-bottom: 12px;
        }

        .empty-products p {
            color: var(--muted);
        }

        .catalog-footer {
            padding: 25px 0;
            text-align: center;
            color: var(--muted);
            font-size: 12px;
        }

        @media (max-width: 850px) {
            .product-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 550px) {
            .product-grid {
                grid-template-columns: 1fr;
            }

            .catalog-header h1 {
                font-size: 35px;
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
            <% if (session.getAttribute("idUsuario") != null) { %>
                <a href="${pageContext.request.contextPath}/carrinho" class="cart-button">
                    Meu carrinho
                </a>
            <% } else { %>
                <a href="${pageContext.request.contextPath}/login.jsp" class="header-link">
                    Entrar
                </a>
            <% } %>
        </div>

    </div>
</header>

<main class="container">

    <section class="catalog-header">
        <span class="eyebrow">NOSSA COLEÇÃO</span>
        <h1>Todos os discos.</h1>
        <p>Encontre seus artistas favoritos e descubra novas edições.</p>
    </section>

    <section class="product-grid">

        <%
            List<Produto> produtos =
                (List<Produto>) request.getAttribute("produtos");

            if (produtos != null && !produtos.isEmpty()) {
                for (Produto produto : produtos) {
        %>

        <article class="product-card">

            <div class="product-image">
                <% if (produto.getImagem() != null &&
                       !produto.getImagem().trim().isEmpty()) { %>

                    <img
                        src="${pageContext.request.contextPath}/<%= produto.getImagem() %>"
                        alt="Imagem do produto"
                    >

                <% } else { %>

                    <span class="product-placeholder">♫</span>

                <% } %>
            </div>

            <div class="product-info">

                <span class="product-code">
                    <%= produto.getCodigo() %>
                </span>

                <h2><%= produto.getEdicao() %></h2>

                <p class="product-edition">
                    Vinil: <%= produto.getCorVinil() %>
                </p>

                <div class="product-price">
                    R$ <%= produto.getPreco() %>
                </div>

                <p class="product-stock">
                    <% if (produto.getEstoque() > 0) { %>
                        <%= produto.getEstoque() %> unidades disponíveis
                    <% } else { %>
                        Produto indisponível
                    <% } %>
                </p>

                <% if (produto.getEstoque() > 0) { %>

                    <form action="${pageContext.request.contextPath}/item-carrinho"
                          method="POST">

                        <input type="hidden" name="acao" value="adicionar">
                        <input type="hidden" name="idProduto"
                               value="<%= produto.getIdProduto() %>">
                        <input type="hidden" name="quantidade" value="1">

                        <button type="submit" class="button button-primary">
                            Adicionar ao carrinho
                        </button>

                    </form>

                <% } else { %>

                    <button class="button button-outline" disabled>
                        Esgotado
                    </button>

                <% } %>

            </div>

        </article>

        <%
                }
            } else {
        %>

        <div class="empty-products">
            <h2>Nenhum disco encontrado.</h2>
            <p>Nossa coleção ainda não possui produtos cadastrados.</p>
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
