unit UFrmManBorderoNegSelecionarPag;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxCalc, cxContainer, JvToolEdit, cxTextEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.ImgList,
  System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TfrmManBorderoNegSelecionarPag = class(TFrmManPadrao)
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbtblvwRecebimentosDBTableView1REC_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1FC_VALOR_RECEBER: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    pnlRodape: TPanel;
    grpSelecionados: TGroupBox;
    lbl5: TLabel;
    lblQtCred_Selecionado: TLabel;
    lbl6: TLabel;
    lblTotalCred_Selecionado: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lblQtRecebimento_Selecionado: TLabel;
    lblTotalRecebimento_Selecionado: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lblQtdeJuros_Selecionado: TLabel;
    lblTotalJuros_Selecionado: TLabel;
    pnlCabecalho: TPanel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    edtRazaoSocial: TcxTextEdit;
    edtCodCliente: TJvComboEdit;
    ilRecebimento: TImageList;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdbclmnRecebimentosDBTableView1REC_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwRecebimentosDBTableView1REC_SELECIONADOPropertiesEditValueChanged(
      Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvwRecebimentosDBTableView1DataControllerFilterChanged(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarSelecao();
    procedure CarregarDadosCliente();

  public
    { Public declarations }
  end;

var
  frmManBorderoNegSelecionarPag: TfrmManBorderoNegSelecionarPag;
  vSqlPadrao: string;
  vTotalReceber: Currency;

implementation

{$R *.dfm}

uses UClassFornecedor, UDMBorderoNegociacaoPag, UClassBorderoNegociacaoPag, UClassGlobal,
  UntPesquisar;

procedure TfrmManBorderoNegSelecionarPag.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManBorderoNegSelecionarPag.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.Active) then
      UClassBorderoNegociacaoPag.IncluirBorderoRecebimentoItem();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManBorderoNegSelecionarPag.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoNegociacaoPag.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegSelecionarPag.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassBorderoNegociacaoPag.MarcarRecebimentos('N');
    UClassBorderoNegociacaoPag.FiltrarQuerySelecionarRecebimentos(DMBorderoNegociacaoPag.fdqryTB_BORDERO_NEGBDN_ID.AsInteger, StrToInt(edtCodCliente.Text), edtVenctoInicial.Date, edtVenctoFinal.Date);
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegSelecionarPag.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoNegociacaoPag.MarcarRecebimentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegSelecionarPag.CarregarDadosCliente;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodCliente.Text));
  try
    edtRazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmManBorderoNegSelecionarPag.cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.Refresh;
end;

procedure TfrmManBorderoNegSelecionarPag.cxgrdbtblvwRecebimentosDBTableView1DataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TfrmManBorderoNegSelecionarPag.cxgrdbtblvwRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.Refresh;
end;

procedure TfrmManBorderoNegSelecionarPag.cxgrdbtblvwRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.Refresh;
end;

procedure TfrmManBorderoNegSelecionarPag.cxgrdbtblvwRecebimentosDBTableView1REC_SELECIONADOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
  //DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Refresh;
end;

procedure TfrmManBorderoNegSelecionarPag.edtCodClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosCliente;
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

procedure TfrmManBorderoNegSelecionarPag.edtCodClienteExit(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoNegociacaoPag.MarcarRecebimentos('N');
    UClassBorderoNegociacaoPag.FecharQuerySelecionarRecebimentos;
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegSelecionarPag.edtCodClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
    edtCodClienteButtonClick(self);
end;

procedure TfrmManBorderoNegSelecionarPag.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TfrmManBorderoNegSelecionarPag.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassBorderoNegociacaoPag.MarcarRecebimentos('N');
  // Fechar Query Selecionar Recebimentos
  UClassBorderoNegociacaoPag.FecharQuerySelecionarRecebimentos();
  DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.SQL.Text := vSqlPadrao;
  cxgrdbtblvwRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TfrmManBorderoNegSelecionarPag.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TfrmManBorderoNegSelecionarPag.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  // Abrir Query Selecionar Recebimentos
  vSqlPadrao := DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.SQL.Text;
  UClassBorderoNegociacaoPag.AbrirQuerySelecionarRecebimentos(ParametroAbertura);
  UClassBorderoNegociacaoPag.MarcarRecebimentos('N');
  edtCodCliente.Text := IntToStr(ParametroAbertura.pInteger02);
  CarregarDadosCliente;
  TotalizarSelecao;
  cxgrdRecebimentos.SetFocus;
end;

procedure TfrmManBorderoNegSelecionarPag.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado, qtSel: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.Active) then
    Exit;

  // Atualizar dados rodapé
  qtCredSelecionado  := 0;
  qtRecSelecionado   := 0;
  qtJurosSelecionado := 0;
  qtSel              := 0;
  vlCredSelecionado  := 0;
  vlRecSelecionado   := 0;
  vlJurosSelecionado := 0;
  vTotalReceber      := 0;
  reg := DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.GetBookmark;
  DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.DisableControls;
  try
    DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.First;
    while (not (DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOSPAG_SELECIONADO.AsString = 'S') then
      begin
        if (DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end
        else
        if (DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'DP') then
        begin
          inc(qtRecSelecionado);
          vlRecSelecionado := vlRecSelecionado + DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
//          if (DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') and (DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat > 0) then
//          begin
//            inc(qtJurosSelecionado);
//            vlJurosSelecionado := vlJurosSelecionado + DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat;
//          end;
        end
        else
        if (DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end;
        inc(qtSel);
      end;

      DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.Next;
    end;
  finally
    if (reg <> nil) and (DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.RecordCount > 0) then
    begin
       DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.GotoBookmark(reg);
       DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.FreeBookmark(reg);
    end;
    DMBorderoNegociacaoPag.fdqrySEL_PAGAMENTOS.EnableControls;
  end;

  // Atualizar Labels
  vTotalReceber := (vlRecSelecionado + vlJurosSelecionado - vlCredSelecionado);
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtSel) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlRecSelecionado + vlJurosSelecionado - vlCredSelecionado);
  lblQtCred_Selecionado.Caption := IntToStr(qtCredSelecionado);
  lblQtdeJuros_Selecionado.Caption := IntToStr(qtJurosSelecionado);
  lblQtRecebimento_Selecionado.Caption := IntToStr(qtRecSelecionado);
  lblTotalCred_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCredSelecionado);
  lblTotalJuros_Selecionado.Caption := FormatFloat('#,###,##0.00', vlJurosSelecionado);
  lblTotalRecebimento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlRecSelecionado);
end;

end.
