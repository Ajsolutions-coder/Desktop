unit UCadImpressoes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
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
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxTextEdit,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls,
  cxCheckBox, UClassImpressoes, dxDateRanges, dxBarBuiltInMenu, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, System.ImageList,
  Vcl.ImgList, cxImageList, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, Vcl.Buttons,
  cxProgressBar, UCadPadrao;

type
  TFrmCadImpressoes = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1IMP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_ARQUIVO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REL_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_PRINCIPAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_DESCRICAO_TELA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_USUARIO_ADM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME_ADM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOME_PASTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_TODOS: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
    var
      vTela, vDescricaoTela: String;
  end;

var
  FrmCadImpressoes: TFrmCadImpressoes;

implementation

{$R *.dfm}

uses UDMImpressoes, UManImpressoes, UClassGlobal;

procedure TFrmCadImpressoes.AbrirManutencao;
begin
  if (DMImpressoes.fdqryLISTA_IMPRESSAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMImpressoes.fdqryLISTA_IMPRESSAOIMP_ID.AsInteger;
    ParametroAbertura.pString01 := vTela;
    ParametroAbertura.pString02 := vDescricaoTela;
    FrmManImpressoes := TFrmManImpressoes.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManImpressoes.ShowModal;
  finally
    FrmManImpressoes.Release;
  end;
  if DMImpressoes.fdqryLISTA_IMPRESSAO.Active then
     DMImpressoes.fdqryLISTA_IMPRESSAO.Refresh;
end;

procedure TFrmCadImpressoes.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressoes.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressoes.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    UClassImpressoes.FiltrarQuery(vTela, MontarFiltroGrid, MontarOrderBy);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmCadImpressoes.btnImprimirClick(Sender: TObject);
begin
  inherited;
  AbrirImpressao(DMImpressoes.fdqryLISTA_IMPRESSAOIMP_ID.AsInteger);
end;

procedure TFrmCadImpressoes.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressoes.btnSairClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmCadImpressoes.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressoes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassImpressoes.FecharQueryLista();
  DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Text := SqlPadrao;
end;

procedure TFrmCadImpressoes.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_ESCAPE) then
    btnSair.Click;
end;

procedure TFrmCadImpressoes.FormShow(Sender: TObject);
begin
  vAction:='act_Sis_Impressoes';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassImpressoes.FecharQueryLista;
  UClassImpressoes.AbrirQueryLista(vTela);
  cxgrdCadastroDBTableView1.DataController.Groups.FullExpand;
  SetForegroundWindow(Handle);
end;

end.
