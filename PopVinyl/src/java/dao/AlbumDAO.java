
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Album;

public class AlbumDAO {

    private final Connection conexao;

    public AlbumDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public boolean cadastrar(Album album) throws SQLException {
        String sql = "INSERT INTO albuns "
                   + "(id_artista, titulo, ano_lancamento, genero, descricao, capa) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, album.getIdArtista());
            stmt.setString(2, album.getTitulo());
            stmt.setInt(3, album.getAnoLancamento());
            stmt.setString(4, album.getGenero());
            stmt.setString(5, album.getDescricao());
            stmt.setString(6, album.getCapa());

            return stmt.executeUpdate() > 0;
        }
    }

    public Album buscarPorId(int idAlbum) throws SQLException {
        String sql = "SELECT * FROM albuns WHERE id_album = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idAlbum);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarAlbum(rs);
                }
            }
        }

        return null;
    }

    public List<Album> listarTodos() throws SQLException {
        List<Album> albuns = new ArrayList<>();
        String sql = "SELECT * FROM albuns ORDER BY titulo";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                albuns.add(montarAlbum(rs));
            }
        }

        return albuns;
    }

    public List<Album> listarPorArtista(int idArtista) throws SQLException {
        List<Album> albuns = new ArrayList<>();
        String sql = "SELECT * FROM albuns WHERE id_artista = ? ORDER BY ano_lancamento DESC";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idArtista);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    albuns.add(montarAlbum(rs));
                }
            }
        }

        return albuns;
    }

    public boolean atualizar(Album album) throws SQLException {
        String sql = "UPDATE albuns SET id_artista = ?, titulo = ?, "
                   + "ano_lancamento = ?, genero = ?, descricao = ?, capa = ? "
                   + "WHERE id_album = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, album.getIdArtista());
            stmt.setString(2, album.getTitulo());
            stmt.setInt(3, album.getAnoLancamento());
            stmt.setString(4, album.getGenero());
            stmt.setString(5, album.getDescricao());
            stmt.setString(6, album.getCapa());
            stmt.setInt(7, album.getIdAlbum());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean excluir(int idAlbum) throws SQLException {
        String sql = "DELETE FROM albuns WHERE id_album = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idAlbum);
            return stmt.executeUpdate() > 0;
        }
    }

    private Album montarAlbum(ResultSet rs) throws SQLException {
        Album album = new Album();

        album.setIdAlbum(rs.getInt("id_album"));
        album.setIdArtista(rs.getInt("id_artista"));
        album.setTitulo(rs.getString("titulo"));
        album.setAnoLancamento(rs.getInt("ano_lancamento"));
        album.setGenero(rs.getString("genero"));
        album.setDescricao(rs.getString("descricao"));
        album.setCapa(rs.getString("capa"));

        return album;
    }
}
