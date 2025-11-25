unit UFtrBorderoRecebimento;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, Vcl.Mask, JvToolEdit,
  cxTextEdit, JvCombobox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, JvExMask, JvExStdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore,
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
  dxSkinXmas2008Blue, system.IniFiles;

type
  TFrmFtrBorderoRecebimento = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    pnl3: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodBordero: TGroupBox;
    edtBordero: TcxTextEdit;
    grpCliente: TGroupBox;
    edtCodCliente: TJvComboEdit;
    edtCli_Nome_RazaoSocial: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpDocumento: TGroupBox;
    edtDocumentoRec: TcxTextEdit;
    grpNumeroCheque: TGroupBox;
    edtNumeroCheque: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
    procedure SalvarConfigFiltro();
    procedure CarregarConfigFiltro();
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoRecebimento: TFrmFtrBorderoRecebimento;
  vBordero, vCliente, vDocumentoRec, vNumeroCheque, vStatus: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassBorderoRecebimento, UClassGlobal, UDMCliente, UClassCliente,
  UntPesquisar;

procedure TFrmFtrBorderoRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  Self.Close;
end;

procedure TFrmFtrBorderoRecebimento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    SalvarConfigFiltro();
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoRecebimento.FiltrarQueryBorderoRecebimento(vBordero, vCliente, vDocumentoRec, vNumeroCheque, vStatus, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoRecebimento.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCli_Nome_RazaoSocial.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString;
      edtCli_Nome_RazaoSocial.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrBorderoRecebimento.CarregarDadosCliente;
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

procedure TFrmFtrBorderoRecebimento.edtCodClienteButtonClick(Sender: TObject);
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

procedure TFrmFtrBorderoRecebimento.edtCodClienteExit(Sender: TObject);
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

procedure TFrmFtrBorderoRecebimento.edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
//  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
//    edtCodClienteButtonClick(self);
end;

procedure TFrmFtrBorderoRecebimento.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrBorderoRecebimento.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
//  vBordero      := EmptyStr;
//  vCliente      := EmptyStr;
//  vDocumentoRec := EmptyStr;
//  vNumeroCheque := EmptyStr;
//  vStatus       := EmptyStr;
//
//  vDataInicial  := 0;
//  vDataFinal    := 0;

  CarregarConfigFiltro();

  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
end;

procedure TFrmFtrBorderoRecebimento.PreencherFiltros;
begin
  vBordero := edtBordero.Text;
  if (edtCodCliente.Text <> EmptyStr) then
    vCliente := edtCodCliente.Text
  else
    vCliente := EmptyStr;

  vDocumentoRec := edtDocumentoRec.Text;
  vNumeroCheque := edtNumeroCheque.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
end;

procedure TFrmFtrBorderoRecebimento.SalvarConfigFiltro;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfFtr')) then
    CreateDir(caminhoPasta+ '\ConfFtr');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfFtr\FtrBorderoRecebimento.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteString('CONF', 'BORDERO', edtBordero.Text);
    Ini.WriteString('CONF', 'DOCUMENTO', edtDocumentoRec.Text);
    Ini.WriteString('CONF', 'NUMERO_CHEQUE', edtNumeroCheque.Text);
    Ini.WriteString('CONF', 'CLIENTE_ID', edtCodCliente.Text);
    Ini.WriteString('CONF', 'CLIENTE_NOME', edtCli_Nome_RazaoSocial.Text);
    Ini.WriteDate('CONF', 'EMISSAO_INICIAL', edtEmissaoInicial.Date);
    Ini.WriteDate('CONF', 'EMISSAO_FINAL', edtEmissaoFinal.Date);
  finally
    Ini.Free;
  end;
end;

procedure TFrmFtrBorderoRecebimento.CarregarConfigFiltro;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfFtr\FtrBorderoRecebimento.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex          := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    edtBordero.Text              := Ini.ReadString('CONF', 'BORDERO', edtBordero.Text);
    edtDocumentoRec.Text         := Ini.ReadString('CONF', 'DOCUMENTO', edtDocumentoRec.Text);
    edtNumeroCheque.Text         := Ini.ReadString('CONF', 'NUMERO_CHEQUE', edtNumeroCheque.Text);
    edtCodCliente.Text           := Ini.ReadString('CONF', 'CLIENTE_ID', edtCodCliente.Text);
    edtCli_Nome_RazaoSocial.Text := Ini.ReadString('CONF', 'CLIENTE_NOME', edtCli_Nome_RazaoSocial.Text);
    edtEmissaoInicial.Date       := Ini.ReadDate('CONF', 'EMISSAO_INICIAL', edtEmissaoInicial.Date);
    edtEmissaoFinal.Date         := Ini.ReadDate('CONF', 'EMISSAO_FINAL', edtEmissaoFinal.Date);
  finally
    ini.Free;
  end;
end;

end.
