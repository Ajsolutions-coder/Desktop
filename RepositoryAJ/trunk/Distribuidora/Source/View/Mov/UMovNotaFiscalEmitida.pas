unit UMovNotaFiscalEmitida;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.Buttons, Vcl.ExtCtrls, ShellApi, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid,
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
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPSPrVwRibbon, dxPSPrVwAdv, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  System.ImageList, cxCheckBox, cxButtons, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar,
  dxSkinWXI, dxUIAClasses;

type
  TFrmMovNotaFiscalEmitida = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    ilNotaFiscal: TImageList;
    cxgrdCadastroDBTableView1NF_VALOR_PRODUTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_UF_ESTADO_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ENTRADA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ESPECIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MARCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_SEGURO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_CAMINHO_PDF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_EMAIL_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CARGA: TcxGridDBColumn;
    ImportarXML1: TMenuItem;
    AtualizarStatus1: TMenuItem;
    N1: TMenuItem;
    mniEnviarXMLparacontabilidade1: TMenuItem;
    gridItensDBTableView1NF_PRE_VENDA: TcxGridDBColumn;
    mniAtualizarNCMdasNFCe1: TMenuItem;
    gridItensDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_CHAVE_ACESSO: TcxGridDBColumn;
    mniAtualizarStatusNFCeXML1: TMenuItem;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    btnNFe: TcxButton;
    btnGondola: TcxButton;
    btnDanfe: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnNFeClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure ImportarXML1Click(Sender: TObject);
    procedure AtualizarStatus1Click(Sender: TObject);
    procedure mniEnviarXMLparacontabilidade1Click(Sender: TObject);
    procedure mniAtualizarNCMdasNFCe1Click(Sender: TObject);
    procedure mniAtualizarStatusNFCeXML1Click(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure btnGondolaClick(Sender: TObject);
    procedure btnDanfeClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirManutencaoXML;
    procedure EnviarXMLContabilidade();
    procedure EnviarNFeGondola();
  public
    { Public declarations }
  end;

var
  FrmMovNotaFiscalEmitida: TFrmMovNotaFiscalEmitida;
  mensagem: string;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UFtrNotaFiscalEmitida, UClassNotaFiscalEmitida,
  UManNotaFiscalEmitida, UClassGlobal, UManNotaFiscalEmitidaEmail,
  UManNotaFiscalImportarXML, UManNotaFiscalImpressaoConf, UClassNotaFiscalEmitidaXML, UManEnviarNFeGondola, UClassImpressoras, UDMBase;

procedure TFrmMovNotaFiscalEmitida.AbrirFormularioManutencao;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovNotaFiscalEmitida.AbrirManutencaoXML;
begin
  Application.CreateForm(TFrmManNotaFiscalImportarXML, FrmManNotaFiscalImportarXML);
  try
    FrmManNotaFiscalImportarXML.ShowModal;
  finally
    FreeAndNil(FrmManNotaFiscalImportarXML);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.AtualizarStatus1Click(Sender: TObject);
begin
  inherited;
//  try
//    UClassNotaFiscalEmitida.VerificarSelecaoNotasPendentes('STATUS');
    UClassNotaFiscalEmitida.AtualizasStatusTodasNotas(False);
    btnDesmarcar.Click;
    MessageDlg('Status das Notas atualizado com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'T') then
      raise Exception.Create('Não é possível Alterar Nota Fiscal com Status TRANSMITIDA.');
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Alterar Nota Fiscal com Status ENVIADA POR EMAIL.');
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Nota Fiscal com Status CANCELADA.');

    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      if not(UClassNotaFiscalEmitida.VerificarAcertoEstoque(mensagem, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger)) then
        if (MessageDlg(mensagem, mtConfirmation, mbYesNo, 0) = mrNo) then
           Exit;
    end;

    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManNotaFiscalImpressaoConf, frmManNotaFiscalImpressaoConf);
  try
    frmManNotaFiscalImpressaoConf.ShowModal;
  finally
    FreeAndNil(frmManNotaFiscalImpressaoConf);
  end;
  //Zero a configuração, para passar novamente
  vComponenteConfigurado := False;
end;

procedure TFrmMovNotaFiscalEmitida.btnDanfeClick(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'V', ParametroAbertura);
    UClassNotaFiscalEmitida.AbrirQuery(ParametroAbertura);
    FrmManNotaFiscalEmitida.btnImprimir.Click;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.AlterarSelecaoNotasFiscais('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnEmailClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManNotaFiscalEmitidaEmail, FrmManNotaFiscalEmitidaEmail);
  try
    FrmManNotaFiscalEmitidaEmail.ShowModal;
  finally
    FreeAndNil(FrmManNotaFiscalEmitidaEmail);
  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnExcluirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'T') then
      raise Exception.Create('Não é possível Excluir Nota Fiscal com Status TRANSMITIDA.');
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Excluir Nota Fiscal com Status ENVIADA POR EMAIL.');
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Excluir Nota Fiscal com Status CANCELADA.');
    if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'D') then
      raise Exception.Create('Só é possível Excluir Nota Fiscal com Status DIGITADA.');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrNotaFiscalEmitida.ShowModal;
end;

procedure TFrmMovNotaFiscalEmitida.btnGondolaClick(Sender: TObject);
begin
  inherited;
  EnviarNFeGondola;
end;

procedure TFrmMovNotaFiscalEmitida.btnImprimirClick(Sender: TObject);
var
  vImpressora: TImpressora;
  Impressora : String;
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.State in [dsEdit]) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Post;

  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;

  if (TGlobal.GetInstance.UsuImpressora > 0) then
  begin
    vImpressora := UClassImpressoras.RetornaDadosImpressora(TGlobal.GetInstance.UsuImpressora);
    Impressora := '';
    try
      if (vImpressora.ImpId > 0) and (vImpressora.ImpCaminho <> EmptyStr) then
      begin
        Impressora := vImpressora.ImpCaminho;
      end;
    finally
      FreeAndNil(vImpressora);
    end;
  end;

  if Impressora <> '' then
    AbrirImpressao(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger, '', 0, Impressora)
  else
    AbrirImpressao(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger);
end;

procedure TFrmMovNotaFiscalEmitida.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_NOTA_FISCAL', 'nf_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.AlterarSelecaoNotasFiscais('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.btnNFeClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'NFE';
  AbrirFormularioManutencao;
end;

procedure TFrmMovNotaFiscalEmitida.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovNotaFiscalEmitida.EnviarNFeGondola;
begin
  try
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    frmManEnviarNFeGondola := TfrmManEnviarNFeGondola.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManEnviarNFeGondola.ShowModal;
  finally
    frmManEnviarNFeGondola.Release;
  end;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovNotaFiscalEmitida.EnviarXMLContabilidade;
begin

end;

procedure TFrmMovNotaFiscalEmitida.FormActivate(Sender: TObject);
begin
  inherited;
  if (cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Active) and (Self.HelpContext = 999) then
  begin
    cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh;
    Self.HelpContext := 0;
  end;
end;

procedure TFrmMovNotaFiscalEmitida.FormDestroy(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  DesmarcarTodosNotasFiscais(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  UClassNotaFiscalEmitida.FecharQueryLista();
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrNotaFiscalEmitida);
end;

procedure TFrmMovNotaFiscalEmitida.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = vk_F9) then
    btnNFe.Click
  else
  if (key = vk_F7) then
    btnDanfe.Click
  else
  if (key = vk_F12) then
    btnGondola.Click;
end;

procedure TFrmMovNotaFiscalEmitida.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Nota_Fiscal_Emitida';
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrNotaFiscalEmitida, FrmFtrNotaFiscalEmitida);
  // Abrir a Query que apresenta os dados no GRID
  UClassNotaFiscalEmitida.FecharQueryLista;
  UClassNotaFiscalEmitida.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovNotaFiscalEmitida.ImportarXML1Click(Sender: TObject);
begin
  inherited;
  AbrirManutencaoXML;
end;

procedure TFrmMovNotaFiscalEmitida.mniAtualizarNCMdasNFCe1Click(
  Sender: TObject);
begin
  inherited;
//  if (MessageDlg('Serão atualizadas todas as NFC-e com os seguintes STATUS:     ' + sLineBreak + sLineBreak +
//                 'DIGITADA' + sLineBreak +
//                 'GERADA' + sLineBreak +
//                 'ASSINADA' + sLineBreak +
//                 'PENDENTE DE RETORNO' + sLineBreak +
//                 'VALIDADA' + sLineBreak + sLineBreak +
//                 'deseja prosseguir?', mtConfirmation, mbYesNo, 0) = mrYes)
//  then
//  begin
//    if (UClassNotaFiscalEmitida.AtualizarNCMGeral) then
//      MessageDlg('Registro(s) atualizado(s) com sucesso.', mtInformation, [mbOK], 0)
//    else
//      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0)
//  end;
end;

procedure TFrmMovNotaFiscalEmitida.mniAtualizarStatusNFCeXML1Click(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitidaXML.AtualizasStatusTodasNotas();
  btnDesmarcar.Click;
  MessageDlg('Status das Notas atualizado com sucesso!', mtInformation, [mbOk], 0);
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovNotaFiscalEmitida.mniEnviarXMLparacontabilidade1Click(
  Sender: TObject);
begin
  try
    UClassNotaFiscalEmitida.EnviarXMLContabilidade;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

end.
