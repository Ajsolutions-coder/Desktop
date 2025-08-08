unit UCadTecnico;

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
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinscxPCPainter,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, dxPSCore, dxPScxCommon, Vcl.Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadTecnico = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1TEC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TEC_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TEC_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TEC_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TEC_STATUS: TcxGridDBColumn;
    ilTecnico: TImageList;
    bvl1: TBevel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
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
  FrmCadTecnico: TFrmCadTecnico;

implementation

{$R *.dfm}

uses UDMTecnico, UClassTecnico, UManTecnico;

procedure TFrmCadTecnico.AbrirFormularioManutencao;
begin
  if (DMTecnico.fdqryLISTA_TECNICO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMTecnico.fdqryLISTA_TECNICOTEC_ID.AsInteger;
    FrmManTecnico := TFrmManTecnico.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManTecnico.ShowModal;
  finally
    FrmManTecnico.Release;
  end;
  DMTecnico.fdqryLISTA_TECNICO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadTecnico.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTecnico.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTecnico.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTecnico.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTecnico.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TFrmCadTecnico.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'tec_nome';
    1: vCampo := 'tec_apelido';
    2: vCampo := 'tec_id';
    3: vCampo := 'tec_cpf';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassTecnico.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadTecnico.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassTecnico.FecharQueryLista();
  DMTecnico.fdqryLISTA_TECNICO.SQL.Text := SqlPadrao;
  FrmCadTecnico.Release;
  FrmCadTecnico := nil;
end;

procedure TFrmCadTecnico.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Tecnico';
  inherited;
 // Self.Height := 500;
  Self.Width := 815;
  // Guarda Sql Query
  SqlPadrao := DMTecnico.fdqryLISTA_TECNICO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassTecnico.FecharQueryLista;
  UClassTecnico.AbrirQueryLista();
  edtFiltro.SetFocus;

end;

end.
