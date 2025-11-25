unit UDMComissionado;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMComissionado = class(TDataModule)
    fdtrnsComissionado: TFDTransaction;
    fdqryLISTA_COMISSIONADO: TFDQuery;
    fdqryTB_COMISSIONADO: TFDQuery;
    dsLISTA_COMISSIONADO: TDataSource;
    dsTB_COMISSIONADO: TDataSource;
    fdqryLISTA_COMISSIONADOCOM_EMPRESA: TIntegerField;
    fdqryLISTA_COMISSIONADOCOM_ID: TIntegerField;
    fdqryLISTA_COMISSIONADOCOM_NOME_DESC: TStringField;
    fdqryTB_COMISSIONADOCOM_EMPRESA: TIntegerField;
    fdqryTB_COMISSIONADOCOM_ID: TIntegerField;
    fdqryTB_COMISSIONADOCOM_NOME_DESC: TStringField;
    fdqryPESQUISA_COMISSIONADO: TFDQuery;
    dsPESQUISA_COMISSIONADO: TDataSource;
    fdqryPESQUISA_COMISSIONADOCOM_EMPRESA: TIntegerField;
    fdqryPESQUISA_COMISSIONADOCOM_ID: TIntegerField;
    fdqryPESQUISA_COMISSIONADOCOM_NOME_DESC: TStringField;
    fdqryRelComissionado: TFDQuery;
    fdqryRelComissionadoCOM_EMPRESA: TIntegerField;
    fdqryRelComissionadoCOM_ID: TIntegerField;
    fdqryRelComissionadoCOM_NOME_DESC: TStringField;
    fdqryRelComissionadoQTD_ORCAMENTO: TIntegerField;
    fdqryRelComissionadoVALOR_ORCAMENTO: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMComissionado: TDMComissionado;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
