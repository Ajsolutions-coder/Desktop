unit UMovRecebimento;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics,

  Data.DB,
  cxGridCustomTableView,
  cxGridDBTableView, Vcl.StdCtrls, Vcl.ExtCtrls, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, Vcl.Imaging.jpeg, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  System.ImageList, cxButtons, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, Winapi.Windows, UMovPadrao, cxContainer,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, cxProgressBar, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TFrmMovRecebimento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DATA_ULT_REC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FC_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1JUROS_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    btnBoleto: TBitBtn;
    cxgrdbclmnCadastroDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_MULTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_BOLETO_ANTECIPADO: TcxGridDBColumn;
    btnPromissoria: TBitBtn;
    cxgrdCadastroDBTableView1REC_BOLETO: TcxGridDBColumn;
    N1: TMenuItem;
    DescartarJurosResduo1: TMenuItem;
    mniF8BoletoAvulso1: TMenuItem;
    ilRecebimento: TImageList;
    gridItensDBTableView1DADOS_BOLETO: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act1: TAction;
    act2: TAction;
    act3: TAction;
    act4: TAction;
    act5: TAction;
    act6: TAction;
    act7: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnBoletoClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnPromissoriaClick(Sender: TObject);
    procedure DescartarJurosResduo1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure mniF8BoletoAvulso1Click(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure act1Execute(Sender: TObject);
    procedure act2Execute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure act4Execute(Sender: TObject);
    procedure act5Execute(Sender: TObject);
    procedure act6Execute(Sender: TObject);
    procedure act7Execute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioBoletoAvulso();
    procedure AbrirFormularioBoletoConfig();
  public
    { Public declarations }
  end;

var
  FrmMovRecebimento: TFrmMovRecebimento;

implementation

{$R *.dfm}

uses UDMRecebimento, UClassRecebimento, UManRecebimento, UFtrRecebimento,
  UClassGlobal, UManLiberacaoSenha, UManDescartaValorRecebimento,
  UManGerarBoletosAvulso, UManConfigBoletoPadrao, UClassBoleto, UDMBoleto, UManRecebimentoConf, UDMBase;

procedure TFrmMovRecebimento.AbrirFormularioBoletoAvulso;
begin
  try
    DMRecebimento.fdmtbBOLETO_AVULSO.Open;
    frmManGerarBoletosAvulso := TfrmManGerarBoletosAvulso.Create(Self, 'A', ParametroAbertura);
    frmManGerarBoletosAvulso.ShowModal;
  finally
    frmManGerarBoletosAvulso.Release;
    DMRecebimento.fdmtbBOLETO_AVULSO.Close;
  end;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRecebimento.AbrirFormularioBoletoConfig;
begin
  try
    frmManConfigBoletoPadrao := TfrmManConfigBoletoPadrao.Create(Self, 'A', ParametroAbertura);
    frmManConfigBoletoPadrao.ShowModal;
  finally
    frmManConfigBoletoPadrao.Release;
  end;
end;

procedure TFrmMovRecebimento.AbrirFormularioManutencao;
begin
  if (DMRecebimento.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
    FrmManRecebimento := TFrmManRecebimento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManRecebimento.ShowModal;
  finally
    FrmManRecebimento.Release;
  end;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRecebimento.act1Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovRecebimento.act2Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovRecebimento.act3Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovRecebimento.act4Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovRecebimento.act5Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovRecebimento.act6Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovRecebimento.act7Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovRecebimento.btnAlterarClick(Sender: TObject);
begin
  inherited;
//  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BL') then
//  begin
//    MessageDlg('Não é possível alterar recebimento vinculado a boleto bancário.', mtInformation, [mbYes], 0);
//    Exit;
//  end;

  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BX') then
  begin
    MessageDlg('Não é possível alterar recebimento BAIXADO.', mtInformation, [mbYes], 0);
    Exit;
  end;

  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnBoletoClick(Sender: TObject);
begin
  if (btnBoleto.Enabled) then
  begin
    uClassRecebimento.EmitirBoletoIndividual(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger);
    DMRecebimento.fdqryLISTA_RECEBIMENTO.Filtered := False;
  end;
end;

procedure TFrmMovRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel cancelar Recebimento com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManRecebimentoConf, frmManRecebimentoConf);
  try
    frmManRecebimentoConf.ShowModal;
  finally
    FreeAndNil(frmManRecebimentoConf);
  end;
  UClassRecebimento.AbrirQueryConf;

  if (Trim(DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_CAMINHO_REIMPRESSAO.AsString) <> EmptyStr) then
    btnPromissoria.Caption := 'Reimprimir [F9]'
  else
    btnPromissoria.Caption := 'Promissória [F9]';
end;

procedure TFrmMovRecebimento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ORIGEM.AsString <> 'MANUAL') then
  begin
    if (MessageDlg('Recebimento foi gerado por ' + DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ORIGEM.AsString + '.' + sLineBreak +
               'Tem certeza que deseja Excluir o Recebimento?' , mtConfirmation, [mbNo, mbYes], 0) = mrNo)
    then
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrRecebimento.ShowModal;
end;

procedure TFrmMovRecebimento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_RECEBIMENTO', 'rec_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecebimento.btnPromissoriaClick(Sender: TObject);
begin
  inherited;
  UClassRecebimento.ImprimirPromissoriasRazao(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger);
end;

procedure TFrmMovRecebimento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_STATUS.Index] = 'AB')
    or (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_STATUS.Index] = 'PB')
    or (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_STATUS.Index] = 'BL'))
    and (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_DT_VENCIMENTO.Index] < Date))
  then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmMovRecebimento.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnBoleto.Enabled := ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') and (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString <> 'CR')) or
                       ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BL') and (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString <> 'CR')) or
                       ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PB') and (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString <> 'CR'));
end;

procedure TFrmMovRecebimento.DescartarJurosResduo1Click(Sender: TObject);
begin
  inherited;
  if ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger > 0) and
     (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PB'))
  then
  begin
    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if (FrmManLiberacaoSenha.ShowModal = mrOk) then
      begin
        try
          ParametroAbertura.pInteger01 := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
          frmManDescartaValorRecebimento := TFrmManDescartaValorRecebimento.Create(Self, 'A', ParametroAbertura);
          FrmManDescartaValorRecebimento.ShowModal;
        finally
          FrmManDescartaValorRecebimento.Release;
        end;
      end;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;
    DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
    cxgrdCadastro.SetFocus;
  end;
end;

procedure TFrmMovRecebimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRecebimento.FecharQueryLista();
  UClassBoleto.FecharQueryConf;
  DMRecebimento.fdqryRECEBIMENTO_CONFIG.Close;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text := SqlPadrao;
//  FreeAndNil(FrmFtrRecebimento);
//  FrmMovRecebimento.Release;
//  FrmMovRecebimento := nil;
end;

procedure TFrmMovRecebimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F7) then
  begin
    btnBoletoClick(Self);
    Exit;
  end;
  if (key = VK_F9) then
  begin
    btnPromissoriaClick(Self);
    Exit;
  end;
  if (key = VK_F12) then
  begin
    DescartarJurosResduo1Click(Self);
    Exit;
  end;
end;

procedure TFrmMovRecebimento.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Recebimento';
  inherited;
//  Self.Height := 600;
//  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrRecebimento, FrmFtrRecebimento);
  // Abrir a Query que apresenta os dados no GRID
  UClassRecebimento.AbrirQueryConf;
  UClassRecebimento.FecharQueryLista;
  UClassRecebimento.AbrirQueryLista();
  // Abrir tabela boleto padrao
  UClassBoleto.AbrirQueryConf;
  cxgrdcadastro.SetFocus;

  if (Trim(DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_CAMINHO_REIMPRESSAO.AsString) <> EmptyStr) then
    btnPromissoria.Caption := 'Reimprimir [F9]'
  else
    btnPromissoria.Caption := 'Promissória [F9]';
end;

procedure TFrmMovRecebimento.mniF8BoletoAvulso1Click(Sender: TObject);
begin
  inherited;
  AbrirFormularioBoletoAvulso;
end;

end.
