
package servlet;

import connection.Conexao;
import dao.AlbumDAO;
import dao.ArtistaDAO;
import model.Album;
import model.Artista;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.UUID;

@WebServlet("/admin/albuns")
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 6 * 1024 * 1024
)
public class AdminAlbumServlet extends HttpServlet {

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession sessao = request.getSession(false);

        return sessao != null
                && sessao.getAttribute("idUsuario") != null
                && "ADMIN".equals(sessao.getAttribute("tipoUsuario"));
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try (Connection conexao = Conexao.conectar()) {

            AlbumDAO albumDAO = new AlbumDAO(conexao);
            ArtistaDAO artistaDAO = new ArtistaDAO(conexao);

            List<Album> albuns = albumDAO.listarTodos();
            List<Artista> artistas = artistaDAO.listarAtivos();

            request.setAttribute("albuns", albuns);
            request.setAttribute("artistas", artistas);

            request.getRequestDispatcher("/admin/albuns.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao carregar os álbuns e artistas.", e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String acao = request.getParameter("acao");

        if (!"cadastrar".equals(acao)) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Ação inválida."
            );
            return;
        }

        try {
            String titulo = request.getParameter("titulo");
            String genero = request.getParameter("genero");
            String descricao = request.getParameter("descricao");

            int idArtista = Integer.parseInt(
                    request.getParameter("idArtista")
            );

            int anoLancamento = Integer.parseInt(
                    request.getParameter("anoLancamento")
            );

            if (idArtista <= 0 || anoLancamento <= 0) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Verifique os valores informados."
                );
                return;
            }

            if (titulo == null || titulo.trim().isEmpty()
                    || genero == null || genero.trim().isEmpty()) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Preencha os campos obrigatórios."
                );
                return;
            }

            String caminhoCapa = salvarImagem(request);

            Album album = new Album();

            album.setIdArtista(idArtista);
            album.setTitulo(titulo.trim());
            album.setAnoLancamento(anoLancamento);
            album.setGenero(genero.trim());
            album.setDescricao(
                    descricao == null || descricao.trim().isEmpty()
                    ? null : descricao.trim()
            );
            album.setCapa(caminhoCapa);

            try (Connection conexao = Conexao.conectar()) {

                AlbumDAO albumDAO = new AlbumDAO(conexao);

                boolean cadastrado = albumDAO.cadastrar(album);

                if (cadastrado) {
                    response.sendRedirect(
                            request.getContextPath() + "/admin/albuns?sucesso"
                    );
                } else {
                    response.sendRedirect(
                            request.getContextPath() + "/admin/albuns?erro"
                    );
                }
            }

        } catch (NumberFormatException e) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Os campos numéricos possuem valores inválidos."
            );

        } catch (SQLException e) {
            throw new ServletException("Erro ao cadastrar o álbum.", e);
        }
    }

    private String salvarImagem(HttpServletRequest request)
            throws IOException, ServletException {

        Part arquivo = request.getPart("capa");

        if (arquivo == null || arquivo.getSize() == 0) {
            return null;
        }

        String tipo = arquivo.getContentType();

        if (tipo == null || !tipo.startsWith("image/")) {
            throw new ServletException(
                    "O arquivo enviado não é uma imagem."
            );
        }

        String nomeOriginal = arquivo.getSubmittedFileName();

        if (nomeOriginal == null || !nomeOriginal.contains(".")) {
            throw new ServletException("Arquivo de imagem inválido.");
        }

        String extensao = nomeOriginal.substring(
                nomeOriginal.lastIndexOf(".")
        ).toLowerCase();

        if (!extensao.matches("\\.(jpg|jpeg|png|webp|gif)")) {
            throw new ServletException(
                    "Formato inválido. Utilize JPG, JPEG, PNG, WEBP ou GIF."
            );
        }

        String nomeArquivo = UUID.randomUUID().toString() + extensao;

        String diretorio = getServletContext().getRealPath("/uploads");

        if (diretorio == null) {
            throw new ServletException(
                    "Não foi possível localizar a pasta de uploads."
            );
        }

        Path pasta = Paths.get(diretorio);
        Files.createDirectories(pasta);

        Path destino = pasta.resolve(nomeArquivo);

        try (InputStream entrada = arquivo.getInputStream()) {
            Files.copy(
                    entrada,
                    destino,
                    StandardCopyOption.REPLACE_EXISTING
            );
        }

        return "uploads/" + nomeArquivo;
    }
}
