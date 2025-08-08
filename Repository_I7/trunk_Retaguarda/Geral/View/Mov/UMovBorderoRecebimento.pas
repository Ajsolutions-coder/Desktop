unit UMovBorderoRecebimento;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UMovPadrao, Vcl.Dialogs,
  cxGridDBTableView,
  Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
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
  dxPScxGridLayoutViewLnk, dxPScxExtEditorProducers, dxPScxEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  Data.DB, System.ImageList, cxButtons, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter;

type
  TFrmMovBorderoRecebimento = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1BDR_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_TOTAL_RECEBER: TcxGridDBColumn;
    Label1: TLabel;
    Label3: TLabel;
    Image2: TImage;
    Image4: TImage;
    btnConfiguracao: TBitBtn;
    cxgrdbclmnCadastroDBTableView1BDR_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    btnImprimirRecibo: TBitBtn;
    cxgrdbclmnCadastroDBTableView1BDR_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_JUROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_FECHAMENTO: TcxGridDBColumn;
    N1: TMenuItem;
    F7PrevisoBorderdeRecebimento1: TMenuItem;
    lblAberto: TLabel;
    img4: TImage;
    gridItensDBTableViewCadastroDBTableView1BDR_GERA_CREDITO: TcxGridDBColumn;
    F10TtulosProrrogado1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure btnImprimirReciboClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
    procedure F7PrevisoBorderdeRecebimento1Click(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure F10TtulosProrrogado1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
    procedure GerarRelatorio;
  end;

var
  FrmMovBorderoRecebimento: TFrmMovBorderoRecebimento;

implementation

{$R *.dfm}

uses UDMBorderoRecebimento, UManBorderoRecebimento, UClassBorderoRecebimento,
UDMBase, UFtrBorderoRecebimento, UManBorderoRecebimentoConf, UClassGlobal, UFrmManBorderoRecebimentoPrevisao;

procedure TFrmMovBorderoRecebimento.AbrirFormularioManutencao;
begin
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pString01 := EmptyStr;
    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoRecebimento.ShowModal;
  finally
    FrmManBorderoRecebimento.Release;
  end;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoRecebimento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_STATUS.AsString = 'C') then
  begin
    MessageDlg('Não é possível alterar Borderô cancelado - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_STATUS.AsString = 'A') then
  begin
    MessageDlg('Não é possível alterar Borderô Finalizado - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_FECHAMENTO.IsNull) then
  begin
    MessageDlg('Não é possível cancelar Borderô, vinculado a Fechamento de Caixa - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_STATUS.AsString = 'C') then
  begin
    MessageDlg('Borderô já cancelado - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoRecebimento.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManBorderoRecebimentoConf, frmManBorderoRecebimentoConf);
  try
    frmManBorderoRecebimentoConf.ShowModal;
  finally
    FreeAndNil(frmManBorderoRecebimentoConf);
  end;
end;

procedure TFrmMovBorderoRecebimento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoRecebimento.ShowModal;
end;

procedure TFrmMovBorderoRecebimento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassBorderoRecebimento.AbrirQueryRelBorderoRecebimento(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger);
      //Gerar Relatório
      GerarRelatorio;
    finally
      UClassBorderoRecebimento.FecharQueryRelBorderoRecebimento;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoRecebimento.btnImprimirReciboClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassBorderoRecebimento.AbrirQueryReciboPagamento(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_CLIENTE.AsInteger);
      //Gerar Relatório
      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO.AsString = 'R') then
        UClassBorderoRecebimento.ImprimirReciboPagamento
      else
        UClassBorderoRecebimento.ImprimirReciboPagamentoFast;
    finally
      UClassBorderoRecebimento.FecharQueryReciboPagamento;
      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoRecebimento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoRecebimento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoRecebimento.F10TtulosProrrogado1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManBorderoRecebimentoPrevisao, frmManBorderoRecebimentoPrevisao);
  try
    frmManBorderoRecebimentoPrevisao.vTipoBordero := 'PRORROGACAO';
    frmManBorderoRecebimentoPrevisao.ShowModal;
  finally
    FreeAndNil(frmManBorderoRecebimentoPrevisao);
  end;
end;

procedure TFrmMovBorderoRecebimento.F7PrevisoBorderdeRecebimento1Click(
  Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManBorderoRecebimentoPrevisao, frmManBorderoRecebimentoPrevisao);
  try
    frmManBorderoRecebimentoPrevisao.vTipoBordero := 'PREVISAO';
    frmManBorderoRecebimentoPrevisao.ShowModal;
  finally
    FreeAndNil(frmManBorderoRecebimentoPrevisao);
  end;
end;

procedure TFrmMovBorderoRecebimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoRecebimento.FecharQueryLista();
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrBorderoRecebimento);
  FrmMovBorderoRecebimento.Release;
  FrmMovBorderoRecebimento := nil;
end;

procedure TFrmMovBorderoRecebimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if (Key = #120) then
//  begin
//    btnImprimirRecibo.Click;
//  end;
end;

procedure TFrmMovBorderoRecebimento.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Bordero_Recebimento';
  inherited;
  Self.Height := 640;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoRecebimento, FrmFtrBorderoRecebimento);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoRecebimento.AbrirQueryConf;
  UClassBorderoRecebimento.FecharQueryLista;
  UClassBorderoRecebimento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;


procedure TFrmMovBorderoRecebimento.GerarRelatorio;
begin
  DMBorderoRecebimento.frxrprtREL_BORDERO_RECEBIMENTO.variables['vTituloRelatorio'] := QuotedStr('Listagem Borderô Recebimento');
  DMBorderoRecebimento.frxrprtREL_BORDERO_RECEBIMENTO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMBorderoRecebimento.frxrprtREL_BORDERO_RECEBIMENTO.ShowReport();
end;

end.
