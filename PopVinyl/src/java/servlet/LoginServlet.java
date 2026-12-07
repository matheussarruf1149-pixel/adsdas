
package servlet;

import connection.Conexao;
import dao.UsuarioDAO;
import dao.ClienteDAO;
import model.Usuario;
import model.Cliente;
import util.SenhaUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        if (email == null || senha == null
                || email.isBlank() || senha.isBlank()) {

            request.setAttribute("erro", "Preencha todos os campos.");
            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
            return;
        }

        try (Connection conexao = Conexao.conectar()) {

            UsuarioDAO usuarioDAO = new UsuarioDAO(conexao);
            Usuario usuario = usuarioDAO.buscarPorEmail(email);

            if (usuario == null || !usuario.isAtivo()
                    || !SenhaUtil.verificarSenha(
                            senha, usuario.getSenhaHash())) {

                request.setAttribute(
                        "erro",
                        "E-mail ou senha inválidos."
                );

                request.getRequestDispatcher("/login.jsp")
                       .forward(request, response);
                return;
            }

            HttpSession sessaoAntiga = request.getSession(false);

            if (sessaoAntiga != null) {
                sessaoAntiga.invalidate();
            }

            HttpSession sessao = request.getSession(true);

            sessao.setAttribute("idUsuario", usuario.getIdUsuario());
            sessao.setAttribute("nomeUsuario", usuario.getNome());
            sessao.setAttribute("tipoUsuario", usuario.getTipo());

            if ("ADMIN".equalsIgnoreCase(usuario.getTipo())) {

                response.sendRedirect(
                        request.getContextPath() + "/admin/dashboard.jsp"
                );

            } else {

                ClienteDAO clienteDAO = new ClienteDAO(conexao);

                Cliente cliente = clienteDAO.buscarPorUsuario(
                        usuario.getIdUsuario()
                );

                if (cliente == null) {
                    sessao.invalidate();

                    request.setAttribute(
                            "erro",
                            "Cadastro de cliente não encontrado."
                    );

                    request.getRequestDispatcher("/login.jsp")
                           .forward(request, response);
                    return;
                }

                sessao.setAttribute("idCliente", cliente.getIdCliente());

                response.sendRedirect(
                        request.getContextPath() + "/index.jsp"
                );
            }

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao realizar login.", e
            );
        }
    }
}
