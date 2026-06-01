unit UManCidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit,
  Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons, JvBaseEdits;

type
  TFrmManCidade = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lblUF: TLabel;
    lbl7: TLabel;
    lblRegiao: TLabel;
    lbl8: TLabel;
    lblPais: TLabel;
    btnIncluirRegiao: TSpeedButton;
    btnExcluirRegiao: TSpeedButton;
    lbl9: TLabel;
    lbl10: TLabel;
    dbedtCID_NOME: TcxDBTextEdit;
    dbedtCID_CODIGO_MUNICIPIO: TcxDBTextEdit;
    dbedtCID_ID: TcxDBTextEdit;
    dbedtCID_CEP: TcxDBTextEdit;
    dbcbbCID_ESTADO: TcxDBLookupComboBox;
    dbedtCID_REGIAO: TJvDBComboEdit;
    edtRegiao: TcxTextEdit;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    dbedtCID_IBS: TJvDBCalcEdit;
    dbedtCID_GOV_REDUTOR: TJvDBCalcEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure dbedtCID_REGIAOExit(Sender: TObject);
    procedure dbedtCID_REGIAOButtonClick(Sender: TObject);
    procedure dbedtCID_NOMEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCID_CODIGO_MUNICIPIOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCID_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCID_CEPExit(Sender: TObject);
    procedure dbcbbCID_ESTADOExit(Sender: TObject);
    procedure btnIncluirRegiaoClick(Sender: TObject);
    procedure btnExcluirRegiaoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosEstado();
    procedure AjustarControlesTela;
    procedure FormatarCampos();
    procedure CarregarDadosRegiao();
    var
     vCEP: String;
  public
    { Public declarations }
  end;

var
  FrmManCidade: TFrmManCidade;


implementation

{$R *.dfm}

uses UDMCidade, UClassGlobal, UClassCidade, UClassRegiao, UntPesquisar,
  UDMRegiao, UManRegiao;

{ TFrmManPadrao1 }

procedure TFrmManCidade.AjustarControlesTela;
begin
  CarregarDadosEstado();
  CarregarDadosRegiao();
  FormatarCampos();
end;

procedure TFrmManCidade.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Cidade?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCidade.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCidade.fdqryTB_CIDADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCidade.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Cidade?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCidade.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCidade.fdqryTB_CIDADE), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManCidade.btnExcluirRegiaoClick(Sender: TObject);
var
  vAberturaRegiao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMCidade.fdqryTB_CIDADECID_REGIAO.AsInteger > 0))then
      Exit;
    vAberturaRegiao.pInteger01 := DMCidade.fdqryTB_CIDADECID_REGIAO.AsInteger;
    try
      frmManRegiao := TfrmManRegiao.Create(Self, 'A', vAberturaRegiao);
      frmManRegiao.ShowModal;
    finally
      frmManRegiao.Release;
    end;
  finally
    dbedtCID_REGIAO.SetFocus;
  end;
end;

procedure TFrmManCidade.btnIncluirRegiaoClick(Sender: TObject);
var
  vAberturaRegiao: TParametro;
begin
  inherited;
  vAberturaRegiao.pInteger01 := 0;
  try
    frmManRegiao := TfrmManRegiao.Create(Self, 'I', vAberturaRegiao);
    frmManRegiao.ShowModal;
  finally
    frmManRegiao.Release;
  end;
end;

procedure TFrmManCidade.CarregarDadosEstado;
var
  vEstado: TEstado;
begin
  inherited;
  if (not (DMCidade.fdqryTB_CIDADECID_ESTADO.AsInteger > 0)) then
    exit;

  vEstado := UClassCidade.RetornaDadosEstado(DMCidade.fdqryTB_CIDADECID_ESTADO.AsInteger);
  lblUF.Caption := vEstado.EstSigla;
  lblRegiao.Caption := vEstado.EstRegiao;
  lblPais.Caption := vEstado.PaiNome;
  if (vEstado.EstId = 0) then
  begin
    MessageDlg('Não existe Estado Cadastrado para o ID informado', mtWarning, [mbOK], 0);
    DMCidade.fdqryTB_CIDADECID_ESTADO.Clear;
    dbcbbCID_ESTADO.SetFocus;
  end;

end;

procedure TFrmManCidade.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  if not(dbedtCID_REGIAO.Text <> EmptyStr) Then
  begin
    dbedtCID_REGIAO.Clear;
    Exit;
  end;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(dbedtCID_REGIAO.Text));
  try
    dbedtCID_REGIAO.Text := IntToStr(vRegiao.RegId);
    edtRegiao.Text       := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TFrmManCidade.dbcbbCID_ESTADOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEstado();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCidade.fdqryTB_CIDADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCidade.dbedtCID_CEPExit(Sender: TObject);
begin
  inherited;
  vCEP := dbedtCID_CEP.Text;
  FormatarCampos();
end;

procedure TFrmManCidade.dbedtCID_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManCidade.dbedtCID_CODIGO_MUNICIPIOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManCidade.dbedtCID_NOMEKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCidade.dbedtCID_REGIAOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMRegiao.fdqryPESQUISA_REGIAO, 740, 500);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Região';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMCidade.fdqryTB_CIDADECID_REGIAO.AsInteger := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsInteger;
      CarregarDadosRegiao;
      dbedtCID_REGIAO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    DMRegiao.fdqryPESQUISA_REGIAO.Close;
  end;
end;

procedure TFrmManCidade.dbedtCID_REGIAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCidade.fdqryTB_CIDADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCidade.FormatarCampos;
begin
  if (dbedtCID_CEP.Text <> EmptyStr) then
    dbedtCID_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtCID_CEP.Text);
end;

procedure TFrmManCidade.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCidade.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCID_NOME.SetFocus;
    if (Acao = 'A') then
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCidade.fdqryTB_CIDADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCidade.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtCID_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCID_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO MUNICIPIO', dbedtCID_CODIGO_MUNICIPIO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCID_CODIGO_MUNICIPIO.SetFocus;
    Result := False;
    Exit;
  end;
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', vCEP)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCID_CEP.SetFocus;
    Result := false;
    Exit;
  end
  else
    DMCidade.fdqryTB_CIDADECID_CEP.AsString := vCEP;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESTADO', dbcbbCID_ESTADO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCID_ESTADO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

