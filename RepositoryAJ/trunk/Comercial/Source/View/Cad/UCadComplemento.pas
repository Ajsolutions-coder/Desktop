unit UCadComplemento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMComplemento, UCadPadrao, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UDMBase, cxImageComboBox,
  dxGDIPlusClasses, UClassComplemento, UClassRegistroUtilizado, UManComplemento,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadComplemento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_VALOR: TcxGridDBColumn;
    bvl1: TBevel;
    actmgrLegenda: TActionManager;
    actAdicionar: TAction;
    actRetirar: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure actAdicionarExecute(Sender: TObject);
    procedure actRetirarExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
  public
    { Public declarations }
  end;

var
  FrmCadComplemento: TFrmCadComplemento;

implementation

{$R *.dfm}

procedure TFrmCadComplemento.AbrirFormularioManutencao;
begin
  if (DMComplemento.fdqryLISTA_COMPLEMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'COMPLEMENTO', DMComplemento.fdqryLISTA_COMPLEMENTOCOM_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('COMPLEMENTO', DMComplemento.fdqryLISTA_COMPLEMENTOCOM_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMComplemento.fdqryLISTA_COMPLEMENTOCOM_ID.AsInteger;
    FrmManComplemento := TFrmManComplemento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManComplemento.ShowModal;
  finally
    FrmManComplemento.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('COMPLEMENTO', DMComplemento.fdqryLISTA_COMPLEMENTOCOM_ID.AsString);
  end;
  DMComplemento.fdqryLISTA_COMPLEMENTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadComplemento.actAdicionarExecute(Sender: TObject);
begin
  inherited;
  UClassComplemento.FiltrarQuery('COM_STATUS', 'A', True);
end;

procedure TFrmCadComplemento.actInativoExecute(Sender: TObject);
begin
  inherited;
  UClassComplemento.FiltrarQuery('COM_STATUS', 'I', True);
end;

procedure TFrmCadComplemento.actRetirarExecute(Sender: TObject);
begin
  inherited;
  UClassComplemento.FiltrarQuery('COM_STATUS', 'R', True);
end;

procedure TFrmCadComplemento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComplemento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComplemento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComplemento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComplemento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassComplemento.FecharQueryLista();
  DMComplemento.fdqryLISTA_COMPLEMENTO.SQL.Text := SqlPadrao;
  FrmCadComplemento.Release;
  FrmCadComplemento := nil;
end;

procedure TFrmCadComplemento.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Complemento';
  inherited;

  // Guarda Sql Query
  SqlPadrao := DMComplemento.fdqryLISTA_COMPLEMENTO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassComplemento.FecharQueryLista;
  UClassComplemento.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
