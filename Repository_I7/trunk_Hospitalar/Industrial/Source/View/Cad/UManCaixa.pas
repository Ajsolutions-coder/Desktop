unit UManCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, db,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, cxCheckBox;

type
  TfrmManCaixa = class(TFrmManPadrao)
    lbl1: TLabel;
    edtCAX_ID: TcxDBTextEdit;
    edtCAX_DESCRICAO: TcxDBTextEdit;
    lbl2: TLabel;
    lbl7: TLabel;
    dbcbbCAX_STATUS: TJvDBComboBox;
    grpProduto: TGroupBox;
    edtNomeUsuario: TcxTextEdit;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtCAX_USUARIO: TJvDBComboEdit;
    lbl5: TLabel;
    dbcbbCAX_TIPO: TJvDBComboBox;
    grpAVista: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    btnAlterarConta: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    Label20: TLabel;
    edtDescricaoConta: TcxTextEdit;
    dbedtCAX_CONTA_ATIVO: TJvDBComboEdit;
    edtCodigoConta: TcxTextEdit;
    chckCAX_SISTEMA: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbCAX_TIPOExit(Sender: TObject);
    procedure dbedtCAX_USUARIOExit(Sender: TObject);
    procedure dbedtCAX_USUARIOButtonClick(Sender: TObject);
    procedure dbedtCAX_USUARIOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCAX_CONTA_ATIVOButtonClick(Sender: TObject);
    procedure dbedtCAX_CONTA_ATIVOExit(Sender: TObject);
    procedure btnIncluirContaClick(Sender: TObject);
    procedure btnAlterarContaClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: string);
    procedure CarregarDadosUsuario();
    procedure CarregarDadosPlanoConta();
  public
    { Public declarations }
  end;

var
  frmManCaixa: TfrmManCaixa;

implementation

{$R *.dfm}

uses UDMCaixa, UClassGlobal, UClassCaixa, UClassContaBancaria, UntPesquisar,
  UManContaBancaria, UClassUsuario, UDMUsuario, UClassPlanoContas,
  UDMPlanoContas, UManPlanoContas;

{ TfrmManCaixa }

procedure TfrmManCaixa.AjustarControleTela(pSituacao: string);
begin
  CarregarDadosUsuario();
  CarregarDadosPlanoConta;
  if (pSituacao = 'SHOW') then
  begin
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCAX_STATUS.SetFocus;
  end;
end;

procedure TfrmManCaixa.btnAlterarContaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtCAX_CONTA_ATIVO.SetFocus;
  end;
end;

procedure TfrmManCaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Caixa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCaixa.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixa.fdqryTB_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Caixa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCaixa.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixa.fdqryTB_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCaixa.CarregarDadosPlanoConta;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoConta.Clear;
  edtDescricaoConta.Clear;
  if not(DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.Clear;
        Exit;
      end;
      if (vPlanoContas.pTipoConta <> 'A') then
      begin
        MessageDlg('Contas deve ser do Tipo ATIVO, verifique!', mtWarning, [mbOk], 0);
        DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.Clear;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.Clear;
        dbedtCAX_CONTA_ATIVO.SetFocus;
        Exit;
      end;
      DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoConta.Text  := vPlanoContas.pCodigo;
    edtDescricaoConta.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TfrmManCaixa.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  if (dbedtCAX_USUARIO.Text = EmptyStr) then
    Exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToInt(dbedtCAX_USUARIO.Text));
  try
    if ((Acao = 'I') or (Acao = 'I')) and (vUsuario.UsuId = 0) then
    begin
      DMCaixa.fdqryTB_CAIXACAX_USUARIO.Clear;
      dbedtCAX_USUARIO.SetFocus;
      raise Exception.Create('Usuário informado não existe!');
    end;
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TfrmManCaixa.dbcbbCAX_TIPOExit(Sender: TObject);
begin
  inherited;
  AjustarControleTela('TIPO');
end;

 procedure TfrmManCaixa.dbedtCAX_CONTA_ATIVOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('A', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMCaixa.fdqryTB_CAIXACAX_CONTA_ATIVO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoConta;
      dbedtCAX_CONTA_ATIVO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TfrmManCaixa.dbedtCAX_CONTA_ATIVOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoConta;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixa.fdqryTB_CAIXA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManCaixa.dbedtCAX_USUARIOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCaixa.fdqryTB_CAIXACAX_USUARIO.AsInteger := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsInteger;
        CarregarDadosUsuario;
        dbedtCAX_USUARIO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixa.fdqryTB_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCaixa.dbedtCAX_USUARIOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosUsuario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCaixa.dbedtCAX_USUARIOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCAX_USUARIO.text = EmptyStr) then
    dbedtCAX_USUARIOButtonClick(self);
end;

procedure TfrmManCaixa.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Cad_Caixa';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CAIXA', 'cax_empresa');

    UClassCaixa.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixa.fdqryTB_CAIXA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TfrmManCaixa.btnIncluirContaClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

function TfrmManCaixa.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', edtCAX_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtCAX_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
