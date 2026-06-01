unit UManBorderoResiduo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExStdCtrls, JvCombobox,
  JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  cxDBEdit, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, Vcl.DBCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.ImgList, System.ImageList, cxCurrencyEdit, cxCheckBox,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxButtons, cxPC;

type
  TFrmManBorderoResiduo = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl7: TLabel;
    dbedtBDS_ID: TcxDBTextEdit;
    dbedtBDS_DT_EMISSAO: TJvDBDateEdit;
    dbcbbBDS_STATUS: TJvDBComboBox;
    lbl3: TLabel;
    dbcbbBDS_TIPO: TJvDBComboBox;
    pgcItens: TcxPageControl;
    tsRecebimentos: TcxTabSheet;
    pnlRecebimento: TPanel;
    pnlControleRec: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    btnExcluirRec: TBitBtn;
    btnSelecionarRec: TBitBtn;
    tsPagamentos: TcxTabSheet;
    pnlPagamentos: TPanel;
    pnl1: TPanel;
    pnl2: TPanel;
    btnExcluirPagamento: TBitBtn;
    btnSelecionarPagamentos: TBitBtn;
    cxgrdbclmnRecebimentosDBTableView1BDSR_SEQUECIAL: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1BDSR_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1BDSR_VALOR: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    ilRecebimento: TImageList;
    cxgrdPagamentos: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Label1: TLabel;
    Label2: TLabel;
    dbtxtBDS_QTDE_CREDITO_PAG: TDBText;
    dbtxtBDS_QTDE_PAG: TDBText;
    Label3: TLabel;
    dbtxtBDS_VALOR_PAG: TDBText;
    Label4: TLabel;
    dbtxtFC_VALOR_CREDITO_PAG: TDBText;
    cxgrdbtblvwRecebimentosDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1BDSR_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1BDSR_VALOR_MULTA: TcxGridDBColumn;
    Label5: TLabel;
    Label6: TLabel;
    Label16: TLabel;
    dbedtFC_VALOR_CREDITO_REC: TcxDBCurrencyEdit;
    dbedtFC_VALOR_JUROS: TcxDBCurrencyEdit;
    dbedtFC_VALOR_DESCONTO: TcxDBCurrencyEdit;
    cxgrdbtblvwRecebimentosDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    Label7: TLabel;
    dbedtFC_VALOR_REC: TcxDBCurrencyEdit;
    tsMovimentosPlanoContas: TcxTabSheet;
    Panel1: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbtblvwRecebimentosDBTableView1REC_BOLETO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnSelecionarRecClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcluirRecClick(Sender: TObject);
    procedure dbcbbBDS_TIPOChange(Sender: TObject);
    procedure btnSelecionarPagamentosClick(Sender: TObject);
    procedure btnExcluirPagamentoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
  public
    { Public declarations }
  end;

var
  FrmManBorderoResiduo: TFrmManBorderoResiduo;

implementation

{$R *.dfm}

uses UDMBorderoResiduo, UClassBorderoResiduo, UClassGlobal, UManBorderoResiduoSelecionarRec,
  UManBorderoResiduoSelecionarPag;

procedure TFrmManBorderoResiduo.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Habilitar Cabeçalho
  pnlCabecalho.Enabled := (Acao = 'I');
  tsRecebimentos.TabVisible := False;
  tsPagamentos.TabVisible := False;

  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    AjustarControlesTela('TIPO');
    btnSelecionarRec.Enabled        := (Acao = 'I');
    btnExcluirRec.Enabled           := (Acao = 'I');
    btnSelecionarPagamentos.Enabled := (Acao = 'I');
    btnExcluirPagamento.Enabled     := (Acao = 'I');
    if (Acao = 'I') then dbcbbBDS_TIPO.SetFocus;
  end
  else
  if (pSituacao = 'CONF.CABECALHO') then
    pnlCabecalho.Enabled := (not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.RecordCount > 0) and not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.RecordCount > 0))
  else
  if (pSituacao = 'TIPO') then
  begin
    if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_TIPO.AsString = 'R') then
      pgcItens.ActivePage := tsRecebimentos
    else
    if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_TIPO.AsString = 'P') then
      pgcItens.ActivePage := tsPagamentos;
  end;
end;

procedure TFrmManBorderoResiduo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Resíduo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoResiduo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoResiduo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar o Borderô de Resíduo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Borderô de Resíduo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoResiduo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoResiduo.btnExcluirPagamentoClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.RecordCount > 0) then
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Delete;
  UClassBorderoResiduo.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoResiduo.btnExcluirRecClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.RecordCount > 0) then
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Delete;
  UClassBorderoResiduo.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoResiduo.btnSelecionarPagamentosClick(Sender: TObject);
begin
  inherited;
  // Abre Formulário de Seleção de Pagamentos
  Application.CreateForm(TfrmManBorderoResiduoSelecionarPag, frmManBorderoResiduoSelecionarPag);
  try
    frmManBorderoResiduoSelecionarPag.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoResiduo.FecharQueryPagamentos;
    UClassBorderoResiduo.AbrirQueryPagamentos(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoResiduo.CalcularValorBordero(Acao);
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  finally
    frmManBorderoResiduoSelecionarPag.Release;
  end;
  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManBorderoResiduo.btnSelecionarRecClick(Sender: TObject);
begin
  inherited;
    // Abre Formulário de Seleção de Recebimentos
  Application.CreateForm(TFrmManBorderoResiduoSelecionarRec, FrmManBorderoResiduoSelecionarRec);
  try
    FrmManBorderoResiduoSelecionarRec.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoResiduo.FecharQueryRecebimentos;
    UClassBorderoResiduo.AbrirQueryRecebimentos(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoResiduo.CalcularValorBordero(Acao);
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  finally
    FrmManBorderoResiduoSelecionarRec.Release;
  end;
  cxgrdRecebimentos.SetFocus;
end;

procedure TFrmManBorderoResiduo.dbcbbBDS_TIPOChange(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('TIPO');
end;

procedure TFrmManBorderoResiduo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) and (pgcItens.ActivePage = tsRecebimentos) then
    btnSelecionarRec.Click
  else
  if (Key = VK_F8) and (pgcItens.ActivePage = tsPagamentos) then
    btnSelecionarPagamentos.Click
  else
  if (Key = VK_F10) and (pgcItens.ActivePage = tsRecebimentos) then
    btnExcluirRec.Click
  else
  if (Key = VK_F10) and (pgcItens.ActivePage = tsPagamentos) then
    btnExcluirPagamento.Click;
end;

procedure TFrmManBorderoResiduo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoResiduo.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManBorderoResiduo.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
