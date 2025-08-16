unit UDMProdMarca;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMProdMarca = class(TDataModule)
    fdtrnsProdMarca: TFDTransaction;
    fdqryLISTA_MARCA: TFDQuery;
    fdqryTB_MARCA: TFDQuery;
    dsLISTA_MARCA: TDataSource;
    dsTB_MARCA: TDataSource;
    fdqryLISTA_MARCAPMAR_EMPRESA: TIntegerField;
    fdqryLISTA_MARCAPMAR_ID: TIntegerField;
    fdqryLISTA_MARCAPMAR_DESCRICAO: TStringField;
    fdqryTB_MARCAPMAR_EMPRESA: TIntegerField;
    fdqryTB_MARCAPMAR_ID: TIntegerField;
    fdqryTB_MARCAPMAR_DESCRICAO: TStringField;
    fdqryTB_MARCAPMAR_APLICA_AJUSTE: TStringField;
    fdqryPESQUISAR_MARCA: TFDQuery;
    fdqryPESQUISAR_MARCAPMAR_ID: TIntegerField;
    fdqryPESQUISAR_MARCAPMAR_DESCRICAO: TStringField;
    fdqryPESQUISAR_MARCAPMAR_EMPRESA: TIntegerField;
    dsPESQUISAR_MARCA: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdMarca: TDMProdMarca;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
