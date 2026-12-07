
package model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Produto {

    private int idProduto;
    private int idAlbum;
    private String codigo;
    private String edicao;
    private String corVinil;
    private BigDecimal preco;
    private int estoque;
    private String imagem;
    private boolean ativo;
    private Timestamp criadoEm;

    public Produto() {
    }

    public Produto(int idProduto, int idAlbum, String codigo,
            String edicao, String corVinil, BigDecimal preco,
            int estoque, String imagem, boolean ativo,
            Timestamp criadoEm) {
        this.idProduto = idProduto;
        this.idAlbum = idAlbum;
        this.codigo = codigo;
        this.edicao = edicao;
        this.corVinil = corVinil;
        this.preco = preco;
        this.estoque = estoque;
        this.imagem = imagem;
        this.ativo = ativo;
        this.criadoEm = criadoEm;
    }

    public int getIdProduto() {
        return idProduto;
    }

    public void setIdProduto(int idProduto) {
        this.idProduto = idProduto;
    }

    public int getIdAlbum() {
        return idAlbum;
    }

    public void setIdAlbum(int idAlbum) {
        this.idAlbum = idAlbum;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }

    public String getEdicao() {
        return edicao;
    }

    public void setEdicao(String edicao) {
        this.edicao = edicao;
    }

    public String getCorVinil() {
        return corVinil;
    }

    public void setCorVinil(String corVinil) {
        this.corVinil = corVinil;
    }

    public BigDecimal getPreco() {
        return preco;
    }

    public void setPreco(BigDecimal preco) {
        this.preco = preco;
    }

    public int getEstoque() {
        return estoque;
    }

    public void setEstoque(int estoque) {
        this.estoque = estoque;
    }

    public String getImagem() {
        return imagem;
    }

    public void setImagem(String imagem) {
        this.imagem = imagem;
    }

    public boolean isAtivo() {
        return ativo;
    }

    public void setAtivo(boolean ativo) {
        this.ativo = ativo;
    }

    public Timestamp getCriadoEm() {
        return criadoEm;
    }

    public void setCriadoEm(Timestamp criadoEm) {
        this.criadoEm = criadoEm;
    }
}
