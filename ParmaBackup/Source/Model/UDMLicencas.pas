unit UDMLicencas;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Phys.MySQLDef,
  FireDAC.Phys.MySQL, Forms, Dialogs, FireDAC.VCLUI.Login, FireDAC.Comp.UI;

type
  TDMLicencas = class(TDataModule)
    fdqryLISTA_CLIENTES: TFDQuery;
    dsLISTA_CLIENTES: TDataSource;
    fdconBaseLicencas: TFDConnection;
    fdqryLISTA_CLIENTESCLI_CNPJ_CPF: TStringField;
    fdqryLISTA_CLIENTESCLI_STATUS: TStringField;
    fdqryLISTA_CLIENTESCLI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CLIENTESCLI_VALIDADE: TDateField;
    fdqryLISTA_CLIENTESCLI_ENDERECO: TStringField;
    fdqryLISTA_CLIENTESCLI_NUMERO: TStringField;
    fdqryLISTA_CLIENTESCLI_BAIRRO: TStringField;
    fdqryLISTA_CLIENTESCLI_CIDADE: TStringField;
    fdqryLISTA_CLIENTESCLI_UF: TStringField;
    fdqryLISTA_CLIENTESCLI_CEP: TStringField;
    fdqryLISTA_CLIENTESCLI_TELEFONE: TStringField;
    fdqryLISTA_CLIENTESCLI_CELULAR: TStringField;
    fdqryLISTA_CLIENTESCLI_EMAIL: TStringField;
    fdqryLISTA_CLIENTESCLI_CRT: TIntegerField;
    fdqryLISTA_CLIENTESCLI_TIPO: TStringField;
    fdqryLISTA_CLIENTESCLI_CONTATO: TStringField;
    fdqryLISTA_CLIENTESCLI_VERSAO: TStringField;
    fdqryLISTA_CLIENTESCLI_NOME: TStringField;
    fdqryLISTA_CLIENTESCLI_FANTASIA: TStringField;
    fdqryLISTA_CLIENTESCLI_IE: TStringField;
    fdqryLISTA_CLIENTESCLI_ULTIMO_ACESSO: TSQLTimeStampField;
    FDGUIxLoginDialog1: TFDGUIxLoginDialog;
    fdconTestarConexao: TFDConnection;
    fdtrnsBase: TFDTransaction;
    fdwcrsrBase: TFDGUIxWaitCursor;
    fdqryLISTA_CLIENTESCLI_SISTEMA: TStringField;
    fdqryLISTA_CLIENTESCLI_SELECIONADO: TStringField;
    fdlinkLicencas: TFDPhysMySQLDriverLink;
    fdqryLISTA_MSG_SISTEMA: TFDQuery;
    dsLISTA_MSG_SISTEMA: TDataSource;
    fdqryLISTA_CLIENTESCLI_REVENDA: TIntegerField;
    fdqryLISTA_REVENDA: TFDQuery;
    dsLISTA_REVENDA: TDataSource;
    fdqryPESQUISA_REVENDA: TFDQuery;
    dsPESQUISA_REVENDA: TDataSource;
    fdqryPESQUISA_REVENDAREV_ID: TFDAutoIncField;
    fdqryPESQUISA_REVENDAREV_NOME: TStringField;
    fdqryLISTA_REVENDAREV_ID: TFDAutoIncField;
    fdqryLISTA_REVENDAREV_NOME: TStringField;
    fdqryLISTA_REVENDAREV_SELECIONADO: TStringField;
    fdqryLISTA_REVENDAREV_STATUS: TStringField;
    fdqryLISTA_MSG_SISTEMAMSG_ID: TFDAutoIncField;
    fdqryLISTA_MSG_SISTEMAMSG_DT_INICIAL: TDateField;
    fdqryLISTA_MSG_SISTEMAMSG_DT_FINAL: TDateField;
    fdqryLISTA_MSG_SISTEMAMSG_TIPO_SISTEMA: TStringField;
    fdqryLISTA_MSG_SISTEMAMSG_STATUS: TStringField;
    fdqryLISTA_MSG_SISTEMAMSG_DESCRICAO: TStringField;
    fdqryLISTA_MSG_SISTEMAMSG_SELECIONADO: TStringField;
    fdqryLISTA_MSG_SISTEMAMSG_REVENDA: TIntegerField;
    fdqryLISTA_MSG_SISTEMAREV_NOME: TStringField;
    fdqryLISTA_CLIENTESCLI_TIPO_CLIENTE: TStringField;
    fdqryLISTA_CLIENTESREV_NOME: TStringField;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMLicencas: TDMLicencas;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

procedure TDMLicencas.DataModuleCreate(Sender: TObject);
begin
  if (fdconBaseLicencas.Connected = true) then
  begin
    MessageDlg('Conexão com o banco de dados de Seriais está ativa.  Verifique!!!', mtError, [mbOK], 0);
    Application.Terminate;
  end;
  fdconBaseLicencas.Connected := False;
  fdconBaseLicencas.Params.Values['Server']    := '';
  fdconBaseLicencas.Params.Values['User_Name'] := '';
  fdconBaseLicencas.Params.Values['Password']  := '';
  fdlinkLicencas.VendorLib := EmptyStr;
end;

end.
