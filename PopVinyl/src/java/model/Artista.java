
package model;

public class Artista {

    private int idArtista;
    private String nomeArtistico;
    private String nacionalidade;
    private String imagem;
    private String biografia;
    private boolean ativo;

    public Artista() {
    }

    public Artista(int idArtista, String nomeArtistico,
            String nacionalidade, String imagem,
            String biografia, boolean ativo) {
        this.idArtista = idArtista;
        this.nomeArtistico = nomeArtistico;
        this.nacionalidade = nacionalidade;
        this.imagem = imagem;
        this.biografia = biografia;
        this.ativo = ativo;
    }

    public int getIdArtista() {
        return idArtista;
    }

    public void setIdArtista(int idArtista) {
        this.idArtista = idArtista;
    }

    public String getNomeArtistico() {
        return nomeArtistico;
    }

    public void setNomeArtistico(String nomeArtistico) {
        this.nomeArtistico = nomeArtistico;
    }

    public String getNacionalidade() {
        return nacionalidade;
    }

    public void setNacionalidade(String nacionalidade) {
        this.nacionalidade = nacionalidade;
    }

    public String getImagem() {
        return imagem;
    }

    public void setImagem(String imagem) {
        this.imagem = imagem;
    }

    public String getBiografia() {
        return biografia;
    }

    public void setBiografia(String biografia) {
        this.biografia = biografia;
    }

    public boolean isAtivo() {
        return ativo;
    }

    public void setAtivo(boolean ativo) {
        this.ativo = ativo;
    }
}
