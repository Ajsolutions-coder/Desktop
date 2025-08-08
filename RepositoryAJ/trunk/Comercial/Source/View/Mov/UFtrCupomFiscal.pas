unit UFtrCupomFiscal;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  JvToolEdit, Vcl.Mask, JvExMask, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvExStdCtrls, JvCombobox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmFtrCupomFiscal = class(TFrmManPadrao)
    pnlDiversos: TPanel;
    grpEspecieMoeda: TGroupBox;
    cbbEspecieMoeda: TJvComboBox;
    grpNumero: TGroupBox;
    edtNumero: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnlECF: TPanel;
    grpFornecedor: TGroupBox;
    edtCodigoECF: TJvComboEdit;
    edtNomeECF: TcxTextEdit;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    pnlVendedor: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlProduto: TPanel;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoECFExit(Sender: TObject);
    procedure edtCodigoECFButtonClick(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure AjustarControleTela();
    procedure CarregarDadosCliente;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosECF;
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmFtrCupomFiscal: TFrmFtrCupomFiscal;
  vDataInicial, vDataFinal: TDate;
  vStatus, vCOO, vECF, vCliente, vVendedor, vEspecieMoeda, vProduto: string;

implementation

{$R *.dfm}

uses UClassCupomFiscal, UClassGlobal, UClassCliente,
  UntPesquisar, UClassVendedor, UDMVendedor,
  UClassECF, UDMECF, UDMProduto, UClassProduto;

{ TFrmFtrCupomFiscal }

procedure TFrmFtrCupomFiscal.AjustarControleTela;
begin

end;

procedure TFrmFtrCupomFiscal.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmFtrCupomFiscal.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassCupomFiscal.FiltrarQueryCupomFiscal(vStatus, vEspecieMoeda, vCOO, vECF, vCliente, vVendedor, vProduto ,vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrCupomFiscal.CarregarDadosCliente;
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

procedure TFrmFtrCupomFiscal.CarregarDadosECF;
var
  vEcf: TECF;
begin
  if (edtCodigoECF.Text = EmptyStr) then
  begin
    edtNomeECF.Clear;
    Exit;
  end;
  vEcf := UClassECF.RetornarDadosECF(StrToInt(edtCodigoECF.Text));
  try
    edtNomeECF.Text := vEcf.ECFDescricao;
    if (vEcf.ECFId = 0) then
    begin
      edtCodigoECF.Clear;
      edtNomeECF.Clear;
      edtCodigoECF.SetFocus;
      raise Exception.Create('ECF informado não existe.');
    end;
  finally
    FreeAndNil(vEcf);
  end;
end;

procedure TFrmFtrCupomFiscal.CarregarDadosProduto;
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

procedure TFrmFtrCupomFiscal.CarregarDadosVendedor;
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
    if (vVendedor.VdrId = 0) then
    begin
      edtCodigoVendedor.Clear;
      edtNomeVendedor.Clear;
      edtCodigoVendedor.SetFocus;
      raise Exception.Create('Vendedor informado não existe.');
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmFtrCupomFiscal.edtCodigoClienteButtonClick(Sender: TObject);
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
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrCupomFiscal.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmFtrCupomFiscal.edtCodigoECFButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoECF.Text := DMECF.fdqryPESQUISA_ECFECF_ID.AsString;
        CarregarDadosECF;
      end;
      edtCodigoECF.SetFocus;
    finally
      FrmPesquisar.Release;
      DMECF.fdqryPESQUISA_ECF.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrCupomFiscal.edtCodigoECFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosECF;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrCupomFiscal.edtCodigoProdutoButtonClick(Sender: TObject);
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

procedure TFrmFtrCupomFiscal.edtCodigoProdutoExit(Sender: TObject);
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

procedure TFrmFtrCupomFiscal.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TFrmFtrCupomFiscal.edtCodigoVendedorExit(Sender: TObject);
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

procedure TFrmFtrCupomFiscal.FormShow(Sender: TObject);
begin
  inherited;
  vDataInicial  := 0;
  vDataFinal    := 0;
end;

procedure TFrmFtrCupomFiscal.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vCoo             := EmptyStr;
  vCliente         := EmptyStr;
  vECF             := EmptyStr;
  vVendedor        := EmptyStr;
  vEspecieMoeda    := EmptyStr;
  vProduto         := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'F';
    3 : vStatus := 'C';
  end;

  case cbbEspecieMoeda.ItemIndex of
    0 : vEspecieMoeda := EmptyStr;
    1 : vEspecieMoeda := 'DN';
    2 : vEspecieMoeda := 'CH';
    3 : vEspecieMoeda := 'CC';
    4 : vEspecieMoeda := 'PZ';
  end;

  if (edtNumero.Text <> EmptyStr) then
    vCOO := edtNumero.Text;


  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;

  if (edtCodigoECF.Text <> EmptyStr) then
    vECF := edtCodigoECF.Text;

  if (edtCodigoProduto.Text <> EmptyStr) then
    vProduto := edtCodigoProduto.Text;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
end;

end.
