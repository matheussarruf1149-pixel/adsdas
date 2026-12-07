
<%@page import="java.util.List"%>
<%@page import="model.Album"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Álbuns | POP VINYL</title>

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

        .album-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 28px;
            padding-bottom: 80px;
        }

        .album-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            overflow: hidden;
            transition: .2s;
        }

        .album-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0,0,0,.07);
        }

        .album-cover {
            height: 270px;
            background: #f0ede7;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .album-cover img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .album-placeholder {
            font-size: 75px;
            color: var(--primary);
        }

        .album-info {
            padding: 23px;
        }

        .album-year {
            color: var(--primary);
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .album-info h2 {
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            margin: 10px 0;
        }

        .album-genre {
            display: inline-block;
            background: #f4f1ec;
            padding: 7px 11px;
            border-radius: 4px;
            font-size: 11px;
            color: var(--muted);
            margin-bottom: 12px;
        }

        .album-description {
            color: var(--muted);
            font-size: 13px;
            line-height: 1.7;
            white-space: pre-line;
        }

        .empty-albums {
            grid-column: 1 / -1;
            text-align: center;
            padding: 70px 20px;
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
        }

        .empty-albums h2 {
            font-family: 'Playfair Display', serif;
            margin-bottom: 12px;
        }

        .empty-albums p {
            color: var(--muted);
        }

        @media (max-width: 850px) {
            .album-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 550px) {
            .album-grid {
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
        <span class="eyebrow">NOSSA DISCOTECA</span>
        <h1>Álbuns inesquecíveis.</h1>
        <p>Explore os lançamentos e clássicos disponíveis em nossa coleção.</p>
    </section>

    <section class="album-grid">

        <%
            List<Album> albuns =
                (List<Album>) request.getAttribute("albuns");

            if (albuns != null && !albuns.isEmpty()) {
                for (Album album : albuns) {
        %>

        <article class="album-card">

            <div class="album-cover">

                <% if (album.getCapa() != null &&
                       !album.getCapa().trim().isEmpty()) { %>

                    <img
                        src="${pageContext.request.contextPath}/<%= album.getCapa() %>"
                        alt="Capa do álbum <%= album.getTitulo() %>"
                    >

                <% } else { %>

                    <span class="album-placeholder">♫</span>

                <% } %>

            </div>

            <div class="album-info">

                <span class="album-year">
                    <%= album.getAnoLancamento() %>
                </span>

                <h2><%= album.getTitulo() %></h2>

                <span class="album-genre">
                    <%= album.getGenero() != null
                        ? album.getGenero()
                        : "Gênero não informado" %>
                </span>

                <p class="album-description">
                    <%= album.getDescricao() != null &&
                        !album.getDescricao().trim().isEmpty()
                        ? album.getDescricao()
                        : "Um álbum disponível em nossa coleção." %>
                </p>

            </div>

        </article>

        <%
                }
            } else {
        %>

        <div class="empty-albums">
            <h2>Nenhum álbum encontrado.</h2>
            <p>Nossa coleção ainda não possui álbuns cadastrados.</p>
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
