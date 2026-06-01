unit UManBorderoPagSelecionarPag;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,

  Data.DB,
  Vcl.StdCtrls, JvToolEdit,

  cxDBLookupComboBox, cxGridLevel,
  cxGridDBTableView, cxGrid,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxCheckBox, cxImageComboBox,
  cxContainer, Vcl.ImgList, Vcl.Mask, JvExMask, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, System.ImageList, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, cxCalc, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons;

type
  TFrmManBorderoPagSelecionarPag = class(TFrmManPadrao)
    cxgrdPagamentos: TcxGrid;
    cxgrdPagamentosDBTableView1: TcxGridDBTableView;
    cxgrdPagamentosLevel1: TcxGridLevel;
    pnlCabecalho: TPanel;
    Label6: TLabel;
    Label4: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    pnlRodape: TPanel;
    grpSelecionados: TGroupBox;
    Label9: TLabel;
    lblQtCred_Selecionado: TLabel;
    Label11: TLabel;
    lblTotalCred_Selecionado: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    lblQtRecebimento_Selecionado: TLabel;
    lblTotalRecebimento_Selecionado: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    lblQtdeJuros_Selecionado: TLabel;
    lblTotalJuros_Selecionado: TLabel;
    cxgrdPagamentosDBTableView1PAG_SELECIONADO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    ilPagamento: TImageList;
    btnFiltrar: TBitBtn;
    lbl1: TLabel;
    lbl2: TLabel;
    edtRazaoSocial: TcxTextEdit;
    edtCodFornecedor: TJvComboEdit;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdPagamentosDBTableView1PAG_PARCELA: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_VALOR: TcxGridDBColumn;
    cxgrdbclmnPAG_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnFOR_RSOCIAL_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cxgrdPagamentosDBTableView1PAG_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodFornecedorButtonClick(Sender: TObject);
    procedure edtCodFornecedorExit(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdPagamentosDBTableView1DataControllerFilterChanged(
      Sender: TObject);
    procedure cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMOPropertiesEditValueChanged(
      Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarSelecao;
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  FrmManBorderoPagSelecionarPag: TFrmManBorderoPagSelecionarPag;
  vSqlPadrao: string;

implementation

{$R *.dfm}

uses UDMBorderoPagamento, UClassBorderoPagamento, UClassGlobal,
  UClassFornecedor, UntPesquisar;

{ TFrmManBorderoPagSelecionarPag }
procedure TFrmManBorderoPagSelecionarPag.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBorderoPagSelecionarPag.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    UClassBorderoPagamento.IncluirBorderoPagamentoItem();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqrySEL_PAGAMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoPagSelecionarPag.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoPagamento.MarcarPagamentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagSelecionarPag.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassBorderoPagamento.MarcarPagamentos('N');
    UClassBorderoPagamento.FiltrarQuerySelecionarPagamentos(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger,
                                                            StrToIntDef(edtCodFornecedor.Text, 0),
                                                            edtVenctoInicial.Date,
                                                            edtVenctoFinal.Date);
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqrySEL_PAGAMENTOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagSelecionarPag.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoPagamento.MarcarPagamentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagSelecionarPag.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodFornecedor.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodFornecedor.Text));
  try
    edtRazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodFornecedor.Clear;
      edtRazaoSocial.Clear;
      edtCodFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManBorderoPagSelecionarPag.cxgrdPagamentosDBTableView1DataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoPagSelecionarPag.cxgrdPagamentosDBTableView1PAG_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoPagSelecionarPag.cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Refresh;
end;

procedure TFrmManBorderoPagSelecionarPag.cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Refresh;
end;

procedure TFrmManBorderoPagSelecionarPag.edtCodFornecedorButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagSelecionarPag.edtCodFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagSelecionarPag.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TFrmManBorderoPagSelecionarPag.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassBorderoPagamento.MarcarPagamentos('N');
  // Fechar Query Selecionar Recebimentos
  UClassBorderoPagamento.FecharQuerySelecionarPagamentos();
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Text := vSqlPadrao;
  cxgrdPagamentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManBorderoPagSelecionarPag.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManBorderoPagSelecionarPag.FormShow(Sender: TObject);
begin
  inherited;
    // Abrir Query Selecionar Recebimentos
  cxgrdPagamentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Text;
  //UClassBorderoPagamento.AbrirQuerySelecionarPagamentos(ParametroAbertura);
  UClassBorderoPagamento.FiltrarQuerySelecionarPagamentos(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger,
                                                          ParametroAbertura.pInteger02,
                                                          edtVenctoInicial.Date,
                                                          edtVenctoFinal.Date);

  UClassBorderoPagamento.MarcarPagamentos('N');
  edtCodFornecedor.Text := IntToStr(ParametroAbertura.pInteger02);
  CarregarDadosFornecedor;
  TotalizarSelecao;
  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManBorderoPagSelecionarPag.TotalizarSelecao;
var
  qtCredSelecionado, qtPagSelecionado, qtJurosSelecionado: Integer;
  vlCredSelecionado, vlPagSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Active) then
    Exit;
  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtPagSelecionado := 0;
  qtJurosSelecionado := 0;
  vlCredSelecionado := 0;
  vlPagSelecionado := 0;
  vlJurosSelecionado := 0;
  try
    reg := DMBorderoPagamento.fdqrySEL_PAGAMENTOS.GetBookmark;
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.DisableControls;
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.First;
    while (not (DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMBorderoPagamento.fdqrySEL_PAGAMENTOSPAG_SELECIONADO.AsString = 'S') then
      begin
        if (DMBorderoPagamento.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMBorderoPagamento.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end
        else
        if (DMBorderoPagamento.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'DP') then
        begin
          inc(qtPagSelecionado);
          vlPagSelecionado := vlPagSelecionado + DMBorderoPagamento.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end
        else
        if (DMBorderoPagamento.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMBorderoPagamento.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end;
      end;

      DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Next;
    end;
  finally
    if (reg <> nil) and (DMBorderoPagamento.fdqrySEL_PAGAMENTOS.RecordCount > 0) then
    begin
       DMBorderoPagamento.fdqrySEL_PAGAMENTOS.GotoBookmark(reg);
       DMBorderoPagamento.fdqrySEL_PAGAMENTOS.FreeBookmark(reg);
    end;
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.EnableControls;
  end;

  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtCredSelecionado + qtPagSelecionado + qtJurosSelecionado) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlPagSelecionado + vlJurosSelecionado - vlCredSelecionado);
  lblQtCred_Selecionado.Caption := IntToStr(qtCredSelecionado);
  lblQtdeJuros_Selecionado.Caption := IntToStr(qtJurosSelecionado);
  lblQtRecebimento_Selecionado.Caption := IntToStr(qtPagSelecionado);
  lblTotalCred_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCredSelecionado);
  lblTotalJuros_Selecionado.Caption := FormatFloat('#,###,##0.00', vlJurosSelecionado);
  lblTotalRecebimento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlPagSelecionado);

end;

end.
