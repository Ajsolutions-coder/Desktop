unit UCadCliente;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  cxGridCustomTableView, cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGrid,
  cxMaskEdit, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons;

type
  TFrmCadCliente = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CLI_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_STATUS: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    bvl1: TBevel;
    ilCliente: TImageList;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_IE_RG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_ENDERECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_COMPLEMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_BAIRRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CEP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_TELEFONE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_FAX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CELULAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_EMAIL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CONTATO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_DT_CADASTRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_TIPO_PESSOA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_DT_INICIO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    gridItensDBTableViewCadastroDBTableView1CLI_CONVENIO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CON_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadCliente: TFrmCadCliente;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UManCliente, UClassRegistroUtilizado,
  UClassGlobal, UFtrCliente;

procedure TFrmCadCliente.AbrirFormularioManutencao;
begin
  if (DMCliente.fdqryLISTA_CLIENTE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CLIENTE', DMCliente.fdqryLISTA_CLIENTECLI_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('CLIENTE', DMCliente.fdqryLISTA_CLIENTECLI_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger;
    FrmManCliente := TFrmManCliente.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('CLIENTE', DMCliente.fdqryLISTA_CLIENTECLI_ID.AsString);
  end;
  DMCliente.fdqryLISTA_CLIENTE.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadCliente.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCliente.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCliente.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrCliente.ShowModal;
end;

procedure TFrmCadCliente.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCliente.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCliente.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TFrmCadCliente.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'cli_rsocial_nome';
    1: vCampo := 'cli_fantasia_apelido';
    2: vCampo := 'cli_id';
    3: vCampo := 'cli_cnpj_cpf';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassCliente.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassCliente.FecharQueryLista();
  DMCliente.fdqryLISTA_CLIENTE.SQL.Text := SqlPadrao;
  FrmCadCliente.Release;
  FrmCadCliente := nil;
end;

procedure TFrmCadCliente.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Cliente';
  inherited;
  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaCliente = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;
 // Self.Height := 500;
  Self.Width := 1160;
  // Guarda Sql Query
  SqlPadrao := DMCliente.fdqryLISTA_CLIENTE.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrCliente, FrmFtrCliente);
  // Abrir a Query que apresenta os dados no GRID
  UClassCliente.FecharQueryLista;
  UClassCliente.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
