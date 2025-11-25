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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons,
  System.Variants, System.Win.ComObj;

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
    btnConfiguracao: TBitBtn;
    cxgrdCadastroDBTableView1CLI_NOME_MAE: TcxGridDBColumn;
    N1: TMenuItem;
    AlterarVriosClientes1: TMenuItem;
    cxgrdCadastroDBTableView1CLI_DIAS_CARENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_NR_PARCELAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_INTERVALO: TcxGridDBColumn;
    ImprimirContrato1: TMenuItem;
    gridItensDBTableViewCadastroDBTableView1CLI_CONTRATO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure AlterarVriosClientes1Click(Sender: TObject);
    procedure ImprimirContrato1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure ImprimirContrato();
  public
    { Public declarations }
  end;

var
  FrmCadCliente: TFrmCadCliente;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UManCliente, UClassRegistroUtilizado,
  UManAlteraVendedorCliente, UClassGlobal, UFtrCliente,
  UManClienteAlterarVarios, UManClienteConfig;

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

procedure TFrmCadCliente.AlterarVriosClientes1Click(Sender: TObject);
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

procedure TFrmCadCliente.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManClienteConfig, frmManClienteConfig);
  try
    frmManClienteConfig.ShowModal;
  finally
    FreeAndNil(frmManClienteConfig);
  end;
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
  Self.Width := 1150;
  // Guarda Sql Query
  SqlPadrao := DMCliente.fdqryLISTA_CLIENTE.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrCliente, FrmFtrCliente);
  // Abrir a Query que apresenta os dados no GRID
  UClassCliente.FecharQueryLista;
  UClassCliente.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

procedure TFrmCadCliente.ImprimirContrato;
var
  vCaminhoOrigem, vCaminhoDestino: string;
  wideOrigem   : array[0..999] of WideChar;
  wideDestino   : array[0..999] of WideChar;
  findtext, ReplaceWith, Replace: string;
  WApp: variant; // variável associada ao aplicativo Microsoft Word
  WDoc: variant; // variável associada ao documento criado no Word
begin
  inherited;
  vCaminhoOrigem := (ExtractFilePath(Application.ExeName) +
                     'Contrato\' +
                     'Modelo_Contrato.doc');

  vCaminhoDestino := (ExtractFilePath(Application.ExeName) +
                     'Contrato\' +
                     'Contrato_' +
                     DMCliente.fdqryLISTA_CLIENTECLI_ID.AsString +
                     '.doc');

  if FileExists(vCaminhoOrigem) then
  begin
    DeleteFile(vCaminhoDestino);  
  
    if CopyFile(StringToWideChar(vCaminhoOrigem, wideOrigem, 1000), StringToWideChar(vCaminhoDestino, wideDestino, 1000), True) then
    begin
      // verifica se o Microsoft Word já está aberto
      if (VarIsEmpty(WApp)) then 
        WApp := CreateOleObject('Word.Application');

      // cria um documento no Word a partir do modelo do recibo
      WDoc := WApp.Documents.open(vCaminhoDestino);      

      //Substitui os dados no word
      wdoc.Content.Find.Execute(FindText := '@Cliente', ReplaceWith := DMCliente.fdqryLISTA_CLIENTECLI_RSOCIAL_NOME.AsString, Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@Endereco', ReplaceWith := DMCliente.fdqryLISTA_CLIENTECLI_ENDERECO.AsString + ' ' + DMCliente.fdqryLISTA_CLIENTECLI_NUMERO.AsString, Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@Bairro', ReplaceWith := DMCliente.fdqryLISTA_CLIENTECLI_BAIRRO.AsString, Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@Cep', ReplaceWith := TGlobal.GetInstance.FormatarCampo('CEP', DMCliente.fdqryLISTA_CLIENTECLI_CEP.AsString), Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@Cidade', ReplaceWith := DMCliente.fdqryLISTA_CLIENTECID_NOME.AsString, Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@UF', ReplaceWith := DMCliente.fdqryLISTA_CLIENTEEST_SIGLA.AsString, Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@Cnpj', ReplaceWith := TGlobal.GetInstance.FormatarCampo('CNPJ', DMCliente.fdqryLISTA_CLIENTECLI_CNPJ_CPF.AsString), Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@IE', ReplaceWith := DMCliente.fdqryLISTA_CLIENTECLI_IE_RG.AsString, Replace := 2);

      wdoc.Content.Find.Execute(FindText := '@Responsavel', ReplaceWith := DMCliente.fdqryLISTA_CLIENTECLI_CONTRATO_RESPONSAVEL.AsString, Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@CPF', ReplaceWith := TGlobal.GetInstance.FormatarCampo('CPF', DMCliente.fdqryLISTA_CLIENTECLI_CONTRATO_CPF.AsString), Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@CI', ReplaceWith := DMCliente.fdqryLISTA_CLIENTECLI_CONTRATO_CI.AsString, Replace := 2);

      wdoc.Content.Find.Execute(FindText := '@Valor', ReplaceWith := FormatCurr('##,##0.00', DMCliente.fdqryLISTA_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency), Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@Extenso', ReplaceWith := TGlobal.GetInstance.valorPorExtenso(DMCliente.fdqryLISTA_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency), Replace := 2);

      wdoc.Content.Find.Execute(FindText := '@Emissao', ReplaceWith := FormatDateTime('DD/MM/YYYY', DMCliente.fdqryLISTA_CLIENTECLI_DT_INICIO.AsDateTime), Replace := 2);
      wdoc.Content.Find.Execute(FindText := '@Assinado', ReplaceWith := UpperCase(formatdatetime('dd mmmm yyyy', DMCliente.fdqryLISTA_CLIENTECLI_DT_CONTRATO.AsDateTime)), Replace := 2);

      WApp.Visible := True;
    end;
  end;

end;

procedure TFrmCadCliente.ImprimirContrato1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE...GERANDO CONTRATO...', 100);
    ImprimirContrato;
    FreeAndNil(vHint);
  except
    on E : Exception do
    begin
      FreeAndNil(vHint);
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;  
end;

end.
