unit UMovNotaFiscalServico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxTextEdit,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, UDMBase, cxImageComboBox, JvToolEdit,
  Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox, dxDateRanges, dxBarBuiltInMenu,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, dxSkinWXI, ACBrNFSeXConversao, cxSchedulerStorage,
  cxSchedulerCustomControls, cxSchedulerDateNavigator, cxDateNavigator,
  JvExExtCtrls, JvExtComponent, JvRollOut, dxUIAClasses, System.ImageList,
  Vcl.ImgList, cxImageList, cxProgressBar, cxCheckBox, Vcl.Buttons;

type
  TFrmMovNotaFiscalServico = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1NS_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_STATUS_NFSE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_EXIGIBILIDADE_ISS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_NR_PROCESSO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_REGIME_TRIBUTACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_RESP_RETENCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_AMBIENTE_PRODUCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_CIDADE_SERVICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_CIDADE_SERV_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_COD_MUNICIPIO_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_CIDADE_INCIDENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_CIDADE_INCID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_COD_MUNICIPIO_INCID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_SERVICOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_DEDUCOES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_PIS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_COFINS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_INSS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_IR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_CSLL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_OUT_RETENCOES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_ISS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_ALIQ_ISS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_DESC_CONDIC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_DESC_INCOND: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_SERVICO_COD_MUNICIPAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_SERVICO_COD_NACIONAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_SERVICO_CNAE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_SERVICO_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_PESSOA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_IE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_COMPLEMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_CIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_CIDADE_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_BAIRRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_COD_MUNICIPIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_LOGRADOURO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_CEP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_FONE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_DEST_UF: TcxGridDBColumn;
    ActionManager1: TActionManager;
    actTransmitidas: TAction;
    actCancelados: TAction;
    actNaoTransmitidas: TAction;
    actSemRetorno: TAction;
    actDenegada: TAction;
    actInutilizada: TAction;
    ActionToolBar1: TActionToolBar;
    btnNFe: TcxButton;
    cxgrdCadastroDBTableView1NS_NUMERO_RPS: TcxGridDBColumn;
    btnDanfe: TcxButton;
    pmNFe: TPopupMenu;
    mniImprimir: TMenuItem;
    mniEnviarEmail: TMenuItem;
    PrVisualizarDANFE1: TMenuItem;
    cxgrdCadastroDBTableView1NS_ORDEM_SERVICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_BORDERO_COBRANCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NS_RECEBIMENTO: TcxGridDBColumn;
    N1: TMenuItem;
    Duplicar1: TMenuItem;
    ImportarServiodaNFCe1: TMenuItem;
    EnviarNFSePorWhasApp1: TMenuItem;
    procedure actTransmitidasExecute(Sender: TObject);
    procedure actCanceladosExecute(Sender: TObject);
    procedure actNaoTransmitidasExecute(Sender: TObject);
    procedure actSemRetornoExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnNFeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFiltrarClick(Sender: TObject);
    procedure ImpressoporEmail1Click(Sender: TObject);
    procedure mniEnviarEmailClick(Sender: TObject);
    procedure PrVisualizarDANFE1Click(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure mniImprimirClick(Sender: TObject);
    procedure edtNatOpExit(Sender: TObject);
    procedure edtPessoaExit(Sender: TObject);
    procedure edtPessoaButtonClick(Sender: TObject);
    procedure edtNatOpButtonClick(Sender: TObject);
    procedure mniAuditoria1Click(Sender: TObject);
    procedure Duplicar1Click(Sender: TObject);
    procedure ImportarServiodaNFCe1Click(Sender: TObject);
    procedure ImprimirDanfe(pTipoImpressao: string = 'NORMAL');
    procedure btnDanfeClick(Sender: TObject);
    procedure EnviarNFSePorWhasApp1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao(pId: Integer = 0);
    procedure CarregarDadosNatOp;
    procedure CarregarDadospPessoa();
    procedure VisualizarPreDanfe(pTipoImpressao: string = 'NORMAL');
  public
    { Public declarations }
  end;

var
  FrmMovNotaFiscalServico: TFrmMovNotaFiscalServico;

implementation

{$R *.dfm}

uses UDMNotaFiscalServico, UClassNotaFiscalServico, UManNotaFiscalServico,
  UManEnviarEmail, UClassGlobal, UClassNFSe, UDMNFSe,
  UClassNaturezaOperacao, UntPesquisar, UDMNaturezaOperacao,
  UClassRegistroUtilizado, UClassNFSeX,
  UClassNotaFiscalEmitida, UDMNotaFiscalEmitida,
  UClassNaturezaReceitaPisCofins, UClassCliente; //UManNotaFiscalEmitidaSel, UClassNotaFiscalServicoDuplicar

procedure TFrmMovNotaFiscalServico.AbrirManutencao(pId: Integer = 0);
begin
  if (DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  InitParametro(ParametroAbertura);

  if not(pId > 0) then
  begin
    pId := DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger;

    if not(UClassRegistroUtilizado.VerificarRegistro('NOTA SERVICO', DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsString, vAcaoManutencao)) then
      Exit;
  end;

  ParametroAbertura.pInteger01 := pId;

  try
    FrmManNotaFiscalServico := TFrmManNotaFiscalServico.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNotaFiscalServico.ShowModal;
  finally
    FrmManNotaFiscalServico.Release;
  end;
  if DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Active then
     DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Refresh;
end;

procedure TFrmMovNotaFiscalServico.actCanceladosExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovNotaFiscalServico.actNaoTransmitidasExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovNotaFiscalServico.actSemRetornoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovNotaFiscalServico.actTransmitidasExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovNotaFiscalServico.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T' ) then
  begin
    MessageDlg('Nota Fiscal Transmitida não pode ser alterada.', mtInformation, [mbOk], 0);
    exit;
  end;
  if (DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C' ) then
  begin
    MessageDlg('Nota Fiscal Cancelada não pode ser alterada.', mtInformation, [mbOk], 0);
    exit;
  end;
  AbrirManutencao;
end;

procedure TFrmMovNotaFiscalServico.btnDanfeClick(Sender: TObject);
begin
  inherited;
  Self.ImprimirDanfe;
end;

procedure TFrmMovNotaFiscalServico.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T' ) then
  begin
    MessageDlg('Nota Fiscal Transmitida não pode ser excluída.', mtInformation, [mbOk], 0);
    exit;
  end;
  if (DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C' ) then
  begin
    MessageDlg('Nota Fiscal Cancelada não pode ser excluída.', mtInformation, [mbOk], 0);
    exit;
  end;
  AbrirManutencao;
end;

procedure TFrmMovNotaFiscalServico.btnFiltrarClick(Sender: TObject);
var
  ObjNotaFiscal: TNotaFiscalServico;
begin
  inherited;
//  ObjNotaFiscal := TNotaFiscalServico.Create;
//  try
//    case (cbbStatus.ItemIndex) of
//      0 : ObjNotaFiscal.NfStatus := 'A';
//      1 : ObjNotaFiscal.NfStatus := 'S';
//      2 : ObjNotaFiscal.NfStatus := 'T';
//      3 : ObjNotaFiscal.NfStatus := 'C';
//      4 : ObjNotaFiscal.NfStatus := EmptyStr;
//    end;
//
//    ObjNotaFiscal.NFDtInicial := edtDataInicial.Date;
//    ObjNotaFiscal.NFDtFinal   := edtDataFinal.Date;
//    ObjNotaFiscal.NfPessoa    := StrToIntDef(edtPessoa.Text, 0);
//    ObjNotaFiscal.NfNaturezaOperacao     := StrToIntDef(edtNatOp.Text, 0);
//    cxgrdCadastroDBTableView1.DataController.DataSource := nil;
//    UClassNotaFiscalServico.FiltrarQueryNotaFiscal(ObjNotaFiscal, MontarFiltroGrid, MontarOrderBy);
//  finally
//    FreeAndNil(ObjNotaFiscal);
//    cxgrdCadastroDBTableView1.DataController.DataSource := DMNotaFiscalServico.dsLISTA_NOTA_FISCAL_SERVICO;
//  end;
end;

procedure TFrmMovNotaFiscalServico.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    AbrirImpressao(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalServico.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovNotaFiscalServico.btnNFeClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'NFE';
  AbrirManutencao;
end;

procedure TFrmMovNotaFiscalServico.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovNotaFiscalServico.CarregarDadosNatOp;
var
  vObjNatOp: TNaturezaOperacao;
begin
//  edtDescNatOp.Text := EmptyStr;
//  if (edtNatOp.Text = EmptyStr) then
//    Exit;
//  vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(StrtoInt(edtNatOp.Text));
//  try
//    if (vObjNatOp.NopId = 0) then
//    begin
//      edtNatOp.Clear;
//      edtNatOp.SetFocus;
//      raise Exception.Create('Natureza de operação informada não Existe');
//    end;
//    if (vObjNatOp.NopEmitirReceber = 'R') then
//    begin
//      edtNatOp.Clear;
//      edtNatOp.SetFocus;
//      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
//    end;
//    edtDescNatOp.Text := vObjNatOp.NopDescricao;
//  finally
//    FreeAndNil(vObjNatOp);
//  end;
end;

procedure TFrmMovNotaFiscalServico.CarregarDadospPessoa;

begin
//  if (edtPessoa.Text = EmptyStr) then
//  begin
//    edtNomePessoa.Clear;
//    Exit;
//  end;
//  vPessoa := UClassPessoa.RetornarDadosPessoa(StrToIntDef(edtPessoa.Text, 0));
//  try
//    if (vPessoa.PesId = 0) then
//    begin
//      edtPessoa.Clear;
//      edtPessoa.SetFocus;
//      raise Exception.Create('Pessoa informada não Existe');
//    end;
//    edtNomePessoa.Text := vPessoa.PesRSocialNome;
//  finally
//    FreeAndNil(vPessoa);
//  end;
end;


procedure TFrmMovNotaFiscalServico.Duplicar1Click(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
//  try
//    if not(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger > 0) then
//      Exit;
//
//    if (MessageDlg('Tem certeza que deseja duplicar a NFS-e: ' + sLineBreak +
//      DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsString + '?',
//      mtConfirmation, mbYesNo, 0) <> mrYes)
//    then
//      Exit;
//
//    vIdNovo := TOrdemServicoDuplicar.DuplicarNFSe(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger);
//
//    vAcaoManutencao := 'DP';
//    AbrirManutencao(vIdNovo);
//  except
//    on E: Exception do
//    begin
//      MessageDlg(TGlobal.getInstance.TraduzirErro(E.Message, nil), mtWarning,
//        [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovNotaFiscalServico.edtNatOpButtonClick(Sender: TObject);
begin
  inherited;
//  try
//    UClassNaturezaOperacao.AbrirQueryPesquisa('A', 'E');
//    FrmPesquisar := TFrmPesquisar.Create(Self, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP, 800, 500);
//    try
//      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        edtNatOp.Text := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsString;
//        CarregarDadosNatOp;
//      end;
//    finally
//      UClassNaturezaOperacao.FecharQueryPesquisa;
//      FrmPesquisar.Release;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovNotaFiscalServico.edtNatOpExit(Sender: TObject);
begin
  inherited;
//  try
//    CarregarDadosNatOp;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovNotaFiscalServico.edtPessoaButtonClick(Sender: TObject);
begin
  inherited;
//  UClassPessoa.AbrirQueryPesquisa('V');
//  FrmPesquisar := TFrmPesquisar.Create(Self, DMPessoa.fdqryPESQUISA_PESSOA, 800, 600);
//  try
//    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pessoas';
//    try
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        edtPessoa.Text := DMPessoa.fdqryPESQUISA_PESSOAPES_ID.AsString;
//        CarregarDadospPessoa;
//      end;
//    finally
//      UClassPessoa.FecharQueryPesquisa;
//      FrmPesquisar.Release;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovNotaFiscalServico.edtPessoaExit(Sender: TObject);
begin
  inherited;
//  try
//    CarregarDadospPessoa;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovNotaFiscalServico.EnviarNFSePorWhasApp1Click(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C' ) then
  begin
    MessageDlg('Nota Fiscal Cancelada não pode ser enviada pelo WhatsApp.', mtInformation, [mbOk], 0);
    exit;
  end;
  Self.VisualizarPreDanfe('WHATSAPP');
end;

procedure TFrmMovNotaFiscalServico.FormDestroy(Sender: TObject);
begin
  inherited;
//  UClassNotaFiscalServico.DesmarcarTodosNotasFiscais(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  UClassNotaFiscalServico.FecharQueryLista;
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovNotaFiscalServico.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = vk_F7) and (btnDanfe.Enabled) and (btnDanfe.Visible) then
    btnDanfe.Click
  else
  if (Key = vk_F9) and (btnNFe.Enabled) and (btnNFe.Visible) then
    btnNFe.Click;
end;

procedure TFrmMovNotaFiscalServico.FormShow(Sender: TObject);
begin
  vNomeTabela := 'TB_NOTA_SERVICO';
  vDescricaoTabela := 'Notas Fiscais Serviços';
  vAction:='act_Mov_Nota_Fiscal_Servico';
  SqlPadrao := DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Text;
  inherited;
  if not(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Active) then //and (TGlobal.GetInstance.EmpcNaoCarregarDados <> 'S') then
    UClassNotaFiscalServico.AbrirQueryLista();
end;

procedure TFrmMovNotaFiscalServico.ImportarServiodaNFCe1Click(Sender: TObject);
var
  vParametroAbertura: TParametro;
  vNatOper: integer;
begin
  inherited;

//  vNatOper := 0;
//  vParametroAbertura.pString01 := 'NFS-e';
//  vParametroAbertura.pInteger09 := 2; //Modelo 65
//  vParametroAbertura.pInteger10 := 4; //Transmitidas
//
//  FrmManNotaFiscalEmitidaSel := TFrmManNotaFiscalEmitidaSel.Create(Self, 'A', vParametroAbertura);
//  try
//    FrmManNotaFiscalEmitidaSel.vVarios := True;
//    if (FrmManNotaFiscalEmitidaSel.ShowModal = mrOk) then
//    begin
//      try
//        if not(FrmManNotaFiscalEmitidaSel.cxgrdbtblvwGridDBPesquisa.Controller.SelectedRecordCount > 0) then
//          raise Exception.Create('Nenhuma nota foi selecionado');
//
//        UClassNaturezaOperacao.AbrirQueryPesquisa('I', EmptyStr);
//        DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Filter := 'nop_modelo = ''99''';
//        if (DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.recordCount = 0) then
//        begin
//          raise Exception.Create('Nenhuma Natureza de Operação de Serviço encontrada. Cadastre e tente novamente.');
//          exit;
//        end
//        else
//        if (DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.recordCount = 1) then
//        begin
//          vNatOper := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
//        end
//        else
//        if (DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.recordCount > 1) then
//        begin
//          FrmPesquisar := TFrmPesquisar.Create(Self, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP, 800, 500);
//          try
//            FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
//            if (FrmPesquisar.ShowModal = mrOk) then
//            begin
//              vNatOper := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
//            end;
//          finally
//            FrmPesquisar.Release;
//          end;
//        end;
//      finally
//        UClassNaturezaOperacao.FecharQueryPesquisa;
//      end;
//
//      if (vNatOper > 0) then
//      begin
//        if (UClassNotaFiscalServico.ImportarServicoNFCe(FrmManNotaFiscalEmitidaSel.cxgrdbtblvwGridDBPesquisa, vNatOper)) then
//          MessageDlg('Dados importados com Sucesso!', mtInformation, [mbOK], 0);
//      end;
//    end;
//  finally
//    TNotaFiscalEmitida.DesmarcarTodosNotasFiscais(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
//    TNotaFiscalEmitida.FecharSelNotasFiscais();
//    FreeAndNil(FrmManNotaFiscalEmitidaSel);
//    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Refresh;
//  end;
end;

procedure TFrmMovNotaFiscalServico.ImpressoporEmail1Click(Sender: TObject);
begin
  inherited;
  EnviarEmailImpressao(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger);
end;

procedure TFrmMovNotaFiscalServico.ImprimirDanfe(pTipoImpressao: string = 'NORMAL');
var
  vXML: String;
begin
  inherited;
  try
    if (TGlobal.GetInstance.EmpnTipoNFSe = 'NFSeX') then
    begin
      DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
      vXML := UClassNFSeX.RetornarXMLNFe(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger);
      if (Trim(vXML) = EmptyStr) then
        raise Exception.Create('Nota Fiscal não possui xml para Impressão');

      if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proBetha)  then
        begin
           UClassNFSeX.CarregarComponenteNFeComXML(vXML);
           UClassNFSeX.AtualizarDadosNFSe(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger, DmNotaFiscalServico.fdtrnsNotaFiscalServico);
        end
        else
        begin
           UClassNFSeX.CarregarComponenteNFeComXML(vXML);
        end;

      UClassNFSeX.ConfigurarEnvioEmailRelatorios(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);
      if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Link = EmptyStr) then
        DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Link := DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONFSE_ID.AsString;
      UClassNFSeX.ImprimeDanfeNotaFiscal();
    end
    else
    begin
      DMNFSe.ACBrNFSe.NotasFiscais.Clear;
      vXML := UClassNFSe.RetornarXMLNFe(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger);
      if (Trim(vXML) = EmptyStr) then
        raise Exception.Create('Nota Fiscal não possui xml para Impressão');
      UClassNFSe.ConfigurarEnvioEmailRelatorios(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);
      UClassNFSe.CarregarComponenteNFeComXML(vXML);
      UClassNFSe.ImprimeDanfeNotaFiscal();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalServico.mniAuditoria1Click(Sender: TObject);
begin
  inherited;
  // AbrirAuditoriaRegistro(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger);
end;

procedure TFrmMovNotaFiscalServico.mniEnviarEmailClick(Sender: TObject);
var
  vDestinatario: string;
  objCliente: TCliente;
  vXML: String;
begin
  inherited;
  try
    objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);
    try
      vDestinatario := objCliente.CliEmail
    finally
      FreeAndNil(objCliente);
    end;
    vXML := UClassNFSe.RetornarXMLNFe(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger);
    if (Trim(vXML) = EmptyStr) then
      raise Exception.Create('Nota Fiscal não possui xml para enviar o e-mail');
    Application.CreateForm(TFrmManEnviaEmail, FrmManEnviaEmail);
    try
      FrmManEnviaEmail.ParametroAbertura.pString01 := vDestinatario;
      if (FrmManEnviaEmail.ShowModal = mrOk) then
      begin
        if (TGlobal.GetInstance.EmpnTipoNFSe = 'NFSeX') then
        begin
          DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
          UClassNFSeX.CarregarComponenteNFeComXML(vXML);
          UClassNFSeX.EnviarEmailNFe(DMNotaFiscalServico.fdtrnsNotaFiscalServico, FrmManEnviaEmail.ParametroAbertura.pString01);
        end
        else
        begin
          DMNFSe.ACBrNFSe.NotasFiscais.Clear;
          UClassNFSe.CarregarComponenteNFeComXML(vXML);
          UClassNFSe.EnviarEmailNFe(DMNotaFiscalServico.fdtrnsNotaFiscalServico, FrmManEnviaEmail.ParametroAbertura.pString01);
        end;
      end;

      MessageDlg('Nota Fiscal enviadas com Sucesso.', mtInformation, [mbOk], 0);

    finally
      FreeAndNil(FrmManEnviaEmail);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalServico.mniImprimirClick(Sender: TObject);
begin
  inherited;
  btnImprimir.Click;
end;

procedure TFrmMovNotaFiscalServico.PrVisualizarDANFE1Click(Sender: TObject);
begin
  Self.VisualizarPreDanfe;
end;

procedure TFrmMovNotaFiscalServico.VisualizarPreDanfe(pTipoImpressao: string = 'NORMAL');
var usarNFSeX : Boolean;
begin
  inherited;
  try
    usarNFSeX := (TGlobal.GetInstance.EmpnTipoNFSe = 'NFSeX');
    if (usarNFSeX) then
    begin
      UClassNFSeX.ConfigurarComponente(pTipoImpressao);
      UClassNFSeX.PreVisualizarDANFE(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                     DMNotaFiscalServico.fdtrnsNotaFiscalServico,
                                     True,
                                     pTipoImpressao);
    end
    else
    begin
      UClassNFSe.ConfigurarComponenteNFSE(pTipoImpressao);
      UClassNFSe.PreVisualizarDANFE(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                    DMNotaFiscalServico.fdtrnsNotaFiscalServico,
                                     True,
                                     pTipoImpressao);
    end;

    if (pTipoImpressao = 'WHATSAPP') then
      UClassNotaFiscalServico.EnviarWhatsAppNFSe;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

end.
