unit UMovConferePedidoTablet;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls, Vcl.ImgList,
  cxImageComboBox, dxGDIPlusClasses, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TfrmMovConferePedidoTablet = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    img4: TImage;
    lblAberto: TLabel;
    img7: TImage;
    lbl2: TLabel;
    img6: TImage;
    lbl1: TLabel;
    ilConferenciaPedido: TImageList;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovConferePedidoTablet: TfrmMovConferePedidoTablet;

implementation

{$R *.dfm}

uses UManConferePedidoTablet, UClassGlobal, UDMRecepcaoPedido, UClassRecepcaoPedido, UDMBase;


  {Alterações a serem efetuadas na conferência de pedido:

  1 - Criar a tabela TB_PEDIDO_VENDA_RECEPCAO no banco. A qry Lista deverá exibir os dados desta tabela, de modo a mostrar apenas as conferências
  realizadas. Será listado a recepção de pedidos (DMRecepçãoPedido) e o pedido de venda (DMPedidoVenda) dentro da tela de manutenção de conferência
  dos pedidos.

  2 - A cada nova conferência de pedidos, inserir um registro na TB_PEDIDO_VENDA_RECEPCAO, respeitando a conferência como um registro de inclusão por exemplo.

  3 - Alterar na tela de manutenção de conferência as qrys que irão gerar o pedido, pois as querys tanto da tela de movimentação, tela de manutenção e
  o data module da conferência no retaguarda estão setados para outras tabelas e campos.

  4 - Alterar os botões da tela de movimentação (inclusão / conferência).
  }

procedure TfrmMovConferePedidoTablet.AbrirFormularioManutencao;
begin
  if (DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryLISTA_CONFERENCIARECP_VENDEDOR.AsInteger;
    ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqryLISTA_CONFERENCIARECP_ID.AsInteger;
    FrmManConferePedidoTablet := TFrmManConferePedidoTablet.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManConferePedidoTablet.ShowModal;
  finally
    FrmManConferePedidoTablet.Release;
  end;
  DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovConferePedidoTablet.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    vAcaoManutencao := 'S';
    AbrirFormularioManutencao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmMovConferePedidoTablet.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMRecepcaoPedido.fdqryLISTA_CONFERENCIARECP_STATUS.AsString = 'A') then
    AbrirFormularioManutencao;
end;

procedure TfrmMovConferePedidoTablet.btnFiltrarClick(Sender: TObject);
begin
  inherited;
//  FrmFtrPedidoVenda.ShowModal;
end;

procedure TfrmMovConferePedidoTablet.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovConferePedidoTablet.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRecepcaoPedido.FecharQueryLista();
  DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.SQL.Text := SqlPadrao;
//  FreeAndNil(FrmFtrPedidoVenda);
  frmMovConferePedidoTablet.Release;
  frmMovConferePedidoTablet := nil;
end;

procedure TfrmMovConferePedidoTablet.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Conferir_Pedido_Tablet';
  inherited;
  Self.Height := 650;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.SQL.Text;
  // Criar tela de filtro
  //Application.CreateForm(TFrmFtrPedidoVenda, FrmFtrPedidoVenda);
  // Abrir a Query que apresenta os dados no GRID
  UClassRecepcaoPedido.FecharQueryListaConferencia;
  UClassRecepcaoPedido.AbrirQueryListaConferencia();
  cxgrdcadastro.SetFocus;
end;

end.
