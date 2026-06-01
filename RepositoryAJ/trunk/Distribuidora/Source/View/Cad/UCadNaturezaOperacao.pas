unit UCadNaturezaOperacao;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPSCore, dxPScxCommon, Vcl.Menus,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar,
  dxSkinWXI, dxUIAClasses, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmCadNaturezaOperacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1NOP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_STATUS: TcxGridDBColumn;
    bvl1: TBevel;
    cxgrdCadastroDBTableView1CFOPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    actnmngrLegenda: TActionManager;
    actAtivo: TAction;
    actInativo: TAction;
    cxgrdCadastroDBTableView1NOP_EMITIR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESTINATARIO_REMETENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_GERA_FINANCEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_MOVIMENTA_ESTOQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_MENSAGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CFOP_GRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CONTA_CREDITO_AVISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CONTA_CREDITO_APRAZO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CONTA_CREDITO_CARTAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CONTA_DEBITO_AVISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CONTA_DEBITO_APRAZO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CONTA_DEBITO_CARTAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CALCULA_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_PADRAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_EXPORTAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_ALIQ_CREDITO_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_PEDIR_LIBERACAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadNaturezaOperacao: TFrmCadNaturezaOperacao;

implementation

{$R *.dfm}

uses UDMNaturezaOperacao, UClassNaturezaOperacao, UManNaturezaOperacao,
  UClassRegistroUtilizado, UDMBase;

procedure TFrmCadNaturezaOperacao.AbrirFormularioManutencao;
begin
  if (DMNaturezaOperacao.fdqryLISTA_NAT_OP.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'NATUREZA OPERACAO', DMNaturezaOperacao.fdqryLISTA_NAT_OPNOP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('NATUREZA OPERACAO', DMNaturezaOperacao.fdqryLISTA_NAT_OPNOP_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMNaturezaOperacao.fdqryLISTA_NAT_OPNOP_ID.AsInteger;
    ParametroAbertura.pString05  := 'act_Cad_Natureza_Operacao';
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('NATUREZA OPERACAO', DMNaturezaOperacao.fdqryLISTA_NAT_OPNOP_ID.AsString);
  end;
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadNaturezaOperacao.actAtivoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadNaturezaOperacao.actInativoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadNaturezaOperacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNaturezaOperacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNaturezaOperacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNaturezaOperacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNaturezaOperacao.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadNaturezaOperacao.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'nop_descricao';
//    1: vCampo := 'nop_descricao_nf';
//    2: vCampo := 'pnop_id';
//  end;
//  vValor := edtFiltro.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassNaturezaOperacao.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadNaturezaOperacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassNaturezaOperacao.FecharQueryLista();
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Text := SqlPadrao;
//  FrmCadNaturezaOperacao.Release;
//  FrmCadNaturezaOperacao := nil;
end;

procedure TFrmCadNaturezaOperacao.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Natureza_Operacao';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassNaturezaOperacao.FecharQueryLista;
  UClassNaturezaOperacao.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
