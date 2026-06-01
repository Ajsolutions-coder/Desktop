unit UMovPedidoCompraNovo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.Menus, cxContainer,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxTextEdit, Vcl.StdCtrls, cxButtons, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, JvToolEdit, Vcl.Mask,
  JvExMask, JvExStdCtrls, JvCombobox, UClassPedidoCompraNovo, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxImageComboBox, cxMaskEdit,
  cxDropDownEdit, cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCheckBox, dxDateRanges, dxBarBuiltInMenu, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, dxSkinWXI,
  cxSchedulerStorage, cxSchedulerCustomControls, cxSchedulerDateNavigator,
  cxDateNavigator, JvExExtCtrls, JvExtComponent, JvRollOut, cxColorComboBox,
  Vcl.Buttons, dxUIAClasses, cxImageList, cxProgressBar;

type
  TFrmMovPedidoCompraNovo = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PDC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_DT_ENVIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_DT_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_FORNECEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_PEDIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PES_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    ActionManager1: TActionManager;
    actRecebido: TAction;
    actCancelados: TAction;
    actAberto: TAction;
    actCotacao: TAction;
    actEnviado: TAction;
    ActionToolBar1: TActionToolBar;
    cxgrdCadastroDBTableView1PDC_PEDIDO_FORN: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_RECEBIDO: TcxGridDBColumn;
    btnEnviar: TcxButton;
    btnReceber: TcxButton;
    actColetando: TAction;
    cxgrdCadastroDBTableView1PDC_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_LOTE_PRODUCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_DESMEMBRAR: TcxGridDBColumn;
    N1: TMenuItem;
    flsvdlgPEDIDO: TFileSaveDialog;
    dlgOpen1: TOpenDialog;
    cxgrdCadastroDBTableView1PDC_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_DT_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_EMPRESA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_ENVIADO_EMAIL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_TIPO_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_RESPONSAVEL_PEDIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_COTACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PES_EMAIL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PES_BAIRRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTablePES_CIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTablePES_ESTADO: TcxGridDBColumn;
    actTransferido: TAction;
    cxgrdCadastroDBTableView1PDC_SITUACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIT_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIT_COR: TcxGridDBColumn;
    ImpressaoporWhatsApp: TMenuItem;
    procedure actRecebidoExecute(Sender: TObject);
    procedure actCanceladosExecute(Sender: TObject);
    procedure actAbertoExecute(Sender: TObject);
    procedure actCotacaoExecute(Sender: TObject);
    procedure actEnviadoExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnEnviarClick(Sender: TObject);
    procedure btnConfigurarClick(Sender: TObject);
    procedure edtPessoaButtonClick(Sender: TObject);
    procedure edtNatOpExit(Sender: TObject);
    procedure edtPessoaExit(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure actColetandoExecute(Sender: TObject);
    procedure ImpressoporEmail1Click(Sender: TObject);
    procedure GerarLoteProduoDesmembrar1Click(Sender: TObject);
    procedure ExportarPedidoviaJSON1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ImportarJson1Click(Sender: TObject);
    procedure ImpressaoporWhatsAppClick(Sender: TObject);
    procedure actTransferidoExecute(Sender: TObject);
    procedure ransferirparaoutraEmpresa1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao(pId: Integer = 0);
    procedure CarregarDadosNatOp();
    procedure CarregarDadosFornecedor();
    procedure MostrarBotoes();
  public
    { Public declarations }
  end;

var
  FrmMovPedidoCompraNovo: TFrmMovPedidoCompraNovo;

implementation

uses
  UDMPedidoCompraNovo, UManPedidoCompraNovo, UDMBase, UManPedidoCompraEnviar,
  UManPedidoCompraConf, UClassFornecedor,
  UntPesquisar, UDMFornecedor, UClassGlobal, UDMNaturezaOperacao,
  UClassRegistroUtilizado, UClassPagamento, UClassEmpresa, UDMEmpresa,
  UClassPedidoCompraNovoDuplicar, UFtrPedidoCompra;

{$R *.dfm}

procedure TFrmMovPedidoCompraNovo.AbrirManutencao(pId: Integer = 0);
begin
  InitParametro(ParametroAbertura);
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if not(pId > 0) then
    pId := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
  if not(UClassRegistroUtilizado.VerificarRegistro('COMPRA', IntToStr(pId), vAcaoManutencao)) then
    Exit;
  try
    ParametroAbertura.pInteger01 := pId;
    ParametroAbertura.pTransacao := DMPedidoCompraNovo.fdtrnsPedidoCompra;

    FrmManPedidoCompraNovo := TFrmManPedidoCompraNovo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoCompraNovo.ShowModal;
  finally
    FrmManPedidoCompraNovo.Release;
  end;
  if DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Active then
     DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Refresh;
end;

procedure TFrmMovPedidoCompraNovo.actAbertoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoCompraNovo.actCanceladosExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoCompraNovo.actColetandoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoCompraNovo.actCotacaoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoCompraNovo.actEnviadoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoCompraNovo.actTransferidoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoCompraNovo.actRecebidoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoCompraNovo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
  begin
    MessageDlg('Não ? possível alterar Pedido de Compra Cancelado.',mtInformation, [mbOK], 0);
    Exit;
  end;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
  begin
    MessageDlg('Não ? possível alterar Pedido de Compra Recebido.',mtInformation, [mbOK], 0);
    Exit;
  end;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'E') then
    if (MessageDlg('Pedido já foi enviado, se escolher alterá-lo seu status retornará para ABERTO. ' + sLineBreak + 'Deseja Continuar?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
      Exit;
  AbrirManutencao;
end;

procedure TFrmMovPedidoCompraNovo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
  begin
    MessageDlg('Pedido de Compra Cancelado já foi cancelado.',mtInformation, [mbOK], 0);
    Exit;
  end;

  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
  begin
    if (UClassPagamento.VerificarExisteFinanceiroPagoPedido(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger,
      DMPedidoCompraNovo.fdtrnsPedidoCompra)) then
      begin
      raise Exception.Create('Pedido possui pagamentos quitados!' + sLineBreak +
        'Antes de cancelar o Pedido é necessário cancelar os pagamentos.');

      Exit;
      end;
  end;

  AbrirManutencao;
end;

procedure TFrmMovPedidoCompraNovo.btnConfigurarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPedidoCompraConf, FrmManPedidoCompraConf);
  try
    FrmManPedidoCompraConf.ShowModal;
  finally
    FreeAndNil(FrmManPedidoCompraConf);
  end;
end;

procedure TFrmMovPedidoCompraNovo.btnEnviarClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
  begin
    MessageDlg('Não ? possível enviar Pedido de Compra Cancelado.',mtInformation, [mbOK], 0);
    Exit;
  end;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.RecordCount = 0) then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
    FrmManPedidoCompraEnviar := TFrmManPedidoCompraEnviar.Create(Self, 'A', ParametroAbertura);
    FrmManPedidoCompraEnviar.ShowModal;
  finally
    FrmManPedidoCompraEnviar.Release;
  end;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Refresh;
end;

procedure TFrmMovPedidoCompraNovo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString <> 'A') then
  begin
    MessageDlg('Somente pedidos em ABERTO podem ser excluídos!',mtInformation, [mbOK], 0);
    Exit;
  end;

  AbrirManutencao;
end;

procedure TFrmMovPedidoCompraNovo.btnFiltrarClick(Sender: TObject);

begin
  inherited;
  FrmFtrPedidoCompra.ShowModal;
end;

procedure TFrmMovPedidoCompraNovo.btnImprimirClick(Sender: TObject);
begin
  inherited;
  AbrirImpressao(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger);
end;

procedure TFrmMovPedidoCompraNovo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovPedidoCompraNovo.btnReceberClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
  begin
    MessageDlg('Não ? possível receber Pedido de Compra Cancelado.',mtInformation, [mbOK], 0);
    Exit;
  end;
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
  begin
    MessageDlg('Não ? possível receber Pedido de Compra Recebido.',mtInformation, [mbOK], 0);
    Exit;
  end;
  vAcaoManutencao := 'R';
  AbrirManutencao;
end;

procedure TFrmMovPedidoCompraNovo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovPedidoCompraNovo.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  MostrarBotoes;
end;

procedure TFrmMovPedidoCompraNovo.edtNatOpExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompraNovo.FormDestroy(Sender: TObject);
begin
  inherited;
  UClassPedidoCompraNovo.FecharQueryLista;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Text := SqlPadrao;
  UClassPedidoCompraNovo.FecharQueryConf;
end;

procedure TFrmMovPedidoCompraNovo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F7) and (btnEnviar.Visible) and (btnEnviar.Enabled) then
    btnEnviar.Click
  else
  if (Key = VK_F9) and (btnReceber.Visible) and (btnReceber.Enabled) then
    btnReceber.Click;
end;

procedure TFrmMovPedidoCompraNovo.FormShow(Sender: TObject);
begin
  vNomeTabela := 'TB_PEDIDO_COMPRA';
  vDescricaoTabela := 'Compras';
  vAction:='act_Mov_Pedido_Compra';
  SqlPadrao := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Text;
  inherited;
  UClassPedidoCompraNovo.AbrirQueryConf;
  btnConfigura.Visible := TGlobal.GetInstance.UsuAdministrador = 'S';

  UClassPedidoCompraNovo.AbrirQueryLista();

  // por padrao esse botao ta invisivel no padrao ai quando eu ajusto a funcao na tela desejada eu coloco visivel
  ImpressaoporWhatsApp.Visible := true;

end;

procedure TFrmMovPedidoCompraNovo.ImpressaoporWhatsAppClick(Sender: TObject);
var
  vFornecedor: TFornecedor;
begin
  inherited;
  try
    vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);

    if vFornecedor.ForCelular <> '' then
      EnviarWhastsAppImpressao(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger, vFornecedor.ForCelular)
    else
      ShowMessage('Fornecedor sem celular cadastrado.');
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmMovPedidoCompraNovo.ImpressoporEmail1Click(Sender: TObject);
begin
  inherited;
  EnviarEmailImpressao(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger, DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPES_EMAIL.AsString);
end;

procedure TFrmMovPedidoCompraNovo.MostrarBotoes;
begin
  if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
    btnCancelar.Caption := 'Cancelar Recto'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;


end.



