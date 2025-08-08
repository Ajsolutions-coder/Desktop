unit UCadClassificacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMClassificacao, UCadPadrao,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons,
  Vcl.ExtCtrls, UClassClassificacao, UClassRegistroUtilizado, UManClassificacao;

type
  TFrmCadClassificacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CLA_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLA_DESCRICAO: TcxGridDBColumn;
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
  FrmCadClassificacao: TFrmCadClassificacao;

implementation

{$R *.dfm}

procedure TFrmCadClassificacao.AbrirFormularioManutencao;
begin
  if (DMClassificacao.fdqryLISTA_CLASSIFICACAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CLASSIFICACAO', DMClassificacao.fdqryLISTA_CLASSIFICACAOCLA_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('CLASSIFICACAO', DMClassificacao.fdqryLISTA_CLASSIFICACAOCLA_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMClassificacao.fdqryLISTA_CLASSIFICACAOCLA_ID.AsInteger;
    FrmManClassificacao := TFrmManClassificacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManClassificacao.ShowModal;
  finally
    FrmManClassificacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('CLASSIFICACAO', DMClassificacao.fdqryLISTA_CLASSIFICACAOCLA_ID.AsString);
  end;
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadClassificacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClassificacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClassificacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClassificacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClassificacao.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadClassificacao.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'cla_descricao';
    1: vCampo := 'cla_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassClassificacao.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadClassificacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassClassificacao.FecharQueryLista();
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.SQL.Text := SqlPadrao;
  FrmCadClassificacao.Release;
  FrmCadClassificacao := nil;
end;

procedure TFrmCadClassificacao.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Classificacao';
  inherited;

  Self.Height := 620;
  Self.Width := 720;

  // Guarda Sql Query
  SqlPadrao := DMClassificacao.fdqryLISTA_CLASSIFICACAO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassClassificacao.FecharQueryLista;
  UClassClassificacao.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
