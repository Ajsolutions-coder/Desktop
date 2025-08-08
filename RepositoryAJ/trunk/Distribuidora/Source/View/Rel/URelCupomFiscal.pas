unit URelCupomFiscal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, JvToolEdit, Vcl.Mask,
  JvExMask, JvExStdCtrls, JvCombobox, System.DateUtils, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelCupomFiscal = class(TFrmRelPadrao)
    pnlDiveros: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlECF: TPanel;
    grpECF: TGroupBox;
    edtCodigoECF: TJvComboEdit;
    edtDescricaoECF: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpCOO: TGroupBox;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    edtCOO: TcxTextEdit;
    tsProduto: TTabSheet;
    pnlProdutos: TPanel;
    grpSelecao: TGroupBox;
    Label1: TLabel;
    Label9: TLabel;
    edtCodigoEscolha: TJvComboEdit;
    edtNomeEscolha: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    tsGrupo: TTabSheet;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    edtCodigoGrupoEscolha: TJvComboEdit;
    edtNomeGrupoEscolha: TcxTextEdit;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    btnIncluirGrupoRegistro: TBitBtn;
    btnExcluirGrupoRegistro: TBitBtn;
    btnGrupoLimpar: TBitBtn;
    fdmSelGrupo: TFDMemTable;
    fdqrySelGrupoSEL_CODIGO: TIntegerField;
    fdqrySelGrupoSEL_NOME: TStringField;
    fdqrySelGrupoSEL_CONTATO: TStringField;
    dsSelGrupo: TDataSource;
    grpMostrar: TGroupBox;
    cbbMostrar: TJvComboBox;
    Label4: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoECFButtonClick(Sender: TObject);
    procedure edtCodigoECFExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
    procedure edtCodigoGrupoEscolhaExit(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnGrupoLimparClick(Sender: TObject);
    procedure btnIncluirGrupoRegistroClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarDadosCliente;
    procedure CarregarDadosECF;
    procedure CarregarDadosProduto();
    procedure CarregarDadosGrupo();

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    function MontaSqlSelecao(): string;
    function VerificaSeExisteProduto(pProduto: integer): Boolean;

    procedure PreparaTabelaSelGrupo();
    procedure InserirTabelaSelGrupo(pCodigo: Integer; pDescricao: string);
    function MontaSqlSelGrupo(): string;
    function VerificaSeExisteGrupo(pGrupo: integer): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelCupomFiscal: TfrmRelCupomFiscal;
  vTipo, vStatus, vCOO, vFiltro, vCliente, vECF, vProduto, vGrupo, vMostrar: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UDMCupomFiscal, UClassCupomFiscal, UntPesquisar, UClassECF,
  UDMECF, UClassCliente, UDMCliente, UFrmPesquisarProduto, UClassProduto, UDMProduto, UDMProdGrupo, UClassProdGrupo;

{ TfrmRelCupomFiscal }

procedure TfrmRelCupomFiscal.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      UClassCupomFiscal.AbrirQueryRelCupomFiscal(vTipo,
                                                 vStatus,
                                                 vCOO,
                                                 vCliente,
                                                 vECF,
                                                 vProduto,
                                                 vGrupo,
                                                 vMostrar,
                                                 vDataInicial,
                                                 vDataFinal);
      GerarRelatorio;
    finally
      UClassCupomFiscal.FecharQueryRelCupomFiscal;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (fdmSelecao.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      fdmSelecao.Delete;
      fdmSelecao.Refresh;
    end;
  end;
end;

procedure TfrmRelCupomFiscal.btnGrupoLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelGrupo;
  fdmSelGrupo.Refresh;
  edtCodigoGrupoEscolha.SetFocus;
end;

procedure TfrmRelCupomFiscal.btnIncluirGrupoRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteGrupo(StrToIntDef(edtCodigoGrupoEscolha.Text, 0)) then
  begin
    InserirTabelaSelGrupo(StrToIntDef(edtCodigoGrupoEscolha.Text, 0), Trim(edtNomeGrupoEscolha.Text));
    edtCodigoGrupoEscolha.Clear;
    edtNomeGrupoEscolha.Clear;
  end;
  edtCodigoGrupoEscolha.SetFocus;
end;

procedure TfrmRelCupomFiscal.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteProduto(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelCupomFiscal.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelCupomFiscal.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtNomeCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelCupomFiscal.CarregarDadosECF;
var
  vECF: TECF;
begin
  if (edtCodigoECF.Text = EmptyStr) then
  begin
    edtDescricaoECF.Clear;
    Exit;
  end;
  vECF := UClassECF.RetornarDadosECF(StrToInt(edtCodigoECF.Text));
  try
    if (vECF.ECFId = 0) then
    begin
      edtCodigoECF.Clear;
      edtDescricaoECF.Clear;
      raise Exception.Create('ECF informada não existe.');
    end;
    edtDescricaoECF.Text  := vECF.ECFNumeroSerie + ' - ' + vECF.ECFDescricao;
  finally
    FreeAndNil(vECF);
  end;
end;

procedure TfrmRelCupomFiscal.CarregarDadosGrupo;
var
  vGrupo: TProdGrupo;
begin
  if (edtCodigoGrupoEscolha.Text = EmptyStr) then
  begin
    edtNomeGrupoEscolha.Clear;
    Exit;
  end;
  vGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupoEscolha.Text));
  try
    if (vGrupo.PGruId > 0)  then
    begin
      edtCodigoGrupoEscolha.Text := IntToStr(vGrupo.PGruId);
      edtNomeGrupoEscolha.Text := vGrupo.PGruDescricao;
    end
    else
    begin
      MessageDlg('Grupo não encontrado.', mtWarning, [mbOK], 0);
      edtCodigoGrupoEscolha.Clear;
      edtCodigoGrupoEscolha.SetFocus
    end;
  finally
    FreeAndNil(vGrupo);
  end;
end;

procedure TfrmRelCupomFiscal.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (edtCodigoEscolha.Text = EmptyStr) then
  begin
    edtNomeEscolha.Clear;
    Exit;
  end;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoEscolha.Text));
  try
    if (vProduto.PrdID > 0) then
    begin
      edtCodigoEscolha.Text := IntToStr(vProduto.PrdID);
      edtNomeEscolha.Text := vProduto.PrdDescricao;
    end
    else
    begin
      MessageDlg('Produto não encontrado.', mtWarning, [mbOK], 0);
      edtCodigoEscolha.Clear;
      edtCodigoEscolha.SetFocus
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
        edtCodigoCliente.SetFocus;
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

procedure TfrmRelCupomFiscal.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoECFButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa, 810, 500);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoECF.Text := DMECF.fdqryPESQUISA_ECFECF_ID.AsString;
      CarregarDadosECF;
      edtCodigoECF.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoECFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosECF;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  // Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsString;
        CarregarDadosProduto;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
    if (Trim(edtCodigoEscolha.Text) <> EmptyStr) then
      btnIncluirRegistro.Click;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoGrupoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupoEscolha.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupoEscolha.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoGrupoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
    if (Trim(edtCodigoGrupoEscolha.Text) <> EmptyStr) then
      btnIncluirGrupoRegistro.Click;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.FecharQueryLista;
end;

procedure TfrmRelCupomFiscal.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipo.SetFocus;
  tsConfRDPrint.TabVisible := False;
  PreparaTabelaSelecao;
  PreparaTabelaSelGrupo;

  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
end;

procedure TfrmRelCupomFiscal.GerarRelatorio;
begin
  try
    if (vTipo = 'S') then
    begin
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vTituloRelatorio'] := QuotedStr('Listagem de Cupom Fiscal');
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                      '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                      '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.ShowReport();
    end
    else
    begin


      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vTituloRelatorio'] := QuotedStr('Listagem de Cupom Fiscal');
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                             '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                             '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.ShowReport();
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

procedure TfrmRelCupomFiscal.InserirTabelaSelGrupo(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelGrupo.Insert;
    fdqrySelGrupoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelGrupoSEL_NOME.AsString  := pDescricao;
  fdmSelGrupo.Post;
  fdmSelGrupo.Refresh;
  fdmSelGrupo.Last;
  edtCodigoGrupoEscolha.Clear;
  edtNomeGrupoEscolha.Clear;
end;

function TfrmRelCupomFiscal.MontaSqlSelecao: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelecao.RecordCount > 0) then
  begin
    fdmSelecao.First;
    vSql := 'and (';
    while not(fdmSelecao.Eof) do
    begin
      vSql := vSql + '(tb_cupom_fiscal_item.cfii_produto = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

function TfrmRelCupomFiscal.MontaSqlSelGrupo: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelGrupo.RecordCount > 0) then
  begin
    fdmSelGrupo.First;
    vSql := 'and (';
    while not(fdmSelGrupo.Eof) do
    begin
      vSql := vSql + '(tb_produto.prd_grupo = ' + fdqrySelGrupoSEL_CODIGO.AsString + ')';
      fdmSelGrupo.Next;
      if not(fdmSelGrupo.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelCupomFiscal.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vTipo        := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;
  vCliente     := EmptyStr;
  vECF         := EmptyStr;
  vCOO         := EmptyStr;
  vProduto     := EmptyStr;
  vMostrar     := EmptyStr;

  case cbbTipo.ItemIndex of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'F';
    2 : vStatus := 'C';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vCliente     := edtCodigoCliente.Text;
  vECF         := edtCodigoECF.Text;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if (edtCOO.Text <> EmptyStr) then
    vCOO := TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(StrToIntDef(edtCOO.Text, 0)), '0', 6);

  if (edtCodigoCliente.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ Cliente: ' + edtNomeCliente.Text;

  if (edtCodigoECF.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ ECF: ' + edtDescricaoECF.Text;

  //Pego os produtos
  if (fdmSelecao.RecordCount > 0) then
    vProduto := MontaSqlSelecao;

  //Pego os Grupos
  if (fdmSelGrupo.RecordCount > 0) then
    vGrupo := MontaSqlSelGrupo;

  case cbbMostrar.ItemIndex of
    0 : vMostrar := 'S';
    1 : vMostrar := 'N';
  end;
end;

procedure TfrmRelCupomFiscal.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TfrmRelCupomFiscal.PreparaTabelaSelGrupo;
begin
  fdmSelGrupo.Close;
  fdmSelGrupo.Open;
  fdmSelGrupo.EmptyDataSet;
end;

function TfrmRelCupomFiscal.VerificaSeExisteGrupo(pGrupo: integer): Boolean;
begin
  Result := False;
  If fdmSelGrupo.Locate('SEL_CODIGO', VarArrayOf([pGrupo]), []) then
  begin
    Result := True;
  end;
end;

function TfrmRelCupomFiscal.VerificaSeExisteProduto(pProduto: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pProduto]), []) then
  begin
    Result := True;
  end;
end;

end.
