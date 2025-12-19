unit UManVales;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit, cxDBEdit, cxMemo,
  JvBaseEdits, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TfrmManVales = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtVAL_ID: TcxDBTextEdit;
    lbl2: TLabel;
    dbcbbVAL_STATUS: TJvDBComboBox;
    lbl3: TLabel;
    dbedtVAL_DT_EMISSAO: TJvDBDateEdit;
    edtNomeUsuario: TcxTextEdit;
    lblUsuario: TLabel;
    dbedtVAL_VALOR: TJvDBCalcEdit;
    lbl4: TLabel;
    dbcbbVAL_COLABORADOR: TJvDBComboEdit;
    lbl41: TLabel;
    edtNomeColaborador: TcxTextEdit;
    lbl48: TLabel;
    cxdbmVAL_OBSERVACAO: TcxDBMemo;
    lbl5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure dbcbbVAL_COLABORADORButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbVAL_COLABORADORExit(Sender: TObject);
    procedure dbcbbVAL_COLABORADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosColaborador();
    procedure CarregarDadosUsuario();

  public
    { Public declarations }
  end;

var
  frmManVales: TfrmManVales;

implementation

{$R *.dfm}

uses UDMVales, UClassVales, UClassGlobal, UntPesquisar, UClassColaborador,
  UDMColaborador, UClassUsuario;

procedure TfrmManVales.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosColaborador;
    CarregarDadosUsuario;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') then
      dbedtVAL_VALOR.SetFocus
  end;
end;

procedure TfrmManVales.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Vale?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassVales.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVales.fdqryTB_VALES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVales.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar o Vale?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Tem certeza que deseja gravar o Vale?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassVales.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVales.fdqryTB_VALES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVales.CarregarDadosColaborador;
var
  vColaborador : TColaborador;
begin
  if not(DMVales.fdqryTB_VALESVAL_COLABORADOR.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMVales.fdqryTB_VALESVAL_COLABORADOR.AsInteger);
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMVales.fdqryTB_VALESVAL_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbcbbVAL_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMVales.fdqryTB_VALESVAL_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbcbbVAL_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManVales.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMVales.fdqryTB_VALESVAL_USUARIO.AsInteger);
  try
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TfrmManVales.dbcbbVAL_COLABORADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMVales.fdqryTB_VALESVAL_COLABORADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
      end;
      dbcbbVAL_COLABORADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVales.dbcbbVAL_COLABORADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManVales.dbcbbVAL_COLABORADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbcbbVAL_COLABORADOR.Text = EmptyStr) and (key = VK_RETURN)) then
    dbcbbVAL_COLABORADORButtonClick(Sender);
end;

procedure TfrmManVales.FormShow(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMVales.fdqryLISTA_VALESVAL_ID.AsInteger;
    UClassVales.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVales.fdqryTB_VALES), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManVales.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA EMISSÃO', dbedtVAL_DT_EMISSAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVAL_DT_EMISSAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR DO VALE', dbedtVAL_VALOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVAL_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'COLABORADOR', dbcbbVAL_COLABORADOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbVAL_COLABORADOR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
