
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>POP VINYL - Loja de Discos</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<header class="header">
    <div class="container header-content">

        <a href="${pageContext.request.contextPath}/index.jsp" class="logo">
            POP<span>VINYL.</span>
        </a>

        <nav class="navigation">
            <a href="${pageContext.request.contextPath}/index.jsp">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Discos</a>
            <a href="${pageContext.request.contextPath}/artistas">Artistas</a>
            <a href="${pageContext.request.contextPath}/albuns">Álbuns</a>
        </nav>

        <div class="header-actions">

            <% if (session.getAttribute("idUsuario") != null) { %>

                <a href="${pageContext.request.contextPath}/pedidos"
                   class="header-link">Meus pedidos</a>

                <a href="${pageContext.request.contextPath}/carrinho"
                   class="cart-button">Carrinho</a>

                <a href="${pageContext.request.contextPath}/logout"
                   class="header-link">Sair</a>

            <% } else { %>

                <a href="${pageContext.request.contextPath}/login.jsp"
                   class="header-link">Entrar</a>

                <a href="${pageContext.request.contextPath}/cadastro.jsp"
                   class="button button-dark">Criar conta</a>

            <% } %>

        </div>

    </div>
</header>

<main>

    <section class="hero">
        <div class="container hero-content">

            <div class="hero-text">

                <span class="eyebrow">BEM-VINDO À POP VINYL</span>

                <h1>
                    Sua música favorita
                    <span>em vinil.</span>
                </h1>

                <p>
                    Encontre discos de diferentes artistas, confira
                    os álbuns disponíveis e escolha seus favoritos
                    para começar ou aumentar sua coleção.
                </p>

                <div class="hero-actions">

                    <a href="${pageContext.request.contextPath}/produtos"
                       class="button button-primary">
                        Ver discos
                    </a>

                    <a href="${pageContext.request.contextPath}/artistas"
                       class="button button-outline">
                        Ver artistas
                    </a>

                </div>

            </div>

            <div class="hero-visual">
                <div class="record record-one"></div>
                <div class="record record-two"></div>
                <div class="record record-three"></div>
            </div>

        </div>
    </section>

    <section class="features">
        <div class="container features-grid">

            <div class="feature">
                <span class="feature-number">01</span>
                <h3>Diversos artistas</h3>
                <p>Conheça os artistas presentes em nosso catálogo.</p>
            </div>

            <div class="feature">
                <span class="feature-number">02</span>
                <h3>Vários álbuns</h3>
                <p>Confira os álbuns e suas informações.</p>
            </div>

            <div class="feature">
                <span class="feature-number">03</span>
                <h3>Compre seus discos</h3>
                <p>Adicione produtos ao carrinho e faça seus pedidos.</p>
            </div>

        </div>
    </section>

    <section class="collection">
        <div class="container collection-content">

            <div>
                <span class="eyebrow">NOSSO CATÁLOGO</span>
                <h2>Encontre seu próximo disco.</h2>
                <p>
                    Acesse nossa loja para conferir os produtos
                    disponíveis e conhecer as edições de cada álbum.
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/produtos"
               class="button button-dark">
                Ver todos os discos
            </a>

        </div>
    </section>

</main>

<footer class="footer">
    <div class="container footer-content">

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="logo">
            POP<span>VINYL.</span>
        </a>

        <p>© 2026 POP VINYL. Todos os direitos reservados.</p>

    </div>
</footer>

</body>
</html>
