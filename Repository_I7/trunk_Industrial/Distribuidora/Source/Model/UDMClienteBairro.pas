unit UDMClienteBairro;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMClienteBairro = class(TDataModule)
    fdtrnsClienteBairro: TFDTransaction;
    fdqryLISTA_CLIENTE_BAIRRO: TFDQuery;
    fdqryTB_CLIENTE_BAIRRO: TFDQuery;
    dsLISTA_CLIENTE_BAIRRO: TDataSource;
    dsTB_CLIENTE_BAIRRO: TDataSource;
    fdqryPESQUISA_BAIRRO_CLIENTE: TFDQuery;
    fdqryPESQUISA_BAIRRO_CLIENTECLIG_ID: TIntegerField;
    fdqryPESQUISA_BAIRRO_CLIENTECLIG_DESCRICAO: TStringField;
    fdqryLISTA_CLIENTE_BAIRROCLI_EMPRESA: TIntegerField;
    fdqryLISTA_CLIENTE_BAIRROCLI_ID: TIntegerField;
    fdqryLISTA_CLIENTE_BAIRROCLI_BAIRRO: TStringField;
    fdqryTB_CLIENTE_BAIRROCLI_EMPRESA: TIntegerField;
    fdqryTB_CLIENTE_BAIRROCLI_BAIRRO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMClienteBairro: TDMClienteBairro;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
