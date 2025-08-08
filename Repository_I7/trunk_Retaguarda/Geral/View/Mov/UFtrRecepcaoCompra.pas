unit UFtrRecepcaoCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, UClassRecepcaoCompra, cxGraphics, cxControls, cxLookAndFeels,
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
  JvToolEdit, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls, JvCombobox,
  UClassFornecedor, UClassProduto, UClassGlobal, UntPesquisar, UDMProduto;

type
  TFrmFtrRecepcaoCompra = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigo: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbData: TJvComboBox;
    pnl2: TPanel;
    grpFornecedor: TGroupBox;
    edtCodFornecedor: TJvComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    pnlDatas: TPanel;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodFornecedorExit(Sender: TObject);
    procedure edtCodFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure AjustarControleTela();
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmFtrRecepcaoCompra: TFrmFtrRecepcaoCompra;
  vPedido, vStatus, vProduto, vFornecedor, vTipoData: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

procedure TFrmFtrRecepcaoCompra.AjustarControleTela;
begin

end;

procedure TFrmFtrRecepcaoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;

    UClassRecepcaoCompra.FiltrarQueryPedidoCompra(vStatus, vPedido, vFornecedor, vProduto, vTipoData, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrRecepcaoCompra.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodFornecedor.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodFornecedor.Text));
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodFornecedor.Clear;
      edtFor_Nome_RazaoSocial.Clear;
      edtCodFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmFtrRecepcaoCompra.CarregarDadosProduto;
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

procedure TFrmFtrRecepcaoCompra.edtCodFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrRecepcaoCompra.edtCodFornecedorExit(Sender: TObject);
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

procedure TFrmFtrRecepcaoCompra.edtCodigoProdutoButtonClick(Sender: TObject);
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

procedure TFrmFtrRecepcaoCompra.edtCodigoProdutoExit(Sender: TObject);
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

procedure TFrmFtrRecepcaoCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFornecedor.FecharQueryPesquisa;
end;

procedure TFrmFtrRecepcaoCompra.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vPedido          := EmptyStr;
  vTipoData        := EmptyStr;
  vFornecedor      := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;

  AjustarControleTela;
end;

procedure TFrmFtrRecepcaoCompra.PreencherFiltros;
begin
  vPedido := Trim(edtCodigo.Text);

  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;
    1: vStatus := 'A';
    2: vStatus := 'C';
  end;

  case (cbbData.ItemIndex) of
    0: vTipoData := 'E';
    1: vTipoData := 'N';
    2: vTipoData := 'R';
  end;

  if (edtCodFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodFornecedor.Text;

  if (edtCodigoProduto.Text <> EmptyStr) then
    vProduto := edtCodigoProduto.Text;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

end.
