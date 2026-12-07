
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page import="model.Album"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<%
    if (session.getAttribute("idUsuario") == null ||
        !"ADMIN".equals(session.getAttribute("tipoUsuario"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Produto> produtos =
            (List<Produto>) request.getAttribute("produtos");

    List<Album> albuns =
            (List<Album>) request.getAttribute("albuns");

    String contexto = request.getContextPath();

    NumberFormat moeda = NumberFormat.getCurrencyInstance(
        new Locale("pt", "BR")
    );
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Produtos | POP VINYL</title>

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
        .field select {
            width: 100%;
            min-height: 43px;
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

        .field input:focus,
        .field select:focus {
            border-color: #0071e3;
            box-shadow: 0 0 0 3px rgba(0, 113, 227, .12);
        }

        .field input::placeholder {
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

        .submit,
        .secondary-button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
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

        .submit:hover,
        .secondary-button:hover {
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
            min-width: 750px;
            border-collapse: collapse;
        }

        th {
            padding: 13px 12px;
            color: #86868b;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: .6px;
            text-align: left;
            white-space: nowrap;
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

        .product-image {
            display: block;
            width: 53px;
            height: 53px;
            object-fit: cover;
            border-radius: 7px;
            background: #eeeef0;
        }

        .product-code {
            color: #86868b;
            font-size: 11px;
        }

        .product-edition {
            color: #1d1d1f;
            font-weight: 600;
        }

        .product-price {
            color: #1d1d1f;
            font-weight: 600;
            white-space: nowrap;
            font-variant-numeric: tabular-nums;
        }

        .stock {
            display: inline-block;
            padding: 5px 9px;
            border-radius: 20px;
            background: rgba(52, 199, 89, .10);
            color: #347c48;
            font-size: 10px;
            font-weight: 600;
            white-space: nowrap;
        }

        .stock.low {
            background: rgba(255, 159, 10, .12);
            color: #946000;
        }

        .stock.empty {
            background: rgba(255, 59, 48, .09);
            color: #b42318;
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

        .empty-message {
            padding: 25px 0;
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

    <a class="back" href="<%= contexto %>/admin/dashboard.jsp">
        ← Voltar ao painel
    </a>
</header>

<main class="admin-container">

    <section class="page-heading">
        <div class="eyebrow">GERENCIAMENTO DA LOJA</div>
        <h1>Produtos</h1>
        <p>Cadastre e organize os discos disponíveis na POP VINYL.</p>
    </section>

    <% if (request.getParameter("sucesso") != null) { %>
        <div class="message success">
            Produto cadastrado com sucesso!
        </div>
    <% } %>

    <% if (request.getParameter("erro") != null) { %>
        <div class="message error">
            Não foi possível cadastrar o produto.
        </div>
    <% } %>

    <section class="panel">

        <div class="panel-heading">
            <h2>Novo produto</h2>
            <p>Preencha as informações para adicionar um disco ao catálogo.</p>
        </div>

        <% if (albuns != null && !albuns.isEmpty()) { %>

            <form action="<%= contexto %>/admin/produtos"
                  method="post"
                  enctype="multipart/form-data">

                <input type="hidden" name="acao" value="cadastrar">

                <div class="form-grid">

                    <div class="field full">
                        <label>Álbum relacionado</label>

                        <select name="idAlbum" required>
                            <option value="">Selecione um álbum</option>

                            <% for (Album album : albuns) { %>
                                <option value="<%= album.getIdAlbum() %>">
                                    <%= album.getTitulo() %>
                                </option>
                            <% } %>
                        </select>
                    </div>

                    <div class="field">
                        <label>Código do produto</label>
                        <input type="text"
                               name="codigo"
                               maxlength="50"
                               placeholder="Ex: PV-001"
                               required>
                    </div>

                    <div class="field">
                        <label>Edição</label>
                        <input type="text"
                               name="edicao"
                               maxlength="100"
                               placeholder="Ex: Edição limitada"
                               required>
                    </div>

                    <div class="field">
                        <label>Cor do vinil</label>
                        <input type="text"
                               name="corVinil"
                               maxlength="50"
                               placeholder="Ex: Rosa translúcido"
                               required>
                    </div>

                    <div class="field">
                        <label>Preço (R$)</label>
                        <input type="number"
                               name="preco"
                               min="0.01"
                               step="0.01"
                               placeholder="0,00"
                               required>
                    </div>

                    <div class="field">
                        <label>Estoque</label>
                        <input type="number"
                               name="estoque"
                               min="0"
                               placeholder="Quantidade disponível"
                               required>
                    </div>

                    <div class="field full">
                        <label>Imagem do produto</label>
                        <input type="file"
                               name="imagem"
                               accept="image/jpeg,image/png,image/webp,image/gif">

                        <span class="file-info">
                            JPG, PNG, WEBP ou GIF. Tamanho máximo: 5 MB.
                        </span>
                    </div>

                </div>

                <button type="submit" class="submit">
                    Cadastrar produto
                </button>

            </form>

        <% } else { %>

            <p class="empty-message">
                Nenhum álbum cadastrado. É necessário cadastrar um álbum
                antes de adicionar um produto.
            </p>

            <a class="secondary-button"
               href="<%= contexto %>/admin/albuns">
                Cadastrar álbum
            </a>

        <% } %>

    </section>

    <section class="panel">

        <div class="panel-heading">
            <h2>Produtos cadastrados</h2>
            <p>Lista de discos registrados na plataforma.</p>
        </div>

        <% if (produtos != null && !produtos.isEmpty()) { %>

            <div class="table-wrap">

                <table>
                    <thead>
                        <tr>
                            <th>IMAGEM</th>
                            <th>CÓDIGO</th>
                            <th>EDIÇÃO</th>
                            <th>COR</th>
                            <th>PREÇO</th>
                            <th>ESTOQUE</th>
                            <th>STATUS</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% for (Produto produto : produtos) { %>

                            <tr>

                                <td>
                                    <% if (produto.getImagem() != null &&
                                           !produto.getImagem().isEmpty()) { %>

                                        <img
                                            class="product-image"
                                            src="<%= contexto %>/<%= produto.getImagem() %>"
                                            alt="Imagem do produto">

                                    <% } else { %>
                                        —
                                    <% } %>
                                </td>

                                <td class="product-code">
                                    <%= produto.getCodigo() %>
                                </td>

                                <td class="product-edition">
                                    <%= produto.getEdicao() %>
                                </td>

                                <td><%= produto.getCorVinil() %></td>

                                <td class="product-price">
                                    <%= moeda.format(produto.getPreco()) %>
                                </td>

                                <td>
                                    <% if (produto.getEstoque() == 0) { %>
                                        <span class="stock empty">Sem estoque</span>
                                    <% } else if (produto.getEstoque() <= 5) { %>
                                        <span class="stock low">
                                            <%= produto.getEstoque() %> unidades
                                        </span>
                                    <% } else { %>
                                        <span class="stock">
                                            <%= produto.getEstoque() %> unidades
                                        </span>
                                    <% } %>
                                </td>

                                <td>
                                    <% if (produto.isAtivo()) { %>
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

            <p class="empty-message">
                Nenhum produto cadastrado ainda.
            </p>

        <% } %>

    </section>

</main>

</body>
</html>
