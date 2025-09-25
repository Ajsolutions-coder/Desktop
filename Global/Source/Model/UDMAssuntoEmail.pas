unit UDMAssuntoEmail;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMAssuntoEmail = class(TDataModule)
    fdtrnsAssuntoEmail: TFDTransaction;
    fdqryLISTA_ASSUNTO_EMAIL: TFDQuery;
    dsLISTA_ASSUNTO_EMAIL: TDataSource;
    fdqryLISTA_ASSUNTO_EMAILMAIL_ID: TIntegerField;
    fdqryLISTA_ASSUNTO_EMAILMAIL_ASSUNTO: TStringField;
    fdqryLISTA_ASSUNTO_EMAILMAIL_MENSAGEM: TStringField;
    fdqryLISTA_ASSUNTO_EMAILMAIL_TABELA: TStringField;
    fdqryLISTA_ASSUNTO_EMAILMAIL_TABELA_DESC: TStringField;
    fdqryLISTA_ASSUNTO_EMAILMAIL_STATUS: TStringField;
    fdqryPESQUISA_ASSUNTO_EMAIL: TFDQuery;
    fdqryPESQUISA_ASSUNTO_EMAILMAIL_ID: TIntegerField;
    fdqryPESQUISA_ASSUNTO_EMAILMAIL_ASSUNTO: TStringField;
    fdqryPESQUISA_ASSUNTO_EMAILMAIL_MENSAGEM: TStringField;
    fdqryPESQUISA_ASSUNTO_EMAILMAIL_TABELA: TStringField;
    fdqryPESQUISA_ASSUNTO_EMAILMAIL_TABELA_DESC: TStringField;
    fdqryPESQUISA_ASSUNTO_EMAILMAIL_STATUS: TStringField;
    dsPESQUISA_ASSUNTO_EMAIL: TDataSource;
    fdqryTB_ASSUNTO_EMAIL: TFDQuery;
    fdqryTB_ASSUNTO_EMAILMAIL_ID: TIntegerField;
    fdqryTB_ASSUNTO_EMAILMAIL_ASSUNTO: TStringField;
    fdqryTB_ASSUNTO_EMAILMAIL_MENSAGEM: TStringField;
    fdqryTB_ASSUNTO_EMAILMAIL_TABELA: TStringField;
    fdqryTB_ASSUNTO_EMAILMAIL_TABELA_DESC: TStringField;
    fdqryTB_ASSUNTO_EMAILMAIL_STATUS: TStringField;
    dsTB_ASSUNTO_EMAIL: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMAssuntoEmail: TDMAssuntoEmail;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
