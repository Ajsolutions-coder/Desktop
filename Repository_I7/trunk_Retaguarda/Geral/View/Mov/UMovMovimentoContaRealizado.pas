unit UMovMovimentoContaRealizado;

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
  Vcl.Buttons, Vcl.ExtCtrls, UDMMovContaRealizado, UFtrMovContaRealizado,
  UClassMovContaRealizado, UClassRegistroUtilizado, UManMovimentoContaRealizado;

type
  TFrmMovMovimentoContaRealizado = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1MOVR_MOVIMENTO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_SEQUENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_DOC_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_DOC_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COD_PESSOA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_TIPO_MOV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MCR_SISTEMA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovMovimentoContaRealizado: TFrmMovMovimentoContaRealizado;

implementation

{$R *.dfm}

procedure TFrmMovMovimentoContaRealizado.AbrirFormularioManutencao;
begin
  if (DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  try
    if (vAcaoManutencao = 'I') then
      ParametroAbertura.pInteger01 := 0
    else
      ParametroAbertura.pInteger01 := DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_MOVIMENTO_CONTA.AsInteger;
    ParametroAbertura.pInteger02 := DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADOMOVR_SEQUENCIA.AsInteger;
    ParametroAbertura.pTransacao := DMMovContaRealizado.fdtrnsMovContaRealizado;
    FrmManMovimentoContaRealizado := TFrmManMovimentoContaRealizado.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManMovimentoContaRealizado.ShowModal;
  finally
    FrmManMovimentoContaRealizado.Release;
  end;
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.Refresh;
  cxgrdCadastro.SetFocus;
end;


procedure TFrmMovMovimentoContaRealizado.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoContaRealizado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoContaRealizado.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoContaRealizado.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrMovContaRealizado.ShowModal;
end;

procedure TFrmMovMovimentoContaRealizado.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoContaRealizado.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoContaRealizado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassMovContaRealizado.FecharQueryLista();
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrMovContaRealizado);
  FrmMovMovimentoContaRealizado.Release;
  FrmMovMovimentoContaRealizado := nil;
end;

procedure TFrmMovMovimentoContaRealizado.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Movimento_Conta_Realizado';
  inherited;
  Self.Height := 600;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrMovContaRealizado, FrmFtrMovContaRealizado);
  // Abrir a Query que apresenta os dados no GRID
  UClassMovContaRealizado.FecharQueryLista;
  UClassMovContaRealizado.AbrirQueryLista();
  cxgrdcadastro.SetFocus;

end;

end.
