unit UManPedidoVendaEnviarEmail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxMemo, Vcl.Buttons, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.ExtCtrls, JvBaseEdits;

type
  TFrmManPedidoVendaEnviarEmail = class(TFrmManPadrao)
    grpDadosPedido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl3: TLabel;
    lbl17: TLabel;
    dbedtPEV_DT_EMISSAO: TJvDBDateEdit;
    dbedtPEV_ID: TcxDBTextEdit;
    dbedtPEV_CLIENTE: TcxDBTextEdit;
    grpEmail: TGroupBox;
    lbl4: TLabel;
    lbl6: TLabel;
    lbl8: TLabel;
    btnAnexar: TSpeedButton;
    btnExcluirAnexo: TSpeedButton;
    mmoMensagem: TcxMemo;
    edtAssunto: TcxTextEdit;
    mmoListaAnexos: TcxMemo;
    grpDestinatario: TGroupBox;
    btnIncluirDestinatario: TSpeedButton;
    btnExcluiDestinatario: TSpeedButton;
    mmoListaDestinatarios: TcxMemo;
    edtDestinatarioEmail: TcxTextEdit;
    dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit;
    dbcbbPEV_STATUS: TJvDBComboBox;
    dbedtPEV_VALOR_TOTAL: TJvDBCalcEdit;
    Label27: TLabel;
    dlgOpen: TOpenDialog;
    procedure FormShow(Sender: TObject);
    procedure btnIncluirDestinatarioClick(Sender: TObject);
    procedure btnExcluiDestinatarioClick(Sender: TObject);
    procedure btnExcluirAnexoClick(Sender: TObject);
    procedure btnAnexarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure BuscarEmailCliente;
    procedure AnexarPedido;
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaEnviarEmail: TFrmManPedidoVendaEnviarEmail;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassGlobal, UClassCliente, UClassPedidoVenda,
  ULoadingNFe;

procedure TFrmManPedidoVendaEnviarEmail.AnexarPedido;
var
  vAnexo: String;
begin
  vAnexo := UClassPedidoVenda.ExportarRelPDF(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);
  if FileExists(vAnexo) then
    mmoListaAnexos.Lines.Add(vAnexo);
end;

procedure TFrmManPedidoVendaEnviarEmail.btnAnexarClick(Sender: TObject);
begin
  inherited;
  dlgOpen.Title := 'Selecione um arquivo para ser Anexado';
  dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen.Execute then
   begin
     mmoListaAnexos.Lines.Add(dlgOpen.FileName);
   end;
   SetForegroundWindow(Handle);
end;

procedure TFrmManPedidoVendaEnviarEmail.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManPedidoVendaEnviarEmail.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (Trim(mmoListaDestinatarios.Lines.Text) = EmptyStr)  then
    begin
      edtDestinatarioEmail.SetFocus;
      raise Exception.Create('Lista de Destinatários vazia.');
    end;
    if (Trim(mmoListaAnexos.Lines.Text) = EmptyStr)  then
    begin
      raise Exception.Create('Lista de Anexo vazia.');
    end;

    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENVIANDO PEDIDO POR EMAIL', 'E');
    try
      // Validando NF-e
      UClassPedidoVenda.EnviarPedidoEmail(Trim(edtAssunto.Text), Trim(mmoMensagem.Text), TStringList(mmoListaDestinatarios.Lines), TStringList(mmoListaAnexos.Lines));
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    MessageDlg('EMAIL ENVIADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaEnviarEmail.btnExcluiDestinatarioClick(
  Sender: TObject);
begin
  inherited;
  mmoListaDestinatarios.Lines.Delete(mmoListaDestinatarios.Lines.Count - 1);
end;

procedure TFrmManPedidoVendaEnviarEmail.btnExcluirAnexoClick(Sender: TObject);
begin
  inherited;
  mmoListaAnexos.Lines.Delete(mmoListaAnexos.Lines.Count - 1);
end;

procedure TFrmManPedidoVendaEnviarEmail.btnIncluirDestinatarioClick(
  Sender: TObject);
begin
  inherited;
  if (edtDestinatarioEmail.Text <> EmptyStr)then
    mmoListaDestinatarios.Lines.add(Trim(edtDestinatarioEmail.Text));
  edtDestinatarioEmail.Clear;
  edtDestinatarioEmail.SetFocus;
end;

procedure TFrmManPedidoVendaEnviarEmail.BuscarEmailCliente;
var
  vCliente: TCliente;
begin
  vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
  try
    if (vCliente.CliEmail <> EmptyStr) then
    begin
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
        mmoListaDestinatarios.Lines.Add(vCliente.CliEmailCotacao)
      else
        mmoListaDestinatarios.Lines.Add(vCliente.CliEmail)
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManPedidoVendaEnviarEmail.FormShow(Sender: TObject);
begin
  inherited;
  mmoListaDestinatarios.Clear;
  mmoListaAnexos.Clear;
  btnConfirmar.Caption := 'Enviar [F12]';
  btnFechar.Visible := False;
  btnConfirmar.Visible := True;
  btnCancelar.Visible := True;

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
    edtAssunto.Text := 'Orçamento: ' + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString + ' Empresa: ' + TGlobal.GetInstance.EmpFantasia
  else
    edtAssunto.Text := 'Pedido de Venda: ' + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString + ' Empresa: ' + TGlobal.GetInstance.EmpFantasia;
  BuscarEmailCliente;
  AnexarPedido;

  edtAssunto.SetFocus;
end;

end.
