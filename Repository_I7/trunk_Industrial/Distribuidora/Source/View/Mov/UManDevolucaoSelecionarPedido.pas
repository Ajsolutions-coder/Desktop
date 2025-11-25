unit UManDevolucaoSelecionarPedido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit, Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, Vcl.Mask, JvToolEdit, cxTextEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxCheckBox,
  cxImageComboBox, Vcl.ImgList, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, cxCalc, System.ImageList, System.StrUtils, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  TFrmManDevolucaoSelecionarPedido = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label6: TLabel;
    Label4: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    ilRecebimento: TImageList;
    btnFiltrar: TBitBtn;
    lbl1: TLabel;
    lbl2: TLabel;
    edtRazaoSocial: TcxTextEdit;
    edtCodCliente: TJvComboEdit;
    cxstylCor4: TcxStyle;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1PEV_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    cxgrdbclmnRecebimentosDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    cxgrdbclmnRecebimentosDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(
      Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdbclmnREC_VALOR_ACRESCIMOPropertiesEditValueChanged(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente();
    procedure CarregarDadosVendedor;
  public
    { Public declarations }
  end;

var
  FrmManDevolucaoSelecionarPedido: TFrmManDevolucaoSelecionarPedido;
  vSqlPadrao: string;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UDMDevolucao, UClassDevolucao, UClassCliente, UDMCliente, UClassVendedor, UDMVendedor;

procedure TFrmManDevolucaoSelecionarPedido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManDevolucaoSelecionarPedido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMDevolucao.fdqrySEL_PEDIDOS.Active) then
      UClassDevolucao.IncluirPedido();

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqrySEL_PEDIDOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucao.MarcarPedidos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassDevolucao.MarcarPedidos('N');
    UClassDevolucao.FiltrarQuerySelecionarPedidos(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger,
                                                  StrToIntDef(edtCodCliente.Text, 0),
                                                  StrToIntDef(edtCodigoVendedor.Text, 0),
                                                  edtVenctoInicial.Date,
                                                  edtVenctoFinal.Date);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqrySEL_PEDIDOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucao.MarcarPedidos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodCliente.Text));
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMDevolucao.fdqrySEL_PEDIDOS.Refresh;
end;

procedure TFrmManDevolucaoSelecionarPedido.cxgrdbclmnREC_VALOR_ACRESCIMOPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  DMDevolucao.fdqrySEL_PEDIDOS.Refresh;
end;

procedure TFrmManDevolucaoSelecionarPedido.cxgrdRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(
  Sender: TObject);
begin
  inherited;
  DMDevolucao.fdqrySEL_PEDIDOS.Refresh;
end;

procedure TFrmManDevolucaoSelecionarPedido.cxgrdRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMDevolucao.fdqrySEL_PEDIDOS.Refresh;
end;

procedure TFrmManDevolucaoSelecionarPedido.edtCodClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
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

procedure TFrmManDevolucaoSelecionarPedido.edtCodClienteExit(Sender: TObject);
begin
  inherited;
  try
    if (StrToIntDef(edtCodCliente.Text, 0) <> DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger) then
    begin
      UClassDevolucao.MarcarPedidos('N');
      UClassDevolucao.FecharQuerySelecionarPedidos;
      CarregarDadosCliente;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
    edtCodClienteButtonClick(self);
end;

procedure TFrmManDevolucaoSelecionarPedido.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoSelecionarPedido.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TFrmManDevolucaoSelecionarPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassDevolucao.MarcarPedidos('N');
  // Fechar Query Selecionar Recebimentos
  UClassDevolucao.FecharQuerySelecionarPedidos();
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Text := vSqlPadrao;
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManDevolucaoSelecionarPedido.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManDevolucaoSelecionarPedido.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Query Selecionar Recebimentos
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMDevolucao.fdqrySEL_PEDIDOS.SQL.Text;
  //UClassBorderoRecebimento.AbrirQuerySelecionarRecebimentos(ParametroAbertura);
  UClassDevolucao.FiltrarQuerySelecionarPedidos(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger,
                                                ParametroAbertura.pInteger02,
                                                StrToIntDef(edtCodigoVendedor.Text, 0),
                                                edtVenctoInicial.Date,
                                                edtVenctoFinal.Date);
  UClassDevolucao.MarcarPedidos('N');
  edtCodCliente.Text := IntToStr(ParametroAbertura.pInteger02);
  CarregarDadosCliente;

  //Vejo sobre a carencia do cliente
  cxgrdRecebimentos.SetFocus;
end;

end.
