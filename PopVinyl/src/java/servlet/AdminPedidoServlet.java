
package servlet;

import connection.Conexao;
import dao.PedidoDAO;
import model.Pedido;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/pedidos")
public class AdminPedidoServlet extends HttpServlet {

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

            PedidoDAO pedidoDAO = new PedidoDAO(conexao);

            List<Pedido> pedidos = pedidoDAO.listarTodos();

            request.setAttribute("pedidos", pedidos);

            request.getRequestDispatcher("/admin/pedidos.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Erro ao carregar os pedidos.", e);
        }
    }
}
