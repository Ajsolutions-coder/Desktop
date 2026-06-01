unit UFtrConhecimentoTransp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls,
  JvCombobox, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrConhecimentoTransp = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpNumeroNF: TGroupBox;
    edtNumero: TcxTextEdit;
    pnl4: TPanel;
    grpNaturezaOperação: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    edtDescricaoNatOp: TcxTextEdit;
    edtNaturezaOp: TJvComboEdit;
    pnl2: TPanel;
    grpTipoProduto: TGroupBox;
    cbbTomador: TJvComboBox;
    grpFornecedor: TGroupBox;
    edtCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    GroupBox1: TGroupBox;
    edtVeiculo: TJvComboEdit;
    edtNomeVeiculo: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    grpFormaEmissao: TGroupBox;
    cbbFormaEmissao: TJvComboBox;
    Label3: TLabel;
    Label4: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtNaturezaOpExit(Sender: TObject);
    procedure edtVeiculoExit(Sender: TObject);
    procedure edtClienteExit(Sender: TObject);
    procedure edtClienteButtonClick(Sender: TObject);
    procedure edtVeiculoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtNaturezaOpButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosNatOp();
    procedure AjustarControleTela();
    procedure CarregarDadosCliente;
    procedure CarregarDadosVeiculo();
  public
    { Public declarations }
  end;

var
  FrmFtrConhecimentoTransp: TFrmFtrConhecimentoTransp;
  vStatus, vNumero, vFormaEmissao, vCliente, vNatOp, vTomador, vVeiculo: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassConhecimentoTransp, UClassGlobal, UClassNaturezaOperacao,
  UClassCliente, UClassVeiculo, UntPesquisar, UDMNaturezaOperacao;

{ TFrmFtrConhecimentoTransp }

procedure TFrmFtrConhecimentoTransp.AjustarControleTela;
begin

end;

procedure TFrmFtrConhecimentoTransp.btnCancelarClick(Sender: TObject);
begin
  inherited;
  PodeFechar := True;
  Self.Close;
end;

procedure TFrmFtrConhecimentoTransp.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassConhecimentoTransp.FiltrarQueryCTe(vStatus, vFormaEmissao, vNumero, vNatOp, vTomador, vCliente, vVeiculo, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrConhecimentoTransp.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToIntDef(edtCliente.Text, 0));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCliente.Clear;
      edtNomeCliente.Clear;
      edtCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrConhecimentoTransp.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtDescricaoNatOp.Clear;
  if (edtNaturezaOp.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToIntDef(edtNaturezaOp.Text, 0));
  try
    edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;

    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtNaturezaOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      edtNaturezaOp.Clear;
      edtDescricaoNatOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
  finally
    FreeAndNil(vNaturezaOperacao);
  end;
end;

procedure TFrmFtrConhecimentoTransp.CarregarDadosVeiculo;
var
  vVeiculo: TVeiculo;
begin
  if (edtVeiculo.Text = EmptyStr) then
  begin
    edtNomeVeiculo.Clear;
    Exit;
  end;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(StrToIntDef(edtVeiculo.Text, 0));
  try
    edtNomeVeiculo.Text := vVeiculo.VeiDescricao;
    if (vVeiculo.VeiId = 0) then
    begin
      edtVeiculo.Clear;
      edtNomeVeiculo.Clear;
      edtVeiculo.SetFocus;
      raise Exception.Create('Veículo informado não existe.');
    end;
  finally
    FreeAndNil(vVeiculo);
  end;
end;

procedure TFrmFtrConhecimentoTransp.edtClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
        edtCliente.SetFocus;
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

procedure TFrmFtrConhecimentoTransp.edtClienteExit(Sender: TObject);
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

procedure TFrmFtrConhecimentoTransp.edtNaturezaOpButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtDescricaoNatOp.Text := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsString;
        CarregarDadosNatOp;
        edtNaturezaOp.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrConhecimentoTransp.edtNaturezaOpExit(Sender: TObject);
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

procedure TFrmFtrConhecimentoTransp.edtVeiculoButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtVeiculo.Text := UClassVeiculo.RetornarQueryPesquisa.FieldByName('VEI_ID').AsString;
        CarregarDadosVeiculo;
        edtVeiculo.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrConhecimentoTransp.edtVeiculoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrConhecimentoTransp.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
end;

procedure TFrmFtrConhecimentoTransp.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'G';
    3 : vStatus := 'V';
    4 : vStatus := 'A';
    5 : vStatus := 'T';
    6 : vStatus := 'E';
    7 : vStatus := 'C';
  end;

  if (cbbFormaEmissao.ItemIndex > 0) then
    vFormaEmissao := IntToStr(cbbFormaEmissao.ItemIndex)
  else
    vFormaEmissao := EmptyStr;

  vNumero      := edtNumero.Text;

  vNatOp := edtNaturezaOp.Text;
  vCliente   := edtCliente.Text;
  vVeiculo   := edtVeiculo.Text;
  case cbbTomador.ItemIndex of
    0 : vTomador := EmptyStr;
    1 : vTomador := '0';
    2 : vTomador := '1';
    3 : vTomador := '2';
    4 : vTomador := '3';
    5 : vTomador := '4';
  end;
  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;

end;

end.
