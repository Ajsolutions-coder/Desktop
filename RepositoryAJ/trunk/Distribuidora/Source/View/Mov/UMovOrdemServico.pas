unit UMovOrdemServico;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UMovPadrao,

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
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Dialogs,
  System.ImageList, frxClass, frxPrinter, Winapi.Windows, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TFrmMovOrdemServico = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1OS_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_TECNICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_DT_PREVISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TEC_NOME: TcxGridDBColumn;
    Label1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    ilOrdemServico: TImageList;
    cxgrdCadastroDBTableView1OS_VALOR_COMISSAO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    btnFaturar: TBitBtn;
    lbl2: TLabel;
    img7: TImage;
    img2: TImage;
    lbl7: TLabel;
    cxgrdCadastroDBTableView1OS_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_DT_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_TEMPO_PREVISTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_TEMPO_GASTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_VALOR_PROD_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_FORMA_PAGTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_VALOR_SERVICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_VALOR_PROD: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_TABELA_PRECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_GERA_FINANCEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_COMISSAO_TECNICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_COMISSAO_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_TIPO_SERVICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TPS_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TBP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_HR_PREVISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_HR_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OS_DT_FATURAMENTO: TcxGridDBColumn;
    Image1: TImage;
    Label4: TLabel;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoFat();
    procedure GerarRelatorio();
  public
    { Public declarations }
  end;

var
  FrmMovOrdemServico: TFrmMovOrdemServico;

implementation

{$R *.dfm}

uses UDMOrdemServico, UManOrdemServico, UClassOrdemServico, UFtrOrdemServico,
  UManOrdemServicoConf, UDMBase, UClassGlobal, UManOrdemServicoFat, URelEscolhaOS;

{ TFrmMovOrdemServico }

procedure TFrmMovOrdemServico.AbrirFormularioManutencao;
begin
  if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  UClassOrdemServico.AbrirQueryConf;
  try
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.RecordCount = 0) then
    begin
      if (MessageDlg('OS não Configurado, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        btnConfiguracao.Click;
      end;
      Exit;
    end;
    try
      ParametroAbertura.pInteger01 := DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_ID.AsInteger;
      FrmManOrdemServico := TFrmManOrdemServico.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManOrdemServico.ShowModal;
    finally
      FrmManOrdemServico.Release;
    end;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.Refresh;
    cxgrdCadastro.SetFocus;
  finally
    UClassOrdemServico.FecharQueryConf;
  end;
end;

procedure TFrmMovOrdemServico.AbrirFormularioManutencaoFat;
begin
  UClassOrdemServico.AbrirQueryConf;
  try
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.RecordCount = 0) then
    begin
      if (MessageDlg('OS não Configurado, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        btnConfiguracao.Click;
      end;
      Exit;
    end;
    try
      //ParametroAbertura.pInteger01 := DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_ID.AsInteger;
      FrmManOrdemServicoFat := TFrmManOrdemServicoFat.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManOrdemServicoFat.ShowModal;
    finally
      FrmManOrdemServicoFat.Release;
    end;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.Refresh;
    cxgrdCadastro.SetFocus;
  finally
    UClassOrdemServico.FecharQueryConf;
  end;
end;

procedure TFrmMovOrdemServico.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemServico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'F') then
    AbrirFormularioManutencaoFat
  else
    AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemServico.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManOrdemServicoConf, FrmManOrdemServicoConf);
  try
    FrmManOrdemServicoConf.ParametroAbertura.pString01 := 'ORDEM';
    FrmManOrdemServicoConf.ShowModal;
  finally
    FrmManOrdemServicoConf.ParametroAbertura.pString01 := EmptyStr;
    FreeAndNil(FrmManOrdemServicoConf);
  end;
end;

procedure TFrmMovOrdemServico.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemServico.btnFaturarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'F';
  UClassOrdemServico.AbrirQueryConf;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_INDIVIDUAL.AsString <> 'S') then
    AbrirFormularioManutencaoFat
  else
    AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemServico.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrOrdemServico.ShowModal;
end;

procedure TFrmMovOrdemServico.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  try
    try
      UClassOrdemServico.AbrirQueryConf;
      UClassOrdemServico.AbrirQueryIMPRIMIR_OS(DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_ID.AsInteger);
      if (DMOrdemServico.fdqryIMPRIMIR_OS.RecordCount > 0) then
      begin
        if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') then
        begin
          try
            Application.CreateForm(TfrmRelEscolhaOS, frmRelEscolhaOS);
            frmRelEscolhaOS.ShowModal;
          finally
            FreeAndNil(frmRelEscolhaOS);
          end;
        end
        else
        begin
          GerarRelatorio;
        end;
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      UClassOrdemServico.FecharQueryIMPRIMIR_OS;
      UClassOrdemServico.FecharQueryConf;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrdemServico.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_ORDEM_SERVICO', 'os_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrdemServico.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemServico.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  UClassOrdemServico.AbrirQueryConf;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_INDIVIDUAL.AsString = 'S') then
    btnFaturar.Enabled :=  (Permissao.pAlterar = 'S') and ((DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString = 'A') or (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString = 'E'))
  else
    btnFaturar.Enabled := True;
  btnAlterar.Enabled   :=  (Permissao.pAlterar = 'S') and (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString <> 'C');
  btnCancelar.Enabled  := (Permissao.pCancelar = 'S') and (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString <> 'C');
  btnExcluir.Enabled   := (Permissao.pExcluir = 'S') and ((DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString = 'A') or (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString = 'O'));

  if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString = 'F') then
    btnCancelar.Caption := 'Cancelar Fatura'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;

procedure TFrmMovOrdemServico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassOrdemServico.FecharQueryLista();
  UClassOrdemServico.FecharQueryConf;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrOrdemServico);
  FrmMovOrdemServico.Release;
  FrmMovOrdemServico := nil;
end;

procedure TFrmMovOrdemServico.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) and (btnFaturar.Enabled) then
    btnFaturar.Click;
end;

procedure TFrmMovOrdemServico.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Ordem_Servico';
  inherited;
  Self.Height := 650;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrOrdemServico, FrmFtrOrdemServico);
  // Abrir a Query que apresenta os dados no GRID
  UClassOrdemServico.AbrirQueryConf();
  UClassOrdemServico.FecharQueryLista;
  UClassOrdemServico.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovOrdemServico.GerarRelatorio;
begin
  try
    if FileExists(DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      with DMOrdemServico.frxrprtIMPRIMIR_OS do
      begin
        // Abro o arquivo para impressão
        Clear;
        LoadFromFile(DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ARQUIVO_IMPRESSAO.AsString);
        PrintOptions.PrintMode := pmDefault;
        variables['vNomeEmpresa']  := TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone) + sLineBreak +
                                      TGlobal.GetInstance.EmpEndereco + ' ' + TGlobal.GetInstance.EmpNumero + sLineBreak +
                                      TGlobal.GetInstance.EmpBairro + ' - ' + TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla;
        ShowReport();
      end;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

end.
