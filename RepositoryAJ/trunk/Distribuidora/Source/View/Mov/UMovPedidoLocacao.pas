unit UMovPedidoLocacao;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, Winapi.Windows,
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
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons, Vcl.ComCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, UClassGlobal,
  UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCheckBox,
  Vcl.PlatformDefaultStyleActnCtrls, System.Actions, Vcl.ActnList, dxSkinWXI,
  dxUIAClasses;

type
  TFrmMovPedidoLocacao = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    cxgrdCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_QTDE_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    DuplicarPedido1: TMenuItem;
    N1: TMenuItem;
    statPrincipal: TStatusBar;
    tmrAtualizar: TTimer;
    actnmngrLegenda: TActionManager;
    actAberto: TAction;
    actFaturado: TAction;
    actCancelado: TAction;
    actEmCarga: TAction;
    actOrcamento: TAction;
    actBloqueado: TAction;
    btnDuplicar: TcxButton;
    btnFaturar: TcxButton;
    mntmEnviarLocaopeloWhatssApp1: TMenuItem;
    actEntregue: TAction;
    mntmRetornoMaterialLocado1: TMenuItem;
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
    procedure btnDuplicarPedidoClick(Sender: TObject);
    procedure DuplicarPedido1Click(Sender: TObject);
    procedure ImprimirEtiquetas1Click(Sender: TObject);
    procedure tmrAtualizarTimer(Sender: TObject);
    procedure btnLimparFiltroClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnNFeClick(Sender: TObject);
    procedure mniAlterarpedidoparaConsignado1Click(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure mntmImpressoporEmail1Click(Sender: TObject);
    procedure actAbertoExecute(Sender: TObject);
    procedure actFaturadoExecute(Sender: TObject);
    procedure actCanceladoExecute(Sender: TObject);
    procedure actEmCargaExecute(Sender: TObject);
    procedure actOrcamentoExecute(Sender: TObject);
    procedure actBloqueadoExecute(Sender: TObject);
    procedure btnDuplicarClick(Sender: TObject);
    procedure mntmEnviarLocaopeloWhatssApp1Click(Sender: TObject);
    procedure actLocadoExecute(Sender: TObject);
    procedure actEntregueExecute(Sender: TObject);
    procedure mntmRetornoMaterialLocado1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioFaturamento();
    procedure ZerarTempo();
    procedure AbrirFormularioNota();
  public
    { Public declarations }
  end;

var
  FrmMovPedidoLocacao: TFrmMovPedidoLocacao;
  vTimePreparacao: TDateTime;
  vPermissao: TPermissao;

implementation

{$R *.dfm}


uses UDMPedidoVenda, UClassPedidoVenda,
  UManPedidoLocacaoFat, UManPedidoVendaImprimir,
  UClassNotaFiscalEmitida, UClassBoleto, UClassRegistroUtilizado, UDMBase,
  UManPedidoVendaConfig, URelPedidoVendaEtiquetas, UManImpressaoEtiquetaPedidoVenda, UManLiberacaoSenha, UManPedidoVendaImprimirOS, UManNotaFiscalEmitida, UClassCliente, UManPedidoLocacao,
  UFtrPedidoLocacao;

{ TFrmMovPedidoLocacao }

procedure TFrmMovPedidoLocacao.AbrirFormularioFaturamento;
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
      FrmManPedidoLocacaoFat := TFrmManPedidoLocacaoFat.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManPedidoLocacaoFat.ShowModal;
    finally
      FrmManPedidoLocacaoFat.Release;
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

procedure TFrmMovPedidoLocacao.AbrirFormularioManutencao;
begin
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  tmrAtualizar.Enabled := False;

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
    ParametroAbertura.pString01 := 'N';
    FrmManPedidoLocacao := TFrmManPedidoLocacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoLocacao.ShowModal;
  finally
    FrmManPedidoLocacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
  end;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  cxgrdCadastro.SetFocus;
  tmrAtualizar.Enabled := True;
end;

procedure TFrmMovPedidoLocacao.AbrirFormularioNota;
begin
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
end;

procedure TFrmMovPedidoLocacao.actAbertoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.actBloqueadoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.actCanceladoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.actEmCargaExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.actEntregueExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.actFaturadoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.actLocadoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.actOrcamentoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoLocacao.btnAlterarClick(Sender: TObject);
var
  vStatusPedido: string;
begin
  inherited;

  vStatusPedido := UClassPedidoVenda.RetornarStatusPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

  try
    if (vStatusPedido = 'C') then
    begin
      MessageDlg('Não é possível Alterar Venda Cancelado.', mtWarning, [mbOK], 0);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
      Exit;
    end;

    if (vStatusPedido = 'F') then
    begin
      MessageDlg('Não é possível Alterar Pedido de venda faturado.', mtWarning, [mbOK], 0);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
      Exit;
    end;

    if ((vStatusPedido = 'G') and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_DT_FATURAMENTO.AsDateTime > 0)) then
    begin
      MessageDlg('Não é possível Alterar Pedido de venda faturado.', mtWarning, [mbOK], 0);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
      Exit;
    end;

    AbrirFormularioManutencao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoLocacao.btnCancelarClick(Sender: TObject);
var
  vStatusPedido: string;
begin
  inherited;

  vStatusPedido := UClassPedidoVenda.RetornarStatusPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

  if (vStatusPedido = 'F') then
    AbrirFormularioFaturamento
  else
  if (vStatusPedido = 'A') or (vStatusPedido = 'O')  then
    AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoLocacao.btnConfiguraClick(Sender: TObject);
begin
  if (Assigned(FrmManLiberacaoSenha)) then
    Exit;

  tmrAtualizar.Enabled := False;

  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  try
    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
    begin
      Application.CreateForm(TFrmManPedidoVendaConfig, FrmManPedidoVendaConfig);
      try
        FrmManPedidoVendaConfig.ShowModal;
      finally
        FreeAndNil(FrmManPedidoVendaConfig);
      end;
    end;
  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end;

  //Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  //btnImprimir.Visible := False;

  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    tmrAtualizar.Enabled := True;
    statPrincipal.Visible := True;
    ZerarTempo;
  end;

  UClassPedidoVenda.FecharQueryLista;
  UClassPedidoVenda.AbrirQueryLista('N', 1);
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovPedidoLocacao.btnDuplicarPedidoClick(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
end;

procedure TFrmMovPedidoLocacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
 // AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoLocacao.btnFaturarClick(Sender: TObject);
var
  vStatusPedido: string;
begin
  inherited;

  vStatusPedido := UClassPedidoVenda.RetornarStatusPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

  vAcaoManutencao := 'F';
  try
    if (vStatusPedido = 'F') then
    begin
      MessageDlg('Não é possível Faturar Pedido de venda já faturado.', mtWarning, [mbOK], 0);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
      Exit;
    end;

    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
    begin
      MessageDlg('Não é possível Faturar Pedido de venda com valor zerado - VERIFIQUE!.', mtWarning, [mbOK], 0);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
      Exit;
    end;

    AbrirFormularioFaturamento;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoLocacao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  tmrAtualizar.Enabled := False;
  FrmFtrPedidoLocacao.ShowModal;
end;

procedure TFrmMovPedidoLocacao.btnDuplicarClick(Sender: TObject);
begin
  inherited;
  DuplicarPedido1Click(Sender);
end;

procedure TFrmMovPedidoLocacao.btnImprimirClick(Sender: TObject);
begin
  if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString)) then
  begin
    MessageDlg(vMensagem, mtWarning, [mbOK], 0);
    Exit;
  end;

  inherited;

  AbrirImpressao(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);
//  try
//    Application.CreateForm(TFrmManPedidoVendaImprimir, FrmManPedidoVendaImprimir);
//    FrmManPedidoVendaImprimir.ShowModal;
//  finally
//    FreeAndNil(FrmManPedidoVendaImprimir);
//  end;
end;

procedure TFrmMovPedidoLocacao.btnImprimirGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter.ShowCustomizeDlg;
  dxComponentPrinter.Preview();
end;

procedure TFrmMovPedidoLocacao.btnIncluirClick(Sender: TObject);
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

procedure TFrmMovPedidoLocacao.btnLimparFiltroClick(Sender: TObject);
begin
  inherited;
  // Abrir a Query que apresenta os dados no GRID
//  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger > 0) then
//    tmrAtualizar.Enabled := True;

  UClassPedidoVenda.FecharQueryLista;
  UClassPedidoVenda.AbrirQueryLista('N', 1);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovPedidoLocacao.btnNFeClick(Sender: TObject);
var
  vStatusPedido: string;
begin
  inherited;

  vStatusPedido := UClassPedidoVenda.RetornarStatusPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

  try
    if not(UClassPedidoVenda.VerificaSeExisteNotaFiscal(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger) > 0) then
    begin
      try
        if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
        begin
          MessageDlg('Não é possível Faturar Pedido de venda com valor zerado - VERIFIQUE!.', mtWarning, [mbOK], 0);
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
          Exit;
        end;

        ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;
        FrmManPedidoLocacaoFat := TFrmManPedidoLocacaoFat.Create(Self, 'N', ParametroAbertura);
        UClassPedidoVenda.IniciarCadastro('N', ParametroAbertura);
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsInteger := 100;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime := getNow;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString := 'D';
          FrmManPedidoLocacaoFat.btnCalcularNF.Click;
        UClassPedidoVenda.FinalizarCadastro('CON', 'N');
      finally
        FrmManPedidoLocacaoFat.Release;
        UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
      end;
    end
    else
      AbrirFormularioNota;

    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
    cxgrdCadastro.SetFocus;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoLocacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoLocacao.cxgrdCadastroDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
//  if ((AViewInfo.GridRecord.Values[cxgrdbclmnCadastroDBTableView1PEV_STATUS.Index] = 'F') and
//     not(AViewInfo.GridRecord.Values[cxgrdbclmnPEV_RECEBIMENTO.Index] > 0))
//  then
//  begin
//    ACanvas.Canvas.Font.Color := $000000B9;
//  end;
end;

procedure TFrmMovPedidoLocacao.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  vPermissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);

  btnAlterar.Enabled :=  (vPermissao.pAlterar = 'S') and ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') or
                                                         (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or
                                                         (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'B') or
                                                         (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_DT_FATURAMENTO.AsDateTime = 0));

  btnCancelar.Enabled := (vPermissao.pCancelar = 'S') and ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'C') and
                                                          (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'G'));

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
    btnCancelar.Caption := 'Cancelar Fatura'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;

procedure TFrmMovPedidoLocacao.DuplicarPedido1Click(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
  try
    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0)then
      exit;
    if (MessageDlg('Tem certeza que deseja duplicar a Locação: ' + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    vIdNovo := UClassPedidoVenda.DuplicarPedidoVenda(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

    // Abrir Produto
    ParametroAbertura.pInteger01 := vIdNovo;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO VENDA', IntToStr(vIDNovo), 'A');
    try
      FrmManPedidoLocacao := TFrmManPedidoLocacao.Create(Self, 'A', ParametroAbertura);
      FrmManPedidoLocacao.ShowModal;
    finally
      FrmManPedidoLocacao.Release;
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

procedure TFrmMovPedidoLocacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  tmrAtualizar.Enabled := False;
  UClassPedidoVenda.FecharQueryLista();
  UClassPedidoVenda.FecharQueryConf;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text := SqlPadrao;
end;

procedure TFrmMovPedidoLocacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Abrir a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  if (Key = VK_F8) then   //and (btnImprimir.Enabled) then
  begin
      btnImprimir.Click;
    Key := 0;       // limpa o que vem acumulado.
  end;

//  if (Key = VK_F7) and (btnWhatsApp.Enabled) then
//  begin
//    btnWhatsApp.Click;
//    Key := 0;       // limpa o que vem acumulado.
//  end;

  if ((Shift = [ssCtrl]) and (Key = Ord('D'))) then
  begin
   DuplicarPedido1Click(Sender);
   Key := 0;       // limpa o que vem acumulado.
  end;

  inherited;
end;

procedure TFrmMovPedidoLocacao.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Pedido_Venda';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPedidoLocacao, FrmFtrPedidoLocacao);
  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoVenda.FecharQueryLista;
  UClassPedidoVenda.AbrirQueryLista('N', 1);
  cxgrdcadastro.SetFocus;

  // Carregar Configuação do ini
  UClassPedidoVenda.CarregarConfiguracaoIni;

  vPermissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);

  //Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  tmrAtualizar.Enabled := False;

  btnFiltrar.Enabled := True;
end;

procedure TFrmMovPedidoLocacao.ImprimirEtiquetas1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManImpressaoEtiquetaPedidoVenda, frmManImpressaoEtiquetaPedidoVenda);
  try
    frmManImpressaoEtiquetaPedidoVenda.ShowModal;
  finally
    frmManImpressaoEtiquetaPedidoVenda.Release;
  end;
end;

procedure TFrmMovPedidoLocacao.mniAlterarpedidoparaConsignado1Click(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja alterar o Pedido de Venda para Consignado?', mtConfirmation, mbYesNo, 0) = mrNo) then
    Exit;

  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;

    UClassPedidoVenda.IniciarCadastro('A', ParametroAbertura);

      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CONSIGNADO.AsString := 'S';

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'O';

    UClassPedidoVenda.FinalizarCadastro('CON', 'A');

    MessageDlg('Pedido de Venda alterado com sucesso.', mtWarning, [mbOK], 0);
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  end;
end;

procedure TFrmMovPedidoLocacao.mntmEnviarLocaopeloWhatssApp1Click(
  Sender: TObject);
var
  vCliente: TCliente;
begin
  inherited;
  try
    vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
    if vCliente.CliCelular <> '' then
       EnviarWhastsAppImpressao(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, vCliente.CliCelular)
     else
       ShowMessage('Cliente sem celular cadastrado.');
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmMovPedidoLocacao.mntmImpressoporEmail1Click(Sender: TObject);
var
  Email: String;
  vTipo: integer;
begin
  inherited;
  if not(trim(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDACLI_EMAIL.asstring) = EmptyStr) then
     email := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDACLI_EMAIL.asstring;

  EnviarEmailImpressao(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, email);
end;

procedure TFrmMovPedidoLocacao.mntmRetornoMaterialLocado1Click(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja informar o retornar do material alocado para o estoque?', mtConfirmation, mbYesNo, 0) = mrNo) then
    Exit;

  try
    UClassPedidoVenda.AtualizaStatusPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, 'E', DMPedidoVenda.fdtrnsPedidoVenda);

    vAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;

    UClassPedidoVenda.IniciarCadastro('V', vAbertura);
      UClassPedidoVenda.MovimentarEstoque('K', True);
    UClassPedidoVenda.FinalizarCadastro('CON', 'V');

    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoLocacao.tmrAtualizarTimer(Sender: TObject);
begin
  inherited;
  //Mostra horas
  //Se atualização estiver configurado
  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    if (vTimePreparacao > STrToTime('00:00:00')) then
    begin
      vTimePreparacao := vTimePreparacao - StrToTime('00:00:01');
      statPrincipal.Panels[0].Text := 'Próxima atualização ' + TimeToStr(vTimePreparacao);
      if (TimeToStr(vTimePreparacao) = '00:00:00') then
      begin
        //UClassPedidoVenda.AbrirQueryLista();
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
        ZerarTempo;
      end;
    end;
  end;
end;

procedure TFrmMovPedidoLocacao.ZerarTempo;
begin
  vTimePreparacao := StrToTime('00:00:' + FormatFloat('00', DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger));
end;

end.
