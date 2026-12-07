
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Artista;

public class ArtistaDAO {

    private final Connection conexao;

    public ArtistaDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public boolean cadastrar(Artista artista) throws SQLException {
        String sql = "INSERT INTO artistas "
                   + "(nome_artistico, nacionalidade, imagem, biografia, ativo) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, artista.getNomeArtistico());
            stmt.setString(2, artista.getNacionalidade());
            stmt.setString(3, artista.getImagem());
            stmt.setString(4, artista.getBiografia());
            stmt.setBoolean(5, artista.isAtivo());

            return stmt.executeUpdate() > 0;
        }
    }

    public Artista buscarPorId(int idArtista) throws SQLException {
        String sql = "SELECT * FROM artistas WHERE id_artista = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idArtista);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarArtista(rs);
                }
            }
        }

        return null;
    }

    public List<Artista> listarTodos() throws SQLException {
        List<Artista> artistas = new ArrayList<>();
        String sql = "SELECT * FROM artistas ORDER BY nome_artistico";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                artistas.add(montarArtista(rs));
            }
        }

        return artistas;
    }

    public List<Artista> listarAtivos() throws SQLException {
        List<Artista> artistas = new ArrayList<>();
        String sql = "SELECT * FROM artistas WHERE ativo = TRUE "
                   + "ORDER BY nome_artistico";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                artistas.add(montarArtista(rs));
            }
        }

        return artistas;
    }

    public boolean atualizar(Artista artista) throws SQLException {
        String sql = "UPDATE artistas SET nome_artistico = ?, "
                   + "nacionalidade = ?, imagem = ?, biografia = ?, ativo = ? "
                   + "WHERE id_artista = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, artista.getNomeArtistico());
            stmt.setString(2, artista.getNacionalidade());
            stmt.setString(3, artista.getImagem());
            stmt.setString(4, artista.getBiografia());
            stmt.setBoolean(5, artista.isAtivo());
            stmt.setInt(6, artista.getIdArtista());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean excluir(int idArtista) throws SQLException {
        String sql = "DELETE FROM artistas WHERE id_artista = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idArtista);
            return stmt.executeUpdate() > 0;
        }
    }

    private Artista montarArtista(ResultSet rs) throws SQLException {
        Artista artista = new Artista();

        artista.setIdArtista(rs.getInt("id_artista"));
        artista.setNomeArtistico(rs.getString("nome_artistico"));
        artista.setNacionalidade(rs.getString("nacionalidade"));
        artista.setImagem(rs.getString("imagem"));
        artista.setBiografia(rs.getString("biografia"));
        artista.setAtivo(rs.getBoolean("ativo"));

        return artista;
    }
}
