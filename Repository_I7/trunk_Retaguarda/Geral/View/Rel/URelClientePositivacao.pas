unit URelClientePositivacao;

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
  TfrmRelClientePositivacao = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpFiltro: TGroupBox;
    cbbQuebra: TJvComboBox;
    pnl2: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    pnl3: TPanel;
    grpRegiao: TGroupBox;
    edtCodigoRegiao: TJvComboEdit;
    edtDescricaoRegiao: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    grpGrupoCliente: TGroupBox;
    edtCodigoGrupoCliente: TJvComboEdit;
    edtGrupoCliente: TcxTextEdit;
    GroupBox1: TGroupBox;
    cbbSituacao: TJvComboBox;
    Panel1: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoGrupoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtDataInicialExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoRegiaoExit(Sender: TObject);
    procedure edtCodigoRegiaoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoGrupoClienteExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorioSintetico;
    procedure GerarRelatorioAnalitico;
    procedure CarregarDadosCliente;
    procedure CarregarDadosVendedor;
    procedure CarregarClienteGrupo;
    procedure CarregarDadosRegiao;
    procedure CarregarDadosMarca();
    procedure CarregarDadosGrupoProd();

  public
    { Public declarations }
  end;

var
  frmRelClientePositivacao: TfrmRelClientePositivacao;
  vTipoData, vSituacao, vLocal, vEspecial, vFiltro, vPeriodo, vQuebra: string;
  vDataInicial, vDataFinal: TDate;
  vVendedor, vCliente, vGrupoCliente, vRegiao, vCidade, vGrupoProduto, vMarcaProduto: Integer;


implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UDMCliente, UClassClienteGrupo,
  UDMClienteGrupo, UClassFormaPagto, UDMFormaPagto, UClassNaturezaOperacao,
  UDMNaturezaOperacao, UClassVendedor, UDMVendedor, UClassRegiao, UDMRegiao,
  UntPesquisar, UClassCidade, UDMCidade, UClassProdMarca, UDMProdMarca,
  UClassProdGrupo, UDMProdGrupo;

procedure TfrmRelClientePositivacao.btnConfirmarClick(Sender: TObject);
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
      if (cbbSituacao.ItemIndex = 2) then
      begin
        UClassCliente.AbrirQueryRelPositivacaoSintetico(vQuebra, vSituacao, vDataInicial, vDataFinal, vVendedor, vCidade, vGrupoCliente, vRegiao, vGrupoProduto, vMarcaProduto);
        GerarRelatorioSintetico;
      end
      else
      begin
        UClassCliente.AbrirQueryRelPositivacaoCliente(vQuebra, vSituacao, vDataInicial, vDataFinal, vVendedor, vCidade, vGrupoCliente, vRegiao, vGrupoProduto, vMarcaProduto);
        GerarRelatorioAnalitico;
      end;

    finally
      UClassCliente.FecharQueryPositivacaoSintetico;
      UClassCliente.FecharQueryRelPositivacaoCliente;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClientePositivacao.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  if (edtCodigoMarca.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(edtCodigoMarca.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      edtCodigoMarca.Clear;
      edtCodigoMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TfrmRelClientePositivacao.CarregarClienteGrupo;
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

procedure TfrmRelClientePositivacao.CarregarDadosCliente;
begin

end;

procedure TfrmRelClientePositivacao.CarregarDadosGrupoProd;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmRelClientePositivacao.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  if (edtCodigoRegiao.Text = EmptyStr) then
  begin
    edtDescricaoRegiao.Clear;
    Exit;
  end;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(edtCodigoRegiao.Text));
  try
    edtCodigoRegiao.Text := IntToStr(vRegiao.RegId);
    edtDescricaoRegiao.Text := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TfrmRelClientePositivacao.CarregarDadosVendedor;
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

procedure TfrmRelClientePositivacao.edtCodigoClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TfrmRelClientePositivacao.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupoProd;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelClientePositivacao.edtCodigoGrupoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Clientes';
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

procedure TfrmRelClientePositivacao.edtCodigoGrupoClienteExit(Sender: TObject);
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

procedure TfrmRelClientePositivacao.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupoProd;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClientePositivacao.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelClientePositivacao.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMarca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClientePositivacao.edtCodigoRegiaoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassRegiao.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoRegiao.Text := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsString;
        CarregarDadosRegiao;
      end
      else
        edtCodigoRegiao.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassRegiao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClientePositivacao.edtCodigoRegiaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClientePositivacao.edtCodigoVendedorButtonClick(
  Sender: TObject);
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

procedure TfrmRelClientePositivacao.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelClientePositivacao.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TfrmRelClientePositivacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCidade.FecharQueryLista;
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TfrmRelClientePositivacao.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheDay(Date);
  edtDataFinal.Date   := EndOfTheDay(Date);
  UClassCidade.AbrirQueryLista;
  tsConfRDPrint.TabVisible := False;
  cbbQuebra.SetFocus;

  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
end;

procedure TfrmRelClientePositivacao.GerarRelatorioAnalitico;
begin
  try
    if (DMCliente.fdqryREL_POSITIVACAO.RecordCount > 0) then
    begin
      DMCliente.frxrprtREL_POSITIVACAO_ANALITICO.variables['vDescPeriodo']     := QuotedStr(vPeriodo);
      DMCliente.frxrprtREL_POSITIVACAO_ANALITICO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      if (vSituacao = 'N') then
        DMCliente.frxrprtREL_POSITIVACAO_ANALITICO.variables['vSituacao']        := QuotedStr('Não Atendidos')
      else
        DMCliente.frxrprtREL_POSITIVACAO_ANALITICO.variables['vSituacao']        := QuotedStr('Atendidos');
//
        DMCliente.frxrprtREL_POSITIVACAO_ANALITICO.variables['vMostrarClientes']        := QuotedStr('S');

      DMCliente.frxrprtREL_POSITIVACAO_ANALITICO.variables['vNomeEmpresa']     := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                    TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                    TGlobal.GetInstance.CidNome     + ' - ' +
                                                                    TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                    TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                    TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMCliente.frxrprtREL_POSITIVACAO_ANALITICO.ShowReport();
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

procedure TfrmRelClientePositivacao.GerarRelatorioSintetico;
begin
  try
    if (DMCliente.fdqryREL_POSITIVACAO_SINTETICO.RecordCount > 0) then
    begin
      DMCliente.frxREL_POSITIVACAO.variables['vDescPeriodo']     := QuotedStr(vPeriodo);
      DMCliente.frxREL_POSITIVACAO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      if (vSituacao = 'N') then
        DMCliente.frxREL_POSITIVACAO.variables['vSituacao']        := QuotedStr('Não Atendidos')
      else
        DMCliente.frxREL_POSITIVACAO.variables['vSituacao']        := QuotedStr('Atendidos');
//
//      if (cbbSituacao.ItemIndex = 2) then
//        DMCliente.frxREL_POSITIVACAO.variables['vMostrarClientes']        := QuotedStr('N')
//      else
        DMCliente.frxREL_POSITIVACAO.variables['vMostrarClientes']        := QuotedStr('S');

      DMCliente.frxREL_POSITIVACAO.variables['vNomeEmpresa']     := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                    TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                    TGlobal.GetInstance.CidNome     + ' - ' +
                                                                    TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                    TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                    TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMCliente.frxREL_POSITIVACAO.ShowReport();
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

procedure TfrmRelClientePositivacao.PreencherFiltros;
begin
  vTipoData     := EmptyStr;
  vSituacao     := EmptyStr;
  vLocal        := EmptyStr;
  vEspecial     := EmptyStr;
  vQuebra       := EmptyStr;
  vCliente      := 0;
  vCidade       := 0;
  vVendedor     := 0;
  vGrupoCliente := 0;
  vRegiao       := 0;
  vGrupoProduto := 0;
  vMarcaProduto := 0;
  vFiltro := EmptyStr;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  vPeriodo := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  case (cbbSituacao.ItemIndex) of
    0 : begin vSituacao := 'A'; vPeriodo := vPeriodo + ' - Atendidos'; end;
    1 : begin vSituacao := 'N'; vPeriodo := vPeriodo + ' - Não Atendidos'; end;
    2 : begin vSituacao := 'A'; vPeriodo := vPeriodo + ' - Atendidos'; end;
  end;

  case (cbbQuebra.ItemIndex) of
    0 : vQuebra := 'C';
    1 : vQuebra := 'R';
    2 : vQuebra := 'V';
  end;

  //Pego código do vendedor
  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vFiltro := vFiltro + ' - Vendedor: ' + edtNomeVendedor.Text;
  end;

  //Pego código do grupo do cliente
  if (edtCodigoGrupoCliente.Text <> EmptyStr) then
  begin
    vGrupoCliente := StrToInt(edtCodigoGrupoCliente.Text);
    vFiltro := vFiltro + ' - Grupo: ' + edtGrupoCliente.Text;
  end;

  if (cbbCidade.Text <> EmptyStr) then
  begin
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
    vFiltro := vFiltro + ' - Cidade: ' + cbbCidade.Text;
  end;

  //Pego código da região
  if (edtCodigoRegiao.Text <> EmptyStr) then
  begin
    vRegiao := StrToInt(edtCodigoRegiao.Text);
    vFiltro := vFiltro + ' - Região: ' + edtDescricaoRegiao.Text;
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupoProduto := StrToInt(edtCodigoGrupo.Text);
    vFiltro := vFiltro + ' - Grupo Produtos: ' + edtDescricaoGrupo.Text;
  end;

  if (edtCodigoMarca.Text <> EmptyStr) then
  begin
    vMarcaProduto := StrToInt(edtCodigoMarca.Text);
    vFiltro := vFiltro + ' - Marca: ' + edtDescricaoMarca.Text;
  end;

  if (vFiltro <> EmptyStr) then
    vFiltro := 'Filtros ' + vFiltro
  else
    vFiltro := 'Sem Filtro';

end;

end.
