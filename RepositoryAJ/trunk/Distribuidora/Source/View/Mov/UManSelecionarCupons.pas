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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxCore, cxDateUtils, cxMaskEdit, cxDropDownEdit, cxCalendar;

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
    tsNFCe: TTabSheet;
    pnlNFCe: TPanel;
    Panel2: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1ItensDBTableVieNFC_DT_VENDA: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNFC_COO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNF_SERIE: TcxGridDBColumn;
    gridItensDBTableView1NF_CLIENTE: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieCLI_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNF_VALOR_TOTAL: TcxGridDBColumn;
    cxGridDBTableView2: TcxGridDBTableView;
    gridItensDBTableView1ItensDBTableVieNFI_SEQUENCIA: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNFI_PRODUTO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableViePRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNFI_UNIDADE: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNFI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNFI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableVieNFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdlvlNFCe: TcxGridLevel;
    cxgrdlvlNFCeItens: TcxGridLevel;
    Panel3: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edtClienteNFCe: TcxTextEdit;
    edtVlrNFCe: TJvCalcEdit;
    btnIncluirNFCe: TBitBtn;
    btnExcluirNFCe: TBitBtn;
    btnFiltrarNFCe: TBitBtn;
    Label1: TLabel;
    edtNFCe: TJvComboEdit;
    edtIdNFCe: TcxTextEdit;
    Label3: TLabel;
    edtSerieNFCe: TJvCalcEdit;
    edtDataVendaNFCe: TcxDateEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirCupomClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirCupomClick(Sender: TObject);
    procedure edtCOOExit(Sender: TObject);
    procedure edtECFExit(Sender: TObject);
    procedure edtECFButtonClick(Sender: TObject);
    procedure edtECFKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFiltrarCupomClick(Sender: TObject);
    procedure edtNFCeButtonClick(Sender: TObject);
    procedure edtNFCeExit(Sender: TObject);
  private
    { Private declarations }
    procedure IncluindoCupom();
    procedure ExcluindoCupom();
    procedure FiltrandoCupom();
    procedure ProcurandoCupom();
    procedure ProcurandoNFCe();
    procedure CarregarDadosECF();
    procedure LimparDados();
    procedure CarregarDadosNotaImportada();
  public
    { Public declarations }
  end;

var
  frmManSelecionarCupons: TfrmManSelecionarCupons;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassGlobal, UDMBase, UClassSelecionarCupons,
  UntPesquisar, UClassECF, UDMECF, UManSelecionarCuponsFiltrar, UClassNotaFiscalEmitida;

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
    UClassSelecionarCupons.GerarNotaFiscal(ParametroAbertura.pString01);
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
  vCOO, vNumNFCe, vSerieNFCe: string;
  vDataVenda: TDate;
  vECF: Integer;
begin
  inherited;
  if (edtECF.Text <> EmptyStr) then
  begin
    vECF := StrToInt(edtECF.Text);
    vCoo := TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(edtCOO.Text, '.'), '0', 6);
    vDataVenda := edtDataVenda.Date;
  end
  else
  begin
    vNumNFCe := edtNFCe.Text;
    vSerieNFCe := edtSerieNFCe.Text;
    vDataVenda := edtDataVendaNFCe.Date;
  end;

  if (ParametroAbertura.pString01 = 'ECF')  then
  begin
    if (DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Locate('NFC_COO', VarArrayOf([vCOO, vDataVenda, vECF]),[])) then
    begin
      MessageDlg('Cupom Fiscal já foi incluído.', mtWarning, [mbOK], 0);
      LimparDados;
      edtCOO.SetFocus;
    end
    else
      IncluindoCupom
  end
  else
  begin
    if not(StrToIntDef(edtSerieNFCe.Text, 0) > 0) then
    begin
      MessageDlg('Nº SERIE não pode ser vazio.', mtWarning, [mbOK], 0);
      edtSerieNFCe.SetFocus;
      Exit;
    end;

    if not(StrToIntDef(edtNFCe.Text, 0) > 0) then
    begin
      MessageDlg('NUMERO NFC-e não pode ser vazio.', mtWarning, [mbOK], 0);
      edtNFCe.SetFocus;
      Exit;
    end;

    if (DMNotaFiscalEmitida.fdqryLISTA_NFCE.Locate('NFC_NUM_NFCE', VarArrayOf([vNumNFCe, vDataVenda, vSerieNFCe]),[])) then
    begin
      MessageDlg('Cupom Fiscal já foi incluído.', mtWarning, [mbOK], 0);
      LimparDados;
      edtSerieNFCe.SetFocus;
    end
    else
      IncluindoCupom
  end;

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
  vECF := UClassECF.RetornarDadosECF(StrToInt(edtECF.Text));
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

procedure TfrmManSelecionarCupons.CarregarDadosNotaImportada;
begin
  if (edtNFCe.Text <> EmptyStr) then
  begin
    if (DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_STATUS.AsString = 'C') then
    begin
      MessageDlg('NFC-e cancelada.', mtError, [mbOK], 0);
      LimparDados;
      edtNFCe.SetFocus;
      Exit;
    end;
    LimparDados;
    edtNFCe.Text          := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_NUMERO.AsString;
    edtSerieNFCe.Text     := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_SERIE.AsString;
    edtIdNFCe.Text        := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_ID.AsString;
    edtDataVendaNFCe.Text := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_DT_EMISSAO.AsString;
    edtClienteNFCe.Text   := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_DESTINATARIO.AsString;
    edtVlrNFCe.Text       := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_VALOR_TOTAL.AsString;
  end;
end;

procedure TfrmManSelecionarCupons.edtCOOExit(Sender: TObject);
begin
  inherited;
  ProcurandoCupom();
end;

procedure TfrmManSelecionarCupons.edtECFButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa, 810, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtECF.Text := DMECF.fdqryPESQUISA_ECFECF_ID.AsString;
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

procedure TfrmManSelecionarCupons.edtNFCeButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNotaFiscalEmitida.RetornarQueryPesquisa('E', '65'), 1150, 665);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NFC-e';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNFCe.Text := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_NUMERO.AsString;
        CarregarDadosNotaimportada;
        btnIncluirNFCe.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassNotaFiscalEmitida.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCupons.edtNFCeExit(Sender: TObject);
begin
  inherited;
  ProcurandoNFCe();
end;

procedure TfrmManSelecionarCupons.ExcluindoCupom;
begin
  try
    if ParametroAbertura.pString01 = 'ECF' then
    begin
      UClassSelecionarCupons.ExcluirCupom(ParametroAbertura.pString01);
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Refresh;
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Refresh;
      edtCOO.SetFocus;
    end
    else
    begin
      UClassSelecionarCupons.ExcluirCupom(ParametroAbertura.pString01);
      DMNotaFiscalEmitida.fdqryLISTA_NFCe.Refresh;
      DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.Refresh;
      edtNFCe.SetFocus;
    end;
    LimparDados;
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
  if (ParametroAbertura.pString01 = 'ECF') then
  begin
    tsNFCe.TabVisible := False;
    UClassSelecionarCupons.FecharQueryLista;
    UClassSelecionarCupons.AbrirQueryLista(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    edtCOO.SetFocus;
  end
  else
  begin
    tsDadosPrincipais.TabVisible := False;
    UClassSelecionarCupons.FecharQueryListaNFCe;
    UClassSelecionarCupons.AbrirQueryListaNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    edtSerieNFCe.SetFocus;
  end;
end;

procedure TfrmManSelecionarCupons.IncluindoCupom;
begin
  try
    if (edtCOO.Text <> EmptyStr)  then
    begin
      UClassSelecionarCupons.IncluirCupom(edtCOO.Text,
                                          EmptyStr,
                                          StrToInt(edtECF.Text),
                                          0,
                                          0,
                                          edtDataVenda.Date);
      UClassSelecionarCupons.AbrirQueryLista(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Refresh;
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Refresh;
      LimparDados;
      edtCOO.SetFocus;
    end;

    if (edtNFCe.Text <> EmptyStr)  then
    begin
      UClassSelecionarCupons.IncluirCupom(EmptyStr,
                                          '65',
                                          StrToInt(edtSerieNFCe.Text),
                                          StrToInt(edtNFCe.Text),
                                          StrToInt(edtIdNFCe.Text),
                                          edtDataVendaNFCe.Date);
      UClassSelecionarCupons.AbrirQueryListaNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      DMNotaFiscalEmitida.fdqryLISTA_NFCe.Refresh;
      DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.Refresh;
      LimparDados;
      edtSerieNFCe.SetFocus;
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
  edtCOO.Text           := EmptyStr;
  edtECF.Text           := EmptyStr;
  edtNumeroSerie.Text   := EmptyStr;
  edtDataVenda.Text     := EmptyStr;
  edtCliente.Text       := EmptyStr;
  edtValorCupom.Text    := EmptyStr;
  edtIdNFCe.Text        := EmptyStr;
  edtNFCe.Text          := EmptyStr;
  edtDataVendaNFCe.Text := EmptyStr;
  edtSerieNFCe.Text     := EmptyStr;
  edtClienteNFCe.Text   := EmptyStr;
  edtVlrNFCe.Text       := EmptyStr;
end;

procedure TfrmManSelecionarCupons.ProcurandoCupom;
begin
  if (edtCOO.Text <> EmptyStr) then
  begin
    UClassSelecionarCupons.ProcurarCupom(TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(edtCOO.Text, '.'), '0', 6),
                                         edtECF.Text,
                                         edtDataVenda.Date,
                                         'ECF');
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

procedure TfrmManSelecionarCupons.ProcurandoNFCe;
begin
  if (edtNFCe.Text <> EmptyStr) then
  begin
    UClassSelecionarCupons.ProcurarCupom(TGlobal.GetInstance.RemovePalavra(edtNFCe.Text, '.'),
                                         edtSerieNFCe.Text,
                                         edtDataVenda.Date,
                                         'NFCe');

    if (DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.RecordCount > 0) then
      CarregarDadosNotaImportada
    else
    begin
      MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      LimparDados;
      edtSerieNFCe.SetFocus;
    end;
  end;
end;

end.
