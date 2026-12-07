package servlet;

import connection.Conexao;
import dao.PedidoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "PedidoServlet", urlPatterns = {"/pedidos"})
public class PedidoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sessao = request.getSession(false);

        if (sessao == null || sessao.getAttribute("idCliente") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int idCliente = (Integer) sessao.getAttribute("idCliente");

        try (Connection conexao = Conexao.conectar()) {

            PedidoDAO pedidoDAO = new PedidoDAO(conexao);

            request.setAttribute(
                    "pedidos",
                    pedidoDAO.listarPorCliente(idCliente)
            );

            request.getRequestDispatcher("/pedidos.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao carregar os pedidos.", e
            );
        }
    }
}