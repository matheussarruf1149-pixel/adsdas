package servlet;

import connection.Conexao;
import dao.ArtistaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "ArtistaServlet", urlPatterns = {"/artistas"})
public class ArtistaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conexao = Conexao.conectar()) {

            ArtistaDAO artistaDAO = new ArtistaDAO(conexao);

            request.setAttribute("artistas", artistaDAO.listarAtivos());

            request.getRequestDispatcher("/artistas.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao carregar os artistas.", e
            );
        }
    }
}