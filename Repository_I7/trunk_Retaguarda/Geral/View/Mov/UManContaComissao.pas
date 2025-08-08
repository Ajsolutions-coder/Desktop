unit UManContaComissao;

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
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvToolEdit, JvDBControls, cxMemo, cxDBEdit, cxTextEdit, Vcl.Mask, JvExMask,
  JvBaseEdits, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfrmManContaComissao = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl3: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl17: TLabel;
    lbl6: TLabel;
    btnAlterarVendedor: TSpeedButton;
    btnIncluirVendedor: TSpeedButton;
    dbedtCTC_ID: TcxDBTextEdit;
    dbcbbCTC_DEBITO_CREDITO: TJvDBComboBox;
    dbcbbCTC_STATUS: TJvDBComboBox;
    dbedtCTC_VALOR: TJvDBCalcEdit;
    dbedtCTC_HISTORICO: TcxDBTextEdit;
    edtNomeVendedor: TcxTextEdit;
    dbcbbCTC_COMPENSADO: TJvDBComboBox;
    grpObservacao: TGroupBox;
    dbedtCTC_OBSERVACAO: TcxDBMemo;
    dbedtCTC_DT_EMISSAO: TJvDBDateEdit;
    lbl5: TLabel;
    dbedtCTC_DT_AGENDADO: TJvDBDateEdit;
    dbedtCTC_VENDEDOR: TJvDBComboEdit;
    procedure dbedtCTC_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtCTC_VENDEDORExit(Sender: TObject);
    procedure btnIncluirVendedorClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbCTC_COMPENSADOExit(Sender: TObject);

  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosVendedor();
    procedure AjustarControlesTela(pSituacao: string);

  public
    { Public declarations }
  end;

var
  frmManContaComissao: TfrmManContaComissao;

implementation

uses
  UDMContaComissao, UDMVendedor, UClassVendedor, UClassGlobal, UntPesquisar, UManVendedor, UClassContaComissao;

{$R *.dfm}

{ TfrmManContaComissao }

procedure TfrmManContaComissao.AjustarControlesTela(pSituacao: string);
begin
  CarregarDadosVendedor;
  if ((Acao = 'I') OR (Acao = 'A')) then
    dbedtCTC_DT_AGENDADO.SetFocus;
end;

procedure TfrmManContaComissao.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VENDEDOR.AsInteger > 0))then
    Exit;
  vAberturaVendedor.pInteger01 := DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VENDEDOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    dbedtCTC_VENDEDOR.SetFocus;
  end;
end;

procedure TfrmManContaComissao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Histórico de Comissão do Vendedor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassContaComissao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaComissao.fdqryTB_CONTA_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManContaComissao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Histórico de Comissão do Vendedor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassContaComissao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaComissao.fdqryTB_CONTA_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManContaComissao.btnIncluirVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  vAberturaVendedor.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    dbedtCTC_VENDEDOR.SetFocus;
  end;
end;

procedure TfrmManContaComissao.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
  edtNomeVendedor.Clear;
  if (dbedtCTC_VENDEDOR.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VENDEDOR.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VENDEDOR.Clear;
      dbedtCTC_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VENDEDOR.Clear;
      dbedtCTC_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor INATIVO não pode ser informado');
    end;
  end;
  edtNomeVendedor.Text := vVendedor.VdrRSocialNome;
end;

procedure TfrmManContaComissao.dbcbbCTC_COMPENSADOExit(Sender: TObject);
begin
  inherited;
  // Se sim status COMPENSADO, DT. Agendamento NULL e informar DT Compensação
  // Se Não Status AGENDADO, Informa DT. Agendamento e Dt Compensação Null
  if (DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_COMPENSADO.AsString = 'S') then
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_STATUS.AsString := 'P'
  else
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_STATUS.AsString := 'A';
end;

procedure TfrmManContaComissao.dbedtCTC_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      dbedtCTC_VENDEDOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManContaComissao.dbedtCTC_VENDEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManContaComissao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassContaComissao.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaComissao.fdqryTB_CONTA_COMISSAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManContaComissao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VENDEDOR', DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VENDEDOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTC_VENDEDOR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VALOR.AsCurrency > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := ' O campo obrigatório VALOR está em branco! - VERIFIQUE';
    dbedtCTC_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
