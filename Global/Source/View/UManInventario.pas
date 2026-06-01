unit UManInventario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles, Winapi.ShellAPI, cxGridExportLink,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxTextEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
  Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, JvBaseEdits, Vcl.DBCtrls,
  cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxPSCore, dxPScxCommon, Vcl.Menus, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxButtons;

type
  TfrmManInventario = class(TFrmManPadrao)
    grpProdutos: TGroupBox;
    pnlTotais: TPanel;
    btnVisualizarItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxstyl4: TcxStyle;
    pmOpcoes: TPopupMenu;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxgrdInventario: TcxGrid;
    cxgrdInventarioDBTableView1: TcxGridDBTableView;
    cxgrdInventarioDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_PRODUTO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_UNIDADE: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_UNITARIO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_QTDE_INVENTARIO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_VALOR_INVENTARIO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_QTDE_CALCULADO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_VALOR_CALCULADO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1INVI_DIFERENCA: TcxGridDBColumn;
    cxgrdInventarioItens: TcxGridLevel;
    gridItensDBTableViewInventarioDBTableView1Column1: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    Label42: TLabel;
    dbedtFC_VALOR_CALCULADO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_ATUAL: TcxDBCurrencyEdit;
    Label1: TLabel;
    lbl8: TLabel;
    btnZerarEstoque: TBitBtn;
    dbedtFC_VALOR_FRACAO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_INTEIRO: TcxDBCurrencyEdit;
    Label2: TLabel;
    Label3: TLabel;
    pnlInformacoes: TPanel;
    grpCabecalho: TGroupBox;
    lbl10: TLabel;
    lbl1: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl7: TLabel;
    dbedtINV_ID: TcxDBTextEdit;
    dbedtINV_DATA: TJvDBDateEdit;
    dbcbbINV_QUAL_PRECO: TJvDBComboBox;
    dbcbbINV_GERAR_ACERTO: TJvDBComboBox;
    edtUsuario: TcxTextEdit;
    dbcbbINV_QUAL_ESTOQUE: TJvDBComboBox;
    dbcbbINV_STATUS: TJvDBComboBox;
    btnSelecionar: TBitBtn;
    btnCalcular: TBitBtn;
    grpPorcentagem: TGroupBox;
    dbedtINV_PERC_ESTOQUE: TJvDBCalcEdit;
    Label69: TLabel;
    dbedtINV_PERC_PRECO: TJvDBCalcEdit;
    Label4: TLabel;
    dlgOpen: TOpenDialog;
    btnImportar: TcxButton;
    pmImportar: TPopupMenu;
    Perda1: TMenuItem;
    Troca1: TMenuItem;
    procedure btnSelecionarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCalcularClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdInventarioDBTableView1INVI_QTDE_CALCULADOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdInventarioDBTableView1INVI_UNITARIOPropertiesEditValueChanged(
      Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure btnZerarEstoqueClick(Sender: TObject);
    procedure btnImportar74Click(Sender: TObject);
    procedure Perda1Click(Sender: TObject);
    procedure Troca1Click(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosUsuario();
    procedure ImportarRegistro74;
    procedure ImortarArquivoExcel;
  public
    { Public declarations }
  end;

var
  frmManInventario: TfrmManInventario;
  vHint: THintWindow;

implementation

uses
  UDMInventario, UClassInventario, UDMBase, UClassGlobal, UManInventarioSelItens, UClassUsuario;

{$R *.dfm}

procedure TfrmManInventario.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    grpCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
    btnSelecionar.Enabled := (Acao = 'I') or (Acao = 'A');
    btnCalcular.Enabled := (Acao = 'I') or (Acao = 'A');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    cxgrdInventarioDBTableView1INVI_QTDE_CALCULADO.Options.Editing := (Acao = 'I') or (Acao = 'A');
    dbedtINV_DATA.Enabled := (Acao = 'I') or (dbedtINV_DATA.Date = 0);
    if (Acao = 'I') or (dbedtINV_DATA.Date = 0) then
      dbedtINV_DATA.SetFocus;
    CarregarDadosUsuario;
    cxgrdInventario.Refresh;
  end;
end;

procedure TfrmManInventario.btnCalcularClick(Sender: TObject);
var
  vHintNFe: THintWindow;
begin
  inherited;
  try
    // 5 - Aplicar um commit não cíclico
    DMInventario.fdqryTB_INVENTARIO.Post;

    // 6 - Colocar o dataset em modo de edição
    DMInventario.fdqryTB_INVENTARIO.Edit;

    // CARREGAR PARÂMETROS DO SISTEMA
    vHintNFe := TGlobal.GetInstance.MensagemAviso('AGUARDE. CALCULANDO VALORES...', 1000);

    UClassInventario.GerarCalculoInventario(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger,
                                            DMInventario.fdqryTB_INVENTARIOINV_PERC_ESTOQUE.AsCurrency,
                                            DMInventario.fdqryTB_INVENTARIOINV_PERC_PRECO.AsCurrency,
                                            False);

    UClassInventario.AbrirQueryItens(ParametroAbertura);
    UClassInventario.CalcularValorInventario(Acao);
    cxgrdInventario.Refresh;
  finally
    FreeAndNil(vHintNFe);
  end;
end;

procedure TfrmManInventario.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Inventário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassInventario.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqryTB_INVENTARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventario.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Verifico se tem algum estoque ou preço de venda zerado
    if (((Acao = 'I') or (Acao = 'A')) and not(UClassInventario.PodeGravar)) then
    begin
      if (MessageDlg('Existe(m) produto(s) com Unitário vazio. Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    end;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Inventário gerado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassInventario.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqryTB_INVENTARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventario.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  try
    DMInventario.fdqryLISTA_INVENTARIO_ITEM.Delete;
    UClassInventario.CalcularValorInventario(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqryTB_INVENTARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventario.btnImportar74Click(Sender: TObject);
var
  vCaminho74: string;
begin
  inherited;
  try
    dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
    dlgOpen.Title := 'Selecione o Arquivo para importar o Registro 74.';
    dlgOpen.DefaultExt := '*.txt';
    dlgOpen.Filter := 'Arquivos (*.txt)|*.txt|';
    if dlgOpen.Execute then
    begin
      vCaminho74 := dlgOpen.FileName;
      UClassInventario.ImportarRegistro74(vCaminho74);
      // Abrir Query dos ítens
      UClassInventario.AbrirQueryItens(ParametroAbertura);
      UClassInventario.CalcularValorInventario(Acao);
      cxgrdInventario.SetFocus;
      MessageDlg('Registro 74 importado com sucesso.', mtInformation, [mbOK], 0);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqryTB_INVENTARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventario.btnSelecionarClick(Sender: TObject);
var
  pAberturaSelItens: TParametro;
begin
  inherited;
  // Verifica se posição do estoque foi informada
  if (not(DMInventario.fdqryTB_INVENTARIOINV_DATA.AsDateTime > 0)) then
  begin
    MessageDlg('Antes de Selecionar os Produtos informe a data da posição do estoque!', mtInformation, [mbYes], 0);
    dbedtINV_DATA.SetFocus;
    Exit;
  end;

  // 5 - Aplicar um commit não cíclico
  DMInventario.fdqryTB_INVENTARIO.Post;

  // 6 - Colocar o dataset em modo de edição
  DMInventario.fdqryTB_INVENTARIO.Edit;

  // Abre Formulário de Seleção de Produtos
  pAberturaSelItens.pInteger01 := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;
  pAberturaSelItens.pString01  := DMInventario.fdqryTB_INVENTARIOINV_QUAL_ESTOQUE.AsString;
  pAberturaSelItens.pString02  := DMInventario.fdqryTB_INVENTARIOINV_QUAL_PRECO.AsString;
  pAberturaSelItens.pData01    := DMInventario.fdqryTB_INVENTARIOINV_DATA.AsDateTime;
  FrmManInventarioSelItens := TFrmManInventarioSelItens.Create(Self, '', pAberturaSelItens);
  try
    FrmManInventarioSelItens.ShowModal;
    // Abrir Query dos ítens
    UClassInventario.AbrirQueryItens(ParametroAbertura);
  finally
    FrmManInventarioSelItens.Release;
  end;

  // Comitar e fechar Transação
  if (DMInventario.fdtrnsInventario.Active) then
    DMInventario.fdtrnsInventario.Commit;

  UClassInventario.CalcularValorInventario(Acao);
  cxgrdInventario.SetFocus;
end;

procedure TfrmManInventario.btnZerarEstoqueClick(Sender: TObject);
var
  vHintNFe: THintWindow;
begin
  inherited;
  try
    // 5 - Aplicar um commit não cíclico
    DMInventario.fdqryTB_INVENTARIO.Post;

    // 6 - Colocar o dataset em modo de edição
    DMInventario.fdqryTB_INVENTARIO.Edit;

    // CARREGAR PARÂMETROS DO SISTEMA
    vHintNFe := TGlobal.GetInstance.MensagemAviso('AGUARDE. ZERANDO ESTOQUE DOS PRODUTOS...', 1000);

    UClassInventario.GerarCalculoInventario(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger,
                                            DMInventario.fdqryTB_INVENTARIOINV_PERC_ESTOQUE.AsCurrency,
                                            DMInventario.fdqryTB_INVENTARIOINV_PERC_PRECO.AsCurrency,
                                            True);
  finally
    FreeAndNil(vHintNFe);
  end;

  UClassInventario.AbrirQueryItens(ParametroAbertura);
  UClassInventario.CalcularValorInventario(Acao);
  cxgrdInventario.Refresh;
end;

procedure TfrmManInventario.CarregarDadosUsuario;
begin
  edtUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMInventario.fdqryTB_INVENTARIOINV_USUARIO.AsInteger).UsuNome;
end;

procedure TfrmManInventario.cxgrdInventarioDBTableView1INVI_QTDE_CALCULADOPropertiesEditValueChanged(
  Sender: TObject);
var
  vValor: Currency;
begin
  inherited;

  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Post;

  vValor := (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_CALCULADO.AsCurrency *
             DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO.AsCurrency);

  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Edit;
    DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO.AsCurrency := vValor;
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Post;

  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Refresh;

  UClassInventario.CalcularValorInventario(Acao);
end;

procedure TfrmManInventario.cxgrdInventarioDBTableView1INVI_UNITARIOPropertiesEditValueChanged(
  Sender: TObject);
var
  vValor, vValorCalc: Currency;
begin
  inherited;
  //Gravo se tem algo editando
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Post;
  //Calculo o valor do inventário
  vValor := (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_INVENTARIO.AsCurrency *
             DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO.AsCurrency);
  //Calculo o valor do novo inventário
  vValorCalc := (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_CALCULADO.AsCurrency *
                 DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO.AsCurrency);
  //Passo os dados para salvar na tabela
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Edit;
    DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_INVENTARIO.AsCurrency := vValor;
    DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO.AsCurrency := vValorCalc;
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Post;
end;

procedure TfrmManInventario.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdInventarioDBTableView1.DataController.Groups.FullExpand;
  cxgrdInventarioDBTableView1.ViewData.Expand(True);
end;

procedure TfrmManInventario.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Inventario ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString + '.html', cxgrdInventario, False);
  ShellExecute(Handle, 'open', pchar('Inventario ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString + '.html'), nil, nil, SW_SHOW);
end;

procedure TfrmManInventario.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Inventario ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString + '.xls', cxgrdInventario, False);
  ShellExecute(Handle, 'open', pchar('Inventario ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString + '.xls'), nil, nil, SW_SHOW);
end;


procedure TfrmManInventario.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Inventario ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString + '.txt', cxgrdInventario, False);
  ShellExecute(Handle, 'open', pchar('Inventario ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TfrmManInventario.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdInventarioDBTableView1.DataController.Groups.FullCollapse;
  cxgrdInventarioDBTableView1.ViewData.Collapse(True);
end;

procedure TfrmManInventario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F3) then
  begin
    ImortarArquivoExcel;
    Exit;
  end
  else
  if (Key = VK_F5) then
  begin
    ImportarRegistro74;
    Exit;
  end
  else
  if (key = vk_F6)and(btnImportar.Enabled) then
    btnImportar.Click
  else
  if ((Key = VK_F7) and (btnSelecionar.Enabled)) then
  begin
    btnSelecionar.SetFocus;
    btnSelecionarClick(Sender);
    Exit;
  end
  else
  if ((Key = VK_F8) and (btnCalcular.Enabled)) then
  begin
    btnCalcular.SetFocus;
    btnCalcularClick(Sender);
    Exit;
  end;
  if ((Key = VK_F9) and (btnZerarEstoque.Enabled)) then
  begin
    btnZerarEstoqueClick(Sender);
    Exit;
  end;
  if ((Key = VK_F10) and (btnExcluirItem.Enabled)) then
  begin
    btnExcluirItemClick(Sender);
    Exit;
  end
end;

procedure TfrmManInventario.FormShow(Sender: TObject);
begin
  inherited;
  try
    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdInventarioDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
    //    .......................................................................................................................
    UClassInventario.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqryTB_INVENTARIO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManInventario.ImortarArquivoExcel;
begin
  dlgOpen.Title := 'Selecione o arquiv do Excel';
//  dlgOpen.DefaultExt := '*.txt';
  dlgOpen.Filter :=
  'Todos suportados (*.txt;*.csv;*.xls;*.xlsx)|*.txt;*.csv;*.xls;*.xlsx|' +
  'Arquivo texto (*.txt)|*.txt|' +
  'CSV (*.csv)|*.csv|' +
  'Excel 97-2003 (*.xls)|*.xls|' +
  'Excel Workbook (*.xlsx)|*.xlsx|';
  dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen.Execute then
  begin
    Self.Enabled := False;
    try
      UClassInventario.ImportarArquivoInventario(dlgOpen.FileName);
    finally
      Self.Enabled := True;
    end;
    DMInventario.fdqryLISTA_INVENTARIO_ITEM.Refresh;
  end;
end;

procedure TfrmManInventario.ImportarRegistro74;
var
  vCaminho74: string;
begin
  inherited;
  try
    dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
    dlgOpen.Title := 'Selecione o Arquivo para importar o Registro 74.';
    dlgOpen.DefaultExt := '*.txt';
    dlgOpen.Filter := 'Arquivos (*.txt)|*.txt|';
    if dlgOpen.Execute then
    begin
      vCaminho74 := dlgOpen.FileName;
      UClassInventario.ImportarRegistro74(vCaminho74);
      // Abrir Query dos ítens
      UClassInventario.AbrirQueryItens(ParametroAbertura);
      UClassInventario.CalcularValorInventario(Acao);
      cxgrdInventario.SetFocus;
      MessageDlg('Registro 74 importado com sucesso.', mtInformation, [mbOK], 0);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqryTB_INVENTARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventario.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Inventario: ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Inventario: ' + DMInventario.fdqryTB_INVENTARIOINV_ID.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TfrmManInventario.Perda1Click(Sender: TObject);
begin
  inherited;
  ImportarRegistro74;
end;

procedure TfrmManInventario.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TfrmManInventario.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdInventarioDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TfrmManInventario.Troca1Click(Sender: TObject);
begin
  inherited;
  ImortarArquivoExcel;
end;

function TfrmManInventario.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA INVENTÁRIO', dbedtINV_DATA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtINV_DATA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QUAL ESTOQUE', dbcbbINV_QUAL_ESTOQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbINV_QUAL_ESTOQUE.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
