package servlet;

import connection.Conexao;
import dao.AlbumDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "AlbumServlet", urlPatterns = {"/albuns"})
public class AlbumServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conexao = Conexao.conectar()) {

            AlbumDAO albumDAO = new AlbumDAO(conexao);

            request.setAttribute("albuns", albumDAO.listarTodos());

            request.getRequestDispatcher("/albuns.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao carregar os álbuns.", e
            );
        }
    }
}