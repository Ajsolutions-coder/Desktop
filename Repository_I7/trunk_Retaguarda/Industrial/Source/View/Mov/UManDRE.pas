unit UManDRE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxTL, cxMaskEdit, cxImageComboBox,
  cxTLdxBarBuiltInMenu, cxInplaceContainer, cxDBTL, cxTLData, cxCheckBox,
  Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxDBEdit, JvDBControls, cxCurrencyEdit, cxProgressBar,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue;

type
  TFrmManDRE = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    cxDBTreeList1: TcxDBTreeList;
    cxDBTreeList1PLC_CODIGO: TcxDBTreeListColumn;
    cxDBTreeList1PLC_DESCRICAO: TcxDBTreeListColumn;
    cxDBTreeList1DREC_SALDO_PERIODO: TcxDBTreeListColumn;
    cxDBTreeList1DREC_SALDO_TOTAL: TcxDBTreeListColumn;
    cxDBTreeList1DREC_CONTA: TcxDBTreeListColumn;
    cxDBTreeList1PLC_TIPO_CONTA: TcxDBTreeListColumn;
    pnlResultado: TPanel;
    lbl1: TLabel;
    lbl7: TLabel;
    dbedtDRE_ID: TcxDBTextEdit;
    dbcbbDRE_STATUS: TJvDBComboBox;
    lbl9: TLabel;
    dbedtDRE_DESCRICAO: TcxDBTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    dbedtDRE_RESULTADO: TcxDBCurrencyEdit;
    dbedtDRE_VALOR_RECEITA: TcxDBCurrencyEdit;
    Label1: TLabel;
    dbedtDRE_VALOR_DESPESA: TcxDBCurrencyEdit;
    dbedtDRE_DT_EMISSAO: TJvDBDateEdit;
    lbl2: TLabel;
    btnCalcular: TBitBtn;
    Label23: TLabel;
    Label25: TLabel;
    dbedtDRE_DT_INICIAL: TJvDBDateEdit;
    dbedtDRE_DT_FINAL: TJvDBDateEdit;
    pnlFiltros: TPanel;
    grpPesquisa: TGroupBox;
    edtFiltro: TcxTextEdit;
    GroupBox1: TGroupBox;
    chkReceita: TcxCheckBox;
    chkDespesas: TcxCheckBox;
    chkAtivo: TcxCheckBox;
    chkPassivo: TcxCheckBox;
    chkZerados: TcxCheckBox;
    procedure btnCalcularClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure chkReceitaPropertiesEditValueChanged(Sender: TObject);
    procedure chkAtivoPropertiesEditValueChanged(Sender: TObject);
    procedure chkZeradosPropertiesEditValueChanged(Sender: TObject);
    procedure chkDespesasPropertiesEditValueChanged(Sender: TObject);
    procedure chkPassivoPropertiesEditValueChanged(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure cxDBTreeList1DblClick(Sender: TObject);
  private
    { Private declarations }
    procedure ExpandirPrimeiroNivel();
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManDRE: TFrmManDRE;

implementation

{$R *.dfm}

uses UDMDRE, UClassPlanoContas, UClassDRE, UClassGlobal, UManContaExtrato;

procedure TFrmManDRE.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    pnlCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
    ExpandirPrimeiroNivel;
    UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtDRE_DESCRICAO.SetFocus;
  end;
end;

procedure TFrmManDRE.btnCalcularClick(Sender: TObject);
var
  vHint: THintWindow;
begin
  inherited;
  vHint := TGlobal.GetInstance.MensagemAviso('Calculando DRE', 0);
  try
    UClassDRE.CalcularContasDRE(DMDRE.fdqryTB_DREDRE_DT_INICIAL.AsDateTime, DMDRE.fdqryTB_DREDRE_DT_FINAL.AsDateTime);
    UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
  finally
    pnlDados.Enabled := True;
    DMDRE.fdqryLISTA_DRE_CONTAS.Refresh;
    ExpandirPrimeiroNivel;
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManDRE.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no DRE?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassDRE.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDRE.fdqryTB_DRE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDRE.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
//    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
//      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o DRE?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDRE.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDRE.fdqryTB_DRE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDRE.chkAtivoPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
  ExpandirPrimeiroNivel;
end;

procedure TFrmManDRE.chkDespesasPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
  ExpandirPrimeiroNivel;
end;

procedure TFrmManDRE.chkPassivoPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
  ExpandirPrimeiroNivel;
end;

procedure TFrmManDRE.chkReceitaPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
  ExpandirPrimeiroNivel;
end;

procedure TFrmManDRE.chkZeradosPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
  ExpandirPrimeiroNivel;
end;

procedure TFrmManDRE.cxDBTreeList1DblClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  try
    vAbertura.pInteger01 := DMDRE.fdqryLISTA_DRE_CONTASDREC_CONTA.AsInteger;
    vAbertura.pData01    := DMDRE.fdqryTB_DREDRE_DT_INICIAL.AsDateTime;
    vAbertura.pData02    := DMDRE.fdqryTB_DREDRE_DT_FINAL.AsDateTime;
    FrmManContaExtrato   := TFrmManContaExtrato.Create(Self, EmptyStr, vAbertura);
    FrmManContaExtrato.ShowModal;
  finally
    FrmManContaExtrato.Release;
  end;
end;

procedure TFrmManDRE.edtFiltroPropertiesChange(Sender: TObject);
begin
  inherited;
  UClassDRE.FiltrarContasDRE(chkReceita.Checked, chkDespesas.Checked, chkAtivo.Checked, chkPassivo.Checked, chkZerados.Checked, edtFiltro.Text);
  ExpandirPrimeiroNivel;
end;

procedure TFrmManDRE.ExpandirPrimeiroNivel;
var
  i: integer;
begin
  for I := 0 to (cxDBTreeList1.AbsoluteCount - 1) do
  begin
    if (cxDBTreeList1.AbsoluteItems[i].Level = 0) then
      cxDBTreeList1.AbsoluteItems[i].Expand(false);
  end;
end;

procedure TFrmManDRE.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDRE.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDRE.fdqryTB_DRE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
