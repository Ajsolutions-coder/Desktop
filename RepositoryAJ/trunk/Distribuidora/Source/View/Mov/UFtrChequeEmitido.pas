unit UFtrChequeEmitido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, JvCombobox,
  Vcl.Mask, JvToolEdit, cxTextEdit,
  UClassChequeEmitido, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, JvExMask, JvExStdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus,
  cxButtons;

type
  TFrmFtrChequeEmitido = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpImpresso: TGroupBox;
    cbbImpresso: TJvComboBox;
    grpOrigem: TGroupBox;
    cbbOrigem: TJvComboBox;
    grpCodOrigem: TGroupBox;
    edtCodigoOrigem: TcxTextEdit;
    grpNumeroCheque: TGroupBox;
    edtNumeroCheque: TcxTextEdit;
    pnl2: TPanel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtBanco: TcxTextEdit;
    edtAgencia: TcxTextEdit;
    edtConta: TJvComboEdit;
    edtNomeBanco: TcxTextEdit;
    pnl3: TPanel;
    grp2: TGroupBox;
    edtCodFornecedor: TJvComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    pnl4: TPanel;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpDataVencto: TGroupBox;
    lbl6: TLabel;
    lbl7: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    grpCompensacao: TGroupBox;
    lbl8: TLabel;
    lbl9: TLabel;
    edtCompInicial: TJvDateEdit;
    edtCompFinal: TJvDateEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure edtVenctoInicialChange(Sender: TObject);
    procedure edtCompInicialExit(Sender: TObject);
    procedure edtContaButtonClick(Sender: TObject);
    procedure edtContaExit(Sender: TObject);
    procedure edtCodFornecedorButtonClick(Sender: TObject);
    procedure edtCodFornecedorExit(Sender: TObject);
    procedure edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherObjChequeEmitido();
    procedure CarregarDadosContaBancaria;
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  FrmFtrChequeEmitido: TFrmFtrChequeEmitido;
  ObjChequeEmitido: TChequeEmitido;

implementation

{$R *.dfm}

uses UntPesquisar, UDMFornecedor, UClassGlobal, UClassContaBancaria, UClassFornecedor;

{ TFrmFtrChequeEmitido }

procedure TFrmFtrChequeEmitido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrChequeEmitido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherObjChequeEmitido();
    if (ObjChequeEmitido.CheDtEmissaoFinal < ObjChequeEmitido.CheDtEmissaoIni) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data de Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (ObjChequeEmitido.CheDtVenctoFinal < ObjChequeEmitido.CheDtVenctoIni) then
    begin
      edtVenctoFinal.SetFocus;
      raise Exception.Create('Data de Vencimento Final não pode ser menor que a Data Vencimento Inicial - VERIFIQUE!!!');
    end;
    if (ObjChequeEmitido.CheDtVenctoFinal < ObjChequeEmitido.CheDtVenctoIni) then
    begin
      edtVenctoFinal.SetFocus;
      raise Exception.Create('Data de Compensação Final não pode ser menor que a Data Compensação Inicial - VERIFIQUE!!!');
    end;
    UClassChequeEmitido.FiltrarQuery(ObjChequeEmitido);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrChequeEmitido.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forncedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtFor_Nome_RazaoSocial.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_RSOCIAL_NOME.AsString;
      edtCodFornecedor.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrChequeEmitido.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  if (edtConta.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(edtConta.Text, edtBanco.Text , edtAgencia.Text);
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtAgencia.Text   := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      edtBanco.Text     := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
    end
    else
    begin
      MessageDlg('Conta Bancária não existe.', mtWarning, [mbOK], 0);
      edtAgencia.Clear;
      edtBanco.Clear;
      edtNomeBanco.Clear;
      edtConta.Clear;
      edtConta.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmFtrChequeEmitido.CarregarDadosFornecedor;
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

procedure TFrmFtrChequeEmitido.edtCodFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 835, 600);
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
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrChequeEmitido.edtCodFornecedorExit(Sender: TObject);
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

procedure TFrmFtrChequeEmitido.edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodFornecedor.text = EmptyStr) then
    edtCodFornecedorButtonClick(self);
end;

procedure TFrmFtrChequeEmitido.edtCompInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtCompInicial.Date > 0) and (edtCompFinal.Date < edtCompInicial.Date)) then
    edtCompFinal.Date := edtCompInicial.Date;
end;

procedure TFrmFtrChequeEmitido.edtContaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 900, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtConta.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_numero_conta').AsString;
        edtAgencia.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco_agencia').AsString;
        edtBanco.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco').AsString;
        CarregarDadosContaBancaria;
        edtConta.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
end;

procedure TFrmFtrChequeEmitido.edtContaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrChequeEmitido.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrChequeEmitido.edtVenctoInicialChange(Sender: TObject);
begin
  inherited;
  if ((edtVenctoInicial.Date > 0) and (edtVenctoFinal.Date < edtVenctoInicial.Date)) then
    edtVenctoFinal.Date := edtVenctoInicial.Date;
end;

procedure TFrmFtrChequeEmitido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(ObjChequeEmitido);
end;

procedure TFrmFtrChequeEmitido.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  ObjChequeEmitido := TChequeEmitido.Create;
  ObjChequeEmitido.CheNumeroCheque    := EmptyStr;
  ObjChequeEmitido.CheContaBancaria   := EmptyStr;
  ObjChequeEmitido.CheBanco           := EmptyStr;
  ObjChequeEmitido.CheBancoAgencia    := EmptyStr;
  ObjChequeEmitido.CheFornecedor      := 0;
  ObjChequeEmitido.CheStatus          := EmptyStr;
  ObjChequeEmitido.CheImpresso        := EmptyStr;
  ObjChequeEmitido.CheOrigem          := EmptyStr;
  ObjChequeEmitido.CheIdOrigem        := 0;

  ObjChequeEmitido.CheDtEmissaoIni      := 0;
  ObjChequeEmitido.CheDtEmissaoFinal    := 0;
  ObjChequeEmitido.CheDtVenctoIni       := 0;
  ObjChequeEmitido.CheDtVenctoFinal     := 0;
  ObjChequeEmitido.CheDtCompInicial     := 0;
  ObjChequeEmitido.CheDtCompFinal       := 0;

  edtNumeroCheque.SetFocus;
end;

procedure TFrmFtrChequeEmitido.PreencherObjChequeEmitido;
begin
  ObjChequeEmitido.CheNumeroCheque   := edtNumeroCheque.Text;
  ObjChequeEmitido.CheContaBancaria  := edtConta.Text;
  ObjChequeEmitido.CheBancoAgencia   := edtAgencia.Text;
  ObjChequeEmitido.CheBanco          := edtBanco.Text;

  if (edtCodFornecedor.Text <> EmptyStr) then
    ObjChequeEmitido.CheFornecedor  := StrToInt(edtCodFornecedor.Text)
  else
    ObjChequeEmitido.CheFornecedor := 0;

  case cbbStatus.ItemIndex of
    0 : ObjChequeEmitido.CheStatus := 'TODOS';
    1 : ObjChequeEmitido.CheStatus := 'AB';
    2 : ObjChequeEmitido.CheStatus := 'CP';
    3 : ObjChequeEmitido.CheStatus := 'CN';
  end;

  case cbbImpresso.ItemIndex of
    0 : ObjChequeEmitido.CheImpresso := 'TODOS';
    1 : ObjChequeEmitido.CheImpresso := 'N';
    2 : ObjChequeEmitido.CheImpresso := 'S';
  end;

  case cbbOrigem.ItemIndex of
    0 : ObjChequeEmitido.CheOrigem := 'TODOS';
    1 : ObjChequeEmitido.CheOrigem := 'MANUAL';
    2 : ObjChequeEmitido.CheOrigem := 'BD.EM';
  end;

  ObjChequeEmitido.CheIdOrigem := StrToIntDef(edtCodigoOrigem.Text, 0);

  ObjChequeEmitido.CheDtEmissaoIni      := edtEmissaoInicial.Date;
  ObjChequeEmitido.CheDtEmissaoFinal    := edtEmissaoFinal.Date;
  ObjChequeEmitido.CheDtVenctoIni       := edtVenctoInicial.Date;
  ObjChequeEmitido.CheDtVenctoFinal     := edtVenctoFinal.Date;
  ObjChequeEmitido.CheDtCompInicial     := edtCompInicial.Date;
  ObjChequeEmitido.CheDtCompFinal       := edtCompFinal.Date;
end;

end.
