unit UMovNotaFiscalPendente;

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
  UDMNotaFiscalRecebida, UDMNotaFiscalEmitida, cxCheckBox, JvToolEdit, Vcl.Mask,
  JvExMask, JvExStdCtrls, JvCombobox, UClassNotaFiscalEmitida, UDMBase,
  cxImageComboBox, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, UClassGlobal, UManNotaFiscalEmitida,
  UClassNaturezaOperacao, UntPesquisar,
  UDMNaturezaOperacao, UClassNFe, dxDateRanges, dxBarBuiltInMenu,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, dxSkinWXI, cxSchedulerStorage,
  cxSchedulerCustomControls, cxSchedulerDateNavigator, cxDateNavigator,
  JvExExtCtrls, JvExtComponent, JvRollOut, dxUIAClasses, System.ImageList,
  Vcl.ImgList, cxImageList, cxProgressBar, Vcl.Buttons;

type
  TFrmMovNotaFiscalPendente = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ENTRADA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ESPECIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MARCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PLACA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_TIPO_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TRIB_MUNICIPAIS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TRIB_ESTADUAIS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TRIB_FEDERAIS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL_TRIB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_FORMA_PAGTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DADOS_ADICIONAIS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ICMS_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_PRODUTOS: TcxGridDBColumn;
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
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_FINALIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PES_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_EMITIR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESSOA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_UF_PLACA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ALIQ_ICMS_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_RECEBER_AVISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_RECEBER_APRAZO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_RECEBIDO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL_RECEBIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_PIS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_COFINS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_IPI_DEV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_FCP_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_FCP_UF_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_FCP_ST_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NFE_REFERENCIADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NOTA_FISCAL_IMPORTADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CUSTO_ADICIONAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_TOTAL_CUSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DADOS_FISCAIS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PEDIDO_COMPRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_FCP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS_UF_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS_UF_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VEICULO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_EMAIL_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DEST_UF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DEST_CIDADE_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_PROTOCOLO_AUT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_RECIBO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_COD_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_AMBIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_FORMA_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_XML: TcxGridDBColumn;
    btnTransmitir: TcxButton;
    btnInutilizar: TcxButton;
    btnVisualizarXML: TcxButton;
    ActionManager1: TActionManager;
    actTransmitidas: TAction;
    actCancelados: TAction;
    actNaoTransmitidas: TAction;
    actSemRetorno: TAction;
    actDenegada: TAction;
    actInutilizada: TAction;
    ActionToolBar1: TActionToolBar;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSTITUIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSTITUTA: TcxGridDBColumn;
    btnResolverPendencias: TcxButton;
    pmResolver: TPopupMenu;
    AtualizarStatus1: TMenuItem;
    TransmitirOFFLINEs1: TMenuItem;
    actErro: TAction;
    RetransmitirSelecionadas1: TMenuItem;
    InutilizarFaixasdeNumeraonoutilizadas1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    PreencherProdutosSugeridos1: TMenuItem;
    RecalcularTributaodosItensdasNFs1: TMenuItem;
    RecalcularTotais1: TMenuItem;
    RecalcularAjustesC195C1971: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure actNaoTransmitidasExecute(Sender: TObject);
    procedure actSemRetornoExecute(Sender: TObject);
    procedure chkSelecionarPropertiesEditValueChanged(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtPessoaExit(Sender: TObject);
    procedure edtNatOpExit(Sender: TObject);
    procedure edtPessoaButtonClick(Sender: TObject);
    procedure edtNatOpButtonClick(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnVisualizarXMLClick(Sender: TObject);
    procedure btnInutilizarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure actErroExecute(Sender: TObject);
    procedure RetransmitirSelecionadas1Click(Sender: TObject);
    procedure TransmitirOFFLINEs1Click(Sender: TObject);
    procedure AtualizarStatus1Click(Sender: TObject);
    procedure InutilizarFaixasdeNumeraonoutilizadas1Click(Sender: TObject);
    procedure btnResolverPendenciasClick(Sender: TObject);
    procedure ImpressoporEmail1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cxgrdCadastroDBTableView1MouseUp(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure mniAuditoria1Click(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure PreencherProdutosSugeridos1Click(Sender: TObject);
    procedure RecalcularTributaodosItensdasNFs1Click(Sender: TObject);
    procedure RecalcularTotais1Click(Sender: TObject);
    procedure RecalcularAjustesC195C1971Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
    procedure CarregarDadosNatOp;
    procedure CarregarDadospPessoa();
    procedure AlterarSelecaoNotasFiscais(pSel: string);
    procedure ResolverPendencias;
  public
    { Public declarations }
  end;

var
  FrmMovNotaFiscalPendente: TFrmMovNotaFiscalPendente;

implementation

uses UPrincipal, ULoadingNFe,
  UClassNotaFiscalEmitidaInutilizacao,
  UClassNotaFiscalEmitidaPendente,
  UClassNotaFiscalEmitidaItemSugerido;

{$R *.dfm}

procedure TFrmMovNotaFiscalPendente.AbrirManutencao;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
    TNotaFiscalEmitida.AbrirManutencaoNotaFiscalEmitida(vAcaoManutencao, ParametroAbertura);
  finally
//    FrmManNotaFiscalEmitida.Release;
  end;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
end;

procedure TFrmMovNotaFiscalPendente.actErroExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovNotaFiscalPendente.actNaoTransmitidasExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovNotaFiscalPendente.actSemRetornoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovNotaFiscalPendente.AlterarSelecaoNotasFiscais(pSel: string);
var
  registro: TBookmark;
  I: Integer;
begin
  if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Active) then
    Exit;
  registro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.GetBookmark;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  try
    with cxgrdCadastroDBTableView1.ViewData do
    begin
      for I := 0 to RowCount - 1 do
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', Rows[I].Values[cxgrdCadastroDBTableView1NF_ID.Index]);
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Edit;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString := pSel;
      end;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.GotoBookmark(registro);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.FreeBookmark(registro);
    end;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
  end;
end;

procedure TFrmMovNotaFiscalPendente.AtualizarStatus1Click(Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes('STATUS');
    TNotaFiscalEmitidaPendente.AtualizasStatusTodasNotas();
    MessageDlg('Status das Notas atualizado com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'S' ) then
  begin
    MessageDlg('Nota Fiscal Sem Retorno não pode ser alterada.' + sLineBreak + 'Para alterá-la é preciso verificar o status da mesma na Sefaz, e atualizar o status local para Não Transmitida.', mtInformation, [mbOk], 0);
    exit;
  end;
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SUBSTITUIDA.AsString = 'S' ) then
  begin
    MessageDlg('Nota Fiscal Substituída não pode ser alterada. Ela deve ser Cancelada caso exista na Sefaz ou Inutlilizada caso não exista.', mtInformation, [mbOk], 0);
    exit;
  end;
  AbrirManutencao;
end;

procedure TFrmMovNotaFiscalPendente.btnFiltrarClick(Sender: TObject);
var
  ObjNotaFiscal: TNotaFiscalEmitida;
begin
  inherited;
  ObjNotaFiscal := TNotaFiscalEmitida.Create;
  try
    case (cbbTipoData.ItemIndex) of
      0 : ObjNotaFiscal.NfTipoData := 'E';
      1 : ObjNotaFiscal.NfTipoData := 'S';
    end;

    case (cbbModelo.ItemIndex) of
      0 : ObjNotaFiscal.NfModelo := EmptyStr;
      1 : ObjNotaFiscal.NfModelo := '55';
      2 : ObjNotaFiscal.NfModelo := '65';
    end;

    ObjNotaFiscal.NFDtInicial := edtDataInicial.Date;
    ObjNotaFiscal.NFDtFinal   := edtDataFinal.Date;
    ObjNotaFiscal.NfPessoa := StrToIntDef(edtPessoa.Text, 0);
    ObjNotaFiscal.NfNaturezaOperacao := StrToIntDef(edtNatOp.Text, 0);
    cxgrdCadastroDBTableView1.DataController.DataSource := nil;
    TNotaFiscalEmitidaPendente.FiltrarNotasFiscaisPendentes(ObjNotaFiscal, MontarFiltroGrid, MontarOrderBy);
  finally
    FreeAndNil(ObjNotaFiscal);
    cxgrdCadastroDBTableView1.DataController.DataSource := DMNotaFiscalEmitida.dsLISTA_NOTA_FISCAL_PENDENTE;
  end;
end;

procedure TFrmMovNotaFiscalPendente.btnImprimirClick(Sender: TObject);
begin
  inherited;
  AbrirImpressao(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger);
end;

procedure TFrmMovNotaFiscalPendente.btnInutilizarClick(Sender: TObject);
var
  vMotivo: string;
begin
  inherited;
  try
    TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes('INUTILIZAR');

    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString = '59') then
    begin
      raise Exception.Create('Não é possível inutilizar numeração de CF-e SAT');
    end;

    vMotivo := EmptyStr;
    if not(inputQuery('Motivo Inutilização', 'Informe: ', vMotivo)) then
      exit;

    TNotaFiscalEmitidaPendente.InutilizarNotasPendentes(vMotivo);
    MessageDlg('Todas notas inutilizadas com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.btnResolverPendenciasClick(Sender: TObject);
begin
  inherited;
  // Consultar Status Sefaz
  // Transmitir todas Offline
  // Atualizar Status de todas NF-e
  // Cancelar Substituidas que tiverem transmitidas
  // Inutilizar Substituidas que não tiverem Transmitidas
  try
    TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes('VERIFICAR');
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString = '59') then
    begin
      UClassNotaFiscalSAT.TransmitirSatsPendentes();
    end
    else
      TNotaFiscalEmitidaPendente.ResolverPendencias;

    MessageDlg('Pendencias resolvidas com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.btnSairClick(Sender: TObject);
begin
  if (Self.Tag = 9) then
    Self.Close
  else
  if (Self.Owner.ClassName = 'TNFePendente') then
    Self.Close
  else
  if (Self.Owner.ClassName = 'TFrmManBalcao') then
    Self.Close
  else
  if (Self.Owner.ClassName = 'TFrmManPDV') then
    Self.Close
  else
  if (Self.Owner.ClassName = 'TFrmPdvNovo') then
    Self.Close
  else
  if (Self.Owner.ClassName = 'TFrmManBalcaoTouch') then
    Self.Close
  else
    inherited;
end;

procedure TFrmMovNotaFiscalPendente.btnTransmitirClick(Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes('TRANSMITIR');
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString = '59') then
    begin
      UClassNotaFiscalSAT.TransmitirSatsPendentes();
    end
    else
      TNotaFiscalEmitidaPendente.TransmitirNotasFiscaisPendentes(False);

    MessageDlg('Todas notas transmitidas com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovNotaFiscalPendente.btnVisualizarXMLClick(Sender: TObject);
begin
  inherited;
  try
    UClassNFe.VisualizarXML := UClassNFe.RetornarXMLNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger);
    if (UClassNFe.VisualizarXML = EmptyStr) then
      raise Exception.Create('Nota Fiscal não possui XML para ser visualizado.');
    FTDI.MostrarFormulario(TFrmAnalisarXML, True, 63);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.CarregarDadosNatOp;
var
  vObjNatOp: TNaturezaOperacao;
begin
  edtDescNatOp.Text := EmptyStr;
  if (edtNatOp.Text = EmptyStr) then
    Exit;
  vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(StrtoInt(edtNatOp.Text));
  try
    if (vObjNatOp.NopId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtNatOp.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vObjNatOp.NopEmitirReceber = 'R') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtNatOp.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    edtDescNatOp.Text := vObjNatOp.NopDescricao;
  finally
    FreeAndNil(vObjNatOp);
  end;
end;

procedure TFrmMovNotaFiscalPendente.CarregarDadospPessoa;
var
  vPessoa: TPessoa;
begin
  if (edtPessoa.Text = EmptyStr) then
  begin
    edtNomePessoa.Clear;
    Exit;
  end;
  vPessoa := UClassPessoa.RetornarDadosPessoa(StrToIntDef(edtPessoa.Text, 0));
  try
    if (vPessoa.PesId = 0) then
    begin
      edtPessoa.Clear;
      edtPessoa.SetFocus;
      raise Exception.Create('Pessoa informada não Existe');
    end;
    edtNomePessoa.Text := vPessoa.PesRSocialNome;
  finally
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmMovNotaFiscalPendente.chkSelecionarPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if chkSelecionar.Checked then
      AlterarSelecaoNotasFiscais('S')
    else
      AlterarSelecaoNotasFiscais('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.cxgrdCadastroDBTableView1MouseUp(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if (ssShift in Shift) then
      begin
          try
            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;

            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Edit;
            if DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString = 'S'then
              DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString := 'N'
            else
             DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString := 'S';
            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.post;

        finally
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
        end;
      end;
end;

procedure TFrmMovNotaFiscalPendente.edtNatOpButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassNaturezaOperacao.AbrirQueryPesquisa('A', 'E');
    FrmPesquisar := TFrmPesquisar.Create(Self, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP, 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNatOp.Text := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsString;
        CarregarDadosNatOp;
      end;
    finally
      UClassNaturezaOperacao.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.edtNatOpExit(Sender: TObject);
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

procedure TFrmMovNotaFiscalPendente.edtPessoaButtonClick(Sender: TObject);
begin
  inherited;
  UClassPessoa.AbrirQueryPesquisa('V');
  FrmPesquisar := TFrmPesquisar.Create(Self, DMPessoa.fdqryPESQUISA_PESSOA, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pessoas';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtPessoa.Text := DMPessoa.fdqryPESQUISA_PESSOAPES_ID.AsString;
        CarregarDadospPessoa;
      end;
    finally
      UClassPessoa.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.edtPessoaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadospPessoa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.FormActivate(Sender: TObject);
begin
  inherited;
  if (cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Active) then
    cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh
end;

procedure TFrmMovNotaFiscalPendente.FormDestroy(Sender: TObject);
begin
  inherited;
  TNotaFiscalEmitida.DesmarcarTodosNotasFiscais(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  TNotaFiscalEmitidaPendente.FecharNotasFiscaisPendentes;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Text := SqlPadrao;
end;

procedure TFrmMovNotaFiscalPendente.FormShow(Sender: TObject);
begin
  vNomeTabela := 'TB_NOTA_FISCAL';
  vDescricaoTabela := 'Notas Fiscais Emitidas';
  vAction:='act_Mov_Nota_Fiscal_Pendente';
  SqlPadrao := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Text;
  inherited;
  if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Active) and (TGlobal.GetInstance.EmpcNaoCarregarDados <> 'S') then
    TNotaFiscalEmitidaPendente.AbrirNotasFiscaisPendentes();
end;

procedure TFrmMovNotaFiscalPendente.ImpressoporEmail1Click(Sender: TObject);
begin
  inherited;
  EnviarEmailImpressao(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger);
end;

procedure TFrmMovNotaFiscalPendente.InutilizarFaixasdeNumeraonoutilizadas1Click(
  Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalInutilizadas.InutlizarNumeracaoInexistente();
    MessageDlg('Notas retransmitidas com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.mniAuditoria1Click(Sender: TObject);
begin
  inherited;
  AbrirAuditoriaRegistro(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger);
end;

procedure TFrmMovNotaFiscalPendente.N2Click(Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalEmitidaPendente.AtualizarNcmItemsNF(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.PreencherProdutosSugeridos1Click(
  Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalEmitidaPendente.PreencherProdutosSugeridosItensNF;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.RecalcularAjustesC195C1971Click(
  Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalEmitidaPendente.RecalcularAjustesC195NotasFiscais;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.RecalcularTotais1Click(Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalEmitida.RecalcularTotaisNF(cxgrdCadastroDBTableView1);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.RecalcularTributaodosItensdasNFs1Click(
  Sender: TObject);
begin
  inherited;
   try
    TNotaFiscalEmitidaPendente.RecalcularTributacaoNotasFiscais;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.ResolverPendencias;
begin

end;

procedure TFrmMovNotaFiscalPendente.RetransmitirSelecionadas1Click(
  Sender: TObject);
begin
  inherited;
    // Consultar Status Sefaz
  // Transmitir todas Offline
  // Atualizar Status de todas NF-e
  // Cancelar Substituidas que tiverem transmitidas
  // Inutilizar Substituidas que não tiverem Transmitidas
  try
    TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes('RETRANSMITIR');
    TNotaFiscalEmitidaPendente.RetransmitirNotasPendentes();
    MessageDlg('Notas retransmitidas com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalPendente.TransmitirOFFLINEs1Click(Sender: TObject);
begin
  inherited;
  try
    TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes('VERIFICAR');
    TNotaFiscalEmitidaPendente.TransmitirTodasOffLine;
    MessageDlg('Transmitir OFF Lines com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
