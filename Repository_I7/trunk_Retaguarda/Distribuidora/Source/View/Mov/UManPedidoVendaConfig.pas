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
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.Menus,
  cxButtons, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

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
    dlgOpenPicPicture: TOpenPictureDialog;
    Label3: TLabel;
    Label11: TLabel;
    dbcbbPVC_ENVIA_DESCONTO_NOTA: TJvDBComboBox;
    dbcbbPVC_RECALCULAR_FORMA_PAGTO: TJvDBComboBox;
    lbl7: TLabel;
    lbl8: TLabel;
    chckPVC_BLOQUEAR_FINANCEIRO: TcxDBCheckBox;
    chckPVC_BLOQUEAR_ESTOQUE: TcxDBCheckBox;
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
    chckPVC_INCLUIR_TABELA_SEM_ITEM: TcxDBCheckBox;
    chckPVC_ALTERAR_TABELA_NO_ITEM: TcxDBCheckBox;
    chckPVC_VALIDAR_FINANCA_GRAVAR: TcxDBCheckBox;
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
    dbcbbPVC_OPCAO_DESCONTO_ITEM: TJvDBComboBox;
    Label10: TLabel;
    grpTemporizador: TGroupBox;
    lbl11: TLabel;
    dbedtPVC_TEMPO_ATUALIZACAO: TJvDBCalcEdit;
    chckPVC_REPETIR_PRODUTO: TcxDBCheckBox;
    dbedtPVC_NATUREZA_OPERACAO: TJvDBComboEdit;
    lbl41: TLabel;
    btnIncluirNatOp: TSpeedButton;
    btnAlterarNatOp: TSpeedButton;
    edtDescricaoNatOp: TcxTextEdit;
    lbl48: TLabel;
    grpImpressaoRepresentada: TGroupBox;
    lbl6: TLabel;
    lbl12: TLabel;
    dbedtPVC_ARQUIVO_IMPRESSAO: TJvDBComboEdit;
    edtImpressaoPedido: TcxTextEdit;
    grpImpressaoCliente: TGroupBox;
    Label9: TLabel;
    Label13: TLabel;
    dbedtPVC_ARQUIVO_IMPRESSAO_CLIENTE: TJvDBComboEdit;
    edtImpressaoPedidoCliente: TcxTextEdit;
    dbcbbPVC_TIPO_FRETE: TJvDBComboBox;
    Label2: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure chkTodosPedidosClick(Sender: TObject);
    procedure edtCodigoFormaPgtoButtonClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure edtCodigoFormaPgtoExit(Sender: TObject);
    procedure dbedtPVC_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtPVC_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtPVC_NATUREZA_OPERACAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirNatOpClick(Sender: TObject);
    procedure btnAlterarNatOpClick(Sender: TObject);
    procedure btnArquivoClienteClick(Sender: TObject);
    procedure dbedtPVC_ARQUIVO_IMPRESSAOButtonClick(Sender: TObject);
    procedure dbedtPVC_ARQUIVO_IMPRESSAO_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtPVC_ARQUIVO_IMPRESSAOExit(Sender: TObject);
    procedure dbedtPVC_ARQUIVO_IMPRESSAO_CLIENTEExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosFormaPgto;
    procedure CarregarDadosNatOp();
    procedure CarregarDadosImpressaoPedidoRepresentada;
    procedure CarregarDadosImpressaoPedidoClientes;
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaConfig: TFrmManPedidoVendaConfig;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UClassFormaPagto, UDMFormaPagto, UntPesquisar, UDMNaturezaOperacao, UClassNaturezaOperacao, UManNaturezaOperacao, UManPesquisaRelatorio,
  UGeradorRelatorio;

procedure TFrmManPedidoVendaConfig.btnAlterarNatOpClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_NATUREZA_OPERACAO.AsInteger > 0))then
    Exit;
  vAbertura.pInteger01 := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_NATUREZA_OPERACAO.AsInteger;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'A', vAbertura);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
    dbedtPVC_NATUREZA_OPERACAO.SetFocus;
  end;

end;

procedure TFrmManPedidoVendaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmManPedidoVendaConfig.btnArquivoClienteClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO_CLIENTE.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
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

procedure TFrmManPedidoVendaConfig.btnIncluirNatOpClick(Sender: TObject);
var
  vAberturaNatOp: TParametro;
begin
  inherited;
  vAberturaNatOp.pInteger01 := 0;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'I', vAberturaNatOp);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
    dbedtPVC_NATUREZA_OPERACAO.SetFocus;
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

procedure TFrmManPedidoVendaConfig.CarregarDadosImpressaoPedidoClientes;
var
  vRel: TRelatorio;
begin
  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO_CLIENTE.AsString = EmptyStr) then
  begin
    edtImpressaoPedidoCliente.Clear;
    Exit;
  end;
  vRel := UGeradorRelatorio.RetornarDadosRelatorio(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO_CLIENTE.AsString);
  try
    if (Acao = 'I') and (vRel.CDArquivo = EmptyStr) then
    begin
      MessageDlg('Relatório não encontrado, verifique!', mtWarning, [mbOk], 0);
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO_CLIENTE.Clear;
      dbedtPVC_ARQUIVO_IMPRESSAO_CLIENTE.SetFocus;
      Exit;
    end;
    edtImpressaoPedidoCliente.Text := vRel.Nome;
  finally
    FreeAndNil(vRel);
  end;
end;

procedure TFrmManPedidoVendaConfig.CarregarDadosImpressaoPedidoRepresentada;
var
  vRel: TRelatorio;
begin
  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString = EmptyStr) then
  begin
    edtImpressaoPedido.Clear;
    Exit;
  end;
  vRel := UGeradorRelatorio.RetornarDadosRelatorio(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString);
  try
    if (Acao = 'I') and (vRel.CDArquivo = EmptyStr) then
    begin
      MessageDlg('Relatório não encontrado, verifique!', mtWarning, [mbOk], 0);
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.Clear;
      dbedtPVC_ARQUIVO_IMPRESSAO.SetFocus;
      Exit;
    end;
    edtImpressaoPedido.Text := vRel.Nome;
  finally
    FreeAndNil(vRel);
  end;
end;

procedure TFrmManPedidoVendaConfig.CarregarDadosNatOp;
var
  vNaturezaOperacao: TNaturezaOperacao;
begin
  edtDescricaoNatOp.Clear;
  if (dbedtPVC_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_NATUREZA_OPERACAO.AsInteger);
  if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      dbedtPVC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtPVC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    if not(vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtPVC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser destinada a CLIENTE');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtPVC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada no Pedido.');
    end;
  end;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricao;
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

procedure TFrmManPedidoVendaConfig.dbedtPVC_ARQUIVO_IMPRESSAOButtonClick(
  Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPesquisaRelatorio, FrmManPesquisaRelatorio);
  try
    if (FrmManPesquisaRelatorio.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString := FrmManPesquisaRelatorio.vRelatorio;
      CarregarDadosImpressaoPedidoRepresentada;
      dbedtPVC_ARQUIVO_IMPRESSAO.SetFocus;
    end;
  finally
    FreeAndNil(FrmManPesquisaRelatorio);
  end;
end;

procedure TFrmManPedidoVendaConfig.dbedtPVC_ARQUIVO_IMPRESSAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosImpressaoPedidoRepresentada;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.dbedtPVC_ARQUIVO_IMPRESSAO_CLIENTEButtonClick(
  Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPesquisaRelatorio, FrmManPesquisaRelatorio);
  try
    if (FrmManPesquisaRelatorio.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO_CLIENTE.AsString := FrmManPesquisaRelatorio.vRelatorio;
      CarregarDadosImpressaoPedidoClientes;
      dbedtPVC_ARQUIVO_IMPRESSAO_CLIENTE.SetFocus;
    end;
  finally
    FreeAndNil(FrmManPesquisaRelatorio);
  end;
end;

procedure TFrmManPedidoVendaConfig.dbedtPVC_ARQUIVO_IMPRESSAO_CLIENTEExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosImpressaoPedidoClientes;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.dbedtPVC_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.dbedtPVC_NATUREZA_OPERACAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.dbedtPVC_NATUREZA_OPERACAOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtPVC_NATUREZA_OPERACAO.Text = EmptyStr)) then
    dbedtPVC_NATUREZA_OPERACAOButtonClick(self);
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

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO.AsString = EmptyStr) then
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO.AsString := 'F';

    CarregarDadosNatOp;

    dbedtPVC_ARQUIVO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
