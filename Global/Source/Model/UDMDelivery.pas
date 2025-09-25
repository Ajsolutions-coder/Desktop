unit UDMDelivery;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMDelivery = class(TDataModule)
    fdtrnsDelivery: TFDTransaction;
    fdqryLISTA_DELIVERY: TFDQuery;
    fdqryTB_DELIVERY: TFDQuery;
    dsLISTA_DELIVERY: TDataSource;
    dsTB_DELIVERY: TDataSource;
    fdqryLISTA_DELIVERYDEL_ID: TIntegerField;
    fdqryLISTA_DELIVERYDEL_NOME: TStringField;
    fdqryLISTA_DELIVERYDEL_STATUS: TStringField;
    fdqryTB_DELIVERYDEL_EMPRESA: TIntegerField;
    fdqryTB_DELIVERYDEL_ID: TIntegerField;
    fdqryTB_DELIVERYDEL_NOME: TStringField;
    fdqryTB_DELIVERYDEL_IMAGEM: TStringField;
    fdqryTB_DELIVERYDEL_STATUS: TStringField;
    fdqryTB_DELIVERYDEL_TIPO: TStringField;
    fdqryTB_DELIVERYDEL_DESCONTO_ACRESCIMO: TBCDField;
    fdqryLISTA_DELIVERYDEL_TIPO: TStringField;
    fdqryLISTA_DELIVERYDEL_DESCONTO_ACRESCIMO: TBCDField;
    fdqryLISTA_PLATAFORMA_ITEM: TFDQuery;
    dsTABELA_PLATAFORMA_ITEM: TDataSource;
    fdqryLISTA_PLATAFORMA_ITEMPLI_EMPRESA: TIntegerField;
    fdqryLISTA_PLATAFORMA_ITEMPLI_PLATAFORMA: TIntegerField;
    fdqryLISTA_PLATAFORMA_ITEMPLI_PRODUTO: TIntegerField;
    fdqryLISTA_PLATAFORMA_ITEMPLI_PRECO_VENDA: TBCDField;
    fdqryLISTA_PLATAFORMA_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTO_ALTERAR: TFDQuery;
    fdqryLISTA_PRODUTO_ALTERARPRD_EMPRESA: TIntegerField;
    fdqryLISTA_PRODUTO_ALTERARPRD_COD_BARRAS: TStringField;
    fdqryLISTA_PRODUTO_ALTERARPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTO_ALTERARPRD_GRUPO: TIntegerField;
    fdqryLISTA_PRODUTO_ALTERARPRD_SUBGRUPO: TIntegerField;
    fdqryLISTA_PRODUTO_ALTERARPRD_MARCA: TIntegerField;
    fdqryLISTA_PRODUTO_ALTERARPRD_PRECO_VENDA: TBCDField;
    dsLISTA_PRODUTO_ALTERAR: TDataSource;
    fdqryLISTA_PRODUTO_ALTERARPRD_ID: TIntegerField;
    fdqryLISTA_PRODUTO_ALTERARPRD_PRECO_VENDA_VAREJO: TBCDField;
    fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMDelivery: TDMDelivery;

implementation

uses
  UDMBase, UClassGlobal;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
