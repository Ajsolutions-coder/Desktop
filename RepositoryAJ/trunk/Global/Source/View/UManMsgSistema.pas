unit UManMsgSistema;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMemo,
  cxTextEdit, cxDBEdit, db;

type
  TfrmManMsgSistema = class(TFrmManPadrao)
    grpLicenca: TGroupBox;
    Label33: TLabel;
    dbcbbMSG_STATUS: TJvDBComboBox;
    dbedtMSG_DT_INICIAL: TJvDBDateEdit;
    dbcbbMSG_TIPO_SISTEMA: TJvDBComboBox;
    Label1: TLabel;
    Label2: TLabel;
    dbedtMSG_DT_FINAL: TJvDBDateEdit;
    Label3: TLabel;
    Label23: TLabel;
    dbedtMSG_REVENDA: TJvDBComboEdit;
    btnIncluirGrupo: TSpeedButton;
    edtNomeRevenda: TcxTextEdit;
    grpMoticoCancelamento: TGroupBox;
    dbedtMSG_DESCRICAO: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure ApplicationEventsException(Sender: TObject; E: Exception);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtMSG_REVENDAButtonClick(Sender: TObject);
    procedure dbedtMSG_REVENDAExit(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    procedure CarregarDadosrevenda;
  public
    { Public declarations }
  end;

var
  frmManMsgSistema: TfrmManMsgSistema;

implementation

uses
  UDMLicencas, UntPesquisar, UClassGlobal, UClassLicencas, UManRevenda;

{$R *.dfm}

procedure TfrmManMsgSistema.AjustarControlesTela;
begin
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

  if (Acao = 'I') or (Acao = 'A') then
    dbcbbMSG_TIPO_SISTEMA.SetFocus;

  if (Acao = 'I') then
  begin
    DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_STATUS.AsString := 'A';
    DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_SELECIONADO.AsString := 'N';
  end;

  if (Acao = 'A') then
    CarregarDadosrevenda;
end;

procedure TfrmManMsgSistema.ApplicationEventsException(Sender: TObject;
  E: Exception);
begin
  inherited;
  MessageDlg(E.Message, mtWarning, [mbOK], 0);
  Self.Close;
end;

procedure TfrmManMsgSistema.btnCancelarClick(Sender: TObject);
begin
  inherited;
  DMLicencas.fdqryLISTA_MSG_SISTEMA.Cancel;
  Self.Close;
end;

procedure TfrmManMsgSistema.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (DMLicencas.fdqryLISTA_MSG_SISTEMA.State in [dsInsert, dsEdit]) then
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Post;
  if DMLicencas.fdtrnsBase.Active then
    DMLicencas.fdtrnsBase.Commit;
  Self.Close;
end;

procedure TfrmManMsgSistema.btnIncluirGrupoClick(Sender: TObject);
begin
  inherited;
  try
    DMLicencas.fdqryLISTA_REVENDA.Insert;
    frmManRevenda := TfrmManRevenda.Create(Self, 'I', ParametroAbertura);
    frmManRevenda.ShowModal;
  finally
    frmManRevenda.Release;
  end;
end;

procedure TfrmManMsgSistema.CarregarDadosrevenda;
var
  vRevenda: TRevenda;
begin
  edtNomeRevenda.Clear;
  if (dbedtMSG_REVENDA.Text = EmptyStr) then
    Exit;
  vRevenda := UClassLicencas.RetornarDadosRevenda(StrToInt(dbedtMSG_REVENDA.Text));
  try
    if (vRevenda.RevId = 0) then
    begin
      edtNomeRevenda.Clear;
      dbedtMSG_REVENDA.Clear;
      raise Exception.Create('Revenda informada não existe.');
    end;
    edtNomeRevenda.Text := vRevenda.RevNome;
  finally
    FreeAndNil(vRevenda);
  end;
end;

procedure TfrmManMsgSistema.dbedtMSG_REVENDAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMLicencas.fdqryPESQUISA_REVENDA, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Revendas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_REVENDA.AsInteger := DMLicencas.fdqryPESQUISA_REVENDAREV_ID.AsInteger;
        CarregarDadosrevenda;
        dbedtMSG_REVENDA.SetFocus;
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

procedure TfrmManMsgSistema.dbedtMSG_REVENDAExit(Sender: TObject);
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

procedure TfrmManMsgSistema.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela;
end;

end.
