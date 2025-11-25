unit UFtrFornecedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit,
  Vcl.StdCtrls, JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, system.IniFiles,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue;

type
  TfrmFtrFornecedor = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoPessoa: TGroupBox;
    cbbTipoPessoa: TJvComboBox;
    grpCodigoFornecedor: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpIeRg: TGroupBox;
    edtIeRg: TcxTextEdit;
    pnl2: TPanel;
    grpCnpjCpf: TGroupBox;
    edtCnpjCpf: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure SalvarConfigFiltro();
    procedure CarregarConfigFiltro();

  public
    { Public declarations }
  end;

var
  frmFtrFornecedor: TfrmFtrFornecedor;
  vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade: string;

implementation

{$R *.dfm}

uses UClassCidade, UDMCidade, UClassFornecedor, UClassGlobal;

procedure TfrmFtrFornecedor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrFornecedor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    SalvarConfigFiltro();
    PreencherFiltros();
    UClassFornecedor.FiltrarQueryFornecedor(vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrFornecedor.FormShow(Sender: TObject);
begin
  inherited;
  CarregarConfigFiltro();
  cbbStatus.SetFocus;
  UClassCidade.AbrirQueryLista;
end;

procedure TfrmFtrFornecedor.PreencherFiltros;
begin
  vCodigo      := EmptyStr;
  vStatus      := EmptyStr;
  vTipoPessoa  := EmptyStr;
  vIeRg        := EmptyStr;
  vCnpjCpf     := EmptyStr;
  vCidade      := EmptyStr;

  vCodigo := edtCodigo.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipoPessoa.ItemIndex of
    0 : vTipoPessoa := EmptyStr;
    1 : vTipoPessoa := 'F';
    2 : vTipoPessoa := 'J';
  end;

  vIeRg    := edtIeRg.Text;
  vCnpjCpf := edtCnpjCpf.Text;

  if (cbbCidade.Text <> EmptyStr) then
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsString
  else
    vCidade := EmptyStr;
end;

procedure TfrmFtrFornecedor.SalvarConfigFiltro;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfFtr')) then
    CreateDir(caminhoPasta+ '\ConfFtr');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfFtr\FtrFornecedor.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteString('CONF', 'CODIGO', edtCodigo.Text);
    Ini.WriteInteger('CONF', 'TIPO', cbbTipoPessoa.ItemIndex);
    Ini.WriteString('CONF', 'IE_RG', edtIeRg.Text);
    Ini.WriteString('CONF', 'CNPJ_CPF', edtCnpjCpf.Text);
    Ini.WriteInteger('CONF', 'CIDADE', cbbCidade.ItemIndex);
  finally
    Ini.Free;
  end;
end;

procedure TfrmFtrFornecedor.CarregarConfigFiltro;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfFtr\FtrFornecedor.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex       := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    edtCodigo.Text            := Ini.ReadString('CONF', 'CODIGO', edtCodigo.Text);
    cbbTipoPessoa.ItemIndex   := ini.ReadInteger('CONF', 'TIPO', cbbTipoPessoa.ItemIndex);
    edtIeRg.Text              := Ini.ReadString('CONF', 'IE_RG', edtIeRg.Text);
    edtCnpjCpf.Text           := Ini.ReadString('CONF', 'CNPJ_CPF', edtCnpjCpf.Text);
    cbbCidade.ItemIndex       := Ini.ReadInteger('CONF', 'CIDADE', cbbCidade.ItemIndex);
  finally
    ini.Free;
  end;
end;

end.
