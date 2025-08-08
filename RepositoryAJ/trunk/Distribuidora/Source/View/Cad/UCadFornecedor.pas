unit UCadFornecedor;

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
  Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExStdCtrls, JvCombobox, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadFornecedor = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1FOR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_STATUS: TcxGridDBColumn;
    bvl1: TBevel;
    cxgrdbclmnCadastroDBTableView1FOR_IE_RG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_ENDERECO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_BAIRRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_CEP: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_TELEFONE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_FAX: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_CELULAR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_EMAIL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_CONTATO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_DT_CADASTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadFornecedor: TFrmCadFornecedor;

implementation

{$R *.dfm}

uses UDMFornecedor, UClassFornecedor, UManFornecedor, UClassRegistroUtilizado,
  UClassGlobal, UFtrFornecedor, UDMBase;

procedure TFrmCadFornecedor.AbrirFormularioManutencao;
begin
  if (DMFornecedor.fdqryLISTA_FORNECEDOR.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'FORNECEDOR', DMFornecedor.fdqryLISTA_FORNECEDORFOR_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('FORNECEDOR', DMFornecedor.fdqryLISTA_FORNECEDORFOR_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMFornecedor.fdqryLISTA_FORNECEDORFOR_ID.AsInteger;
    FrmManFornecedor := TFrmManFornecedor.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('FORNECEDOR', DMFornecedor.fdqryLISTA_FORNECEDORFOR_ID.AsString);
  end;
  DMFornecedor.fdqryLISTA_FORNECEDOR.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadFornecedor.actAtivoExecute(Sender: TObject);
begin
  inherited;
  UClassFornecedor.FiltrarQueryFornecedor('', 'A', '', '', '', '');
end;

procedure TFrmCadFornecedor.actInativoExecute(Sender: TObject);
begin
  inherited;
  UClassFornecedor.FiltrarQueryFornecedor('', 'I', '', '', '', '');
end;

procedure TFrmCadFornecedor.actTodosExecute(Sender: TObject);
begin
  inherited;
  UClassFornecedor.FiltrarQueryFornecedor('', '', '', '', '', '');
end;

procedure TFrmCadFornecedor.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFornecedor.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFornecedor.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrFornecedor.ShowModal;
end;

procedure TFrmCadFornecedor.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFornecedor.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadFornecedor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFornecedor.FecharQueryLista();
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Text := SqlPadrao;
end;

procedure TFrmCadFornecedor.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Fornecedor';
  inherited;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFornecedor = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrFornecedor, frmFtrFornecedor);
  // Abrir a Query que apresenta os dados no GRID
  UClassFornecedor.FecharQueryLista;
  UClassFornecedor.AbrirQueryLista();
  edtFiltro.SetFocus;

end;

end.
