unit UDMTabelaPreco;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMTabelaPreco = class(TDataModule)
    fdqryLISTA_TABELA_PRECO: TFDQuery;
    fdqryTB_TABELA_PRECO: TFDQuery;
    fdtrnsctnTABELA_PRECO: TFDTransaction;
    dsLISTA_TABELA_PRECO: TDataSource;
    dsTB_TABELA_PRECO: TDataSource;
    fdqryPESQUISA_TABELA_PRECO: TFDQuery;
    dsPESQUISA_TABELA_PRECO: TDataSource;
    fdqryTB_TABELA_PRECOTBP_EMPRESA: TIntegerField;
    fdqryTB_TABELA_PRECOTBP_ID: TIntegerField;
    fdqryTB_TABELA_PRECOTBP_STATUS: TStringField;
    fdqryTB_TABELA_PRECOTBP_DESCRICAO: TStringField;
    fdqryTB_TABELA_PRECOTBP_TIPO: TStringField;
    bcdfldTB_TABELA_PRECOTBP_DESCONTO_ACRESCIMO: TBCDField;
    fdqryLISTA_TABELA_PRECOTBP_EMPRESA: TIntegerField;
    fdqryLISTA_TABELA_PRECOTBP_ID: TIntegerField;
    fdqryLISTA_TABELA_PRECOTBP_STATUS: TStringField;
    fdqryLISTA_TABELA_PRECOTBP_DESCRICAO: TStringField;
    fdqryLISTA_TABELA_PRECOTBP_TIPO: TStringField;
    bcdfldLISTA_TABELA_PRECOTBP_DESCONTO_ACRESCIMO: TBCDField;
    fdqryPESQUISA_TABELA_PRECOTBP_ID: TIntegerField;
    fdqryPESQUISA_TABELA_PRECOTBP_DESCRICAO: TStringField;
    fdqryPESQUISA_TABELA_PRECOTBP_DESCONTO_ACRESCIMO: TBCDField;
    fdqryPESQUISA_TABELA_PRECOTBP_TIPO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTabelaPreco: TDMTabelaPreco;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
