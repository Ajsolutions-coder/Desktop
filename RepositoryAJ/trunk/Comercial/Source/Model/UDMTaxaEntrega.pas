unit UDMTaxaEntrega;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDMTaxaEntrega = class(TDataModule)
    fdqryLISTA_TAXA_ENTREGA: TFDQuery;
    fdqryTB_TAXA_ENTREGA: TFDQuery;
    fdtrnsTaxaEntrega: TFDTransaction;
    dsLISTA_TAXA_ENTREGA: TDataSource;
    dsTB_TAXA_ENTREGA: TDataSource;
    fdqryPESQUISA_TAXA_ENTREGA: TFDQuery;
    dsPESQUISA_TAXA_ENTREGA: TDataSource;
    fdqryLISTA_TAXA_ENTREGATXE_EMPRESA: TIntegerField;
    fdqryLISTA_TAXA_ENTREGATXE_ID: TIntegerField;
    fdqryLISTA_TAXA_ENTREGATXE_STATUS: TStringField;
    fdqryLISTA_TAXA_ENTREGATXE_DESCRICAO: TStringField;
    fdqryLISTA_TAXA_ENTREGATXE_VALOR: TBCDField;
    fdqryTB_TAXA_ENTREGATXE_EMPRESA: TIntegerField;
    fdqryTB_TAXA_ENTREGATXE_ID: TIntegerField;
    fdqryTB_TAXA_ENTREGATXE_STATUS: TStringField;
    fdqryTB_TAXA_ENTREGATXE_DESCRICAO: TStringField;
    fdqryTB_TAXA_ENTREGATXE_VALOR: TBCDField;
    fdqryPESQUISA_TAXA_ENTREGATXE_ID: TIntegerField;
    fdqryPESQUISA_TAXA_ENTREGATXE_DESCRICAO: TStringField;
    fdqryPESQUISA_TAXA_ENTREGATXE_VALOR: TBCDField;
    fdqryREL_TAXA_ENTREGA: TFDQuery;
    fdqryREL_TAXA_ENTREGAORC_CLIENTE: TIntegerField;
    fdqryREL_TAXA_ENTREGACLI_RSOCIAL_NOME: TStringField;
    fdqryREL_TAXA_ENTREGACLI_BAIRRO: TStringField;
    fdqryREL_TAXA_ENTREGACLI_CIDADE: TStringField;
    fdqryREL_TAXA_ENTREGAORC_ENTREGADOR: TStringField;
    fdqryREL_TAXA_ENTREGAORC_TIPO_ENTREGA: TStringField;
    fdqryREL_TAXA_ENTREGAORC_TIPO_VENDA: TStringField;
    fdqryREL_TAXA_ENTREGAORC_TAXA_ENTREGA: TIntegerField;
    fdqryREL_TAXA_ENTREGATXE_DESCRICAO: TStringField;
    fdqryREL_TAXA_ENTREGAORC_ORDENAR: TStringField;
    fdqryREL_TAXA_ENTREGAORC_VALOR_TOTAL: TBCDField;
    frxdbREL_TAXA_ENTREGA: TfrxDBDataset;
    frxREL_TAXA_ENTREGA: TfrxReport;
    fdqryREL_TAXA_ENTREGAORC_VALOR_TAXA: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTaxaEntrega: TDMTaxaEntrega;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
