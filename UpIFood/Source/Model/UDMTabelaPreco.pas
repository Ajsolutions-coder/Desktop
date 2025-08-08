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
    fdtrnsctnTABELA_PRECO: TFDTransaction;
    fdqryPESQUISA_TABELA_PRECO: TFDQuery;
    dsPESQUISA_TABELA_PRECO: TDataSource;
    fdqryPESQUISA_TABELA_PRECOTBP_ID: TIntegerField;
    fdqryPESQUISA_TABELA_PRECOTBP_DESCRICAO: TStringField;
    fdqryPESQUISA_TABELA_PRECOTBP_DESCONTO_ACRESCIMO: TBCDField;
    fdqryPESQUISA_TABELA_PRECOTBP_TIPO: TStringField;
    fdqryPESQUISA_TABELA_PRECOTBP_STATUS: TStringField;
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
