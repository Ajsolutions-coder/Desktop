unit UMovMovimentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  Vcl.ImgList, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  cxButtons, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  cxProgressBar, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovMovimentoCaixa = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    ilMovimentoCaixa: TImageList;
    cxgrdbclmnCadastroDBTableView1MOV_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_FECHAMENTO: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    actBloqueado: TAction;
    cxgrdbclmnCadastroDBTableView1MOV_PACIENTE: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnImprimirClick(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure actBloqueadoExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovMovimentoCaixa: TFrmMovMovimentoCaixa;

implementation

{$R *.dfm}

uses UDMMovimentoCaixa, UFtrMovimentoCaixa, UClassMovimentoCaixa,
  UClassRegistroUtilizado, UManMovimentoCaixa, UClassGlobal, URelPlanoContas, UDMBase, URelMovimentoCaixa;

procedure TFrmMovMovimentoCaixa.AbrirFormularioManutencao;
begin
  if (DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'MOVIMENTO CAIXA', DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXAMOV_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('MOVIMENTO CAIXA', DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXAMOV_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXAMOV_ID.AsInteger;
    FrmManMovimentoCaixa := TFrmManMovimentoCaixa.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManMovimentoCaixa.ShowModal;
  finally
    FrmManMovimentoCaixa.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('MOVIMENTO CAIXA', DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXAMOV_ID.AsString);
  end;
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovMovimentoCaixa.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovMovimentoCaixa.actBloqueadoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovMovimentoCaixa.actExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovMovimentoCaixa.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoCaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoCaixa.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoCaixa.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrMovimentoCaixa.ShowModal;
end;

procedure TFrmMovMovimentoCaixa.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelMovimentoCaixa, frmRelMovimentoCaixa);
  try
    frmRelMovimentoCaixa.ShowModal;
  finally
    FreeAndNil(frmRelMovimentoCaixa);
  end;
end;

procedure TFrmMovMovimentoCaixa.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_MOVIMENTO_CAIXA', 'mov_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovMovimentoCaixa.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoCaixa.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_STATUS.AsString <> 'C';
  btnAlterar.Enabled := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_STATUS.AsString <> 'C';
end;

procedure TFrmMovMovimentoCaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//   UClassMovimentoCaixa.FecharQueryLista();
end;

procedure TFrmMovMovimentoCaixa.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Text := SqlPadrao;
  UClassMovimentoCaixa.FecharQueryLista;
end;

procedure TFrmMovMovimentoCaixa.FormResize(Sender: TObject);
begin
  inherited;
  try
    DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Refresh;
  except

  end;
end;

procedure TFrmMovMovimentoCaixa.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Movimento_Caixa';

  inherited;
  // Guarda Sql Query
  SqlPadrao := DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrMovimentoCaixa, FrmFtrMovimentoCaixa);
  // Abrir a Query que apresenta os dados no GRID
  UClassMovimentoCaixa.FecharQueryLista;
  UClassMovimentoCaixa.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
