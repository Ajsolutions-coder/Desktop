unit UManClienteAlterar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Buttons,
  JvBaseEdits, JvDBControls, Vcl.StdCtrls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, DB,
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
  dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TfrmManClienteAlterar = class(TFrmManPadrao)
    pnlDadosComeciais: TPanel;
    pnlDiversos3: TPanel;
    pnlDiversos1: TPanel;
    grpRegiao: TGroupBox;
    btnIncluirRegiao: TSpeedButton;
    btnAlterarRegiao: TSpeedButton;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtCLI_REGIAO: TJvDBComboEdit;
    edtRegiao: TcxTextEdit;
    pnlDiversos2: TPanel;
    grpDiversos: TGroupBox;
    lbl40: TLabel;
    lbl52: TLabel;
    lbl53: TLabel;
    lbl48: TLabel;
    lbl49: TLabel;
    lbl50: TLabel;
    lbl51: TLabel;
    lbl41: TLabel;
    lbl54: TLabel;
    lbl55: TLabel;
    lbl56: TLabel;
    lbl57: TLabel;
    lbl58: TLabel;
    lbl59: TLabel;
    lbl60: TLabel;
    lbl66: TLabel;
    dbedtCLI_VENDEDOR: TJvDBComboEdit;
    edtNomeVendedor: TcxTextEdit;
    dbedtCLI_FORMA_PGTO: TJvDBComboEdit;
    edtFormaPagto: TcxTextEdit;
    dbcbbCLI_ESPECIAL: TJvDBComboBox;
    dbedtCLI_ESP_PERCENTUAL_DESCONTO: TJvDBCalcEdit;
    dbedtCLI_AJUSTE: TJvDBCalcEdit;
    dbcbbCLI_AJUSTAR: TJvDBComboBox;
    dbcbbCLI_BLOQUEADO: TJvDBComboBox;
    dbcbbCLI_REGIME: TJvDBComboBox;
    dbedtCLI_FORMA_PAGTO_TABLET: TJvDBComboEdit;
    edtFormaPagtoTablet: TcxTextEdit;
    dbcbbCLI_ALTERAR_FORMA_PAGTO: TJvDBComboBox;
    dbedtCLI_TABELA_PRECO: TJvDBComboEdit;
    edtDescricaoTabelaPreco: TcxTextEdit;
    dbcbbCLI_PERMITE_DESCONTO: TJvDBComboBox;
    grpGrupo: TGroupBox;
    btnIncluirGrupo: TSpeedButton;
    btnAlterarGrupo: TSpeedButton;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtCLI_GRUPO: TJvDBComboEdit;
    edtGrupoCliente: TcxTextEdit;
    grpStatus: TGroupBox;
    dbcbbCLI_STATUS: TJvDBComboBox;
    grpCidade: TGroupBox;
    cbbCLI_CIDADE: TcxDBLookupComboBox;
    lbl7: TLabel;
    lblUF: TLabel;
    lbl8: TLabel;
    lblCodMunicipio: TLabel;
    lbl9: TLabel;
    grpCredito: TGroupBox;
    lbl47: TLabel;
    dbedtCLI_LIMITE_CREDITO: TJvDBCalcEdit;
    grpPrazoCliente: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtCLI_NR_PARCELAS: TJvDBCalcEdit;
    dbedtCLI_INTERVALO: TJvDBCalcEdit;
    btnIncluirTabela: TSpeedButton;
    btnAlterarTabela: TSpeedButton;
    btnIncluirVendedor: TSpeedButton;
    btnAlterarVendedor: TSpeedButton;
    btnIncluirForma: TSpeedButton;
    btnAlterarForma: TSpeedButton;
    btnIncluirFormaTablet: TSpeedButton;
    btnAlterarFormaTablet: TSpeedButton;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirRegiaoClick(Sender: TObject);
    procedure btnAlterarRegiaoClick(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
    procedure btnIncluirTabelaClick(Sender: TObject);
    procedure btnIncluirVendedorClick(Sender: TObject);
    procedure btnIncluirFormaClick(Sender: TObject);
    procedure btnAlterarTabelaClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btnAlterarFormaClick(Sender: TObject);
    procedure btnAlterarFormaTabletClick(Sender: TObject);
    procedure dbedtCLI_REGIAOButtonClick(Sender: TObject);
    procedure dbedtCLI_GRUPOButtonClick(Sender: TObject);
    procedure dbedtCLI_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbedtCLI_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtCLI_FORMA_PGTOButtonClick(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETButtonClick(Sender: TObject);
    procedure dbedtCLI_REGIAOExit(Sender: TObject);
    procedure dbedtCLI_GRUPOExit(Sender: TObject);
    procedure dbedtCLI_TABELA_PRECOExit(Sender: TObject);
    procedure dbedtCLI_VENDEDORExit(Sender: TObject);
    procedure dbedtCLI_FORMA_PGTOExit(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETExit(Sender: TObject);
    procedure dbedtCLI_REGIAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLI_GRUPOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLI_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLI_VENDEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLI_FORMA_PGTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLI_FORMA_PAGTO_TABLETKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbbCLI_CIDADEExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarFormaPagamento;
    procedure CarregarFormaPagamentoTablet;
    procedure CarregarVendedor;
    procedure CarregarTabelaPreco;
    procedure CarregarClienteGrupo;
    procedure CarregarDadosRegiao;
    procedure CarregarDadosCidade;

  public
    { Public declarations }
  end;

var
  frmManClienteAlterar: TfrmManClienteAlterar;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UClassGlobal, UManRegiao, UManClienteGrupo,
  UManTabelaPreco, UManVendedor, UManFormaPagto, UntPesquisar, UClassRegiao,
  UDMRegiao, UClassClienteGrupo, UDMClienteGrupo, UClassFormaPagto,
  UDMFormaPagto, UClassTabelaPreco, UDMTabelaPreco, UClassVendedor, UDMVendedor,
  UDMCidade, UClassCidade;

procedure TfrmManClienteAlterar.btnAlterarFormaClick(Sender: TObject);
var
  vAberturaForma: TParametro;
begin
  inherited;
  try
    if (not (DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PGTO.AsInteger > 0))then
      Exit;
    vAberturaForma.pInteger01 := DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PGTO.AsInteger;
    try
      FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaForma);
      FrmManFormaPagto.ShowModal;
    finally
      FrmManFormaPagto.Release;
    end;
  finally
    dbedtCLI_FORMA_PGTO.SetFocus;
  end;
end;

procedure TfrmManClienteAlterar.btnAlterarFormaTabletClick(Sender: TObject);
var
  vAberturaFormaTablet: TParametro;
begin
  inherited;
  try
    if (not (DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PAGTO_TABLET.AsInteger > 0))then
      Exit;
    vAberturaFormaTablet.pInteger01 := DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PAGTO_TABLET.AsInteger;
    try
      FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaTablet);
      FrmManFormaPagto.ShowModal;
    finally
      FrmManFormaPagto.Release;
    end;
  finally
    dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
  end;
end;

procedure TfrmManClienteAlterar.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  try
    if (not (DMCliente.fdmtbCLIENTE_ALTERARCLI_GRUPO.AsInteger > 0))then
      Exit;
    vAberturaGrupo.pInteger01 := DMCliente.fdmtbCLIENTE_ALTERARCLI_GRUPO.AsInteger;
    try
      frmManClienteGrupo := TfrmManClienteGrupo.Create(Self, 'A', vAberturaGrupo);
      frmManClienteGrupo.ShowModal;
    finally
      frmManClienteGrupo.Release;
    end;
  finally
    dbedtCLI_GRUPO.SetFocus;
  end;
end;

procedure TfrmManClienteAlterar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManClienteAlterar.btnConfirmarClick(Sender: TObject);
var
  vNumeroClientes: Integer;
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if (MessageDlg('Deseja Alterar os Clientes?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;

    // Gravar MemTable
    if (DMCliente.fdmtbCLIENTE_ALTERAR.State in [dsEdit, dsInsert]) then
      DMCliente.fdmtbCLIENTE_ALTERAR.Post;

    vNumeroClientes := UClassCliente.AlterarClientesSelecionados();
    MessageDlg(IntToStr(vNumeroClientes) + ' Clientes Alterados!', mtInformation, [mbOK], 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.btnAlterarTabelaClick(Sender: TObject);
var
  vAberturaTabela: TParametro;
begin
  inherited;
  try
    if (not (DMCliente.fdmtbCLIENTE_ALTERARCLI_TABELA_PRECO.AsInteger > 0))then
      Exit;
    vAberturaTabela.pInteger01 := DMCliente.fdmtbCLIENTE_ALTERARCLI_TABELA_PRECO.AsInteger;
    try
      frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'A', vAberturaTabela);
      frmManTabelaPreco.ShowModal;
    finally
      frmManTabelaPreco.Release;
    end;
  finally
    dbedtCLI_TABELA_PRECO.SetFocus;
  end;
end;

procedure TfrmManClienteAlterar.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  try
    if (not (DMCliente.fdmtbCLIENTE_ALTERARCLI_VENDEDOR.AsInteger > 0))then
      Exit;
    vAberturaVendedor.pInteger01 := DMCliente.fdmtbCLIENTE_ALTERARCLI_VENDEDOR.AsInteger;
    try
      FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
      FrmManVendedor.ShowModal;
    finally
      FrmManVendedor.Release;
    end;
  finally
    dbedtCLI_VENDEDOR.SetFocus;
  end;
end;

procedure TfrmManClienteAlterar.btnAlterarRegiaoClick(Sender: TObject);
var
  vAberturaRegiao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMCliente.fdmtbCLIENTE_ALTERARCLI_REGIAO.AsInteger > 0))then
      Exit;
    vAberturaRegiao.pInteger01 := DMCliente.fdmtbCLIENTE_ALTERARCLI_REGIAO.AsInteger;
    try
      frmManRegiao := TfrmManRegiao.Create(Self, 'A', vAberturaRegiao);
      frmManRegiao.ShowModal;
    finally
      frmManRegiao.Release;
    end;
  finally
    dbedtCLI_REGIAO.SetFocus;
  end;
end;

procedure TfrmManClienteAlterar.btnIncluirFormaClick(Sender: TObject);
var
  vAberturaForma: TParametro;
begin
  inherited;
  vAberturaForma.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaForma);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TfrmManClienteAlterar.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  vAberturaGrupo.pInteger01 := 0;
  try
    frmManClienteGrupo := TfrmManClienteGrupo.Create(Self, 'I', vAberturaGrupo);
    frmManClienteGrupo.ShowModal;
  finally
    frmManClienteGrupo.Release;
  end;
end;

procedure TfrmManClienteAlterar.btnIncluirRegiaoClick(Sender: TObject);
var
  vAberturaRegiao: TParametro;
begin
  inherited;
  vAberturaRegiao.pInteger01 := 0;
  try
    frmManRegiao := TfrmManRegiao.Create(Self, 'I', vAberturaRegiao);
    frmManRegiao.ShowModal;
  finally
    frmManRegiao.Release;
  end;
end;

procedure TfrmManClienteAlterar.btnIncluirTabelaClick(Sender: TObject);
var
  vAberturaTabela: TParametro;
begin
  inherited;
  vAberturaTabela.pInteger01 := 0;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'I', vAberturaTabela);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
  end;
end;

procedure TfrmManClienteAlterar.btnIncluirVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  vAberturaVendedor.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
  end;
end;

procedure TfrmManClienteAlterar.CarregarClienteGrupo;
var
  vGrupo: TClienteGrupo;
begin
  edtGrupoCliente.Clear;
  if (dbedtCLI_GRUPO.Text = EmptyStr) Then
    Exit;
  vGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(dbedtCLI_GRUPO.Text));
  try
    if (vGrupo.CGruId = 0) then
    begin
      dbedtCLI_GRUPO.Clear;
      dbedtCLI_GRUPO.SetFocus;
      raise Exception.Create('Grupo do Cliente informado não existe.');
    end;
    dbedtCLI_GRUPO.Text  := IntToStr(vGrupo.CGruId);
    edtGrupoCliente.Text := vGrupo.CGruDescricao;
  finally
    FreeAndNil(vGrupo);
  end;
end;

procedure TfrmManClienteAlterar.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lblUF.Caption := EmptyStr;
  lblCodMunicipio.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdmtbCLIENTE_ALTERARCLI_CIDADE.AsInteger, EmptyStr);
    lblUF.Caption := vCidade.CidUF;
    lblCodMunicipio.Caption := vCidade.CidCodMunicipio;
    if (vCidade.CidRegiao > 0) then
      dbedtCLI_REGIAO.Text := IntToStr(vCidade.CidRegiao);
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Cidade informada não existe.', mtWarning, [mbOK], 0);
      cbbCLI_CIDADE.Clear;
      lblUF.Caption := EmptyStr;
      lblCodMunicipio.Caption := EmptyStr;
      cbbCLI_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TfrmManClienteAlterar.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  edtRegiao.Clear;
  if (dbedtCLI_REGIAO.Text = EmptyStr) Then
    Exit;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(dbedtCLI_REGIAO.Text));
  try
    if (vRegiao.RegId = 0) then
    begin
      dbedtCLI_REGIAO.Clear;
      dbedtCLI_REGIAO.SetFocus;
      raise Exception.Create('Região informada não Existe');
    end;
    dbedtCLI_REGIAO.Text := IntToStr(vRegiao.RegId);
    edtRegiao.Text       := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TfrmManClienteAlterar.CarregarFormaPagamento;
var
  vFormaLoja: TFormaPagto;
begin
  edtFormaPagto.Clear;
  if (dbedtCLI_FORMA_PGTO.Text = EmptyStr) Then
    Exit;
  vFormaLoja := UClassFormaPagto.RetornarDadosFormaPagto(StrToInt(dbedtCLI_FORMA_PGTO.Text));
  try
    if (vFormaLoja.FpgId = 0) then
    begin
      dbedtCLI_FORMA_PGTO.Clear;
      dbedtCLI_FORMA_PGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não existe.');
    end;
    dbedtCLI_FORMA_PGTO.Text := IntToStr(vFormaLoja.FpgId);
    edtFormaPagto.Text       := vFormaLoja.FpgDescricao;
  finally
    FreeAndNil(vFormaLoja);
  end;
end;

procedure TfrmManClienteAlterar.CarregarFormaPagamentoTablet;
var
  vFormaTablet: TFormaPagto;
begin
  edtFormaPagtoTablet.Clear;
  if (dbedtCLI_FORMA_PAGTO_TABLET.Text = EmptyStr) Then
    Exit;
  vFormaTablet := UClassFormaPagto.RetornarDadosFormaPagto(StrToInt(dbedtCLI_FORMA_PAGTO_TABLET.Text));
  try
    if (vFormaTablet.FpgId = 0) then
    begin
      dbedtCLI_FORMA_PAGTO_TABLET.Clear;
      dbedtCLI_FORMA_PGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não existe.');
    end;
    dbedtCLI_FORMA_PAGTO_TABLET.Text := IntToStr(vFormaTablet.FpgId);
    edtFormaPagtoTablet.Text         := vFormaTablet.FpgDescricao;
  finally
    FreeAndNil(vFormaTablet);
  end;
end;

procedure TfrmManClienteAlterar.CarregarTabelaPreco;
var
  vTabelaPreco: TTabelaPreco;
begin
  edtDescricaoTabelaPreco.Clear;
  if (dbedtCLI_TABELA_PRECO.Text = EmptyStr) Then
    Exit;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(StrToInt(dbedtCLI_TABELA_PRECO.Text));
  try
    if (vTabelaPreco.TbpId = 0) then
    begin
      dbedtCLI_TABELA_PRECO.Clear;
      dbedtCLI_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    dbedtCLI_TABELA_PRECO.Text   := IntToStr(vTabelaPreco.TbpId);
    edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao;
  finally
    FreeAndNil(vTabelaPreco);
  end;
end;

procedure TfrmManClienteAlterar.CarregarVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (dbedtCLI_VENDEDOR.Text = EmptyStr) Then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(dbedtCLI_VENDEDOR.Text));
  try
    if (vVendedor.VdrId = 0) then
    begin
      dbedtCLI_VENDEDOR.Clear;
      dbedtCLI_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informado não existe.');
    end;
    dbedtCLI_VENDEDOR.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text   := vVendedor.VdrRSocialNome;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmManClienteAlterar.cbbCLI_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
    CarregarDadosRegiao();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_FORMA_PAGTO_TABLETButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtCLI_FORMA_PAGTO_TABLET.Text := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsString;
        CarregarFormaPagamentoTablet;
        dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_FORMA_PAGTO_TABLETExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarFormaPagamentoTablet;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_FORMA_PAGTO_TABLETKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_FORMA_PAGTO_TABLET.text = EmptyStr) then
    dbedtCLI_FORMA_PAGTO_TABLETButtonClick(self);
end;

procedure TfrmManClienteAlterar.dbedtCLI_FORMA_PGTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Formas de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtCLI_FORMA_PGTO.Text := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsString;
        CarregarFormaPagamento;
        dbedtCLI_FORMA_PGTO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_FORMA_PGTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarFormaPagamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_FORMA_PGTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_FORMA_PGTO.text = EmptyStr) then
    dbedtCLI_FORMA_PGTOButtonClick(self);
end;

procedure TfrmManClienteAlterar.dbedtCLI_GRUPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 680, 600);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtCLI_GRUPO.Text := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTECLIG_ID.AsString;
        CarregarDadosRegiao;
        dbedtCLI_GRUPO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_GRUPOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_GRUPOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_GRUPO.text = EmptyStr) then
    dbedtCLI_GRUPOButtonClick(self);
end;

procedure TfrmManClienteAlterar.dbedtCLI_REGIAOButtonClick(Sender: TObject);
begin
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassRegiao.RetornaQueryPesquisa, 740, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Região';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtCLI_REGIAO.Text := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsString;
        CarregarDadosRegiao;
        dbedtCLI_REGIAO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_REGIAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_REGIAOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_REGIAO.text = EmptyStr) then
    dbedtCLI_REGIAOButtonClick(self);
end;

procedure TfrmManClienteAlterar.dbedtCLI_TABELA_PRECOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtCLI_TABELA_PRECO.Text := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsString;
        CarregarTabelaPreco;
        dbedtCLI_TABELA_PRECO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_TABELA_PRECOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_TABELA_PRECO.text = EmptyStr) then
    dbedtCLI_TABELA_PRECOButtonClick(self);
end;

procedure TfrmManClienteAlterar.dbedtCLI_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa, 840, 600);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtCLI_VENDEDOR.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarVendedor;
        dbedtCLI_VENDEDOR.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_VENDEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAlterar.dbedtCLI_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_VENDEDOR.text = EmptyStr) then
    dbedtCLI_VENDEDORButtonClick(self);
end;

procedure TfrmManClienteAlterar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMCliente.fdmtbCLIENTE_ALTERAR.Close;
  DMCidade.fdqryLISTA_CIDADE.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
  if (DMCidade.fdtrnsCidade.Active) then
    DMCidade.fdtrnsCidade.Commit;
end;

procedure TfrmManClienteAlterar.FormShow(Sender: TObject);
begin
  Acao := 'A';
  inherited;
  tsDadosPrincipais.Visible := True;
  DMCliente.fdmtbCLIENTE_ALTERAR.Open;
  DMCliente.fdmtbCLIENTE_ALTERAR.Insert;
  DMCidade.fdqryLISTA_CIDADE.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
  DMCidade.fdqryLISTA_ESTADO.Open();
  DMCidade.fdqryLISTA_CIDADE.Open();
end;

function TfrmManClienteAlterar.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
