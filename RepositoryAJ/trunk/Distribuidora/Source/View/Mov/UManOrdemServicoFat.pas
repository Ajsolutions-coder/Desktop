unit UManOrdemServicoFat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox, cxImageComboBox, cxCalc,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManOrdemServicoFat = class(TFrmManPadrao)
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
    gpbMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdOSFaturar: TcxGrid;
    cxgrdOSFaturarDBTableView1: TcxGridDBTableView;
    cxgrdOSFaturarLevel1: TcxGridLevel;
    pnlRodape: TPanel;
    gpbSelecionados: TGroupBox;
    lbl7: TLabel;
    lbl8: TLabel;
    lblQtdOS_Selecionado: TLabel;
    lblTotalOS_Selecionado: TLabel;
    cxgrdOSFaturarDBTableView1OS_ID: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1OS_SELECIONADO: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1OS_DT_EMISSAO: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1OS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1OS_FORMA_PAGTO: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1OS_CLIENTE: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1OS_VENDEDOR: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdOSFaturarDBTableView1OS_GERA_FINANCEIRO: TcxGridDBColumn;
    tsValoresFinanceiro: TcxTabSheet;
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1OS_CLIENTE: TcxGridDBColumn;
    cxGridDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridDBTableView1TOTAL_CLIENTE: TcxGridDBColumn;
    Panel2: TPanel;
    Label2: TLabel;
    edtDataVencimento: TJvDateEdit;
    cxGridDBTableView1OS_VENDEDOR: TcxGridDBColumn;
    cxGridDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxGridDBTableView1TOTAL_COMISSAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_SELECIONADOPropertiesChange(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1DataControllerFilterChanged(Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1OS_SELECIONADOPropertiesChange(Sender: TObject);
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
  FrmManOrdemServicoFat: TFrmManOrdemServicoFat;
  vSqlPadrao: string;

implementation

{$R *.dfm}

uses UClassCliente, UntPesquisar, UClassGlobal, UDMCliente, UDMOrdemServico, UClassOrdemServico,
  UClassRecebimento;

procedure TFrmManOrdemServicoFat.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManOrdemServicoFat.btnConfirmarClick(Sender: TObject);
var
  vMensagem, vErro : string;
  objRecebimento: TRecebimento;
begin
  inherited;
  vMensagem := EmptyStr;
  try
    // Gerar Financeiro
    if (DMOrdemServico.fdqryVALORES_FATURAR.RecordCount > 0) then
    begin
      if not(edtDataVencimento.Date > getDate) then
      begin
        pgcManutencao.ActivePageIndex := tsValoresFinanceiro.PageIndex;
        edtDataVencimento.SetFocus;
        raise Exception.Create('Data de vencimento deve ser maior que a data de hoje - Verifique');
      end;
      // Gerar financeiro por cliente
      DMOrdemServico.fdqryVALORES_FATURAR.First;
      while not(DMOrdemServico.fdqryVALORES_FATURAR.Eof) do
      begin
        objRecebimento := TRecebimento.Create;
        try
          objRecebimento.RecTipo            := 'DP';
          objRecebimento.RecStatus          := 'AB';
          objRecebimento.RecCliente         := DMOrdemServico.fdqryVALORES_FATURAROS_CLIENTE.AsInteger;
          objRecebimento.RecDtEmissao       := getDate;
          objRecebimento.RecDtVencimento    := edtDataVencimento.Date;
          objRecebimento.RecDtLancamento    := getNow();
          objRecebimento.RecDocumento       := FormatFloat('0000000', TGlobal.GetInstance.proximoID('REC_OS')); // Grava uma sequencia para os recebimentos gerados pela O.S
          objRecebimento.RecValor           := DMOrdemServico.fdqryVALORES_FATURARTOTAL_CLIENTE.AsCurrency;
          objRecebimento.RecValorDescCartao := 0;
          objRecebimento.RecAberto          := 'S';
          objRecebimento.RecUsuario         := TGlobal.GetInstance.UsuId;
          objRecebimento.RecOrigem          := 'O.S';
          objRecebimento.RecObservacao      := 'INCLUSÃO DO RECEBIMENTO PELAS O.S FATURADAS EM: ' + DateToStr(getDate);
          objRecebimento.RecSistema         := 'N';
          objRecebimento.RecPlanoContas     := TGlobal.GetInstance.EmpcRecPlanoContas;
          objRecebimento.RecVendedor        := DMOrdemServico.fdqryVALORES_FATURAROS_VENDEDOR.AsInteger;
          objRecebimento.RecPercComissao    := TGlobal.GetInstance.Arredondar(DMOrdemServico.fdqryVALORES_FATURARTOTAL_COMISSAO.AsCurrency * 100 / DMOrdemServico.fdqryVALORES_FATURARTOTAL_CLIENTE.AsCurrency, 2);
          objRecebimento.RecValorComissao   := DMOrdemServico.fdqryVALORES_FATURARTOTAL_COMISSAO.AsCurrency;
          UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrdemServico.fdtrnsOrdemServico);
        finally
          FreeAndNil(objRecebimento);
        end;
        DMOrdemServico.fdqryVALORES_FATURAR.Next;
      end;
    end;

    DMOrdemServico.fdqrySEL_OS_FATURAR.DisableControls;
    try
      DMOrdemServico.fdqrySEL_OS_FATURAR.First;
      while not(DMOrdemServico.fdqrySEL_OS_FATURAR.Eof) do
      begin
        if (DMOrdemServico.fdqrySEL_OS_FATURAROS_SELECIONADO.AsString = 'S') then
        begin
          //Valida a forma de pagamento
  //        if (DMOrdemServico.fdqrySEL_OS_FATURAROS_FORMA_PAGTO.AsInteger < 1) and (DMOrdemServico.fdqrySEL_OS_FATURAROS_GERA_FINANCEIRO.AsString = 'S') then
  //        begin
  //          //UClassOrdemServico.MensagemFaturarOS(DMOrdemServico.fdqrySEL_OS_FATURAROS_ID.AsInteger, 'OS NÃO FATURADA - SEM FORMA DE PAGAMENTO VÁLIDA!');
  //          vMensagem := vMensagem + 'O.S: ' + DMOrdemServico.fdqrySEL_OS_FATURAROS_ID.AsString + ' - ' + 'O.S. NÃO FATURADA - SEM FORMA DE PAGAMENTO VÁLIDA!' + sLineBreak + sLineBreak;
  //          DMOrdemServico.fdqrySEL_OS_FATURAR.Next;
  //          Continue;
  //        end;

          UClassOrdemServico.FaturarOS(DMOrdemServico.fdqrySEL_OS_FATURAROS_ID.AsInteger);

        end;
        DMOrdemServico.fdqrySEL_OS_FATURAR.Next;
      end;
    finally
      DMOrdemServico.fdqrySEL_OS_FATURAR.EnableControls;
    end;
    DMOrdemServico.fdqrySEL_OS_FATURAR.Refresh;

    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Commit;
    Self.Close;
  except
    on E : Exception do
    begin
      vErro := DMOrdemServico.fdqrySEL_OS_FATURAROS_ID.AsString;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqrySEL_OS_FATURAR), mtWarning, [mbOK], 0);
    end;
  end;
end;



procedure TFrmManOrdemServicoFat.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemServico.MarcarOS('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoFat.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassOrdemServico.MarcarOS('N');
    UClassOrdemServico.FiltrarQuerySelecionarOS(StrToIntDef(edtCodCliente.Text, 0), edtVenctoInicial.Date, edtVenctoFinal.Date);
    UClassOrdemServico.AbrirQueryValores;
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqrySEL_OS_FATURAR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoFat.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemServico.MarcarOS('S');
    TotalizarSelecao;
    UClassOrdemServico.AbrirQueryValores;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoFat.CarregarDadosCliente;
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

procedure TFrmManOrdemServicoFat.cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMOrdemServico.fdqrySEL_OS_FATURAR.Refresh;
end;

procedure TFrmManOrdemServicoFat.cxgrdRecebimentosDBTableView1DataControllerFilterChanged(Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManOrdemServicoFat.cxgrdRecebimentosDBTableView1OS_SELECIONADOPropertiesChange(Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
  UClassOrdemServico.AbrirQueryValores;
end;

procedure TFrmManOrdemServicoFat.cxgrdRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(Sender: TObject);
begin
  inherited;
  DMOrdemServico.fdqrySEL_OS_FATURAR.Refresh;
end;

procedure TFrmManOrdemServicoFat.cxgrdRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  DMOrdemServico.fdqrySEL_OS_FATURAR.Refresh;
end;

procedure TFrmManOrdemServicoFat.cxgrdRecebimentosDBTableView1REC_SELECIONADOPropertiesChange(Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManOrdemServicoFat.edtCodClienteButtonClick(Sender: TObject);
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

procedure TFrmManOrdemServicoFat.edtCodClienteExit(Sender: TObject);
begin
  inherited;
  try
    if (StrToIntDef(edtCodCliente.Text, 0) <> DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger) then
    begin
      UClassOrdemServico.MarcarOS('N');
      UClassOrdemServico.FecharQuerySelecionarOS;
      CarregarDadosCliente;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoFat.edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
    edtCodClienteButtonClick(self);
end;

procedure TFrmManOrdemServicoFat.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TFrmManOrdemServicoFat.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassOrdemServico.MarcarOS('N');
  // Fechar Query Selecionar Ordem de Serviço
  UClassOrdemServico.FecharQuerySelecionarOS();
  DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Text := vSqlPadrao;
  UClassOrdemServico.FecharQueryValores;
  cxgrdOSFaturarDBTableView1.DataController.Filter.AutoDataSetFilter := False;

  if (DMOrdemServico.fdtrnsOrdemServico.Active) then
     DMOrdemServico.fdtrnsOrdemServico.Commit;
end;

procedure TFrmManOrdemServicoFat.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManOrdemServicoFat.FormShow(Sender: TObject);
begin
  inherited;
  Self.Height := 650;
  Self.Width := 1250;
  DMOrdemServico.fdtrnsOrdemServico.StartTransaction;
  cxgrdOSFaturarDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Text;
  //UClassOrdemServico.AbrirQuerySelecionarOS(ParametroAbertura);
  //UClassOrdemServico.MarcarOS('N');
  //edtCodCliente.Text := IntToStr(ParametroAbertura.pInteger02);
  //CarregarDadosCliente;
  //TotalizarSelecao;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  cxgrdOSFaturar.SetFocus;
end;

procedure TFrmManOrdemServicoFat.TotalizarSelecao;
var
  qtOSSelecionado, qtSel: Integer;
  vlOSSelecionado : Real;
  Registro: integer;
begin
  if not(DMOrdemServico.fdqrySEL_OS_FATURAR.Active) then
    Exit;

  qtOSSelecionado := 0;
  qtSel := 0;
  vlOSSelecionado := 0;
  Registro := DMOrdemServico.fdqrySEL_OS_FATURAROS_ID.AsInteger;
  DMOrdemServico.fdqrySEL_OS_FATURAR.DisableControls;
  try
    DMOrdemServico.fdqrySEL_OS_FATURAR.First;
    while (not (DMOrdemServico.fdqrySEL_OS_FATURAR.Eof)) do
    begin
      // Verificar se a OS está selecionada
      if (DMOrdemServico.fdqrySEL_OS_FATURAROS_SELECIONADO.AsString = 'S') then
      begin
        inc(qtOSSelecionado);
        vlOSSelecionado := vlOSSelecionado + DMOrdemServico.fdqrySEL_OS_FATURAROS_VALOR_TOTAL.AsFloat;
        inc(qtSel);
      end;
      DMOrdemServico.fdqrySEL_OS_FATURAR.Next;
    end;
  finally
    if (Registro > 0) and (DMOrdemServico.fdqrySEL_OS_FATURAR.RecordCount > 0) then
    begin
      DMOrdemServico.fdqrySEL_OS_FATURAR.Locate('OS_ID', registro, []);
    end;
    DMOrdemServico.fdqrySEL_OS_FATURAR.EnableControls;
  end;
  lblQtdOS_Selecionado.Caption := IntToStr(qtOSSelecionado);
  lblTotalOS_Selecionado.Caption := FormatFloat('#,###,##0.00', vlOSSelecionado);
end;

end.
