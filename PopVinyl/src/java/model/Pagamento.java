
package model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Pagamento {

    private int idPagamento;
    private int idPedido;
    private String metodo;
    private BigDecimal valor;
    private String status;
    private Timestamp dataPagamento;
    private String codigoTransacao;

    public Pagamento() {
    }

    public Pagamento(int idPagamento, int idPedido, String metodo,
                     BigDecimal valor, String status,
                     Timestamp dataPagamento, String codigoTransacao) {
        this.idPagamento = idPagamento;
        this.idPedido = idPedido;
        this.metodo = metodo;
        this.valor = valor;
        this.status = status;
        this.dataPagamento = dataPagamento;
        this.codigoTransacao = codigoTransacao;
    }

    public int getIdPagamento() {
        return idPagamento;
    }

    public void setIdPagamento(int idPagamento) {
        this.idPagamento = idPagamento;
    }

    public int getIdPedido() {
        return idPedido;
    }

    public void setIdPedido(int idPedido) {
        this.idPedido = idPedido;
    }

    public String getMetodo() {
        return metodo;
    }

    public void setMetodo(String metodo) {
        this.metodo = metodo;
    }

    public BigDecimal getValor() {
        return valor;
    }

    public void setValor(BigDecimal valor) {
        this.valor = valor;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getDataPagamento() {
        return dataPagamento;
    }

    public void setDataPagamento(Timestamp dataPagamento) {
        this.dataPagamento = dataPagamento;
    }

    public String getCodigoTransacao() {
        return codigoTransacao;
    }

    public void setCodigoTransacao(String codigoTransacao) {
        this.codigoTransacao = codigoTransacao;
    }
}
