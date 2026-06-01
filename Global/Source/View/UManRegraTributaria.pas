unit UManRegraTributaria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxImage, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, Vcl.StdCtrls,
  cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,

  UClassRegraTributaria, UClassClassTrib, cxDBEdit, cxImageComboBox, dxBarBuiltInMenu,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, cxPC, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMemo, Vcl.Buttons, dxUIAClasses;

type
  TFrmManRegraTributaria = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label1: TLabel;
    lblDescricao: TLabel;
    dbedtRTB_DESCRICAO: TcxDBTextEdit;
    dbedtRTB_ID: TcxDBTextEdit;
    dsTB_REGRA_TRIBUTARIA: TDataSource;
    pgcTrib: TPageControl;
    tsTributacaoPadrao: TTabSheet;
    pnlTRibPadrao: TPanel;
    GroupBox1: TGroupBox;
    mmoDescricaoClassTrib: TcxMemo;
    pnlNormal: TPanel;
    pnlCBSIBS: TPanel;
    grpMonofasico: TGroupBox;
    Label131: TLabel;
    Label137: TLabel;
    Label138: TLabel;
    dbedtRTB_IBS_UF_ALIQ: TJvDBCalcEdit;
    dbedtRTB_IBS_UF_DIF: TJvDBCalcEdit;
    dbedtRTB_IBS_UF_RED: TJvDBCalcEdit;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    dbedtRTB_IBS_MUN_ALIQ: TJvDBCalcEdit;
    dbedtRTB_IBS_MUN_DIF: TJvDBCalcEdit;
    dbedtRTB_IBS_MUN_RED: TJvDBCalcEdit;
    GroupBox8: TGroupBox;
    Label7: TLabel;
    Label13: TLabel;
    Label28: TLabel;
    dbedtRTB_CBS_ALIQ: TJvDBCalcEdit;
    dbedtRTB_CBS_DIF: TJvDBCalcEdit;
    dbedtRTB_CBS_RED: TJvDBCalcEdit;
    pnlMonofasico: TPanel;
    GroupBox3: TGroupBox;
    Label11: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtRTB_MONO_IBS_ALIQ: TJvDBCalcEdit;
    dbedtRTB_MONO_IBS_DIF: TJvDBCalcEdit;
    dbedtRTB_MONO_IBS_RETEN: TJvDBCalcEdit;
    dbedtRTB_MONO_IBS_RET: TJvDBCalcEdit;
    GroupBox6: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    dbedtRTB_MONO_CBS_ALIQ: TJvDBCalcEdit;
    dbedtRTB_MONO_IBS_DIF1: TJvDBCalcEdit;
    dbedtRTB_MONO_CBS_RETEN: TJvDBCalcEdit;
    dbedtRTB_MONO_CBS_RET: TJvDBCalcEdit;
    grpCredPresumido: TGroupBox;
    Label20: TLabel;
    Label23: TLabel;
    dbedtRTB_CBS_CPRES_ALIQ: TJvDBCalcEdit;
    dbedtRTB_CPRES_COD: TJvDBComboEdit;
    dbcbbRTB_CPRES_COD: TcxDBLookupComboBox;
    grpTribRegular: TGroupBox;
    Label10: TLabel;
    Label27: TLabel;
    Label29: TLabel;
    dbedtRTB_REG_CBS_ALIQ: TJvDBCalcEdit;
    dbedtRTB_REG_IBS_UF_ALIQ: TJvDBCalcEdit;
    dbedtRTB_REG_IBS_UF_ALIQ1: TJvDBCalcEdit;
    tsRegEspecificas: TTabSheet;
    cxgrdRegras: TcxGrid;
    cxgrdbtblvw4: TcxGridDBTableView;
    cxgrdlvl5: TcxGridLevel;
    pnlControleRegras: TPanel;
    btnVisualizarTributo: TcxButton;
    btnAlterar: TcxButton;
    btnExcluir: TcxButton;
    btnIncluir: TcxButton;
    pnlFiltrosRegras: TPanel;
    lbl1: TLabel;
    Label30: TLabel;
    Label36: TLabel;
    dbcbbRTB_ESTADO: TcxDBLookupComboBox;
    dbedtRTB_NATUREZA_OPERACAO: TJvDBComboEdit;
    dbcbbRTB_NATUREZA_OPERACAO: TcxDBLookupComboBox;
    Label37: TLabel;
    dbcbbRTB_REGIME_DEST: TJvDBComboBox;
    btnIncluirNat: TcxButton;
    btnAlterarNat: TcxButton;
    dsLISTA_REGRAS_ESPECIFICAS: TDataSource;
    cxgrdbtblvw4RTB_ID: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CST_CBS_IBS: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_UF_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_UF_DIF: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_UF_RED: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_UF_DESON: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_MUN_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_MUN_DIF: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_MUN_RED: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_MUN_DESON: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_CPRES_COD: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IBS_CPRES_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CBS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CBS_DIF: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CBS_RED: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CBS_DESON: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CBD_CPRES_COD: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CBS_CPRES_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_CBS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_IBS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_CBS_RETEN: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_IBS_RETEN: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_CBS_RET: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_IBS_RET: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_CBS_DIF: TcxGridDBColumn;
    cxgrdbtblvw4RTB_MONO_IBS_DIF: TcxGridDBColumn;
    cxgrdbtblvw4RTB_REG_CLASS_TRIB: TcxGridDBColumn;
    cxgrdbtblvw4RTB_REG_CST: TcxGridDBColumn;
    cxgrdbtblvw4RTB_REG_IBS_UF_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_REG_IBS_MUN_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_REG_CBS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IS_CST: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IS_CLASS_TRIB: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_IS_ESP_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4RTB_CLASS_TRIB: TcxGridDBColumn;
    cxgrdbtblvw4RTB_REGRA_TRIBUTARIA: TcxGridDBColumn;
    cxgrdbtblvw4RTB_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdbtblvw4RTB_ESTADO: TcxGridDBColumn;
    cxgrdbtblvw4RTB_REGIME_DEST: TcxGridDBColumn;
    cxgrdbtblvw4RTB_ZONA_FRANCA: TcxGridDBColumn;
    cxgrdbtblvw4EST_SIGLA: TcxGridDBColumn;
    cxgrdbtblvw4EST_NOME: TcxGridDBColumn;
    cxgrdbtblvw4NOP_DESCRICAO: TcxGridDBColumn;
    pnlCST: TPanel;
    dbedtRTB_CLASS_TRIB: TJvDBComboEdit;
    Label8: TLabel;
    lblStatus: TLabel;
    dbcbbRTB_STATUS: TJvDBComboBox;
    Label189: TLabel;
    Label190: TLabel;
    edtCSTDescricao: TcxTextEdit;
    dbedtRTB_CST_CBS_IBS: TcxDBTextEdit;
    Label2: TLabel;
    dbedtRTB_REG_CLASS_TRIB: TJvDBComboEdit;
    Label4: TLabel;
    Label5: TLabel;
    edtRegCST: TcxTextEdit;
    dbedtRTB_REG_CST: TcxDBTextEdit;
    Label24: TLabel;
    dbedtRTB_IBS_CPRES_ALIQ: TJvDBCalcEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtRTB_CLASS_TRIBButtonClick(Sender: TObject);
    procedure dbedtRTB_CLASS_TRIBExit(Sender: TObject);
    procedure dbedtRTB_REG_CSTButtonClick(Sender: TObject);
    procedure dbedtRTB_REG_CLASS_TRIBButtonClick(Sender: TObject);
    procedure dbedtRTB_REG_CLASS_TRIBExit(Sender: TObject);
    procedure btnVisualizarTributoClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure pgcTribChange(Sender: TObject);
    procedure dbedtRTB_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtRTB_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure btnIncluirNatClick(Sender: TObject);
    procedure btnAlterarNatClick(Sender: TObject);
    procedure dbedtRTB_CPRES_CODButtonClick(Sender: TObject);
    procedure dbedtRTB_CPRES_CODExit(Sender: TObject);
  private
    { Private declarations }
    vController: TRegraTributariaController;
    vClassTrib: TClassTrib;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: String);
    procedure CarregarDadosClassTrib();
    procedure CarregarDadosCredPres();
    procedure CarregarDadosRegClassTrib();
    procedure CarregarDadosNAtOp();

    procedure AbrirManutencaoRegra(pAcao: String);
  public
    { Public declarations }
  end;

var
  FrmManRegraTributaria: TFrmManRegraTributaria;

implementation

{$R *.dfm}

uses UClassGlobal, UDMRegraTributaria, UClassCST, UDMCST, UDMEstado,
  UDMNaturezaOperacao, UClassNaturezaOperacao,
  UClassCredPresumido, UDMCredPresumido;

{ TFrmManRegraTributaria }

procedure TFrmManRegraTributaria.AbrirManutencaoRegra(pAcao: String);
var
  pAbertura: TParametro;
begin
  InitParametro(pAbertura);
  if (vController.FDMRegraTRibutaria.fdqryLISTA_REGRAS_ESPECIFICAS.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  pAbertura.pInteger01 := vController.FDMRegraTRibutaria.fdqryLISTA_REGRAS_ESPECIFICASRTB_ID.AsInteger;
  pAbertura.pInteger02 := vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_ID.AsInteger;
  pAbertura.pTransacao := vController.FDMRegraTributaria.fdtransRegra;
  pAbertura.pInteger01 := TRegraTributariaController.AbrirManutencao(Self, pAcao, pAbertura);
  if (pAbertura.pInteger01 > 0) then
  begin
    vController.FDMRegraTRibutaria.fdqryLISTA_REGRAS_ESPECIFICAS.Refresh;
    vController.AbrirQueryLookup(Acao);
  end;
end;

procedure TFrmManRegraTributaria.AjustarControleTela(pSituacao: String);
var
  vAlterar: Boolean;
begin
  pnlDadosPrincipais.Enabled := True;
  vAlterar := (Acao = 'I') or (Acao = 'A');
  pnlCabecalho.Enabled := vAlterar;
  pnlFiltrosRegras.Enabled := vAlterar;
  pnlTribPadrao.Enabled := vAlterar;
  btnIncluir.Visible := vAlterar;
  btnAlterar.Visible := vAlterar;
  btnExcluir.Visible := vAlterar;

  if (pSituacao = 'SHOW') then
  begin
    pnlNormal.visible := False;
    pnlMonofasico.visible := False;
    pnlFiltrosRegras.Visible := False;
    pgcTrib.Tabindex := 0;
    Self.Height := 650;
    CarregarDadosClassTrib();
    if (vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REGRA_TRIBUTARIA.AsInteger > 0) then
    begin
      lblStatus.Visible := False;
      dbcbbRTB_STATUS.Visible := False;
      lblDescricao.Visible := False;
      dbedtRTB_DESCRICAO.Visible := False;
      pnlFiltrosRegras.Visible := True;
      tsTributacaoPadrao.TabVisible := False;
      tsRegEspecificas.TabVisible := False;
      tsTributacaoPadrao.Visible := True;
    end
    else
    begin
      pnlFiltrosRegras.Visible := False;
      lblDescricao.Visible := True;
      dbedtRTB_DESCRICAO.Visible := True;
      if (vAlterar) then
        dbedtRTB_DESCRICAO.SetFocus;
    end;
  end
  else
  if (pSituacao = 'CLASSTRIB') then
  begin
    if not(Assigned(vClassTrib)) then
    begin
      pnlNormal.visible := False;
      pnlMonofasico.visible := False;
      grpCredPresumido.visible := False;
      grpTribRegular.visible := False;
      dbedtRTB_CST_CBS_IBS.Enabled := True;
    end
    else
    begin
      dbedtRTB_CST_CBS_IBS.Enabled := false;
      pnlMonofasico.visible := vClassTrib.CST.CstMonofasica = 'S';
      pnlNormal.visible := not(pnlMonofasico.visible);
      grpCredPresumido.visible := vClassTrib.CtrbCreditoPresumido = 'S';
      grpTribRegular.visible := vClassTrib.CtrbTributacaoRegular = 'S';
      dbedtRTB_CBS_RED.Enabled := (vClassTrib.CST.CstReducaoBC = 'S') or (vClassTrib.CST.CstReducaoAliquota = 'S');
      dbedtRTB_CBS_DIF.Enabled := (vClassTrib.CST.CstDiferimento = 'S');
      dbedtRTB_IBS_UF_RED.Enabled := (vClassTrib.CST.CstReducaoBC = 'S') or (vClassTrib.CST.CstReducaoAliquota = 'S');
      dbedtRTB_IBS_UF_DIF.Enabled := (vClassTrib.CST.CstDiferimento = 'S');
      dbedtRTB_IBS_MUN_RED.Enabled := (vClassTrib.CST.CstReducaoBC = 'S') or (vClassTrib.CST.CstReducaoAliquota = 'S');
      dbedtRTB_IBS_MUN_DIF.Enabled := (vClassTrib.CST.CstDiferimento = 'S');
    end;
  end;
end;

procedure TFrmManRegraTributaria.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRegra('A');
end;

procedure TFrmManRegraTributaria.btnAlterarNatClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not(vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.AsInteger > 0)) then
    Exit;
  try
    vAbertura.pInteger01 := vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.AsInteger;
    try
      uClassNaturezaOperacao.AbrirManutencaoNatOp(Self, 'A', vAbertura);
    finally
      DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Refresh;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Fórmula?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vController.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Regra Tributária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vController.FinalizarCadastro('CON', Acao);
    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRegra('E');
end;

procedure TFrmManRegraTributaria.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRegra('I');
end;

procedure TFrmManRegraTributaria.btnIncluirNatClick(Sender: TObject);
var
  vAberturaNatOp: TParametro;
begin
  inherited;
  try
    vAberturaNatOp.pInteger01 := 0;
    try
      vAberturaNatOp.pInteger01 := uClassNaturezaOperacao.AbrirManutencaoNatOp(Self, 'I', vAberturaNatOp);
      if (vAberturaNatOp.pInteger01 > 0) then
      begin
        vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.AsInteger := vAberturaNatOp.pInteger01;
        CarregarDadosNatOp;
      end;
    finally
      DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Refresh;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.btnVisualizarTributoClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRegra('V');
end;

procedure TFrmManRegraTributaria.CarregarDadosClassTrib;
begin
  try
    if (vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CLASS_TRIB.AsString = EmptyStr) then
    begin
      if (Assigned(vClassTrib)) then
        FreeAndNil(vClassTrib);
      Exit;
    end;
    vClassTrib := TClassTribController.RetornarDadosClassTrib(vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CLASS_TRIB.AsString);

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vClassTrib.CtrbCodigo = EmptyStr) then
      begin
        vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CLASS_TRIB.Clear;
        dbedtRTB_CLASS_TRIB.SetFocus;
        raise Exception.Create('cClassTrib informado não Existe');
      end;
      vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CST_CBS_IBS.AsString := vClassTrib.CtrbCst;
    end;
    mmoDescricaoClassTrib.Lines.Text := vClassTrib.CtrbDescricao;
    edtCSTDescricao.Text := vClassTrib.CST.CSTDescricao;
  finally
    AjustarControleTela('CLASSTRIB');
  end;
end;

procedure TFrmManRegraTributaria.CarregarDadosCredPres;
var
  vCredPres: TCredPresumido;
begin
  if not(vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CPRES_COD.AsInteger > 0) then
    Exit;
  vCredPres := TCredPresController.RetornarDadosCredPresumido(vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CPRES_COD.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if not(vCredPres.CrpCodigo > 0) then
      begin
        vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CPRES_COD.Clear;
        dbedtRTB_CPRES_COD.SetFocus;
        raise Exception.Create('Crédito Presumido informada não Existe');
      end;
      if (vCredPres.CrpStatus = 'I') then
      begin
        vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CPRES_COD.Clear;
        dbedtRTB_CPRES_COD.SetFocus;
        raise Exception.Create('Crédito Presumido INATIVO não pode ser informada - Verifique!');
      end;
    end;
  finally
    FreeAndNil(vCredPres);
  end;
end;

procedure TFrmManRegraTributaria.CarregarDadosNAtOp;
var
  vNatOp: TNaturezaOperacao;
begin
  if not(vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.AsInteger > 0) then
    Exit;
  vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if not(vNatOp.NopId > 0) then
      begin
        vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.Clear;
        dbedtRTB_NATUREZA_OPERACAO.SetFocus;
        raise Exception.Create('Natureza de Operação informada não Existe');
      end;
      if (vNatOp.NopStatus = 'I') then
      begin
        vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.Clear;
        dbedtRTB_NATUREZA_OPERACAO.SetFocus;
        raise Exception.Create('Natureza de Operação INATIVA não pode ser informada - Verifique!');
      end;
    end;
  finally
    FreeAndNil(vNatOp);
  end;
end;

procedure TFrmManRegraTributaria.CarregarDadosRegClassTrib;
var
  vRegClassTrib: TClassTrib;
begin
  if (vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REG_CLASS_TRIB.AsString = EmptyStr) then
  begin
    Exit;
  end;
  try
    vRegClassTrib := TClassTribController.RetornarDadosClassTrib(vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REG_CLASS_TRIB.AsString);

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vRegClassTrib.CtrbCodigo = EmptyStr) then
      begin
        vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REG_CLASS_TRIB.Clear;
        dbedtRTB_REG_CLASS_TRIB.SetFocus;
        raise Exception.Create('cClassTrib informado não Existe');
      end;
      vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REG_CST.AsString := vRegClassTrib.CtrbCst;
    end;
    edtRegCST.Text := vRegClassTrib.CST.CSTDescricao;
  finally
    FreeAndNil(vRegClassTrib);
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_CLASS_TRIBButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CLASS_TRIB.AsString := TClassTribController.AbrirTelaPesquisa(Self, '');
    CarregarDadosClassTrib;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_CLASS_TRIBExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosClassTrib;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_CPRES_CODButtonClick(Sender: TObject);
var
  vCodPres: Integer;
begin
  inherited;
  try
    vCodPres := TCredPresController.AbrirTelaPesquisa(Self);
    if (vCodPres > 0) then
    begin
      vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CPRES_COD.AsInteger := vCodPres;
      CarregarDadosClassTrib;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_CPRES_CODExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCredPres;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO.AsInteger := TNaturezaOperacao.AbrirTelaPesquisa(Self);
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_NATUREZA_OPERACAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_REG_CLASS_TRIBButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REG_CLASS_TRIB.AsString := TClassTribController.AbrirTelaPesquisa(Self, vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REG_CST.AsString);
    CarregarDadosRegClassTrib;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_REG_CLASS_TRIBExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegClassTrib;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.dbedtRTB_REG_CSTButtonClick(Sender: TObject);
begin
  inherited;
  try
    vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_REG_CST.AsString := TCSTController.AbrirTelaPesquisa(Self);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  vController.FecharQueryLookup;
  if (vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIA.Active) then
  begin
    vController.FinalizarCadastro('CAN', Acao);
  end;
  FreeAndNil(vController);
end;

procedure TFrmManRegraTributaria.FormShow(Sender: TObject);
begin
  vController := TRegraTributariaController.Create();
  dsTB_REGRA_TRIBUTARIA.DataSet := vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIA;
  dsLISTA_REGRAS_ESPECIFICAS.DataSet := vController.FDMRegraTRibutaria.fdqryLISTA_REGRAS_ESPECIFICAS;
  vAction := 'act_Cad_Regra_Tributaria';
  inherited;
  try
    vController.AbrirQueryLookup(Acao);
    vController.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_ID.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegraTributaria.pgcTribChange(Sender: TObject);
begin
  inherited;
  if (pgcTrib.ActivePage = tsREgEspecificas) then
  begin
    vController.AbrirRegrasEspecificas();
  end;
end;

function TFrmManRegraTributaria.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'cClassTrib', vController.FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_CLASS_TRIB.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtRTB_CLASS_TRIB.SetFocus;
    Result := False;
    Exit;
  end;
  Result := true;
end;

end.
