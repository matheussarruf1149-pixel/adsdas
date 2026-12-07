
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Album"%>
<%@page import="model.Artista"%>

<%
    if (session.getAttribute("idUsuario") == null ||
        !"ADMIN".equals(session.getAttribute("tipoUsuario"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Album> albuns =
            (List<Album>) request.getAttribute("albuns");

    List<Artista> artistas =
            (List<Artista>) request.getAttribute("artistas");

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Álbuns | POP VINYL</title>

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
        .field select,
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

        .field input,
        .field select {
            min-height: 43px;
        }

        .field textarea {
            min-height: 115px;
            resize: vertical;
            line-height: 1.5;
        }

        .field input:focus,
        .field select:focus,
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

        /* BOTÕES */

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

        .secondary-button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-top: 17px;
            padding: 10px 17px;

            background: #1d1d1f;
            color: white;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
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

        td img {
            display: block;
            width: 53px;
            height: 53px;
            object-fit: cover;
            border-radius: 7px;
            background: #eeeef0;
        }

        .album-title {
            color: #1d1d1f;
            font-weight: 600;
        }

        .empty {
            padding: 20px 0;
            color: #86868b;
            font-size: 13px;
            line-height: 1.6;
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
        <h1>Álbuns</h1>
        <p>Cadastre e organize os álbuns disponíveis na POP VINYL.</p>
    </section>

    <% if (request.getParameter("sucesso") != null) { %>
        <div class="message success">
            Álbum cadastrado com sucesso!
        </div>
    <% } %>

    <% if (request.getParameter("erro") != null) { %>
        <div class="message error">
            Não foi possível cadastrar o álbum.
        </div>
    <% } %>

    <section class="panel">

        <div class="panel-heading">
            <h2>Novo álbum</h2>
            <p>Preencha as informações para adicionar um álbum ao catálogo.</p>
        </div>

        <% if (artistas != null && !artistas.isEmpty()) { %>

            <form action="<%= contexto %>/admin/albuns"
                  method="post"
                  enctype="multipart/form-data">

                <input type="hidden" name="acao" value="cadastrar">

                <div class="form-grid">

                    <div class="field full">
                        <label>Artista</label>

                        <select name="idArtista" required>
                            <option value="">Selecione um artista</option>

                            <% for (Artista artista : artistas) { %>
                                <option value="<%= artista.getIdArtista() %>">
                                    <%= artista.getNomeArtistico() %>
                                </option>
                            <% } %>
                        </select>
                    </div>

                    <div class="field">
                        <label>Título do álbum</label>
                        <input type="text"
                               name="titulo"
                               maxlength="150"
                               placeholder="Nome do álbum"
                               required>
                    </div>

                    <div class="field">
                        <label>Ano de lançamento</label>
                        <input type="number"
                               name="anoLancamento"
                               min="1900"
                               max="2100"
                               placeholder="Ex: 2024"
                               required>
                    </div>

                    <div class="field full">
                        <label>Gênero musical</label>
                        <input type="text"
                               name="genero"
                               maxlength="100"
                               placeholder="Ex: Pop, Synth-pop, Dance-pop"
                               required>
                    </div>

                    <div class="field full">
                        <label>Descrição</label>
                        <textarea name="descricao"
                                  placeholder="Informações sobre o álbum..."></textarea>
                    </div>

                    <div class="field full">
                        <label>Capa do álbum</label>
                        <input type="file"
                               name="capa"
                               accept="image/jpeg,image/png,image/webp,image/gif">

                        <span class="file-info">
                            JPG, PNG, WEBP ou GIF. Tamanho máximo: 5 MB.
                        </span>
                    </div>

                </div>

                <button type="submit" class="submit">
                    Cadastrar álbum
                </button>

            </form>

        <% } else { %>

            <p class="empty">
                Nenhum artista cadastrado. É necessário cadastrar um artista
                antes de adicionar um álbum.
            </p>

            <a class="secondary-button"
               href="<%= contexto %>/admin/artistas">
                Cadastrar artista
            </a>

        <% } %>

    </section>

    <section class="panel">

        <div class="panel-heading">
            <h2>Álbuns cadastrados</h2>
            <p>Lista de álbuns registrados na plataforma.</p>
        </div>

        <% if (albuns != null && !albuns.isEmpty()) { %>

            <div class="table-wrap">

                <table>
                    <thead>
                        <tr>
                            <th>CAPA</th>
                            <th>TÍTULO</th>
                            <th>ID DO ARTISTA</th>
                            <th>ANO</th>
                            <th>GÊNERO</th>
                        </tr>
                    </thead>

                    <tbody>
                        <% for (Album album : albuns) { %>
                            <tr>
                                <td>
                                    <% if (album.getCapa() != null &&
                                           !album.getCapa().isEmpty()) { %>

                                        <img
                                            src="<%= contexto %>/<%= album.getCapa() %>"
                                            alt="Capa do álbum">

                                    <% } else { %>
                                        —
                                    <% } %>
                                </td>

                                <td class="album-title">
                                    <%= album.getTitulo() %>
                                </td>

                                <td><%= album.getIdArtista() %></td>
                                <td><%= album.getAnoLancamento() %></td>
                                <td><%= album.getGenero() %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>

            </div>

        <% } else { %>

            <p class="empty">Nenhum álbum cadastrado ainda.</p>

        <% } %>

    </section>

</main>

</body>
</html>
