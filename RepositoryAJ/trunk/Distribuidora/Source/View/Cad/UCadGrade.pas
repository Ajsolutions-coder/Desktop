unit UCadGrade;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer, Data.DB, cxGridDBTableView, cxCheckBox, cxTextEdit,
  cxDropDownEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxGridCustomTableView, cxGridTableView, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadGrade = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1GRA_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRA_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadGrade: TFrmCadGrade;

implementation

{$R *.dfm}

uses UDMGrade, UClassGrade, UClassRegistroUtilizado, UClassGlobal, UManGrade;

procedure TFrmCadGrade.AbrirFormularioManutencao;
begin
  if (DMGrade.fdqryLISTA_GRADE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'GRADE', DMGrade.fdqryLISTA_GRADEGRA_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('GRADE', DMGrade.fdqryLISTA_GRADEGRA_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMGrade.fdqryLISTA_GRADEGRA_ID.AsInteger;
    FrmManGrade := TFrmManGrade.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManGrade.ShowModal;
  finally
    FrmManGrade.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('GRADE', DMGrade.fdqryLISTA_GRADEGRA_ID.AsString);
  end;
  DMGrade.fdqryLISTA_GRADE.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadGrade.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadGrade.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadGrade.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadGrade.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadGrade.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassGrade.FecharQueryLista();
  DMGrade.fdqryLISTA_GRADE.SQL.Text := SqlPadrao;
end;

procedure TFrmCadGrade.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Grade';
  inherited;
  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMGrade.fdqryLISTA_GRADE.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassGrade.FecharQueryLista;
  UClassGrade.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
