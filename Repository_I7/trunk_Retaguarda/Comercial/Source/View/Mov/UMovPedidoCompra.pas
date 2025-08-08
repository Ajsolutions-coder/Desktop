unit UMovPedidoCompra;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, Data.DB,
  Vcl.StdCtrls, cxGridDBTableView, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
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
  TFrmMovPedidoCompra = class(TFrmMovPadrao)
    lbl1: TLabel;
    lblAberto: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    lbl5: TLabel;
    img2: TImage;
    cxgrdbclmnCadastroDBTableView1PDC_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    ilPedido: TImageList;
    btnEnviar: TBitBtn;
    btnConfiguracao: TBitBtn;
    btnReceber: TBitBtn;
    cxgrdbclmnCadastroDBTableView1PDC_DT_ENVIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_DT_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_RECEBIDO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure btnEnviarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioEnviarPedido();
  public
    { Public declarations }
  end;

var
  FrmMovPedidoCompra: TFrmMovPedidoCompra;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UFtrPedidoCompra, UManPedidoCompra, UClassPedidoCompra,
  UClassRegistroUtilizado, UManPedidoCompraEnviar, UClassGlobal, UManPedidoCompraConfig, UManRelPedidoCompra;

procedure TFrmMovPedidoCompra.AbrirFormularioEnviarPedido;
begin
  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
    FrmManPedidoCompraEnviar := TFrmManPedidoCompraEnviar.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoCompraEnviar.ShowModal;
  finally
    FrmManPedidoCompraEnviar.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
  end;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovPedidoCompra.AbrirFormularioManutencao;
begin
  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') or (vAcaoManutencao = 'R') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
    FrmManPedidoCompra := TFrmManPedidoCompra.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoCompra.ShowModal;
  finally
    FrmManPedidoCompra.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
  end;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovPedidoCompra.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'P') then
      raise Exception.Create('Não é possível Alterar Pedido com Status PARCIALMENTE RECEBIDO.');
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
      raise Exception.Create('Não é possível Alterar Pedido com Status RECEBIDO.');
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Pedido com Status CANCELADO.');

    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'E') then
      if (MessageDlg('Pedido já foi enviado, se escolher alterá-lo seu status retornará para DIGITADO. ' + sLineBreak + 'Deseja Continuar?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Exit;

    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoCompra.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPedidoCompraConfig, FrmManPedidoCompraConfig);
  try
    FrmManPedidoCompraConfig.ShowModal;
  finally
    FreeAndNil(FrmManPedidoCompraConfig);
  end;
end;

procedure TFrmMovPedidoCompra.btnEnviarClick(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.AbrirQueryConf;
  try
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.RecordCount = 0) then
    begin
      if (MessageDlg('Envio do Pedido de Compra não Configurado, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        btnConfiguracao.Click;
      end;
    end;
    vAcaoManutencao := 'A';
    AbrirFormularioEnviarPedido;
  finally
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Close;
  end;
end;

procedure TFrmMovPedidoCompra.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrPedidoCompra.ShowModal;
end;

procedure TFrmMovPedidoCompra.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManRelPedidoCompra, frmManRelPedidoCompra);
  try
    frmManRelPedidoCompra.ShowModal;
  finally
    FreeAndNil(frmManRelPedidoCompra);
  end;
end;

procedure TFrmMovPedidoCompra.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_PEDIDO_COMPRA', 'pdc_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.btnReceberClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'P') then
      raise Exception.Create('Não é possível Receber Pedido com Status PARCIALMENTE RECEBIDO.');
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
      raise Exception.Create('Não é possível Receber Pedido com Status RECEBIDO.');
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Receber Pedido com Status CANCELADO.');

    if (MessageDlg('Tem certeza que desejar receber o Pedido de compra?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)  then
    begin
      vAcaoManutencao := 'R';
      AbrirFormularioManutencao;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoCompra.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnEnviar.Enabled  := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'A');
  btnAlterar.Enabled := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'A') or (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'E');
  btnAlterar.Enabled := btnAlterar.Enabled;
  btnCancelar.Enabled := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString <> 'C');

  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
    btnCancelar.Caption := 'Cancelar Recto'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;

procedure TFrmMovPedidoCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoCompra.FecharQueryLista();
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrPedidoCompra);
  FrmMovPedidoCompra.Release;
  FrmMovPedidoCompra := nil;
end;

procedure TFrmMovPedidoCompra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F7) then
    btnReceber.Click
  else
  if (Key = VK_F9) then
    btnEnviar.Click;
end;

procedure TFrmMovPedidoCompra.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Pedido_Compra';
  inherited;
  Self.Height := 600;
  Self.Width := 1076;
  // Guarda Sql Query
  SqlPadrao := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPedidoCompra, FrmFtrPedidoCompra);
  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoCompra.FecharQueryLista;
  UClassPedidoCompra.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
