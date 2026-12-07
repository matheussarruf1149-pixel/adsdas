
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Criar conta | POP VINYL</title>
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
            max-width: 560px;
            padding: 45px;
            border: 1px solid var(--border);
            border-radius: 8px;
        }

        .auth-logo {
            display: block;
            text-align: center;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 30px;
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

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0 18px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .form-group input {
            width: 100%;
            padding: 13px;
            border: 1px solid var(--border);
            border-radius: 5px;
            font: inherit;
            outline: none;
        }

        .form-group input:focus {
            border-color: var(--primary);
        }

        .auth-form button {
            width: 100%;
            margin-top: 8px;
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

        .auth-error {
            background: #fff0ed;
            color: #bd3825;
            padding: 12px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: 13px;
            text-align: center;
        }

        @media (max-width: 520px) {
            .auth-card {
                padding: 30px 22px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full {
                grid-column: auto;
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

        <h1>Crie sua conta</h1>

        <p class="auth-description">
            Faça parte da nossa comunidade e descubra novos discos.
        </p>

        <% if ("erro".equals(request.getParameter("erro"))) { %>
            <div class="auth-error">
                Não foi possível realizar o cadastro. Verifique os dados e tente novamente.
            </div>
        <% } %>

        <form class="auth-form"
              action="${pageContext.request.contextPath}/cadastro"
              method="POST">

            <div class="form-grid">

                <div class="form-group full">
                    <label for="nome">Nome completo</label>
                    <input
                        type="text"
                        id="nome"
                        name="nome"
                        placeholder="Seu nome completo"
                        maxlength="150"
                        required
                    >
                </div>

                <div class="form-group full">
                    <label for="email">E-mail</label>
                    <input
                        type="email"
                        id="email"
                        name="email"
                        placeholder="seu@email.com"
                        maxlength="150"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="cpf">CPF</label>
                    <input
                        type="text"
                        id="cpf"
                        name="cpf"
                        placeholder="000.000.000-00"
                        maxlength="14"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="telefone">Telefone</label>
                    <input
                        type="tel"
                        id="telefone"
                        name="telefone"
                        placeholder="(00) 00000-0000"
                        maxlength="20"
                        required
                    >
                </div>

                <div class="form-group full">
                    <label for="endereco">Endereço</label>
                    <input
                        type="text"
                        id="endereco"
                        name="endereco"
                        placeholder="Rua, número e complemento"
                        maxlength="255"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="cidade">Cidade</label>
                    <input
                        type="text"
                        id="cidade"
                        name="cidade"
                        placeholder="Sua cidade"
                        maxlength="100"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="estado">Estado</label>
                    <input
                        type="text"
                        id="estado"
                        name="estado"
                        placeholder="PR"
                        maxlength="2"
                        required
                    >
                </div>

                <div class="form-group full">
                    <label for="cep">CEP</label>
                    <input
                        type="text"
                        id="cep"
                        name="cep"
                        placeholder="00000-000"
                        maxlength="9"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="senha">Senha</label>
                    <input
                        type="password"
                        id="senha"
                        name="senha"
                        placeholder="Crie uma senha"
                        minlength="8"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="confirmarSenha">Confirmar senha</label>
                    <input
                        type="password"
                        id="confirmarSenha"
                        name="confirmarSenha"
                        placeholder="Repita a senha"
                        minlength="8"
                        required
                    >
                </div>

            </div>

            <button type="submit" class="button button-primary">
                Criar minha conta
            </button>

        </form>

        <div class="auth-footer">
            Já possui uma conta?
            <a href="${pageContext.request.contextPath}/login.jsp">
                Faça login
            </a>
        </div>

    </main>
</div>

<script>
    document.querySelector(".auth-form").addEventListener("submit", function(event) {
        const senha = document.getElementById("senha").value;
        const confirmar = document.getElementById("confirmarSenha").value;

        if (senha !== confirmar) {
            event.preventDefault();
            alert("As senhas não são iguais!");
        }
    });
</script>

</body>
</html>
