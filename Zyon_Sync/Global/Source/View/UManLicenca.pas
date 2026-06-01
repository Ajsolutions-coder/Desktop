
unit UManLicenca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UDMLicencas, db,
  UClassLicencas;

type
  TFrmManLicenca = class(TFrmManPadrao)
    grpEmpresa: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label32: TLabel;
    Label65: TLabel;
    dbedtCLI_FANTASIA: TcxDBTextEdit;
    dbedtCLI_NOME: TcxDBTextEdit;
    dbedtCLI_CNPJ_CPF: TcxDBTextEdit;
    dbedtCLI_IE: TcxDBTextEdit;
    dbcbbCLI_CRT: TJvDBComboBox;
    dbcbbCLI_TIPO: TJvDBComboBox;
    grpEndereco: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label18: TLabel;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_CIDADE: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    dbedtCLI_CEP: TcxDBTextEdit;
    grpContato: TGroupBox;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    dbedtCLI_TELEFONE: TcxDBTextEdit;
    dbedtCLI_CELULAR: TcxDBTextEdit;
    dbedtCLI_EMAIL: TcxDBTextEdit;
    dbedtCLI_CONTATO: TcxDBTextEdit;
    dbedtCLI_UF: TcxDBTextEdit;
    grpLicenca: TGroupBox;
    Label1: TLabel;
    Label10: TLabel;
    Label13: TLabel;
    dbedtCLI_DT_LANCAMENTO: TcxDBTextEdit;
    dbedtCLI_ULTIMO_ACESSO: TcxDBTextEdit;
    dbedtCLI_SISTEMA: TcxDBTextEdit;
    Label19: TLabel;
    dbedtCLI_VERSAO: TcxDBTextEdit;
    Label33: TLabel;
    dbcbbCLI_STATUS: TJvDBComboBox;
    Label20: TLabel;
    dbedtCLI_VALIDADE: TJvDBDateEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure ApplicationEventsException(Sender: TObject; E: Exception);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManLicenca: TFrmManLicenca;

implementation

{$R *.dfm}

procedure TFrmManLicenca.ApplicationEventsException(Sender: TObject;
  E: Exception);
begin
  inherited;
  MessageDlg(E.Message, mtWarning, [mbOK], 0);
  Self.Close;
end;

procedure TFrmManLicenca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  DMLicencas.fdqryLISTA_CLIENTES.Cancel;
  Self.Close;
end;

procedure TFrmManLicenca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (DMLicencas.fdqryLISTA_CLIENTES.State in [dsInsert, dsEdit]) then
    DMLicencas.fdqryLISTA_CLIENTES.Post;
  Self.Close;
end;

end.
