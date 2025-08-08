unit UCadNFCeConfig;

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
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls,
  dxGDIPlusClasses, cxImageComboBox;

type
  TfrmCadNFCeConfig = class(TFrmCadPadrao)
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    gridItensDBTableViewCadastroDBTableView1NFCEC_STATUS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1NFCEC_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1NFCEC_SERIE: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1NFCEC_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1NFCEC_DATA_CADASTRO: TcxGridDBColumn;
    cxstylLaranja: TcxStyle;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadNFCeConfig: TfrmCadNFCeConfig;

implementation

uses
  UDMBase, UClassRegistroUtilizado, UDMNFCeConfig, UClassNFCeConfig;

{$R *.dfm}

{ TfrmCadNFCeConfig }

procedure TfrmCadNFCeConfig.AbrirFormularioManutencao;
begin
  if (DMNFCeConfig.fdqryLISTA_NFCE_CONF.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'NFCE_CONF', DMNFCeConfig.fdqryLISTA_NFCE_CONFNFCEC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('NFCE_CONF', DMNFCeConfig.fdqryLISTA_NFCE_CONFNFCEC_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMNFCeConfig.fdqryLISTA_NFCE_CONFNFCEC_ID.AsInteger;
    frmManNFCEConfig := TfrmManNFCEConfig.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManNFCEConfig.ShowModal;
  finally
    frmManNFCEConfig.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('NFCE_CONF', DMNFCeConfig.fdqryLISTA_NFCE_CONFNFCEC_ID.AsString);
  end;
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadNFCeConfig.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmCadNFCeConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmCadNFCeConfig.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmCadNFCeConfig.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmCadNFCeConfig.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_NFCe';
  inherited;
  Self.Height := 490;
  Self.Width := 745;
  // Guarda Sql Query
  SqlPadrao := DMNFCeConfig.fdqryLISTA_NFCE_CONF.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassNFCeConfig.FecharQueryListaConfNFCe;
  UClassNFCeConfig.AbrirQueryListaConfNFCe();
  edtFiltro.SetFocus;
end;

end.
