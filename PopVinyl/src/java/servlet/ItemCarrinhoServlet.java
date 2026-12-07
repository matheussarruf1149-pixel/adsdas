
package servlet;

import connection.Conexao;
import dao.CarrinhoDAO;
import dao.ItemCarrinhoDAO;
import dao.ProdutoDAO;
import model.Carrinho;
import model.ItemCarrinho;
import model.Produto;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;

@WebServlet("/item-carrinho")
public class ItemCarrinhoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession sessao = request.getSession(false);

        if (sessao == null || sessao.getAttribute("idCliente") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int idCliente = (Integer) sessao.getAttribute("idCliente");

        String acao = request.getParameter("acao");

        try (Connection conexao = Conexao.conectar()) {

            conexao.setAutoCommit(false);

            try {

                CarrinhoDAO carrinhoDAO = new CarrinhoDAO(conexao);
                ItemCarrinhoDAO itemDAO = new ItemCarrinhoDAO(conexao);
                ProdutoDAO produtoDAO = new ProdutoDAO(conexao);

                Carrinho carrinho = carrinhoDAO.buscarPorCliente(idCliente);

                if (carrinho == null) {

                    carrinho = new Carrinho();
                    carrinho.setIdCliente(idCliente);

                    if (!carrinhoDAO.cadastrar(carrinho)) {
                        throw new Exception("Não foi possível criar o carrinho.");
                    }

                    carrinho = carrinhoDAO.buscarPorCliente(idCliente);
                }

                int idCarrinho = carrinho.getIdCarrinho();

                if ("adicionar".equals(acao)) {

                    int idProduto = Integer.parseInt(
                        request.getParameter("idProduto")
                    );

                    int quantidade = 1;

                    if (request.getParameter("quantidade") != null) {
                        quantidade = Integer.parseInt(
                            request.getParameter("quantidade")
                        );
                    }

                    if (quantidade <= 0) {
                        throw new Exception("Quantidade inválida.");
                    }

                    Produto produto = produtoDAO.buscarPorId(idProduto);

                    if (produto == null || !produto.isAtivo()) {
                        throw new Exception("Produto indisponível.");
                    }

                    if (produto.getEstoque() < quantidade) {
                        throw new Exception("Estoque insuficiente.");
                    }

                    ItemCarrinho existente = null;

                    for (ItemCarrinho item :
                            itemDAO.listarPorCarrinho(idCarrinho)) {

                        if (item.getIdProduto() == idProduto) {
                            existente = item;
                            break;
                        }
                    }

                    if (existente != null) {

                        int novaQuantidade =
                            existente.getQuantidade() + quantidade;

                        if (novaQuantidade > produto.getEstoque()) {
                            throw new Exception("Estoque insuficiente.");
                        }

                        if (!itemDAO.atualizarQuantidade(
                                existente.getIdItemCarrinho(),
                                novaQuantidade)) {

                            throw new Exception("Erro ao atualizar quantidade.");
                        }

                    } else {

                        ItemCarrinho item = new ItemCarrinho();

                        item.setIdCarrinho(idCarrinho);
                        item.setIdProduto(idProduto);
                        item.setQuantidade(quantidade);

                        if (!itemDAO.cadastrar(item)) {
                            throw new Exception("Erro ao adicionar produto.");
                        }
                    }

                } else if ("atualizar".equals(acao)) {

                    int idItem = Integer.parseInt(
                        request.getParameter("idItemCarrinho")
                    );

                    int quantidade = Integer.parseInt(
                        request.getParameter("quantidade")
                    );

                    if (quantidade <= 0) {
                        throw new Exception("Quantidade inválida.");
                    }

                    ItemCarrinho item = itemDAO.buscarPorId(idItem);

                    if (item == null || item.getIdCarrinho() != idCarrinho) {
                        throw new Exception("Item não pertence ao carrinho.");
                    }

                    Produto produto = produtoDAO.buscarPorId(item.getIdProduto());

                    if (produto == null || quantidade > produto.getEstoque()) {
                        throw new Exception("Estoque insuficiente.");
                    }

                    if (!itemDAO.atualizarQuantidade(idItem, quantidade)) {
                        throw new Exception("Erro ao atualizar quantidade.");
                    }

                } else if ("remover".equals(acao)) {

                    int idItem = Integer.parseInt(
                        request.getParameter("idItemCarrinho")
                    );

                    ItemCarrinho item = itemDAO.buscarPorId(idItem);

                    if (item == null || item.getIdCarrinho() != idCarrinho) {
                        throw new Exception("Item não pertence ao carrinho.");
                    }

                    if (!itemDAO.remover(idItem)) {
                        throw new Exception("Erro ao remover produto.");
                    }

                } else {
                    throw new Exception("Ação inválida.");
                }

                conexao.commit();

                response.sendRedirect(
                    request.getContextPath() + "/carrinho"
                );

            } catch (Exception e) {

                conexao.rollback();
                throw e;
            }

        } catch (Exception e) {

            throw new ServletException("Erro ao atualizar o carrinho.", e);
        }
    }
}
