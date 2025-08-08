unit UMovRecepcaoPedido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao,
  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
   Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxCheckBox, Vcl.Menus,
  System.ImageList, cxContainer, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  cxButtons, UDMBase, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TFrmMovRecepcaoPedido = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1RECP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RECP_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RECP_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RECP_TOTAL_VENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RECP_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    lbl1: TLabel;
    img7: TImage;
    img4: TImage;
    lblAberto: TLabel;
    lbl2: TLabel;
    img5: TImage;
    lbl3: TLabel;
    cxgrdbclmnCadastroDBTableView1RECP_IMPRESSO: TcxGridDBColumn;
    btnAtualizaPedido: TBitBtn;
    lbl4: TLabel;
    img1: TImage;
    cxgrdbclmnCadastroDBTableView1USU_NOME_IMPRESSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RECP_DT_IMPRESSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME_DESBLOQUEIO: TcxGridDBColumn;
    btnExportarPedido: TBitBtn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_AJUSTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO_RESUMIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_FORMA_PAGTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RECP_DT_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    chkImprimir: TcxCheckBox;
    cxgrdCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    Image1: TImage;
    cxgrdCadastroDBTableView1CLI_REGIAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    img2: TImage;
    lbl7: TLabel;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_TELEFONE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CELULAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn;
    N1: TMenuItem;
    ConferirTablet1: TMenuItem;
    img3: TImage;
    lbl5: TLabel;
    btnConfiguracao: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnAtualizaPedidoClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExportarPedidoClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1RECP_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure ConferirTablet1Click(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoTablet();
    procedure ValidarCampos();
    procedure RecalcularPedidoVenda();
  public
    { Public declarations }
  end;

var
  FrmMovRecepcaoPedido: TFrmMovRecepcaoPedido;

implementation

{$R *.dfm}

uses UDMRecepcaoPedido, UClassRecepcaoPedido, UManRecepcaoPedido,
  UFtrRecepcaoPedido, UClassGlobal, UClassRegistroUtilizado,
  UManRecepcaoPedidoExportar, UManConferePedidoTablet, UManLiberacaoSenha, UManRecepcaoPedidoConfig;

procedure TFrmMovRecepcaoPedido.AbrirFormularioManutencao;
begin
  if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I')  then
  begin
  // Verificar se PDV esta sendo usado
  if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'RECEPCAO PEDIDO', DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsString)) then
  begin
    MessageDlg(vMensagem, mtWarning, [mbOK], 0);
    Exit;
  end
  else
    UClassRegistroUtilizado.IncluirRegistroUtilizado('RECEPCAO PEDIDO', DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsString, vAcaoManutencao);
  end;
  try
    if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;
    try
      ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
      ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger;
      FrmManRecepcaoPedido := TFrmManRecepcaoPedido.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManRecepcaoPedido.ShowModal;
    finally
      FrmManRecepcaoPedido.Release;
    end;
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
    cxgrdCadastro.SetFocus;
  finally
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('RECEPCAO PEDIDO', DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsString);
  end;
end;

procedure TFrmMovRecepcaoPedido.AbrirFormularioManutencaoTablet;
begin
  try
    ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
    ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger;
    FrmManConferePedidoTablet := TFrmManConferePedidoTablet.Create(Self, 'A', ParametroAbertura);
    FrmManConferePedidoTablet.ShowModal;
  finally
    FrmManConferePedidoTablet.Release;
  end;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRecepcaoPedido.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    // Não imprimir pedido bloqueado
    if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString = 'C')then
      raise Exception.Create('Não é possível alterar pedido CANCELADO.');

    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecepcaoPedido.btnAtualizaPedidoClick(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... ATUALIZANDO PEDIDOS RECEBIDOS...', 0);
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
  finally
    FreeAndNil(vHint);
  end;
  {try
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... ATUALIZANDO LOCALIZAÇÃO GEOGRÁFICA DOS PEDIDOS...', 0);

    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.DisableControls;
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.First;

    while not (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Eof) do
    begin
      UClassRecepcaoPedido.AtualizarLocalizacaoPedido(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                                      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger,
                                                      DMRecepcaoPedido.fdtrnsRecepcaoPedido);

      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Next;
    end;

    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.EnableControls;
  finally
    FreeAndNil(vHint);
  end;}
  // Recalculo os descontos
  RecalcularPedidoVenda;
end;

procedure TFrmMovRecepcaoPedido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    // Não imprimir pedido bloqueado
    if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString = 'T')then
      raise Exception.Create('Não é possível cancelar pedido ATENDIDO.');
    if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString = 'P') then
      raise Exception.Create('Não é possível cancelar pedido PARCIALMENTE ATENDIDO.');

    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecepcaoPedido.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
 if (Assigned(FrmManLiberacaoSenha)) then
    Exit;

  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  try
    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
    begin
      Application.CreateForm(TfrmManRecepcaoPedidoConfig, frmManRecepcaoPedidoConfig);
      try
        frmManRecepcaoPedidoConfig.ShowModal;
      finally
        FreeAndNil(frmManRecepcaoPedidoConfig);
      end;
    end;
  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end;

  //Abrur a Query de Configuração
  UClassRecepcaoPedido.AbrirQueryRecConf;
end;

procedure TFrmMovRecepcaoPedido.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.AlterarSelecaoPedidos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecepcaoPedido.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrRecepcaoPedido.ShowModal;
end;

procedure TFrmMovRecepcaoPedido.btnImprimirClick(Sender: TObject);
var
  vPedidoBloqueado: Boolean;
  registro: TBookmark;
  vFiltro: string;
begin
  inherited;

  if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.State in [dsEdit]) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Post;

  if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO.AsString = 'R') then
  begin
    vPedidoBloqueado := False;
    try
      registro := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.GetBookmark;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.DisableControls;
      vFiltro := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filter;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filter := 'recp_selecionado = ''S''';
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filtered := True;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.First;
      vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
      try
        while not(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Eof) do
        begin
          ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
          ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger;
//          UClassRecepcaoPedido.ImprimePedidoTablet(ParametroAbertura);
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Next;
        end;
      finally
        FreeAndNil(vHint);
//        if (DMRecepcaoPedido.Print_A4.EstaAberto) then
//          DMRecepcaoPedido.Print_A4.Fechar;

        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filtered := False;
        if (vFiltro <> EmptyStr) then
        begin
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filter := vFiltro;
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filtered := True;
        end;

        if (registro <> nil) and (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.RecordCount > 0) then
        begin
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.GotoBookmark(registro);
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.FreeBookmark(registro);
        end;
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.EnableControls;
      end;
    except
      on E : Exception do
      begin
//        if (DMRecepcaoPedido.Print_A4.EstaAberto) then
//          DMRecepcaoPedido.Print_A4.Fechar;
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
      end;
    end;
  end
  else
    UClassRecepcaoPedido.ImprimePedidoFast();
end;

procedure TFrmMovRecepcaoPedido.btnIncluirClick(Sender: TObject);
begin
  inherited;
//  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoPedido.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.AlterarSelecaoPedidos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecepcaoPedido.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoPedido.ConferirTablet1Click(Sender: TObject);
begin
  inherited;
  //AbrirFormularioManutencaoTablet;
end;

procedure TFrmMovRecepcaoPedido.cxgrdCadastroDBTableView1RECP_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString = 'A') then
  begin
    ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
    ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger;
    UClassRecepcaoPedido.IniciarCadastro('A', ParametroAbertura);
    try
      UClassRecepcaoPedido.VerificarBloqueio;
      if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'B') then
      begin
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO.AsString := 'N';
        MessageDlg('Pedido Bloqueado, não é possível selecionar Pedido.', mtWarning, [mbOK], 0);
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
      end;
    finally
      UClassRecepcaoPedido.FinalizarCadastro('CON', 'A');
    end;
  end;
end;

procedure TFrmMovRecepcaoPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.State in [dsEdit]) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Post;
  DesmarcarTodosPedidos();
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassRecepcaoPedido.FecharQueryLista();
  UClassRecepcaoPedido.FecharQueryConf;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrRecepcaoPedido);
  FrmMovRecepcaoPedido.Release;
  FrmMovRecepcaoPedido := nil;
end;

procedure TFrmMovRecepcaoPedido.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_F5 then
    btnAtualizaPedido.Click;
  if Key = VK_F12 then
    btnExportarPedido.Click;
  if Key = VK_F2 then
    ConferirTablet1.Click;
end;

procedure TFrmMovRecepcaoPedido.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Recepcao_Pedido';
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  inherited;
  Self.Height := 660;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrRecepcaoPedido, FrmFtrRecepcaoPedido);
  //Abrur a Query de Configuração
  UClassRecepcaoPedido.FecharQueryRecConf;
  UClassRecepcaoPedido.AbrirQueryRecConf;
  // Configuracao
  UClassRecepcaoPedido.FecharQueryConf;
  UClassRecepcaoPedido.AbrirQueryConf();
  // Abrir a Query que apresenta os dados no GRID
  UClassRecepcaoPedido.FecharQueryLista;
  UClassRecepcaoPedido.AbrirQueryLista();
  // Recalculo os descontos
  RecalcularPedidoVenda;
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovRecepcaoPedido.RecalcularPedidoVenda;
var
  vAberturaRec: TParametro;
  vHint: THintWindow;
  i: Double;
  vDesconto: Currency;
begin
  UClassRecepcaoPedido.ReajustaDescontoAcrescimo;
  i := 0;
  vDesconto := 0;

  if (DMRecepcaoPedido.fdqryReajuste_Desconto.RecordCount > 0) then
  begin
    DMRecepcaoPedido.fdqryReajuste_Desconto.Last;
    DMRecepcaoPedido.fdqryReajuste_Desconto.First;
    while not(DMRecepcaoPedido.fdqryReajuste_Desconto.Eof) do
    begin
      i := i +1;
      vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE. ATUALIZANDO PEDIDOS DA RECEPÇÃO...' + ' ' +
                                                 FormatFloat('####0', i) + ' DE ' +
                                                 FormatFloat('####0', DMRecepcaoPedido.fdqryReajuste_Desconto.RecordCount), 0);

      vAberturaRec.pInteger01 := DMRecepcaoPedido.fdqryReajuste_DescontoRECP_VENDEDOR.AsInteger;
      vAberturaRec.pInteger02 := DMRecepcaoPedido.fdqryReajuste_DescontoRECP_ID.AsInteger;

      UClassRecepcaoPedido.IniciarCadastro('A', vAberturaRec);
      UClassRecepcaoPedido.FinalizarCadastro('CON', 'A');

      FreeAndNil(vHint);
      DMRecepcaoPedido.fdqryReajuste_Desconto.next;
    end;
  end;
  DMRecepcaoPedido.fdqryReajuste_Desconto.Close;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
end;

procedure TFrmMovRecepcaoPedido.ValidarCampos;

begin
  {Método para validação dos campos da recepção dos pedidos.}
end;

procedure TFrmMovRecepcaoPedido.btnExportarPedidoClick(Sender: TObject);
var
  idRecepcao : Integer;
  vPedidoExportados: Boolean;
  registro: Integer;
  vBloqueado: Boolean;
  vFiltro: String;
begin
  inherited;
  vBloqueado := False;
  vPedidoExportados := False;
  if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.State in [dsEdit]) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Post;
  try
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.DisableControls;
    vFiltro :=  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filter;
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filter := 'recp_selecionado = ''S''';
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filtered := True;
    try
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.First;
      while not(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Eof) do
      begin
        ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
        ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger;
        vHint := TGlobal.GetInstance.MensagemAviso('EXPORTANDO PEDIDO Nº: ' + DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsString, 0);
        try
          UClassRecepcaoPedido.AtualizarLocalizacaoPedido(ParametroAbertura.pInteger02, ParametroAbertura.pInteger01, DMRecepcaoPedido.fdtrnsRecepcaoPedido);

          UClassRecepcaoPedido.IniciarCadastro('A', ParametroAbertura);
          try
            UClassRecepcaoPedido.VerificarBloqueio;
            if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'B') then
              vBloqueado := True
            else
              vBloqueado := False;
          finally
            UClassRecepcaoPedido.FinalizarCadastro('CON', 'A');
          end;

          if not((vBloqueado) and
                ((DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString = 'A') or
                 (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString = 'S')))
          then
            UClassRecepcaoPedido.ExportarecepcaoMestre(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                                       DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger,
                                                       DMRecepcaoPedido.fdtrnsRecepcaoPedido,
                                                       DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString);

//          if not(vBloqueado) and (chkImprimir.Checked = True) then
//          begin
//            //Se for impressão do RdPrint
//            if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO.AsString = 'R') then
//              UClassRecepcaoPedido.ImprimePedidoTablet(ParametroAbertura);
//          end;
        finally
          FreeAndNil(vHint);
        end;
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Next;
      end;

      //Se for impressão no Fast Report
      if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO.AsString = 'F') then
      begin
        if (chkImprimir.Checked = True) then
          UClassRecepcaoPedido.ImprimePedidoFast();
      end;

    finally
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filtered := False;
      if (vFiltro <> EmptyStr) then
        begin
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filter := vFiltro;
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Filtered := True;
        end;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.EnableControls;
//      if (DMRecepcaoPedido.Print_A4.EstaAberto) then
//        DMRecepcaoPedido.Print_A4.Fechar;
    end;
    if (vPedidoExportados) then
      MessageDlg('Pedidos exportados com Sucesso!',  mtInformation, [mbOK], 0);

    UClassRecepcaoPedido.AbrirQueryLista();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

end.
