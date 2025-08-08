unit UCadContaBancaria;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList, cxButtons,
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
  dxSkinsdxRibbonPainter, System.SysUtils, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadContaBancaria = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CBC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_DT_ABERTURA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_TITULAR: TcxGridDBColumn;
    bvl1: TBevel;
    gridItensDBTableView1VALOR_SALDO: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadContaBancaria: TFrmCadContaBancaria;

implementation

{$R *.dfm}

uses UDMContaBancaria, UClassContaBancaria, UManContaBancaria, URelConcilicacaoBancaria, UDMBase;

procedure TFrmCadContaBancaria.AbrirFormularioManutencao;
begin
  if (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_BANCO.AsString;
    ParametroAbertura.pString02 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
    ParametroAbertura.pString03 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
    FrmManContaBancaria := TFrmManContaBancaria.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManContaBancaria.ShowModal;
  finally
    FrmManContaBancaria.Release;
  end;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadContaBancaria.actAtivoExecute(Sender: TObject);
begin
  inherited;
  UClassContaBancaria.FiltrarQuery('CBC_STATUS', 'A', True);
end;

procedure TFrmCadContaBancaria.actInativoExecute(Sender: TObject);
begin
  inherited;
  UClassContaBancaria.FiltrarQuery('CBC_STATUS', 'I', True);
end;

procedure TFrmCadContaBancaria.actTodosExecute(Sender: TObject);
begin
  inherited;
  UClassContaBancaria.FiltrarQuery('CBC_STATUS', EmptyStr, True);
end;

procedure TFrmCadContaBancaria.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelConcilicacaoBancaria, frmRelConcilicacaoBancaria);
  try
    frmRelConcilicacaoBancaria.ShowModal;
  finally
    FreeAndNil(frmRelConcilicacaoBancaria);
  end;
end;

procedure TFrmCadContaBancaria.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassContaBancaria.FecharQueryLista();
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Text := SqlPadrao;
end;

procedure TFrmCadContaBancaria.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Conta_Bancaria';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassContaBancaria.FecharQueryLista;
  UClassContaBancaria.AbrirQueryLista();
  edtFiltro.SetFocus;

end;

end.

