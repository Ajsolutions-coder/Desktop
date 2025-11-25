unit UDMAuditoriaTablet;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMAuditoriaTablet = class(TDataModule)
    fdtrnsAuditoriaTablet: TFDTransaction;
    fdqryLISTA_AUDITORIA_TABLET: TFDQuery;
    fdqryLISTA_AUDITORIA_TABLETAUT_EMPRESA: TIntegerField;
    fdqryLISTA_AUDITORIA_TABLETAUT_ID: TIntegerField;
    fdqryLISTA_AUDITORIA_TABLETAUT_DT_SINCRONIMO: TSQLTimeStampField;
    fdqryLISTA_AUDITORIA_TABLETAUT_VENDEDOR: TIntegerField;
    fdqryLISTA_AUDITORIA_TABLETAUT_STATUS: TStringField;
    fdqryLISTA_AUDITORIA_TABLETAUT_MENSAGEM: TStringField;
    fdqryLISTA_AUDITORIA_TABLETVDR_FANTASIA_APELIDO: TStringField;
    dsLISTA_AUDITORIA_TABLET: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMAuditoriaTablet: TDMAuditoriaTablet;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
