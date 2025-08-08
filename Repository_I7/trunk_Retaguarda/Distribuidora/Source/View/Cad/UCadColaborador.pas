unit UCadColaborador;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer, Data.DB, System.SysUtils,
  cxGridDBTableView, cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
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
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmCadColaborador = class(TFrmCadPadrao)
    ilColaborador: TImageList;
    cxgrdCadastroDBTableView1COL_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_FUNCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_STATUS: TcxGridDBColumn;
    bvl1: TBevel;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure AbrirFormularioManutencao;
    procedure actTodosExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCadColaborador: TFrmCadColaborador;

implementation

{$R *.dfm}

uses UDMColaborador, UClassRegistroUtilizado, UManColaborador, UClassColaborador;

procedure TFrmCadColaborador.AbrirFormularioManutencao;
begin
  if (DMColaborador.fdqryLISTA_COLABORADOR.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'COLABORADOR', DMColaborador.fdqryLISTA_COLABORADORCOL_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('COLABORADOR', DMColaborador.fdqryLISTA_COLABORADORCOL_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMColaborador.fdqryLISTA_COLABORADORCOL_ID.AsInteger;
    FrmManColaborador := TFrmManColaborador.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('COLABORADOR', DMColaborador.fdqryLISTA_COLABORADORCOL_ID.AsString);
  end;
  DMColaborador.fdqryLISTA_COLABORADOR.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadColaborador.actAtivoExecute(Sender: TObject);
begin
  inherited;
  UClassColaborador.FiltrarQuery('COL_STATUS', 'A', True);
end;

procedure TFrmCadColaborador.actInativoExecute(Sender: TObject);
begin
  inherited;
  UClassColaborador.FiltrarQuery('COL_STATUS', 'I', True);
end;

procedure TFrmCadColaborador.actTodosExecute(Sender: TObject);
begin
  inherited;
   UClassColaborador.FiltrarQuery('COL_STATUS', EmptyStr, True);
end;

procedure TFrmCadColaborador.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadColaborador.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadColaborador.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadColaborador.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadColaborador.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TFrmCadColaborador.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'col_nome';
    1: vCampo := 'col_apelido';
    2: vCampo := 'col_id';
    3: vCampo := 'col_cpf';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassColaborador.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadColaborador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassColaborador.FecharQueryLista();
  DMColaborador.fdqryLISTA_COLABORADOR.SQL.Text := SqlPadrao;
  FrmCadColaborador.Release;
  FrmCadColaborador := nil;
end;

procedure TFrmCadColaborador.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Colaborador';
  inherited;
 // Self.Height := 500;
  Self.Width := 820;
  // Guarda Sql Query
  SqlPadrao := DMColaborador.fdqryLISTA_COLABORADOR.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassColaborador.FecharQueryLista;
  UClassColaborador.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
