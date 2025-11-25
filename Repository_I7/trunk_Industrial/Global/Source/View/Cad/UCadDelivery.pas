unit UCadDelivery;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox;

type
  TfrmCadDelivery = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1DEL_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEL_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEL_NOME: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    cxgrdbclmnCadastroDBTableView1DEL_TIPO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEL_DESCONTO_ACRESCIMO: TcxGridDBColumn;
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadDelivery: TfrmCadDelivery;

implementation

uses
  UDMDelivery, UDMBase, UClassDelivery, UClassRegistroUtilizado, UManDelivery;

{$R *.dfm}

procedure TfrmCadDelivery.AbrirFormularioManutencao;
begin
  if (DMDelivery.fdqryLISTA_DELIVERY.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PLATAFORMA', DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PLATAFORMA', DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsInteger;
    frmManDelivery := TfrmManDelivery.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManDelivery.ShowModal;
  finally
    frmManDelivery.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PLATAFORMA', DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsString);
  end;
  DMDelivery.fdqryLISTA_DELIVERY.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadDelivery.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TfrmCadDelivery.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'del_nome';
    1: vCampo := 'del_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassDelivery.FiltrarQuery(vCampo, vValor, vTodaParte);

end;

procedure TfrmCadDelivery.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassDelivery.FecharQueryLista();
  DMDelivery.fdqryLISTA_DELIVERY.SQL.Text := SqlPadrao;
  frmCadDelivery.Release;
  frmCadDelivery := nil;
end;

procedure TfrmCadDelivery.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Delivery';
  inherited;

  Self.Height := 490;
  Self.Width := 755;

  // Guarda Sql Query
  SqlPadrao := DMDelivery.fdqryLISTA_DELIVERY.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassDelivery.FecharQueryLista;
  UClassDelivery.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
