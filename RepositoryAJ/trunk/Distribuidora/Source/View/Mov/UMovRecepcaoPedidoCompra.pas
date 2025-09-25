unit UMovRecepcaoPedidoCompra;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao,












  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  System.ImageList, cxImageList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxButtons;

type
  TFrmMovRecepcaoPedidoCompra = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1PCR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PCR_PEDIDO_COMPRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PCR_DT_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PCR_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PCR_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_DESTINO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    ilCompra: TImageList;
    lbl6: TLabel;
    img6: TImage;
    lbl11: TLabel;
    img5: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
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
  FrmMovRecepcaoPedidoCompra: TFrmMovRecepcaoPedidoCompra;

implementation

{$R *.dfm}

uses UDMRecepcaoPedidoCompra, UFtrRecepcaoPedidoCompra,
  UClassRecepcaoPedidoCompra, UClassRegistroUtilizado, UManRecepcaoPedidoCompra;

procedure TFrmMovRecepcaoPedidoCompra.AbrirFormularioManutencao;
begin
  if (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'RECEPCAO PEDIDO COMPRA', DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('RECEPCAO PEDIDO COMPRA', DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_ID.AsInteger;
    FrmManRecepcaoPedidoCompra := TFrmManRecepcaoPedidoCompra.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManRecepcaoPedidoCompra.ShowModal;
  finally
    FrmManRecepcaoPedidoCompra.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('RECEPCAO PEDIDO COMPRA', DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_ID.AsString);
  end;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRecepcaoPedidoCompra.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoPedidoCompra.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoPedidoCompra.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrRecepcaoPedidoCompra.ShowModal;
end;

procedure TFrmMovRecepcaoPedidoCompra.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoPedidoCompra.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecepcaoPedidoCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRecepcaoPedidoCompra.FecharQueryLista();
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrRecepcaoPedidoCompra);
  FrmMovRecepcaoPedidoCompra.Release;
  FrmMovRecepcaoPedidoCompra := nil;
end;

procedure TFrmMovRecepcaoPedidoCompra.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Mov_Recepcao_Pedido_Compra';
  inherited;
  Self.Height := 600;
  Self.Width := 920;
  // Guarda Sql Query
  SqlPadrao := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrRecepcaoPedidoCompra, FrmFtrRecepcaoPedidoCompra);
  // Abrir a Query que apresenta os dados no GRID
  UClassRecepcaoPedidoCompra.FecharQueryLista;
  UClassRecepcaoPedidoCompra.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
