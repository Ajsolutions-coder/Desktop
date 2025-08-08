unit UManRecepcaoPedidoExportar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxCheckBox, cxImageComboBox, cxContainer, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit,
  JvToolEdit, Vcl.Mask, JvExMask, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.Menus,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TFrmManRecepcaoPedidoExportar = class(TFrmManPadrao)
    grpPedidos: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    GroupBox1: TGroupBox;
    pnl1: TPanel;
    grpPerido: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpVendedor: TGroupBox;
    edtVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    btnFiltrar: TBitBtn;
    grpCliente: TGroupBox;
    edtCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    cxgrdCadastroDBTableView1RECP_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_TOTAL_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RECP_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    btnExportarPedido: TBitBtn;
    pmPedidos: TPopupMenu;
    SelecionarTodos1: TMenuItem;
    DesmarcarTodos1: TMenuItem;
    btnDesbloquear: TBitBtn;
    cxgrdbclmnCadastroDBTableView1RECP_DT_ENTREGA: TcxGridDBColumn;
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SelecionarTodos1Click(Sender: TObject);
    procedure DesmarcarTodos1Click(Sender: TObject);
    procedure btnDesbloquearClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1RECP_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure btnExportarPedidoClick(Sender: TObject);
    procedure edtClienteExit(Sender: TObject);
    procedure edtVendedorExit(Sender: TObject);
    procedure edtVendedorButtonClick(Sender: TObject);
    procedure edtClienteButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure AbrirFormularioManutencao();
    procedure CarregarDadosCliente();
    procedure CarregarDadosVendedor();
    var
      vRegiao, vCliente, vVendedor: Integer;
      vDataInicial, vDataFinal: TDate;
      vMensagem: string;
  public
    { Public declarations }
  end;

var
  FrmManRecepcaoPedidoExportar: TFrmManRecepcaoPedidoExportar;

implementation

{$R *.dfm}

uses UDMRecepcaoPedido, UClassRecepcaoPedido, UClassGlobal, UDMBase,
  UClassRegistroUtilizado, UManRecepcaoPedido, UClassCliente, UClassVendedor,
  UntPesquisar, UDMVendedor, UDMCliente;

{ TFrmManRecepcaoPedidoExportar }

procedure TFrmManRecepcaoPedidoExportar.AbrirFormularioManutencao;
begin
  // Verificar se PDV esta sendo usado
  if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'RECEPCAO PEDIDO', DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_ID.AsString)) then
  begin
    MessageDlg(vMensagem, mtWarning, [mbOK], 0);
    Exit;
  end
  else
    UClassRegistroUtilizado.IncluirRegistroUtilizado('RECEPCAO PEDIDO', DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_ID.AsString, 'A');

  try
    if (DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.RecordCount = 0) then
      Exit;
    try
      ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
      ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_ID.AsInteger;
      FrmManRecepcaoPedido := TFrmManRecepcaoPedido.Create(Self, 'A', ParametroAbertura);
      FrmManRecepcaoPedido.ShowModal;
    finally
      FrmManRecepcaoPedido.Release;
    end;
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Refresh;
    cxgrdCadastro.SetFocus;
  finally
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('RECEPCAO PEDIDO', DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_ID.AsString);
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.btnDesbloquearClick(Sender: TObject);
begin
  inherited;
  try
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.btnExportarPedidoClick(Sender: TObject);
begin
  inherited;
  try
    if not(MessageDlg('Confirma exportação dos Pedidos selecionados?',  mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Exit;
    UClassRecepcaoPedido.ExportaRecepcaoPedido;
    MessageDlg('Pedidos exportados com Sucesso!',  mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.btnFecharClick(Sender: TObject);
begin
  inherited;
  try
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassRecepcaoPedido.AbrirQuerySelPedidos(vVendedor, vCliente, vDataInicial, vDataFinal);
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Refresh;
    UClassRecepcaoPedido.AlterarSelecaoPedidos('N');
    btnConfirmar.Enabled := (DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCliente.Clear;
      edtNomeCliente.Clear;
      edtCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtVendedor.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtVendedor.Text));
  try
    edtNomeVendedor.Text := vVendedor.VdrRSocialNome;
    if (vVendedor.VdrId = 0) then
    begin
      edtVendedor.Clear;
      edtNomeVendedor.Clear;
      edtVendedor.SetFocus;
      raise Exception.Create('Vendedor informado não existe.');
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.cxgrdCadastroDBTableView1RECP_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
  ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_ID.AsInteger;
  UClassRecepcaoPedido.IniciarCadastro('A', ParametroAbertura);
  try
    UClassRecepcaoPedido.VerificarBloqueio;
    if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'B') then
    begin
      DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Edit;
      DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_SELECIONADO.AsString := 'N';
      DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Post;
      MessageDlg('Pedido Bloqueado, não é possível exportar Pedido.', mtWarning, [mbOK], 0);
    end;
  finally
    UClassRecepcaoPedido.FinalizarCadastro('CON', 'A');
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Refresh;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.DesmarcarTodos1Click(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.AlterarSelecaoPedidos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.edtClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCliente.Text := DMCliente.fdqryTB_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        edtCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.edtClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.edtVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        edtVendedor.SetFocus;
      end
      else
        edtVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.edtVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  try
    UClassRecepcaoPedido.AlterarSelecaoPedidos('N');
    UClassRecepcaoPedido.FecharQuerySelPedidos;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoExportar.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Enabled := False;
  btnConfirmar.Visible := False;
  btnCancelar.Enabled := False;
  btnCancelar.Visible := False;
  btnFechar.Enabled := True;
  btnFechar.Visible := True;
  edtVendedor.SetFocus;
end;

procedure TFrmManRecepcaoPedidoExportar.PreencherFiltros;
begin
  vRegiao := 0;
  vCliente := 0;
  vVendedor := 0;
  vDataInicial := 0;
  vDataFinal := 0;

  if (edtVendedor.Text <> EmptyStr) then
    vVendedor := StrToIntDef(edtVendedor.Text, 0);

  if (edtCliente.Text <> EmptyStr) then
    vCliente := StrToIntDef(edtCliente.Text, 0);

  if (edtDataInicial.Date > 0) then
    vDataInicial := edtDataInicial.Date;

  if (edtDataFinal.Date > 0) then
    vDataFinal   := edtDataFinal.Date;
end;

procedure TFrmManRecepcaoPedidoExportar.SelecionarTodos1Click(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.AlterarSelecaoPedidos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
