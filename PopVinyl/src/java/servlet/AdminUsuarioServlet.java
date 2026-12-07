
package servlet;

import connection.Conexao;
import dao.UsuarioDAO;
import model.Usuario;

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

@WebServlet("/admin/usuarios")
public class AdminUsuarioServlet extends HttpServlet {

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

            UsuarioDAO usuarioDAO = new UsuarioDAO(conexao);

            List<Usuario> usuarios = usuarioDAO.listarTodos();

            request.setAttribute("usuarios", usuarios);

            request.getRequestDispatcher("/admin/usuarios.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Erro ao carregar os usuários.", e);
        }
    }
}
