package servlet;

import connection.Conexao;
import dao.CarrinhoDAO;
import dao.ItemCarrinhoDAO;
import dao.PedidoDAO;
import dao.ItemPedidoDAO;
import dao.ProdutoDAO;
import dao.ClienteDAO;
import model.Carrinho;
import model.ItemCarrinho;
import model.Pedido;
import model.ItemPedido;
import model.Produto;
import model.Cliente;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sessao = request.getSession(false);

        if (sessao == null || sessao.getAttribute("idCliente") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int idCliente = (Integer) sessao.getAttribute("idCliente");

        try (Connection conexao = Conexao.conectar()) {

            conexao.setAutoCommit(false);

            try {
                CarrinhoDAO carrinhoDAO = new CarrinhoDAO(conexao);
                ItemCarrinhoDAO itemCarrinhoDAO = new ItemCarrinhoDAO(conexao);
                PedidoDAO pedidoDAO = new PedidoDAO(conexao);
                ItemPedidoDAO itemPedidoDAO = new ItemPedidoDAO(conexao);
                ProdutoDAO produtoDAO = new ProdutoDAO(conexao);
                ClienteDAO clienteDAO = new ClienteDAO(conexao);

                Carrinho carrinho = carrinhoDAO.buscarPorCliente(idCliente);

                if (carrinho == null) {
                    throw new IllegalArgumentException(
                            "Seu carrinho está vazio."
                    );
                }

                List<ItemCarrinho> itens =
                        itemCarrinhoDAO.listarPorCarrinho(
                                carrinho.getIdCarrinho()
                        );

                if (itens.isEmpty()) {
                    throw new IllegalArgumentException(
                            "Seu carrinho está vazio."
                    );
                }

                Cliente cliente = clienteDAO.buscarPorId(idCliente);

                if (cliente == null) {
                    throw new IllegalArgumentException(
                            "Dados do cliente não encontrados."
                    );
                }

                BigDecimal valorTotal = BigDecimal.ZERO;

                for (ItemCarrinho item : itens) {

                    Produto produto =
                            produtoDAO.buscarPorId(item.getIdProduto());

                    if (produto == null || !produto.isAtivo()) {
                        throw new IllegalArgumentException(
                                "Um produto do carrinho não está disponível."
                        );
                    }

                    if (item.getQuantidade() <= 0
                            || produto.getEstoque() < item.getQuantidade()) {
                        throw new IllegalArgumentException(
                                "Estoque insuficiente para o produto: "
                                + produto.getCodigo()
                        );
                    }

                    BigDecimal subtotal = produto.getPreco()
                            .multiply(BigDecimal.valueOf(item.getQuantidade()));

                    valorTotal = valorTotal.add(subtotal);
                }

                Pedido pedido = new Pedido();
                pedido.setIdCliente(idCliente);
                pedido.setValorTotal(valorTotal);
                pedido.setStatus("AGUARDANDO_PAGAMENTO");
                pedido.setEnderecoEntrega(cliente.getEndereco()
                        + ", " + cliente.getCidade()
                        + " - " + cliente.getEstado()
                        + ", CEP: " + cliente.getCep());

                int idPedido = pedidoDAO.cadastrar(pedido);

                for (ItemCarrinho item : itens) {

                    Produto produto =
                            produtoDAO.buscarPorId(item.getIdProduto());

                    BigDecimal subtotal = produto.getPreco()
                            .multiply(BigDecimal.valueOf(item.getQuantidade()));

                    ItemPedido itemPedido = new ItemPedido();
                    itemPedido.setIdPedido(idPedido);
                    itemPedido.setIdProduto(produto.getIdProduto());
                    itemPedido.setQuantidade(item.getQuantidade());
                    itemPedido.setPrecoUnitario(produto.getPreco());
                    itemPedido.setSubtotal(subtotal);

                    if (!itemPedidoDAO.cadastrar(itemPedido)) {
                        throw new SQLException(
                                "Erro ao registrar item do pedido."
                        );
                    }

                    if (!produtoDAO.atualizarEstoque(
                            produto.getIdProduto(),
                            item.getQuantidade())) {

                        throw new IllegalArgumentException(
                                "Estoque insuficiente para finalizar a compra."
                        );
                    }
                }

                itemCarrinhoDAO.removerTodosDoCarrinho(
                        carrinho.getIdCarrinho()
                );

                conexao.commit();

                response.sendRedirect(
                        request.getContextPath()
                        + "/pagamento.jsp?idPedido=" + idPedido
                );

            } catch (Exception e) {

                conexao.rollback();

                if (e instanceof IllegalArgumentException) {
                    request.setAttribute("erro", e.getMessage());
                    request.getRequestDispatcher("/carrinho.jsp")
                           .forward(request, response);
                    return;
                }

                throw e;
            }

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao finalizar o pedido.", e
            );
        }
    }
}