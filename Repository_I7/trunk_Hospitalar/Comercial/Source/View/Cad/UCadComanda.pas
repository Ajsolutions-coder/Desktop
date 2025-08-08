unit UCadComanda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMComanda, UCadPadrao, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UClassComanda,
  UClassRegistroUtilizado, UManComanda, UDMBase, cxImageComboBox, dxGDIPlusClasses,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinsdxRibbonPainter;

type
  TFrmCadComanda = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    lblAberto: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    Label4: TLabel;
    img1: TImage;
    lbl7: TLabel;
    img8: TImage;
    lbl8: TLabel;
    Image1: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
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
  FrmCadComanda: TFrmCadComanda;

implementation

{$R *.dfm}

procedure TFrmCadComanda.AbrirFormularioManutencao;
begin
  if (DMComanda.fdqryLISTA_Comanda.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'Comanda', DMComanda.fdqryLISTA_ComandaCOM_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('Comanda', DMComanda.fdqryLISTA_ComandaCOM_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMComanda.fdqryLISTA_ComandaCOM_ID.AsInteger;
    FrmManComanda := TFrmManComanda.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManComanda.ShowModal;
  finally
    FrmManComanda.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('Comanda', DMComanda.fdqryLISTA_ComandaCOM_ID.AsString);
  end;
  DMComanda.fdqryLISTA_Comanda.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadComanda.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'com_numero';
    1: vCampo := 'vdr_rsocial_nome';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassComanda.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadComanda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassComanda.FecharQueryLista();
  DMComanda.fdqryLISTA_Comanda.SQL.Text := SqlPadrao;
  FrmCadComanda.Release;
  FrmCadComanda := nil;
end;

procedure TFrmCadComanda.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Comanda';
  inherited;

  Self.Height := 620;
  Self.Width := 695;

  // Guarda Sql Query
  SqlPadrao := DMComanda.fdqryLISTA_Comanda.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassComanda.FecharQueryLista;
  UClassComanda.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
