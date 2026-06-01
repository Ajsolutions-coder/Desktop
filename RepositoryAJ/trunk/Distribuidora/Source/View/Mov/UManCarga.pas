unit UManCarga;

interface

uses
  Winapi.Windows, Winapi.ActiveX,
  System.SysUtils, System.Classes, System.Math, System.StrUtils,
  System.Generics.Collections, System.JSON,
  System.NetEncoding, System.Net.URLClient, System.Net.HttpClient,
  System.Win.Registry,
  Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer,
  Data.DB,
  cxDBEdit, cxGridLevel,
  cxGridDBTableView, cxGrid, cxTextEdit,
  JvDBControls, Vcl.StdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  Vcl.Buttons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, dxGDIPlusClasses,
  cxMemo, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, cxMaskEdit, cxSpinEdit, cxTimeEdit, JvExStdCtrls, JvExMask,
  JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.OleCtrls,
  SHDocVw, cxGridCustomPopupMenu, cxGridPopupMenu, dxMapControlTypes,
  dxMapControlOpenStreetMapImageryDataProvider, dxCustomMapItemLayer,
  dxMapItemLayer, dxMapLayer, dxMapImageTileLayer, dxMapControl, dxMapItem,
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
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxButtons, cxPC;

type
  TCoordenada = record
    Latitude: Double;
    Longitude: Double;
    Valida: Boolean;
  end;

  TRotaParada = class
  public
    SequenciaItem: Integer;
    Pedido: Integer;
    Cliente: string;
    Endereco: string;
    CidadeUF: string;
    Coordenada: TCoordenada;
  end;

  TfrmManCarga = class(TFrmManPadrao)
    tsObservacao: TcxTabSheet;
    pnlObservacao: TPanel;
    pnl1: TPanel;
    grpObservacao: TGroupBox;
    cxdbmCARG_OBSERVACAO: TcxDBMemo;
    tsAuditoria: TcxTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    lbl18: TLabel;
    cxGrid1: TcxGrid;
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
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    tsMapaCarga: TcxTabSheet;
    pnlMapa: TPanel;
    wbMAPA: TWebBrowser;
    Panel2: TPanel;
    BitBtn2: TBitBtn;
    lbResults: TListBox;
    cxstylCor4: TcxStyle;
    cxGridPopupMenu1: TcxGridPopupMenu;
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl3: TLabel;
    btnIncluirTransportador: TSpeedButton;
    btnAlterarTrasnsportador: TSpeedButton;
    lbl17: TLabel;
    Label20: TLabel;
    Label1: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl11: TLabel;
    Label5: TLabel;
    btnIncluirVeiculo: TSpeedButton;
    btnAlterarVeiculo: TSpeedButton;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbedtCARG_DT_EMISSAO: TJvDBDateEdit;
    dbcbbPDC_STATUS: TJvDBComboBox;
    dbedtPDC_ID: TcxDBTextEdit;
    dbedtCARG_DT_FATURAMENTO: TJvDBDateEdit;
    dbedtCARG_DT_SAIDA: TJvDBDateEdit;
    dbedtCARG_TRANSPORTADOR: TJvDBComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    dbtmdtCARG_HORA_SAIDA: TcxDBTimeEdit;
    dbedtCARG_AJUDANTE: TcxDBTextEdit;
    dbcbbCARG_TIPO_FRETE: TJvDBComboBox;
    dbedtCARG_PLACA: TcxDBTextEdit;
    dbedtCARG_UF: TcxDBTextEdit;
    dbedtCARG_VEICULO: TJvDBComboEdit;
    edtDescricaoVeiculo: TcxTextEdit;
    dbedtCARG_DESCRICAO: TcxDBTextEdit;
    dbedtCARG_RNTRC: TcxDBTextEdit;
    dbcbbCARG_TIPO: TJvDBComboBox;
    pgcCarga: TcxPageControl;
    tsPedidos: TcxTabSheet;
    pnlPedidosCarga: TPanel;
    pnlTotais: TPanel;
    lbl15: TLabel;
    lbl12: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit;
    btnIncluirItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    dbedtFC_VOLUMES: TcxDBCurrencyEdit;
    dbedtFC_PESO_BRUTO: TcxDBCurrencyEdit;
    dbedtFC_PESO_LIQUIDO: TcxDBCurrencyEdit;
    btnAlterarPedido: TBitBtn;
    dbedtFC_METRAGEM: TcxDBCurrencyEdit;
    btnMontar: TBitBtn;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbtblvwItensCARGI_ORDEM_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnItensPEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnItensCARGI_PEDIDO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnItensCID_NOME: TcxGridDBColumn;
    cxgrdbclmnItensEST_SIGLA: TcxGridDBColumn;
    cxgrdbtblvwItensREG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnItensVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VOLUME: TcxGridDBColumn;
    cxgrdbclmnItensPEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwItensPRODUTO_NEGATIVO: TcxGridDBColumn;
    cxgrdbtblvwItensCARGI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_ID: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    tsProdutos: TcxTabSheet;
    pnlProdutosCarga: TPanel;
    Panel1: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    btnIncluirProduto: TBitBtn;
    btnExcluirProduto: TBitBtn;
    btnVisualizarProduto: TBitBtn;
    dbedtCARG_VOLUMES: TcxDBCurrencyEdit;
    dbedtCARG_PESO_BRUTO: TcxDBCurrencyEdit;
    dbedtCARG_PESO_LIQUIDO: TcxDBCurrencyEdit;
    btnAlterarProduto: TBitBtn;
    dbedtCARG_METRAGEM: TcxDBCurrencyEdit;
    cxgrdProdutos: TcxGrid;
    cxgrdProdutosDBTableView1: TcxGridDBTableView;
    cxgrdProdutosLevel1: TcxGridLevel;
    cxgrdProdutosDBTableView1CARGP_SEQUENCIA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PRODUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_QUANTIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_METRAGEM: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_BRUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VOLUMES: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_UNIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdProdutosDBTableView1QTDE_PEDIDO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_RESTANTE: TcxGridDBColumn;
    TabSheet1: TcxTabSheet;
    dxMapControl1: TdxMapControl;
    dxMapControl1ImageTileLayer1: TdxMapImageTileLayer;
    dxMapControl1ItemLayer1: TdxMapItemLayer;
    gridItensDBTableViewNOP_DESCRICAO: TcxGridDBColumn;

    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure dbedtCARG_TRANSPORTADORButtonClick(Sender: TObject);
    procedure dbedtCARG_TRANSPORTADORExit(Sender: TObject);
    procedure dbedtCARG_TRANSPORTADORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTrasnsportadorClick(Sender: TObject);
    procedure btnAlterarPedidoClick(Sender: TObject);
    procedure dbedtCARG_VEICULOExit(Sender: TObject);
    procedure dbedtCARG_VEICULOButtonClick(Sender: TObject);
    procedure dbedtCARG_VEICULOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirVeiculoClick(Sender: TObject);
    procedure btnAlterarVeiculoClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesChange(Sender: TObject);
    procedure cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesEditValueChanged(Sender: TObject);
    procedure cxgrdbtblvwItensCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnMontarClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnExcluirProdutoClick(Sender: TObject);
    procedure btnVisualizarProdutoClick(Sender: TObject);
    procedure cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure pgcCargaChange(Sender: TObject);
  private
    FBrowserConfigOk: Boolean;

    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosTransportador;
    procedure CarregarDadosVeiculo;
    procedure AbrirFormularioManutencaoItem;
    procedure AbrirFormularioManutencaoProduto;

    function CampoExiste(ADataset: TDataSet; const ACampo: string): Boolean;
    function CampoAsString(ADataset: TDataSet; const ACampo: string): string;
    function CampoAsInteger(ADataset: TDataSet; const ACampo: string): Integer;
    function PrimeiroCampoPreenchido(ADataset: TDataSet; const ACampos: array of string): string;
    function MontarEndereco(const ALogradouro, ANumero, ABairro, AComplemento,
      ACidade, AUF, ACEP: string): string;
    function ObterEnderecoEmpresa: string;
    function ObterEnderecoEmpresaDoDataset(ADataset: TDataSet): string;
    function ObterEnderecoCliente(ADataset: TDataSet): string;
    function GeocodificarEndereco(const AEndereco: string): TCoordenada;
    function DistanciaKm(const AOrigem, ADestino: TCoordenada): Double;
    function MontarParadasCarga: TObjectList<TRotaParada>;
    procedure AtualizarListaRota(const AOrigem: string; AParadasOrdenadas: TList<TRotaParada>);
    procedure ExibirRotaNoMapa(const AOrigem: string; AParadasOrdenadas: TList<TRotaParada>);
    procedure AplicarOrdemSugerida(AParadasOrdenadas: TList<TRotaParada>);
    procedure GerarMelhorRota;
    procedure PrepararAbaRota;

    function NormalizarPontoRota(const AParada: TRotaParada): string;
    function ExtrairInteiroJSON(AValue: TJSONValue): Integer;
    function ObterGoogleMapsApiKey: string;
    function EscolherIndiceDestinoGoogle(const AOrigem: string; AParadas: TObjectList<TRotaParada>): Integer;
    function MontarRotaFallback(const AOrigem: string; AParadas: TObjectList<TRotaParada>): TList<TRotaParada>;
    function ObterRotaOtimizadaGoogle(const AOrigem: string; AParadas: TObjectList<TRotaParada>): TList<TRotaParada>;

    procedure ConfigurarBrowserEmulacao;
    procedure PrepararWebBrowser;
    procedure ConfigurarMapa;
    procedure LimparMapa;
    procedure CentralizarMapa(const ACoord: TCoordenada);
    procedure AdicionarMarcadoresRota(AParadasOrdenadas: TList<TRotaParada>);
    procedure AdicionarMarcadorOrigem(const AOrigem: string; out ACoord: TCoordenada);
    procedure DesenharLinhaRota(const AOrigemCoord: TCoordenada; AParadasOrdenadas: TList<TRotaParada>);
  public
  end;

var
  frmManCarga: TfrmManCarga;
  vAcaoItem, vAcaoProduto: string;

implementation

{$R *.dfm}

uses
  UDMCarga, UClassCarga, UClassGlobal, UClassUsuario, UntPesquisar,
  UClassTransportador, UDMTransportador, UManCargaItem, UClassAuditoria,
  UManTransportador, UDMBase, UManPedidoVenda, UClassVeiculo, UDMVeiculo,
  UManVeiculo, UManCargaMontagem, UManCargaProduto;

const
  GOOGLE_DIRECTIONS_API_KEY = 'AIzaSyAwi7jiicW5uopbAjUruGdsDsEHJbnMWnI';

procedure TfrmManCarga.ConfigurarBrowserEmulacao;
var
  Reg: TRegistry;
  AppName: string;
begin
  if FBrowserConfigOk then
    Exit;

  AppName := ExtractFileName(ParamStr(0));
  Reg := TRegistry.Create(KEY_WRITE or KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;

    if Reg.OpenKey('\Software\Microsoft\Internet Explorer\Main\FeatureControl\FEATURE_BROWSER_EMULATION', True) then
      Reg.WriteInteger(AppName, 11001);

    if Reg.OpenKey('\Software\Microsoft\Internet Explorer\Main\FeatureControl\FEATURE_GPU_RENDERING', True) then
      Reg.WriteInteger(AppName, 1);

    if Reg.OpenKey('\Software\Microsoft\Internet Explorer\Main\FeatureControl\FEATURE_AJAX_CONNECTIONEVENTS', True) then
      Reg.WriteInteger(AppName, 1);

    FBrowserConfigOk := True;
  finally
    Reg.Free;
  end;
end;

procedure TfrmManCarga.PrepararWebBrowser;
begin
  try
    wbMAPA.Silent := True;
  except
  end;
end;

procedure TfrmManCarga.ConfigurarMapa;
begin
  wbMAPA.Visible := False;
  dxMapControl1.Visible := True;
  dxMapControl1.Align := alClient;
  dxMapControl1.ZoomLevel := 10;
end;

procedure TfrmManCarga.LimparMapa;
begin
  if Assigned(dxMapControl1ItemLayer1) then
    dxMapControl1ItemLayer1.MapItems.Clear;
end;

procedure TfrmManCarga.CentralizarMapa(const ACoord: TCoordenada);
begin
  if not ACoord.Valida then
    Exit;

  dxMapControl1.CenterPoint.Longitude := ACoord.Longitude;
  dxMapControl1.CenterPoint.Latitude := ACoord.Latitude;
  dxMapControl1.ZoomLevel := 10;
end;

procedure TfrmManCarga.AdicionarMarcadorOrigem(const AOrigem: string; out ACoord: TCoordenada);
var
  Pushpin: TdxMapPushpin;
begin
  ACoord.Valida := False;
  ACoord.Latitude := 0;
  ACoord.Longitude := 0;

  if Trim(AOrigem) = '' then
    Exit;

  ACoord := GeocodificarEndereco(AOrigem);
  if not ACoord.Valida then
    Exit;

  Pushpin := dxMapControl1ItemLayer1.MapItems.Add(TdxMapPushpin) as TdxMapPushpin;
  Pushpin.Location.Longitude := ACoord.Longitude;
  Pushpin.Location.Latitude := ACoord.Latitude;
  Pushpin.Text := 'E';
  Pushpin.Hint := 'Origem: Empresa' + sLineBreak + AOrigem;
end;

procedure TfrmManCarga.AdicionarMarcadoresRota(AParadasOrdenadas: TList<TRotaParada>);
var
  I: Integer;
  Pushpin: TdxMapPushpin;
  ATexto: string;
begin
  for I := 0 to AParadasOrdenadas.Count - 1 do
  begin
    if not AParadasOrdenadas[I].Coordenada.Valida then
      Continue;

    Pushpin := dxMapControl1ItemLayer1.MapItems.Add(TdxMapPushpin) as TdxMapPushpin;
    Pushpin.Location.Longitude := AParadasOrdenadas[I].Coordenada.Longitude;
    Pushpin.Location.Latitude := AParadasOrdenadas[I].Coordenada.Latitude;

    ATexto := Format('%d. Pedido %d - %s',
      [I + 1, AParadasOrdenadas[I].Pedido, AParadasOrdenadas[I].Cliente]);

    Pushpin.Text := IntToStr(I + 1);
    Pushpin.Hint := ATexto + sLineBreak + Trim(AParadasOrdenadas[I].Endereco);
  end;
end;

procedure TfrmManCarga.DesenharLinhaRota(const AOrigemCoord: TCoordenada;
  AParadasOrdenadas: TList<TRotaParada>);
var
  Linha: TdxMapPolyline;
  I: Integer;
begin
  Linha := dxMapControl1ItemLayer1.MapItems.Add(TdxMapPolyline) as TdxMapPolyline;
  Linha.Hint := 'Trajeto da rota';

  if AOrigemCoord.Valida then
  begin
    with Linha.GeoPoints.Add do
    begin
      Latitude := AOrigemCoord.Latitude;
      Longitude := AOrigemCoord.Longitude;
    end;
  end;

  for I := 0 to AParadasOrdenadas.Count - 1 do
  begin
    if AParadasOrdenadas[I].Coordenada.Valida then
    begin
      with Linha.GeoPoints.Add do
      begin
        Latitude := AParadasOrdenadas[I].Coordenada.Latitude;
        Longitude := AParadasOrdenadas[I].Coordenada.Longitude;
      end;
    end;
  end;
end;

procedure TfrmManCarga.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
begin
  if (DMCarga.fdqryLISTA_CARGA_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;

  try
    vAberturaItem.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_SEQUENCIA.AsInteger;
    FrmManCargaItem := TFrmManCargaItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManCargaItem.ShowModal;
  finally
    FrmManCargaItem.Release;
  end;

  DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
  if (vAcaoItem = 'I') then
    DMCarga.fdqryLISTA_CARGA_ITEM.Last;

  if (vAcaoItem <> 'V') then
    UClassCarga.CalcularValorCarga(Acao);

  cxgrdItens.SetFocus;
end;

procedure TfrmManCarga.AbrirFormularioManutencaoProduto;
var
  vAberturaItem: TParametro;
begin
  if (DMCarga.fdqryLISTA_CARGA_PRODUTO.RecordCount = 0) and (vAcaoProduto <> 'I') then
    Exit;

  try
    vAberturaItem.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_SEQUENCIA.AsInteger;
    FrmManCargaProduto := TFrmManCargaProduto.Create(Self, vAcaoProduto, vAberturaItem);
    FrmManCargaProduto.ShowModal;
  finally
    FrmManCargaProduto.Release;
  end;

  DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh;
  if (vAcaoProduto = 'I') then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Last;

  UClassCarga.CalcularValorCarga(Acao);
  cxgrdProdutos.SetFocus;
end;

procedure TfrmManCarga.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;

  if (pSituacao = 'SHOW') then
  begin
    grpCabecalho.Enabled := (Acao <> 'V');
    grpObservacao.Enabled := (Acao <> 'V');
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnCancelar.Visible := (Acao <> 'V') and (Acao <> 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    CarregarDadosTransportador;
    CarregarDadosVeiculo;
    AjustarControlesTela('TIPO');
    PrepararAbaRota;

    if (Acao = 'I') or (Acao = 'A') then
      dbedtCARG_DT_SAIDA.SetFocus;
  end
  else if (pSituacao = 'ITEM') then
  begin
    grpCabecalho.Enabled := False;
    cxgrdItens.SetFocus;
  end
  else if (pSituacao = 'TIPO') then
  begin
    tsProdutos.TabVisible := DMCarga.fdqryTB_CARGACARG_TIPO.AsString = 'PRODUTOS';
    // tsProdutos.Visible removido: TcxTabSheet usa PageVisible (linha acima já define)

    if (DMCarga.fdqryTB_CARGACARG_TIPO.AsString = 'PRODUTOS') then
      pgcCarga.ActivePage := tsProdutos
    else
      pgcCarga.ActivePage := tsPedidos;
  end;
end;

procedure TfrmManCarga.PrepararAbaRota;
begin
  tsMapaCarga.Caption := 'Rota';
  BitBtn2.Caption := 'Gerar melhor rota';
  lbResults.Clear;
  lbResults.Items.Add('Clique em "Gerar melhor rota" para montar a sequência.');
  lbResults.Items.Add('');
  lbResults.Items.Add('A origem da rota será sempre o endereço da empresa.');
  lbResults.Items.Add('A rota será exibida diretamente no mapa da tela.');
  PrepararWebBrowser;
  ConfigurarMapa;
  LimparMapa;
end;

function TfrmManCarga.CampoExiste(ADataset: TDataSet; const ACampo: string): Boolean;
begin
  Result := Assigned(ADataset) and Assigned(ADataset.FindField(ACampo));
end;

function TfrmManCarga.CampoAsString(ADataset: TDataSet; const ACampo: string): string;
begin
  Result := '';
  if CampoExiste(ADataset, ACampo) and (not ADataset.FieldByName(ACampo).IsNull) then
    Result := Trim(ADataset.FieldByName(ACampo).AsString);
end;

function TfrmManCarga.CampoAsInteger(ADataset: TDataSet; const ACampo: string): Integer;
begin
  Result := 0;
  if CampoExiste(ADataset, ACampo) and (not ADataset.FieldByName(ACampo).IsNull) then
    Result := ADataset.FieldByName(ACampo).AsInteger;
end;

function TfrmManCarga.PrimeiroCampoPreenchido(ADataset: TDataSet; const ACampos: array of string): string;
var
  I: Integer;
begin
  Result := '';
  for I := Low(ACampos) to High(ACampos) do
  begin
    Result := CampoAsString(ADataset, ACampos[I]);
    if Result <> '' then
      Exit;
  end;
end;

function TfrmManCarga.MontarEndereco(const ALogradouro, ANumero, ABairro, AComplemento,
  ACidade, AUF, ACEP: string): string;
begin
  Result := Trim(ALogradouro);

  if Trim(ANumero) <> '' then
    Result := Result + ', ' + Trim(ANumero);

  if Trim(ABairro) <> '' then
    Result := Result + ' - ' + Trim(ABairro);

  if Trim(AComplemento) <> '' then
    Result := Result + ', ' + Trim(AComplemento);

  if Trim(ACidade) <> '' then
    Result := Result + ', ' + Trim(ACidade);

  if Trim(AUF) <> '' then
    Result := Result + ' - ' + Trim(AUF);

  if Trim(ACEP) <> '' then
    Result := Result + ', CEP ' + Trim(ACEP);

  Result := Trim(Result);
end;

function TfrmManCarga.ObterEnderecoEmpresaDoDataset(ADataset: TDataSet): string;
var
  Logradouro, Numero, Bairro, Complemento, Cidade, UF, CEP: string;
begin
  Result := '';

  if not Assigned(ADataset) then
    Exit;

  Logradouro := PrimeiroCampoPreenchido(ADataset,
    ['EMP_ENDERECO', 'EMP_LOGRADOURO', 'EMP_END', 'EMP_RUA',
     'FIL_ENDERECO', 'FIL_LOGRADOURO', 'FIL_END', 'FIL_RUA',
     'ENDERECO_EMPRESA', 'END_EMPRESA']);

  Numero := PrimeiroCampoPreenchido(ADataset,
    ['EMP_NUMERO', 'EMP_NUM',
     'FIL_NUMERO', 'FIL_NUM',
     'NUMERO_EMPRESA']);

  Bairro := PrimeiroCampoPreenchido(ADataset,
    ['EMP_BAIRRO',
     'FIL_BAIRRO',
     'BAIRRO_EMPRESA']);

  Complemento := PrimeiroCampoPreenchido(ADataset,
    ['EMP_COMPLEMENTO', 'FIL_COMPLEMENTO', 'COMPLEMENTO_EMPRESA']);

  Cidade := PrimeiroCampoPreenchido(ADataset,
    ['EMP_CIDADE', 'CID_NOME', 'CIDADE',
     'FIL_CIDADE', 'EMP_CID_NOME', 'FIL_CID_NOME']);

  UF := PrimeiroCampoPreenchido(ADataset,
    ['EMP_UF', 'EST_SIGLA', 'UF',
     'FIL_UF', 'EMP_EST_SIGLA', 'FIL_EST_SIGLA']);

  CEP := PrimeiroCampoPreenchido(ADataset,
    ['EMP_CEP', 'CEP',
     'FIL_CEP']);

  Result := MontarEndereco(Logradouro, Numero, Bairro, Complemento, Cidade, UF, CEP);

  if Result = '' then
  begin
    if (Trim(Cidade) <> '') and (Trim(UF) <> '') then
      Result := Cidade + ' - ' + UF
    else if Trim(Cidade) <> '' then
      Result := Cidade
    else if Trim(UF) <> '' then
      Result := UF;
  end;
end;

function TfrmManCarga.ObterEnderecoEmpresa: string;
begin
  Result := ObterEnderecoEmpresaDoDataset(DMCarga.fdqryTB_CARGA);

  if Trim(Result) = '' then
    raise Exception.Create(
      'Não foi possível localizar o endereço da empresa na carga. ' +
      'Verifique se a fdqryTB_CARGA traz os campos EMP_ENDERECO, EMP_NUMERO, ' +
      'EMP_BAIRRO, EMP_COMPLEMENTO, EMP_CEP, EMP_CIDADE e EMP_UF.'
    );
end;

function TfrmManCarga.ObterEnderecoCliente(ADataset: TDataSet): string;
var
  Logradouro, Numero, Bairro, Complemento, Cidade, UF, CEP: string;
begin
  Logradouro := PrimeiroCampoPreenchido(ADataset,
    ['CLI_ENDERECO', 'CLI_LOGRADOURO', 'CLI_END',
     'PEV_ENDERECO_ENTREGA', 'PEV_ENDERECO',
     'ENDERECO']);

  Numero := PrimeiroCampoPreenchido(ADataset,
    ['CLI_NUMERO', 'PEV_NUMERO_ENTREGA', 'NUMERO']);

  Bairro := PrimeiroCampoPreenchido(ADataset,
    ['CLI_BAIRRO', 'PEV_BAIRRO_ENTREGA', 'BAIRRO']);

  Complemento := PrimeiroCampoPreenchido(ADataset,
    ['CLI_COMPLEMENTO', 'PEV_COMPLEMENTO_ENTREGA', 'COMPLEMENTO']);

  Cidade := PrimeiroCampoPreenchido(ADataset,
    ['CLI_CIDADE', 'PEV_CIDADE_ENTREGA', 'CID_NOME']);

  UF := PrimeiroCampoPreenchido(ADataset,
    ['CLI_UF', 'PEV_UF_ENTREGA', 'EST_SIGLA']);

  CEP := PrimeiroCampoPreenchido(ADataset,
    ['CLI_CEP', 'PEV_CEP_ENTREGA', 'CEP']);

  Result := MontarEndereco(Logradouro, Numero, Bairro, Complemento, Cidade, UF, CEP);

  if Result = '' then
  begin
    Cidade := PrimeiroCampoPreenchido(ADataset, ['CID_NOME']);
    UF := PrimeiroCampoPreenchido(ADataset, ['EST_SIGLA']);

    if (Cidade <> '') and (UF <> '') then
      Result := Cidade + ' - ' + UF
    else if Cidade <> '' then
      Result := Cidade
    else
      Result := UF;
  end;
end;

function TfrmManCarga.NormalizarPontoRota(const AParada: TRotaParada): string;
begin
  Result := Trim(AParada.Endereco);
  if Result = '' then
    Result := Trim(AParada.CidadeUF);
end;

function TfrmManCarga.ExtrairInteiroJSON(AValue: TJSONValue): Integer;
begin
  Result := 0;

  if not Assigned(AValue) then
    Exit;

  if AValue is TJSONNumber then
    Result := TJSONNumber(AValue).AsInt
  else
    Result := StrToIntDef(StringReplace(AValue.Value, '"', '', [rfReplaceAll]), 0);
end;

function TfrmManCarga.ObterGoogleMapsApiKey: string;
begin
  Result := Trim(GOOGLE_DIRECTIONS_API_KEY);
  if Result = '' then
    Result := Trim(GetEnvironmentVariable('GOOGLE_MAPS_API_KEY'));
end;

function TfrmManCarga.EscolherIndiceDestinoGoogle(const AOrigem: string;
  AParadas: TObjectList<TRotaParada>): Integer;
var
  I: Integer;
  OrigemCoord: TCoordenada;
  DistAtual, MaiorDist: Double;
  PontoAtual: string;
begin
  Result := AParadas.Count - 1;

  if AParadas.Count <= 1 then
    Exit;

  OrigemCoord := GeocodificarEndereco(AOrigem);
  if not OrigemCoord.Valida then
    Exit;

  MaiorDist := -1;
  for I := 0 to AParadas.Count - 1 do
  begin
    if not AParadas[I].Coordenada.Valida then
    begin
      PontoAtual := NormalizarPontoRota(AParadas[I]);
      if PontoAtual <> '' then
        AParadas[I].Coordenada := GeocodificarEndereco(PontoAtual);
    end;

    if not AParadas[I].Coordenada.Valida then
      Continue;

    DistAtual := DistanciaKm(OrigemCoord, AParadas[I].Coordenada);
    if DistAtual > MaiorDist then
    begin
      MaiorDist := DistAtual;
      Result := I;
    end;
  end;
end;

function TfrmManCarga.MontarRotaFallback(const AOrigem: string;
  AParadas: TObjectList<TRotaParada>): TList<TRotaParada>;
var
  OrigemCoord, CoordAtual: TCoordenada;
  Visitado: array of Boolean;
  I, J, ProximoIndice: Integer;
  MenorDist, DistAtual: Double;
begin
  Result := TList<TRotaParada>.Create;

  if AParadas.Count = 0 then
    Exit;

  if Trim(AOrigem) <> '' then
    OrigemCoord := GeocodificarEndereco(AOrigem)
  else
  begin
    OrigemCoord.Valida := False;
    OrigemCoord.Latitude := 0;
    OrigemCoord.Longitude := 0;
  end;

  CoordAtual := OrigemCoord;
  SetLength(Visitado, AParadas.Count);

  for I := 0 to AParadas.Count - 1 do
  begin
    ProximoIndice := -1;
    MenorDist := MaxDouble;

    for J := 0 to AParadas.Count - 1 do
    begin
      if Visitado[J] then
        Continue;

      if AParadas[J].Coordenada.Valida and CoordAtual.Valida then
        DistAtual := DistanciaKm(CoordAtual, AParadas[J].Coordenada)
      else
        DistAtual := J + 1;

      if DistAtual < MenorDist then
      begin
        MenorDist := DistAtual;
        ProximoIndice := J;
      end;
    end;

    if ProximoIndice = -1 then
      Break;

    Visitado[ProximoIndice] := True;
    Result.Add(AParadas[ProximoIndice]);

    if AParadas[ProximoIndice].Coordenada.Valida then
      CoordAtual := AParadas[ProximoIndice].Coordenada;
  end;
end;

function TfrmManCarga.ObterRotaOtimizadaGoogle(const AOrigem: string;
  AParadas: TObjectList<TRotaParada>): TList<TRotaParada>;
var
  Http: THTTPClient;
  Resp: IHTTPResponse;
  Url, ChaveAPI, Destino, PontoAtual, StatusResposta, ErrorMessage: string;
  Waypoints: TStringList;
  ListaWaypoints: TList<TRotaParada>;
  JsonValue: TJSONValue;
  JsonObj, RouteObj: TJSONObject;
  RoutesArray, WaypointOrder: TJSONArray;
  I, IdxDestino, IdxWaypoint: Integer;
begin
  Result := nil;

  if AParadas.Count = 0 then
    Exit(TList<TRotaParada>.Create);

  if AParadas.Count = 1 then
  begin
    Result := TList<TRotaParada>.Create;
    Result.Add(AParadas[0]);
    Exit;
  end;

  ChaveAPI := ObterGoogleMapsApiKey;
  if ChaveAPI = '' then
    raise Exception.Create('Chave da Google Maps API não configurada.');

  IdxDestino := EscolherIndiceDestinoGoogle(AOrigem, AParadas);
  Destino := NormalizarPontoRota(AParadas[IdxDestino]);
  if Destino = '' then
    raise Exception.Create('Não foi possível definir o destino final da rota.');

  Waypoints := TStringList.Create;
  ListaWaypoints := TList<TRotaParada>.Create;
  Http := THTTPClient.Create;
  JsonValue := nil;
  try
    Waypoints.StrictDelimiter := True;
    Waypoints.Delimiter := '|';
    Waypoints.QuoteChar := #0;

    for I := 0 to AParadas.Count - 1 do
    begin
      if I = IdxDestino then
        Continue;

      PontoAtual := NormalizarPontoRota(AParadas[I]);
      if PontoAtual <> '' then
      begin
        Waypoints.Add(PontoAtual);
        ListaWaypoints.Add(AParadas[I]);
      end;
    end;

    Http.UserAgent := 'SoftAJ/1.0';
    Http.ConnectionTimeout := 10000;
    Http.ResponseTimeout := 30000;
    Http.CustomHeaders['Accept-Language'] := 'pt-BR';

    Url := 'https://maps.googleapis.com/maps/api/directions/json?' +
      'origin=' + TNetEncoding.URL.Encode(Trim(AOrigem)) +
      '&destination=' + TNetEncoding.URL.Encode(Destino) +
      '&mode=driving&language=pt-BR&region=br';

    if Waypoints.Count > 0 then
      Url := Url + '&waypoints=' + TNetEncoding.URL.Encode('optimize:true|' +
        StringReplace(Waypoints.DelimitedText, ',', '|', [rfReplaceAll]));

    Url := Url + '&key=' + TNetEncoding.URL.Encode(ChaveAPI);

    Resp := Http.Get(Url);
    if Resp.StatusCode <> 200 then
      raise Exception.CreateFmt('Falha ao consultar Google Directions API. HTTP %d.', [Resp.StatusCode]);

    JsonValue := TJSONObject.ParseJSONValue(Resp.ContentAsString);
    if not (JsonValue is TJSONObject) then
      raise Exception.Create('Resposta inválida da Google Directions API.');

    JsonObj := TJSONObject(JsonValue);
    StatusResposta := UpperCase(JsonObj.GetValue<string>('status', ''));
    ErrorMessage := JsonObj.GetValue<string>('error_message', '');

    if StatusResposta <> 'OK' then
    begin
      if Trim(ErrorMessage) <> '' then
        raise Exception.CreateFmt(
          'Google Directions API retornou status %s. Detalhe: %s',
          [StatusResposta, ErrorMessage]
        )
      else
        raise Exception.CreateFmt(
          'Google Directions API retornou status %s.',
          [StatusResposta]
        );
    end;

    RoutesArray := JsonObj.GetValue('routes') as TJSONArray;
    if (RoutesArray = nil) or (RoutesArray.Count = 0) then
      raise Exception.Create('Nenhuma rota foi retornada pela Google Directions API.');

    RouteObj := RoutesArray.Items[0] as TJSONObject;
    WaypointOrder := RouteObj.GetValue('waypoint_order') as TJSONArray;

    Result := TList<TRotaParada>.Create;

    if Assigned(WaypointOrder) and (WaypointOrder.Count > 0) then
    begin
      for I := 0 to WaypointOrder.Count - 1 do
      begin
        IdxWaypoint := ExtrairInteiroJSON(WaypointOrder.Items[I]);
        if (IdxWaypoint >= 0) and (IdxWaypoint < ListaWaypoints.Count) then
          Result.Add(ListaWaypoints[IdxWaypoint]);
      end;
    end
    else
    begin
      for I := 0 to ListaWaypoints.Count - 1 do
        Result.Add(ListaWaypoints[I]);
    end;

    Result.Add(AParadas[IdxDestino]);
  finally
    JsonValue.Free;
    Http.Free;
    Waypoints.Free;
    ListaWaypoints.Free;
  end;
end;

function TfrmManCarga.GeocodificarEndereco(const AEndereco: string): TCoordenada;
var
  Http: THTTPClient;
  Resp: IHTTPResponse;
  Url: string;
  JsonValue: TJSONValue;
  JsonArray: TJSONArray;
  JsonObj: TJSONObject;
  JsonLat, JsonLon: TJSONValue;
  SLat, SLon: string;
  Fmt: TFormatSettings;
begin
  Result.Valida := False;
  Result.Latitude := 0;
  Result.Longitude := 0;

  if Trim(AEndereco) = '' then
    Exit;

  Http := THTTPClient.Create;
  JsonValue := nil;
  try
    try
      Http.UserAgent := 'SoftAJ/1.0';
      Http.ConnectionTimeout := 8000;
      Http.ResponseTimeout := 12000;
      Http.CustomHeaders['Accept-Language'] := 'pt-BR';

      Url := 'https://nominatim.openstreetmap.org/search?format=jsonv2&limit=1&q=' +
        TNetEncoding.URL.Encode(AEndereco);

      Resp := Http.Get(Url);
      if Resp.StatusCode <> 200 then
        Exit;

      JsonValue := TJSONObject.ParseJSONValue(Resp.ContentAsString);
      if Assigned(JsonValue) and (JsonValue is TJSONArray) then
      begin
        JsonArray := TJSONArray(JsonValue);

        if JsonArray.Count > 0 then
        begin
          if JsonArray.Items[0] is TJSONObject then
          begin
            JsonObj := TJSONObject(JsonArray.Items[0]);

            JsonLat := JsonObj.GetValue('lat');
            JsonLon := JsonObj.GetValue('lon');

            if Assigned(JsonLat) and Assigned(JsonLon) then
            begin
              SLat := StringReplace(JsonLat.Value, '.', ',', [rfReplaceAll]);
              SLon := StringReplace(JsonLon.Value, '.', ',', [rfReplaceAll]);

              Fmt := FormatSettings;
              Fmt.DecimalSeparator := ',';

              Result.Latitude := StrToFloatDef(SLat, 0, Fmt);
              Result.Longitude := StrToFloatDef(SLon, 0, Fmt);
              Result.Valida := (Result.Latitude <> 0) or (Result.Longitude <> 0);
            end;
          end;
        end;
      end;
    except
      Result.Valida := False;
      Result.Latitude := 0;
      Result.Longitude := 0;
    end;
  finally
    JsonValue.Free;
    Http.Free;
  end;
end;

function TfrmManCarga.DistanciaKm(const AOrigem, ADestino: TCoordenada): Double;
const
  RAIO_TERRA_KM = 6371.0;
var
  DLat, DLon, Lat1, Lat2, A, C: Double;
begin
  if (not AOrigem.Valida) or (not ADestino.Valida) then
    Exit(MaxDouble);

  Lat1 := DegToRad(AOrigem.Latitude);
  Lat2 := DegToRad(ADestino.Latitude);
  DLat := DegToRad(ADestino.Latitude - AOrigem.Latitude);
  DLon := DegToRad(ADestino.Longitude - AOrigem.Longitude);

  A := Sqr(Sin(DLat / 2)) +
       Cos(Lat1) * Cos(Lat2) * Sqr(Sin(DLon / 2));

  C := 2 * ArcTan2(Sqrt(A), Sqrt(1 - A));
  Result := RAIO_TERRA_KM * C;
end;

function TfrmManCarga.MontarParadasCarga: TObjectList<TRotaParada>;
var
  Bmk: TBookmark;
  Parada: TRotaParada;
  EnderecoCliente: string;
begin
  Result := TObjectList<TRotaParada>.Create(True);

  if not Assigned(DMCarga.fdqryLISTA_CARGA_ITEM) then
    Exit;

  DMCarga.fdqryLISTA_CARGA_ITEM.DisableControls;
  Bmk := nil;
  try
    Bmk := DMCarga.fdqryLISTA_CARGA_ITEM.GetBookmark;
    DMCarga.fdqryLISTA_CARGA_ITEM.First;

    while not DMCarga.fdqryLISTA_CARGA_ITEM.Eof do
    begin
      EnderecoCliente := ObterEnderecoCliente(DMCarga.fdqryLISTA_CARGA_ITEM);

      Parada := TRotaParada.Create;
      Parada.SequenciaItem := CampoAsInteger(DMCarga.fdqryLISTA_CARGA_ITEM, 'CARGI_SEQUENCIA');
      Parada.Pedido := CampoAsInteger(DMCarga.fdqryLISTA_CARGA_ITEM, 'CARGI_PEDIDO');
      Parada.Cliente := PrimeiroCampoPreenchido(DMCarga.fdqryLISTA_CARGA_ITEM,
        ['CLI_RSOCIAL_NOME', 'CLI_FANTASIA_APELIDO', 'CLIENTE']);

      Parada.CidadeUF := Trim(
        PrimeiroCampoPreenchido(DMCarga.fdqryLISTA_CARGA_ITEM, ['CID_NOME']) + '/' +
        PrimeiroCampoPreenchido(DMCarga.fdqryLISTA_CARGA_ITEM, ['EST_SIGLA'])
      );

      if Parada.CidadeUF = '/' then
        Parada.CidadeUF := '';

      Parada.Endereco := EnderecoCliente;
      Parada.Coordenada := GeocodificarEndereco(EnderecoCliente);

      Result.Add(Parada);
      DMCarga.fdqryLISTA_CARGA_ITEM.Next;
    end;
  finally
    if Assigned(Bmk) then
    begin
      if DMCarga.fdqryLISTA_CARGA_ITEM.BookmarkValid(Bmk) then
        DMCarga.fdqryLISTA_CARGA_ITEM.GotoBookmark(Bmk);
      DMCarga.fdqryLISTA_CARGA_ITEM.FreeBookmark(Bmk);
    end;
    DMCarga.fdqryLISTA_CARGA_ITEM.EnableControls;
  end;
end;

procedure TfrmManCarga.AtualizarListaRota(const AOrigem: string; AParadasOrdenadas: TList<TRotaParada>);
var
  I: Integer;
begin
  lbResults.Clear;

  if Trim(AOrigem) <> '' then
    lbResults.Items.Add('Origem: ' + AOrigem)
  else
    lbResults.Items.Add('Origem: não definida');

  lbResults.Items.Add('--------------------------------------------------');

  for I := 0 to AParadasOrdenadas.Count - 1 do
  begin
    lbResults.Items.Add(Format('%d. Pedido %d - %s',
      [I + 1, AParadasOrdenadas[I].Pedido, AParadasOrdenadas[I].Cliente]));

    if Trim(AParadasOrdenadas[I].Endereco) <> '' then
      lbResults.Items.Add('    ' + AParadasOrdenadas[I].Endereco)
    else if Trim(AParadasOrdenadas[I].CidadeUF) <> '' then
      lbResults.Items.Add('    ' + AParadasOrdenadas[I].CidadeUF)
    else
      lbResults.Items.Add('    Endereço não informado');

    lbResults.Items.Add('');
  end;
end;

procedure TfrmManCarga.ExibirRotaNoMapa(const AOrigem: string; AParadasOrdenadas: TList<TRotaParada>);
var
  I: Integer;
  OrigemCoord, PrimeiraCoord: TCoordenada;
begin
  if AParadasOrdenadas.Count = 0 then
    Exit;

  ConfigurarMapa;
  LimparMapa;

  OrigemCoord.Valida := False;
  OrigemCoord.Latitude := 0;
  OrigemCoord.Longitude := 0;

  AdicionarMarcadorOrigem(AOrigem, OrigemCoord);

  if OrigemCoord.Valida then
    CentralizarMapa(OrigemCoord)
  else
  begin
    PrimeiraCoord.Valida := False;
    PrimeiraCoord.Latitude := 0;
    PrimeiraCoord.Longitude := 0;

    for I := 0 to AParadasOrdenadas.Count - 1 do
    begin
      if AParadasOrdenadas[I].Coordenada.Valida then
      begin
        PrimeiraCoord := AParadasOrdenadas[I].Coordenada;
        Break;
      end;
    end;

    if PrimeiraCoord.Valida then
      CentralizarMapa(PrimeiraCoord);
  end;

  AdicionarMarcadoresRota(AParadasOrdenadas);
  DesenharLinhaRota(OrigemCoord, AParadasOrdenadas);
end;

procedure TfrmManCarga.AplicarOrdemSugerida(AParadasOrdenadas: TList<TRotaParada>);
var
  I: Integer;
begin
  if not Assigned(DMCarga.fdqryLISTA_CARGA_ITEM) then
    Exit;

  DMCarga.fdqryLISTA_CARGA_ITEM.DisableControls;
  try
    for I := 0 to AParadasOrdenadas.Count - 1 do
    begin
      if DMCarga.fdqryLISTA_CARGA_ITEM.Locate('CARGI_SEQUENCIA', AParadasOrdenadas[I].SequenciaItem, []) then
      begin
        DMCarga.fdqryLISTA_CARGA_ITEM.Edit;
        DMCarga.fdqryLISTA_CARGA_ITEM.FieldByName('CARGI_ORDEM_ENTREGA').AsInteger := I + 1;
        DMCarga.fdqryLISTA_CARGA_ITEM.Post;
      end;
    end;
  finally
    DMCarga.fdqryLISTA_CARGA_ITEM.EnableControls;
    DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
  end;
end;

procedure TfrmManCarga.GerarMelhorRota;
var
  Origem: string;
  Paradas: TObjectList<TRotaParada>;
  Ordenadas: TList<TRotaParada>;
  AvisoFallback: Boolean;
begin
  Origem := ObterEnderecoEmpresa;

  Paradas := MontarParadasCarga;
  Ordenadas := nil;
  AvisoFallback := False;
  try
    if Paradas.Count = 0 then
      raise Exception.Create('Não existem pedidos na carga para montar a rota.');

    try
      Ordenadas := ObterRotaOtimizadaGoogle(Origem, Paradas);
    except
      on E: Exception do
      begin
        Ordenadas := MontarRotaFallback(Origem, Paradas);
        AvisoFallback := True;
        MessageDlg(
          'Não foi possível obter a rota otimizada pelo Google.' + sLineBreak +
          'Motivo: ' + E.Message + sLineBreak + sLineBreak +
          'Será utilizada a ordenação local de contingência, mantendo a origem na empresa.',
          mtWarning, [mbOK], 0
        );
      end;
    end;

    AtualizarListaRota(Origem, Ordenadas);
    ExibirRotaNoMapa(Origem, Ordenadas);

    if AvisoFallback then
      lbResults.Items.Insert(0, '*** ROTA EM CONTINGÊNCIA (sem otimização Google) ***');

    if MessageDlg('Deseja aplicar a sequência sugerida na ordem de entrega?',
      mtConfirmation, mbYesNo, 0) = mrYes then
    begin
      AplicarOrdemSugerida(Ordenadas);
      MessageDlg('Ordem de entrega atualizada com sucesso.', mtInformation, [mbOK], 0);
    end;
  finally
    Ordenadas.Free;
    Paradas.Free;
  end;
end;

procedure TfrmManCarga.BitBtn2Click(Sender: TObject);
begin
  inherited;
  try
    GerarMelhorRota;
  except
    on E: Exception do
      MessageDlg('Erro ao gerar rota: ' + E.Message, mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.btnAlterarPedidoClick(Sender: TObject);
var
  ParametroPedido: TParametro;
begin
  inherited;
  try
    ParametroPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'A', ParametroPedido);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;

  DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
  UClassCarga.CalcularValorCarga(Acao);
  cxgrdItens.SetFocus;
end;

procedure TfrmManCarga.btnAlterarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'A';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.btnAlterarTrasnsportadorClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if not (DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger > 0) then
    Exit;

  vAberturaCliente.pInteger01 := DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaCliente);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    dbedtCARG_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TfrmManCarga.btnAlterarVeiculoClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if not (DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger > 0) then
    Exit;

  vAberturaVeiculo.pInteger01 := DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger;
  try
    frmManVeiculo := TFrmManVeiculo.Create(Self, 'A', vAberturaVeiculo);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
    dbedtCARG_VEICULO.SetFocus;
  end;
end;

procedure TfrmManCarga.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and
       (MessageDlg('Deseja cancelar Inclusão da Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCarga.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not ValidarCampos(mensagem, 'GRAVAR')) then
      raise Exception.Create(mensagem);

    if ((Acao = 'E') and
       (MessageDlg('Deseja excluir a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    if ((Acao = 'I') and
       (MessageDlg('Tem certeza que deseja gravar a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCarga.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.btnExcluirItemClick(Sender: TObject);
var
  pStatusAnt, pTipo: string;
begin
  inherited;
  vAcaoItem := 'E';

  if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'A') or
     (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'G') then
    pStatusAnt := 'A';

  if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'F') then
    pStatusAnt := 'F';

  if ((DMCarga.fdqryCARGA_CONFIGCARGC_DELETAR_PEDIDO.AsString <> 'T') and
      (DMCarga.fdqryCARGA_CONFIGCARGC_DELETAR_PEDIDO.AsString <> EmptyStr)) then
  begin
    if (DMCarga.fdqryCARGA_CONFIGCARGC_DELETAR_PEDIDO.AsString = 'A') then
      pTipo := 'ABERTO!'
    else
      pTipo := 'FATURADO!';

    if (pStatusAnt <> DMCarga.fdqryCARGA_CONFIGCARGC_DELETAR_PEDIDO.AsString) then
    begin
      MessageDlg('Não é possível excluir da carga pedido com status ' + pTipo,
        mtInformation, [mbOk], 0);
      Exit;
    end;
  end;

  AbrirFormularioManutencaoItem;
end;

procedure TfrmManCarga.btnExcluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'E';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TfrmManCarga.btnIncluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'I';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.btnIncluirTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'I', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    dbedtCARG_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TfrmManCarga.btnIncluirVeiculoClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  vAberturaVeiculo.pInteger01 := 0;
  try
    FrmManVeiculo := TFrmManVeiculo.Create(Self, 'I', vAberturaVeiculo);
    FrmManVeiculo.ShowModal;
  finally
    FrmManVeiculo.Release;
    dbedtCARG_VEICULO.SetFocus;
  end;
end;

procedure TfrmManCarga.btnMontarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManCargaMotagem, FrmManCargaMotagem);
  try
    if (FrmManCargaMotagem.ShowModal = mrOk) then
    begin
      DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
      if (vAcaoItem = 'I') then
        DMCarga.fdqryLISTA_CARGA_ITEM.Last;
      UClassCarga.CalcularValorCarga(Acao);
    end;
  finally
    FreeAndNil(FrmManCargaMotagem);
  end;
  cxgrdItens.SetFocus;
end;

procedure TfrmManCarga.btnVisualizarItemClick(Sender: TObject);
var
  ParametroPedido: TParametro;
begin
  inherited;
  try
    ParametroPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'V', ParametroPedido);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;
end;

procedure TfrmManCarga.btnVisualizarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'V';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.CarregarDadosTransportador;
var
  vTransportador: TTransportador;
begin
  if not (DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger > 0) then
    Exit;

  vTransportador := UClassTransportador.RetornarDadosTransportador(
    DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger);
  edtFor_Nome_RazaoSocial.Text := vTransportador.TranspRSocialNome;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTransportador.TranspId = 0) then
    begin
      DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador informado não existe.');
    end;

    if (vTransportador.TranspStatus = 'I') then
    begin
      DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManCarga.CarregarDadosVeiculo;
var
  vVeiculo: TVeiculo;
begin
  if not (DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger > 0) then
    Exit;

  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger);
  edtDescricaoVeiculo.Text := vVeiculo.VeiDescricao;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vVeiculo.VeiId = 0) then
    begin
      DMCarga.fdqryTB_CARGACARG_VEICULO.Clear;
      dbedtCARG_VEICULO.Clear;
      dbedtCARG_VEICULO.SetFocus;
      raise Exception.Create('Veículo informado não existe.');
    end;

    if (vVeiculo.VeiStatus = 'I') then
    begin
      DMCarga.fdqryTB_CARGACARG_VEICULO.Clear;
      dbedtCARG_VEICULO.Clear;
      dbedtCARG_VEICULO.SetFocus;
      raise Exception.Create('Veículo INATIVO não pode ser informado.');
    end;

    if (DMCarga.fdqryTB_CARGACARG_PLACA.AsString = EmptyStr) then
    begin
      DMCarga.fdqryTB_CARGACARG_PLACA.AsString := vVeiculo.VeiPlaca;
      DMCarga.fdqryTB_CARGACARG_UF.AsString := vVeiculo.VeiPlacaUf;
    end;

    if (DMCarga.fdqryTB_CARGACARG_RNTRC.AsString = EmptyStr) then
      DMCarga.fdqryTB_CARGACARG_RNTRC.AsString := vVeiculo.VeiRNTRC;
  end;
end;

procedure TfrmManCarga.cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesChange(Sender: TObject);
begin
  inherited;
  vOrdemVelha := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger;
end;

procedure TfrmManCarga.cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryLISTA_CARGA_ITEM.Post;
  vPedidoAlterado := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
  vOrdemNova := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger;
  UClassCarga.ReordenarCarga(DMCarga.fdqryTB_CARGACARG_ID.AsInteger,
    vPedidoAlterado, vOrdemVelha, vOrdemNova);
  DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
end;

procedure TfrmManCarga.cxgrdbtblvwItensCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;

  if (AViewInfo.GridRecord.Values[16] > 0) then
    ACanvas.Canvas.Font.Color := $000000B9;

  btnAlterarPedido.Enabled :=
    (Permissao.pAlterar = 'S') and
    ((DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'O') or
     (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'A') or
     (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'B'));
end;

procedure TfrmManCarga.cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;

  if (AViewInfo.GridRecord.Values[cxgrdProdutosDBTableView1FC_QTDE_RESTANTE.Index] > 0) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end;
end;

procedure TfrmManCarga.dbedtCARG_TRANSPORTADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsString :=
          DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
      dbedtCARG_TRANSPORTADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.dbedtCARG_TRANSPORTADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.dbedtCARG_TRANSPORTADORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCARG_TRANSPORTADOR.Text = EmptyStr) then
    dbedtCARG_TRANSPORTADORButtonClick(Self);
end;

procedure TfrmManCarga.dbedtCARG_VEICULOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCarga.fdqryTB_CARGACARG_VEICULO.AsString :=
          DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsString;
        CarregarDadosVeiculo;
      end;
      dbedtCARG_VEICULO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.dbedtCARG_VEICULOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.dbedtCARG_VEICULOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCARG_VEICULO.Text = EmptyStr) then
    dbedtCARG_VEICULOButtonClick(Self);
end;

procedure TfrmManCarga.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;

  if (pgcCarga.ActivePage = tsPedidos) then
  begin
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click;

    if (Key = VK_F2) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click;

    if (Key = VK_F5) and (btnMontar.Enabled) then
      btnMontar.Click;

    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end
  else if (pgcCarga.ActivePage = tsProdutos) then
  begin
    if (Key = VK_F4) and (btnVisualizarProduto.Enabled) then
      btnVisualizarProduto.Click;

    if (Key = VK_F2) and (btnIncluirProduto.Enabled) then
      btnIncluirProduto.Click;

    if (Key = VK_F3) and (btnAlterarProduto.Enabled) then
      btnAlterarProduto.Click;

    if (Key = VK_F10) and (btnExcluirProduto.Enabled) then
      btnExcluirProduto.Click;
  end;
end;

procedure TfrmManCarga.FormShow(Sender: TObject);
begin
  btnFechar.Left := 0;
  inherited;
  try
    ConfigurarBrowserEmulacao;
    PrepararWebBrowser;
    ConfigurarMapa;

    UClassCarga.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCarga.pgcCargaChange(Sender: TObject);
begin
  inherited;
  if (pgcCarga.ActivePage = tsPedidos) then
    DMCarga.fdqryLISTA_CARGA_ITEM.Refresh
  else if (pgcCarga.ActivePage = tsProdutos) then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh;
end;

procedure TfrmManCarga.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CARGA',
      DMCarga.fdqryLISTA_CARGACARG_ID.AsString, DMCarga.fdtrnsCarga);
  end;
end;

function TfrmManCarga.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if not TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', dbedtPDC_ID.Text) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_ID.SetFocus;
    Result := False;
    Exit;
  end;

  if not TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA EMISSÃO', dbedtCARG_DT_EMISSAO.Text) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCARG_DT_EMISSAO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
