unit UManProdModoPreparo;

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
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvDBControls;

type
  TfrmManProdModoPreparo = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRD_ID: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpUnidade: TGroupBox;
    btnAlterarComplemento: TSpeedButton;
    btnIncluirComplemento: TSpeedButton;
    dbedtPRMP_MODO_PREPARO: TJvDBComboEdit;
    edtDescricaoModoPreparo: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirComplementoClick(Sender: TObject);
    procedure btnAlterarComplementoClick(Sender: TObject);
    procedure dbedtPRMP_MODO_PREPAROButtonClick(Sender: TObject);
    procedure dbedtPRMP_MODO_PREPAROExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosModoPreparo;
  public
    { Public declarations }
  end;

var
  frmManProdModoPreparo: TfrmManProdModoPreparo;

implementation

uses
  UDMProdModoPreparo, UClassProdModoPreparo, UClassGlobal, UDMProduto, UManModoPreparo, UntPesquisar, UDMModoPreparo, UClassModoPreparo;

{$R *.dfm}

procedure TfrmManProdModoPreparo.btnAlterarComplementoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PROD_MODO_PREPAROPRMP_MODO_PREPARO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMProduto.fdqryTB_PROD_MODO_PREPAROPRMP_MODO_PREPARO.AsInteger;
    try
      frmManModoPreparo := TfrmManModoPreparo.Create(Self, 'A', vAberturaProduto);
      frmManModoPreparo.ShowModal;
    finally
      frmManModoPreparo.Release;
    end;
  finally
    dbedtPRMP_MODO_PREPARO.SetFocus;
  end;
end;

procedure TfrmManProdModoPreparo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+ TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Modo de Preparo do Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProdModoPreparo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdModoPreparo.fdqryTB_MODO_PREPARO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdModoPreparo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Modo de Preparo do Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProdModoPreparo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdModoPreparo.fdqryTB_MODO_PREPARO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdModoPreparo.btnIncluirComplementoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    frmManModoPreparo := TfrmManModoPreparo.Create(Self, 'I', vAberturaProduto);
    frmManModoPreparo.ShowModal;
  finally
    frmManModoPreparo.Release;
  end;
end;

procedure TfrmManProdModoPreparo.CarregarDadosModoPreparo;
var
  vModoPreparo: TModoPreparo;
begin
  edtDescricaoModoPreparo.Clear;
  if not(DMProdModoPreparo.fdqryTB_MODO_PREPAROPRMP_MODO_PREPARO.AsInteger > 0) then
    Exit;
  vModoPreparo := UClassModoPreparo.RetornaDadosModoPreparo(DMProdModoPreparo.fdqryTB_MODO_PREPAROPRMP_MODO_PREPARO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if not(vModoPreparo.PModoId > 0) then
      begin
        DMProdModoPreparo.fdqryTB_MODO_PREPAROPRMP_MODO_PREPARO.Clear;
        dbedtPRMP_MODO_PREPARO.SetFocus;
        raise Exception.Create('Modo de Preparo informado não Existe');
      end;
      edtDescricaoModoPreparo.Text := vModoPreparo.PModoNome;
    end;
  finally
    FreeAndNil(vModoPreparo);
  end;
end;

procedure TfrmManProdModoPreparo.dbedtPRMP_MODO_PREPAROButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassModoPreparo.RetornarQueryPesquisa, 600, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Modo Preparo';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProdModoPreparo.fdqryTB_MODO_PREPAROPRMP_MODO_PREPARO.AsInteger := DMModoPreparo.fdqryPESQUISA_MODO_PREPAROMDP_ID.AsInteger;
        CarregarDadosModoPreparo;
      end
      else
        dbedtPRMP_MODO_PREPARO.SetFocus;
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

procedure TfrmManProdModoPreparo.dbedtPRMP_MODO_PREPAROExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosModoPreparo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PROD_MODO_PREPARO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdModoPreparo.FormShow(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PROD_MODO_PREPARO', 'prmp_empresa');

    UClassProdModoPreparo.IniciarCadastro(Acao, ParametroAbertura);

    CarregarDadosModoPreparo;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPRMP_MODO_PREPARO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdModoPreparo.fdqryTB_MODO_PREPARO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManProdModoPreparo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MODO PREPARO', dbedtPRMP_MODO_PREPARO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRMP_MODO_PREPARO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
