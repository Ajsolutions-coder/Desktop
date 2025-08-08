unit UManSelecionarCuponsFiltrar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxImageComboBox, cxCalc,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, JvToolEdit, cxTextEdit, Vcl.Mask, JvExMask, system.DateUtils,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TfrmManSelecionarCuponsFiltrar = class(TFrmManPadrao)
    pnl1: TPanel;
    pnlCabecalho: TPanel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    edtRazaoSocial: TcxTextEdit;
    edtCodCliente: TJvComboEdit;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    pnlRodape: TPanel;
    grpSelecionados: TGroupBox;
    cxgrdCupons: TcxGrid;
    cxgrdbtblvwCuponsDBTableView1: TcxGridDBTableView;
    cxgrdbtblvwCuponsDBTableView1CFI_SELECIONADO: TcxGridDBColumn;
    cxgrdlvlCuponsLevel1: TcxGridLevel;
    cxgrdbtblvwCuponsDBTableView1CFI_COO: TcxGridDBColumn;
    cxgrdbtblvwCuponsDBTableView1CFI_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwCuponsDBTableView1CFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwCuponsDBTableView1CFI_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwCuponsDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwCuponsDBTableView1ECF_NUMERO_SERIE: TcxGridDBColumn;
    cxgrdbtblvwCuponsDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    lblQtCupons_Selecionado: TLabel;
    lbl5: TLabel;
    lblTotalCupons_Selecionado: TLabel;
    lbl6: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdbtblvwCuponsDBTableView1CFI_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarSelecao();
    procedure CarregarDadosCliente();

  public
    { Public declarations }
  end;

var
  frmManSelecionarCuponsFiltrar: TfrmManSelecionarCuponsFiltrar;
  vSqlPadrao: string;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassSelecionarCupons, UntPesquisar, UClassCliente,
  UClassGlobal, UDMCliente;

procedure TfrmManSelecionarCuponsFiltrar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManSelecionarCuponsFiltrar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Active) then
      UClassSelecionarCupons.IncluirCuponsSelecionados();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL),   mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManSelecionarCuponsFiltrar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSelecionarCupons.MarcarCupons('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCuponsFiltrar.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtDataFinal.Date < edtDataInicial.Date) then
    begin
      raise Exception.Create('A Data de Emissão Inicial não pode ser maior que a Data de Emissão Final');
      edtDataInicial.SetFocus;
    end;
    UClassSelecionarCupons.MarcarCupons('N');
    UClassSelecionarCupons.FiltrarQuerySelecionarCupons(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, StrToInt(edtCodCliente.Text), edtDataInicial.Date, edtDataFinal.Date);
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Refresh;
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCuponsFiltrar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSelecionarCupons.MarcarCupons('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCuponsFiltrar.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodCliente.Text));
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManSelecionarCuponsFiltrar.cxgrdbtblvwCuponsDBTableView1CFI_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TfrmManSelecionarCuponsFiltrar.edtCodClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCuponsFiltrar.edtCodClienteExit(Sender: TObject);
begin
  inherited;
  try
    UClassSelecionarCupons.MarcarCupons('N');
    UClassSelecionarCupons.FecharQuerySelecionarCupons;
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCuponsFiltrar.edtCodClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
    edtCodClienteButtonClick(self);
end;

procedure TfrmManSelecionarCuponsFiltrar.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if (edtDataInicial.Date > edtDataFinal.Date) then
     edtDataFinal.Date  := edtDataInicial.Date;
end;

procedure TfrmManSelecionarCuponsFiltrar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassSelecionarCupons.MarcarCupons('N');
  // Fechar Query Selecionar Cupons
  UClassSelecionarCupons.FecharQuerySelecionarCupons();
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Text := vSqlPadrao;
  cxgrdbtblvwCuponsDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TfrmManSelecionarCuponsFiltrar.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TfrmManSelecionarCuponsFiltrar.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Query Selecionar Cupons
  cxgrdbtblvwCuponsDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Text;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  UClassSelecionarCupons.FiltrarQuerySelecionarCupons(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger, edtDataInicial.Date, edtDataFinal.Date);
  UClassSelecionarCupons.MarcarCupons('N');
  edtCodCliente.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsString;
  CarregarDadosCliente;
  TotalizarSelecao;
  cxgrdCupons.SetFocus;
end;

procedure TfrmManSelecionarCuponsFiltrar.TotalizarSelecao;
var
  qtSel: Integer;
  vlCupomSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Active) then
    Exit;
  // Atualizar dados rodapé
  qtSel := 0;
  vlCupomSelecionado := 0;
  reg := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.GetBookmark;
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.First;
    while (not (DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_SELECIONADO.AsString = 'S') then
      begin
        vlCupomSelecionado := vlCupomSelecionado + DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_VALOR_TOTAL.AsFloat;
        inc(qtSel);
      end;
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Next;
    end;
  finally
    if (reg <> nil) and (DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.RecordCount > 0) then
    begin
       DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.GotoBookmark(reg);
       DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.FreeBookmark(reg);
    end;
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.EnableControls;
  end;
  // Atualizar Labels
  lblQtCupons_Selecionado.Caption := IntToStr(qtSel);
  lblTotalCupons_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCupomSelecionado);
end;

end.
