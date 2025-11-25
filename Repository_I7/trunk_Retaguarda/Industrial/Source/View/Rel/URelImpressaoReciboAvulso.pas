unit URelImpressaoReciboAvulso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvToolEdit,
  JvBaseEdits, Vcl.Mask, JvExMask, cxTextEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxMemo, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelImpressaoReciboAvulso = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
    grpEmissao: TGroupBox;
    edtEmissao: TJvDateEdit;
    grpVencimento: TGroupBox;
    edtVencimento: TJvDateEdit;
    grpValor: TGroupBox;
    edtValor: TJvCalcEdit;
    pnl1: TPanel;
    grpEscolha: TGroupBox;
    edtCodigo: TJvComboEdit;
    grpTipo: TGroupBox;
    cbbEscolha: TJvComboBox;
    pnl3: TPanel;
    grpReferente: TGroupBox;
    pnl4: TPanel;
    grpDtRecibo: TGroupBox;
    edtDtRecibo: TJvDateEdit;
    grpAssinatura: TGroupBox;
    edtAssinatura: TEdit;
    edtReferente: TcxMemo;
    edtNome: TcxTextEdit;
    procedure cbbEscolhaChange(Sender: TObject);
    procedure cbbEscolhaExit(Sender: TObject);
    procedure edtCodigoButtonClick(Sender: TObject);
    procedure edtCodigoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtReferenteEnter(Sender: TObject);
  private
    { Private declarations }
    procedure PesquisaCliente;
    procedure PesquisaFornecedor;
    procedure CarregarDadosCliente;
    procedure CarregarDadosFornecedor;
    procedure ImprimirRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelImpressaoReciboAvulso: TfrmRelImpressaoReciboAvulso;
  vTipo, vLinha: Integer;

implementation

uses
  UntPesquisar, UDMFornecedor, UClassGlobal, UClassCliente, UClassFornecedor, UDMCliente;

{$R *.dfm}

{ TfrmRelImpressaoReciboAvulso }

procedure TfrmRelImpressaoReciboAvulso.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmRelImpressaoReciboAvulso.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ImprimirRelatorio;
end;

procedure TfrmRelImpressaoReciboAvulso.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNome.Clear;
  if (edtCodigo.Text = EmptyStr) then
  begin
    edtNome.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToIntDef(edtCodigo.Text, 0));
  try
    edtNome.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigo.Clear;
      edtNome.Clear;
      edtCodigo.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelImpressaoReciboAvulso.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  edtNome.Clear;
  if (edtCodigo.Text = EmptyStr) then
  begin
    edtNome.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToIntDef(edtCodigo.Text, 0));
  try
    edtNome.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodigo.Clear;
      edtNome.Clear;
      edtCodigo.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmRelImpressaoReciboAvulso.cbbEscolhaChange(Sender: TObject);
begin
  inherited;
  if (vTipo <> cbbEscolha.ItemIndex) then
  begin
    edtCodigo.Clear;
    edtNome.Clear;
  end;
  if (cbbEscolha.ItemIndex = 0) then
    grpEscolha.Caption := '| Escolha o Cliente |'
  else
    grpEscolha.Caption := '| Escolha o Fornecedor |';
end;

procedure TfrmRelImpressaoReciboAvulso.cbbEscolhaExit(Sender: TObject);
begin
  inherited;
  vTipo := cbbEscolha.ItemIndex;
end;

procedure TfrmRelImpressaoReciboAvulso.edtCodigoButtonClick(Sender: TObject);
begin
  inherited;
  if (cbbEscolha.ItemIndex = 0) then
    PesquisaCliente
  else
    PesquisaFornecedor;
end;

procedure TfrmRelImpressaoReciboAvulso.edtCodigoExit(Sender: TObject);
begin
  inherited;
  try
    if (cbbEscolha.ItemIndex = 0) then
      CarregarDadosCliente
    else
      CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelImpressaoReciboAvulso.edtReferenteEnter(Sender: TObject);
begin
  inherited;
  keybd_event(VK_UP, 0, 0, 0);
  keybd_event(VK_END, 0, 0, 0);
end;

procedure TfrmRelImpressaoReciboAvulso.FormShow(Sender: TObject);
begin
  inherited;
  cbbEscolha.SetFocus;
  cbbEscolhaChange(Sender);
end;

procedure TfrmRelImpressaoReciboAvulso.ImprimirRelatorio;
var
  vExtenso, vDataRecibo: string;

procedure IncrementaLinha();
begin
  if (vLinha = 31) then
    //RDprint.Novapagina
  else
    vLinha := vLinha + 1;
end;

begin
//  vLinha      := 1;
//  vExtenso    := EmptyStr;
//  vDataRecibo := EmptyStr;
//
//  RDprint.Abrir;
//
//  RDprint.ImpF(vLinha, 01, '================================================================================================', []);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 29, 'RECIBO DE PAGAMENTO', [expandido]+[negrito]);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, []);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, Round(48 - (Length(TGlobal.GetInstance.EmpEndereco +
//                               ', ' +
//                               TGlobal.GetInstance.EmpNumero
//                               + ' ' +
//                               TGlobal.GetInstance.EmpComplemento)/2)),
//                               TGlobal.GetInstance.EmpEndereco +
//                               ', ' +
//                               TGlobal.GetInstance.EmpNumero +
//                               ' ' +
//                               TGlobal.GetInstance.EmpComplemento, []);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 01, '================================================================================================', []);
//  IncrementaLinha;
//  IncrementaLinha;
//  IncrementaLinha;
//
//  if (cbbEscolha.ItemIndex = 0) then
//    RDprint.ImpF(vLinha, 05, 'Cliente...:', [negrito])
//  else
//    RDprint.ImpF(vLinha, 05, 'Fornecedor:', [negrito]);
//
//  RDprint.ImpF(vLinha, 17, Trim(edtNome.Text), []);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 05, 'Documento.:', [negrito]);
//  RDprint.ImpF(vLinha, 17, Trim(edtDocumento.Text), []);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 05, 'Emissão...:', [negrito]);
//  RDprint.ImpF(vLinha, 17, Trim(edtEmissao.Text), []);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 05, 'Vencimento:', [negrito]);
//  RDprint.ImpF(vLinha, 17, Trim(edtVencimento.Text), []);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 05, 'Valor.....:', [negrito]);
//  RDprint.ImpF(vLinha, 17, FormatFloat('###,###,##0.00', edtValor.Value), []);
//  IncrementaLinha;
//
//  vExtenso := TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.valorPorExtenso(edtValor.Value) + ' ', '*', 255);
//
//  RDprint.ImpF(vLinha, 05, 'Extenso...:', [negrito]);
//  RDprint.ImpF(vLinha, 17, Copy(vExtenso, 1, 79), []);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 17, Copy(vExtenso, 80, 79), []);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 17, Copy(vExtenso, 159, 79), []);
//  IncrementaLinha;
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 05, 'Referente.:', [negrito]);
//  RDprint.ImpF(vLinha, 17, edtReferente.Lines[0], []);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 17, edtReferente.Lines[1], []);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 17, edtReferente.Lines[2], []);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 17, edtReferente.Lines[3], []);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 17, edtReferente.Lines[4], []);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 17, edtReferente.Lines[5], []);
//  IncrementaLinha;
//  IncrementaLinha;
//
//  vDataRecibo := TGlobal.GetInstance.CidNome +
//                 '(' +
//                 TGlobal.GetInstance.EstSigla +
//                 ')' +
//                 StringOfChar(' ', 10) +
//                 FormatDateTime('dd', edtDtRecibo.Date) +
//                 StringOfChar(' ', 10) +
//                 FormatDateTime('mmmm', edtDtRecibo.Date) +
//                 StringOfChar(' ', 10) +
//                 FormatDateTime('yyyy', edtDtRecibo.Date);
//
//  RDprint.ImpF(vLinha, 22, vDataRecibo, []);
//  IncrementaLinha;
//
//  IncrementaLinha;
//  IncrementaLinha;
//
//  if (Trim(edtAssinatura.Text) <> EmptyStr) then
//  begin
//    RDprint.ImpF(vLinha, Round(48 - (Length('----------------------------------------------------------------') / 2)), '----------------------------------------------------------------', []);
//    IncrementaLinha;
//    RDprint.ImpF(vLinha, Round(48 - (Length(Trim(edtAssinatura.Text)) / 2)), Trim(edtAssinatura.Text), []);
//    IncrementaLinha;
//  end;
//
//  RDprint.Fechar;
end;

procedure TfrmRelImpressaoReciboAvulso.PesquisaCliente;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigo.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        edtCodigo.SetFocus;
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

procedure TfrmRelImpressaoReciboAvulso.PesquisaFornecedor;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigo.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsString;
        CarregarDadosFornecedor;
        edtCodigo.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
