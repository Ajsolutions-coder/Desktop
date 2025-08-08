unit UDMFechamentoCxFin;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, RDprint, frxClass, frxDBSet;

type
  TDMFechamentoCxFin = class(TDataModule)
    fdtrnsFechamentoCxFin: TFDTransaction;
    fdqryTB_FECHAMENTO_CX_FIN: TFDQuery;
    fdqryLISTA_FECHAMENTO_CX_FIN: TFDQuery;
    dsTB_FECHAMENTO_CX_FIN: TDataSource;
    dsLISTA_FECHAMENTO_CX_FIN: TDataSource;
    fdqryTB_FECHAMENTO_CX_FINFCX_EMPRESA: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_ID: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO: TDateField;
    fdqryTB_FECHAMENTO_CX_FINFCX_STATUS: TStringField;
    fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_TOTAL: TBCDField;
    fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_CAIXA: TBCDField;
    fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_EMPRESA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_ID: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_CAIXA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_USUARIO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_STATUS: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_TOTAL: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_CAIXA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINCAX_DESCRICAO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FINUSU_NOME: TStringField;
    fdqryLISTA_FECHAMENTO_CX_ITEM: TFDQuery;
    dsLISTA_FECHAMENTO_CX_ITEM: TDataSource;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_EMPRESA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_FECHAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_DEBITO: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CREDITO: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_MOEDA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_DIFERENCA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_ESPECIE_MOEDA: TStringField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL: TCurrencyField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA: TCurrencyField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA: TCurrencyField;
    fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ID: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_VALOR: TBCDField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_STATUS: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAPLC_CODIGO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAPLC_DESCRICAO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXACAX_DESCRICAO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAUSU_NOME: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField;
    dsLISTA_MOVIMENTO_CAIXA: TDataSource;
    fdqryLISTA_BORDERO_PAG: TFDQuery;
    fdqryLISTA_BORDERO_PAGBDP_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_STATUS: TStringField;
    fdqryLISTA_BORDERO_PAGBDP_ID: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_FORNECEDOR: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BORDERO_PAGBDP_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGAMENTO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_CREDITO: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_CREDITO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_JUROS: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_JUROS: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_REC: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_TOTAL: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_USUARIO: TIntegerField;
    fdqryLISTA_BORDERO_PAGFOR_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CARTAO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_MOV_BANCARIA: TBCDField;
    dsLISTA_BORDERO_PAG: TDataSource;
    fdqryLISTA_BORDERO_REC: TFDQuery;
    fdqryLISTA_BORDERO_RECBDR_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_STATUS: TStringField;
    fdqryLISTA_BORDERO_RECBDR_ID: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_CLIENTE: TIntegerField;
    fdqryLISTA_BORDERO_RECCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BORDERO_RECBDR_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_CREDITO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_JUROS: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_USUARIO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField;
    dsLISTA_BORDERO_REC: TDataSource;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE: TFDQuery;
    dsLISTA_FECHAMENTO_CX_FIN_CHEQUE: TDataSource;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_EMPRESA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_FECHAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_CHEQUE_RECEBIDO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ID: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CLIENTE: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_STATUS: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_SITUACAO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BANCO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_AGENCIA: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_CONTA: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_TITULAR: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_EMISSAO: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_VENCIMENTO: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_USUARIO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_TIPO_CHEQUE: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ORIGEM: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ID_ORIGEM: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BORDERO_DEPOSITO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BORDERO_PAGAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_SELECIONADO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_OBSERVACAO: TBlobField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CMC7: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CAIXA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_FECHAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECLI_RSOCIAL_NOME: TStringField;
    fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO: TCurrencyField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO: TCurrencyField;
    rdprtFechCxFin: TRDprint;
    fdqryLISTA_MOV_PERIODO: TFDQuery;
    fdqryLISTA_MOV_PERIODOMOV_EMPRESA: TIntegerField;
    fdqryLISTA_MOV_PERIODOMOV_ID: TIntegerField;
    fdqryLISTA_MOV_PERIODOMOV_CAIXA: TIntegerField;
    fdqryLISTA_MOV_PERIODOMOV_DEBITO_CREDITO: TStringField;
    fdqryLISTA_MOV_PERIODOFCX_DT_FECHAMENTO: TDateField;
    fdqryLISTA_MOV_PERIODOMOV_VALOR: TBCDField;
    fdqryLISTA_MOV_PERIODOMOV_COMPENSADO: TStringField;
    fdqryLISTA_MOV_PERIODOMOV_FECHAMENTO: TIntegerField;
    fdqryLISTA_MOV_PERIODOMOV_USUARIO: TIntegerField;
    fdqryLISTA_MOV_PERIODOMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOV_PERIODOMOV_HISTORICO: TStringField;
    fdqryLISTA_MOV_PERIODOMOV_OBSERVACAO: TBlobField;
    fdqryLISTA_MOV_PERIODOMOV_STATUS: TStringField;
    fdqryLISTA_MOV_PERIODOMOV_PLANO_CONTA: TIntegerField;
    fdqryLISTA_MOV_PERIODOMOV_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_MOV_PERIODOMOV_ORIGEM: TStringField;
    fdqryLISTA_MOV_PERIODOMOV_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOV_PERIODOPLC_CODIGO: TStringField;
    fdqryLISTA_MOV_PERIODOPLC_DESCRICAO: TStringField;
    fdqryLISTA_MOV_PERIODOCAX_DESCRICAO: TStringField;
    fdqryLISTA_MOV_PERIODOUSU_NOME: TStringField;
    fdqryLISTA_MOV_PERIODO_ITEM: TFDQuery;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_EMPRESA: TIntegerField;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_FECHAMENTO: TIntegerField;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_MOEDA: TBCDField;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_CAIXA: TBCDField;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_DIFERENCA: TBCDField;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_DEBITO: TBCDField;
    fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_CREDITO: TBCDField;
    fdqryLISTA_MOV_PERIODO_CHEQUE: TFDQuery;
    fdqryLISTA_MOV_PERIODO_CHEQUEFCXC_EMPRESA: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUEFCXC_FECHAMENTO: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUEFCXC_CHEQUE_RECEBIDO: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_EMPRESA: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_ID: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_CLIENTE: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_STATUS: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_SITUACAO: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_BANCO: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_NUMERO_AGENCIA: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_NUMERO_CONTA: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_TITULAR: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_DT_EMISSAO: TDateField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_DT_VENCIMENTO: TDateField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_USUARIO: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_TIPO_CHEQUE: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_ORIGEM: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_BORDERO_DEPOSITO: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_BORDERO_PAGAMENTO: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_SELECIONADO: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_OBSERVACAO: TBlobField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_CMC7: TStringField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_CAIXA: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECHR_FECHAMENTO: TIntegerField;
    fdqryLISTA_MOV_PERIODO_CHEQUECLI_RSOCIAL_NOME: TStringField;
    rdprntFechCxFinPer: TRDprint;
    procedure fdqryTB_FECHAMENTO_CX_FINCalcFields(DataSet: TDataSet);
    procedure rdprtFechCxFinNewPage(Sender: TObject; Pagina: Integer);
    procedure rdprntFechCxFinPerNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    linha: Integer;
  end;

var
  DMFechamentoCxFin: TDMFechamentoCxFin;


implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal, UClassCaixa;

{$R *.dfm}

procedure TDMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINCalcFields(
  DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL.AsCurrency     := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA.AsCurrency     := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA.AsCurrency := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO.AsCurrency    := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO.AsCurrency   := 0;

  registro := fdqryLISTA_FECHAMENTO_CX_ITEM.GetBookmark;

  fdqryLISTA_FECHAMENTO_CX_ITEM.DisableControls;
  try
    fdqryLISTA_FECHAMENTO_CX_ITEM.First;
    while not(fdqryLISTA_FECHAMENTO_CX_ITEM.Eof) do
    begin

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_MOEDA.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_DIFERENCA.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_DEBITO.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CREDITO.AsCurrency;

      fdqryLISTA_FECHAMENTO_CX_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_FECHAMENTO_CX_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_FECHAMENTO_CX_ITEM.GotoBookmark(Registro);
      fdqryLISTA_FECHAMENTO_CX_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_FECHAMENTO_CX_ITEM.EnableControls;
  end;

end;

procedure TDMFechamentoCxFin.rdprntFechCxFinPerNewPage(Sender: TObject;
  Pagina: Integer);
begin
  rdprtFechCxFin.Impf(1, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  rdprtFechCxFin.Impf(3, 02, 'FECHAMENTO DE CONTA CAIXA POR PERIODO', [negrito]);
  rdprtFechCxFin.Imp(3, 42, 'DT.FECHAMENTO: ' + FormatDateTime('DD/MM/YYYY', DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime));
  rdprtFechCxFin.Imp(3, 72, 'EMISSAO: ' + FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprtFechCxFin.Imp(4, 2, copy('CONTA CAIXA: ' + DMFechamentoCxFin.fdqryLISTA_MOV_PERIODOMOV_CAIXA.AsString + ' - ' + UClassCaixa.RetornaDadosCaixa(DMFechamentoCxFin.fdqryLISTA_MOV_PERIODOMOV_CAIXA.AsInteger).PCaxNome, 01, 39));
  rdprtFechCxFin.Imp(4, 42, 'USUARIO: ' + Copy(IntToStr(TGlobal.GetInstance.UsuId) + ' - ' + TGlobal.GetInstance.UsuNome, 01, 37) );
  rdprtFechCxFin.Imp(4, 89, 'PAG: ' + FormatFloat('000', Pagina)); // aqui é método de contagem de páginas
  rdprtFechCxFin.LinhaH(5, 1, 96, 0, True); //Imprime linha separando

  Linha := 6;
end;

procedure TDMFechamentoCxFin.rdprtFechCxFinNewPage(Sender: TObject;
  Pagina: Integer);
begin
//================================================================================================
//                                   MINAS RIO AUTO SERVICO
// FECHAMENTO DE CONTA CAIXA                                EMISSAO: 99/99/9999 99:99     PAG: 001
// CONTA CAIXA: 1 - DESCRICAO             DT. FECHAMENTO: 23/04/2016  USUARIO: 1 - NOME DO USUARIO
//================================================================================================
// MOVIMENTACOES DO CAIXA
//------------------------------------------------------------------------------------------------
//DT. MOV.   COD. MOV. DESCRICAO DO HISTORICO                          TIPO  MOEDA        VALOR
//------------------------------------------------------------------------------------------------
//14/01/2016   000001  DEBITO REFERENTE A CHEQUE                        DB   CHEQUE     000.000,00
//14/01/2016   000001  CREDITO REF CHEQUE:  000003 BD.REC: 723          CR   CHEQUE     000.000,00
//14/01/2016   000001  DEBITO REF DEPOSITO CHQ.REC 017119 BD.DEP: 20    DB   CHEQUE     000.000,00
//14/01/2016   000001  CREDITO REF TRANS.BANC. BD.REC: 712              CR   TRANS.BANC 000.000,00
//14/01/2016   000001  DEBITO REF DINHEIRO BD.PAG: 40                   CR   DINHEIRO   000.000,00
//                                                                   -----------------------------
//																   (+) CREDITOS =   0.000.000,00
//																   (-)  DEBITOS =   0.000.000,00
//																   (=)    SALDO =   0.000.000,00
//================================================================================================
// RESUMO VALORES EM CAIXA
//------------------------------------------------------------------------------------------------
//MOEDA          VLR CREDITO        VLR DEBITO         VLR SALDO     VLR EM CAIXA        DIFERENCA
//DINHEIRO      0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//CHEQUE        0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//TRANS.BANC    0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//CARTAO        0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//------------------------------------------------------------------------------------------------
//TOTALIZADO =  0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//================================================================================================
// CHEQUES EM CAIXA
//------------------------------------------------------------------------------------------------
//ST  CODIGO NUMERO  CLIENTE RAZAO SOCIAL / NOME      DT. EMISSAO  DT. VENCTO  PRAZO         VALOR
//------------------------------------------------------------------------------------------------
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//                                                         ---------------------------------------
//                                                         NR. CHEQUES: 0.000 TOTAL: 0.000.000,00
//================================================================================================

  rdprtFechCxFin.Impf(1, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  rdprtFechCxFin.Impf(3, 02, 'FECHAMENTO DE CONTA CAIXA', [negrito]);
  rdprtFechCxFin.Imp(3, 42, 'DT.FECHAMENTO: ' + FormatDateTime('DD/MM/YYYY', DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime));
  rdprtFechCxFin.Imp(3, 72, 'EMISSAO: ' + FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprtFechCxFin.Imp(4, 2, copy('CONTA CAIXA: ' + DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsString + ' - ' + UClassCaixa.RetornaDadosCaixa(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger).PCaxNome, 01, 39));
  rdprtFechCxFin.Imp(4, 42, 'USUARIO: ' + Copy(IntToStr(TGlobal.GetInstance.UsuId) + ' - ' + TGlobal.GetInstance.UsuNome, 01, 37) );
  rdprtFechCxFin.Imp(4, 89, 'PAG: ' + FormatFloat('000', Pagina)); // aqui é método de contagem de páginas
  rdprtFechCxFin.LinhaH(5, 1, 96, 0, True); //Imprime linha separando

  Linha := 6;

end;

end.
