unit UDMTipoApto;

interface

uses
  System.SysUtils, System.Classes, dxBase, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMTipoApto = class(TDataModule)
    fdtrnsTipoApartamento: TFDTransaction;
    fdqryLISTA_TIPO_APTO: TFDQuery;
    fdqryTB_TIPO_APTO: TFDQuery;
    dsLISTA_TIPO_APTO: TDataSource;
    dsTB_TIPO_APTO: TDataSource;
    fdqryLISTA_TIPO_APTOTAP_ID: TIntegerField;
    fdqryLISTA_TIPO_APTOTAP_DESCRICAO: TStringField;
    fdqryLISTA_TIPO_APTOTAP_ABREV: TStringField;
    fdqryTB_TIPO_APTOTAP_EMPRESA: TIntegerField;
    fdqryTB_TIPO_APTOTAP_ID: TIntegerField;
    fdqryTB_TIPO_APTOTAP_DESCRICAO: TStringField;
    fdqryTB_TIPO_APTOTAP_ABREV: TStringField;
    fdqryPESQUISA_TIPO_APTO: TFDQuery;
    dsPESQUISA_TIPO_APTO: TDataSource;
    fdqryPESQUISA_TIPO_APTOTAP_ID: TIntegerField;
    fdqryPESQUISA_TIPO_APTOTAP_DESCRICAO: TStringField;
    fdqryPESQUISA_TIPO_APTOTAP_ABREV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTipoApto: TDMTipoApto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
