unit UCadEmpresa;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB, System.SysUtils,

  cxGridDBTableView,
  cxTextEdit, cxDropDownEdit,
  UClassEmpresa, cxCheckBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Vcl.ImgList, dxPSCore, dxPScxCommon, Vcl.Menus,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxGDIPlusClasses, cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, dxSkinWXI,
  dxUIAClasses, cxProgressBar;

type
  TFrmCadEmpresa = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1EMP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_RAZAO_SOCIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_CNPJ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_IE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_ENDERECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_COMPLEMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_BAIRRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_CIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_CEP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_TELEFONE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_FAX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_CELULAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_EMAIL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_CONTATO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_DT_INSTITUICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_DEMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadEmpresa: TFrmCadEmpresa;

implementation

{$R *.dfm}

uses UDMEmpresa, UManEmpresa, UClassGlobal, UPrincipal, UDMBase;

procedure TFrmCadEmpresa.AbrirFormularioManutencao;
var
  vEmpresaLogada: integer;
  vHintNFe: THintWindow;
begin
  if (vAcaoManutencao <> 'V') then
  begin

  end;

  if (DMEmpresa.fdqryLISTA_EMPRESA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    vEmpresaLogada := TGlobal.GetInstance.EmpId;
    ParametroAbertura.pInteger01 := DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsInteger;
    FrmManEmpresa := TFrmManEmpresa.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
    TGlobal.GetInstance.EmpId := vEmpresaLogada;
  end;
  DMEmpresa.fdqryLISTA_EMPRESA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadEmpresa.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadEmpresa.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadEmpresa.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadEmpresa.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadEmpresa.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadEmpresa.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'emp_fantasia';
    1: vCampo := 'emp_razao_social';
    2: vCampo := 'emp_cnpj';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassEmpresa.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadEmpresa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassEmpresa.FecharQueryLista();
  DMEmpresa.fdqryLISTA_EMPRESA.SQL.Text := SqlPadrao;
  FrmCadEmpresa.Release;
  FrmCadEmpresa := nil;
end;

procedure TFrmCadEmpresa.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Empresa';
  inherited;
  //Self.Width := 940;
  // Guarda Sql Query
  SqlPadrao := DMEmpresa.fdqryLISTA_EMPRESA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassEmpresa.FecharQueryLista;
  UClassEmpresa.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
