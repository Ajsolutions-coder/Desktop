unit UCadTabelaPreco;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,
  cxGridDBTableView,

  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList, dxPSCore,
  dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons,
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
  TfrmCadTabelaPreco = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1TBP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TBP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TBP_TIPO: TcxGridDBColumn;
    ilTabelaPreco: TImageList;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    cxgrdbclmnCadastroDBTableView1TBP_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TBP_DESCONTO_ACRESCIMO: TcxGridDBColumn;
    gridItensDBTableView1TBP_COMISSAO: TcxGridDBColumn;
    gridItensDBTableView1TBP_VALOR_EXCEDENTE: TcxGridDBColumn;
    gridItensDBTableView1TBP_COMISSAO_SUPERVISOR: TcxGridDBColumn;
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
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
  frmCadTabelaPreco: TfrmCadTabelaPreco;

implementation

{$R *.dfm}

uses UDMTabelaPreco, UClassRegistroUtilizado, UManTabelaPreco,
  UClassTabelaPreco, UClassGlobal;

{ TfrmCadTabelaPreco }

procedure TfrmCadTabelaPreco.AbrirFormularioManutencao;
begin
  if (DMTabelaPreco.fdqryLISTA_TABELA_PRECO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'TABELA PRECO', DMTabelaPreco.fdqryLISTA_TABELA_PRECOTBP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TABELA PRECO', DMTabelaPreco.fdqryLISTA_TABELA_PRECOTBP_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMTabelaPreco.fdqryLISTA_TABELA_PRECOTBP_ID.AsInteger;
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TABELA PRECO', DMTabelaPreco.fdqryLISTA_TABELA_PRECOTBP_ID.AsString);
  end;
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadTabelaPreco.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPreco.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPreco.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPreco.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPreco.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'tbp_id';
    1: vCampo := 'tbp_descricao';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassTabelaPreco.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadTabelaPreco.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassTabelaPreco.FecharQueryLista();
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.SQL.Text := SqlPadrao;
  frmCadTabelaPreco.Release;
  frmCadTabelaPreco := nil;
end;

procedure TfrmCadTabelaPreco.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Tabela_Preco';
  inherited;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaTabela = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  Self.Height := 550;
  Self.Width := 1000;
  // Guarda Sql Query
  SqlPadrao := DMTabelaPreco.fdqryLISTA_TABELA_PRECO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassTabelaPreco.FecharQueryLista;
  UClassTabelaPreco.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
