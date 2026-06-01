unit UMovBorderoPagamento;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,

  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  Vcl.Menus, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  cxButtons, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, UMovPadrao,
  cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, UClassGlobal, cxCheckBox, dxSkinWXI, dxUIAClasses;

type
  TFrmMovBorderoPagamento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1BDP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_FORNECEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_CHEQUE_EMITIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_TOTAL_PAGAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_PAGO_DINHEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_PAGO_CHEQUE_REC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDP_VALOR_PAGO_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    ilBorderoPagamento: TImageList;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_CARTAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_FECHAMENTO: TcxGridDBColumn;
    btnComprovante: TBitBtn;
    btnConfiguracao: TBitBtn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_DESCONTO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  FrmMovBorderoPagamento: TFrmMovBorderoPagamento;
  Permissao: TPermissao;

implementation

{$R *.dfm}

uses UDMBorderoPagamento, UManBorderoPagamento, UFtrBorderoPagamento,
  UClassBorderoPagamento, UManBorderoPagamentoConf;

{ TFrmMovBorderoPagamento }

procedure TFrmMovBorderoPagamento.AbrirFormularioManutencao;
begin
  if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoPagamento.fdqryLISTA_BORDERO_PAGBDP_ID.AsInteger;
    FrmManBorderoPagamento := TFrmManBorderoPagamento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoPagamento.ShowModal;
  finally
    FrmManBorderoPagamento.Release;
  end;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoPagamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAGBDP_FECHAMENTO.IsNull) then
  begin
    MessageDlg('Não é possível cancelar Borderô, vinculado a Fechamento de Caixa - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoPagamento.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManBorderoPagamentoConf, frmManBorderoPagamentoConf);
  try
    frmManBorderoPagamentoConf.ShowModal;
  finally
    FreeAndNil(frmManBorderoPagamentoConf);
  end;
  UClassBorderoPagamento.AbrirQueryConf;
end;

procedure TFrmMovBorderoPagamento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoPagamento.ShowModal;
end;

procedure TFrmMovBorderoPagamento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassBorderoPagamento.AbrirQueryRelatorioBorderoPagamento(DMBorderoPagamento.fdqryLISTA_BORDERO_PAGBDP_ID.AsInteger);
      //Gerar Relatório
      GerarRelatorio;
    finally
      UClassBorderoPagamento.FecharQueryRelatorioBorderoPagamento;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoPagamento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoPagamento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoPagamento.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled :=  (Permissao.pCancelar = 'S') and (DMBorderoPagamento.fdqryLISTA_BORDERO_PAGBDP_STATUS.AsString = 'A');
end;

procedure TFrmMovBorderoPagamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoPagamento.FecharQueryLista();
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Text := SqlPadrao;
end;

procedure TFrmMovBorderoPagamento.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Mov_Bordero_Pagamento';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoPagamento, FrmFtrBorderoPagamento);
  UClassBorderoPagamento.AbrirQueryConf;
  UClassBorderoPagamento.FecharQueryLista;
  UClassBorderoPagamento.AbrirQueryLista();
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovBorderoPagamento.GerarRelatorio;
begin
  DMBorderoPagamento.frxrprtREL_BORDERO_PAGAMENTO.variables['vTituloRelatorio'] := QuotedStr('Listagem Borderô Pagamento');
  DMBorderoPagamento.frxrprtREL_BORDERO_PAGAMENTO.variables['vDescFiltros']     := QuotedStr('Borderô número: ' + DMBorderoPagamento.fdqryLISTA_BORDERO_PAGBDP_ID.AsString);
  DMBorderoPagamento.frxrprtREL_BORDERO_PAGAMENTO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMBorderoPagamento.frxrprtREL_BORDERO_PAGAMENTO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
  DMBorderoPagamento.frxrprtREL_BORDERO_PAGAMENTO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                   '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                   '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
  DMBorderoPagamento.frxrprtREL_BORDERO_PAGAMENTO.ShowReport();
end;

end.
