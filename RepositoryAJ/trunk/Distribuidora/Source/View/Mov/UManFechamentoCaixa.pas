unit UManFechamentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit, cxDropDownEdit, cxCalendar,
  cxTextEdit, cxMaskEdit, cxSpinEdit, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxGDIPlusClasses, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, UClassGlobal, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxCustomData, cxFilter,
  cxData, ACBrBase, ACBrEnterTab, System.StrUtils, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManFechamentoCaixa = class(TFrmManPadrao)
    tsOrcamento: TcxTabSheet;
    pnlOrcamento: TPanel;
    cxGrid1: TcxGrid;
    cxgrdbtblvwOrcamento: TcxGridDBTableView;
    cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdbtblvwOrcamentoCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwOrcamentoUSU_NOME: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxgrdbtblvwParcelas: TcxGridDBTableView;
    cxgrdbtblvwParcelasORCP_PARCELA: TcxGridDBColumn;
    cxgrdbtblvwParcelasORCP_VALOR: TcxGridDBColumn;
    cxgrdbtblvwParcelasORCP_ESPECIE_MOEDA: TcxGridDBColumn;
    grpValores: TGroupBox;
    cxgrdValoresCaixa: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxGridLevel6: TcxGridLevel;
    cxGridDBTableView5FHCI_ESPECIE_MOEDA: TcxGridDBColumn;
    cxGridDBTableView5FHCI_VALOR_MOEDA: TcxGridDBColumn;
    cxGridDBTableView5FHCI_VALOR_GAVETA: TcxGridDBColumn;
    cxGridDBTableView5FHCI_DIFERENCA: TcxGridDBColumn;
    cxGridDBTableView5FHCI_VALOR_SANGRIA: TcxGridDBColumn;
    cxGridDBTableView5FHCI_TOTAL_MOEDA: TcxGridDBColumn;
    cxGridDBTableView5FHCI_VALOR_SUPRIMENTO: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    pnlCabecalho: TPanel;
    grpTotais: TGroupBox;
    dbedtFHC_QTDE_VENDA: TcxDBCurrencyEdit;
    Label8: TLabel;
    dbedtFHC_VALOR_VENDA: TcxDBCurrencyEdit;
    dbedtFHC_VALOR_SUP: TcxDBCurrencyEdit;
    Label10: TLabel;
    dbedtFHC_VALOR_SAN: TcxDBCurrencyEdit;
    Label11: TLabel;
    dbedtFHC_VALOR_TOTAL: TcxDBCurrencyEdit;
    Label12: TLabel;
    dbedtFHC_VALOR_GAVETA: TcxDBCurrencyEdit;
    Label13: TLabel;
    dbedtFHC_VALOR_DIFERENCA: TcxDBCurrencyEdit;
    Label16: TLabel;
    tsSupSang: TcxTabSheet;
    Panel1: TPanel;
    cxGrid2: TcxGrid;
    cxgrdbtblvwSupSan: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxgrdbtblvwSupSanORCS_ID: TcxGridDBColumn;
    cxgrdbtblvwSupSanORCS_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwSupSanORCS_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbtblvwSupSanORCS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwSupSanORCS_TIPO: TcxGridDBColumn;
    cxgrdbtblvwSupSanUSU_NOME: TcxGridDBColumn;
    cxStyle2: TcxStyle;
    tsCupomFiscal: TcxTabSheet;
    tsCupomSanSun: TcxTabSheet;
    cxGrid3: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGridLevel4: TcxGridLevel;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel5: TcxGridLevel;
    tsAuditoria: TcxTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    cxStyle3: TcxStyle;
    cxGrid5: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel7: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    lbl1: TLabel;
    cxgrdbclmnGridDBTableView3CFSS_ECF: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_ID: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_DATA_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_VALOR: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_USUARIO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_STATUS: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_FECHAMENTO_CAIXA: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_TIPO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3USU_NOME: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3CFSS_OBS: TcxGridDBColumn;
    cxgrdbtblvwSupSanORCS_OBS: TcxGridDBColumn;
    grpCabecalho: TGroupBox;
    lbl2: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtFHC_ID: TcxDBTextEdit;
    dbcbbFHC_STATUS: TJvDBComboBox;
    dbcbbFHC_SISTEMA: TJvDBComboBox;
    dbedtFHC_DT_LANCAMENTO: TcxDBTextEdit;
    grpPdv: TGroupBox;
    lbl8: TLabel;
    lbl10: TLabel;
    edtDescricaoCaixa: TcxTextEdit;
    dbedtFHC_ECF: TcxDBTextEdit;
    grpCaixaDestino: TGroupBox;
    lbl7: TLabel;
    lbl9: TLabel;
    dbedtFHC_CAIXA: TJvDBComboEdit;
    edtNomeCaixaDestino: TcxTextEdit;
    tsChequeRecebido: TcxTabSheet;
    pnl4: TPanel;
    cxgrdChequeRecebido: TcxGrid;
    cxgrdbtblvwCadastroDBTableView3: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView3CHR_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_SITUACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel8: TcxGridLevel;
    btnExtraIncluir: TBitBtn;
    btnExtraAlterar: TBitBtn;
    btnExtraExcluir: TBitBtn;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label1: TLabel;
    dbedtFHC_DT_FECHAMENTO: TJvDBDateEdit;
    lbl3: TLabel;
    tsRecebimentos: TcxTabSheet;
    tsPagamentos: TcxTabSheet;
    pnl3: TPanel;
    cxgrd1: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2BDR_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_TOTAL_RECEBER: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel9: TcxGridLevel;
    Panel2: TPanel;
    cxGrid6: TcxGrid;
    cxGridDBTableView6: TcxGridDBTableView;
    gridItensDBTableView1ItensDBTableVieBDP_STATUS: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_ID: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_DT_EMISSAO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_VALOR_TOTAL_PAGAR: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_VALOR_PAGO_TOTAL: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_VALOR_PAGO_CHEQUE_REC: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_VALOR_PAGO_DINHEIRO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_VALOR_PAGO_CARTAO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieBDP_FORNECEDOR: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieFOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel10: TcxGridLevel;
    lbl11: TLabel;
    gridItensDBTableView1FHCI_VALOR_PAGO: TcxGridDBColumn;
    dbedtFHC_VALOR_PAGO: TcxDBCurrencyEdit;
    Label2: TLabel;
    gridItensDBTableView1FHCI_VALOR_REC: TcxGridDBColumn;
    dbedtFHC_VALOR_REC: TcxDBCurrencyEdit;
    Label3: TLabel;
    tsOS: TcxTabSheet;
    cxgrd2: TcxGrid;
    cxgrdbtblvw: TcxGridDBTableView;
    cxgrdbclmnOS_STATUS: TcxGridDBColumn;
    cxgrdbclmnOS_ID: TcxGridDBColumn;
    cxgrdbclmnOS_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnOS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnOS_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnUSU_NOME: TcxGridDBColumn;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmn8: TcxGridDBColumn;
    cxgrdbclmn9: TcxGridDBColumn;
    cxgrdbclmn10: TcxGridDBColumn;
    cxgrdlvl: TcxGridLevel;
    tsGeladeira: TcxTabSheet;
    cxgrd: TcxGrid;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdbclmnGrid1DBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1VITI_QTDE: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1QUANTIDADE_VENDIDA: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1QUANTIDADE_DISPONIVEL: TcxGridDBColumn;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrdbclmnGridDBTableView4BDR_VALOR_RECEBIDO_PIX: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cxGridDBTableView5EditValueChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtFHC_CAIXAExit(Sender: TObject);
    procedure dbedtFHC_CAIXAButtonClick(Sender: TObject);
    procedure dbedtFHC_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnExtraIncluirClick(Sender: TObject);
    procedure btnExtraAlterarClick(Sender: TObject);
    procedure btnExtraExcluirClick(Sender: TObject);
    procedure cxGridDBTableView5FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGridDBTableView5CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
    procedure CarregarDadosCaixa();
    procedure CarregarDadosCaixaDestino();
    procedure CarregarDadosUsuario();
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;

    procedure AbrirFormularioManutencao();

  public
    vCodigoFechamento: Integer;
    vDelivery: Boolean;
    { Public declarations }
  end;

var
  FrmManFechamentoCaixa: TFrmManFechamentoCaixa;
  vAbertura: TParametro;
  vAcaoItem: string;
  vValorDinheiro: Currency;

implementation

{$R *.dfm}

uses UDMFechamentoCaixa, UClassFechamentoCaixa,
  UClassECF, UClassAuditoria, UClassCupomFiscal, UClassCaixa, UntPesquisar,
  UDMCaixa, UManFxCaixaItem, UClassOrcamento, UDMOrcamento,
  UManFechamentoCaixaConfig;

procedure TFrmManFechamentoCaixa.AbrirFormularioManutencao;
begin
  try
    try
      if (vAcaoItem <> 'I') then
        ParametroAbertura.pString01 := DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString;
      ParametroAbertura.pInteger01 := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
      frmManFxCaixaItem := TfrmManFxCaixaItem.Create(Self, vAcaoItem, ParametroAbertura);
      frmManFxCaixaItem.ShowModal;
    finally
      frmManFxCaixaItem.Release;
    end;
    UClassFechamentoCaixa.AbrirQueryListaItens(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
    UClassFechamentoCaixa.CalcularFechamentoCaixa;
    cxgrdValoresCaixa.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCaixa.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage   := tsDadosPrincipais;
    pnlCabecalho.Enabled       := True;
    //grpCabecalho.Enabled       := False;
    grpPdv.Enabled             := False;
    grpCaixaDestino.Enabled    := True;
    pnlDados.Enabled           := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or ((Acao = 'A'));
    CarregarDadosCaixa;
    CarregarDadosUsuario;
    CarregarDadosCaixaDestino;
    tsOrcamento.TabVisible   := (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N');
    tsSupSang.TabVisible     := (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N');
    tsCupomFiscal.TabVisible := (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S');
    tsCupomSanSun.TabVisible := (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S');
    tsGeladeira.TabVisible := (TGlobal.GetInstance.EmpTipoEmpresa = 'R');

    grpCaixaDestino.Enabled := not(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S');

    vValorDinheiro := 0;

    IF not(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S') then
    begin
      if ((Acao = 'I') or ((Acao = 'A'))) then
        dbedtFHC_CAIXA.SetFocus;
    end;

    if (vDelivery = True) then
    begin
      btnExtraIncluir.Visible := True;
      btnExtraAlterar.Visible := True;
      btnExtraExcluir.Visible := True;
      btnExtraIncluir.Enabled := True;
      btnExtraAlterar.Enabled := True;
      btnExtraExcluir.Enabled := True;
    end
    else
    begin
      btnExtraIncluir.Visible := False;
      btnExtraAlterar.Visible := False;
      btnExtraExcluir.Visible := False;
    end;
  end;
end;

procedure TFrmManFechamentoCaixa.btnExtraAlterarClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencao;
end;

procedure TFrmManFechamentoCaixa.btnExtraExcluirClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencao;
end;

procedure TFrmManFechamentoCaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'I')and (not((MessageDlg('Deseja Cancelar a inclusão do Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrYes))) then
      Exit;
    UClassFechamentoCaixa.FinalizarCadastro('CAN', Acao);
    vCodigoFechamento := 0;
    ModalResult := mrCancel;
    if (vDelivery = False) then
      Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCaixa.btnConfirmarClick(Sender: TObject);
var
  vFechamento: Integer; // Armazenar id do fechamento para imprimir
  vSistema, vEcf: string;     // Armazenar se é SISTEMA = S ou N para impressao
begin
  inherited;
  try
    vFechamento := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
    vSistema := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString;
    vEcf := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsString;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if (Acao = 'I') and not(MessageDlg('Tem certeza que deseja Fechar o Caixa?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;
    if ((Acao = 'C')and not((MessageDlg('Deseja Cancelar o Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrYes))) then
      Exit;
    UClassFechamentoCaixa.FinalizarCadastro('CON', Acao);
    if (vSistema = 'N') then
    begin
      if (ifthen(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_POR_DATA.AsString = 'S', 'S', 'N') = 'N') then
      begin
        if (Acao = 'I') and (MessageDlg('Deseja Imprimir Fechamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
          UClassFechamentoCaixa.ImprimirFechamentoCaixa(vFechamento, 0, vEcf);
      end;
    end;
    ModalResult := mrOk;

    if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_ABRIR_GAVETA.AsString = 'S' ) then
      AbrirGaveta(True);

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCaixa.btnExtraIncluirClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencao;
end;

procedure TFrmManFechamentoCaixa.CarregarDadosCaixa;
var
  vCaixa: TECF;
begin
  if not(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger > 0) then
    Exit;
  vCaixa := UClassECF.RetornarDadosECF(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger);
  try
    edtDescricaoCaixa.Text := vCaixa.ECFDescricao;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManFechamentoCaixa.CarregarDadosCaixaDestino;
var
  vCaixa: TCaixa;
begin
  if (StrToIntDef(dbedtFHC_CAIXA.Text, 0) = 0) then
  begin
    dbedtFHC_CAIXA.Clear;
    edtNomeCaixaDestino.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtFHC_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrado, verifique!', mtWarning, [mbOk], 0);
      dbedtFHC_CAIXA.Clear;
      dbedtFHC_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixaDestino.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManFechamentoCaixa.CarregarDadosUsuario;
begin
end;

procedure TFrmManFechamentoCaixa.cxGridDBTableView5CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxGridDBTableView5FHCI_ESPECIE_MOEDA.Index] = 'TR') then
  begin
    ACanvas.Canvas.Font.Color := $00C993FF;
  end;

end;

procedure TFrmManFechamentoCaixa.cxGridDBTableView5EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  try
    UClassFechamentoCaixa.CalcularFechamentoItem();
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManFechamentoCaixa.cxGridDBTableView5FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if ((DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString = 'BG') or
  (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString = 'SD'))
  then
  begin
    btnExtraAlterar.Enabled := True;
    btnExtraExcluir.Enabled := True;
  end
  else
  begin
    btnExtraAlterar.Enabled := False;
    btnExtraExcluir.Enabled := False;
  end;
end;

procedure TFrmManFechamentoCaixa.dbedtFHC_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaDestino;
      dbedtFHC_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManFechamentoCaixa.dbedtFHC_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaDestino;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCaixa.dbedtFHC_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtFHC_CAIXA.Text = EmptyStr) then
    dbedtFHC_CAIXAButtonClick(sender);
end;

procedure TFrmManFechamentoCaixa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Key := 0;
    Exit;
  end;
  if ((Key = VK_F2) and (btnExtraIncluir.Enabled = True)) then
  begin
    btnExtraIncluirClick(Self);
    Exit;
  end
  else
  if ((Key = VK_F3) and (btnExtraAlterar.Enabled = True)) then
  begin
    btnExtraAlterarClick(Self);
    Exit;
  end
  else
  if ((Key = VK_F10) and (btnExtraExcluir.Enabled = True)) then
  begin
    btnExtraExcluirClick(Self);
    Exit;
  end;
end;

procedure TFrmManFechamentoCaixa.FormShow(Sender: TObject);
begin
  inherited;
  try
    if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.RecordCount = 0) then
      UClassFechamentoCaixa.AbrirQueryConf;

    //Carrego as configurações da pre-venda
    UClassOrcamento.CarregarConfiguracaoECF;

    UClassFechamentoCaixa.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
    vCodigoFechamento := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManFechamentoCaixa.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_FECHAMENTO_CAIXA', DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsString, DMFechamentoCaixa.fdtrnsFechamentoCaixa);
  end
end;

function TFrmManFechamentoCaixa.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAIXA DESTINO', dbedtFHC_CAIXA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFHC_CAIXA.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_TOTAL.AsCurrency > 0)  then
//  begin
//    mensagem := 'Não é possível fechar caixa sem Valor de Venda - VERIFIQUE';
//    Result := False;
//    Exit;
//  end;

  Result := True;
end;

end.
