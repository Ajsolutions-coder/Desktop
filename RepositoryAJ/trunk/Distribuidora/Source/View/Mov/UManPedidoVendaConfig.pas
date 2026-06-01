unit UManPedidoVendaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxCheckBox, System.IniFiles, System.StrUtils, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, dxSkinWXI, dxUIAClasses;

type
  TFrmManPedidoVendaConfig = class(TFrmManPadrao)
    grpConfiguracoes: TGroupBox;
    Label4: TLabel;
    Label8: TLabel;
    dbcbbPVC_TIPO_ACRESCIMO_ITEM: TJvDBComboBox;
    dbcbbPVC_TIPO_DESCONTO_ITEM: TJvDBComboBox;
    grpImpressao: TGroupBox;
    dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox;
    lbl5: TLabel;
    dbedtPVC_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    lbl6: TLabel;
    dlgOpenPicPicture: TOpenPictureDialog;
    Label12: TLabel;
    dbcbbPVC_ORDEM_ITENS_IMP: TJvDBComboBox;
    Label3: TLabel;
    Label11: TLabel;
    Label2: TLabel;
    dbcbbPVC_ENVIA_DESCONTO_NOTA: TJvDBComboBox;
    dbcbbPVC_RECALCULAR_FORMA_PAGTO: TJvDBComboBox;
    dbcbbPVC_TIPO_FRETE: TJvDBComboBox;
    lbl7: TLabel;
    lbl8: TLabel;
    chckPVC_DESTACA_TRANSPORTADOR_NF: TcxDBCheckBox;
    chckPVC_GERAR_OP: TcxDBCheckBox;
    chckPVC_IMPORTAR_ITENS: TcxDBCheckBox;
    chckPVC_ENTREGAR_PARCIAL: TcxDBCheckBox;
    chckPVC_BLOQUEAR_FINANCEIRO: TcxDBCheckBox;
    chckPVC_BLOQUEAR_ESTOQUE: TcxDBCheckBox;
    dbchkPVC_OCULTAR_EMPRESA: TcxDBCheckBox;
    chckPVC_MOSTRAR_IMPRESSAO: TcxDBCheckBox;
    dbcbbPVC_MODELO_ETIQUETA: TJvDBComboBox;
    lbl4: TLabel;
    grpVolume: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPVC_ESPECIE: TcxDBTextEdit;
    dbedtPVC_MARCA: TcxDBTextEdit;
    dbedtPVC_NUMERACAO: TcxDBTextEdit;
    chkTodosPedidos: TcxCheckBox;
    chkFiltrarUsuario: TcxCheckBox;
    Label1: TLabel;
    dbedtPVC_PERCENTUAL_AJUSTE: TJvDBCalcEdit;
    Label5: TLabel;
    dbedtPVC_COPIAS: TJvDBCalcEdit;
    Label6: TLabel;
    dbcbbPVC_TIPO_FOLHA: TJvDBComboBox;
    chckPVC_INCLUIR_TABELA_SEM_ITEM: TcxDBCheckBox;
    chckPVC_ALTERAR_TABELA_NO_ITEM: TcxDBCheckBox;
    chckPVC_VENDA_MENOR_CUSTO: TcxDBCheckBox;
    chckPVC_VALIDAR_FINANCA_GRAVAR: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    dbcbbPVC_VERSAO_TABLET: TJvDBComboBox;
    Label7: TLabel;
    chckPVC_ALTERA_DESCRICAO_ITEM: TcxDBCheckBox;
    chckPVC_DESCONTO_PROMOCAO: TcxDBCheckBox;
    tsFormasPgto: TTabSheet;
    pnlIncricaoST: TPanel;
    cxgrdTributos: TcxGrid;
    cxgrdbtblvw4: TcxGridDBTableView;
    cxgrdlvl5: TcxGridLevel;
    pnl4: TPanel;
    grp6: TGroupBox;
    lbl9: TLabel;
    btnExcluirRegistro: TBitBtn;
    btnIncluirRegistro: TBitBtn;
    edtCodigoFormaPgto: TJvComboEdit;
    edtDescricaoFormaPgto: TcxTextEdit;
    cxgrdbclmncxgrdbtblvw4PVPL_FORMA_PGTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4FPG_DESCRICAO: TcxGridDBColumn;
    lbl3: TLabel;
    lbl10: TLabel;
    chckPVC_DESCONTO_CAPA_ITEM: TcxDBCheckBox;
    dbcbbPVC_OPCAO_DESCONTO_ITEM: TJvDBComboBox;
    Label10: TLabel;
    grpTemporizador: TGroupBox;
    lbl11: TLabel;
    dbedtPVC_TEMPO_ATUALIZACAO: TJvDBCalcEdit;
    chckPVC_GERAR_NOTA_DEPOIS: TcxDBCheckBox;
    chckPVC_REPETIR_PRODUTO: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    chckUSU_PEDIDO_ALTERAR_VEND: TcxDBCheckBox;
    chckUSU_PEDIDO_COMISSAO: TcxDBCheckBox;
    chckUSU_PEDIDO_FORMA_PGTO: TcxDBCheckBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure chkTodosPedidosClick(Sender: TObject);
    procedure edtCodigoFormaPgtoButtonClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure edtCodigoFormaPgtoExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure CarregarDadosFormaPgto;
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaConfig: TFrmManPedidoVendaConfig;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UClassFormaPagto, UDMFormaPagto, UntPesquisar, UClassUsuario,
  UDMUsuario;

procedure TFrmManPedidoVendaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmManPedidoVendaConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoVenda.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.btnConfirmarClick(Sender: TObject);
Var ArqINI : String ;
    INI : TIniFile;
    vHintNFe: THintWindow;
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoVenda.FinalizarCadastroConf('CON');

    ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');

    INI := TIniFile.Create(ArqINI);
    try
      INI.WriteString('PEDIDO VENDA','MostrarTodos', IfThen(chkTodosPedidos.Checked = True, 'S', 'N'));
      INI.WriteString('PEDIDO VENDA','FiltrarPorUsuario', IfThen(chkFiltrarUsuario.Checked = True, 'S', 'N'));
    finally
      INI.Free ;
    end;

    // CARREGAR PARÂMETROS DO SISTEMA
    vHintNFe := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
    try
      TGlobal.GetInstance.CarregarParametrosSistema(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.UsuId);
      //FrmPrincipal.CarregarParametrosSistema();
    finally
      FreeAndNil(vHintNFe);
    end;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PGTO_LIB.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      DMPedidoVenda.fdqryLISTA_PGTO_LIB.Delete;
      DMPedidoVenda.fdqryLISTA_PGTO_LIB.Refresh;
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (Trim(edtCodigoFormaPgto.Text) = EmptyStr) then
  begin
    edtCodigoFormaPgto.SetFocus;
    raise Exception.Create('CÓDIGO FORMA PGTO não pode ser vazio.');
  end;

  if not(UClassPedidoVenda.VerificaSeExisteFormaPgtoLiberada(StrToIntDef(edtCodigoFormaPgto.Text, 0))) then
  begin
    UClassPedidoVenda.InserirTabelaFormaPgtoLiberada(StrToIntDef(edtCodigoFormaPgto.Text, 0));
    edtCodigoFormaPgto.Clear;
  end;
  DMPedidoVenda.fdqryLISTA_PGTO_LIB.Refresh;
  edtCodigoFormaPgto.SetFocus;
end;

procedure TFrmManPedidoVendaConfig.CarregarDadosFormaPgto;
var
  vFormaPgto: TFormaPagto;
begin
  if (edtCodigoFormaPgto.Text = EmptyStr) then
  begin
    edtDescricaoFormaPgto.Clear;
    Exit;
  end;
  vFormaPgto := UClassFormaPagto.RetornarDadosFormaPagto(StrToInt(edtCodigoFormaPgto.Text));
  try
    edtCodigoFormaPgto.Text := IntToStr(vFormaPgto.FpgId);
    edtDescricaoFormaPgto.Text := vFormaPgto.FpgDescricao;
  finally
    FreeAndNil(vFormaPgto);
  end;
end;

procedure TFrmManPedidoVendaConfig.chkTodosPedidosClick(Sender: TObject);
begin
  inherited;
  chkFiltrarUsuario.Enabled := chkTodosPedidos.Checked = True;
  if (chkTodosPedidos.Checked = False) then
  begin
    chkFiltrarUsuario.Checked := False;
    chkFiltrarUsuario.Enabled := False;
  end;
end;

procedure TFrmManPedidoVendaConfig.edtCodigoFormaPgtoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFormaPgto.Text := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsString;
        CarregarDadosFormaPgto;
        btnIncluirRegistro.Click;
        edtCodigoFormaPgto.SetFocus;
      end
      else
        edtCodigoFormaPgto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.edtCodigoFormaPgtoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPgto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMUsuario.fdqryTB_USUARIO.Close;
end;

procedure TFrmManPedidoVendaConfig.FormShow(Sender: TObject);
var
  ArquivoINI : TIniFile;
  vFiltrarTodosPedidos, vFiltrarUsuario: string;
begin
  inherited;
  try
    UClassPedidoVenda.IniciarCadastroConf();

    ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
    try
      vFiltrarTodosPedidos := ArquivoINI.ReadString('PEDIDO VENDA', 'MostrarTodos', 'N');
      vFiltrarUsuario := ArquivoINI.ReadString('PEDIDO VENDA', 'FiltrarPorUsuario', 'N');
    finally
      ArquivoINI.Free;
    end;

    chkTodosPedidos.Checked := (vFiltrarTodosPedidos = 'S');
    chkFiltrarUsuario.Checked := (vFiltrarUsuario = 'S');

    if (chkTodosPedidos.Checked = False) then
    begin
      chkFiltrarUsuario.Checked := False;
      chkFiltrarUsuario.Enabled := False;
    end;

    UClassPedidoVenda.AbrirQueryListaFormaPgtoLiberada;

    dbcbbPVC_TIPO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
