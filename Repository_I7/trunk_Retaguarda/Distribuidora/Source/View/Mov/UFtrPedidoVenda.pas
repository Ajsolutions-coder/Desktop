unit UFtrPedidoVenda;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.ExtCtrls,  cxContainer, cxEdit, cxTextEdit, JvCombobox, Vcl.Mask,
  JvToolEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  JvExMask, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmFtrPedidoVenda = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl2: TPanel;
    grpPedidoCliente: TGroupBox;
    edtPedidoCliente: TcxTextEdit;
    grpPedidoVendedor: TGroupBox;
    edtPedidoVendedor: TcxTextEdit;
    pnl3: TPanel;
    grpCodigoPedido: TGroupBox;
    edtCodigoPedido: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpTipoFrete: TGroupBox;
    cbbTipoFrete: TJvComboBox;
    grpTransportador: TGroupBox;
    edtCodigoTransportador: TJvComboEdit;
    edtNomeTransportador: TcxTextEdit;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    cbbData: TJvComboBox;
    lbl3: TLabel;
    pnl4: TPanel;
    grpNatOp: TGroupBox;
    edtNatOp: TJvComboEdit;
    edtNaturezaOperacao: TcxTextEdit;
    grpFormaPgto: TGroupBox;
    edtCodigoFormaPgto: TJvComboEdit;
    edtDescricaoFormaPgto: TcxTextEdit;
    pnlRepresentada: TPanel;
    grpRepresentada: TGroupBox;
    edtCodRepresentada: TJvComboEdit;
    edtNomeRepresentada: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoFormaPgtoButtonClick(Sender: TObject);
    procedure edtCodigoFormaPgtoExit(Sender: TObject);
    procedure edtCodigoTransportadorButtonClick(Sender: TObject);
    procedure edtCodigoTransportadorExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtNatOpButtonClick(Sender: TObject);
    procedure edtNatOpExit(Sender: TObject);
    procedure edtCodRepresentadaButtonClick(Sender: TObject);
    procedure edtCodRepresentadaExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
    procedure CarregarDadosProduto;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosTransportador;
    procedure CarregarDadosFormaPgto;
    procedure CarregarDadosNatOp();
    procedure CarregarDadosRepresentada;
  public
    { Public declarations }
  end;

var
  FrmFtrPedidoVenda: TFrmFtrPedidoVenda;
  vStatus, vTipoData, vPedidoCliente, vPedidoVendedor, vCodigoPedido, vCliente, vVendedor, vFormaPagto, vTipoFrete, vTransportador, vProduto, vNatOp: string;
  vRepresentada: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UClassGlobal, UntPesquisar, UClassCliente, UDMCliente,
  UClassProduto, UDMProduto, UDMVendedor, UClassVendedor, UClassFormaPagto,
  UDMTransportador, UClassTransportador, UClassNaturezaOperacao, UClassRepresentada;

{ TFrmFtrPedidoVenda }

procedure TFrmFtrPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrPedidoVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassPedidoVenda.FiltrarQueryPedidoVenda(vStatus,
                                              vTipoData,
                                              vPedidoCliente,
                                              vPedidoVendedor,
                                              vCodigoPedido,
                                              vCliente,
                                              vVendedor,
                                              vNatOp,
                                              vFormaPagto,
                                              vTipoFrete,
                                              vTransportador,
                                              vProduto,
                                              vRepresentada,
                                              vDataInicial,
                                              vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtNomeCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosFormaPgto;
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

procedure TFrmFtrPedidoVenda.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtNaturezaOperacao.Clear;
  if (edtNatOp.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtNatOp.Text));
  edtNaturezaOperacao.Text := vNaturezaOperacao.NopDescricao;
  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtNatOp.Clear;
      edtNatOp.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      edtNatOp.Clear;
      edtNaturezaOperacao.Clear;
      edtNatOp.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtNomeProduto.Clear;
  if (edtCodigoProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoProduto.Text));
  try
    edtNomeProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtNomeProduto.Clear;
      edtCodigoProduto.Clear;
      edtCodigoProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosRepresentada;
var
  vRepresentada: TRepresentada;
begin
  if (edtCodRepresentada.Text = EmptyStr) then
  begin
    edtNomeRepresentada.Clear;
    Exit;
  end;
  vRepresentada := UClassRepresentada.RetornarDadosRepresentada(StrToIntDef(edtCodRepresentada.Text, 0));
  try
    edtNomeRepresentada.Text := vRepresentada.RepRSocialNome;

    if (vRepresentada.RepId = 0) then
    begin
      edtCodRepresentada.Clear;
      edtCodRepresentada.SetFocus;
      raise Exception.Create('Representada informada não Existe');
    end;
  finally
    FreeAndNil(vRepresentada);
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosTransportador;
var
  vTransportador: TTransportador;
begin
  if (edtCodigoTransportador.Text = EmptyStr) then
  begin
    edtNomeTransportador.Clear;
    Exit;
  end;
  vTransportador := UClassTransportador.RetornarDadosTransportador(StrToInt(edtCodigoTransportador.Text));
  try
    edtCodigoTransportador.Text := IntToStr(vTransportador.TranspId);
    edtNomeTransportador.Text := vTransportador.TranspRSocialNome;
  finally
    FreeAndNil(vTransportador);
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosVendedor;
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

procedure TFrmFtrPedidoVenda.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
        edtCodigoCliente.SetFocus;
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

procedure TFrmFtrPedidoVenda.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmFtrPedidoVenda.edtCodigoFormaPgtoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFormaPgto.Text := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsString;
        CarregarDadosFormaPgto;
        btnConfirmar.SetFocus;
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

procedure TFrmFtrPedidoVenda.edtCodigoFormaPgtoExit(Sender: TObject);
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

procedure TFrmFtrPedidoVenda.edtCodigoProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtCodigoProduto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodigoProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodigoTransportadorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoTransportador.Text := UClassTransportador.RetornaQueryPesquisa.FieldByName('TRANSP_ID').AsString;
        CarregarDadosTransportador;
        edtCodigoTransportador.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransportador.fdqryTB_TRANSPORTADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodigoTransportadorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TFrmFtrPedidoVenda.edtCodigoVendedorExit(Sender: TObject);
begin
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodRepresentadaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassRepresentada.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Representada';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodRepresentada.Text := UClassRepresentada.RetornarQueryPesquisa.FieldByName('REP_ID').AsString;
        CarregarDadosRepresentada;
      end;
    finally
      FrmPesquisar.Release;
      UClassRepresentada.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodRepresentadaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRepresentada;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmFtrPedidoVenda.edtNatOpButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNatOp.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('E').FieldByName('nop_id').AsString;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtNatOpExit(Sender: TObject);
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

procedure TFrmFtrPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigoPedido.SetFocus;
end;

procedure TFrmFtrPedidoVenda.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vTipoData        := EmptyStr;
  vPedidoCliente   := EmptyStr;
  vPedidoVendedor  := EmptyStr;
  vCodigoPedido    := EmptyStr;
  vCliente         := EmptyStr;
  vVendedor        := EmptyStr;
  vFormaPagto      := EmptyStr;
  vTipoFrete       := EmptyStr;
  vTransportador   := EmptyStr;
  vProduto         := EmptyStr;
  vRepresentada    := EmptyStr;
  vNatOp           := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'G';
    3 : vStatus := 'F';
    4 : vStatus := 'C';
  end;

  if (edtPedidoCliente.Text <> EmptyStr) then
    vPedidoCliente := edtPedidoCliente.Text;

  if (edtPedidoVendedor.Text <> EmptyStr) then
    vPedidoVendedor := edtPedidoVendedor.Text;

  if (edtCodigoPedido.Text <> EmptyStr) then
    vCodigoPedido := edtCodigoPedido.Text;

  case cbbData.ItemIndex of
    0 : vTipoData := 'EMISSAO';
    1 : vTipoData := 'ENTREGA';
    2 : vTipoData := 'FATURAMENTO';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;

  if (edtCodigoFormaPgto.Text <> EmptyStr) then
    vFormaPagto := edtCodigoFormaPgto.Text;

  case cbbTipoFrete.ItemIndex of
    0 : vTipoFrete := EmptyStr;
    1 : vTipoFrete := '0';  //EMITENTE
    2 : vTipoFrete := '1';  //DESTINATORIO
    3 : vTipoFrete := '2';  //TERCEIROS
    4 : vTipoFrete := '3';  //SEM FRETE
  end;

  if (edtCodigoTransportador.Text <> EmptyStr) then
    vTransportador := edtCodigoTransportador.Text;

  if (edtCodigoProduto.Text <> EmptyStr) then
    vProduto := edtCodigoProduto.Text;

  if (edtNatOp.Text <> EmptyStr) then
    vNatOp := edtNatOp.Text;

  if (edtCodRepresentada.Text <> EmptyStr) then
    vRepresentada := edtCodRepresentada.Text;
end;

end.
