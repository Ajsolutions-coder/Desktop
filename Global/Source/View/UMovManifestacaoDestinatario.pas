unit UMovManifestacaoDestinatario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, Vcl.Menus, cxContainer, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvExStdCtrls, JvCombobox, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxClasses, cxTextEdit, cxButtons, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, cxImageComboBox, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, cxMaskEdit,
  cxDropDownEdit, cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Winapi.ShellAPI,
  dxDateRanges, dxBarBuiltInMenu, cxCheckBox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, cxMemo, dxSkinWXI,
  cxSchedulerStorage, cxSchedulerCustomControls, cxSchedulerDateNavigator,
  cxDateNavigator, JvExExtCtrls, JvExtComponent, JvRollOut;

type
  TFrmMovManifestacaoDestinatario = class(TFrmCadPadrao)
    lbl7: TLabel;
    lbl5: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    cbbManifestacao: TJvComboBox;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbSituacao: TJvComboBox;
    cbbTipoNF: TJvComboBox;
    cxgrdCadastroDBTableView1NFD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_IE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_TIPO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_DIG_VAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_DH_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_SITUACAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_CONFIRMACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_ULTIMO_NSU: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_DH_RESPOSTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_PROTOCOLO_CONFIRMACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_COD_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_DH_CONFIRMACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_NSU: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFD_JUSTIFICATIVA: TcxGridDBColumn;
    ActionManager1: TActionManager;
    actConfirmada: TAction;
    actDesconhecida: TAction;
    actSemManifestacao: TAction;
    actCiencia: TAction;
    actDenegada: TAction;
    actNaoRealizada: TAction;
    ActionToolBar1: TActionToolBar;
    btnDownloadXML: TcxButton;
    btnVisualizarXML: TcxButton;
    cxgrdCadastroDBTableView1NFD_NOTA_FISCAL: TcxGridDBColumn;
    btnEntrada: TcxButton;
    pmResposta: TPopupMenu;
    CinciadaEmisso1: TMenuItem;
    Confirmada1: TMenuItem;
    Desconhecida1: TMenuItem;
    NoRealizada1: TMenuItem;
    cxgrdCadastroDBTableView1NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SERIE: TcxGridDBColumn;
    pmDanfe: TPopupMenu;
    mniPDFDANFE: TMenuItem;
    mniImpressoDANFE: TMenuItem;
    cxgrdCadastroDBTableView1NFD_XML_COMPLETO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ID_NF_SQL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure actConfirmadaExecute(Sender: TObject);
    procedure actDesconhecidaExecute(Sender: TObject);
    procedure actSemManifestacaoExecute(Sender: TObject);
    procedure actCienciaExecute(Sender: TObject);
    procedure actDenegadaExecute(Sender: TObject);
    procedure actNaoRealizadaExecute(Sender: TObject);
    procedure btnDownloadXMLClick(Sender: TObject);
    procedure btnVisualizarXMLClick(Sender: TObject);
    procedure btnEntradaClick(Sender: TObject);
    procedure CinciadaEmisso1Click(Sender: TObject);
    procedure Confirmada1Click(Sender: TObject);
    procedure Desconhecida1Click(Sender: TObject);
    procedure NoRealizada1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ImpressoporEmail1Click(Sender: TObject);
    procedure mniPDFDANFEClick(Sender: TObject);
    procedure mniImpressoDANFEClick(Sender: TObject);
    procedure mniAuditoria1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManifestacao();
    procedure ImprimirDanfe(pTipo: String);
  public
    { Public declarations }
  end;

var
  FrmMovManifestacaoDestinatario: TFrmMovManifestacaoDestinatario;

implementation

{$R *.dfm}

uses UDMManifestacaoDestinario, UClassManifestacaoDestinatario,
  UManManifestacaoDestinatarioConsNFe, UManManifestacaoDestinatarioConfirmacao,
  UDMBase, ULoadingNFe, UClassGlobal, UVisualizarXML, UPrincipal, UClassNFe,
  UDMNFe, UManManifestacaoDestinatarioResposta;

procedure TFrmMovManifestacaoDestinatario.AbrirFormularioManifestacao;
begin
  if (cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 1) then
  begin
    try
      Application.CreateForm(TFrmManManifestacaoDestinatarioResposta, FrmManManifestacaoDestinatarioResposta);
      FrmManManifestacaoDestinatarioResposta.pRegistros := cxgrdCadastroDBTableView1;
      FrmManManifestacaoDestinatarioResposta.rdgrpResposta.ItemIndex := StrToIntDef(vAcaoManutencao, 0);
      FrmManManifestacaoDestinatarioResposta.ShowModal;
    finally
      FreeAndNil(FrmManManifestacaoDestinatarioResposta);
    end;
    if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Active) then
    UClassManifestacaoDestinatario.AbrirQueryLista()
    else
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Refresh;
  end
  else
  begin
    if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.RecordCount = 0) then
      Exit;
    try
      FrmManManifestacaoDestinatarioConfirmacao := TFrmManManifestacaoDestinatarioConfirmacao.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManManifestacaoDestinatarioConfirmacao.ShowModal;
    finally
      FreeAndNil(FrmManManifestacaoDestinatarioConfirmacao);
    end;
    if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Active) then
      UClassManifestacaoDestinatario.AbrirQueryLista()
    else
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Refresh;
  end;
end;

procedure TFrmMovManifestacaoDestinatario.actCienciaExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovManifestacaoDestinatario.actConfirmadaExecute(Sender: TObject);
begin
  inherited;
 //
end;

procedure TFrmMovManifestacaoDestinatario.actDenegadaExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovManifestacaoDestinatario.actDesconhecidaExecute(
  Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovManifestacaoDestinatario.actNaoRealizadaExecute(
  Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovManifestacaoDestinatario.actSemManifestacaoExecute(
  Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovManifestacaoDestinatario.btnDownloadXMLClick(Sender: TObject);
var
  mensagem: String;
  vLancarNotaEntrada: Boolean;
begin
  inherited;
  vLancarNotaEntrada := False;
  try
    if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsInteger > 0) then
      raise Exception.Create('Não é possível fazer Dowload de NF-e sem Manifestação - VERIFIQUE');
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'DOWNLOAD XML', '');
    try
{ Obsoleto
      // Enviar ao fazer Download
      if (UClassManifestacaoDestinatario.DownloadNFeDestinada(mensagem, DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO.AsString)) then
      begin
        if (MessageDlg(mensagem + sLineBreak + 'Deseja lançar nota recebida?', mtInformation, mbYesNo, 0) = mrYes) then
          vLancarNotaEntrada := True;
      end
      else
        raise Exception.Create('Erro ao fazer Download do XML: ' + sLineBreak + mensagem);
 }
      UClassManifestacaoDestinatario.PesquisarNotasDestinadasDist(mensagem, '3', '',
                                                                  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO.AsString);
      if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Active) then
        UClassManifestacaoDestinatario.AbrirQueryLista()
      else
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Refresh;

      DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.LoadFromString(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString);
      if not(DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Count > 0) then
      begin
        DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear;
        raise Exception.Create('Não foi possível fazer o download do XML.' + sLineBreak + 'Tente fazer novamente mais tarde.');
      end
      else
        MessageDlg(mensagem, mtInformation, [mbYes], 0);
    finally
      DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    if (vLancarNotaEntrada) then
      btnEntrada.Click;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovManifestacaoDestinatario.btnEntradaClick(Sender: TObject);
begin
  inherited;
  // Lançar Nota de entrada
  try
    if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString = EmptyStr) then
    begin
      MessageDlg('Nota destinada não possui o XML gravado - VERIFIQUE', mtInformation, [mbOk], 0);
      exit;
    end
    else
    begin
      DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.LoadFromString(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString);
      if not(DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Count > 0) then
      begin
        DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear;
        raise Exception.Create('Não foi possível carregar o XML.' + sLineBreak + 'Tente fazer o download novamente.');
      end;
      //DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear;
    end;

    if (TGlobal.GetInstance.EmpCnpj <> DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Items[0].NFe.Dest.CNPJCPF)
         and (TGlobal.getInstance.EmpnBloquearEntradaDif = 'S') then
       begin
          raise Exception.Create('CNPJ do Destinatário (' + DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Items[0].NFe.Dest.CNPJCPF + ') não é igual o da empresa logada! (' + TGlobal.GetInstance.EmpCnpj + ') ' + sLineBreak + 'Não é possivel importar XML - VERIFIQUE');
       end;



    UClassManifestacaoDestinatario.LancarNotaFiscal(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovManifestacaoDestinatario.btnFiltrarClick(Sender: TObject);
var
  vManifestacao, vSituacao, vTipoNF: string;
  vDataInicial, vDataFinal: TDate;
begin
  inherited;
  case cbbManifestacao.ItemIndex of
    0: vManifestacao := 'S';
    1: vManifestacao := '0';
    2: vManifestacao := '4';
    3: vManifestacao := '1';
    4: vManifestacao := '2';
    5: vManifestacao := '3';
    6: vManifestacao := EmptyStr;
  end;

  case cbbSituacao.ItemIndex of
    0: vSituacao := EmptyStr;
    1: vSituacao := '1';
    2: vSituacao := '2';
    3: vSituacao := '3';
    4: vSituacao := '4';
  end;

  case cbbTipoNF.ItemIndex of
    0: vTipoNF := EmptyStr;
    1: vTipoNF := '0';
    2: vTipoNF := '1';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  UClassManifestacaoDestinatario.FiltrarQuery(vManifestacao, vSituacao, vTipoNF, vDataInicial, vDataFinal, MontarFiltroGrid, MontarOrderBy);
end;

procedure TFrmMovManifestacaoDestinatario.btnVisualizarClick(Sender: TObject);
var
  mensagem: String;
begin
  inherited;
//  FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'PESQUISANDO NOTAS DESTINADAS', '');
//  try
//    // Resquisar Notas Destinadas
//    UClassManifestacaoDestinatario.PesquisarNotasDestinadasDist(mensagem, '0', '', '');
//    MessageDlg(mensagem, mtInformation, [mbYes], 0);
//  finally
//    FrmLoadingNFe.Close;
//    FreeAndNil(FrmLoadingNFe);
//  end;
  // comentado por Diego dia 03/03/2022 Sefaz passou aceitar apenas consulta com ultimo nsu
  try
    Application.CreateForm(TFrmManManifestacaoDestinatarioConsNFe, FrmManManifestacaoDestinatarioConsNFe);
    FrmManManifestacaoDestinatarioConsNFe.ShowModal;
  finally
    FreeAndNil(FrmManManifestacaoDestinatarioConsNFe);
  end;
  if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Active) then
    UClassManifestacaoDestinatario.AbrirQueryLista()
  else
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Refresh;
end;

procedure TFrmMovManifestacaoDestinatario.btnVisualizarXMLClick(
  Sender: TObject);
begin
  inherited;
  if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString = EmptyStr) then
    raise Exception.Create('Nota Destinada não possui XML para ser visualizado.');
  UClassNFe.VisualizarXML := DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString;
  FTDI.MostrarFormulario(TFrmVisualizarXML, True, 63);
end;

procedure TFrmMovManifestacaoDestinatario.CinciadaEmisso1Click(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := '4';
  AbrirFormularioManifestacao;
end;

procedure TFrmMovManifestacaoDestinatario.Confirmada1Click(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := '1';
  AbrirFormularioManifestacao;
end;

procedure TFrmMovManifestacaoDestinatario.Desconhecida1Click(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := '2';
  AbrirFormularioManifestacao;
end;

procedure TFrmMovManifestacaoDestinatario.FormDestroy(Sender: TObject);
begin
  inherited;
  UClassManifestacaoDestinatario.FecharQueryLista;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Text := SqlPadrao;
end;

procedure TFrmMovManifestacaoDestinatario.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_F2) and (btnEntrada.Visible) and (btnEntrada.Enabled) then
    btnEntrada.Click
  else
  if (key = VK_F9) and (btnDownloadXML.Visible) and (btnDownloadXML.Enabled) then
    btnDownloadXML.Click
  else
  if (key = VK_F7) and (btnVisualizarXML.Visible) and (btnVisualizarXML.Enabled) then
    btnVisualizarXML.Click;
end;

procedure TFrmMovManifestacaoDestinatario.FormShow(Sender: TObject);
begin
  vNomeTabela := 'TB_MANIFESTACAO_DESTINATARIO';
  vDescricaoTabela := 'Manifestação Destinatário';
  vAction:='act_Mov_Manifestacao_Destinatario';
  SqlPadrao := DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Text;
  inherited;
  if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Active) and (TGlobal.GetInstance.EmpcNaoCarregarDados <> 'S') then
    UClassManifestacaoDestinatario.AbrirQueryLista();
end;

procedure TFrmMovManifestacaoDestinatario.ImpressoporEmail1Click(
  Sender: TObject);
begin
  inherited;
  EnviarEmailImpressao(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_ID.AsInteger);
end;

procedure TFrmMovManifestacaoDestinatario.ImprimirDanfe(pTipo: String);
var
  pCaminhoPDF: string;
begin
  inherited;
  try
    if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString = EmptyStr) then
      raise Exception.Create('Nota Destinada não possui XML para ser impresso.');

    UClassManifestacaoDestinatario.ConfigurarComponenteAcbr;
    try
      DMNFe.ACBrNFeDANFEFast.Logo    := EmptyStr;
      UClassNFe.CarregarComponenteNFeComXML(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString);
      if (pTipo = 'PDF') then
      begin
        DMNFe.ACBrNFeNota.NotasFiscais.ImprimirPDF;
        pCaminhoPDF := TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO.AsString + '-nfe.pdf';
        UClassNFe.AbrirDanfePDF(pCaminhoPDF);
      end
      else
        DMNFe.ACBrNFeNota.NotasFiscais.Imprimir;
    finally
      DMNFe.ACBrNFeNota.NotasFiscais.Clear;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovManifestacaoDestinatario.mniAuditoria1Click(Sender: TObject);
begin
  inherited;
  AbrirAuditoriaRegistro(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_ID.AsInteger);
end;

procedure TFrmMovManifestacaoDestinatario.mniImpressoDANFEClick(
  Sender: TObject);
begin
  inherited;
  ImprimirDanfe('NORMAL');
end;

procedure TFrmMovManifestacaoDestinatario.mniPDFDANFEClick(Sender: TObject);
begin
  inherited;
  ImprimirDanfe('PDF');
end;

procedure TFrmMovManifestacaoDestinatario.NoRealizada1Click(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := '3';
  AbrirFormularioManifestacao;
end;

end.
