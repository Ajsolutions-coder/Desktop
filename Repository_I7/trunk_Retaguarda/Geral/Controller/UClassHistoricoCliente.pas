unit UClassHistoricoCliente;

interface

  uses FireDAC.Comp.Client, SysUtils;

  procedure AbrirHistorico(pCliente: Integer);
  procedure FecharHistorico();
  procedure AbrirListaLimite(pCliente : integer);
  procedure FecharListaLimite();

implementation

uses
  UDMHistoricoCliente, UClassGlobal;

procedure AbrirHistorico(pCliente: Integer);
begin

  with DMHistoricoCliente do
  begin
    {RECEBIMENTOS =======================================================================================================}
    // Recebimentos Baixados
    fdqryRECEBIMENTOS_BAIXADOS.Close;
    fdqryRECEBIMENTOS_BAIXADOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryRECEBIMENTOS_BAIXADOS.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryRECEBIMENTOS_BAIXADOS.Open;

    // Recebimentos Vencidos
    fdqryRECEBIMENTOS_VENCIDOS.Close;
    fdqryRECEBIMENTOS_VENCIDOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryRECEBIMENTOS_VENCIDOS.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryRECEBIMENTOS_VENCIDOS.ParamByName('data').AsDate := getDate;
    fdqryRECEBIMENTOS_VENCIDOS.Open;

    // Recebimentos Abertos
    fdqryRECEBIMENTO_ABERTO.Close;
    fdqryRECEBIMENTO_ABERTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryRECEBIMENTO_ABERTO.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryRECEBIMENTO_ABERTO.Open;

    // Recebimentos Abertos Sistema = S
    fdqryRECEBIMENTO_SISTEMA_S.Close;
    fdqryRECEBIMENTO_SISTEMA_S.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryRECEBIMENTO_SISTEMA_S.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryRECEBIMENTO_SISTEMA_S.Open;

    // Recebimentos Abertos Sistema = N
    fdqryRECEBIMENTO_SISTEMA_N.Close;
    fdqryRECEBIMENTO_SISTEMA_N.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryRECEBIMENTO_SISTEMA_N.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryRECEBIMENTO_SISTEMA_N.Open;

    // Recebimentos Prorrogados
    fdqryRECEBIMENTO_PRORROGADOS.Close;
    fdqryRECEBIMENTO_PRORROGADOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryRECEBIMENTO_PRORROGADOS.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryRECEBIMENTO_PRORROGADOS.Open;

    // Totais
    fdqryRECEBIMENTO_TOTAL.Close;
    fdqryRECEBIMENTO_TOTAL.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryRECEBIMENTO_TOTAL.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryRECEBIMENTO_TOTAL.Open;

    // Media Dias
    fdqryMEDIA_ATRASO.Close;
    fdqryMEDIA_ATRASO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryMEDIA_ATRASO.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryMEDIA_ATRASO.Open;

    {COMPRAS =======================================================================================================}

    // Primeira Fatura
    fdqryPRIMEIRA_FATURA.Close;
    fdqryPRIMEIRA_FATURA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryPRIMEIRA_FATURA.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryPRIMEIRA_FATURA.Open;

    // Ultima fatura
    fdqryULTIMA_FATURA.Close;
    fdqryULTIMA_FATURA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryULTIMA_FATURA.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryULTIMA_FATURA.Open;

    // Maior fatura
    fdqryMAIOR_FATURA.Close;
    fdqryMAIOR_FATURA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryMAIOR_FATURA.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryMAIOR_FATURA.Open;

    // Total fatura
    fdqryTOTAL_FATURA.Close;
    fdqryTOTAL_FATURA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryTOTAL_FATURA.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryTOTAL_FATURA.Open;

    // Ultimo mês
    fdqryULTIMO_MES.Close;
    fdqryULTIMO_MES.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryULTIMO_MES.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryULTIMO_MES.ParamByName('data_inicial').AsDate := getDate - 30;
    fdqryULTIMO_MES.ParamByName('data_final').AsDate := getDate;
    fdqryULTIMO_MES.Open;

    // Media mensal
    fdqryVALOR_MEDIO_PEDIDO.Close;
    fdqryVALOR_MEDIO_PEDIDO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryVALOR_MEDIO_PEDIDO.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryVALOR_MEDIO_PEDIDO.Open;

    // Ultimo pedido
    fdqryULTIMO_PEDIDO.Close;
    fdqryULTIMO_PEDIDO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryULTIMO_PEDIDO.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryULTIMO_PEDIDO.Open;

    // Ultimo pedido
    fdqryTOTAL_PEDIDO.Close;
    fdqryTOTAL_PEDIDO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryTOTAL_PEDIDO.ParamByName('pev_cliente').AsInteger := pCliente;
    fdqryTOTAL_PEDIDO.Open;

    {CHEQUES =======================================================================================================}

    // Cheque Prorrogado
    fdqryCHEQUE_PRORROGADO.Close;
    fdqryCHEQUE_PRORROGADO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryCHEQUE_PRORROGADO.ParamByName('chr_cliente').AsInteger := pCliente;
    fdqryCHEQUE_PRORROGADO.Open;

    // Cheque Devolvido
    fdqryCHEQUE_DEVOLVIDO.Close;
    fdqryCHEQUE_DEVOLVIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryCHEQUE_DEVOLVIDO.ParamByName('chr_cliente').AsInteger := pCliente;
    fdqryCHEQUE_DEVOLVIDO.Open;

    // Cheque Baixado
    fdqryCHEQUE_BAIXADO.Close;
    fdqryCHEQUE_BAIXADO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryCHEQUE_BAIXADO.ParamByName('chr_cliente').AsInteger := pCliente;
    fdqryCHEQUE_BAIXADO.Open;

    // Cheque Depositar
    fdqryCHEQUE_DEPOSITAR.Close;
    fdqryCHEQUE_DEPOSITAR.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryCHEQUE_DEPOSITAR.ParamByName('chr_cliente').AsInteger := pCliente;
    fdqryCHEQUE_DEPOSITAR.Open;

    // Cheque Total
    fdqryCHEQUE_TOTAL.Close;
    fdqryCHEQUE_TOTAL.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryCHEQUE_TOTAL.ParamByName('chr_cliente').AsInteger := pCliente;
    fdqryCHEQUE_TOTAL.Open;

    // Cheque baixado a vencer
    fdqryCHEQUE_BAIXADO_VENCER.Close;
    fdqryCHEQUE_BAIXADO_VENCER.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryCHEQUE_BAIXADO_VENCER.ParamByName('chr_cliente').AsInteger := pCliente;
    fdqryCHEQUE_BAIXADO_VENCER.Open;

    // Ultimo pedido
    fdqryLIMITE_CLIENTE.Close;
    fdqryLIMITE_CLIENTE.ParamByName('cli_id').AsInteger := pCliente;
    fdqryLIMITE_CLIENTE.Open;

    fdqryLIMITE_REC.Close;
    fdqryLIMITE_REC.ParamByName('rec_cliente').AsInteger := pCliente;
    fdqryLIMITE_REC.Open;

    fdqryLIMITE_CHEQUE.Close;
    fdqryLIMITE_CHEQUE.ParamByName('chr_cliente').AsInteger := pCliente;
    fdqryLIMITE_CHEQUE.Open;

    fdmtbHistorico.Close;
    fdmtbHistorico.Open;
    fdmtbHistorico.EmptyDataSet;
    fdmtbHistorico.Insert;



    {RECEBIMENTOS ==================================================================================================}
    fdmtbHistoricoRECEBIMENTOS_BAIXADOS.AsCurrency    := fdqryRECEBIMENTOS_BAIXADOSVALOR_BAIXADOS.AsCurrency;
    fdmtbHistoricoQTD_REC_BAIXADOS.AsInteger          := fdqryRECEBIMENTOS_BAIXADOSQTD_BAIXADOS.AsInteger;

    fdmtbHistoricoRECEBIMENTOS_VENCIDOS.AsCurrency    := fdqryRECEBIMENTOS_VENCIDOSVALOR_VENCIDO.AsCurrency;
    fdmtbHistoricoQTD_REC_VENCIDOS.AsInteger          := fdqryRECEBIMENTOS_VENCIDOSQTD_VENCIDO.AsInteger;

    fdmtbHistoricoRECEBIMENTOS_ABERTOS.AsCurrency     := fdqryRECEBIMENTO_ABERTOVALOR_ABERTO.AsCurrency;
    fdmtbHistoricoQTD_REC_ABERTO.AsInteger            := fdqryRECEBIMENTO_ABERTOQTD_ABERTO.AsInteger;

    fdmtbHistoricoRECEBIMENTO_ABERTO_S.AsCurrency     := fdqryRECEBIMENTO_SISTEMA_SVALOR_REC_AB_S.AsCurrency;
    fdmtbHistoricoQTD_REC_ABERTO_S.AsInteger          := fdqryRECEBIMENTO_SISTEMA_SQTD_RECEB_AB_S.AsInteger;

    fdmtbHistoricoRECEBIMENTO_ABERTO_N.AsCurrency     := fdqryRECEBIMENTO_SISTEMA_NVALOR_REC_ABERTO_N.AsCurrency;
    fdmtbHistoricoQTD_REC_ABERTO_N.AsInteger          := fdqryRECEBIMENTO_SISTEMA_NQTD_REC_ABERTO_N.AsInteger;

    fdmtbHistoricoVALOR_TOTAL_RECEBIMENTOS.AsCurrency := fdqryRECEBIMENTO_TOTALVALOR_TOTAL.AsCurrency;
    fdmtbHistoricoQTR_RECEBIMENTOS.AsInteger          := fdqryRECEBIMENTO_TOTALQTD_RECEBIMENTOS.AsInteger;

    fdmtbHistoricoVALOR_PROROGADO.AsCurrency          := fdqryRECEBIMENTO_PRORROGADOSVALOR_PRORROGADO.AsCurrency;
    fdmtbHistoricoQTD_REC_PRORROGADO.AsInteger        := fdqryRECEBIMENTO_PRORROGADOSQTD_PRORROGADOS.AsInteger;

    fdmtbHistoricoMEDIA_DIAS.AsInteger                := fdqryMEDIA_ATRASOMEDIA_DIAS.AsInteger;

    {COMPRAS =======================================================================================================}
    fdmtbHistoricoDT_PRIMEIRA_FATURA.AsDateTime    := fdqryPRIMEIRA_FATURAPEV_DT_FATURAMENTO.AsDateTime;
    fdmtbHistoricoVALOR_PRIMEIRA_FATURA.AsCurrency := fdqryPRIMEIRA_FATURAPEV_VALOR_TOTAL.AsCurrency;
    fdmtbHistoricoDT_ULTIMA_FATURA.AsDateTime      := fdqryULTIMA_FATURAPEV_DT_FATURAMENTO.AsDateTime;
    fdmtbHistoricoVALOR_ULTIMA_FATURA.AsCurrency   := fdqryULTIMA_FATURAPEV_VALOR_TOTAL.AsCurrency;
    fdmtbHistoricoDT_MAIOR_FATURA.AsDateTime       := fdqryMAIOR_FATURAPEV_DT_FATURAMENTO.AsDateTime;
    fdmtbHistoricoVALOR_MAIOR_FATURA.AsCurrency    := fdqryMAIOR_FATURAPEV_VALOR_TOTAL.AsCurrency;
    fdmtbHistoricoVALOR_TOTAL_FATURA.AsCurrency    := fdqryTOTAL_FATURAVALOR.AsCurrency;
    fdmtbHistoricoQTD_TOTAL_FATURA.AsInteger       := fdqryTOTAL_FATURAQTDE.AsInteger;
    fdmtbHistoricoTOTAL_ULTIMO_MES.AsCurrency      := fdqryULTIMO_MESVALOR.AsCurrency;
    fdmtbHistoricoQTD_ULTIMO_MES.AsInteger         := fdqryULTIMO_MESQTDE.AsInteger;
    fdmtbHistoricoVALOR_MEDIO.AsCurrency           := fdqryVALOR_MEDIO_PEDIDOVALOR_MEDIO.AsCurrency;
    fdmtbHistoricoTOTAL_ULTIMO_PEDIDO.AsCurrency   := fdqryULTIMO_PEDIDOPEV_VALOR_TOTAL.AsCurrency;
    fdmtbHistoricoDT_ULTIMO_PEDIDO.AsDateTime      := fdqryULTIMO_PEDIDOPEV_DT_EMISSAO.AsDateTime;
    fdmtbHistoricoVALOR_PEDIDO.AsCurrency          := fdqryTOTAL_PEDIDOVALOR.AsCurrency;
    fdmtbHistoricoQTD_PEDIDO.AsInteger             := fdqryTOTAL_PEDIDOQTDE.AsInteger;

    {CHEQUES =======================================================================================================}
    fdmtbHistoricoCHR_PRORROGADO_QTDE.AsInteger    := fdqryCHEQUE_PRORROGADOQTDE.AsInteger;
    fdmtbHistoricoCHR_PRORROGADO_VALOR.AsCurrency  := fdqryCHEQUE_PRORROGADOVALOR.AsCurrency;

    fdmtbHistoricoCHR_DEV_QTDE.AsInteger           := fdqryCHEQUE_DEVOLVIDOQTD.AsInteger;
    fdmtbHistoricoCHR_DEV_VALOR.AsCurrency         := fdqryCHEQUE_DEVOLVIDOVALOR.AsCurrency;

    fdmtbHistoricoCHR_BX_QTDE.AsInteger            := fdqryCHEQUE_BAIXADOQTD.AsInteger;
    fdmtbHistoricoCHR_BX_VALOR.AsCurrency          := fdqryCHEQUE_BAIXADOVALOR.AsCurrency;

    fdmtbHistoricoCHR_ABERTO_QTDE.AsInteger        := fdqryCHEQUE_DEPOSITARQTD.AsInteger;
    fdmtbHistoricoCHR_ABERTO_VALOR.AsCurrency      := fdqryCHEQUE_DEPOSITARVALOR.AsCurrency;

    fdmtbHistoricoCHR_TOTAL_QTDE.AsInteger    := fdqryCHEQUE_TOTALQTD.AsInteger;
    fdmtbHistoricoCHR_TOTAL_VALOR.AsCurrency  := fdqryCHEQUE_TOTALVALOR.AsCurrency;

    fdmtbHistoricoLIMITE_CREDITO.AsCurrency    := fdqryLIMITE_CLIENTECLI_LIMITE_CREDITO.AsCurrency;
    fdmtbHistoricoLIMITE_DISPONIVEL.AsCurrency := fdqryLIMITE_CLIENTELIMITE_DISPONIVEL.AsCurrency;
    fdmtbHistoricoLIMITE_UTILIZADO.AsCurrency  := fdqryLIMITE_CLIENTELIMITE_UTILIZADO.AsCurrency;
    fdmtbHistoricoLIMITE_REC.AsCurrency        := fdqryLIMITE_RECVALOR_ABERTO.AsCurrency;
    fdmtbHistoricoLIMITE_REC_QTDE.AsInteger    := fdqryLIMITE_RECQTD_ABERTO.AsInteger;
    fdmtbHistoricoLIMITE_CHEQUE.AsCurrency     := fdqryLIMITE_CHEQUEVALOR.AsCurrency;
    fdmtbHistoricoLIMITE_CHEQUE_QTDE.AsInteger := fdqryLIMITE_CHEQUEQTD.AsInteger;
    fdmtbHistorico.Post;

    AbrirListaLimite(pCliente);
  end;

end;

procedure FecharHistorico();
begin
  with DMHistoricoCliente do
  begin
    if fdmtbHistorico.Active then
      fdmtbHistorico.EmptyDataSet;
    fdmtbHistorico.Close;
    fdqryRECEBIMENTOS_BAIXADOS.Close;
    fdqryRECEBIMENTOS_VENCIDOS.Close;
    fdqryRECEBIMENTO_ABERTO.Close;
    fdqryRECEBIMENTO_SISTEMA_S.Close;
    fdqryRECEBIMENTO_SISTEMA_N.Close;
    fdqryRECEBIMENTO_TOTAL.Close;
    fdqryPRIMEIRA_FATURA.Close;
    fdqryULTIMA_FATURA.Close;
    fdqryMAIOR_FATURA.Close;
    fdqryTOTAL_FATURA.Close;
    fdqryULTIMO_MES.Close;
    fdqryVALOR_MEDIO_PEDIDO.Close;
    fdqryULTIMO_PEDIDO.Close;

    FecharListaLimite();
  end;
end;

procedure AbrirListaLimite(pCliente : integer);
begin
  DMHistoricoCliente.fdqryLISTA_CLIENTE_LIMITE.Close;
  DMHistoricoCliente.fdqryLISTA_CLIENTE_LIMITE.ParamByName('clil_cliente').AsInteger := pCliente;
  DMHistoricoCliente.fdqryLISTA_CLIENTE_LIMITE.Open();
end;

procedure FecharListaLimite();
begin
  DMHistoricoCliente.fdqryLISTA_CLIENTE_LIMITE.Close;
end;

end.
