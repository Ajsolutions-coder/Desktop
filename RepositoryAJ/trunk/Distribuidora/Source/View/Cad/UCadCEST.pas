unit UCadCEST;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.ImgList, dxPSCore,
  dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar,
  dxSkinWXI, dxUIAClasses;

type
  TFrmCadCEST = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1CEST_CODIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CEST_NCM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CEST_DESCRICAO: TcxGridDBColumn;
    btnAtualizarNCM: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAtualizarNCMClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFrmularioManutencao;
  public
    { Public declarations }
  end;

var
  FrmCadCEST: TFrmCadCEST;

implementation

{$R *.dfm}

uses UDMCest, UClassCEST, UManCEST, UClassGlobal;

procedure TFrmCadCEST.AbrirFrmularioManutencao;
begin
  if (DMCEST.fdqryLISTA_CEST.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMCEST.fdqryLISTA_CESTCEST_CODIGO.AsString;
    ParametroAbertura.pString02 := DMCEST.fdqryLISTA_CESTCEST_NCM.AsString;
    FrmManCest := TFrmManCest.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCest.ShowModal;
  finally
    FrmManCest.Release;
  end;
  DMCEST.fdqryLISTA_CEST.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadCEST.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFrmularioManutencao;
end;

procedure TFrmCadCEST.btnAtualizarNCMClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Esse processo irá atualizar o campo CEST de todos os produtos de acordo com seu NCM. ' + sLineBreak + 'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    vHint := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO CEST DOS PRODUTOS...', 0);
    try
      UClassCEST.AtualizarCESTProdutos;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;


procedure TFrmCadCEST.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFrmularioManutencao;
end;

procedure TFrmCadCEST.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFrmularioManutencao;
end;

procedure TFrmCadCEST.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFrmularioManutencao;
end;

procedure TFrmCadCEST.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCEST.FecharQueryLista();
  DMCEST.fdqryLISTA_CEST.SQL.Text := SqlPadrao;
  FrmCadCEST.Release;
  FrmCadCEST := nil;
end;

procedure TFrmCadCEST.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F9) and (btnAtualizarNCM.Enabled) then
  begin
    btnAtualizarNCM.Click;
  end;
end;

procedure TFrmCadCEST.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_CEST';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMCEST.fdqryLISTA_CEST.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassCEST.FecharQueryLista;
  UClassCEST.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
