unit UCadTabelaPrecoApto;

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
  TfrmCadTabelaPrecoApto = class(TFrmCadPadrao)
    ilTabelaPreco: TImageList;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    gridItensDBTableView1CadastroDBTableView1TPA_ID: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1TPA_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1TPA_QTDE_HOSPEDES: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1TPA_VALOR: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1TPA_TIPO_AP: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn;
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
  frmCadTabelaPrecoApto: TfrmCadTabelaPrecoApto;

implementation

{$R *.dfm}

uses UDMTabelaPrecoApto, UClassRegistroUtilizado, UManTabelaPrecoApto,
  UClassTabelaPrecoApto, UClassGlobal;

{ TfrmCadTabelaPrecoApto }

procedure TfrmCadTabelaPrecoApto.AbrirFormularioManutencao;
begin
  if (DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem,
                                                           'TABELA PRECO APTO',
                                                           DMTabelaPrecoApto.fdqryLISTA_TABELA_APTOTPA_ID.AsString))
    then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TABELA PRECO APTO',
                                                       DMTabelaPrecoApto.fdqryLISTA_TABELA_APTOTPA_ID.AsString,
                                                       vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMTabelaPrecoApto.fdqryLISTA_TABELA_APTOTPA_ID.AsInteger;
    frmManTabelaPrecoApto := TfrmManTabelaPrecoApto.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManTabelaPrecoApto.ShowModal;
  finally
    frmManTabelaPrecoApto.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TABELA PRECO APTO', DMTabelaPrecoApto.fdqryLISTA_TABELA_APTOTPA_ID.AsString);
  end;
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadTabelaPrecoApto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPrecoApto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPrecoApto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPrecoApto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTabelaPrecoApto.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'tpa_id';
    1: vCampo := 'tpa_descricao';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassTabelaPrecoApto.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadTabelaPrecoApto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassTabelaPrecoApto.FecharQueryLista();
  frmCadTabelaPrecoApto.Release;
  frmCadTabelaPrecoApto := nil;
end;

procedure TfrmCadTabelaPrecoApto.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Tabela_Preco_Apto';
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
  UClassTabelaPrecoApto.FecharQueryLista;
  UClassTabelaPrecoApto.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
