unit UMovCarga;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, Winapi.Windows,

  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, System.ImageList, cxButtons,
  UManLiberacaoSenha, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, UMovPadrao, dxSkinWXI, dxUIAClasses,
  cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TfrmMovCarga = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1CARG_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_DT_SAIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_HORA_SAIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_QTDE_PEDIDOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_VOLUMES: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PLACA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_UF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRANSP_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_METRAGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_DESCRICAO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    btnFaturar: TcxButton;
    btnAcerto: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnAcertoClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoFaturamento();
  public
    { Public declarations }
  end;

var
  frmMovCarga: TfrmMovCarga;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassRegistroUtilizado, UManCarga, UClassGlobal,
  UFtrCarga, UManCargaFaturar, UDMBase, UManCargaImprimir, UManCargaConfig;

procedure TfrmMovCarga.AbrirFormularioManutencao;
begin
  if (DMCarga.fdqryLISTA_CARGA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
    frmManCarga := TfrmManCarga.Create(Self, vAcaoManutencao, ParametroAbertura);       frmManCarga.ShowModal;
  finally
    frmManCarga.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString);
  end;
  DMCarga.fdqryLISTA_CARGA.Refresh;
  // Abrir Query Configuração
  UClassCarga.AbrirQueryConf;
  if (vAcaoManutencao = 'I') then
    DMCarga.fdqryLISTA_CARGA.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovCarga.AbrirFormularioManutencaoFaturamento;
begin
  try
    if (DMCarga.fdqryLISTA_CARGA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    // Verificar se pode cancelar faturamento
    if (vAcaoManutencao = 'C') then
    begin

    end;
    try
      if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
      begin
        if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString)) then
        begin
          MessageDlg(vMensagem, mtWarning, [mbOK], 0);
          Exit;
        end
        else
          UClassRegistroUtilizado.IncluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString, vAcaoManutencao);
      end;
      UClassCarga.AbrirQueryConf;
      ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
      FrmManCargaFaturar := TFrmManCargaFaturar.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManCargaFaturar.ShowModal;
    finally
      FrmManCargaFaturar.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString);
      UClassCarga.FecharQueryConf;
    end;
    DMCarga.fdqryLISTA_CARGA.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmMovCarga.btnAcertoClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'R'; // ACERTO
  AbrirFormularioManutencaoFaturamento;
end;

procedure TfrmMovCarga.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Carga com Status CANCELADO.');

    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovCarga.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovCarga.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManCargaConfig, frmManCargaConfig);
  try
    frmManCargaConfig.ShowModal;
  finally
   // Abrir Query Configuração
    UClassCarga.AbrirQueryConf;
    FreeAndNil(frmManCargaConfig);
  end;
  //Abrir a Query que apresenta os dados no GRID
  UClassCarga.FecharQueryLista;
  UClassCarga.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TfrmMovCarga.btnFaturarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'F';
  if (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'N') then
  begin
    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
        exit;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;
  end;

  AbrirFormularioManutencaoFaturamento;
end;

procedure TfrmMovCarga.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrCarga.ShowModal;
end;

procedure TfrmMovCarga.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManCargaImprimir, FrmManCargaImprimir);
    FrmManCargaImprimir.ShowModal;
  finally
    FreeAndNil(FrmManCargaImprimir);
  end;
//  try
//    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
//      UClassPedidoVenda.ImprimirPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
//    end;
//  end;
end;

procedure TfrmMovCarga.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_CARGA', 'carg_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovCarga.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  if (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString  = 'A') then
    AbrirFormularioManutencao
  else
    AbrirFormularioManutencaoFaturamento;
end;

procedure TfrmMovCarga.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if (DMCarga.fdqryCARGA_CONFIGCARGC_ALTERAR_FATURADO.Asstring <> 'S') then
  begin
    btnFaturar.Enabled :=  (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'C') and (Permissao.pAlterar = 'S');

    btnAcerto.Enabled :=   ((DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'F') or
                            (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'E')) and
                            (Permissao.pAlterar = 'S');

    btnAlterar.Enabled :=  ((DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'C') and
                            (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'E') and
                            (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'F') and
                            (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'N')) and
                            (Permissao.pAlterar = 'S');

    btnCancelar.Enabled := (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'A') and (Permissao.pCancelar = 'S');
  end
  else
  begin
    btnFaturar.Enabled :=  (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'C') and (Permissao.pAlterar = 'S');
    btnAcerto.Enabled :=   ((DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'F') or
                           (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'E')) and (Permissao.pAlterar = 'S');
    btnAlterar.Enabled :=  ((DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'C') and
                           (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'E')) and (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'A') and (Permissao.pAlterar = 'S');
  end;
end;

procedure TfrmMovCarga.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCarga.FecharQueryLista();
  DMCarga.fdqryCARGA_CONFIG.Close;
  DMCarga.fdqryLISTA_CARGA.SQL.Text := SqlPadrao;
end;

procedure TfrmMovCarga.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) and (btnFaturar.Enabled) then
  begin
    btnFaturar.Click;
  end;
end;

procedure TfrmMovCarga.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Carga';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMCarga.fdqryLISTA_CARGA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrCarga, frmFtrCarga);
  // Abrir Query Configuração
  UClassCarga.AbrirQueryConf;
  //Abrir a Query que apresenta os dados no GRID
  UClassCarga.FecharQueryLista;
  UClassCarga.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
