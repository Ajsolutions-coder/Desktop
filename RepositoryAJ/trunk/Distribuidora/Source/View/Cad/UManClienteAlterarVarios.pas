unit UManClienteAlterarVarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridExportLink, Winapi.ShellAPI, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons;

type
  TfrmManClienteAlterarVarios = class(TFrmManPadrao)
    pnl2: TPanel;
    pnl1: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CLI_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1CLI_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_TIPO_PESSOA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_IE_RG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_ENDERECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_COMPLEMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_BAIRRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CEP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_REGIAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_GRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLIG_DESCRICAO: TcxGridDBColumn;
    pnl3: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpRegiao: TGroupBox;
    edtCodigoRegiao: TJvComboEdit;
    edtDescricaoRegiao: TcxTextEdit;
    pnl4: TPanel;
    grpTabelaPreco: TGroupBox;
    edtCodigoTabela: TJvComboEdit;
    edtDescricaoTabela: TcxTextEdit;
    pnl5: TPanel;
    btnFiltrar: TBitBtn;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpCidade: TGroupBox;
    edtCodigoCidade: TJvComboEdit;
    edtNomeCidade: TcxTextEdit;
    pnl6: TPanel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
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
    cxGridPopupMenu1: TcxGridPopupMenu;
    ilImagem: TImageList;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    btnAlterar: TcxButton;
    procedure btnAlterarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure edtCodigoRegiaoButtonClick(Sender: TObject);
    procedure edtCodigoRegiaoExit(Sender: TObject);
    procedure edtCodigoRegiaoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodigoCidadeButtonClick(Sender: TObject);
    procedure edtCodigoCidadeExit(Sender: TObject);
    procedure edtCodigoCidadeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoGrupoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoTabelaButtonClick(Sender: TObject);
    procedure edtCodigoTabelaExit(Sender: TObject);
    procedure edtCodigoTabelaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosCidade();
    procedure CarregarVendedor;
    procedure CarregarTabelaPreco;
    procedure CarregarClienteGrupo;
    procedure CarregarDadosRegiao;

  public
    { Public declarations }
  end;

var
  frmManClienteAlterarVarios: TfrmManClienteAlterarVarios;
  vStatus, vCidade, vGrupo, vRegiao, vTabela, vVendedor: string;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMCliente, UManClienteAlterar, UClassCliente, UClassGlobal, UntPesquisar,
  UDMRegiao, UClassRegiao, UDMCidade, UClassCidade, UClassClienteGrupo,
  UDMClienteGrupo, UClassTabelaPreco, UDMTabelaPreco, UClassVendedor,
  UDMVendedor, UDMBase;

procedure TfrmManClienteAlterarVarios.btnAlterarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManClienteAlterar, frmManClienteAlterar);
  try
    frmManClienteAlterar.ShowModal;
  finally
    FreeAndNil(frmManClienteAlterar);
  end;
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Refresh;
end;

procedure TfrmManClienteAlterarVarios.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManClienteAlterarVarios.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.AlterarSelecaoClientes('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.btnFecharClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassCliente.AlterarSelecaoClientes('N');
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Close;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassCliente.AlterarSelecaoClientes('N');
    UClassCliente.AbrirQueryAlterarVarios(vStatus, vCidade, vGrupo, vRegiao, vTabela, vVendedor);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.AlterarSelecaoClientes('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.CarregarClienteGrupo;
var
  vClienteGrupo: TClienteGrupo;
begin
  edtDescricaoGrupo.Clear;
  if (edtCodigoGrupo.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtCodigoGrupo.Text));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtCodigoGrupo.Clear;
      edtDescricaoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo do Clilente informado não existe.');
    end;
    edtCodigoGrupo.Text := IntToStr(vClienteGrupo.CGruId);
    edtDescricaoGrupo.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TfrmManClienteAlterarVarios.CarregarDadosCidade;
var
  vCidade: TCidade;
begin
  edtNomeCidade.Clear;
  if (edtCodigoCidade.Text = EmptyStr) then
    Exit;
  vCidade := UClassCidade.RetornarDadosCidade(StrToInt(edtCodigoCidade.Text), EmptyStr);
  try
    if (vCidade.CidId = 0) then
    begin
      edtCodigoCidade.Clear;
      edtNomeCidade.Clear;
      edtCodigoCidade.SetFocus;
      raise Exception.Create('Cidade informada não existe.');
    end;
    edtCodigoCidade.Text := IntToStr(vCidade.CidId);
    edtNomeCidade.Text := vCidade.CidNome;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TfrmManClienteAlterarVarios.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  edtDescricaoRegiao.Clear;
  if (edtCodigoRegiao.Text = EmptyStr) Then
    Exit;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(edtCodigoRegiao.Text));
  try
    if (vRegiao.RegId = 0) then
    begin
      edtCodigoRegiao.Clear;
      edtCodigoRegiao.SetFocus;
      raise Exception.Create('Região informada não Existe');
    end;
    edtCodigoRegiao.Text    := IntToStr(vRegiao.RegId);
    edtDescricaoRegiao.Text := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TfrmManClienteAlterarVarios.CarregarTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  edtDescricaoTabela.Clear;
  if (edtCodigoTabela.Text = EmptyStr) Then
    Exit;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(StrToInt(edtCodigoTabela.Text));
  try
    if (vTabelaPreco.TbpId = 0) then
    begin
      edtCodigoTabela.Clear;
      edtCodigoTabela.SetFocus;
      raise Exception.Create('Tabela de Preço informada não Existe.');
    end;
    edtCodigoTabela.Text    := IntToStr(vTabelaPreco.TbpId);
    edtDescricaoTabela.Text := vTabelaPreco.TbpDescricao;
  finally
    FreeAndNil(vTabelaPreco);
  end;
end;

procedure TfrmManClienteAlterarVarios.CarregarVendedor;
var
  vVendedor : TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = EmptyStr) Then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    if (vVendedor.VdrId = 0) then
    begin
      edtCodigoVendedor.Clear;
      edtCodigoVendedor.SetFocus;
      raise Exception.Create('Vendedor informado não existe.');

    end;
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text   := vVendedor.VdrRSocialNome;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoCidadeButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCidade.RetornaQueryPesquisa, 700, 500);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cidade';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCidade.Text := DMCidade.fdqryPESQUISA_CIDADECID_ID.AsString;
      CarregarDadosCidade;
      edtCodigoCidade.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoCidadeExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoCidadeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoCidade.text = EmptyStr) then
    edtCodigoCidadeButtonClick(self);
end;

procedure TfrmManClienteAlterarVarios.edtCodigoGrupoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 680, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoGrupo.Text := DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPOCLIG_ID.AsString;
        CarregarClienteGrupo;
        edtCodigoGrupo.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoGrupoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoGrupo.text = EmptyStr) then
    edtCodigoGrupoButtonClick(self);
end;

procedure TfrmManClienteAlterarVarios.edtCodigoRegiaoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassRegiao.RetornaQueryPesquisa, 740, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Região';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoRegiao.Text := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsString;
        CarregarDadosRegiao;
        edtCodigoRegiao.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoRegiaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoRegiaoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoRegiao.text = EmptyStr) then
    edtCodigoRegiaoButtonClick(self);
end;

procedure TfrmManClienteAlterarVarios.edtCodigoTabelaButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoTabela.Text := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsString;
        CarregarTabelaPreco;
        edtCodigoTabela.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoTabelaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoTabelaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoTabela.text = EmptyStr) then
    edtCodigoTabelaButtonClick(self);
end;

procedure TfrmManClienteAlterarVarios.edtCodigoVendedorButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 840, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarVendedor;
        edtCodigoVendedor.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterarVarios.edtCodigoVendedorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoVendedor.text = EmptyStr) then
    edtCodigoVendedorButtonClick(self);
end;

procedure TfrmManClienteAlterarVarios.ExpandirAgrupamentos1Click(
  Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Groups.FullExpand;
end;

procedure TfrmManClienteAlterarVarios.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML(Self.Caption + '.html', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(Self.Caption + '.html'), nil, nil, SW_SHOW);
end;

procedure TfrmManClienteAlterarVarios.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel(Self.Caption + '.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(Self.Caption + '.xls'), nil, nil, SW_SHOW);
end;

procedure TfrmManClienteAlterarVarios.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText(Self.Caption + '.txt', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(Self.Caption + '.txt'), nil, nil, SW_SHOW);
end;

procedure TfrmManClienteAlterarVarios.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;
end;

procedure TfrmManClienteAlterarVarios.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  DMCidade.fdqryPESQUISA_CIDADE.Close;
  DMRegiao.fdqryPESQUISA_REGIAO.Close;
end;

procedure TfrmManClienteAlterarVarios.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click
  else
  if (Key = VK_F3) then
    btnAlterar.Click;
end;

procedure TfrmManClienteAlterarVarios.FormShow(Sender: TObject);
begin
  inherited;
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  btnFechar.Visible    := True;
  btnFechar.Left       := 1000;
  btnAlterar.Left      := 600;
  btnCancelar.Visible  := False;
  btnConfirmar.Visible := False;
  cbbStatus.SetFocus;
end;

procedure TfrmManClienteAlterarVarios.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := Self.Caption;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := Self.Caption;
  dxComponentPrinterLink1.Preview;
end;

procedure TfrmManClienteAlterarVarios.PreencherFiltros;
begin
  vStatus   := EmptyStr;
  vCidade   := EmptyStr;
  vGrupo    := EmptyStr;
  vRegiao   := EmptyStr;
  vTabela   := EmptyStr;
  vVendedor := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  if (edtCodigoCidade.Text <> EmptyStr) then
    vCidade := edtCodigoCidade.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo := edtCodigoGrupo.Text;

  if (edtCodigoRegiao.Text <> EmptyStr) then
    vRegiao := edtCodigoRegiao.Text;

  if (edtCodigoTabela.Text <> EmptyStr) then
    vTabela := edtCodigoTabela.Text;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;
end;

procedure TfrmManClienteAlterarVarios.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdCadastroDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TfrmManClienteAlterarVarios.RestaurarGradeDefault1Click(
  Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

end.
