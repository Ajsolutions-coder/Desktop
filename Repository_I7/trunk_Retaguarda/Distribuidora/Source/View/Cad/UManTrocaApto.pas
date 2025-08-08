unit UManTrocaApto;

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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TfrmManTrocaApto = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl17: TLabel;
    lbl1: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    btnIncluirConvenio: TSpeedButton;
    btnAlterarConvenio: TSpeedButton;
    Label5: TLabel;
    dbedtAP_ID: TJvDBComboEdit;
    edtDescricaoApto: TcxTextEdit;
    edtTipoApto: TcxTextEdit;
    dbedtHOS_CLIENTE: TJvDBComboEdit;
    edtNomeConvenio: TcxTextEdit;
    dbedtHOS_CONVENIO: TJvDBComboEdit;
    edtNomeCliente: TcxTextEdit;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label11: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Label12: TLabel;
    dbedtHOS_APARTAMENTO: TJvDBComboEdit;
    edtDescricaoAptoDestino: TcxTextEdit;
    edtTipoAptoDestino: TcxTextEdit;
    cxTextEdit4: TcxTextEdit;
    JvDBComboEdit2: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtHOS_APARTAMENTOButtonClick(Sender: TObject);
    procedure dbedtHOS_APARTAMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtHOS_APARTAMENTOExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosApto;
    procedure CarregarDadosAptoDestino;
    procedure CarregarDadosCliente;
    procedure MostrarApartamento;

  public
    { Public declarations }
  end;

var
  frmManTrocaApto: TfrmManTrocaApto;

implementation

{$R *.dfm}

uses UDMHospedagem, UClassGlobal, UClassHospedagem, UClassApto, UClassTipoApto,
  UClassCliente, UDMApto, UntPesquisar;

procedure TfrmManTrocaApto.AjustarControlesTela(pSituacao: string);
begin
  dbedtHOS_APARTAMENTO.SetFocus;
  DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.Clear;

  CarregarDadosCliente;
  CarregarDadosApto;
end;

procedure TfrmManTrocaApto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I') or (Acao = 'T'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Troca')+' do Apartamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassHospedagem.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSPEDAGEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTrocaApto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    UClassHospedagem.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSPEDAGEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTrocaApto.CarregarDadosApto;
var
  vApto: TApto;
  vTipoApto: TTipoApto;
begin
  edtDescricaoApto.Clear;
  edtTipoApto.Clear;
  if (dbedtAP_ID.Text = EmptyStr) then
    Exit;
  vApto := UClassApto.RetornaDadosApto(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);
  if (vApto.PAptoId <> 0)then
  begin
    edtDescricaoApto.Text := vApto.PAptoDesc;

    vTipoApto := UClassTipoApto.RetornaDadosTipoApto(vApto.PAptoTipo);

    if (vTipoApto.PTipoId <> 0) then
      edtTipoApto.Text := vTipoApto.PTipoDesc;
  end;
end;

procedure TfrmManTrocaApto.CarregarDadosAptoDestino;
var
  vApto: TApto;
  vTipoApto: TTipoApto;
begin
  edtDescricaoAptoDestino.Clear;
  edtTipoAptoDestino.Clear;
  if (dbedtHOS_APARTAMENTO.Text = EmptyStr) then
    Exit;
  vApto := UClassApto.RetornaDadosApto(StrToInt(dbedtHOS_APARTAMENTO.Text));
  if (vApto.PAptoId <> 0)then
  begin
    edtDescricaoAptoDestino.Text := vApto.PAptoDesc;

    vTipoApto := UClassTipoApto.RetornaDadosTipoApto(vApto.PAptoTipo);

    if (vTipoApto.PTipoId <> 0) then
      edtTipoAptoDestino.Text := vTipoApto.PTipoDesc;
  end
  else
  begin
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.Clear;
    dbedtHOS_APARTAMENTO.SetFocus;
    raise Exception.Create('Apartamento informado não existe.');
  end;
end;

procedure TfrmManTrocaApto.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsString = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger);
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.Clear;
      edtNomeCliente.Clear;
      dbedtHOS_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;

end;

procedure TfrmManTrocaApto.dbedtHOS_APARTAMENTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassApto.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Apartamentos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger := DMApto.fdqryPESQUISA_APTOAP_ID.AsInteger;
        CarregarDadosAptoDestino;
        dbedtHOS_APARTAMENTO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassApto.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTrocaApto.dbedtHOS_APARTAMENTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosAptoDestino;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMApto.fdqryTB_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTrocaApto.dbedtHOS_APARTAMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtHOS_APARTAMENTO.text = EmptyStr) then
    dbedtHOS_APARTAMENTOButtonClick(self);
end;

procedure TfrmManTrocaApto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMApto.fdqryTB_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTrocaApto.MostrarApartamento;
begin
  if ((dbedtAP_ID.Text <> dbedtHOS_APARTAMENTO.Text) and (dbedtHOS_APARTAMENTO.Text <> EmptyStr)) then
  begin
    try
      CarregarDadosAptoDestino;

      btnConfirmar.Enabled := True;
      btnConfirmar.SetFocus;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;
  end
  else
  begin
    if (dbedtAP_ID.Text = dbedtHOS_APARTAMENTO.Text) then
    begin
      MessageDlg('Apartamento não pode ser igual.', mtWarning, [mbOK], 0);
      dbedtHOS_APARTAMENTO.Clear;
      Exit;
    end;
    if (dbedtHOS_APARTAMENTO.Text = EmptyStr) then
    begin
      MessageDlg('Apartamento não pode ser vazio.', mtWarning, [mbOK], 0);
      dbedtHOS_APARTAMENTO.Clear;
      Exit;
    end;
  end;
end;

function TfrmManTrocaApto.ValidarCampos(var mensagem: string): Boolean;
begin
  if (dbedtAP_ID.Text = dbedtHOS_APARTAMENTO.Text) then
  begin
    mensagem := 'Apartamento não pode ser igual.';
    dbedtHOS_APARTAMENTO.Clear;
    dbedtHOS_APARTAMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'APARTAMENTO', dbedtHOS_APARTAMENTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtHOS_APARTAMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
