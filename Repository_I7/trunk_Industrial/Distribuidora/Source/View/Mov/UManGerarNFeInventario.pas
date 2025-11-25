unit UManGerarNFeInventario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Mask,
  JvExMask, JvToolEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc;

type
  TfrmManGerarNFeInventario = class(TFrmManPadrao)
    pnlTopo: TPanel;
    grpItens: TGroupBox;
    edtQtdeItens: TcxCalcEdit;
    grpNaturezaOperação: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDescricaoNatOp: TcxTextEdit;
    edtCFOP: TcxTextEdit;
    edtNaturezaOp: TJvComboEdit;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtNaturezaOpButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtNaturezaOpExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela();
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCliente;

  public
    { Public declarations }
  end;

var
  frmManGerarNFeInventario: TfrmManGerarNFeInventario;

implementation

uses
  UntPesquisar, UClassCliente, UDMCliente, UClassGlobal, UClassNaturezaOperacao, UDMNaturezaOperacao, UClassInventario, UDMInventario;

{$R *.dfm}

procedure TfrmManGerarNFeInventario.AjustarControleTela;
begin
  edtQtdeItens.SetFocus;
end;

procedure TfrmManGerarNFeInventario.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManGerarNFeInventario.btnConfirmarClick(Sender: TObject);
var
 vObjInventario: TInventario;
begin
  inherited;
  if not(edtQtdeItens.Value > 0) then
  begin
    edtQtdeItens.SetFocus;
    raise Exception.Create('Qtde Itens não informada.');
  end;

  if (edtNaturezaOp.Text = EmptyStr) then
  begin
    edtNaturezaOp.SetFocus;
    raise Exception.Create('Natureza de Operação não informada.');
  end;

  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtCodigoCliente.SetFocus;
    raise Exception.Create('Cliente não informado.');
  end;

  vObjInventario := TInventario.Create;

  vObjInventario.InvQtdeItens := Trunc(edtQtdeItens.Value);
  vObjInventario.InvNatOperacao := StrToIntDef(edtNaturezaOp.Text, 0);
  vObjInventario.InvCliente := StrToIntDef(edtCodigoCliente.Text, 0);
  vObjInventario.InvCFOP := edtCFOP.Text;

  try
    UClassInventario.GerarNotaFiscal(vObjInventario);
    MessageDlg('NF-e gerada(s) com sucesso.', mtInformation, [mbOK], 0);
  finally
    FreeAndNil(vObjInventario);
    Self.Close;
  end;
end;

procedure TfrmManGerarNFeInventario.CarregarDadosCliente;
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

procedure TfrmManGerarNFeInventario.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  if (edtNaturezaOp.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtNaturezaOp.Text));
  edtCFOP.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;
  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtNaturezaOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      edtNaturezaOp.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
  end;
end;

procedure TfrmManGerarNFeInventario.edtCodigoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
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

procedure TfrmManGerarNFeInventario.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmManGerarNFeInventario.edtNaturezaOpButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNaturezaOp.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('E').FieldByName('nop_id').AsString;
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

procedure TfrmManGerarNFeInventario.edtNaturezaOpExit(Sender: TObject);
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

procedure TfrmManGerarNFeInventario.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

end.
