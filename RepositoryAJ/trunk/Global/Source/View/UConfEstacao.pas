unit UConfEstacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, IniFiles,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvDBControls, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmConfEstacao = class(TForm)
    pnlPrincipal: TPanel;
    grp1: TGroupBox;
    dlgOpen: TOpenDialog;
    Label28: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    pnlControles: TPanel;
    btnFechar: TBitBtn;
    btnConfirmar: TBitBtn;
    edtServidor: TcxTextEdit;
    edtBancoDados: TJvComboEdit;
    edtDll: TJvComboEdit;
    btnTestar: TBitBtn;
    edtPorta: TcxTextEdit;
    Label3: TLabel;
    procedure edtBancoDadosButtonClick(Sender: TObject);
    procedure edtDllButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnTestarClick(Sender: TObject);
    procedure edtBancoDadosChange(Sender: TObject);
    procedure edtServidorPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmConfEstacao: TFrmConfEstacao;

implementation

{$R *.dfm}

uses UClassGlobal, UDMBase, UFrmSplashAbertura;

procedure TFrmConfEstacao.btnConfirmarClick(Sender: TObject);
var
  ArquivoINI: TIniFile;
  caminhoINI, mensagem: String;
begin
  try
    if (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
    ArquivoINI := TIniFile.Create(caminhoINI);
    try
      ArquivoINI.WriteString('BASE', 'SRV', edtServidor.Text);
      ArquivoINI.WriteString('BASE', 'BNC', edtBancoDados.Text);
      ArquivoINI.WriteString('BASE', 'LIB', edtDll.Text);
      ArquivoINI.WriteString('BASE', 'PORTA', edtPorta.Text);
    finally
      ArquivoINI.Free;
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmConfEstacao.btnFecharClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmConfEstacao.btnTestarClick(Sender: TObject);
begin
  try
    DmBase.fdconBase.Params.Values['Database'] := Trim(edtBancoDados.Text);
    //DmBase.fdconBase.Params.Values['Server'] := Trim(edtServidor.Text);
    DmBase.fdconBase.Params.Values['Server'] := Trim(edtServidor.Text) + '/' + Trim(edtPorta.Text);
    DmBase.fdlnkBase.VendorLib := Trim(edtDll.Text);
    try
      DmBase.fdconBase.Connected := false;
      DmBase.fdconBase.Connected := true;
    except
      on E:Exception do
      begin
        MessageDlg('NÃO FOI POSSÍVEL ESTABELECER UMA CONEXÃO COM O BANCO DE DADOS.'
        + #13#10#13#10 + 'POR FAVOR, VERIFIQUE: ' + #13#10#13#10 +
        '     - CONEXÕES DE REDE: CABOS NÃO CONECTADOS, ROTEADORES DESLIGADOS, PLACAS DE REDE, SINAL WI-FI.'
        + #13#13#10 + '     - SERVIDOR: VERIFIQUE SE O MESMO ENCONTRA-SE CONECTADO E OPERANTE.'
        + #13#13#10 +
        '     - FIREWALL: CERTIFIQUE-SE DE QUE O FIREWALL ESTEJA CONFIGURADO CORRETAMENTE.'
        + #13#13#10 +
        '     - ANTI-VIRUS: CERTIFIQUE-SE QUE SEU ANTI-VIRUS NÃO ESTEJA BARRANDO CONEXÕES EXTERNAS.'
        + #13#13#10 +
        '     - SOFTWARES DE TERCEIROS: CERTIFIQUE-SE DE QUE NÃO HÁ NENHUM SOFTWARE DE TERCEIROS INTERFERINDO NAS CONEXÕES DE REDE.'
        + #13#10#13#10 +
        'CASO APÓS A VERIFICAÇÃO DOS REFERIDOS ITENS O PROBLEMA PERSISTA, ENTRE EM CONTATO COM O SUPORTE TÉCNICO.',
         mtError, [mbOK], 0);

        MessageDlg('Erro ao conectar no banco de dados.' + e.message, mtError, [mbOK], 0);
      end;
    end;
  finally
    if (DMBase.fdconBase.Connected) then
    begin
      MessageDlg('Conectado com Sucesso.', mtInformation, [mbOK], 0);
      btnConfirmar.Enabled := True;
    end;
    DmBase.fdconBase.Connected := false;
  end;
end;

procedure TFrmConfEstacao.edtBancoDadosButtonClick(Sender: TObject);
begin
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione o Arquivo do Banco de Dados';
  dlgOpen.DefaultExt := '*.fdb';
  dlgOpen.Filter := 'Arquivos (*.fdb)|*.fdb|';
  if dlgOpen.Execute then
  begin
   edtBancoDados.Text := dlgOpen.FileName;
  end;
end;

procedure TFrmConfEstacao.edtBancoDadosChange(Sender: TObject);
begin
  btnConfirmar.Enabled := False;
end;

procedure TFrmConfEstacao.edtDllButtonClick(Sender: TObject);
begin
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione a dll do banco de dados';
  dlgOpen.DefaultExt := '*.dll';
  dlgOpen.Filter := 'Arquivos (*.dll)|*.dll|';
  if dlgOpen.Execute then
  begin
   edtDll.Text := dlgOpen.FileName;
  end;
end;

procedure TFrmConfEstacao.edtServidorPropertiesChange(Sender: TObject);
begin
  btnConfirmar.Enabled := False;
end;

procedure TFrmConfEstacao.FormShow(Sender: TObject);
var
  ArquivoINI: TIniFile;
  caminhoINI: String;
begin
  try
    if (FrmSplashAbertura.active) then
    begin
      FrmSplashAbertura.Hide;
      FrmSplashAbertura.Close;
      FrmSplashAbertura.Release;
    end;
  except

  end;

  btnConfirmar.Enabled := False;
  caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  if FileExists(caminhoINI) then
  begin
    ArquivoINI := TIniFile.Create(caminhoINI);
    try
      edtServidor.Text := ArquivoINI.ReadString('BASE', 'SRV', '');
      edtBancoDados.Text := ArquivoINI.ReadString('BASE', 'BNC', '');
      edtDll.Text := ArquivoINI.ReadString('BASE', 'LIB', '');
      edtPorta.Text := ArquivoINI.ReadString('BASE', 'PORTA', '');
    finally
      ArquivoINI.Free;
    end;
  end;
end;

function TFrmConfEstacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SERVIDOR', edtServidor.Text)) then
  begin
    edtServidor.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ARQUIVO BANCO DE DADOS', edtBancoDados.Text)) then
  begin
    edtBancoDados.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DLL', edtDll.Text)) then
  begin
    edtDll.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PORTA', edtPorta.Text)) then
  begin
    edtPorta.SetFocus;
    Result := False;
    Exit;
  end;
  if not(FileExists(edtDll.Text)) then
  begin
    mensagem := 'Dll do banco de dados informado não existe - VERIFIQUE';
    edtDll.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
