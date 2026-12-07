
package model;

public class ItemCarrinho {

    private int idItemCarrinho;
    private int idCarrinho;
    private int idProduto;
    private int quantidade;

    public ItemCarrinho() {
    }

    public ItemCarrinho(int idItemCarrinho, int idCarrinho,
                        int idProduto, int quantidade) {
        this.idItemCarrinho = idItemCarrinho;
        this.idCarrinho = idCarrinho;
        this.idProduto = idProduto;
        this.quantidade = quantidade;
    }

    public int getIdItemCarrinho() {
        return idItemCarrinho;
    }

    public void setIdItemCarrinho(int idItemCarrinho) {
        this.idItemCarrinho = idItemCarrinho;
    }

    public int getIdCarrinho() {
        return idCarrinho;
    }

    public void setIdCarrinho(int idCarrinho) {
        this.idCarrinho = idCarrinho;
    }

    public int getIdProduto() {
        return idProduto;
    }

    public void setIdProduto(int idProduto) {
        this.idProduto = idProduto;
    }

    public int getQuantidade() {
        return quantidade;
    }

    public void setQuantidade(int quantidade) {
        this.quantidade = quantidade;
    }
}
