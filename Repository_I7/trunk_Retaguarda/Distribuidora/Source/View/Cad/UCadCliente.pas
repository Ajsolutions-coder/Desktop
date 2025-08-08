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
  Vcl.Menus, System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.IniFiles, System.StrUtils, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, JvExStdCtrls, JvCombobox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TFrmCadCliente = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CLI_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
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
    cxgrdCadastroDBTableView1CLI_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_REGIAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_TIPO_PESSOA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_GRUPO: TcxGridDBColumn;
    AlterarVrios1: TMenuItem;
    cxgrdbclmnCadastroDBTableView1CLI_REDE: TcxGridDBColumn;
    Exportarcadastrocompleto: TMenuItem;
    ExportarDadosSite1: TMenuItem;
    cxgrdbclmnCLI_GERAR_BOLETOS: TcxGridDBColumn;
    btnReceber: TcxButton;
    cxgrdbclmnCadastroDBTableView1CLI_STATUS: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure AlterarVrios1Click(Sender: TObject);
    procedure ExportarcadastrocompletoClick(Sender: TObject);
    procedure ExportarDadosSite1Click(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure actAtivoExecute(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure LerConfigConsulta();
    procedure FiltrarStatus(pStatus: string);
  public
    { Public declarations }
  end;

var
  FrmCadCliente: TFrmCadCliente;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UManCliente, UClassRegistroUtilizado,
  UManAlteraVendedorCliente, UClassGlobal, UFtrCliente,
  UManClienteAlterarVarios, UManClienteConfig, UManClienteExportar,
  UManExportaClienteTXT, UClassBorderoRecebimento, UDMBorderoRecebimento, UDMBase;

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

procedure TFrmCadCliente.actTodosExecute(Sender: TObject);
begin
  inherited;
  FiltrarStatus(EmptyStr);
end;

procedure TFrmCadCliente.actAtivoExecute(Sender: TObject);
begin
  inherited;
  FiltrarStatus('A');
end;

procedure TFrmCadCliente.actInativoExecute(Sender: TObject);
begin
  inherited;
  FiltrarStatus('I');
end;

procedure TFrmCadCliente.AlterarVrios1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManClienteAlterarVarios, frmManClienteAlterarVarios);
  try
    frmManClienteAlterarVarios.ShowModal;
  finally
    FreeAndNil(frmManClienteAlterarVarios);
  end;
end;

procedure TFrmCadCliente.btn1Click(Sender: TObject);
begin
  inherited;
  DMCliente.fdqry1.Open();
  DMCliente.fdqry1.First;

  while not DMCliente.fdqry1.Eof do
  begin
    if (DMCliente.fdqry1CLI_NUMERO.IsNull) then
    begin
      DMCliente.fdqry1.edit;
      DMCliente.fdqry1CLI_NUMERO.AsInteger :=  StrToIntDef(DMCliente.fdqry1TRIM.AsString, 0);
      DMCliente.fdqry1.Post;
    end;

    DMCliente.fdqry1.Next;
  end;

  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.Commit;
end;

procedure TFrmCadCliente.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCliente.btnAlterarVendedorClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManAlteraVendedorCliente, frmManAlteraVendedorCliente);
  try
    frmManAlteraVendedorCliente.ShowModal
  finally
    FreeAndNil(frmManAlteraVendedorCliente);
  end;
  DMCliente.fdqryLISTA_CLIENTE.Refresh;
end;

procedure TFrmCadCliente.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManClienteConfig, frmManClienteConfig);
  try
    frmManClienteConfig.ShowModal;
  finally
    FreeAndNil(frmManClienteConfig);
  end;
  UClassCliente.AbrirQueryConf;
end;

procedure TFrmCadCliente.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCliente.btnReceberClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'R';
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
var
  ArqINI: string;
  INI : TIniFile ;
begin
  inherited;
  ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');

  INI := TIniFile.Create(ArqINI);
  try
    INI.WriteBool('CONSULTA', 'CLIENTE', chkTodaParte.Checked);
  finally
    INI.Free ;
  end;

  edtFiltroPropertiesChange(self);
end;

procedure TFrmCadCliente.ExportarcadastrocompletoClick(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManClienteExportar, FrmManClienteExportar);
    FrmManClienteExportar.ShowModal;
  finally
    FrmManClienteExportar.Release;
  end;
end;

procedure TFrmCadCliente.ExportarDadosSite1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManExportaClienteTXT, FrmManExportaClienteTXT);
    FrmManExportaClienteTXT.ShowModal;
  finally
    FrmManExportaClienteTXT.Release;
  end;
end;

procedure TFrmCadCliente.FiltrarStatus(pStatus: string);
var
  objCliente: TCliente;
begin
  objCliente := TCliente.Create;
  try
    objCliente.CliStatus := pStatus;
    UClassCliente.FiltrarQuery(objCliente, EmptyStr);
  finally
    FreeAndNil(objCliente);
  end;
end;

procedure TFrmCadCliente.FormDestroy(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassCliente.FecharQueryLista();
  UClassCliente.FecharQueryPermissaoUsuario();
  DMCliente.fdqryLISTA_CLIENTE.SQL.Text := SqlPadrao;
end;

procedure TFrmCadCliente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) and (btnReceber.Enabled = True) then
  begin
    btnReceberClick(Sender);
    Exit;
  end;
end;

procedure TFrmCadCliente.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Cliente';
  inherited;

  //Leio o Ini
  LerConfigConsulta;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaCliente = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // vamos habilitar ou não o campo de Status do Cliente mediante a configuração do Usuário  // Jorginho
  //    //Abrir Pemissão de Usuário
  UClassCliente.AbrirQueryPermissaoUsuario();
  btnOpcoes.Enabled := (DMCliente.fdqryLISTA_PERMISSAO_USUUSU_CLIENTE_F6.AsString = 'S');

 // Self.Height := 500;
  //Self.Width := 1150;
  // Guarda Sql Query
  SqlPadrao := DMCliente.fdqryLISTA_CLIENTE.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrCliente, FrmFtrCliente);
  // Abrir a Query que apresenta os dados no GRID
  UClassCliente.FecharQueryLista;
  UClassCliente.AbrirQueryLista();
//  // Configuração bordero de recebimento
//  UClassBorderoRecebimento.AbrirQueryConf;
  //btnReceber.Enabled := (TGlobal.GetInstance.UsuFiltrarFinanceiro = 'S');
  edtFiltro.SetFocus;
end;

procedure TFrmCadCliente.LerConfigConsulta;
var
  ArquivoINI : TIniFile;
  caminhoINI: String;
  vTodaParte: Boolean;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    chkTodaParte.Checked := ArquivoINI.ReadBool('CONSULTA', 'CLIENTE', vTodaParte);
  finally
    ArquivoINI.Free;
  end;
end;

end.
