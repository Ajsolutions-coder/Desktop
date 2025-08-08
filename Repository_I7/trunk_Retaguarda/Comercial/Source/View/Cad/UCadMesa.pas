unit UCadMesa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMMesa, UCadPadrao, cxGraphics,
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
  Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UClassMesa,
  UClassRegistroUtilizado, UManMesa, UDMBase, cxImageComboBox, dxGDIPlusClasses,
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
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadMesa = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1MES_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MES_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MES_STATUS: TcxGridDBColumn;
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
  FrmCadMesa: TFrmCadMesa;

implementation

{$R *.dfm}

procedure TFrmCadMesa.AbrirFormularioManutencao;
begin
  if (DMMesa.fdqryLISTA_MESA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'MESA', DMMesa.fdqryLISTA_MESAMES_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('MESA', DMMesa.fdqryLISTA_MESAMES_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMMesa.fdqryLISTA_MESAMES_ID.AsInteger;
    FrmManMesa := TFrmManMesa.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManMesa.ShowModal;
  finally
    FrmManMesa.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('MESA', DMMesa.fdqryLISTA_MESAMES_ID.AsString);
  end;
  DMMesa.fdqryLISTA_MESA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadMesa.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadMesa.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadMesa.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadMesa.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadMesa.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'mes_numero';
    1: vCampo := 'vdr_rsocial_nome';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassMesa.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadMesa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassMesa.FecharQueryLista();
  DMMesa.fdqryLISTA_MESA.SQL.Text := SqlPadrao;
  FrmCadMesa.Release;
  FrmCadMesa := nil;
end;

procedure TFrmCadMesa.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Mesa';
  inherited;

  Self.Height := 620;
  Self.Width := 750;

  // Guarda Sql Query
  SqlPadrao := DMMesa.fdqryLISTA_MESA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassMesa.FecharQueryLista;
  UClassMesa.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
