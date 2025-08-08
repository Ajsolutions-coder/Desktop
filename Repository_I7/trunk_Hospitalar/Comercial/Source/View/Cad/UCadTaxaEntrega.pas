unit UCadTaxaEntrega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmCadTaxaEntrega = class(TFrmCadPadrao)
    gridItensDBTableViewCadastroDBTableView1TXE_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TXE_STATUS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TXE_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TXE_VALOR: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadTaxaEntrega: TfrmCadTaxaEntrega;

implementation

uses
  UDMTaxaEntrega, UManTaxaEntrega, UClassTaxaEntrega, UClassRegistroUtilizado;

{$R *.dfm}

procedure TfrmCadTaxaEntrega.AbrirFormularioManutencao;
begin
  if (DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'TAXA ENTREGA', DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGATXE_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TAXA ENTREGA', DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGATXE_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGATXE_ID.AsInteger;
    frmManTaxaEntrega := TfrmManTaxaEntrega.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManTaxaEntrega.ShowModal;
  finally
    frmManTaxaEntrega.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TAXA ENTREGA', DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGATXE_ID.AsString);
  end;
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadTaxaEntrega.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTaxaEntrega.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTaxaEntrega.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTaxaEntrega.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'txe_id';
    1: vCampo := 'txe_descricao';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassTaxaEntrega.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadTaxaEntrega.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassTaxaEntrega.FecharQueryLista();
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.SQL.Text := SqlPadrao;
  frmCadTaxaEntrega.Release;
  frmCadTaxaEntrega := nil;
end;

procedure TfrmCadTaxaEntrega.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Taxa_Entrega';
  inherited;

  Self.Height := 435;
  Self.Width := 550;

  // Guarda Sql Query
  SqlPadrao := DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassTaxaEntrega.FecharQueryLista;
  UClassTaxaEntrega.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
