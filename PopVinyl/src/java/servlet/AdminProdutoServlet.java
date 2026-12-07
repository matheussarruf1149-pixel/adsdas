
package servlet;

import connection.Conexao;
import dao.ProdutoDAO;
import dao.AlbumDAO;
import model.Produto;
import model.Album;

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
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.Connection;
import java.math.BigDecimal;
import java.util.UUID;

@WebServlet("/admin/produtos")
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 6 * 1024 * 1024
)
public class AdminProdutoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sessao = request.getSession(false);

        if (sessao == null ||
            !"ADMIN".equals(sessao.getAttribute("tipoUsuario"))) {

            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try (Connection conexao = Conexao.conectar()) {

            ProdutoDAO produtoDAO = new ProdutoDAO(conexao);
            AlbumDAO albumDAO = new AlbumDAO(conexao);

            request.setAttribute("produtos", produtoDAO.listarTodos());
            request.setAttribute("albuns", albumDAO.listarTodos());

            request.getRequestDispatcher("/admin/produtos.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Erro ao carregar produtos e álbuns.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession sessao = request.getSession(false);

        if (sessao == null ||
            !"ADMIN".equals(sessao.getAttribute("tipoUsuario"))) {

            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {

            int idAlbum = Integer.parseInt(request.getParameter("idAlbum"));

            String codigo = request.getParameter("codigo");
            String edicao = request.getParameter("edicao");
            String corVinil = request.getParameter("corVinil");

            BigDecimal preco = new BigDecimal(request.getParameter("preco"));
            int estoque = Integer.parseInt(request.getParameter("estoque"));

            String imagem = salvarImagem(request.getPart("imagem"));

            Produto produto = new Produto();

            produto.setIdAlbum(idAlbum);
            produto.setCodigo(codigo);
            produto.setEdicao(edicao);
            produto.setCorVinil(corVinil);
            produto.setPreco(preco);
            produto.setEstoque(estoque);
            produto.setImagem(imagem);
            produto.setAtivo(true);

            try (Connection conexao = Conexao.conectar()) {

                ProdutoDAO dao = new ProdutoDAO(conexao);

                if (dao.cadastrar(produto)) {
                    response.sendRedirect(
                        request.getContextPath() + "/admin/produtos?sucesso"
                    );
                } else {
                    response.sendRedirect(
                        request.getContextPath() + "/admin/produtos?erro"
                    );
                }
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() + "/admin/produtos?erro"
            );
        }
    }

    private String salvarImagem(Part arquivo)
            throws IOException, ServletException {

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

        Path pasta = Paths.get(
            getServletContext().getRealPath("/uploads")
        );

        Files.createDirectories(pasta);

        String nomeArquivo = UUID.randomUUID() + extensao;

        try (InputStream entrada = arquivo.getInputStream()) {
            Files.copy(entrada, pasta.resolve(nomeArquivo));
        }

        return "uploads/" + nomeArquivo;
    }
}
