unit UDMMovimentoCaixa;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, frxClass,
  frxDBSet;

type
  TDMMovimentoCaixa = class(TDataModule)
    fdtrnsMovimentoCaixa: TFDTransaction;
    fdqryTB_MOVIMENTO_CAIXA: TFDQuery;
    fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery;
    dsTB_MOVIMENTO_CAIXA: TDataSource;
    dsLISTA_MOVIMENTO_CAIXA: TDataSource;
    fdqryTB_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_ID: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField;
    fdqryTB_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField;
    fdqryTB_MOVIMENTO_CAIXAMOV_VALOR: TBCDField;
    fdqryTB_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField;
    fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField;
    fdqryTB_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField;
    fdqryTB_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField;
    fdqryTB_MOVIMENTO_CAIXAMOV_STATUS: TStringField;
    fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField;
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
    fdqryTB_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField;
    fdqryTB_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_CLIENTE: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_FORNECEDOR: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXACAX_DESCRICAO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAUSU_NOME: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField;
    fdqryTB_MOVIMENTO_CAIXAMOV_CONTA_CAIXA: TIntegerField;
    fdqryREL_MOV_CAIXA: TFDQuery;
    frxdbdtstRelMovCaixa: TfrxDBDataset;
    frxREL_SALDO_CONTA: TfrxReport;
    fdqryREL_MOV_CONTA: TFDQuery;
    frxdbRelMovConta: TfrxDBDataset;
    fdqryREL_MOV_CONTACBC_EMPRESA: TIntegerField;
    fdqryREL_MOV_CONTACBC_BANCO_AGENCIA: TStringField;
    fdqryREL_MOV_CONTACBC_TITULAR: TStringField;
    fdqryREL_MOV_CX_DIARIO: TFDQuery;
    frxdbRelMovCxDiario: TfrxDBDataset;
    frxREL_SALDO_DIARIO: TfrxReport;
    fdqryREL_MOV_CX_DIARIOEMPRESA: TIntegerField;
    fdqryREL_MOV_CX_DIARIODATA_VCTO: TDateField;
    fdqryREL_MOV_CX_DIARIOVLR_RECEBER: TBCDField;
    fdqryREL_MOV_CX_DIARIOVLR_CH_EMITIDO: TBCDField;
    fdqryREL_MOV_CX_DIARIOVLR_A_PAGAR: TBCDField;
    fdqryREL_MOV_CX_DIARIOVLR_SALDO_DIA: TBCDField;
    fdqryREL_MOV_CX_DIARIOVLR_SALDO_ACUMULADO: TBCDField;
    fdqryREL_MOV_CONTACBC_NUMERO_CONTA: TStringField;
    fdqryREL_MOV_CONTACBC_BANCO: TStringField;
    fdqryREL_MOV_CONTAVALOR_REALIZADO_CONTA: TBCDField;
    fdqryREL_MOV_CONTAVALOR_PREVISTO_CONTA: TBCDField;
    fdqryREL_MOV_CAIXAMOV_EMPRESA: TIntegerField;
    fdqryREL_MOV_CAIXAMOV_CAIXA: TIntegerField;
    fdqryREL_MOV_CAIXACAX_DESCRICAO: TStringField;
    fdqryREL_MOV_CAIXAVALOR_REALIZADO: TFMTBCDField;
    fdqryREL_MOV_CAIXAVALOR_PREVISTO: TFMTBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMMovimentoCaixa: TDMMovimentoCaixa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
