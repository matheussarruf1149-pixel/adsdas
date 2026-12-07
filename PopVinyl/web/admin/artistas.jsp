
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Artista" %>

<%
    if (session.getAttribute("idUsuario") == null ||
        !"ADMIN".equals(session.getAttribute("tipoUsuario"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Artista> artistas = (List<Artista>) request.getAttribute("artistas");
    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Artistas | POP VINYL</title>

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

        /* PAINÉIS */

        .panel {
            margin-bottom: 22px;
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

        /* FORMULÁRIO */

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 21px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 9px;
        }

        .field label {
            color: #424245;
            font-size: 12px;
            font-weight: 600;
        }

        .field input,
        .field textarea {
            width: 100%;
            padding: 12px 14px;

            color: #1d1d1f;
            background: rgba(255, 255, 255, .8);

            border: 1px solid rgba(0, 0, 0, .11);
            border-radius: 9px;

            font-family: inherit;
            font-size: 13px;

            outline: none;
            transition: border-color .2s, box-shadow .2s;
        }

        .field input {
            min-height: 43px;
        }

        .field textarea {
            min-height: 125px;
            resize: vertical;
            line-height: 1.5;
        }

        .field input:focus,
        .field textarea:focus {
            border-color: #0071e3;
            box-shadow: 0 0 0 3px rgba(0, 113, 227, .12);
        }

        .field input::placeholder,
        .field textarea::placeholder {
            color: #a1a1a6;
        }

        .full {
            grid-column: 1 / -1;
        }

        input[type="file"] {
            padding: 9px;
            background: rgba(255, 255, 255, .5);
        }

        input[type="file"]::file-selector-button {
            margin-right: 12px;
            padding: 7px 12px;
            background: #f0f0f2;
            color: #1d1d1f;
            border: 0;
            border-radius: 6px;
            font-family: inherit;
            font-size: 11px;
            cursor: pointer;
        }

        .file-info {
            color: #86868b;
            font-size: 11px;
        }

        /* BOTÃO */

        .submit {
            min-height: 42px;
            margin-top: 23px;
            padding: 0 20px;

            color: #fff;
            background: #1d1d1f;
            border: 0;
            border-radius: 22px;

            font-family: inherit;
            font-size: 12px;
            font-weight: 600;

            cursor: pointer;
            transition: background .2s, transform .2s;
        }

        .submit:hover {
            background: #38383a;
            transform: translateY(-1px);
        }

        /* MENSAGENS */

        .message {
            margin-bottom: 20px;
            padding: 13px 16px;
            border-radius: 9px;
            font-size: 12px;
        }

        .success {
            color: #246b38;
            background: rgba(52, 199, 89, .10);
            border: 1px solid rgba(52, 199, 89, .18);
        }

        .error {
            color: #b42318;
            background: rgba(255, 59, 48, .08);
            border: 1px solid rgba(255, 59, 48, .15);
        }

        /* TABELA */

        .table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            min-width: 650px;
            border-collapse: collapse;
        }

        th {
            padding: 13px 12px;
            color: #86868b;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: .6px;
            text-align: left;
            border-bottom: 1px solid rgba(0, 0, 0, .09);
        }

        td {
            padding: 14px 12px;
            color: #424245;
            font-size: 12px;
            border-bottom: 1px solid rgba(0, 0, 0, .055);
        }

        tbody tr:last-child td {
            border-bottom: 0;
        }

        tbody tr:hover {
            background: rgba(0, 0, 0, .018);
        }

        .artista-imagem {
            display: block;
            width: 52px;
            height: 52px;
            object-fit: cover;
            border-radius: 9px;
            background: #eeeef0;
        }

        .artista-nome {
            color: #1d1d1f;
            font-weight: 600;
        }

        .status {
            display: inline-block;
            padding: 5px 9px;
            border-radius: 20px;
            background: rgba(52, 199, 89, .10);
            color: #347c48;
            font-size: 10px;
            font-weight: 600;
        }

        .status.inativo {
            background: rgba(0, 0, 0, .06);
            color: #86868b;
        }

        .empty {
            padding: 20px 0;
            color: #86868b;
            font-size: 13px;
        }

        /* RESPONSIVO */

        @media (max-width: 650px) {
            .header {
                padding: 0 20px;
                min-height: 56px;
            }

            .admin-container {
                padding: 38px 18px 55px;
            }

            .panel {
                padding: 21px 17px;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 17px;
            }

            .full {
                grid-column: auto;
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

    <a class="back"
       href="<%= contexto %>/admin/dashboard.jsp">
        ← Voltar ao painel
    </a>
</header>

<main class="admin-container">

    <section class="page-heading">
        <div class="eyebrow">GERENCIAMENTO DA LOJA</div>
        <h1>Artistas</h1>
        <p>Cadastre e organize os artistas disponíveis na POP VINYL.</p>
    </section>

    <% if (request.getParameter("sucesso") != null) { %>
        <div class="message success">
            Artista cadastrado com sucesso!
        </div>
    <% } %>

    <% if (request.getParameter("erro") != null) { %>
        <div class="message error">
            Não foi possível cadastrar o artista. Verifique os dados e a imagem.
        </div>
    <% } %>

    <section class="panel">

        <div class="panel-heading">
            <h2>Novo artista</h2>
            <p>Preencha as informações para adicionar um artista ao catálogo.</p>
        </div>

        <form action="<%= contexto %>/admin/artistas"
              method="POST"
              enctype="multipart/form-data">

            <div class="form-grid">

                <div class="field">
                    <label>Nome artístico</label>
                    <input type="text"
                           name="nomeArtistico"
                           maxlength="150"
                           placeholder="Nome do artista"
                           required>
                </div>

                <div class="field">
                    <label>Nacionalidade</label>
                    <input type="text"
                           name="nacionalidade"
                           maxlength="100"
                           placeholder="Ex: Brasileira">
                </div>

                <div class="field full">
                    <label>Foto do artista</label>
                    <input type="file"
                           name="imagem"
                           accept="image/jpeg,image/png,image/webp,image/gif">

                    <span class="file-info">
                        JPG, PNG, WEBP ou GIF. Tamanho máximo: 5 MB.
                    </span>
                </div>

                <div class="field full">
                    <label>Biografia</label>
                    <textarea name="biografia"
                              placeholder="Escreva um pouco sobre o artista..."></textarea>
                </div>

            </div>

            <button type="submit" class="submit">
                Cadastrar artista
            </button>

        </form>

    </section>

    <section class="panel">

        <div class="panel-heading">
            <h2>Artistas cadastrados</h2>
            <p>Lista de artistas registrados na plataforma.</p>
        </div>

        <% if (artistas != null && !artistas.isEmpty()) { %>

            <div class="table-wrap">

                <table>
                    <thead>
                        <tr>
                            <th>FOTO</th>
                            <th>ID</th>
                            <th>NOME</th>
                            <th>NACIONALIDADE</th>
                            <th>STATUS</th>
                        </tr>
                    </thead>

                    <tbody>
                        <% for (Artista artista : artistas) { %>
                            <tr>

                                <td>
                                    <% if (artista.getImagem() != null &&
                                           !artista.getImagem().isEmpty()) { %>

                                        <img class="artista-imagem"
                                             src="<%= contexto %>/<%= artista.getImagem() %>"
                                             alt="Foto de <%= artista.getNomeArtistico() %>">

                                    <% } else { %>
                                        —
                                    <% } %>
                                </td>

                                <td><%= artista.getIdArtista() %></td>

                                <td class="artista-nome">
                                    <%= artista.getNomeArtistico() %>
                                </td>

                                <td><%= artista.getNacionalidade() != null
                                        ? artista.getNacionalidade() : "—" %></td>

                                <td>
                                    <% if (artista.isAtivo()) { %>
                                        <span class="status">Ativo</span>
                                    <% } else { %>
                                        <span class="status inativo">Inativo</span>
                                    <% } %>
                                </td>

                            </tr>
                        <% } %>
                    </tbody>
                </table>

            </div>

        <% } else { %>

            <p class="empty">Nenhum artista cadastrado ainda.</p>

        <% } %>

    </section>

</main>

</body>
</html>
