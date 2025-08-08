unit UManSelecionarCupons;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer, cxTextEdit,
  JvDBControls, JvToolEdit, Vcl.Mask, JvExMask, JvBaseEdits, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TfrmManSelecionarCupons = class(TFrmManPadrao)
    pnlItens: TPanel;
    cxgrdItensNotaFiscal: TcxGrid;
    cxgrdbtblvwCupom: TcxGridDBTableView;
    cxgrdlvl: TcxGridLevel;
    pnlDadosCupons: TPanel;
    lbl1: TLabel;
    lbl3: TLabel;
    lblNumeroSerie: TLabel;
    lbl4: TLabel;
    edtNumeroSerie: TcxTextEdit;
    lbl5: TLabel;
    lbl7: TLabel;
    edtCliente: TcxTextEdit;
    edtValorCupom: TJvCalcEdit;
    cxgrdbtblvwCupomNFC_DT_VENDA: TcxGridDBColumn;
    cxgrdbtblvwCupomNFC_COO: TcxGridDBColumn;
    cxgrdbtblvwCupomECF_NUMERO_SERIE: TcxGridDBColumn;
    cxgrdbtblvwCupomECF_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwCupomCFI_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwCupomCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwCupomCFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdlvlCupomItens: TcxGridLevel;
    cxgrdbtblvwCupomItens: TcxGridDBTableView;
    cxgrdbtblvwCupomItensCFII_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_PRODUTO_DIGITADO: TcxGridDBColumn;
    cxgrdbtblvwCupomItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwCupomItensCFII_TRIBUTACAO: TcxGridDBColumn;
    edtCOO: TJvCalcEdit;
    edtDataVenda: TJvDateEdit;
    edtECF: TJvComboEdit;
    btnIncluirCupom: TBitBtn;
    btnExcluirCupom: TBitBtn;
    btnFiltrarCupom: TBitBtn;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirCupomClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirCupomClick(Sender: TObject);
    procedure edtCOOExit(Sender: TObject);
    procedure edtDataVendaExit(Sender: TObject);
    procedure edtECFExit(Sender: TObject);
    procedure edtECFButtonClick(Sender: TObject);
    procedure edtECFKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFiltrarCupomClick(Sender: TObject);
  private
    { Private declarations }
    procedure IncluindoCupom();
    procedure ExcluindoCupom();
    procedure FiltrandoCupom();
    procedure ProcurandoCupom();
    procedure CarregarDadosECF();
    procedure LimparDados();
  public
    { Public declarations }
  end;

var
  frmManSelecionarCupons: TfrmManSelecionarCupons;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassGlobal, UDMBase, UClassSelecionarCupons,
  UntPesquisar, UClassOrcamentoConfig, UDMOrcamentoConfig, UManSelecionarCuponsFiltrar;

procedure TfrmManSelecionarCupons.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManSelecionarCupons.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cupom?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSelecionarCupons.GerarNotaFiscal();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCupons.btnExcluirCupomClick(Sender: TObject);
begin
  inherited;
  ExcluindoCupom();
end;

procedure TfrmManSelecionarCupons.btnFiltrarCupomClick(Sender: TObject);
begin
  inherited;
  FiltrandoCupom;
end;

procedure TfrmManSelecionarCupons.btnIncluirCupomClick(Sender: TObject);
var
  vCOO: string;
  vDataVenda: TDate;
  vECF: Integer;
begin
  inherited;
  vCoo       := TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(edtCOO.Text, '.'), '0', 6);
  vDataVenda := edtDataVenda.Date;
  vECF       := StrToInt(edtECF.Text);
  if (DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Locate('NFC_COO', VarArrayOf([vCOO, vDataVenda, vECF]),[])) then
  begin
    MessageDlg('Cupom Fiscal já foi incluído.', mtWarning, [mbOK], 0);
    LimparDados;
    edtCOO.SetFocus;
  end
  else
    IncluindoCupom
end;

procedure TfrmManSelecionarCupons.CarregarDadosECF;
var
  vECF: TECF;
begin
  if (edtECF.Text = EmptyStr) then
  begin
    edtNumeroSerie.Clear;
    Exit;
  end;
  vECF := UClassOrcamentoConfig.RetornarDadosECF(StrToInt(edtECF.Text));
  try
    edtNumeroSerie.Text   := vECF.ECFNumeroSerie;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vECF.ECFId = 0) then
      begin
        edtECF.Clear;
        edtECF.SetFocus;
        raise Exception.Create('ECF informado não Existe.');
      end;
    end;
  finally
    FreeAndNil(vECF);
  end;
end;

procedure TfrmManSelecionarCupons.edtCOOExit(Sender: TObject);
begin
  inherited;
  ProcurandoCupom();
end;

procedure TfrmManSelecionarCupons.edtDataVendaExit(Sender: TObject);
begin
  inherited;
  ProcurandoCupom();
end;

procedure TfrmManSelecionarCupons.edtECFButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassOrcamentoConfig.RetornaQueryPesquisa, 810, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtECF.Text := DMOrcamentoConfig.fdqryPESQUISA_ECFECF_ID.AsString;
        CarregarDadosECF;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCupons.edtECFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosECF;
    ProcurandoCupom();
    btnIncluirCupom.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCupons.edtECFKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (edtECF.Text = EmptyStr)) then
    edtECFExit(self);
end;

procedure TfrmManSelecionarCupons.ExcluindoCupom;
begin
  try
    UClassSelecionarCupons.ExcluirCupom;
    DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Refresh;
    LimparDados;
    edtCOO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCupons.FiltrandoCupom;
var
  pAberturaSelCupons: TParametro;
begin
  inherited;
  // Verifica se Cliente foi informado
  if (not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0)) then
  begin
    MessageDlg('Antes de Selecionar os Cupons informe o Cliente!', mtInformation, [mbYes], 0);
    Exit;
  end;

  // Abre Formulário de Seleção de Recebimentos
  pAberturaSelCupons.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  frmManSelecionarCuponsFiltrar := TfrmManSelecionarCuponsFiltrar.Create(Self, '', pAberturaSelCupons);
  try
    frmManSelecionarCuponsFiltrar.ShowModal;
    // Abrir Query dos ítens
    UClassSelecionarCupons.AbrirQueryLista(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  finally
    frmManSelecionarCuponsFiltrar.Release;
  end;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Refresh;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Refresh;
  edtCOO.SetFocus;
end;

procedure TfrmManSelecionarCupons.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) then
    IncluindoCupom
  else
  if (Key = VK_F10) then
    ExcluindoCupom
  else
  if (Key = VK_F4) then
    FiltrandoCupom;
end;

procedure TfrmManSelecionarCupons.FormShow(Sender: TObject);
begin
  inherited;
  UClassSelecionarCupons.FecharQueryLista;
  UClassSelecionarCupons.AbrirQueryLista(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  edtCOO.SetFocus;
end;

procedure TfrmManSelecionarCupons.IncluindoCupom;
begin
  try
    if (edtCOO.Text <> EmptyStr)  then
    begin
      UClassSelecionarCupons.IncluirCupom(edtCOO.Text, StrToInt(edtECF.Text), edtDataVenda.Date);
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Refresh;
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Refresh;
      LimparDados;
      edtCOO.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCupons.LimparDados;
begin
  edtCOO.Text         := EmptyStr;
  edtECF.Text         := EmptyStr;
  edtNumeroSerie.Text := EmptyStr;
  edtDataVenda.Text   := EmptyStr;
  edtCliente.Text     := EmptyStr;
  edtValorCupom.Text  := EmptyStr;
end;

procedure TfrmManSelecionarCupons.ProcurandoCupom;
begin
  if (edtCOO.Text <> EmptyStr) then
  begin
    UClassSelecionarCupons.ProcurarCupom(TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(edtCOO.Text, '.'), '0', 6), edtECF.Text, edtDataVenda.Date);
    if (DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_SITUACAO.AsString = 'C') then
    begin
      MessageDlg('Cupom Fiscal cancelado.', mtError, [mbOK], 0);
      LimparDados;
      edtCOO.SetFocus;
      Exit;
    end;
    if (DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.RecordCount = 1) then
    begin
      edtECF.Text        := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_ECF.AsString;
      edtDataVenda.Text  := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_DT_EMISSAO.AsString;
      edtCliente.Text    := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCLI_RSOCIAL_NOME.AsString;
      edtValorCupom.Text := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_VALOR_TOTAL.AsString;
      CarregarDadosECF;
    end
    else
      LimparDados;
  end;
end;

end.
