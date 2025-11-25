unit UDMProdLigacao;

interface

uses
  System.Classes,
  FireDAC.Comp.Client,

  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMProdLigacao = class(TDataModule)
    fdtrnsLigacao: TFDTransaction;
    fdqryLISTA_LIGACAO: TFDQuery;
    fdqryTB_LIGACAO: TFDQuery;
    dsLISTA_LIGACAO: TDataSource;
    dsTB_LIGACAO: TDataSource;
    fdqryLISTA_LIGACAOPLIG_EMPRESA: TIntegerField;
    fdqryLISTA_LIGACAOPLIG_ID: TIntegerField;
    fdqryLISTA_LIGACAOPLIG_DESCRICAO: TStringField;
    fdqryLISTA_LIGACAOPLIG_PRECO_VENDA: TBCDField;
    fdqryTB_LIGACAOPLIG_EMPRESA: TIntegerField;
    fdqryTB_LIGACAOPLIG_ID: TIntegerField;
    fdqryTB_LIGACAOPLIG_DESCRICAO: TStringField;
    fdqryTB_LIGACAOPLIG_PRECO_VENDA: TBCDField;
    fdqryLISTA_PRODUTOS: TFDQuery;
    fdqryLISTA_PRODUTOSPRD_STATUS: TStringField;
    fdqryLISTA_PRODUTOSPRD_ID: TIntegerField;
    fdqryLISTA_PRODUTOSPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTOSPRD_UN_VENDA: TStringField;
    fdqryLISTA_PRODUTOSPRD_PRECO_VENDA: TBCDField;
    fdqryLISTA_PRODUTOSPRD_TIPO_PRODUTO: TStringField;
    dsLISTA_PRODUTOS: TDataSource;
    fdqryLISTA_PRODUTOSPRD_EMPRESA: TIntegerField;
    fdqryTB_LIGACAOPLIG_DT_INI_PROM: TDateField;
    fdqryTB_LIGACAOPLIG_DT_FIM_PROM: TDateField;
    fdqryTB_LIGACAOPLIG_VALOR_PROM: TBCDField;
    fdqryLISTA_PRODUTOSPRD_DT_INI_PROM: TDateField;
    fdqryLISTA_PRODUTOSPRD_DT_FIM_PROM: TDateField;
    fdqryLISTA_PRODUTOSPRD_VALOR_PROM: TBCDField;
    fdqryLISTA_PRODUTOSPRD_PRECO_CUSTO: TBCDField;
    fdqryLISTA_PRODUTOSPRD_LUCRO: TBCDField;
    fdqryTB_LIGACAOPLIG_PRECO_CUSTO: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdLigacao: TDMProdLigacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
