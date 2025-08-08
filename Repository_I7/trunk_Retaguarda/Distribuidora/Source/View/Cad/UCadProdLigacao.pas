unit UCadProdLigacao;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit,
  UDMProdLigacao, UManProdLigacao, UClassProdLigacao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadProdLigacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PLIG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLIG_PRECO_VENDA: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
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
  FrmCadProdLigacao: TFrmCadProdLigacao;

implementation

{$R *.dfm}

uses UClassRegistroUtilizado, UClassGlobal;

{ TFrmProdLigacao }

procedure TFrmCadProdLigacao.AbrirFormularioManutencao;
begin
  if (DMProdLigacao.fdqryLISTA_LIGACAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'LIGACAO PRODUTO', DMProdLigacao.fdqryLISTA_LIGACAOPLIG_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('LIGACAO PRODUTO', DMProdLigacao.fdqryLISTA_LIGACAOPLIG_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMProdLigacao.fdqryLISTA_LIGACAOPLIG_ID.AsInteger;
    FrmManProdLigacao := TFrmManProdLigacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManProdLigacao.ShowModal;
  finally
    FrmManProdLigacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('LIGACAO PRODUTO', DMProdLigacao.fdqryLISTA_LIGACAOPLIG_ID.AsString);
  end;
  DMProdLigacao.fdqryLISTA_LIGACAO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadProdLigacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdLigacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdLigacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdLigacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdLigacao.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'plig_descricao';
    1: vCampo := 'plig_id';
    2: vCampo := 'plig_preco_venda';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassProdLigacao.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadProdLigacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassProdLigacao.FecharQueryLista();
  DMProdLigacao.fdqryLISTA_LIGACAO.SQL.Text := SqlPadrao;
  FrmCadProdLigacao.Release;
  FrmCadProdLigacao := nil;
end;

procedure TFrmCadProdLigacao.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Prod_Ligacao';
  inherited;
  Self.Height := 500;
  Self.Width := 660;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMProdLigacao.fdqryLISTA_LIGACAO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassProdLigacao.FecharQueryLista;
  UClassProdLigacao.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
