unit UDMClienteRede;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMClienteRede = class(TDataModule)
    fdtrnsClienteRede: TFDTransaction;
    fdqryLISTA_CLIENTE_REDE: TFDQuery;
    fdqryTB_CLIENTE_REDE: TFDQuery;
    dsLISTA_CLIENTE_REDE: TDataSource;
    dsTB_CLIENTE_REDE: TDataSource;
    fdqryPESQUISA_REDE_CLIENTE: TFDQuery;
    fdqryLISTA_CLIENTE_REDECLIR_ID: TIntegerField;
    fdqryLISTA_CLIENTE_REDECLIR_DESCRICAO: TStringField;
    fdqryTB_CLIENTE_REDECLIR_EMPRESA: TIntegerField;
    fdqryTB_CLIENTE_REDECLIR_ID: TIntegerField;
    fdqryTB_CLIENTE_REDECLIR_DESCRICAO: TStringField;
    fdqryPESQUISA_REDE_CLIENTECLIR_ID: TIntegerField;
    fdqryPESQUISA_REDE_CLIENTECLIR_DESCRICAO: TStringField;
    dsPESQUISA_REDE_CLIENTE: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMClienteRede: TDMClienteRede;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
