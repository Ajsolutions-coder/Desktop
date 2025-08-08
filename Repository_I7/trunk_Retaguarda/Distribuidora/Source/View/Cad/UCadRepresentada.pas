unit UCadRepresentada;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,  Winapi.Windows,
  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TFrmCadRepresentada = class(TFrmCadPadrao)
    ilVendedor: TImageList;
    bvl1: TBevel;
    cxgrdbclmnCadastroDBTableView1REP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_TIPO_PESSOA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_IE_RG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_ENDERECO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_BAIRRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_CIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_CEP: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_TELEFONE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_FAX: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_CELULAR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_EMAIL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_CONTATO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_DT_CADASTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_DT_INSTITUICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REP_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    btnReceber: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadRepresentada: TFrmCadRepresentada;

implementation

{$R *.dfm}

uses UDMRepresentada, UClassRepresentada, UManRepresentada, UClassRegistroUtilizado,
  UClassGlobal, UFtrRepresentada, UDMBase;

procedure TFrmCadRepresentada.AbrirFormularioManutencao;
begin
  if (DMRepresentada.fdqryLISTA_Representada.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'Representada', DMRepresentada.fdqryLISTA_RepresentadaREP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('Representada', DMRepresentada.fdqryLISTA_RepresentadaREP_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMRepresentada.fdqryLISTA_RepresentadaREP_ID.AsInteger;
    FrmManRepresentada := TFrmManRepresentada.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManRepresentada.ShowModal;
  finally
    FrmManRepresentada.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('Representada', DMRepresentada.fdqryLISTA_RepresentadaREP_ID.AsString);
  end;
  DMRepresentada.fdqryLISTA_Representada.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadRepresentada.actAtivoExecute(Sender: TObject);
begin
  inherited;
  UClassRepresentada.FiltrarQuery('REP_STATUS', 'A', True);
end;

procedure TFrmCadRepresentada.actInativoExecute(Sender: TObject);
begin
  inherited;
  UClassRepresentada.FiltrarQuery('REP_STATUS', 'I', True);
end;

procedure TFrmCadRepresentada.actTodosExecute(Sender: TObject);
begin
  inherited;
  UClassRepresentada.FiltrarQuery('REP_STATUS', '', True);
end;

procedure TFrmCadRepresentada.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadRepresentada.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadRepresentada.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrRepresentada.ShowModal;
end;

procedure TFrmCadRepresentada.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadRepresentada.btnReceberClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'R';
  AbrirFormularioManutencao;
end;

procedure TFrmCadRepresentada.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadRepresentada.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TFrmCadRepresentada.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'rep_rsocial_nome';
    1: vCampo := 'rep_fantasia_apelido';
    2: vCampo := 'rep_id';
    3: vCampo := 'rep_cnpj_cpf';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassRepresentada.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadRepresentada.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassRepresentada.FecharQueryLista();
  DMRepresentada.fdqryLISTA_Representada.SQL.Text := SqlPadrao;
end;

procedure TFrmCadRepresentada.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) and (btnReceber.Enabled = True) then
  begin
    btnReceberClick(Sender);
    Exit;
  end;
end;

procedure TFrmCadRepresentada.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Representada';
  inherited;

  // Guarda Sql Query
  SqlPadrao := DMRepresentada.fdqryLISTA_Representada.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrRepresentada, frmFtrRepresentada);
  // Abrir a Query que apresenta os dados no GRID
  UClassRepresentada.FecharQueryLista;
  UClassRepresentada.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
