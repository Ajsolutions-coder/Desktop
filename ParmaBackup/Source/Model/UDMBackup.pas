unit UDMBackup;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMBackup = class(TDataModule)
    fdtrnsBackup: TFDTransaction;
    fdqryTB_CONFIGURA: TFDQuery;
    dsTB_CONFIGURA: TDataSource;
    fdqryTB_CONFIGURACON_SERVER: TStringField;
    fdqryTB_CONFIGURACON_USER_NAME: TStringField;
    fdqryTB_CONFIGURACON_PASSWORD: TStringField;
    fdqryTB_CONFIGURACON_PORTA: TIntegerField;
    fdqryTB_CONFIGURACON_DIAS_ARMAZENAR: TIntegerField;
    fdqryTB_CONFIGURACON_DATABASE: TStringField;
    fdqryTB_CONFIGURACON_BACKUP: TStringField;
    fdqryTB_CONFIGURACON_CLOUD: TStringField;
    fdqryTB_CONFIGURACON_BUCKET: TStringField;
    fdqryTB_CONFIGURACON_BUCKET_PASTA: TStringField;
    fdqryTB_CONFIGURACON_INICIAR_WINDOWS: TStringField;
    fdqryTB_CONFIGURACON_EMPRESA: TIntegerField;
    fdqryTB_CONFIGURACON_PROTOCOLO: TStringField;
    fdqryTB_AGENDA_DIA: TFDQuery;
    dsTB_AGENDA_DIA: TDataSource;
    fdqryTB_AGENDA_DIAAGE_EMPRESA: TIntegerField;
    fdqryTB_AGENDA_DIAAGE_SEGUNDA: TStringField;
    fdqryTB_AGENDA_DIAAGE_TERCA: TStringField;
    fdqryTB_AGENDA_DIAAGE_QUARTA: TStringField;
    fdqryTB_AGENDA_DIAAGE_QUINTA: TStringField;
    fdqryTB_AGENDA_DIAAGE_SEXTA: TStringField;
    fdqryTB_AGENDA_DIAAGE_SABADO: TStringField;
    fdqryTB_AGENDA_DIAAGE_DOMINGO: TStringField;
    fdqryLISTA_AGENDA_HORA: TFDQuery;
    dsLISTA_AGENDA_HORA: TDataSource;
    fdqryLISTA_AGENDA_HORAHOR_EMPRESA: TIntegerField;
    fdqryLISTA_AGENDA_HORAHOR_HORA: TTimeField;
    fdqryLISTA_EMAIL: TFDQuery;
    dsLISTA_EMAIL: TDataSource;
    fdqryLISTA_EMAILEMA_EMAIL: TStringField;
    fdqryLISTA_AUDITORIA: TFDQuery;
    dsLISTA_AUDITORIA: TDataSource;
    fdqryLISTA_AUDITORIAAUD_EMPRESA: TIntegerField;
    fdqryLISTA_AUDITORIAAUD_ID: TIntegerField;
    fdqryLISTA_AUDITORIAAUD_DATA: TDateField;
    fdqryLISTA_AUDITORIAAUD_HORA: TTimeField;
    fdqryLISTA_AUDITORIAAUD_REALIZADO: TStringField;
    fdqryLISTA_AUDITORIAAUD_UPLOAD: TStringField;
    fdqryLISTA_AUDITORIAAUD_EMAIL: TStringField;
    fdqryLISTA_AUDITORIAAUD_CAMINHO_BACKUP: TStringField;
    fdqryTB_CONFIGURACON_ULTIMO_BACKUP: TSQLTimeStampField;
    fdqryTB_CONFIGURACON_DLL: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBackup: TDMBackup;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
