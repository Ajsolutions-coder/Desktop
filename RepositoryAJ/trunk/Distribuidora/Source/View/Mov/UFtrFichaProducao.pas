unit UFtrFichaProducao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, JvToolEdit, cxTextEdit,
  Vcl.Mask, JvExMask, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrFichaProducao = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    edtColaborador: TJvComboEdit;
    edtNomeColaborador: TcxTextEdit;
    grpProduto: TGroupBox;
    edtProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    pnlTopo: TPanel;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbData: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigoPedido: TGroupBox;
    edtCodigo: TcxTextEdit;
    procedure edtColaboradorExit(Sender: TObject);
    procedure edtProdutoExit(Sender: TObject);
    procedure edtColaboradorButtonClick(Sender: TObject);
    procedure edtProdutoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosColaborador;
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmFtrFichaProducao: TFrmFtrFichaProducao;
  vStatus, vTipoData, vCodigo, vColaborador, vProduto: string;
  vDataInicial, vDataFinal: TDate;


implementation

{$R *.dfm}

uses UClassProduto, UClassColaborador, UClassGlobal, UntPesquisar, UDMColaborador,
  UDMProduto, UClassFichaProducao, UFrmPesquisarProduto;

{ TFrmFtrFichaProducao }

procedure TFrmFtrFichaProducao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrFichaProducao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassFichaProducao.FiltrarQueryFichaProducao(vStatus, vCodigo, vColaborador, vProduto, vTipoData, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrFichaProducao.CarregarDadosColaborador;
var
  vColaborador: TColaborador;
begin
  edtNomeColaborador.Clear;
  if (edtColaborador.Text = EmptyStr) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(StrToInt(edtColaborador.Text));
  try
    edtNomeColaborador.Text := vColaborador.ColNome;
    if (vColaborador.ColId = 0) then
    begin
      edtNomeColaborador.Clear;
      edtColaborador.Clear;
      edtColaborador.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
  finally
    FreeAndNil(vColaborador);
  end;
end;

procedure TFrmFtrFichaProducao.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtNomeProduto.Clear;
  if (edtProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProduto.Text));
  try
    edtNomeProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtNomeProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmFtrFichaProducao.edtColaboradorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtColaborador.Text := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
        edtColaborador.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrFichaProducao.edtColaboradorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrFichaProducao.edtProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        edtProduto.Text := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtProduto.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrFichaProducao.edtProdutoExit(Sender: TObject);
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

procedure TFrmFtrFichaProducao.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vTipoData        := EmptyStr;
  vCodigo          := EmptyStr;
  vColaborador     := EmptyStr;
  vProduto         := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  if (edtCodigo.Text <> EmptyStr) then
    vCodigo := edtCodigo.Text;

  if (edtColaborador.Text <> EmptyStr) then
    vColaborador := edtColaborador.Text;

  if (edtProduto.Text <> EmptyStr) then
    vProduto := edtProduto.Text;

  case cbbData.ItemIndex of
    0 : vTipoData := 'EMISSAO';
    1 : vTipoData := 'PRODUCAO';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

end.
