unit UFtrChequeRecebido;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, Vcl.Mask, JvToolEdit,
  cxTextEdit, JvCombobox,
  cxDBLookupComboBox, UClassChequeRecebido, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExMask, JvExStdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrChequeRecebido = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    grpTipo: TGroupBox;
    grpOrigem: TGroupBox;
    grpCodOrigem: TGroupBox;
    grpNumeroCheque: TGroupBox;
    cbbStatus: TJvComboBox;
    cbbSituacao: TJvComboBox;
    cbbOrigem: TJvComboBox;
    edtCodigoOrigem: TcxTextEdit;
    edtNumeroCheque: TcxTextEdit;
    pnl2: TPanel;
    grpTipoEmitente: TGroupBox;
    cbbTipoEmitente: TJvComboBox;
    pnl3: TPanel;
    grpCliente: TGroupBox;
    edtCodCliente: TJvComboEdit;
    edtCli_Nome_RazaoSocial: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpDataVencto: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    grpBanco: TGroupBox;
    btnPesquisarBanco: TSpeedButton;
    cbbBanco: TcxLookupComboBox;
    pnlCaixa: TPanel;
    GroupBox2: TGroupBox;
    edtCodigoCaixa: TJvComboEdit;
    edtDescricaoCaixa: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnPesquisarBancoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure edtCodigoCaixaExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherObjChequeRecebido();
    procedure CarregarDadosCliente;
    procedure CarregarDadosCaixa;
  public
    { Public declarations }
  end;

var
  FrmFtrChequeRecebido: TFrmFtrChequeRecebido;
  ObjChequeRecebido: TChequeRecebido;

implementation

{$R *.dfm}

uses UClassGlobal, UDMChequeRecebido, UDMBanco, UDMCliente, UntPesquisar, UClassCliente, UDMCaixa, UClassCaixa;

procedure TFrmFtrChequeRecebido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrChequeRecebido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherObjChequeRecebido();
    if (ObjChequeRecebido.ChrDtEmissaoFinal < ObjChequeRecebido.ChrDtEmissaoIni) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data de Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (ObjChequeRecebido.ChrDtVenctoFinal < ObjChequeRecebido.ChrDtVenctoIni) then
    begin
      edtVenctoFinal.SetFocus;
      raise Exception.Create('Data de Vencimento Final não pode ser menor que a Data Vencimento Inicial - VERIFIQUE!!!');
    end;
    UClassChequeRecebido.FiltrarQuery(ObjChequeRecebido);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrChequeRecebido.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCli_Nome_RazaoSocial.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString;
      edtCodCliente.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrChequeRecebido.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (edtCodigoCaixa.Text = EmptyStr) then
  begin
    edtDescricaoCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtCodigoCaixa.Text));
  try
    edtDescricaoCaixa.Text := vCaixa.PCaxNome;
    if (vCaixa.PCaxId = 0) then
    begin
      edtCodigoCaixa.Clear;
      edtDescricaoCaixa.Clear;
      edtCodigoCaixa.SetFocus;
      raise Exception.Create('Caixa informado não existe.');
    end;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmFtrChequeRecebido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtCli_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodCliente.Text));
  try
    edtCli_Nome_RazaoSocial.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodCliente.Clear;
      edtCli_Nome_RazaoSocial.Clear;
      edtCodCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrChequeRecebido.edtCodClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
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

procedure TFrmFtrChequeRecebido.edtCodClienteExit(Sender: TObject);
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

procedure TFrmFtrChequeRecebido.edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
//  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
//    edtCodClienteButtonClick(self);
end;

procedure TFrmFtrChequeRecebido.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrChequeRecebido.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtVenctoInicial.Date > 0) and (edtVenctoFinal.Date < edtVenctoInicial.Date)) then
    edtVenctoFinal.Date := edtVenctoInicial.Date;
end;

procedure TFrmFtrChequeRecebido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassChequeRecebido.FecharQuerysLookups;
  FreeAndNil(ObjChequeRecebido);
end;

procedure TFrmFtrChequeRecebido.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  ObjChequeRecebido := TChequeRecebido.Create;
  ObjChequeRecebido.ChrNumeroCheque := EmptyStr;
  ObjChequeRecebido.ChrCliente      := 0;
  ObjChequeRecebido.ChrTipoCheque   := EmptyStr;
  ObjChequeRecebido.ChrBanco        := EmptyStr;
  ObjChequeRecebido.ChrOrigem       := EmptyStr;
  ObjChequeRecebido.ChrIdOrigem     := 0;
  ObjChequeRecebido.ChrStatus       := EmptyStr;
  ObjChequeRecebido.ChrSituacao     := EmptyStr;

  ObjChequeRecebido.ChrDtEmissaoIni      := 0;
  ObjChequeRecebido.ChrDtEmissaoFinal    := 0;
  ObjChequeRecebido.ChrDtVenctoIni       := 0;
  ObjChequeRecebido.ChrDtVenctoFinal     := 0;

  // Abrir Query Pesquisa Cliente para Lookup
  UClassChequeRecebido.AbrirQuerysLookups;

  cbbStatus.SetFocus;
end;

procedure TFrmFtrChequeRecebido.edtCodigoCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCaixa.Text := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsString;
      CarregarDadosCaixa;
      edtCodigoCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmFtrChequeRecebido.edtCodigoCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrChequeRecebido.PreencherObjChequeRecebido;
begin
  ObjChequeRecebido.ChrNumeroCheque  := edtNumeroCheque.Text;

  if (edtCodCliente.Text <> EmptyStr) then
    ObjChequeRecebido.ChrCliente  := StrToInt(edtCodCliente.Text)
  else
    ObjChequeRecebido.ChrCliente := 0;

  if (edtCodigoCaixa.Text <> EmptyStr) then
    ObjChequeRecebido.ChrCaixa  := StrToInt(edtCodigoCaixa.Text)
  else
    ObjChequeRecebido.ChrCaixa := 0;

  case cbbTipoEmitente.ItemIndex of
    0 : ObjChequeRecebido.ChrTipoCheque := 'TODOS';
    1 : ObjChequeRecebido.ChrTipoCheque := 'P';
    2 : ObjChequeRecebido.ChrTipoCheque := 'T';
  end;

  if (cbbBanco.Text <> EmptyStr) then
    ObjChequeRecebido.ChrBanco := cbbBanco.Properties.ListSource.DataSet.FieldByName('bco_codigo_banco').AsString
  else
    ObjChequeRecebido.ChrBanco := EmptyStr;

  case cbbOrigem.ItemIndex of
    0 : ObjChequeRecebido.ChrOrigem := 'TODOS';
    1 : ObjChequeRecebido.ChrOrigem := 'MANUAL';
    2 : ObjChequeRecebido.ChrOrigem := 'BD.REC';
  end;

  ObjChequeRecebido.ChrIdOrigem := StrToIntDef(edtCodigoOrigem.Text, 0);

  case cbbStatus.ItemIndex of
    0 : ObjChequeRecebido.ChrStatus := 'TODOS';
    1 : ObjChequeRecebido.ChrStatus := 'AB';
    2 : ObjChequeRecebido.ChrStatus := 'BX';
    3 : ObjChequeRecebido.ChrStatus := 'CN';
  end;

  case cbbSituacao.ItemIndex of
    0 : ObjChequeRecebido.ChrSituacao := 'TODOS';
    1 : ObjChequeRecebido.ChrSituacao := 'CR';
    2 : ObjChequeRecebido.ChrSituacao := 'CD';
    3 : ObjChequeRecebido.ChrSituacao := 'C1';
    4 : ObjChequeRecebido.ChrSituacao := 'C2';
    5 : ObjChequeRecebido.ChrSituacao := 'CI';
    6 : ObjChequeRecebido.ChrSituacao := 'CC';
  end;

  ObjChequeRecebido.ChrDtEmissaoIni      := edtEmissaoInicial.Date;
  ObjChequeRecebido.ChrDtEmissaoFinal    := edtEmissaoFinal.Date;
  ObjChequeRecebido.ChrDtVenctoIni       := edtVenctoInicial.Date;
  ObjChequeRecebido.ChrDtVenctoFinal     := edtVenctoFinal.Date;
end;

procedure TFrmFtrChequeRecebido.btnPesquisarBancoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryLISTA_BANCO, 640, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      cbbBanco.Text := DMBanco.fdqryLISTA_BANCOBCO_NOME_BANCO.AsString;
      cbbBanco.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

end.
