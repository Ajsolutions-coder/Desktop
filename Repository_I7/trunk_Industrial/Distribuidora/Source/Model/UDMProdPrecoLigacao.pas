unit UDMProdPrecoLigacao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMProdPrecoLicitacao = class(TDataModule)
    fdtrnsProdPrecoLicitacao: TFDTransaction;
    fdqryLISTA_PRECO_LICITACAO: TFDQuery;
    fdqryTB_PRECO_LICITACAO: TFDQuery;
    dsLISTA_PROD_LICITACAO: TDataSource;
    dsTB_PRECO_LICITACAO: TDataSource;
    fdqryLISTA_PRECO_LICITACAOPRPL_EMPRESA: TIntegerField;
    fdqryLISTA_PRECO_LICITACAOPRPL_ID: TIntegerField;
    fdqryLISTA_PRECO_LICITACAOPRPL_PRODUTO: TIntegerField;
    fdqryLISTA_PRECO_LICITACAOPRPL_CLIENTE: TIntegerField;
    fdqryLISTA_PRECO_LICITACAOPRPL_PRECO_VENDA: TBCDField;
    fdqryLISTA_PRECO_LICITACAOPRPL_DATA_INICIO: TDateField;
    fdqryLISTA_PRECO_LICITACAOPRPL_DATA_TERMINO: TDateField;
    fdqryTB_PRECO_LICITACAOPRPL_EMPRESA: TIntegerField;
    fdqryTB_PRECO_LICITACAOPRPL_ID: TIntegerField;
    fdqryTB_PRECO_LICITACAOPRPL_PRODUTO: TIntegerField;
    fdqryTB_PRECO_LICITACAOPRPL_CLIENTE: TIntegerField;
    fdqryTB_PRECO_LICITACAOPRPL_PRECO_VENDA: TBCDField;
    fdqryTB_PRECO_LICITACAOPRPL_DATA_INICIO: TDateField;
    fdqryTB_PRECO_LICITACAOPRPL_DATA_TERMINO: TDateField;
    fdqryTB_PRECO_LICITACAOPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRECO_LICITACAOPRD_DESCRICAO: TStringField;
    fdqryPESQUISA_PRECO_LICITACAO: TFDQuery;
    dsPESQUISA_PRECO_LICITACAO: TDataSource;
    fdqryPESQUISA_PRECO_LICITACAOPRD_EMPRESA: TIntegerField;
    fdqryPESQUISA_PRECO_LICITACAOPRD_ID: TIntegerField;
    fdqryPESQUISA_PRECO_LICITACAOPRD_STATUS: TStringField;
    fdqryPESQUISA_PRECO_LICITACAOPRD_DESCRICAO: TStringField;
    fdqryPESQUISA_PRECO_LICITACAOPRD_PRECO_VENDA: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdPrecoLicitacao: TDMProdPrecoLicitacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
