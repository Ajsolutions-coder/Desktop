unit UMovDevolucao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses,
  cxImageComboBox, Vcl.ImgList, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPSPrVwRibbon, dxPSPrVwAdv, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter;

type
  TfrmMovDevolucao = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1DEV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_STAUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_TOTAL_DEVOLUCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_PEDIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    img4: TImage;
    lblAberto: TLabel;
    lbl2: TLabel;
    img7: TImage;
    ilDevolucao: TImageList;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEV_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_MOTIVO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEVM_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_SALDO_FLEX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_GERAR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CONTA_CUSTO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovDevolucao: TfrmMovDevolucao;

implementation

{$R *.dfm}

uses UDMDevolucao, UClassDevolucao, UFtrDevolucao, UManDevolucao, UClassGlobal;

procedure TfrmMovDevolucao.AbrirFormularioManutencao;
begin
  if (DMDevolucao.fdqryLISTA_DEVOLUCAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMDevolucao.fdqryLISTA_DEVOLUCAODEV_ID.AsInteger;
    FrmManDevolucao := TFrmManDevolucao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManDevolucao.ShowModal;
  finally
    FrmManDevolucao.Release;
  end;
  DMDevolucao.fdqryLISTA_DEVOLUCAO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovDevolucao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovDevolucao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrDevolucao.ShowModal;
end;

procedure TfrmMovDevolucao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucao.ImprimirDevolucao(DMDevolucao.fdqryLISTA_DEVOLUCAODEV_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovDevolucao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_DEVOLUCAO', 'dev_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovDevolucao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovDevolucao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassDevolucao.FecharQueryLista();
  DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrDevolucao);
  frmMovDevolucao.Release;
  frmMovDevolucao := nil;
end;

procedure TfrmMovDevolucao.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Devolucao';
  inherited;
  Self.Height := 650;
  Self.Width := 1085;
  // Guarda Sql Query
  SqlPadrao := DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrDevolucao, frmFtrDevolucao);
  // Abrir a Query que apresenta os dados no GRID
  UClassDevolucao.FecharQueryLista;
  UClassDevolucao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
