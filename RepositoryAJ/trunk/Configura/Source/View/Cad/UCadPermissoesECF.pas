unit UCadPermissoesECF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.ImgList, cxImageComboBox, Vcl.Menus,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxImageList, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, dxSkinWXI, dxUIAClasses,
  cxProgressBar;

type
  TfrmCadPermissoesECF = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1PER_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_ABRIR_GAVETA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_CANCELAR_CUPOM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_CANCELAR_ITEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_DESCONTO_ITEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_DESCONTO_CUPOM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_FECHAMENTO_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_LEITURA_X: TcxGridDBColumn;
    cxgrdbclmnPER_LIBERACAOVENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_REDUCAO_Z: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_SANGRIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_SUPRIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_SAIR_SISTEMA: TcxGridDBColumn;
    ilPermissoes: TImageList;
    gridItensDBTableView1PER_LIBERAR_LIMITE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_FILTRAR_VENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PER_ALTERAR_PRECO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmCadPermissoesECF: TfrmCadPermissoesECF;

implementation

{$R *.dfm}

uses UDMPermissoesECF, UClassRegistroUtilizado, UManPermissoesECF,
  UClassPermissoesECF;

{ TfrmCadPermissoesCaixa }

procedure TfrmCadPermissoesECF.AbrirFormularioManutencao;
begin
  if (DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PERMISSÕES', DMPermissoesECF.fdqryLISTA_PERMISSOES_ECFPER_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PERMISSÕES', DMPermissoesECF.fdqryLISTA_PERMISSOES_ECFPER_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMPermissoesECF.fdqryLISTA_PERMISSOES_ECFPER_ID.AsInteger;
    frmManPermissoesECF := TfrmManPermissoesECF.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManPermissoesECF.ShowModal;
  finally
    frmManPermissoesECF.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PERMISSÕES', DMPermissoesECF.fdqryLISTA_PERMISSOES_ECFPER_ID.AsString);
  end;
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadPermissoesECF.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadPermissoesECF.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadPermissoesECF.btnImprimirClick(Sender: TObject);
begin
  inherited;
  GerarRelatorio;
end;

procedure TfrmCadPermissoesECF.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadPermissoesECF.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadPermissoesECF.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TfrmCadPermissoesECF.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'per_id';
    1: vCampo := 'usu_nome';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassPermissoesECF.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadPermissoesECF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPermissoesECF.FecharQueryLista();
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.SQL.Text := SqlPadrao;
end;

procedure TfrmCadPermissoesECF.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Permissoes_ECF';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassPermissoesECF.FecharQueryLista;
  UClassPermissoesECF.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

procedure TfrmCadPermissoesECF.GerarRelatorio;
begin
  UClassPermissoesECF.AbrirQueryImpressaoCartaoGerente(DMPermissoesECF.fdqryLISTA_PERMISSOES_ECFPER_ID.AsInteger);
  DMPermissoesECF.frxrprtCARTAO_SENHA.ShowReport();
end;

end.
