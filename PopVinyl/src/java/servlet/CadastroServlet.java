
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

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "CadastroServlet", urlPatterns = {"/cadastro"})
public class CadastroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");
        String cpf = request.getParameter("cpf");
        String telefone = request.getParameter("telefone");
        String endereco = request.getParameter("endereco");
        String cidade = request.getParameter("cidade");
        String estado = request.getParameter("estado");
        String cep = request.getParameter("cep");

        if (nome == null || email == null || senha == null
                || cpf == null || telefone == null
                || endereco == null || cidade == null
                || estado == null || cep == null
                || nome.isBlank() || email.isBlank()
                || senha.isBlank() || cpf.isBlank()
                || telefone.isBlank() || endereco.isBlank()
                || cidade.isBlank() || estado.isBlank()
                || cep.isBlank()) {

            request.setAttribute("erro", "Preencha todos os campos.");
            request.getRequestDispatcher("/cadastro.jsp")
                   .forward(request, response);
            return;
        }

        try (Connection conexao = Conexao.conectar()) {

            conexao.setAutoCommit(false);

            try {
                UsuarioDAO usuarioDAO = new UsuarioDAO(conexao);
                ClienteDAO clienteDAO = new ClienteDAO(conexao);

                if (usuarioDAO.buscarPorEmail(email) != null) {
                    conexao.rollback();

                    request.setAttribute(
                            "erro",
                            "Este e-mail já está cadastrado."
                    );

                    request.getRequestDispatcher("/cadastro.jsp")
                           .forward(request, response);
                    return;
                }

                Usuario usuario = new Usuario();
                usuario.setNome(nome);
                usuario.setEmail(email);
                usuario.setSenhaHash(SenhaUtil.gerarHash(senha));
                usuario.setTipo("CLIENTE");
                usuario.setAtivo(true);

                if (!usuarioDAO.cadastrar(usuario)) {
                    throw new SQLException("Erro ao cadastrar usuário.");
                }

                Usuario usuarioCadastrado =
                        usuarioDAO.buscarPorEmail(email);

                if (usuarioCadastrado == null) {
                    throw new SQLException(
                            "Não foi possível recuperar o usuário cadastrado."
                    );
                }

                Cliente cliente = new Cliente();
                cliente.setIdUsuario(usuarioCadastrado.getIdUsuario());
                cliente.setCpf(cpf);
                cliente.setTelefone(telefone);
                cliente.setEndereco(endereco);
                cliente.setCidade(cidade);
                cliente.setEstado(estado);
                cliente.setCep(cep);

                if (!clienteDAO.cadastrar(cliente)) {
                    throw new SQLException("Erro ao cadastrar cliente.");
                }

                conexao.commit();

                response.sendRedirect(
                        request.getContextPath()
                        + "/login.jsp?cadastro=sucesso"
                );

            } catch (Exception e) {
                conexao.rollback();
                throw e;
            }

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao realizar cadastro.", e
            );
        }
    }
}
