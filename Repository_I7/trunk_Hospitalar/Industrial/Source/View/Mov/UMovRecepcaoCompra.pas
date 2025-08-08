unit UMovRecepcaoCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, UDMRecepcaoCompra, UFtrRecepcaoCompra,
  UClassRecepcaoCompra, UManRecepcaoCompra, UClassRegistroUtilizado, UDMBase,
  cxImageComboBox, dxGDIPlusClasses;

type
  TFrmMovRecepcaoCompra = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1RCOM_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCOM_FORNECEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCOM_PEDIDO_COMPRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCOM_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCOM_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCOM_DT_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCOM_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCOM_VALOR: TcxGridDBColumn;
    Label1: TLabel;
    Label3: TLabel;
    Image2: TImage;
    Image4: TImage;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovRecepcaoCompra: TFrmMovRecepcaoCompra;

implementation

{$R *.dfm}

uses URelEtiquetasMatPrima;

procedure TFrmMovRecepcaoCompra.AbrirFormularioManutencao;
begin
  if (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') or (vAcaoManutencao = 'R') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'RECEPCAO COMPRA', DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRARCOM_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('RECEPCAO COMPRA', DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRARCOM_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRARCOM_ID.AsInteger;
    FrmManRecepcaoCompra := TFrmManRecepcaoCompra.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManRecepcaoCompra.ShowModal;
  finally
    FrmManRecepcaoCompra.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('RECEPCAO COMPRA', DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRARCOM_ID.AsString);
  end;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRecepcaoCompra.btn1Click(Sender: TObject);
begin
  inherited;
  FrmRelEtiquetaMatPrima := TFrmRelEtiquetaMatPrima.Create(Self);
  FrmRelEtiquetaMatPrima.Show;
  FrmRelEtiquetaMatPrima.WindowState := wsNormal;
end;

procedure TFrmMovRecepcaoCompra.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoCompra.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoCompra.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrRecepcaoCompra.ShowModal;
end;

procedure TFrmMovRecepcaoCompra.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoCompra.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRecepcaoCompra.FecharQueryLista();
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrRecepcaoCompra);
  FrmMovRecepcaoCompra.Release;
  FrmMovRecepcaoCompra := nil;
end;

procedure TFrmMovRecepcaoCompra.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Recepcao_Compra';
  inherited;
  Self.Height := 600;
  Self.Width := 896;
  // Guarda Sql Query
  SqlPadrao := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrRecepcaoCompra, FrmFtrRecepcaoCompra);
  // Abrir a Query que apresenta os dados no GRID
  UClassRecepcaoCompra.FecharQueryLista;
  UClassRecepcaoCompra.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
