unit UDMNFCeConfig;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMNFCeConfig = class(TDataModule)
    fdtrnsNFCeConfig: TFDTransaction;
    fdqryLISTA_NFCE_CONF: TFDQuery;
    fdqryLISTA_NFCE_CONFNFCEC_STATUS: TStringField;
    fdqryLISTA_NFCE_CONFNFCEC_ID: TIntegerField;
    fdqryLISTA_NFCE_CONFNFCEC_SERIE: TStringField;
    fdqryLISTA_NFCE_CONFNFCEC_DESCRICAO: TStringField;
    fdqryLISTA_NFCE_CONFNFCEC_DATA_CADASTRO: TDateField;
    dsLISTA_NFCE_CONF: TDataSource;
    dsTB_NFCE_CONF: TDataSource;
    fdqryTB_NFCE_CONF: TFDQuery;
    fdqryTB_NFCE_CONFNFCEC_EMPRESA: TIntegerField;
    fdqryTB_NFCE_CONFNFCEC_ID: TIntegerField;
    fdqryTB_NFCE_CONFNFCEC_SERIE: TStringField;
    fdqryTB_NFCE_CONFNFCEC_DESCRICAO: TStringField;
    fdqryTB_NFCE_CONFNFCEC_STATUS: TStringField;
    fdqryTB_NFCE_CONFNFCEC_DATA_CADASTRO: TDateField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNFCeConfig: TDMNFCeConfig;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
