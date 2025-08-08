unit UMovPedidoVenda;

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
  UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, UClassGlobal, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmMovPedidoVenda = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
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
    cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    DuplicarPedido1: TMenuItem;
    N1: TMenuItem;
    ImprimirEtiquetas1: TMenuItem;
    cxgrdCadastroDBTableView1PEV_AJUSTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESTACAR_TRANSP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_LIMITE_DISPONIVEL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_LIMITE_UTILIZADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TOTAL_NOTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_RECEPCAO_PEDIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBER_AVISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBER_APRAZO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_TOTAL_RECEBIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_IMPOSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TABELA_PRECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_ACRESC_DESC_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESC_RAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PLACA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PLACA_UF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_RNTRC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CARGA_ORDEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_USUARIO_LIBERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_LIBERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_CUSTO_MEDIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO_SUPERVISOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUPERVISOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1CLIR_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1COL_APELIDO: TcxGridDBColumn;
    statPrincipal: TStatusBar;
    tmrAtualizar: TTimer;
    cxgrdbclmnPEV_RECEBIMENTO: TcxGridDBColumn;
    mniAlterarpedidoparaConsignado1: TMenuItem;
    cxgrdbclmnCadastroDBTableView1TRANSP_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COL_APELIDO2: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TIPO_PEDIDO: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    actFaturado: TAction;
    btnAlterarVenda: TcxButton;
    cxgrdbclmnCadastroDBTableView1REP_RSOCIAL_NOME: TcxGridDBColumn;
    btnFaturar: TcxButton;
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
    procedure actTodosExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actFaturadoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
    procedure btnAlterarVendaClick(Sender: TObject);
    procedure mntmImpressoporEmail1Click(Sender: TObject);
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
  FrmMovPedidoVenda: TFrmMovPedidoVenda;
  vTimePreparacao: TDateTime;
  Permissao: TPermissao;

implementation

{$R *.dfm}


uses UDMPedidoVenda, UManPedidoVenda, UFtrPedidoVenda, UClassPedidoVenda,
  UManPedidoVendaFat, UManPedidoVendaImprimir, UClassNotaFiscalEmitida, UClassBoleto, UClassRegistroUtilizado, UDMBase,
  UManPedidoVendaConfig, URelPedidoVendaEtiquetas, UManImpressaoEtiquetaPedidoVenda, UManLiberacaoSenha,
  UManPedidoVendaImprimirOS, UManNotaFiscalEmitida;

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
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
  end;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  cxgrdCadastro.SetFocus;
  tmrAtualizar.Enabled := True;
end;

procedure TFrmMovPedidoVenda.AbrirFormularioNota;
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

procedure TFrmMovPedidoVenda.actAtivoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoVenda.actFaturadoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoVenda.actInativoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoVenda.actTodosExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoVenda.btnAlterarVendaClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja alterar o ORÇAMENTO para VENDA?', mtConfirmation, mbYesNo, 0) = mrNo) then
    Exit;

  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;

    UClassPedidoVenda.IniciarCadastro('A', ParametroAbertura);

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';

    UClassPedidoVenda.FinalizarCadastro('CON', 'A');

    MessageDlg('Pedido de Venda alterado com sucesso.', mtWarning, [mbOK], 0);
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  end;

end;

procedure TFrmMovPedidoVenda.btnAlterarClick(Sender: TObject);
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

procedure TFrmMovPedidoVenda.btnCancelarClick(Sender: TObject);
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

procedure TFrmMovPedidoVenda.btnConfiguraClick(Sender: TObject);
begin
  inherited;
//  if (Assigned(FrmManLiberacaoSenha)) then
//    Exit;

  tmrAtualizar.Enabled := False;

//  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
//  try
//    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
//    begin
      Application.CreateForm(TFrmManPedidoVendaConfig, FrmManPedidoVendaConfig);
      try
        FrmManPedidoVendaConfig.ShowModal;
      finally
        FreeAndNil(FrmManPedidoVendaConfig);
      end;
//    end;
//  finally
//    FreeAndNil(FrmManLiberacaoSenha);
//  end;

  //Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    tmrAtualizar.Enabled := True;
    statPrincipal.Visible := True;
    ZerarTempo;
  end;

// if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_NOTA_DEPOIS.AsString = 'S') then
//   btnNFe.Visible := False;
end;

procedure TFrmMovPedidoVenda.btnDuplicarPedidoClick(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
end;

procedure TFrmMovPedidoVenda.btnExcluirClick(Sender: TObject);
begin
  inherited;
 // AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.btnFaturarClick(Sender: TObject);
var
  vStatusPedido: string;
begin
  inherited;

  vStatusPedido := UClassPedidoVenda.RetornarStatusPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

  vAcaoManutencao := 'F';
  try
    if (vStatusPedido = 'F') then
    begin
//      raise Exception.Create('Não é possível Faturar Pedido de venda já faturado.');
      MessageDlg('Não é possível Faturar Pedido de venda já faturado.', mtWarning, [mbOK], 0);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
      Exit;
    end;

    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
    begin
//      raise Exception.Create('Não é possível Faturar Pedido de venda com valor zerado - VERIFIQUE!.');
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

procedure TFrmMovPedidoVenda.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  //btnFiltrar.Enabled := False;
  //btnLimparFiltro.Enabled := True;

  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger > 0) then
    tmrAtualizar.Enabled := False;

  FrmFtrPedidoVenda.ShowModal;
end;

procedure TFrmMovPedidoVenda.btnImprimirClick(Sender: TObject);
begin
  inherited;
  AbrirImpressao(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);
//  if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO VENDA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString)) then
//  begin
//    MessageDlg(vMensagem, mtWarning, [mbOK], 0);
//    Exit;
//  end;
//
//  try
//    Application.CreateForm(TFrmManPedidoVendaImprimir, FrmManPedidoVendaImprimir);
//    FrmManPedidoVendaImprimir.ShowModal;
//  finally
//    FreeAndNil(FrmManPedidoVendaImprimir);
//  end;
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

procedure TFrmMovPedidoVenda.btnLimparFiltroClick(Sender: TObject);
begin
  inherited;
  // Abrir a Query que apresenta os dados no GRID
  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger > 0) then
    tmrAtualizar.Enabled := True;

  UClassPedidoVenda.FecharQueryLista;
  UClassPedidoVenda.AbrirQueryLista('N');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
  cxgrdcadastro.SetFocus;
  btnFiltrar.Enabled := True;
  //btnLimparFiltro.Enabled := False;
end;

procedure TFrmMovPedidoVenda.btnNFeClick(Sender: TObject);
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
        FrmManPedidoVendaFat := TFrmManPedidoVendaFat.Create(Self, 'N', ParametroAbertura);
        UClassPedidoVenda.IniciarCadastro('N', ParametroAbertura);
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsInteger := 100;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime := getNow;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString := 'D';
          FrmManPedidoVendaFat.btnCalcularNF.Click;
        UClassPedidoVenda.FinalizarCadastro('CON', 'N');
      finally
        FrmManPedidoVendaFat.Release;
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

procedure TFrmMovPedidoVenda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.cxgrdCadastroDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
//  if ((AViewInfo.GridRecord.Values[cxgrdbclmnCadastroDBTableView1PEV_STATUS.Index] = 'F') and
//     not(AViewInfo.GridRecord.Values[cxgrdbclmnPEV_RECEBIMENTO.Index] > 0))
//  then
//  begin
//    ACanvas.Canvas.Font.Color := $000000B9;
//  end;
end;

procedure TFrmMovPedidoVenda.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnFaturar.Enabled :=  (Permissao.pAlterar = 'S') and ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or
                                                         (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'G'));
//  btnAlterar.Enabled :=  (Permissao.pAlterar = 'S') and ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'B'));

  btnAlterar.Enabled :=  (Permissao.pAlterar = 'S') and ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') or
                                                         (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or
                                                         (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'B') or
                                                         (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_DT_FATURAMENTO.AsDateTime = 0));

  btnCancelar.Enabled := (Permissao.pCancelar = 'S') and ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'C') and
                                                          (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'G'));

  //btnNFe.Enabled := ((Permissao.pAlterar = 'S') and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F'));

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
  tmrAtualizar.Enabled := False;
  UClassPedidoVenda.FecharQueryLista();
  UClassPedidoVenda.FecharQueryConf;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text := SqlPadrao;
end;

procedure TFrmMovPedidoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F9) and (btnFaturar.Enabled) then
  begin
    btnFaturar.Click;
    Key := 0;       // limpa o que vem acumulado.
  end;

  //Abrir a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  if (Key = VK_F8) then   //and (btnImprimir.Enabled) then
  begin
    btnImprimir.Click;
    Key := 0;       // limpa o que vem acumulado.
  end;

  if (Key = VK_F7) then   //and (btnImprimir.Enabled) then
  begin
    btnAlterarVenda.Click;
    Key := 0;       // limpa o que vem acumulado.
  end;

  inherited;
end;

procedure TFrmMovPedidoVenda.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Pedido_Venda';
  vNomeTabela := 'TB_PEDIDO_VENDA';
  vDescricaoTabela := 'Vendas';

  inherited;

  if (not(TGlobal.GetInstance.UsuarioSistema) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
  end;

  // Guarda Sql Query
  SqlPadrao := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPedidoVenda, FrmFtrPedidoVenda);
  // Carregar Configuação do ini
  UClassPedidoVenda.CarregarConfiguracaoIni;
  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoVenda.FecharQueryLista;
  UClassPedidoVenda.AbrirQueryLista('N');
  cxgrdcadastro.SetFocus;

//Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  tmrAtualizar.Enabled := False;

  //btnFiltrar.Enabled := True;
  //btnLimparFiltro.Enabled := False;

  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    tmrAtualizar.Enabled := True;
    statPrincipal.Visible := True;
    ZerarTempo;
  end;

//  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_NOTA_DEPOIS.AsString = 'S') then
//    btnNFe.Visible := False;
end;

procedure TFrmMovPedidoVenda.ImprimirEtiquetas1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManImpressaoEtiquetaPedidoVenda, frmManImpressaoEtiquetaPedidoVenda);
  try
    frmManImpressaoEtiquetaPedidoVenda.ShowModal;
  finally
    frmManImpressaoEtiquetaPedidoVenda.Release;
  end;
end;

procedure TFrmMovPedidoVenda.mniAlterarpedidoparaConsignado1Click(Sender: TObject);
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

procedure TFrmMovPedidoVenda.mntmImpressoporEmail1Click(Sender: TObject);
var
  Email: String;
  vTipo: integer;
begin
  inherited;
  vTipo := 0;
  vTipo := StrToIntDef(InputBox('Deseja enviar E-Mail','1 - Para o Cliente' + slinebreak + '2 - Para a Representada' ,''),0);
  try
    if (vTipo = 1) then
    begin
      if not(trim(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDACLI_EMAIL.asstring) = EmptyStr) then
        email := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDACLI_EMAIL.asstring;
    end
    else
    begin
      if not(trim(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAREP_EMAIL.asstring) = EmptyStr) then
        email := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAREP_EMAIL.asstring;
    end;
  except

  end;
  EnviarEmailImpressao(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, email);
end;

procedure TFrmMovPedidoVenda.tmrAtualizarTimer(Sender: TObject);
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

procedure TFrmMovPedidoVenda.ZerarTempo;
begin
  vTimePreparacao := StrToTime('00:00:' + FormatFloat('00', DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO.AsInteger));
end;

end.
