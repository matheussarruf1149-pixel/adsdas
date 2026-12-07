
package servlet;

import connection.Conexao;
import dao.PedidoDAO;
import dao.PagamentoDAO;
import model.Pedido;
import model.Pagamento;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "PagamentoServlet", urlPatterns = {"/pagamento"})
public class PagamentoServlet extends HttpServlet {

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

        try {
            int idPedido = Integer.parseInt(
                    request.getParameter("idPedido")
            );

            try (Connection conexao = Conexao.conectar()) {

                PedidoDAO pedidoDAO = new PedidoDAO(conexao);
                PagamentoDAO pagamentoDAO = new PagamentoDAO(conexao);

                Pedido pedido = pedidoDAO.buscarPorId(idPedido);

                if (pedido == null || pedido.getIdCliente() != idCliente) {
                    response.sendError(404, "Pedido não encontrado.");
                    return;
                }

                Pagamento pagamento =
                        pagamentoDAO.buscarPorPedido(idPedido);

                request.setAttribute("pedido", pedido);
                request.setAttribute("pagamento", pagamento);
                request.setAttribute("idPedido", idPedido);

                request.getRequestDispatcher("/pagamento.jsp")
                       .forward(request, response);
            }

        } catch (NumberFormatException e) {
            response.sendError(400, "ID do pedido inválido.");

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao consultar pagamento.", e
            );
        }
    }
}
