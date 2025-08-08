unit URelTroca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, JvExStdCtrls, JvCombobox,
  Vcl.Mask, JvExMask, JvToolEdit, System.DateUtils;

type
  TFrmRelTroca = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpOpcao: TGroupBox;
    lbl1: TLabel;
    lbl4: TLabel;
    cbbStatus: TJvComboBox;
    cbbSituacaoProduto: TJvComboBox;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    lbl5: TLabel;
    edtCliente: TJvComboEdit;
    edtClienteNome: TcxTextEdit;
    lbl7: TLabel;
    pnl3: TPanel;
    pnl4: TPanel;
    grp1: TGroupBox;
    grp2: TGroupBox;
    lbl8: TLabel;
    edtProdutoDevolvido: TJvComboEdit;
    edtDescricaProdutoDevolvido: TcxTextEdit;
    lbl12: TLabel;
    lbl13: TLabel;
    edtProdutoTroca: TJvComboEdit;
    lbl15: TLabel;
    edtDescricaoProdutoTroca: TcxTextEdit;
    lbl3: TLabel;
    edtCodigoTroca: TcxTextEdit;
    edtCodigoVenda: TcxTextEdit;
    lbl2: TLabel;
    grpDataTroca: TGroupBox;
    lbl9: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    lbl10: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edtClienteButtonClick(Sender: TObject);
    procedure edtProdutoDevolvidoButtonClick(Sender: TObject);
    procedure edtClienteExit(Sender: TObject);
    procedure edtProdutoDevolvidoExit(Sender: TObject);
    procedure edtProdutoTrocaButtonClick(Sender: TObject);
    procedure edtProdutoTrocaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    vStatus, vCodigoTroca, vCodigoVenda, vSituacao, vCliente, vProdDevolvido, vProdTroca: string;
    vDataInicial, vDataFinal: TDate;

    procedure PreencherFiltros();
    procedure CarregarDadosCliente();
    procedure CarregarDadosProdutoDev();
    procedure CarregarDadosProdutoTroca();

  public
    { Public declarations }
  end;

var
  FrmRelTroca: TFrmRelTroca;

implementation

{$R *.dfm}

uses UntPesquisar, UClassCliente, UClassGlobal, UClassProduto, UDMProduto,
  UClassTroca, UDMTroca;

procedure TFrmRelTroca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmRelTroca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassTroca.FiltrarQueryTrocaRelatorio(vStatus, vCodigoTroca, vCodigoVenda, vSituacao, vCliente, vProdDevolvido, vProdTroca, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelTroca.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCliente.Text = EmptyStr) then
  begin
    edtClienteNome.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCliente.Text));
  try
    edtClienteNome.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtClienteNome.Clear;
      edtCliente.SetFocus;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      edtClienteNome.Clear;
      edtCliente.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;


procedure TFrmRelTroca.CarregarDadosProdutoDev;
var
  vProduto: TProduto;
begin
  edtDescricaProdutoDevolvido.Clear;
  if (edtProdutoDevolvido.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProdutoDevolvido.Text));
  try
    edtDescricaProdutoDevolvido.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaProdutoDevolvido.Clear;
      edtProdutoDevolvido.SetFocus;
      raise Exception.Create('Produto informado não cadastrado.');
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      edtDescricaProdutoDevolvido.Clear;
      edtProdutoDevolvido.SetFocus;
      raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmRelTroca.CarregarDadosProdutoTroca;
var
  vProduto: TProduto;
begin
  edtDescricaoProdutoTroca.Clear;
  if (edtProdutoTroca.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProdutoTroca.Text));
  try
    edtDescricaoProdutoTroca.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProdutoTroca.Clear;
      edtProdutoTroca.SetFocus;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      edtDescricaoProdutoTroca.Clear;
      edtProdutoTroca.SetFocus;
      raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmRelTroca.edtClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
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

procedure TFrmRelTroca.edtClienteExit(Sender: TObject);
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

procedure TFrmRelTroca.edtProdutoDevolvidoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProdutoDevolvido.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProdutoDev;
      end
      else
        edtProdutoDevolvido.SetFocus;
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

procedure TFrmRelTroca.edtProdutoDevolvidoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProdutoDev;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelTroca.edtProdutoTrocaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProdutoTroca.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProdutoTroca;
      end
      else
        edtProdutoTroca.SetFocus;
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

procedure TFrmRelTroca.edtProdutoTrocaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProdutoTroca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelTroca.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;

  vStatus           := EmptyStr;
  vSituacao         := EmptyStr;
  vCodigoTroca      := EmptyStr;
  vCodigoVenda      := EmptyStr;
  vCliente          := EmptyStr;
  vProdDevolvido    := EmptyStr;
  vProdTroca        := EmptyStr;
  vDataInicial      := 0;
  vDataFinal        := 0;

  edtDataInicial.SetFocus;
end;

procedure TFrmRelTroca.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  case cbbSituacaoProduto.ItemIndex of
    0 : vSituacao := EmptyStr;
    1 : vSituacao := 'N';
    2 : vSituacao := 'D';
  end;

  vCodigoTroca      := edtCodigoTroca.Text;
  vCodigoVenda      := edtCodigoVenda.Text;
  vCliente          := edtCliente.Text;
  vProdDevolvido    := edtProdutoDevolvido.Text;
  vProdTroca        := edtProdutoTroca.Text;
  vDataInicial      := edtDataInicial.Date;
  vDataFinal        := edtDataFinal.Date;
end;

end.
