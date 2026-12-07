
<%@page import="java.util.List"%>
<%@page import="model.Artista"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Artistas | POP VINYL</title>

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

        .artist-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 28px;
            padding-bottom: 80px;
        }

        .artist-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
            overflow: hidden;
            transition: .2s;
        }

        .artist-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0,0,0,.07);
        }

        .artist-image {
            height: 270px;
            background: #f0ede7;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .artist-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .artist-placeholder {
            font-size: 75px;
            color: var(--primary);
        }

        .artist-info {
            padding: 23px;
        }

        .artist-info h2 {
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            margin-bottom: 8px;
        }

        .artist-nationality {
            color: var(--primary);
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .artist-biography {
            color: var(--muted);
            font-size: 13px;
            line-height: 1.7;
            margin-top: 15px;
            white-space: pre-line;
        }

        .empty-artists {
            grid-column: 1 / -1;
            text-align: center;
            padding: 70px 20px;
            background: white;
            border: 1px solid var(--border);
            border-radius: 7px;
        }

        .empty-artists h2 {
            font-family: 'Playfair Display', serif;
            margin-bottom: 12px;
        }

        .empty-artists p {
            color: var(--muted);
        }

        @media (max-width: 850px) {
            .artist-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 550px) {
            .artist-grid {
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
        <span class="eyebrow">CONHEÇA OS ARTISTAS</span>
        <h1>Grandes nomes da música.</h1>
        <p>Explore os artistas que fazem parte da nossa coleção.</p>
    </section>

    <section class="artist-grid">

        <%
            List<Artista> artistas =
                (List<Artista>) request.getAttribute("artistas");

            if (artistas != null && !artistas.isEmpty()) {
                for (Artista artista : artistas) {
        %>

        <article class="artist-card">

            <div class="artist-image">

                <% if (artista.getImagem() != null &&
                       !artista.getImagem().trim().isEmpty()) { %>

                    <img
                        src="${pageContext.request.contextPath}/<%= artista.getImagem() %>"
                        alt="<%= artista.getNomeArtistico() %>"
                    >

                <% } else { %>

                    <span class="artist-placeholder">♫</span>

                <% } %>

            </div>

            <div class="artist-info">

                <span class="artist-nationality">
                    <%= artista.getNacionalidade() != null
                        ? artista.getNacionalidade()
                        : "Artista" %>
                </span>

                <h2><%= artista.getNomeArtistico() %></h2>

                <p class="artist-biography">
                    <%= artista.getBiografia() != null &&
                        !artista.getBiografia().trim().isEmpty()
                        ? artista.getBiografia()
                        : "Conheça os álbuns e discos deste artista em nossa coleção." %>
                </p>

            </div>

        </article>

        <%
                }
            } else {
        %>

        <div class="empty-artists">
            <h2>Nenhum artista encontrado.</h2>
            <p>Nossa coleção ainda não possui artistas cadastrados.</p>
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
