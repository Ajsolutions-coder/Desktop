unit UDMTelemarketing;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMTelemarketing = class(TDataModule)
    fdtrnsTelemarketing: TFDTransaction;
    fdqryTB_TELEMARKETING: TFDQuery;
    fdqryLISTA_TELEMARKETING: TFDQuery;
    dsLISTA_TELEMARKETING: TDataSource;
    dsTB_TELEMARKETING: TDataSource;
    fdqryTB_TELEMARKETINGTMK_EMPRESA: TIntegerField;
    fdqryTB_TELEMARKETINGTMK_ID: TIntegerField;
    fdqryTB_TELEMARKETINGTMK_USUARIO: TIntegerField;
    fdqryTB_TELEMARKETINGTMK_EMISSAO: TDateField;
    fdqryTB_TELEMARKETINGTMK_HORA: TTimeField;
    fdqryTB_TELEMARKETINGTMK_CLIENTE: TIntegerField;
    fdqryTB_TELEMARKETINGTMK_OBSERVACAO: TStringField;
    fdqryTB_TELEMARKETINGTMK_MENSAGEM_ALERTA: TStringField;
    fdqryLISTA_TELEMARKETINGTMK_EMPRESA: TIntegerField;
    fdqryLISTA_TELEMARKETINGTMK_ID: TIntegerField;
    fdqryLISTA_TELEMARKETINGTMK_USUARIO: TIntegerField;
    fdqryLISTA_TELEMARKETINGTMK_EMISSAO: TDateField;
    fdqryLISTA_TELEMARKETINGTMK_HORA: TTimeField;
    fdqryLISTA_TELEMARKETINGTMK_CLIENTE: TIntegerField;
    fdqryLISTA_TELEMARKETINGTMK_OBSERVACAO: TStringField;
    fdqryLISTA_TELEMARKETINGTMK_MENSAGEM_ALERTA: TStringField;
    fdqryLISTA_TELEMARKETINGCLI_FANTASIA_APELIDO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTelemarketing: TDMTelemarketing;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
