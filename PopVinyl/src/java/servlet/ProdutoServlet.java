
package servlet;

import dao.ProdutoDAO;
import connection.Conexao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "ProdutoServlet", urlPatterns = {"/produtos"})
public class ProdutoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conexao = Conexao.conectar()) {

            ProdutoDAO produtoDAO = new ProdutoDAO(conexao);

            request.setAttribute("produtos", produtoDAO.listarAtivos());

            request.getRequestDispatcher("/produtos.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao carregar o catálogo de produtos.", e
            );
        }
    }
}
