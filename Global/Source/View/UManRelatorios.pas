unit UManRelatorios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, Vcl.ExtCtrls,
  Vcl.Imaging.jpeg, TDI, VisualizaImagensDasGuiasAbertas, UPrincipal,
  JvExControls, JvGradient, cxGraphics,
  cxControls, cxScrollBox, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, JvGIF, Vcl.StdCtrls, UDMBase, Vcl.Menus,
  cxContainer, cxEdit, cxStyles, cxCustomData, Data.DB, cxDBData, Vcl.ComCtrls,
  dxCore, cxDateUtils, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxImageComboBox, dxLayoutControlAdapters,
  dxLayoutcxEditAdapters, dxLayoutContainer, cxCurrencyEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxMaskEdit, cxCalendar, cxGridLevel,
  cxGridChartView, cxGridDBChartView, cxClasses, cxGridCustomView, cxGrid,
  cxTextEdit, cxDBEdit, cxButtons, dxLayoutControl, dxLayoutLookAndFeels, DateUtils,
  VCLTee.TeEngine, VCLTee.DBChart, VCLTee.TeeDBCrossTab, dxSkinscxPCPainter, ACBrUtil,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, Vcl.ToolWin, JvExExtCtrls, JvExtComponent, JvRollOut,
  System.ImageList, Vcl.ImgList, TDBXTreeRelatorio, dxSkinWXI, dxUIAClasses,
  Vcl.Mask, JvExMask, JvToolEdit, cxButtonEdit, System.Actions, Vcl.ActnList,
  UManPadrao, cxCheckBox, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons,
  UnitfrmGeradorSQL, dxBarBuiltInMenu, cxPC;

type
  TfrmManRelatorios = class(TFrmManPadrao)
    ilTreeView: TImageList;
    il_rel: TImageList;
    imglst_rel: TImageList;
    tmr_VerificaRel: TTimer;
    btnLimpar: TcxButton;
    btnRefresh: TcxButton;
    btnBuscar: TcxButton;
    btnIncluir: TcxButton;
    pnlArvoreRelatorio: TJvRollOut;
    tlb1: TToolBar;
    btnRecolher: TToolButton;
    btnExpandir: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure tmr_VerificaRelTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnRecolherClick(Sender: TObject);
    procedure btnExpandirClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
    Tree_PastaRelatorio: TDBXTreeRel;

    procedure MostraRelatorios(Sender: TObject);

    procedure TreeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TreeKeyPress(Sender: TObject; var Key: Char);

  public
    { Public declarations }

    procedure ConstruirArvoreRelatorios(Filtro: String = '');
    procedure CliqueArvoreRel(Sender: TObject);
    procedure ArvoreKeyPress(Sender: TObject; var Key: Char);
    procedure CliqueArvoreRelHint(Sender: TObject);

    var
      ModificouRelatorios: Boolean;
  end;

var
  frmManRelatorios: TfrmManRelatorios;

implementation

uses
  UClassGlobal, UDMGeradorRelatorios, UGeradorRelatorio, UnitfrmGeradorRelatorio,
  UClassFormulario, UPrincipalNovo;

{$R *.dfm}

{ TfrmManRelatorios }

procedure TfrmManRelatorios.ArvoreKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
    UGeradorRelatorio.AbreRelatorio(Tree_PastaRelatorio.Selected.StateIndex);
end;

procedure TfrmManRelatorios.btnBuscarClick(Sender: TObject);
var
  Filtro: String;
begin
  LockWindowUpdate(Self.Handle);
  try
    InputQuery('Filtar Relatório', 'Relatório: ', Filtro);
    if filtro <> '' then
       ConstruirArvoreRelatorios(Filtro);
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TfrmManRelatorios.btnExpandirClick(Sender: TObject);
begin
  inherited;
  LockWindowUpdate(Self.Handle);
  try
    Tree_PastaRelatorio.FullExpand;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TfrmManRelatorios.btnFecharClick(Sender: TObject);
begin
  inherited;
  // BUG #7 corrigido: usa 'is' em vez de comparar ClassName por string,
  // alem de verificar se Parent esta atribuido.
  try
    if Assigned(Self.Parent) and (Self.Parent is TcxTabSheet) then
    begin
      keybd_event(27, 0, KEYEVENTF_EXTENDEDKEY, 0);
      keybd_event(27, 0, KEYEVENTF_KEYUP, 0);
    end
    else
      Close;
  except
    Close;
  end;
end;

procedure TfrmManRelatorios.btnIncluirClick(Sender: TObject);
begin
  inherited;
  FrmPrincipalNovo.act_Rel_GeradorExecute(Sender);
end;

procedure TfrmManRelatorios.btnLimparClick(Sender: TObject);
begin
  inherited;
  LockWindowUpdate(Self.Handle);
  try
    ConstruirArvoreRelatorios;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TfrmManRelatorios.btnRecolherClick(Sender: TObject);
begin
  inherited;
  LockWindowUpdate(Self.Handle);
  try
    Tree_PastaRelatorio.Select(Tree_PastaRelatorio.Items.GetFirstNode,[]);
    Tree_PastaRelatorio.FullCollapse;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TfrmManRelatorios.btnRefreshClick(Sender: TObject);
begin
  inherited;
  LockWindowUpdate(Self.Handle);
  try
    ConstruirArvoreRelatorios;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TfrmManRelatorios.CliqueArvoreRel(Sender: TObject);
begin
  UGeradorRelatorio.AbreRelatorio(Tree_PastaRelatorio.Selected.StateIndex);
end;

procedure TfrmManRelatorios.CliqueArvoreRelHint(Sender: TObject);
begin
  Tree_PastaRelatorio.hint :=  IntToStr(Tree_PastaRelatorio.Selected.StateIndex);
end;

procedure TfrmManRelatorios.ConstruirArvoreRelatorios(Filtro: String);
var
  vTreeAntiga: TDBXTreeRel;
begin
  Screen.Cursor := crSQLWait;
  try
    if Assigned(Tree_PastaRelatorio) then
    begin
      vTreeAntiga := Tree_PastaRelatorio;
      Tree_PastaRelatorio := nil;

      try
        vTreeAntiga.OnDblClick := nil;
        vTreeAntiga.OnKeyPress := nil;
        vTreeAntiga.OnClick    := nil;
        vTreeAntiga.Images     := nil;
        vTreeAntiga.StateImages := nil;
        vTreeAntiga.Parent     := nil;

        FreeAndNil(vTreeAntiga);
      except
        on E: Exception do
        begin
          // Evita quebrar a tela caso a árvore antiga já esteja inválida
        end;
      end;
    end;

    Tree_PastaRelatorio := TDBXTreeRel.Create(Self);
    Tree_PastaRelatorio.Parent := pnlArvoreRelatorio;
    Tree_PastaRelatorio.Align := alClient;
    Tree_PastaRelatorio.Connection := DMBase.fdconBase;
    Tree_PastaRelatorio.Transaction := DMGeradorRelatorios.fdtrnsRel;
    Tree_PastaRelatorio.Tabela := 'RELATORIOPASTA';
    Tree_PastaRelatorio.Filtro := Filtro;
    Tree_PastaRelatorio.MostrarRelatorios := True;
    Tree_PastaRelatorio.MostrarInvisivel := False;
    Tree_PastaRelatorio.Images := il_rel;
    Tree_PastaRelatorio.ShowHint := True;

    Tree_PastaRelatorio.BuildTree('Pasta dos Relatórios');

    Tree_PastaRelatorio.BringToFront;
    Tree_PastaRelatorio.ReadOnly := True;
    Tree_PastaRelatorio.Font.Size := 10;
    Tree_PastaRelatorio.OnDblClick := CliqueArvoreRel;
    Tree_PastaRelatorio.OnKeyPress := ArvoreKeyPress;
    Tree_PastaRelatorio.OnClick := CliqueArvoreRelHint;

    if Assigned(btnExpandir) and btnExpandir.Enabled then
      btnExpandir.Click;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmManRelatorios.FormCreate(Sender: TObject);
begin
  inherited;
  pnlArvoreRelatorio.Expand;
  ConstruirArvoreRelatorios;
end;

procedure TfrmManRelatorios.FormShow(Sender: TObject);
begin
  Acao := 'V';
  inherited;
  pgcManutencao.Visible := False;
  pnlDados.Enabled := True;
end;

procedure TfrmManRelatorios.MostraRelatorios(Sender: TObject);
var
  Item: TListItem;
begin
  if (assigned(Tree_PastaRelatorio.Selected)) and
    (Tree_PastaRelatorio.Selected.text <> 'Pasta dos Relatórios')
  then
  begin
    DMGeradorRelatorios.fdqry_relatorios.close;
    DMGeradorRelatorios.fdqry_relatorios.ParamByName('pastamae').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
    DMGeradorRelatorios.fdqry_relatorios.Open;
    while not DMGeradorRelatorios.fdqry_relatorios.eof do
    begin
    end;
  end;
end;

procedure TfrmManRelatorios.tmr_VerificaRelTimer(Sender: TObject);
begin
  inherited;
  tmr_VerificaRel.Enabled := False;
  btnLimparClick(Self);
end;

procedure TfrmManRelatorios.TreeKeyPress(Sender: TObject; var Key: Char);
begin
  MostraRelatorios(Sender);
end;

procedure TfrmManRelatorios.TreeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  MostraRelatorios(Sender);
end;

end.

