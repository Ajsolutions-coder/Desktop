unit UManCargaMontagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxCheckBox, cxTextEdit, cxCurrencyEdit, cxDBEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxButtons;

type
  TFrmManCargaMotagem = class(TFrmManPadrao)
    GroupBox1: TGroupBox;
    pnl1: TPanel;
    grpPerido: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpVendedor: TGroupBox;
    edtVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpRegiao: TGroupBox;
    edtRegiao: TJvComboEdit;
    edtNomeRegiao: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    btnFiltrar: TBitBtn;
    grpProdutos: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbtblvwItensPEV_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_ID: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensREG_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensCID_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensEST_SIGLA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbtblvwItensVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VOLUME: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl15: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit;
    dbedtFC_QTDE_PEDIDOS: TcxDBCurrencyEdit;
    dbedtFC_VOLUMES: TcxDBCurrencyEdit;
    dbedtFC_PESO_BRUTO: TcxDBCurrencyEdit;
    dbedtFC_PESO_LIQUIDO: TcxDBCurrencyEdit;
    dbedtFC_METRAGEM: TcxDBCurrencyEdit;
    pmPedidos: TPopupMenu;
    SelecionarTodos1: TMenuItem;
    DesmarcarTodos1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxgrdItensLevel1: TcxGridLevel;
    cxgrdItensDBTableView1: TcxGridDBTableView;
    cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1ESTOQUE_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_EMPRESA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_FRETE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_GRADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESCONTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_ACRESCIMO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_FRETE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_COMISSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_UNITARIO_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_TOTAL_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SELECIONADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESC_RATEADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_ACRESC_RATEADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_METRAGEM: TcxGridDBColumn;
    cxgrdbtblvwItensPRODUTO_NEGATIVO: TcxGridDBColumn;
    cxgrdbtblvwItensNOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_AJUSTE: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_ENDERECO: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_BAIRRO: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_REGIAO: TcxGridDBColumn;
    cxgrdbtblvwItensFPG_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdbtblvwItensTRANSP_RSOCIAL_NOME: TcxGridDBColumn;
    SalvarGrade1: TMenuItem;
    ResetarGrade1: TMenuItem;
    gridItensDBTableView1PEV_STATUS: TcxGridDBColumn;
    btnAlterarPedido: TcxButton;
    btnExcluirItem: TcxButton;
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdbclmnItensPEV_CARGA_ORDEMPropertiesChange(Sender: TObject);
    procedure cxgrdbclmnItensPEV_CARGA_ORDEMPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure SelecionarTodos1Click(Sender: TObject);
    procedure DesmarcarTodos1Click(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtRegiaoExit(Sender: TObject);
    procedure edtRegiaoButtonClick(Sender: TObject);
    procedure edtVendedorExit(Sender: TObject);
    procedure edtVendedorButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdItensDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbtblvwItensCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure btnAlterarPedidoClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure ResetarGrade1Click(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosRegiao();
    procedure CarregarDadosVendedor();

    var
      vRegiao, vCidade, vVendedor: Integer;
      vDataInicial, vDataFinal: TDate;
      vOrdemVelha, vOrdemNova, vPedidoAlterado: Integer;
      vHint: THintWindow;

  public
    { Public declarations }
  end;

var
  FrmManCargaMotagem: TFrmManCargaMotagem;

implementation

{$R *.dfm}

uses UClassCarga, UDMCarga, UClassGlobal, UDMCidade, UClassRegiao, UntPesquisar,
  UDMRegiao, UClassVendedor, UDMVendedor;

procedure TFrmManCargaMotagem.btnAlterarPedidoClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AbrirItemPedido('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AlterarSelecaoPedidos('N');
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.IncluirPedidosCarga(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AbrirItemPedido('E');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassCarga.AbrirQuerySelecionarPedidos(vRegiao, vVendedor, vCidade, vDataInicial, vDataFinal);
//    DMCarga.fdqrySELECIONAR_PEDIDOS.Refresh;
    UClassCarga.AlterarSelecaoPedidos('N');
    UClassCarga.AbrirQuerySelecionarItensPedidos(vRegiao, vVendedor, vCidade, vDataInicial, vDataFinal);
    btnConfirmar.Enabled := (DMCarga.fdqrySELECIONAR_PEDIDOS.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  if not(edtRegiao.Text <> EmptyStr) Then
  begin
    edtNomeRegiao.Clear;
    Exit;
  end;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(edtRegiao.Text));
  try
    edtRegiao.Text := IntToStr(vRegiao.RegId);
    edtNomeRegiao.Text     := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TFrmManCargaMotagem.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtVendedor.Text));
  try
    edtVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmManCargaMotagem.cxgrdbclmnItensPEV_CARGA_ORDEMPropertiesChange(
  Sender: TObject);
begin
  inherited;
  vOrdemVelha := DMCarga.fdqrySELECIONAR_PEDIDOSPEV_CARGA_ORDEM.AsInteger;
end;

procedure TFrmManCargaMotagem.cxgrdbclmnItensPEV_CARGA_ORDEMPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.Post;
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.Edit;
  if (DMCarga.fdqrySELECIONAR_PEDIDOSPEV_CARGA_ORDEM.AsInteger > 0) then
  begin
    DMCarga.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString := 'S';
    DMCarga.fdqrySELECIONAR_PEDIDOSPEV_CARGA.asinteger := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
  end
  else
  begin
    DMCarga.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString := 'N';
    DMCarga.fdqrySELECIONAR_PEDIDOSPEV_CARGA.Clear;
  end;
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.Post;
  vPedidoAlterado := DMCarga.fdqrySELECIONAR_PEDIDOSPEV_ID.AsInteger;
  vOrdemNova := DMCarga.fdqrySELECIONAR_PEDIDOSPEV_CARGA_ORDEM.AsInteger;
  UClassCarga.ReordenarCarga(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, vPedidoAlterado, vOrdemVelha, vOrdemNova);
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.Refresh;
end;

procedure TFrmManCargaMotagem.cxgrdbtblvwItensCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwItensPRODUTO_NEGATIVO.Index] > 0) then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TFrmManCargaMotagem.cxgrdItensDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdItensDBTableView1PEVI_QTDE_ESTOQUE.Index] > AViewInfo.GridRecord.Values[cxgrdItensDBTableView1ESTOQUE_NF.Index]) then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManCargaMotagem.DesmarcarTodos1Click(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AlterarSelecaoPedidos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.edtRegiaoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMRegiao.fdqryPESQUISA_REGIAO, 740, 500);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Região';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtRegiao.Text := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsString;
      CarregarDadosRegiao;
      edtRegiao.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    DMRegiao.fdqryPESQUISA_REGIAO.Close;
  end;
end;

procedure TFrmManCargaMotagem.edtRegiaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.edtVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      edtVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.edtVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaMotagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := True;
  UClassCarga.FecharQuerySelecionarPedidos;
  UClassCarga.FecharQuerySelecionarItensPedidos;
  DMCidade.fdqryLISTA_CIDADE.Close;
end;

procedure TFrmManCargaMotagem.FormShow(Sender: TObject);
begin
  inherited;
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  btnConfirmar.Enabled := False;
  cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := True;
  DMCidade.fdqryLISTA_CIDADE.Open();
  edtRegiao.SetFocus;
end;

procedure TFrmManCargaMotagem.PreencherFiltros;
begin
  vRegiao := 0;
  vCidade := 0;
  vVendedor := 0;
  vDataInicial := 0;
  vDataFinal := 0;

  if (edtRegiao.Text <> EmptyStr) then
    vRegiao := StrToIntDef(edtRegiao.Text, 0);

  if (edtVendedor.Text <> EmptyStr) then
    vVendedor := StrToIntDef(edtVendedor.Text, 0);

  if (cbbCidade.Text <> EmptyStr) then
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;

  if (edtDataInicial.Date > 0) then
    vDataInicial := edtDataInicial.Date;
  if (edtDataFinal.Date > 0) then
    vDataFinal   := edtDataFinal.Date;
end;

procedure TFrmManCargaMotagem.ResetarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManCargaMotagem.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwItens.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManCargaMotagem.SelecionarTodos1Click(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AlterarSelecaoPedidos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

