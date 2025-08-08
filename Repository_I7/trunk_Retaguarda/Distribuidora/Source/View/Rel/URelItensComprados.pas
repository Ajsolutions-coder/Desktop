unit URelItensComprados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, JvToolEdit, Vcl.Mask,
  JvExMask, JvExStdCtrls, JvCombobox, System.DateUtils, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmRelItensComprados = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpQuebrar: TGroupBox;
    cbbQuebra: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    pnl3: TPanel;
    grpProduto: TGroupBox;
    edtProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    grpFornecedor: TGroupBox;
    edtFornecedor: TJvComboEdit;
    edtNomeFornecedor: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtProdutoButtonClick(Sender: TObject);
    procedure edtProdutoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtFornecedorButtonClick(Sender: TObject);
    procedure edtFornecedorExit(Sender: TObject);
    procedure cbbSistemaChange(Sender: TObject);
  private
    { Private declarations }
    procedure GerarRelatorio();
    procedure PreencherFiltros();
    procedure CarregarDadosFornecedor();
    procedure CarregarDadosProduto();
    procedure CarregarDadosGrupo();
    procedure CarregarDadosMarca();
  public
    { Public declarations }
  end;

var
  FrmRelItensComprados: TFrmRelItensComprados;
  vTipoData, vQuebra, vProduto, vGrupo, vMarca, vFornecedor, vStatus, vSistema, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UClassGlobal, UClassPedidoCompra, UClassProdGrupo,
  UClassProdMarca, UCadFornecedor, UClassProduto, UntPesquisar, UDMProdGrupo,
  UDMProdMarca, UDMProduto, UDMFornecedor, UClassFornecedor;

{ TFrmRelItensComprados }

procedure TFrmRelItensComprados.btnConfirmarClick(Sender: TObject);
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
      UClassPedidoCompra.AbrirQueryItensComprados(vQuebra,
                                                  vSistema,
                                                  vStatus,
                                                  vTipoData,
                                                  vGrupo,
                                                  vMarca,
                                                  vFornecedor,
                                                  vProduto,
                                                  vDataInicial,
                                                  vDataFinal);
      GerarRelatorio;
    finally
      UClassPedidoCompra.FecharQueryItensComprados;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelItensComprados.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtFornecedor.Text = EmptyStr) then
  begin
    edtNomeFornecedor.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtFornecedor.Text));
  try
    edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtFornecedor.Clear;
      edtNomeFornecedor.Clear;
      edtFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;

end;

procedure TFrmRelItensComprados.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  edtDescricaoGrupo.Clear;
  if (edtCodigoGrupo.Text = '0') then
  begin
    edtDescricaoGrupo.Text := 'SEM GRUPO';
    Exit;
  end;
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;

end;

procedure TFrmRelItensComprados.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  edtDescricaoMarca.Clear;
  if (edtCodigoMarca.Text = '0') then
  begin
    edtDescricaoMarca.Text := 'SEM MARCA';
    Exit;
  end;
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

procedure TFrmRelItensComprados.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProduto.Text));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmRelItensComprados.cbbSistemaChange(Sender: TObject);
begin
  inherited;
  if cbbSistema.ItemIndex = 0 then
  begin
    grpStatus.Enabled := False;
    grpTipoData.Enabled := False;
  end
  else
  begin
    grpStatus.Enabled := True;
    grpTipoData.Enabled := True;
  end
end;

procedure TFrmRelItensComprados.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    UClassProdGrupo.FecharQueryLista;
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelItensComprados.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelItensComprados.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdMarca.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    UClassProdMarca.FecharQueryLista;
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelItensComprados.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmRelItensComprados.edtFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelItensComprados.edtFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelItensComprados.edtProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtProduto.SetFocus;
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

procedure TFrmRelItensComprados.edtProdutoExit(Sender: TObject);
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

procedure TFrmRelItensComprados.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheDay(Date);
  edtDataFinal.Date   := EndOfTheDay(Date);
  tsConfRDPrint.TabVisible := False;
  cbbQuebra.SetFocus;
end;

procedure TFrmRelItensComprados.GerarRelatorio;
begin
  try
    if (DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.RecordCount > 0) then
    begin
      DMPedidoCompra.frxRelItensComprados.variables['vTituloRelatorio'] := QuotedStr('Listagem de Itens Comprados');
      DMPedidoCompra.frxRelItensComprados.variables['vSistema']         := QuotedStr(vSistema);
      DMPedidoCompra.frxRelItensComprados.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMPedidoCompra.frxRelItensComprados.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoCompra.frxRelItensComprados.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMPedidoCompra.frxRelItensComprados.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                     '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                     '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMPedidoCompra.frxRelItensComprados.ShowReport();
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

procedure TFrmRelItensComprados.PreencherFiltros;
begin
  vTipoData     := EmptyStr;
  vStatus       := EmptyStr;
  vGrupo        := EmptyStr;
  vMarca        := EmptyStr;
  vQuebra       := EmptyStr;
  vFornecedor   := EmptyStr;
  vProduto      := EmptyStr;
  vSistema      := EmptyStr;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vFiltro := vFiltro + ' - Status: ' + cbbStatus.Text;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := 'R';
    1 : vStatus := 'A';
    2 : vStatus := 'E';
    3 : vStatus := EmptyStr;
  end;

  case (cbbTipoData.ItemIndex) of
    0 : vTipoData := 'R';
    1 : vTipoData := 'E';
    2 : vTipoData := 'V';
  end;

  case (cbbQuebra.ItemIndex) of
    0 : vQuebra := 'FORNECEDOR';
    1 : vQuebra := 'GRUPO';
    2 : vQuebra := 'MARCA';
  end;

  case (cbbSistema.ItemIndex) of
    0 : vSistema := 'S';
    1 : vSistema := 'N';
  end;

  if (vSistema = 'S') then
    vFiltro := vFiltro + ' - Sistema: SIM'
  else
  if (vSistema = 'N') then
    vFiltro := vFiltro + ' - Sistema: NAO'
  else
    vFiltro := vFiltro + ' - Sistema: TODOS';

  //Pego código do grupo
  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo := edtCodigoGrupo.Text;
    vFiltro := vFiltro + ' - Grupo: ' + edtDescricaoGrupo.Text;
  end;

  //Pego código do marca
  if (edtCodigoMarca.Text <> EmptyStr) then
  begin
    vMarca := edtCodigoMarca.Text;
    vFiltro := vFiltro + ' - Marca: ' + edtDescricaoMarca.Text;
  end;

  //Pego código do grupo
  if (edtProduto.Text <> EmptyStr) then
  begin
    vProduto := edtProduto.Text;
    vFiltro := vFiltro + ' - Produto: ' + edtDescricaoProduto.Text;
  end;

  //Pego código do grupo
  if (edtFornecedor.Text <> EmptyStr) then
  begin
    vFornecedor := edtFornecedor.Text;
    vFiltro := vFiltro + ' - Forn: ' + edtNomeFornecedor.Text;
  end;

end;

end.
