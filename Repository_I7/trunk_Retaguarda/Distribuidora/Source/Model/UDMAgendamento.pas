unit UDMAgendamento;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMAgendamento = class(TDataModule)
    fdtrnsAgendamento: TFDTransaction;
    fdqryLISTA_AGENDAMENTO: TFDQuery;
    fdqryTB_AGENDAMENTO: TFDQuery;
    dsLISTA_AGENDAMENTO: TDataSource;
    dsTB_AGENDAMENTO: TDataSource;
    fdqryTB_AGENDAMENTOAGD_EMPRESA: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_ID: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_CLIENTE: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_RESOURCEID: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_PARENTID: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_STATE: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_ACTUALFINISH: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_ACTUALSTART: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_EVENTTYPE: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_LABELCOLOR: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_MESSAGE: TStringField;
    fdqryTB_AGENDAMENTOAGD_OPTIONS: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_RECURRENCEINDEX: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_RECURRENCEINFO: TBlobField;
    fdqryTB_AGENDAMENTOAGD_REMINDERDATE: TSQLTimeStampField;
    fdqryTB_AGENDAMENTOAGD_REMINDERMINUTESBEFORESTART: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_REMINDERRESOURCESDATA: TBlobField;
    fdqryTB_AGENDAMENTOAGD_TASKCOMPLETEFIELD: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_TASKINDEXFIELD: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_TASKLINKSFIELD: TBlobField;
    fdqryTB_AGENDAMENTOAGD_TASKSTATUSFIELD: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_DT_AGENDAMENTO: TDateField;
    fdqryTB_AGENDAMENTOAGD_HR_AGENDAMENTO: TTimeField;
    fdqryTB_AGENDAMENTOAGD_TEMPO_ESTIMADO: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_EMPRESA: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_ID_AGE: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_CLIENTE: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_CAPTION: TStringField;
    fdqryLISTA_AGENDAMENTOAGD_LOCATION: TStringField;
    fdqryLISTA_AGENDAMENTOAGD_ACTUALSTART: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_ACTUALFINISH: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_RESOURCEID: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_PARENTID: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_TEMPO_ESTIMADO: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_START_AGE: TSQLTimeStampField;
    fdqryLISTA_AGENDAMENTOAGD_FINISH: TSQLTimeStampField;
    fdqryLISTA_AGENDAMENTOAGD_STATE: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_EVENTTYPE: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_LABELCOLOR: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_MESSAGE: TStringField;
    fdqryLISTA_AGENDAMENTOAGD_OPTIONS: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_RECURRENCEINDEX: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_RECURRENCEINFO: TBlobField;
    fdqryLISTA_AGENDAMENTOAGD_REMINDERDATE: TSQLTimeStampField;
    fdqryLISTA_AGENDAMENTOAGD_REMINDERMINUTESBEFORESTART: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_REMINDERRESOURCESDATA: TBlobField;
    fdqryLISTA_AGENDAMENTOAGD_TASKCOMPLETEFIELD: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_TASKINDEXFIELD: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_TASKLINKSFIELD: TBlobField;
    fdqryLISTA_AGENDAMENTOAGD_TASKSTATUSFIELD: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_TIPO: TStringField;
    fdqryLISTA_AGENDAMENTOAGD_TIPO: TStringField;
    fdqryTB_AGENDAMENTOAGD_STATUS: TStringField;
    fdqryTB_AGENDAMENTOAGD_START_AGE: TSQLTimeStampField;
    fdqryTB_AGENDAMENTOAGD_FINISH: TSQLTimeStampField;
    fdqryTB_AGENDAMENTOAGD_ORIGEM_AGENDAMENTO: TStringField;
    fdqryTB_AGENDAMENTOAGD_ORIGEM_ID: TIntegerField;
    fdqryLISTA_AGENDAMENTOAGD_STATUS: TStringField;
    fdqryTB_AGENDAMENTO_CONF: TFDQuery;
    dsTB_AGENDAMENTO_CONF: TDataSource;
    fdqryTB_AGENDAMENTO_CONFAGC_EMPRESA: TIntegerField;
    fdqryTB_AGENDAMENTO_CONFAGC_USUARIO: TIntegerField;
    fdqryTB_AGENDAMENTO_CONFAGC_TIPO: TStringField;
    fdqryTB_AGENDAMENTO_CONFAGC_HORA_INICIAL: TTimeField;
    fdqryTB_AGENDAMENTO_CONFAGC_HORA_FINAL: TTimeField;
    fdqryTB_AGENDAMENTO_CONFAGC_HORA_INTERVALO: TIntegerField;
    fdqryTB_AGENDAMENTOAGD_USUARIO: TIntegerField;
    fdqryLISTA_AGENDA_INI: TFDQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    StringField2: TStringField;
    StringField3: TStringField;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    IntegerField6: TIntegerField;
    IntegerField7: TIntegerField;
    IntegerField8: TIntegerField;
    SQLTimeStampField1: TSQLTimeStampField;
    SQLTimeStampField2: TSQLTimeStampField;
    IntegerField9: TIntegerField;
    IntegerField10: TIntegerField;
    IntegerField11: TIntegerField;
    StringField4: TStringField;
    IntegerField12: TIntegerField;
    IntegerField13: TIntegerField;
    BlobField1: TBlobField;
    SQLTimeStampField3: TSQLTimeStampField;
    IntegerField14: TIntegerField;
    BlobField2: TBlobField;
    IntegerField15: TIntegerField;
    IntegerField16: TIntegerField;
    BlobField3: TBlobField;
    IntegerField17: TIntegerField;
    StringField5: TStringField;
    dsLISTA_AGENDA_INI: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMAgendamento: TDMAgendamento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
