package servlet;

import connection.Conexao;
import dao.CarrinhoDAO;
import dao.ItemCarrinhoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import model.Carrinho;

@WebServlet(name = "CarrinhoServlet", urlPatterns = {"/carrinho"})
public class CarrinhoServlet extends HttpServlet {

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

            CarrinhoDAO carrinhoDAO = new CarrinhoDAO(conexao);
            ItemCarrinhoDAO itemCarrinhoDAO = new ItemCarrinhoDAO(conexao);

            Carrinho carrinho = carrinhoDAO.buscarPorCliente(idCliente);

            request.setAttribute("carrinho", carrinho);

            if (carrinho != null) {
                request.setAttribute(
                        "itensCarrinho",
                        itemCarrinhoDAO.listarPorCarrinho(carrinho.getIdCarrinho())
                );
            }

            request.getRequestDispatcher("/carrinho.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao carregar o carrinho.", e
            );
        }
    }
}