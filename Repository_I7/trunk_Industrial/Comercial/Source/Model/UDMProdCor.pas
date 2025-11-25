unit UDMProdCor;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMProdCor = class(TDataModule)
    fdtrnsProdCor: TFDTransaction;
    fdqryLISTA_COR: TFDQuery;
    fdqryTB_COR: TFDQuery;
    dsLISTA_COR: TDataSource;
    dsTB_COR: TDataSource;
    fdqryLISTA_CORPCOR_EMPRESA: TIntegerField;
    fdqryLISTA_CORPCOR_ID: TIntegerField;
    fdqryLISTA_CORPCOR_DESCRICAO: TStringField;
    fdqryTB_CORPCOR_EMPRESA: TIntegerField;
    fdqryTB_CORPCOR_ID: TIntegerField;
    fdqryTB_CORPCOR_DESCRICAO: TStringField;
    fdqryLISTA_CORPCOR_STATUS: TStringField;
    fdqryTB_CORPCOR_STATUS: TStringField;
    fdqryPESQUISA_COR: TFDQuery;
    fdqryPESQUISA_CORPCOR_ID: TIntegerField;
    fdqryPESQUISA_CORPCOR_DESCRICAO: TStringField;
    dsPESQUISA_COR: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdCor: TDMProdCor;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
