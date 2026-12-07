
package servlet;

import connection.Conexao;
import dao.ArtistaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;
import model.Artista;
import java.sql.Connection;

@WebServlet("/admin/artistas")
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 6 * 1024 * 1024
)
public class AdminArtistaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sessao = request.getSession(false);

        if (sessao == null || !"ADMIN".equals(sessao.getAttribute("tipoUsuario"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try (Connection conexao = Conexao.conectar()) {
            ArtistaDAO dao = new ArtistaDAO(conexao);

            request.setAttribute("artistas", dao.listarAtivos());

            request.getRequestDispatcher("/admin/artistas.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Erro ao carregar artistas.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession sessao = request.getSession(false);

        if (sessao == null || !"ADMIN".equals(sessao.getAttribute("tipoUsuario"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            String nome = request.getParameter("nomeArtistico");
            String nacionalidade = request.getParameter("nacionalidade");
            String biografia = request.getParameter("biografia");

            if (nome == null || nome.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/admin/artistas?erro");
                return;
            }

            String imagem = salvarImagem(request.getPart("imagem"));

            Artista artista = new Artista();
            artista.setNomeArtistico(nome.trim());
            artista.setNacionalidade(nacionalidade);
            artista.setBiografia(biografia);
            artista.setImagem(imagem);
            artista.setAtivo(true);

            try (Connection conexao = Conexao.conectar()) {
                ArtistaDAO dao = new ArtistaDAO(conexao);

                if (dao.cadastrar(artista)) {
                    response.sendRedirect(request.getContextPath() + "/admin/artistas?sucesso");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/artistas?erro");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/artistas?erro");
        }
    }

    private String salvarImagem(Part arquivo) throws IOException, ServletException {

        if (arquivo == null || arquivo.getSize() == 0) {
            return null;
        }

        String tipo = arquivo.getContentType();

        if (tipo == null || !tipo.startsWith("image/")) {
            throw new ServletException("Arquivo inválido.");
        }

        String nomeOriginal = Paths.get(arquivo.getSubmittedFileName())
                .getFileName().toString();

        String extensao = "";

        int ponto = nomeOriginal.lastIndexOf(".");
        if (ponto >= 0) {
            extensao = nomeOriginal.substring(ponto).toLowerCase();
        }

        if (!extensao.matches("\\.(jpg|jpeg|png|webp|gif)")) {
            throw new ServletException("Formato de imagem não permitido.");
        }

        Path pasta = Paths.get(getServletContext().getRealPath("/uploads"));

        Files.createDirectories(pasta);

        String nomeArquivo = UUID.randomUUID() + extensao;

        try (InputStream entrada = arquivo.getInputStream()) {
            Files.copy(entrada, pasta.resolve(nomeArquivo));
        }

        return "uploads/" + nomeArquivo;
    }
}
