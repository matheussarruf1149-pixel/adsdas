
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
import java.sql.Timestamp;
import java.util.UUID;

@WebServlet(name = "ProcessarPagamentoServlet",
            urlPatterns = {"/processar-pagamento"})
public class ProcessarPagamentoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession sessao = request.getSession(false);

        if (sessao == null || sessao.getAttribute("idCliente") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int idCliente = (Integer) sessao.getAttribute("idCliente");

        int idPedido;

        try {
            idPedido = Integer.parseInt(request.getParameter("idPedido"));
        } catch (Exception e) {
            response.sendError(400, "ID do pedido inválido.");
            return;
        }

        String metodo = request.getParameter("metodo");

        if (!"PIX".equals(metodo)
                && !"CARTAO".equals(metodo)
                && !"BOLETO".equals(metodo)) {
            response.sendError(400, "Método de pagamento inválido.");
            return;
        }

        try (Connection conexao = Conexao.conectar()) {

            conexao.setAutoCommit(false);

            try {
                PedidoDAO pedidoDAO = new PedidoDAO(conexao);
                PagamentoDAO pagamentoDAO = new PagamentoDAO(conexao);

                Pedido pedido = pedidoDAO.buscarPorId(idPedido);

                if (pedido == null || pedido.getIdCliente() != idCliente) {
                    conexao.rollback();
                    response.sendError(404, "Pedido não encontrado.");
                    return;
                }

                if (!"AGUARDANDO_PAGAMENTO".equals(pedido.getStatus())) {
                    conexao.rollback();
                    response.sendError(400, "Pedido não está aguardando pagamento.");
                    return;
                }

                if (pagamentoDAO.buscarPorPedido(idPedido) != null) {
                    conexao.rollback();
                    response.sendError(409, "Pagamento já registrado.");
                    return;
                }

                Pagamento pagamento = new Pagamento();

                pagamento.setIdPedido(idPedido);
                pagamento.setMetodo(metodo);
                pagamento.setValor(pedido.getValorTotal());
                pagamento.setStatus("APROVADO");
                pagamento.setDataPagamento(
                        new Timestamp(System.currentTimeMillis())
                );

                pagamento.setCodigoTransacao(
                        "PV-" + UUID.randomUUID()
                                .toString()
                                .replace("-", "")
                                .toUpperCase()
                );

                if (!pagamentoDAO.cadastrar(pagamento)) {
                    throw new SQLException("Erro ao registrar pagamento.");
                }

                if (!pedidoDAO.atualizarStatus(idPedido, "PAGO")) {
                    throw new SQLException("Erro ao atualizar pedido.");
                }

                conexao.commit();

                response.sendRedirect(
                        request.getContextPath()
                        + "/pagamento?idPedido=" + idPedido
                );

            } catch (Exception e) {
                conexao.rollback();
                throw e;
            }

        } catch (SQLException e) {
            throw new ServletException("Erro ao processar pagamento.", e);
        }
    }
}
