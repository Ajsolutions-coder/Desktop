unit UDMCaixa;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMCaixa = class(TDataModule)
    fdtrnsctnCaixa: TFDTransaction;
    fdqryLISTA_CAIXA: TFDQuery;
    dsLISTA_CAIXA: TDataSource;
    dsTB_CAIXA: TDataSource;
    fdqryTB_CAIXA: TFDQuery;
    fdqryLISTA_CAIXACAX_EMPRESA: TIntegerField;
    fdqryLISTA_CAIXACAX_ID: TIntegerField;
    fdqryLISTA_CAIXACAX_DESCRICAO: TStringField;
    fdqryTB_CAIXACAX_EMPRESA: TIntegerField;
    fdqryTB_CAIXACAX_ID: TIntegerField;
    fdqryTB_CAIXACAX_DESCRICAO: TStringField;
    fdqryLISTA_CAIXACAX_STATUS: TStringField;
    fdqryLISTA_CAIXACAX_TIPO: TStringField;
    fdqryTB_CAIXACAX_STATUS: TStringField;
    fdqryTB_CAIXACAX_TIPO: TStringField;
    fdqryPESQUISA_CAIXA: TFDQuery;
    fdqryPESQUISA_CAIXACAX_ID: TIntegerField;
    fdqryPESQUISA_CAIXACAX_DESCRICAO: TStringField;
    fdqryPESQUISA_CAIXACAX_TIPO: TStringField;
    fdqryLISTA_CAIXAUSU_NOME: TStringField;
    fdqryLISTA_CAIXACAX_USUARIO: TIntegerField;
    fdqryTB_CAIXACAX_USUARIO: TIntegerField;
    fdqryTB_CAIXACAX_CONTA_ATIVO: TIntegerField;
    fdqryLISTA_CAIXACAX_SISTEMA: TStringField;
    fdqryTB_CAIXACAX_SISTEMA: TStringField;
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
    fdqryTB_CAIXAVALOR_SALDO: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCaixa: TDMCaixa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

