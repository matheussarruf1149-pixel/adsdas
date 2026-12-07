
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Entrar | POP VINYL</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .auth-page {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .auth-card {
            background: white;
            width: 100%;
            max-width: 430px;
            padding: 45px;
            border: 1px solid var(--border);
            border-radius: 8px;
        }

        .auth-logo {
            text-align: center;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 35px;
        }

        .auth-logo span {
            color: var(--primary);
        }

        .auth-card h1 {
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            text-align: center;
        }

        .auth-description {
            color: var(--muted);
            text-align: center;
            font-size: 13px;
            margin: 12px 0 30px;
        }

        .auth-form label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .auth-form input {
            width: 100%;
            padding: 14px;
            border: 1px solid var(--border);
            border-radius: 5px;
            margin-bottom: 20px;
            font: inherit;
            outline: none;
        }

        .auth-form input:focus {
            border-color: var(--primary);
        }

        .auth-form button {
            width: 100%;
        }

        .auth-footer {
            text-align: center;
            margin-top: 25px;
            font-size: 13px;
            color: var(--muted);
        }

        .auth-footer a {
            color: var(--primary);
            font-weight: 700;
        }

        .auth-message {
            padding: 12px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: 13px;
            text-align: center;
        }

        .auth-error {
            background: #fff0ed;
            color: #bd3825;
        }

        .auth-success {
            background: #eaf8ed;
            color: #26733a;
        }

        @media (max-width: 480px) {
            .auth-card {
                padding: 30px 22px;
            }
        }
    </style>
</head>
<body>

<div class="auth-page">
    <main class="auth-card">

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="auth-logo">
            POP <span>VINYL</span>
        </a>

        <h1>Bem-vindo de volta</h1>
        <p class="auth-description">
            Entre na sua conta e continue explorando nossa coleção.
        </p>

        <% if ("erro".equals(request.getParameter("erro"))) { %>
            <div class="auth-message auth-error">
                E-mail ou senha inválidos.
            </div>
        <% } %>

        <% if ("sucesso".equals(request.getParameter("cadastro"))) { %>
            <div class="auth-message auth-success">
                Cadastro realizado! Faça login para continuar.
            </div>
        <% } %>

        <form class="auth-form"
              action="${pageContext.request.contextPath}/login"
              method="POST">

            <label for="email">E-mail</label>
            <input
                type="email"
                id="email"
                name="email"
                placeholder="seu@email.com"
                required
            >

            <label for="senha">Senha</label>
            <input
                type="password"
                id="senha"
                name="senha"
                placeholder="Digite sua senha"
                required
            >

            <button type="submit" class="button button-primary">
                Entrar na minha conta
            </button>

        </form>

        <div class="auth-footer">
            Ainda não tem uma conta?
            <a href="${pageContext.request.contextPath}/cadastro.jsp">
                Cadastre-se
            </a>
        </div>

    </main>
</div>

</body>
</html>
