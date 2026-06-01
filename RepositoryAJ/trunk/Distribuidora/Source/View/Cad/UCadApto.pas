unit UCadApto;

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
  dxSkinsdxRibbonPainter, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls,
  dxGDIPlusClasses, dxBase, cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar,
  dxSkinWXI, dxUIAClasses;

type
  TfrmCadApto = class(TFrmCadPadrao)
    gridItensDBTableViewCadastroDBTableView1AP_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_TIPO_AP: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_VALOR_DIARIA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_RAMAL: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TAP_ABREV: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_STATUS: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1AP_OCUPACAO: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actLivre: TAction;
    actOcupado: TAction;
    actManutencao: TAction;
    gridItensDBTableView1CadastroDBTableView1AP_BLOCO: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1BLOCO_DESCRICAO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure actLivreExecute(Sender: TObject);
    procedure actOcupadoExecute(Sender: TObject);
    procedure actManutencaoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadApto: TfrmCadApto;

implementation

uses
  UDMApto, UClassApto, UClassRegistroUtilizado, UManApto, UDMBase;

{$R *.dfm}

procedure TfrmCadApto.AbrirFormularioManutencao;
begin
  if (DMApto.fdqryLISTA_APTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMApto.fdqryLISTA_APTOAP_ID.AsInteger;
    frmManApto := TfrmManApto.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManApto.ShowModal;
  finally
    frmManApto.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('APARTAMENTO', DMApto.fdqryLISTA_APTOAP_ID.AsString);
  end;
  DMApto.fdqryLISTA_APTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmCadApto.actLivreExecute(Sender: TObject);
begin
  inherited;
  UClassApto.FiltrarQuery('AP_STATUS', 'L', True);
end;

procedure TfrmCadApto.actManutencaoExecute(Sender: TObject);
begin
  inherited;
  UClassApto.FiltrarQuery('AP_STATUS', 'O', True);
end;

procedure TfrmCadApto.actOcupadoExecute(Sender: TObject);
begin
  inherited;
  UClassApto.FiltrarQuery('AP_STATUS', 'O', True);
end;

procedure TfrmCadApto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadApto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadApto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadApto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadApto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassApto.FecharQueryLista();
  DMApto.fdqryLISTA_APTO.SQL.Text := SqlPadrao;
end;

procedure TfrmCadApto.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Apto';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMApto.fdqryLISTA_APTO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassApto.FecharQueryLista;
  UClassApto.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
