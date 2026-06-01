unit UMovInventario;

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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox, UClassGlobal, UDMBase,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu,
  cxImageList, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TfrmMovInventario = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1INV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1INV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1INV_DATA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1INV_PERC_ESTOQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1INV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1INV_QUAL_PRECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1INV_GERAR_ACERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1INV_QUAL_ESTOQUE: TcxGridDBColumn;
    N1: TMenuItem;
    FinalizarInventrio1: TMenuItem;
    cxgrdCadastroDBTableView1INV_STATUS: TcxGridDBColumn;
    gridItensDBTableView1INV_PERC_PRECO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FinalizarInventrio1Click(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovInventario: TfrmMovInventario;

implementation

uses
  UDMInventario, UClassInventario, UManInventario, UClassFormulario, URelInventarioModeloP7;

{$R *.dfm}

procedure TfrmMovInventario.AbrirFormularioManutencao;
begin
  if (DMInventario.fdqryLISTA_INVENTARIO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMInventario.fdqryLISTA_INVENTARIOINV_ID.AsInteger;
    FrmManInventario := TFrmManInventario.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManInventario.ShowModal;
  finally
    FrmManInventario.Release;
  end;
  DMInventario.fdqryLISTA_INVENTARIO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovInventario.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovInventario.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovInventario.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelInventarioModeloP7, frmRelInventarioModeloP7);
  try
    frmRelInventarioModeloP7.edtCodInventario.Text := DMInventario.fdqryLISTA_INVENTARIOINV_ID.AsString;
    frmRelInventarioModeloP7.ShowModal;
  finally
    frmRelInventarioModeloP7.Release;
  end;
end;

procedure TfrmMovInventario.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_INVENTARIO', 'inv_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovInventario.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovInventario.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnAlterar.Enabled := (DMInventario.fdqryLISTA_INVENTARIOINV_STATUS.AsString <> 'F');
end;

procedure TfrmMovInventario.FinalizarInventrio1Click(Sender: TObject);
begin
  if (DMInventario.fdqryLISTA_INVENTARIOINV_STATUS.AsString <> 'F') then
  begin
    UClassInventario.AlterarStatusInventario(DMInventario.fdqryLISTA_INVENTARIOINV_ID.AsInteger);
    MessageDlg('Inventário FINALIZADO com sucesso.', mtInformation, [mbOK], 0);
    DMInventario.fdqryLISTA_INVENTARIO.Refresh;
  end;
end;

procedure TfrmMovInventario.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassInventario.FecharQueryLista();
end;

procedure TfrmMovInventario.FormShow(Sender: TObject);
begin
  vAction := 'act_Gerar_Inventario';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMInventario.fdqryLISTA_INVENTARIO.SQL.Text;
  UClassInventario.FecharQueryLista;
  UClassInventario.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
