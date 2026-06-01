unit UCadEmpresa;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxTextEdit, cxDropDownEdit,
  UClassEmpresa, cxCheckBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TfrmCadEmpresa = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1EMP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_RAZAO_SOCIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_CNPJ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_IE: TcxGridDBColumn;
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
  frmCadEmpresa: TfrmCadEmpresa;

implementation

{$R *.dfm}

uses UDMEmpresa, UManEmpresa;

procedure TfrmCadEmpresa.AbrirFormularioManutencao;
begin
  if (DMEmpresa.fdqryLISTA_EMPRESA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsInteger;
    FrmManEmpresa := TFrmManEmpresa.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  DMEmpresa.fdqryLISTA_EMPRESA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadEmpresa.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadEmpresa.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadEmpresa.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadEmpresa.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadEmpresa.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TfrmCadEmpresa.edtFiltroPropertiesChange(Sender: TObject);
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

procedure TfrmCadEmpresa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassEmpresa.FecharQueryLista();
  DMEmpresa.fdqryLISTA_EMPRESA.SQL.Text := SqlPadrao;
  FrmCadEmpresa.Release;
  FrmCadEmpresa := nil;
end;

procedure TfrmCadEmpresa.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Empresa';
  inherited;
  Self.Width := 890;
  // Guarda Sql Query
  SqlPadrao := DMEmpresa.fdqryLISTA_EMPRESA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassEmpresa.FecharQueryLista;
  UClassEmpresa.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
