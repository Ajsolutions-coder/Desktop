
unit UManLicenca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UDMLicencas, db,
  UClassLicencas, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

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
    dbedtCLI_REVENDA: TJvDBComboEdit;
    Label23: TLabel;
    edtNomeRevenda: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure ApplicationEventsException(Sender: TObject; E: Exception);
    procedure dbedtCLI_REVENDAButtonClick(Sender: TObject);
    procedure dbedtCLI_REVENDAExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosrevenda;
  public
    { Public declarations }
  end;

var
  FrmManLicenca: TFrmManLicenca;

implementation

uses
  UClassGlobal, UntPesquisar, UManRevenda;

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
  if DMLicencas.fdtrnsBase.Active then
    DMLicencas.fdtrnsBase.Commit;
  Self.Close;
end;

procedure TFrmManLicenca.CarregarDadosrevenda;
var
  vRevenda: TRevenda;
begin
  edtNomeRevenda.Clear;
  if (dbedtCLI_REVENDA.Text = EmptyStr) then
    Exit;
  vRevenda := UClassLicencas.RetornarDadosRevenda(StrToInt(dbedtCLI_REVENDA.Text));
  try
    if (vRevenda.RevId = 0) then
    begin
      edtNomeRevenda.Clear;
      dbedtCLI_REVENDA.Clear;
      raise Exception.Create('Revenda informada não existe.');
    end;
    edtNomeRevenda.Text := vRevenda.RevNome;
  finally
    FreeAndNil(vRevenda);
  end;
end;

procedure TFrmManLicenca.dbedtCLI_REVENDAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMLicencas.fdqryPESQUISA_REVENDA, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Revendas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMLicencas.fdqryLISTA_CLIENTESCLI_REVENDA.AsInteger := DMLicencas.fdqryPESQUISA_REVENDAREV_ID.AsInteger;
        CarregarDadosrevenda;
        dbedtCLI_REVENDA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManLicenca.dbedtCLI_REVENDAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosrevenda;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManLicenca.FormShow(Sender: TObject);
begin
  inherited;
  CarregarDadosrevenda;
end;

end.
