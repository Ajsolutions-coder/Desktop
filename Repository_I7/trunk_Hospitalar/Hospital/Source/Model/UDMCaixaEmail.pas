unit UDMCaixaEmail;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, ACBrBase, ACBrMail;

type
  TDMCaixaEmail = class(TDataModule)
    fdtrnsCaixaEmail: TFDTransaction;
    fdqryLISTA_CX_EMAIL: TFDQuery;
    dsLISTA_CX_EMAIL: TDataSource;
    fdqryTB_CX_EMAIL: TFDQuery;
    dsTB_CX_EMAIL: TDataSource;
    fdqryLISTA_CX_EMAILCXE_ID: TIntegerField;
    fdqryLISTA_CX_EMAILCXE_DATA_ENVIO: TSQLTimeStampField;
    fdqryLISTA_CX_EMAILCXE_ASSUNTO: TStringField;
    fdqryLISTA_CX_EMAILUSU_NOME: TStringField;
    fdqryTB_CX_EMAILCXE_EMPRESA: TIntegerField;
    fdqryTB_CX_EMAILCXE_ID: TIntegerField;
    fdqryTB_CX_EMAILCXE_EMAIL: TStringField;
    fdqryTB_CX_EMAILCXE_DATA_ENVIO: TSQLTimeStampField;
    fdqryTB_CX_EMAILCXE_USUARIO: TIntegerField;
    fdqryTB_CX_EMAILCXE_ASSUNTO: TStringField;
    fdqryLISTA_ENVIADOS: TFDQuery;
    dsLISTA_ENVIADOS: TDataSource;
    fdqryLISTA_ENVIADOSCXEE_CLIENTE: TIntegerField;
    fdqryLISTA_ENVIADOSCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_ENVIADOSCLI_EMAIL: TStringField;
    fdqryLISTA_CLIENTES: TFDQuery;
    dsLISTA_CLIENTES: TDataSource;
    fdqryLISTA_CLIENTESCLI_ID: TIntegerField;
    fdqryLISTA_CLIENTESCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CLIENTESCLI_EMAIL: TStringField;
    AcBrMail: TACBrMail;
    fdqryLISTA_ENVIADOSCXEE_ENVIADO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCaixaEmail: TDMCaixaEmail;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
