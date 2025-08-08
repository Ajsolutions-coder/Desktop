unit UCadOrcamentoConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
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
  dxSkinscxPCPainter, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, dxPSCore, dxPScxCommon, Vcl.Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCadOrcamentoConfig = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1ECFS_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECFS_STATUS: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1ECFS_DATA_CADASTRO: TcxGridDBColumn;
    ilECF: TImageList;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1Column1: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadOrcamentoConfig: TfrmCadOrcamentoConfig;

implementation

{$R *.dfm}

uses UClassRegistroUtilizado, UManOrcamentoConfig, UClassOrcamentoConfig, UDMOrcamentoConfig;

procedure TfrmCadOrcamentoConfig.AbrirFormularioManutencao;
begin
  if (DMOrcamentoConfig.fdqryLISTA_ECF.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'ECF', DMOrcamentoConfig.fdqryLISTA_ECFECF_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('ECF', DMOrcamentoConfig.fdqryLISTA_ECFECF_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMOrcamentoConfig.fdqryLISTA_ECFECF_ID.AsInteger;
    frmManOrcamentoConfig := TfrmManOrcamentoConfig.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManOrcamentoConfig.ShowModal;
  finally
    frmManOrcamentoConfig.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('ECF', DMOrcamentoConfig.fdqryLISTA_ECFECF_ID.AsString);
  end;
  DMOrcamentoConfig.fdqryLISTA_ECF.Refresh;
end;

procedure TfrmCadOrcamentoConfig.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOrcamentoConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOrcamentoConfig.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOrcamentoConfig.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOrcamentoConfig.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOrcamentoConfig.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TfrmCadOrcamentoConfig.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'ecf_id';
    1: vCampo := 'ecf_descricao';
  end;
  vValor := edtPesquisa.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassOrcamentoConfig.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadOrcamentoConfig.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassOrcamentoConfig.FecharQueryLista();
  DMOrcamentoConfig.fdqryLISTA_ECF.SQL.Text := SqlPadrao;
  frmCadOrcamentoConfig.Release;
  frmCadOrcamentoConfig := nil;
end;

procedure TfrmCadOrcamentoConfig.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Ecf';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMOrcamentoConfig.fdqryLISTA_ECF.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamentoConfig.FecharQueryLista;
  UClassOrcamentoConfig.AbrirQueryLista();
end;

end.
