unit UMovPedidoCompra;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, Data.DB,
  Vcl.StdCtrls, cxGridDBTableView, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  UManPedidoCompraSelProdutos, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, UMovPadrao, cxContainer, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, dxSkinWXI,
  dxUIAClasses, cxProgressBar, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmMovPedidoCompra = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1PDC_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_VALOR_PEDIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    ilPedido: TImageList;
    cxgrdbclmnCadastroDBTableView1PDC_DT_ENVIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PDC_DT_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    ilBotoes: TImageList;
    cxgrdCadastroDBTableView1PDC_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PDC_VALOR_IPI: TcxGridDBColumn;
    N1: TMenuItem;
    Anlisedecompras1: TMenuItem;
    cxgrdbclmnCadastroDBTableView1PDC_COTACAO: TcxGridDBColumn;
    mntmSaldoRestante1: TMenuItem;
    btnReceber: TcxButton;
    btnEnviar: TcxButton;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    actInativo1: TAction;
    actInativo2: TAction;
    actInativo3: TAction;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnEnviarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure Anlisedecompras1Click(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure mntmSaldoRestante1Click(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativo1Execute(Sender: TObject);
    procedure actInativo2Execute(Sender: TObject);
    procedure actInativo3Execute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioEnviarPedido();
    procedure GerarRelatorio;
    procedure EnviarPedidoRestante;
  public
    { Public declarations }
  end;

var
  FrmMovPedidoCompra: TFrmMovPedidoCompra;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UFtrPedidoCompra, UManPedidoCompra, UClassPedidoCompra,
  UClassRegistroUtilizado, UManPedidoCompraEnviar, UClassGlobal, MaskUtils, UManPedidoCompraConf, UDMBase;

procedure TFrmMovPedidoCompra.AbrirFormularioEnviarPedido;
begin
  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
    FrmManPedidoCompraEnviar := TFrmManPedidoCompraEnviar.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoCompraEnviar.ShowModal;
  finally
    FrmManPedidoCompraEnviar.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
  end;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovPedidoCompra.AbrirFormularioManutencao;
begin
  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') or (vAcaoManutencao = 'R') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
    FrmManPedidoCompra := TFrmManPedidoCompra.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoCompra.ShowModal;
  finally
    FrmManPedidoCompra.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
  end;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovPedidoCompra.actAtivoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoCompra.actInativo1Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoCompra.actInativo2Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoCompra.actInativo3Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoCompra.actInativoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmMovPedidoCompra.Anlisedecompras1Click(Sender: TObject);
var
  vSqlPadrao: string;
begin
  inherited;
  vSqlPadrao := DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Text;
  Application.CreateForm(TFrmManPedidoCompraSelProdutos, FrmManPedidoCompraSelProdutos);
  try
    FrmManPedidoCompraSelProdutos.ShowModal;
  finally
    FreeAndNil(FrmManPedidoCompraSelProdutos);
    UClassPedidoCompra.MarcarProdutos('N');
    DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Text := vSqlPadrao;
    UClassPedidoCompra.FecharQuerySelecionarProdutos;
  end;
end;

procedure TFrmMovPedidoCompra.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'P') then
        raise Exception.Create('Não é possível Alterar Pedido com Status PARCIALMENTE RECEBIDO.');
    end;

    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
      raise Exception.Create('Não é possível Alterar Pedido com Status RECEBIDO.');

    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Pedido com Status CANCELADO.');

    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'E') then
      if (MessageDlg('Pedido já foi enviado, se escolher alterá-lo seu status retornará para DIGITADO. ' + sLineBreak + 'Deseja Continuar?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Exit;

    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoCompra.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPedidoCompraConf, FrmManPedidoCompraConf);
  try
    FrmManPedidoCompraConf.ShowModal;
  finally
    FreeAndNil(FrmManPedidoCompraConf);
    //Abrir query configuração
    UClassPedidoCompra.AbrirQueryConf;
  end;

  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoCompra.FecharQueryLista;
  UClassPedidoCompra.AbrirQueryLista();

end;

procedure TFrmMovPedidoCompra.btnEnviarClick(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.AbrirQueryConf;
  try
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.RecordCount = 0) then
    begin
      if (MessageDlg('Envio do Pedido de Compra não Configurado, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        btnConfigura.Click;
      end;
    end;
    vAcaoManutencao := 'A';
    AbrirFormularioEnviarPedido;
  finally
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Close;
  end;
end;

procedure TFrmMovPedidoCompra.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrPedidoCompra.ShowModal;
end;

procedure TFrmMovPedidoCompra.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PEDIDO COMPRA', DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString)) then
  begin
    MessageDlg(vMensagem, mtWarning, [mbOK], 0);
    Exit;
  end;

  inherited;

  AbrirImpressao(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger);
end;

procedure TFrmMovPedidoCompra.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_PEDIDO_COMPRA', 'pdc_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.btnReceberClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'P') then
      raise Exception.Create('Não é possível Receber Pedido com Status PARCIALMENTE RECEBIDO.');
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
      raise Exception.Create('Não é possível Receber Pedido com Status RECEBIDO.');
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Receber Pedido com Status CANCELADO.');

    if (MessageDlg('Tem certeza que desejar receber o Pedido de compra?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)  then
    begin
      vAcaoManutencao := 'R';
      AbrirFormularioManutencao;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoCompra.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  mntmSaldoRestante1.Enabled := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'P');

  btnEnviar.Enabled  := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'A');

  if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    btnAlterar.Enabled := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'A') or (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'E');
    btnAlterar.Enabled := btnAlterar.Enabled;
  end;

  btnCancelar.Enabled := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString <> 'C');

  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') then
    btnCancelar.Caption := 'Cancelar Recto'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;

procedure TFrmMovPedidoCompra.EnviarPedidoRestante;
var
  pAbertura : TParametro;
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que desejar incluir um novo Pedido de compra com as quantidades não recebida do pedido selecionado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)  then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO NOVO PEDIDO DE COMPRA...', 0);
      try
        vAcaoManutencao := 'I';
        pAbertura.pInteger01 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
        UClassPedidoCompra.GerarPedidoExcedente(pAbertura);
      finally
        FreeAndNil(vHint);
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoCompra.FecharQueryLista();
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Close;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrPedidoCompra);
end;

procedure TFrmMovPedidoCompra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F5) then
    EnviarPedidoRestante
  else
  if (Key = VK_F6) then
    btnOpcoes.Click
  else
  if (Key = VK_F7) then
    btnReceber.Click
  else
  if (Key = VK_F9) then
    btnEnviar.Click;
end;

procedure TFrmMovPedidoCompra.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Pedido_Compra';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPedidoCompra, FrmFtrPedidoCompra);

  //Abrir query configuração
  UClassPedidoCompra.AbrirQueryConf;
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.RecordCount = 0) then
  begin
    if (MessageDlg('Pedido de Compra não Configurado, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      btnConfigura.Click;
    end;
  end;

  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoCompra.FecharQueryLista;
  UClassPedidoCompra.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovPedidoCompra.GerarRelatorio;
var
  vImpArquivo: string;
begin
  try
    vImpArquivo := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_ARQUIVO_IMPRESSAO.AsString;
    if FileExists(vImpArquivo) then
    begin
      with DMPedidoCompra.frxrprtPedidoCompra do
      begin
        // Abro o arquivo para impressão
        Clear;
        LoadFromFile(vImpArquivo);

        variables['vTituloRelatorio'] := QuotedStr('PEDIDO DE COMPRA');
        variables['vUsuario']         := QuotedStr('USUÁRIO: ' + TGlobal.GetInstance.UsuNome);
        variables['vDescFiltros']     := QuotedStr(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
        variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
        variables['vNumero']          := QuotedStr(TGlobal.GetInstance.EmpNumero);
        variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                 '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                 '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));

        DMPedidoCompra.frxrprtPedidoCompra.variables['vContato']         := QuotedStr(TGlobal.GetInstance.EmpContato);  //   ('NILSON JUNIOR. FONE: (32)3532-9256   CEL/FAX: (32)3532-9256');
        DMPedidoCompra.frxrprtPedidoCompra.variables['vCNPJ']            := QuotedStr(FormatMaskText('99.999.999/9999-99;0', TGlobal.GetInstance.EmpCnpj));
        DMPedidoCompra.frxrprtPedidoCompra.variables['vInscricao']       := QuotedStr(TGlobal.GetInstance.EmpIe);
        DMPedidoCompra.frxrprtPedidoCompra.ShowReport();
      end;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmMovPedidoCompra.mntmSaldoRestante1Click(Sender: TObject);
begin
  inherited;
  EnviarPedidoRestante;
end;

end.
