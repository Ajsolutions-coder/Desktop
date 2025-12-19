unit UDMProdutoMed;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMProdutoMed = class(TDataModule)
    fdqryTB_PRODUTO_MED: TFDQuery;
    dsTB_PRODUTO_MED: TDataSource;
    fdqryTB_PRODUTO_MEDPMED_PRODUTO: TIntegerField;
    fdqryTB_PRODUTO_MEDPMED_EMPRESA: TIntegerField;
    fdqryTB_PRODUTO_MEDPMED_COD_ANVISA: TStringField;
    fdqryTB_PRODUTO_MEDPMED_MOTIVO_ISENCAO: TStringField;
    fdqryTB_PRODUTO_MEDPMED_PRECO_MAX_CONSUMIDOR: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdutoMed: TDMProdutoMed;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMProduto, UClassGlobal, UDMBase;

{$R *.dfm}

end.


