unit UCadFormaPagto;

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
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList, cxButtons,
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
  dxSkinsdxRibbonPainter;

type
  TFrmCadFormaPagto = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1FPG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO_RESUMIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_NR_PARCELAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_ENTRADA: TcxGridDBColumn;
    bvl1: TBevel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    ilFormaPagto: TImageList;
    cxgrdbclmnCadastroDBTableView1FPG_EXPORTAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_VALOR_MINIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_FORMA_PAGTO_NFE: TcxGridDBColumn;
    gridItensDBTableView1FPG_ORDEM: TcxGridDBColumn;
    gridItensDBTableView1FPG_USAR_NFCE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_USAR_AUTO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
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
  FrmCadFormaPagto: TFrmCadFormaPagto;

implementation

{$R *.dfm}

uses UDMFormaPagto, UClassFormaPagto, UManFormaPagto, UClassRegistroUtilizado,
  UClassGlobal;

procedure TFrmCadFormaPagto.AbrirFormularioManutencao;
begin
  if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'FORMA PAGAMENTO', DMFormaPagto.fdqryLISTA_FORMA_PAGTOFPG_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('FORMA PAGAMENTO', DMFormaPagto.fdqryLISTA_FORMA_PAGTOFPG_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMFormaPagto.fdqryLISTA_FORMA_PAGTOFPG_ID.AsInteger;
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('FORMA PAGAMENTO', DMFormaPagto.fdqryLISTA_FORMA_PAGTOFPG_ID.AsString);
  end;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadFormaPagto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFormaPagto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFormaPagto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFormaPagto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFormaPagto.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadFormaPagto.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'fpg_descricao';
    1: vCampo := 'fpg_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassFormaPagto.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadFormaPagto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFormaPagto.FecharQueryLista();
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.SQL.Text := SqlPadrao;
  FrmCadFormaPagto.Release;
  FrmCadFormaPagto := nil;
end;

procedure TFrmCadFormaPagto.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Forma_Pagto';
  inherited;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFormaPagto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  Self.Height := 500;
  Self.Width := 970;
  // Guarda Sql Query
  SqlPadrao := DMFormaPagto.fdqryLISTA_FORMA_PAGTO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassFormaPagto.FecharQueryLista;
  UClassFormaPagto.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
