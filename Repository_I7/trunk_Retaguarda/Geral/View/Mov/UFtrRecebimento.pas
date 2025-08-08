unit UFtrRecebimento;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  cxEdit, ACBrEnterTab,
  Vcl.StdCtrls, Vcl.Mask, JvToolEdit, cxTextEdit,
  JvCombobox,
  Vcl.Buttons, Vcl.ExtCtrls, UClassRecebimento, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, ACBrBase, JvExMask,
  JvExStdCtrls, System.DateUtils, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, system.IniFiles;

type
  TFrmFtrRecebimento = class(TForm)
    pnlControles: TPanel;
    btnCancelar: TBitBtn;
    btnConfirmar: TBitBtn;
    pnlDados: TPanel;
    pnlFiltros: TPanel;
    ACBrEnterTab: TACBrEnterTab;
    pnl1: TPanel;
    pnl2: TPanel;
    pnl3: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpOrigem: TGroupBox;
    cbbOrigem: TJvComboBox;
    grpNumeroOrigem: TGroupBox;
    edtOrigemNumero: TcxTextEdit;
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
    grpCodigo: TGroupBox;
    edtId: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherObjRecebimento();
    procedure CarregarDadosCliente;
    procedure SalvarConfigFiltro();
    procedure CarregarConfigFiltro();

  public
    { Public declarations }
  end;

var
  FrmFtrRecebimento: TFrmFtrRecebimento;
  ObjRecebimento: TRecebimento;


implementation

{$R *.dfm}

uses UClassCliente, UDMCliente, UClassGlobal, UDMRecebimento, UntPesquisar;


procedure TFrmFtrRecebimento.btnCancelarClick(Sender: TObject);
begin
  UClassCliente.FecharQueryPesquisa;
  Self.Close;
end;

procedure TFrmFtrRecebimento.btnConfirmarClick(Sender: TObject);
begin
  try
    SalvarConfigFiltro();
    PreencherObjRecebimento();
    if (edtEmissaoFinal.Date < edtEmissaoInicial.Date) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      edtVenctoFinal.SetFocus;
      raise Exception.Create('Data Vencimento Final não pode ser menor que a Data Vencimento Inicial - VERIFIQUE!!!');
    end;
    UClassRecebimento.FiltrarQuery(ObjRecebimento);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryLISTA_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrRecebimento.btnPesquisarClienteClick(Sender: TObject);
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString;
      edtCodCliente.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrRecebimento.CarregarDadosCliente;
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

procedure TFrmFtrRecebimento.edtCodClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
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

procedure TFrmFtrRecebimento.edtCodClienteExit(Sender: TObject);
begin
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrRecebimento.edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
//  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
//    edtCodClienteButtonClick(self);
end;

procedure TFrmFtrRecebimento.FormCreate(Sender: TObject);
begin
  edtEmissaoInicial.Date := StartOfTheMonth(Date);
  edtEmissaoFinal.Date   := EndOfTheMonth(Date);
end;

procedure TFrmFtrRecebimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12)and(btnConfirmar.Visible)and(btnConfirmar.Enabled) then
  begin
    btnConfirmar.SetFocus;
    btnConfirmar.Click
  end
  else
  if (Key = VK_ESCAPE)and(btnCancelar.Visible)and(btnCancelar.Enabled) then
  begin
    btnCancelar.SetFocus;
    btnCancelar.Click
  end
end;

procedure TFrmFtrRecebimento.FormShow(Sender: TObject);
begin
  CarregarConfigFiltro();
  // Criar Objeto para passar dados por parametro
  ObjRecebimento := TRecebimento.Create;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  cbbStatus.SetFocus;
end;

procedure TFrmFtrRecebimento.PreencherObjRecebimento;
begin
  if (edtId.Text <> EmptyStr) then
    ObjRecebimento.RecId   := StrToInt(edtId.Text)
  else
    ObjRecebimento.RecId   := 0;

  ObjRecebimento.RecDocumento := edtDocumento.Text;
  if (edtCodCliente.Text <> EmptyStr) then
    ObjRecebimento.RecCliente   := StrToInt(edtCodCliente.Text)
  else
    ObjRecebimento.RecCliente   := 0;

  case cbbStatus.ItemIndex of
    0 : ObjRecebimento.RecStatus := 'TODOS';
    1 : ObjRecebimento.RecStatus := 'AB';
    2 : ObjRecebimento.RecStatus := 'PB';
    3 : ObjRecebimento.RecStatus := 'BX';
    4 : ObjRecebimento.RecStatus := 'BL';
    5 : ObjRecebimento.RecStatus := 'PC';
    6 : ObjRecebimento.RecStatus := 'CN';
    7 : ObjRecebimento.RecStatus := 'BN';
  end;

  case cbbTipo.ItemIndex of
    0 : ObjRecebimento.RecTipo := 'TODOS';
    1 : ObjRecebimento.RecTipo := 'DP';
    2 : ObjRecebimento.RecTipo := 'CR';
    3 : ObjRecebimento.RecTipo := 'JR';
  end;

  case cbbOrigem.ItemIndex of
    0 : ObjRecebimento.RecOrigem := 'TODOS';
    1 : ObjRecebimento.RecOrigem := 'MANUAL';
    2 : ObjRecebimento.RecOrigem := 'BD.REC';
    3 : ObjRecebimento.RecOrigem := 'CHQ.REC';
  end;

  ObjRecebimento.RecIdOrigem       := StrToIntDef(edtOrigemNumero.Text, 0);
  ObjRecebimento.RecDtEmissaoIni   := edtEmissaoInicial.Date;
  ObjRecebimento.RecDtEmissaoFinal := edtEmissaoFinal.Date;
  ObjRecebimento.RecDtVenctoIni    := edtVenctoInicial.Date;
  ObjRecebimento.RecDtVenctoFinal  := edtVenctoFinal.Date;
end;

procedure TFrmFtrRecebimento.SalvarConfigFiltro;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfFtr')) then
    CreateDir(caminhoPasta+ '\ConfFtr');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfFtr\FtrRecebimento.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteString('CONF', 'CODIGO', edtId.Text);
    Ini.WriteString('CONF', 'DOCUMENTO', edtDocumento.Text);
    Ini.WriteInteger('CONF', 'TIPO', cbbTipo.ItemIndex);
    Ini.WriteInteger('CONF', 'ORIGEM', cbbOrigem.ItemIndex);
    Ini.WriteString('CONF', 'ORIGEM_NUMERO', edtOrigemNumero.Text);
    Ini.WriteString('CONF', 'CLIENTE_ID', edtCodCliente.Text);
    Ini.WriteString('CONF', 'CLIENTE_NOME', edtCli_Nome_RazaoSocial.Text);
    Ini.WriteDate('CONF', 'EMISSAO_INICIAL', edtEmissaoInicial.Date);
    Ini.WriteDate('CONF', 'EMISSAO_FINAL', edtEmissaoFinal.Date);
    Ini.WriteDate('CONF', 'VENCIMENTO_INICIAL', edtVenctoInicial.Date);
    Ini.WriteDate('CONF', 'VENCIMENTO_FINAL', edtVenctoFinal.Date);
  finally
    Ini.Free;
  end;
end;

procedure TFrmFtrRecebimento.CarregarConfigFiltro;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfFtr\FtrRecebimento.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex          := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    edtId.Text                   := Ini.ReadString('CONF', 'CODIGO', edtId.Text);
    edtDocumento.Text            := Ini.ReadString('CONF', 'DOCUMENTO', edtDocumento.Text);
    cbbTipo.ItemIndex            := ini.ReadInteger('CONF', 'TIPO', cbbTipo.ItemIndex);
    cbbOrigem.ItemIndex          := ini.ReadInteger('CONF', 'ORIGEM', cbbOrigem.ItemIndex);
    edtOrigemNumero.Text         := Ini.ReadString('CONF', 'ORIGEM_NUMERO', edtOrigemNumero.Text);
    edtCodCliente.Text           := Ini.ReadString('CONF', 'CLIENTE_ID', edtCodCliente.Text);
    edtCli_Nome_RazaoSocial.Text := Ini.ReadString('CONF', 'CLIENTE_NOME', edtCli_Nome_RazaoSocial.Text);
    edtEmissaoInicial.Date       := Ini.ReadDate('CONF', 'EMISSAO_INICIAL', edtEmissaoInicial.Date);
    edtEmissaoFinal.Date         := Ini.ReadDate('CONF', 'EMISSAO_FINAL', edtEmissaoFinal.Date);
    edtVenctoInicial.Date        := Ini.ReadDate('CONF', 'VENCIMENTO_INICIAL', edtVenctoInicial.Date);
    edtVenctoFinal.Date          := Ini.ReadDate('CONF', 'VENCIMENTO_FINAL', edtVenctoFinal.Date);
  finally
    ini.Free;
  end;
end;

end.
