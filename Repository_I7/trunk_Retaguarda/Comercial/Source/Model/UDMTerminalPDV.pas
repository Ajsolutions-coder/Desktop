unit UDMTerminalPDV;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMTerminalPDV = class(TDataModule)
    fdtrnsTerminalPDV: TFDTransaction;
    fdqryLISTA_TERMINA_PDV: TFDQuery;
    fdqryTB_TERMINAL_PDV: TFDQuery;
    dsLISTA_TERMINAL_PDV: TDataSource;
    dsTB_TERMINAL_PDV: TDataSource;
    fdqryLISTA_TERMINA_PDVTPDV_EMPRESA: TIntegerField;
    fdqryLISTA_TERMINA_PDVTPDV_ID: TIntegerField;
    fdqryLISTA_TERMINA_PDVTPDV_NOME: TStringField;
    fdqryLISTA_TERMINA_PDVTPDV_IP: TStringField;
    fdqryTB_TERMINAL_PDVTPDV_EMPRESA: TIntegerField;
    fdqryTB_TERMINAL_PDVTPDV_ID: TIntegerField;
    fdqryTB_TERMINAL_PDVTPDV_NOME: TStringField;
    fdqryTB_TERMINAL_PDVTPDV_IP: TStringField;
    fdqryLISTA_TERMINA_PDVTPDV_CAMINHO: TStringField;
    fdqryTB_TERMINAL_PDVTPDV_CAMINHO: TStringField;
    fdqryTB_TERMINAL_PDVTPDV_STATUS_SINCRONIZACAO: TStringField;
    fdqryLISTA_TERMINA_PDVTPDV_STATUS_SINCRONIZACAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTerminalPDV: TDMTerminalPDV;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
