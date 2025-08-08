unit UDMMovProdutoTipo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMMovProdutoTipo = class(TDataModule)
    fdtrnsMovProdutoTipo: TFDTransaction;
    fdqryPESQUISA_MOV_PRODUTO_TIPO: TFDQuery;
    fdqryTB_MOV_PRODUTO_TIPO: TFDQuery;
    dsTB_MOV_PRODUTO_TIPO: TDataSource;
    fdqryTB_MOV_PRODUTO_TIPOMVPT_EMPRESA: TIntegerField;
    fdqryTB_MOV_PRODUTO_TIPOMVPT_ID: TIntegerField;
    fdqryTB_MOV_PRODUTO_TIPOMVPT_DESCRICAO: TStringField;
    fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_EMPRESA: TIntegerField;
    fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_ID: TIntegerField;
    fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMMovProdutoTipo: TDMMovProdutoTipo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
