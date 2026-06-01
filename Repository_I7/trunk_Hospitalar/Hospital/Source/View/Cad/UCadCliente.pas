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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.IniFiles, System.StrUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, cxProgressBar, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmCadCliente = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CLI_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_STATUS: TcxGridDBColumn;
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
    cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_GRUPO: TcxGridDBColumn;
    AlterarVrios1: TMenuItem;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    N1: TMenuItem;
    btnImprimirCarne: TcxButton;
    btnImprimirFicha: TcxButton;
    pnlDependentes: TPanel;
    grpColaboradores: TGroupBox;
    grpEmpresa: TGroupBox;
    cxgrd31: TcxGrid;
    cxgrdbtblvwcxgrd11: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CARTEIRA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_EMITIDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CELULAR: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_ENDERECO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_BAIRRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_NUMERO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11CID_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11EST_SIGLA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CEP: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CPF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_RG: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_DT_CADASTRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_SEXO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_PARENTESCO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_PROFISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_EST_CIVIL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_NOME_MAE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CARTEIRA_TRABALHO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_SERIE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_EMAIL: TcxGridDBColumn;
    cxgrdlvlcxgrd21: TcxGridLevel;
    cxgrd311: TcxGrid;
    cxgrdbtblvwcxgrd111: TcxGridDBTableView;
    cxgrdlvlcxgrd211: TcxGridLevel;
    cxgrdbclmncxgrdbtblvwcxgrd111CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_BLOQUEADO: TcxGridDBColumn;
    btnBaixarBoleta: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn1Click(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfiguraClick(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnImprimirFichaClick(Sender: TObject);
    procedure btnImprimirCarneClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnBaixarBoletaClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao(pId: Integer = 0);
    procedure LerConfigConsulta();
    procedure AbrirFormularioTaxaAdesao();
    procedure AbrirFormularioGerarCarne();
  public
    { Public declarations }
  end;

var
  FrmCadCliente: TFrmCadCliente;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UManCliente, UClassRegistroUtilizado,
  UClassGlobal, UFtrCliente, UManClienteConfig, UClassBorderoRecebimento, UDMBorderoRecebimento, UDMBase, UFrmManTaxaAdesao, UClassRecebimento, UManGerarCarne, UCadTaxaAdesao;

procedure TFrmCadCliente.AbrirFormularioGerarCarne;
var
  pGerar: TParametro;
begin
  try
    pGerar.pInteger01 := DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger;
    frmManGerarCarne := TfrmManGerarCarne.Create(Self, 'A', pGerar);
    frmManGerarCarne.ShowModal;
  finally
    frmManGerarCarne.Release;
  end;
end;

procedure TFrmCadCliente.AbrirFormularioTaxaAdesao;
var
  pAdesao: TParametro;
begin
  try
    pAdesao.pInteger01 := DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger;
    frmManTaxaAdesao := TfrmManTaxaAdesao.Create(Self, 'A', pAdesao);
    frmManTaxaAdesao.ShowModal;
  finally
    frmManTaxaAdesao.Release;
  end;
end;

procedure TFrmCadCliente.AbrirFormularioManutencao(pId: Integer = 0);
begin
  if (DMCliente.fdqryLISTA_CLIENTE.State in [dsEdit]) then
    DMCliente.fdqryLISTA_CLIENTE.Post;

  if (DMCliente.fdqryLISTA_CLIENTE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if not(pId > 0) then
  begin
    if (vAcaoManutencao <> 'I') then
      pId := DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger;

    if not(UClassRegistroUtilizado.VerificarRegistro('CLIENTE', DMCliente.fdqryLISTA_CLIENTECLI_ID.AsString, vAcaoManutencao)) then
      Exit;
  end;

  try
    ParametroAbertura.pInteger01 := pId;
    ParametroAbertura.pString01 := 'MANUAL';
    if UClassCliente.AbrirManutencaoCliente(vAcaoManutencao, ParametroAbertura) > 0 then
    begin
      if DMCliente.fdqryLISTA_CLIENTE.Active then
      begin
        DMCliente.fdqryLISTA_CLIENTE.Refresh;
        DMCliente.fdqryLISTA_CLIENTE.Locate('cli_id', FrmManCliente.ParametroAbertura.pInteger01);
      end;
    end;
  finally
   // FreeandNil(FrmManNotaFiscalEmitida);
  end;

  DMCliente.fdqryLISTA_CLIENTE.Refresh;
end;

procedure TFrmCadCliente.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadCliente.actExecute(Sender: TObject);
begin
  inherited;
  //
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

procedure TFrmCadCliente.btnBaixarBoletaClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'R';
  AbrirFormularioManutencao;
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

procedure TFrmCadCliente.btnImprimirCarneClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioGerarCarne;
end;

procedure TFrmCadCliente.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if (UClassRecebimento.VerificarDuplicidadeRecebimento('I',
                                                        EmptyStr,
                                                        DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger) > 0)
  then
  begin
    Application.CreateForm(TfrmCadTaxaAdesao, frmCadTaxaAdesao);
    try
      frmCadTaxaAdesao.pCliente := DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger;
      frmCadTaxaAdesao.ShowModal;
    finally
      FreeAndNil(frmCadTaxaAdesao);
    end;
  end
  else
  begin
    AbrirFormularioTaxaAdesao;
  end;
end;

procedure TFrmCadCliente.btnImprimirFichaClick(Sender: TObject);
begin
  inherited;
  UClassCliente.AbrirQueryImpressaoFichaCliente(DMCliente.fdqryLISTA_CLIENTECLI_ID.Asinteger);
  try
    try
      DMCliente.frxrFICHA_CLIENTE.ShowReport();
    finally
      DMCliente.fdqryFICHA_CLIENTE.Close;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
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

procedure TFrmCadCliente.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1CLI_BLOQUEADO.Index] = 'SIM') and
      (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1CLIG_DESCRICAO.Index] = 'PARTICULAR'))
  then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TFrmCadCliente.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  UClassCliente.AbrirQueryListaDependente(DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger);
  UClassCliente.AbrirQueryListaEmpresaCliente(DMCliente.fdqryLISTA_CLIENTECLI_GRUPO.AsInteger);
  DMCliente.fdqryLISTA_DEPENDENTE.Refresh;
  DMCliente.fdqryLISTA_EMPRESA.Refresh;
end;

procedure TFrmCadCliente.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'cli_rsocial_nome';
//    1: vCampo := 'cli_fantasia_apelido';
//    2: vCampo := 'cli_id';
//    3: vCampo := 'cli_cnpj_cpf';
//  end;
//  vValor := edtPesquisa.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassCliente.FiltrarQuery(vCampo, vValor, 'N', vTodaParte);
end;

procedure TFrmCadCliente.FormClose(Sender: TObject; var Action: TCloseAction);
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
  if (Key = VK_F7) then
  begin
    btnImprimirFicha.Click;
    Exit;
  end
  else
  if (Key = VK_F8) then
  begin
    btnImprimir.Click;
    Exit;
  end
  else
  if (Key = VK_F9) then
  begin
    btnImprimirCarne.Click;
    Exit;
  end
  else
  if (Key = VK_F12) then
  begin
    btnBaixarBoleta.Click;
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
  // Guarda Sql Query
  SqlPadrao := DMCliente.fdqryLISTA_CLIENTE.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrCliente, FrmFtrCliente);
  // Abrir a Query que apresenta os dados no GRID
  UClassCliente.FecharQueryLista;
  UClassCliente.AbrirQueryLista('F');
//  // Configuração bordero de recebimento
//  UClassBorderoRecebimento.AbrirQueryConf;
//  btnReceber.Enabled := (TGlobal.GetInstance.UsuFiltrarFinanceiro = 'S');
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
