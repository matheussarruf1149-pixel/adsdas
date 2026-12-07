
package model;

import java.sql.Timestamp;

public class Carrinho {

    private int idCarrinho;
    private int idCliente;
    private Timestamp atualizadoEm;

    public Carrinho() {
    }

    public Carrinho(int idCarrinho, int idCliente,
            Timestamp atualizadoEm) {
        this.idCarrinho = idCarrinho;
        this.idCliente = idCliente;
        this.atualizadoEm = atualizadoEm;
    }

    public int getIdCarrinho() {
        return idCarrinho;
    }

    public void setIdCarrinho(int idCarrinho) {
        this.idCarrinho = idCarrinho;
    }

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    public Timestamp getAtualizadoEm() {
        return atualizadoEm;
    }

    public void setAtualizadoEm(Timestamp atualizadoEm) {
        this.atualizadoEm = atualizadoEm;
    }
}
