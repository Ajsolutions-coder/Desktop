unit UDMMovimentoCaixa;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet;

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
