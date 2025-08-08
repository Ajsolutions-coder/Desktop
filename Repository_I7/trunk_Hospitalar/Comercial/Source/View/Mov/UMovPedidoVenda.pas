unit UMovPedidoVenda;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, Winapi.Windows,
  Data.DB, Vcl.StdCtrls, cxGridCustomTableView, cxGridDBTableView,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, System.ImageList,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons;

type
  TFrmMovPedidoVenda = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    lbl1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    btnFaturar: TBitBtn;
    cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    img1: TImage;
    lbl3: TLabel;
    btnConfiguracao: TBitBtn;
    cxgrdCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_QTDE_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CARGA: TcxGridDBColumn;
    img2: TImage;
    lbl7: TLabel;
    lbl4: TLabel;
    Image1: TImage;
    cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    N1: TMenuItem;
    DuplicarPedido1: TMenuItem;
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirGridClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure DuplicarPedido1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioFaturamento();
  public
    { Public declarations }
  end;

var
  FrmMovPedidoVenda: TFrmMovPedidoVenda;

implementation

{$R *.dfm}


uses UDMPedidoVenda, UManPedidoVenda, UFtrPedidoVenda, UClassPedidoVenda,
  UManPedidoVendaFat, UClassGlobal, UManPedidoVendaImprimir,
  UClassNotaFiscalEmitida, UClassBoleto, UClassRegistroUtilizado, UDMBase,
  UManPedidoVendaConfig;

{ TFrmMovPedidoVenda }

procedure TFrmMovPedidoVenda.AbrirFormularioFaturamento;
var
  vStatusNF: string;
begin
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    // Verificar se pode cancelar faturamento
    if (vAcaoManutencao = 'C') then
    begin
      // Não pode se existir boleto não cancelado vinculado a essa venda
      if (UClassBoleto.VerificarExistenciaBoletos('VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda)) then
        raise Exception.Create('Venda possui vinculo com Boletos, é necessário cancelar primeiramente os boletos.');

      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) then
      begin
        vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
        if (vStatusNF <> 'D') and (vStatusNF <> 'G') then
          if (MessageDlg(TGlobal.GetInstance.TraduzirErro('Pedido possui vinculo com Nota Fiscal, tem certeza que deseja cancelar?', nil), mtInformation, mbYesNo, 0) = mrNo) then
            Exit;
      end;
    end;
    try
      if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
      begin
        if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString)) then
        begin
          MessageDlg(vMensagem, mtWarning, [mbOK], 0);
          Exit;
        end
        else
          UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString, vAcaoManutencao);
      end;

      ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;
      FrmManPedidoVendaFat := TFrmManPedidoVendaFat.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManPedidoVendaFat.ShowModal;
    finally
      FrmManPedidoVendaFat.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.AbrirFormularioManutencao;
begin
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;
    ParametroAbertura.pString01 := 'PED.VENDA';
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
  end;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovPedidoVenda.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Venda já Cancelada.');
    AbrirFormularioManutencao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
    AbrirFormularioFaturamento
  else
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O')  then
    AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPedidoVendaConfig, FrmManPedidoVendaConfig);
  try
    FrmManPedidoVendaConfig.ShowModal;
  finally
    FreeAndNil(FrmManPedidoVendaConfig);
  end;
end;

procedure TFrmMovPedidoVenda.btnExcluirClick(Sender: TObject);
begin
  inherited;
 // AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.btnFaturarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'F';
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
      raise Exception.Create('Não é possível Faturar Pedido de venda já faturada.');
    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
      raise Exception.Create('Não é possível Faturar Pedido de venda com valor zerado - VERIFIQUE!.');
    AbrirFormularioFaturamento;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrPedidoVenda.ShowModal;
end;

procedure TFrmMovPedidoVenda.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManPedidoVendaImprimir, FrmManPedidoVendaImprimir);
    FrmManPedidoVendaImprimir.ShowModal;
  finally
    FreeAndNil(FrmManPedidoVendaImprimir);
  end;
end;

procedure TFrmMovPedidoVenda.btnImprimirGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter.ShowCustomizeDlg;
  dxComponentPrinter.Preview();
end;

procedure TFrmMovPedidoVenda.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_PEDIDO_VENDA', 'pev_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnFaturar.Enabled :=  (Permissao.pAlterar = 'S') and ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'G'));
  btnAlterar.Enabled :=  (Permissao.pAlterar = 'S') and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'B');
  btnCancelar.Enabled := (Permissao.pCancelar = 'S') and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'C') and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'G');

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
    btnCancelar.Caption := 'Cancelar Fatura'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;

procedure TFrmMovPedidoVenda.DuplicarPedido1Click(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
  try
    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0)then
      exit;
    if (MessageDlg('Tem certeza que deseja duplicar o pedido: ' + sLineBreak + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    vIdNovo := UClassPedidoVenda.DuplicarPedidoVenda(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

    // Abrir Produto
    ParametroAbertura.pInteger01 := vIdNovo;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO VENDA', IntToStr(vIDNovo), 'A');
    try
      FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'A', ParametroAbertura);
      FrmManPedidoVenda.ShowModal;
    finally
      FrmManPedidoVenda.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Locate('pev_id', vIdNovo);
//    MessageDlg('Produto duplicado com sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharQueryLista();
  UClassPedidoVenda.FecharQueryConf;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrPedidoVenda);
  FrmMovPedidoVenda.Release;
  FrmMovPedidoVenda := nil;
end;

procedure TFrmMovPedidoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) and (btnFaturar.Enabled) then
  begin
    btnFaturar.Click;
  end;
end;

procedure TFrmMovPedidoVenda.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Pedido_Venda';
  inherited;
  Self.Height := 650;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPedidoVenda, FrmFtrPedidoVenda);
  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoVenda.FecharQueryLista;
  UClassPedidoVenda.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
