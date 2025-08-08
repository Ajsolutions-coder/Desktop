unit UDMComplemento;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMComplemento = class(TDataModule)
    fdtrnsComplemento: TFDTransaction;
    fdqryLISTA_COMPLEMENTO: TFDQuery;
    dsLISTA_COMPLEMENTO: TDataSource;
    fdqryLISTA_COMPLEMENTOCOM_EMPRESA: TIntegerField;
    fdqryLISTA_COMPLEMENTOCOM_ID: TIntegerField;
    fdqryLISTA_COMPLEMENTOCOM_DESCRICAO: TStringField;
    fdqryLISTA_COMPLEMENTOCOM_STATUS: TStringField;
    fdqryTB_COMPLEMENTO: TFDQuery;
    fdqryTB_COMPLEMENTOCOM_EMPRESA: TIntegerField;
    fdqryTB_COMPLEMENTOCOM_ID: TIntegerField;
    fdqryTB_COMPLEMENTOCOM_DESCRICAO: TStringField;
    fdqryTB_COMPLEMENTOCOM_STATUS: TStringField;
    dsTB_COMPLEMENTO: TDataSource;
    fdqryLISTA_COMPLEMENTOCOM_VALOR: TBCDField;
    fdqryTB_COMPLEMENTOCOM_VALOR: TBCDField;
    fdqryPESQUISA_COMPLEMENTO: TFDQuery;
    dsPESQUISA_COMPLEMENTO: TDataSource;
    fdqryPESQUISA_COMPLEMENTOCOM_EMPRESA: TIntegerField;
    fdqryPESQUISA_COMPLEMENTOCOM_ID: TIntegerField;
    fdqryPESQUISA_COMPLEMENTOCOM_DESCRICAO: TStringField;
    fdqryPESQUISA_COMPLEMENTOCOM_VALOR: TBCDField;
    fdqryPESQUISA_COMPLEMENTOSTATUS: TStringField;
    fdqryTB_COMPLEMENTOCOM_FOTO: TStringField;
    fdqryLISTA_COMPLEMENTOCOM_FOTO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMComplemento: TDMComplemento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
