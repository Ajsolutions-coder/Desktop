unit URelPedidoVenda;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  Vcl.StdCtrls, Vcl.ComCtrls, cxDBLookupComboBox, JvToolEdit,
  JvCombobox, Vcl.Mask, UDMPedidoVenda, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvExMask,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons,
  Vcl.ExtCtrls, System.DateUtils, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelPedidoVenda = class(TFrmRelPadrao)
    pnlDiversos: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlVendedor: TPanel;
    pnlCliente: TPanel;
    pnlPgto: TPanel;
    grpFormaPgto: TGroupBox;
    edtCodigoFormaPgto: TJvComboEdit;
    grpNatOperacao: TGroupBox;
    edtCodigoNatOperacao: TJvComboEdit;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    edtDescricaoFormaPgto: TcxTextEdit;
    edtNatOperacaoDescricao: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFiltro: TGroupBox;
    cbbQuebra: TJvComboBox;
    grpGrupoCliente: TGroupBox;
    edtCodigoGrupoCliente: TJvComboEdit;
    edtGrupoCliente: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoFormaPgtoButtonClick(Sender: TObject);
    procedure edtCodigoFormaPgtoExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure edtCodigoNatOperacaoExit(Sender: TObject);
    procedure edtCodigoNatOperacaoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoClienteButtonClick(Sender: TObject);
    procedure edtCodigoGrupoClienteExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarDadosCliente;
    procedure CarregarDadosFormaPagamento;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosNaturezaOperacao;
    procedure CarregarClienteGrupo;

  public
    { Public declarations }
  end;

var
  FrmRelPedidoVenda: TFrmRelPedidoVenda;
  vTipoData, vStatus, vLocal, vEspecial, vFiltro, vQuebra: string;
  vDataInicial, vDataFinal: TDate;
  vFormaPgto, vVendedor, vCliente, vNatOperacao, vGrupoCliente: Integer;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UClassFormaPagto, UClassVendedor,
  UntPesquisar, UDMCliente, UDMVendedor, UClassPedidoVenda,
  UClassNaturezaOperacao, UClassClienteGrupo, UDMClienteGrupo;


procedure TFrmRelPedidoVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Preencher as variaveis
    PreencherFiltros;
    if (vDataFinal < vDataInicial) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
      end;
    try
      //Gerar Relatório
      //Abrir Query Filtrando
      UclassPedidoVenda.AbrirQueryRelatorioPedido(vTipoData, vStatus, vQuebra, vDataInicial, vDataFinal, vFormaPgto, vVendedor, vCliente, vNatOperacao, vGrupoCliente);
      GerarRelatorio;
    finally
      UClassPedidoVenda.FecharQueryRelatorioPedido;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.CarregarClienteGrupo;
var
  vClienteGrupo: TClienteGrupo;
begin
  edtGrupoCliente.Clear;
  if (edtCodigoGrupoCliente.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtCodigoGrupoCliente.Text));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtGrupoCliente.Clear;
      edtCodigoGrupoCliente.Clear;
      edtCodigoGrupoCliente.SetFocus;
      raise Exception.Create('Grupo do Cliente informado não existe.');
    end;
    edtGrupoCliente.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TFrmRelPedidoVenda.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelPedidoVenda.CarregarDadosFormaPagamento;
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

procedure TFrmRelPedidoVenda.CarregarDadosNaturezaOperacao;
var
  vNaturezaOperacao: TNaturezaOperacao;
begin
  if (edtCodigoNatOperacao.Text = EmptyStr) then
  begin
    edtNatOperacaoDescricao.Clear;
    Exit;
  end;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtCodigoNatOperacao.Text));
  try
    edtCodigoNatOperacao.Text := IntToStr(vNaturezaOperacao.NopId);
    edtNatOperacaoDescricao.Text := vNaturezaOperacao.NopDescricao;
  finally
    FreeAndNil(vNaturezaOperacao);
  end;
end;

procedure TFrmRelPedidoVenda.CarregarDadosVendedor;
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

procedure TFrmRelPedidoVenda.edtCodigoNatOperacaoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 970, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza de Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoNatOperacao.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('E').FieldByName('nop_id').AsString;
        CarregarDadosNaturezaOperacao;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoNatOperacao.SetFocus;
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

procedure TFrmRelPedidoVenda.edtCodigoNatOperacaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNaturezaOperacao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoFormaPgtoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFormaPgto.Text := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsString;
        CarregarDadosFormaPagamento;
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

procedure TFrmRelPedidoVenda.edtCodigoFormaPgtoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoGrupoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoGrupoCliente.Text := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTECLIG_ID.AsString;
        CarregarClienteGrupo;
        edtCodigoGrupoCliente.SetFocus;
      end;
    finally
      UClassClienteGrupo.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoGrupoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoVendedorButtonClick(Sender: TObject);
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
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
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

procedure TFrmRelPedidoVenda.edtCodigoVendedorExit(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmRelPedidoVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassClienteGrupo.FecharQueryLista;
end;

procedure TFrmRelPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheDay(Date);
  edtDataFinal.Date   := EndOfTheDay(Date);
  tsConfRDPrint.TabVisible := False;
  edtDataInicial.SetFocus;
end;

procedure TFrmRelPedidoVenda.GerarRelatorio;
begin
  try
    if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.RecordCount > 0) then
    begin
      DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vTituloRelatorio'] := QuotedStr('Listagem de vendas');
      DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                     '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                     '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMPedidoVenda.frxrprtRELATORIO_PEDIDO.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.PreencherFiltros;
begin
  vTipoData     := EmptyStr;
  vStatus       := EmptyStr;
  vLocal        := EmptyStr;
  vEspecial     := EmptyStr;
  vQuebra       := EmptyStr;
  vCliente      := 0;
  vVendedor     := 0;
  vFormaPgto    := 0;
  vNatOperacao  := 0;
  vGrupoCliente := 0;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vFiltro := vFiltro + ' \\ Status: ' + cbbStatus.Text;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'C';
    4 : vStatus := 'G';
    5 : vStatus := 'F';
    6 : vStatus := 'O';
  end;

  case (cbbTipoData.ItemIndex) of
    0 : vTipoData := 'E';
    1 : vTipoData := 'F';
  end;

  case (cbbQuebra.ItemIndex) of
    0 : vQuebra := 'C';
    1 : vQuebra := 'E';
    2 : vQuebra := 'F';
    3 : vQuebra := 'P';
    4 : vQuebra := 'N';
    5 : vQuebra := 'R';
    6 : vQuebra := 'V';
  end;

  //Pego código do cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := StrToInt(edtCodigoCliente.Text);
    vFiltro := vFiltro + ' \\ Cliente: ' + edtNomeCliente.Text;
  end;

  //Pego código do vendedor
  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vFiltro := vFiltro + ' \\ Vendedor: ' + edtNomeVendedor.Text;
  end;

  //Pego código da forma de pagamento
  if (edtCodigoFormaPgto.Text <> EmptyStr) then
  begin
    vFormaPgto := StrToInt(edtCodigoFormaPgto.Text);
    vFiltro := vFiltro + ' \\ Forma Pgto: ' + edtDescricaoFormaPgto.Text;
  end;

  //Pego código da natureza de operação
  if (edtCodigoNatOperacao.Text <> EmptyStr) then
  begin
    vNatOperacao := StrToInt(edtCodigoNatOperacao.Text);
    vFiltro := vFiltro + ' \\ Natureza: ' + edtNatOperacaoDescricao.Text;
  end;

  //Pego código do grupo do cliente
  if (edtCodigoGrupoCliente.Text <> EmptyStr) then
  begin
    vGrupoCliente := StrToInt(edtCodigoGrupoCliente.Text);
    vFiltro := vFiltro + ' \\ Grupo: ' + edtGrupoCliente.Text;
  end;
end;

end.
