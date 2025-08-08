unit UCadAgencia;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadAgencia = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1BCA_CODIGO_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCA_CODIGO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCA_NOME_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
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
  FrmCadAgencia: TFrmCadAgencia;

implementation

{$R *.dfm}

uses UDMAgencia, UClassAgencia, UManAgencia;

procedure TFrmCadAgencia.AbrirFormularioManutencao;
begin
  if (DMAgencia.fdqryLISTA_AGENCIA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMAgencia.fdqryLISTA_AGENCIABCA_CODIGO_BANCO.AsString;
    ParametroAbertura.pString02 := DMAgencia.fdqryLISTA_AGENCIABCA_CODIGO_AGENCIA.AsString;
    FrmManAgencia := TFrmManAgencia.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManAgencia.ShowModal;
  finally
    FrmManAgencia.Release;
  end;
  DMAgencia.fdqryLISTA_AGENCIA.Refresh;
end;

procedure TFrmCadAgencia.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadAgencia.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadAgencia.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadAgencia.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadAgencia.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadAgencia.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'bca_nome_agencia';
//    1: vCampo := 'bca_codigo_agencia';
//    2: vCampo := 'bco_nome_banco';
//    3: vCampo := 'bca_codigo_banco';
//  end;
//  vValor := edtPesquisa.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassAgencia.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadAgencia.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassAgencia.FecharQueryLista();
  DMAgencia.fdqryLISTA_AGENCIA.SQL.Text := SqlPadrao;
//  FrmCadAgencia.Release;
//  FrmCadAgencia := nil;
end;

procedure TFrmCadAgencia.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Agencia';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMAgencia.fdqryLISTA_AGENCIA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassAgencia.FecharQueryLista;
  UClassAgencia.AbrirQueryLista();
end;

end.
