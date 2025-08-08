unit URelMovimentacaoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox, System.IniFiles, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelMovimentacaoProduto = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl1: TPanel;
    grp1: TGroupBox;
    cbbTipo: TJvComboBox;
    grpTipoMovimento: TGroupBox;
    edtCodMovimento: TJvComboEdit;
    edtDescricaoMovimento: TcxTextEdit;
    grpCliFor: TGroupBox;
    edtCodDestinatario: TJvComboEdit;
    edtNomeDestinatario: TcxTextEdit;
    grpQuebrar: TGroupBox;
    cbbQuebra: TJvComboBox;
    pnl3: TPanel;
    grp2: TGroupBox;
    edtCodProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodMovimentoButtonClick(Sender: TObject);
    procedure edtCodDestinatarioButtonClick(Sender: TObject);
    procedure edtCodDestinatarioExit(Sender: TObject);
    procedure cbbTipoChange(Sender: TObject);
    procedure edtCodProdutoButtonClick(Sender: TObject);
    procedure edtCodMovimentoExit(Sender: TObject);
    procedure edtCodProdutoExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure SalvarConfigRelatorio();
    procedure CarregarConfigRelatorio();
    procedure CarregarDadosTipo;
    procedure CarregarDadosCliente;
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosProduto;
    procedure PesquisarCliente;
    procedure PesquisarFornecedor;

  public
    { Public declarations }
  end;

var
  frmRelMovimentacaoProduto: TfrmRelMovimentacaoProduto;
  vDataInicial, vDataFinal: TDate;
  vStatus, vTipo, vDestinatario, vProduto, vQuebra, vFiltro: string;

implementation

uses
  UClassGlobal, UClassMovimentoProduto, UDMMovProduto, UDMMovProdutoTipo, UClassMovProdutoTipo, UntPesquisar, UDMCliente, UClassCliente, UDMFornecedor, UClassFornecedor, UDMProduto, UClassProduto;

{$R *.dfm}

procedure TfrmRelMovimentacaoProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      UClassMovimentoProduto.AbrirQueryRelMovimentoProduto(vStatus, vTipo, vDestinatario, vProduto, vQuebra, vDataInicial, vDataFinal);
      if (DMMovProduto.fdqryREL_MOVIMENTACAO.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      DMMovProduto.fdqryREL_MOVIMENTACAO.Close;
    end;
    SalvarConfigRelatorio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoProduto.CarregarConfigRelatorio;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelMovimentacaoProduto.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex      := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
//    cbbTipo.ItemIndex    := ini.ReadInteger('CONF', 'TIPO', cbbTipo.ItemIndex);
    edtDataInicial.Date      := Ini.ReadDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    edtDataFinal.Date        := Ini.ReadDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
  finally
    ini.Free;
  end;
end;

procedure TfrmRelMovimentacaoProduto.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  vCliente := UClassCliente.RetornarDadosCliente(StrToIntDef(edtCodDestinatario.Text, 0));
  try
    if (vCliente.CliId = 0) then
    begin
      edtCodDestinatario.Clear;
      edtNomeDestinatario.Clear;
      edtCodDestinatario.SetFocus;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      edtCodDestinatario.Clear;
      edtNomeDestinatario.Clear;
      edtCodDestinatario.SetFocus;
      raise Exception.Create('Cliente INATIVO não pode ser informado.');
    end;
    edtNomeDestinatario.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelMovimentacaoProduto.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToIntDef(edtCodDestinatario.Text, 0));
  try
    if (vFornecedor.ForId = 0) then
    begin
      edtCodDestinatario.Clear;
      edtNomeDestinatario.Clear;
      edtCodDestinatario.SetFocus;
      raise Exception.Create('Fornecedor informado não Existe');
    end;
    if (vFornecedor.ForStatus = 'I') then
    begin
      edtCodDestinatario.Clear;
      edtNomeDestinatario.Clear;
      edtCodDestinatario.SetFocus;
      raise Exception.Create('Fornecedor INATIVO não pode ser informado.');
    end;
    edtNomeDestinatario.Text := vFornecedor.ForRSocialNome;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmRelMovimentacaoProduto.CarregarDadosProduto;
var
  vProduto: TProduto;
  vCodigoEAN: String;
begin
  edtDescricaoProduto.Clear;
  if (edtCodProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(edtCodProduto.Text, 0));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtCodProduto.Clear;
      edtCodProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelMovimentacaoProduto.CarregarDadosTipo;
var
  vTipo : TMovProdutoTipo;
begin
  edtDescricaoMovimento.Clear;
  if (edtCodMovimento.Text = EmptyStr) then
    Exit;
  vTipo := UClassMovProdutoTipo.RetornarDadosMovProdutoTipo(StrToIntDef(edtCodMovimento.Text, 0));
  edtDescricaoMovimento.Text := vTipo.MvptDescricao;
  if (vTipo.MvptId = 0) then
  begin
    edtCodMovimento.Clear;
    edtDescricaoMovimento.Clear;
    edtCodMovimento.SetFocus;
    raise Exception.Create('Tipo de Moimento informado não existe.');
  end;
end;

procedure TfrmRelMovimentacaoProduto.cbbTipoChange(Sender: TObject);
begin
  inherited;
  edtCodDestinatario.Clear;
  edtNomeDestinatario.Clear;
end;

procedure TfrmRelMovimentacaoProduto.edtCodDestinatarioButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    if (cbbTipo.ItemIndex = 0) then
      PesquisarCliente
    else
    if (cbbTipo.ItemIndex = 1) then
      PesquisarFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoProduto.edtCodDestinatarioExit(Sender: TObject);
begin
  inherited;
  try
    if (edtCodDestinatario.Text = EmptyStr) then
    begin
      edtNomeDestinatario.Clear;
      Exit;
    end;

    if (cbbTipo.ItemIndex = 0) then
      CarregarDadosCliente
    else
    if (cbbTipo.ItemIndex = 1) then
      CarregarDadosFornecedor;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoProduto.edtCodMovimentoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassMovProdutoTipo.RetornarQueryPesquisa, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tipo de Movimento';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodMovimento.Text := DMMovProdutoTipo.fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_ID.AsString;
      CarregarDadosTipo;
      edtCodMovimento.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelMovimentacaoProduto.edtCodMovimentoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTipo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoProduto.edtCodProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end;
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

procedure TfrmRelMovimentacaoProduto.edtCodProdutoExit(Sender: TObject);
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

procedure TfrmRelMovimentacaoProduto.FormShow(Sender: TObject);
begin
  inherited;
  CarregarConfigRelatorio();
  cbbStatus.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelMovimentacaoProduto.GerarRelatorio;
begin
  try
    DMMovProduto.frxREL_MOVIMENTACAO.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMMovProduto.frxREL_MOVIMENTACAO.variables['vDescFiltros'] := QuotedStr(vFiltro);
    DMMovProduto.frxREL_MOVIMENTACAO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelMovimentacaoProduto.PesquisarCliente;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodDestinatario.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoProduto.PesquisarFornecedor;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodDestinatario.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoProduto.PreencherFiltros;
begin
  vStatus       := EmptyStr;
  vTipo         := EmptyStr;
  vDestinatario := EmptyStr;
  vQuebra       := EmptyStr;
  vProduto      := EmptyStr;
  vDataInicial  := 0;
  vDataFinal    := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCodMovimento.Text <> EmptyStr) then
    vTipo := edtCodMovimento.Text;

  if (edtCodDestinatario.Text <> EmptyStr) then
    vDestinatario := edtCodDestinatario.Text;

  vQuebra := IntToStr(cbbQuebra.ItemIndex);

  if (edtCodProduto.Text <> EmptyStr) then
    vProduto := edtCodProduto.Text;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if (edtCodMovimento.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ Tipo: ' + edtDescricaoMovimento.Text;

  if (edtCodDestinatario.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ Destinário: ' + edtNomeDestinatario.Text;

  if (edtCodProduto.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ Produto: ' + edtDescricaoProduto.Text;
end;

procedure TfrmRelMovimentacaoProduto.SalvarConfigRelatorio;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfRel\RelMovimentacaoProduto.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
//    Ini.WriteInteger('CONF', 'TIPO', cbbTipo.ItemIndex);
    Ini.WriteDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    Ini.WriteDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
  finally
    Ini.Free;
  end;
end;

end.
