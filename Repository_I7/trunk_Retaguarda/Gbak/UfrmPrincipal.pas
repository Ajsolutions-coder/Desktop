unit UfrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Mask, JvExMask, JvToolEdit, shellapi, inifiles,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.AppEvnts, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase,
  IdFTP, System.StrUtils, System.Notification, Vcl.ComCtrls, JvExStdCtrls, JvCombobox;

type

  TValoresUnidade = record
    EspacoTotal, EspacoDisponivel, EspacoUsado: Double; //Gibabytes
  end;

  TfrmPrincipal = class(TForm)
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    TrayIcon: TTrayIcon;
    Timer: TTimer;
    ApplicationEvents: TApplicationEvents;
    IdFTP: TIdFTP;
    pgcBackup: TPageControl;
    tsExecucao: TTabSheet;
    tsConfig: TTabSheet;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    SpeedButton1: TSpeedButton;
    Label4: TLabel;
    Label2: TLabel;
    edtBase: TEdit;
    edtNomeArquivo: TEdit;
    edtCaminho: TJvDirectoryEdit;
    btnConfig: TBitBtn;
    mmo: TMemo;
    lblUltimoBackup: TLabel;
    Label6: TLabel;
    btnExecutar: TBitBtn;
    cbbTipo: TJvComboBox;
    Label3: TLabel;
    Label5: TLabel;
    edtCaminhoRede: TJvDirectoryEdit;
    Label7: TLabel;
    edtCliente: TEdit;
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure btnConfigClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TrayIconDblClick(Sender: TObject);
    procedure ApplicationEventsMinimize(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
    function ExecutarBackup : Boolean;
    procedure ConfiguraBackup;
    procedure CarregaConfiguracoes;
    function UploadFTP(Base : String) : Boolean;
    function TamanhoArquivo(Arquivo: string): Double;
    function ObterTamanhoVolume(const Diretorio : AnsiString) : TValoresUnidade;
    procedure CopiaArquivo(pOrigem, pDestino : string);

  public
    { Public declarations }
  end;

var
  frmPrincipal: TfrmPrincipal;
  {Configurações Cliente}
  CaminhoINI, Servidor, ArquivoBackup, TipoBackup : string;
  Tamanho_Ultimo : Double;
  {Modo de Operação}
  BackupAutomatico, Intervalo, EnviarFTP : string;
  {Configurações FTP}
  EnderecoFPT, Porta, Usuario, Senha, DiretorioFTP : string;

implementation

{$R *.dfm}

uses UClassDosCommand;

procedure TfrmPrincipal.btnExecutarClick(Sender: TObject);
begin
  CarregaConfiguracoes;

  if (ObterTamanhoVolume(CaminhoINI).EspacoDisponivel > StrToFloat((FloattostrF(Tamanho_Ultimo / 1073741824, fffixed, 8, 2)))) then
  begin
    if (ExecutarBackup) and (EnviarFTP = 'S') then
      UploadFTP(ArquivoBackup);
  end
  else
    MessageDlg('NÃO HÁ ESPAÇO DISPONÍVEL NA UNIDADE DE DESTINO PARA ARMAZENAR O BACKUP!' + #13#10,  mtError, [mbOK], 0);
end;

procedure TfrmPrincipal.ApplicationEventsMinimize(Sender: TObject);
begin
  Self.Hide();
  Self.WindowState := wsMinimized;
  TrayIcon.Visible := True;
  TrayIcon.Animate := True;
  TrayIcon.ShowBalloonHint;
end;

procedure TfrmPrincipal.btnConfigClick(Sender: TObject);
begin
  if MessageDlg('CONFIRMA ALTERAÇÕES?',  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    ConfiguraBackup;
end;

procedure TfrmPrincipal.CarregaConfiguracoes;
var
  ArquivoINI: TIniFile;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.ini';
  if not(FileExists(caminhoINI)) then
  begin
    ArquivoINI := TIniFile.Create(caminhoINI);
    try
      {Configurações da base de dados}
      ArquivoINI.WriteString('BASE', 'SRV', 'localhost');
      ArquivoINI.WriteString('BASE', 'BNC', edtBase.Text);
      ArquivoINI.WriteString('BASE', 'ULTIMO_BAKCUP', FormatDateTime('dd/mm/yy hh:mm:ss', Now));
      ArquivoINI.WriteString('BASE', 'TIPO', 'LOCAL');
      ArquivoINI.WriteString('BASE', 'CAMINHO_BACKUP', edtCaminho.Text + '\');
      ArquivoINI.WriteString('BASE', 'CAMINHO_REDE', edtCaminhoRede.Text + '\');
      ArquivoINI.WriteString('BASE', 'NOME_CLIENTE', edtCliente.Text);
      ArquivoINI.WriteString('BASE', 'TAMANHO', EmptyStr);
      {Modo de Operação}
      ArquivoINI.WriteString('OPERACAO', 'BACKUP_AUTOMATICO', 'N');
      ArquivoINI.WriteString('OPERACAO', 'INTERVALO', '7200000');
      ArquivoINI.WriteString('OPERACAO', 'UPLOAD_FTP', 'N');
      {Configurações FTP}
      ArquivoINI.WriteString('FTP', 'SERVIDOR', EmptyStr);
      ArquivoINI.WriteString('FTP', 'PORTA', '21');
      ArquivoINI.WriteString('FTP', 'USUARIO', EmptyStr);
      ArquivoINI.WriteString('FTP', 'SENHA', EmptyStr);
      ArquivoINI.WriteString('FTP', 'DIRETORIO', '/');

    finally
      ArquivoINI.Free;
    end;
  end;
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      servidor        := ArquivoINI.ReadString('BASE', 'SRV', servidor);
      edtBase.Text    := ArquivoINI.ReadString('BASE', 'BNC', edtBase.Text);
      lblUltimoBackup.Caption := ArquivoINI.ReadString('BASE', 'ULTIMO_BAKCUP', lblUltimoBackup.Caption);

      TipoBackup      := ArquivoINI.ReadString('BASE', 'TIPO', TipoBackup);
      if TipoBackup = 'LOCAL' then
        cbbTipo.ItemIndex := 0
      else
        cbbTipo.ItemIndex := 1;

      edtCaminho.Text     := ArquivoINI.ReadString('BASE', 'CAMINHO_BACKUP', edtCaminho.Text);
      edtCaminhoRede.Text := ArquivoINI.ReadString('BASE', 'CAMINHO_REDE', edtCaminhoRede.Text);
      edtCliente.Text     := ArquivoINI.ReadString('BASE', 'NOME_CLIENTE', edtCliente.Text);
      Tamanho_Ultimo      := ArquivoINI.ReadFloat('BASE', 'TAMANHO', Tamanho_Ultimo);
      {Modo Operação}
      BackupAutomatico := ArquivoINI.ReadString('OPERACAO', 'BACKUP_AUTOMATICO', BackupAutomatico);
      Intervalo        := ArquivoINI.ReadString('OPERACAO', 'INTERVALO', Intervalo);
      EnviarFTP        := ArquivoINI.ReadString('OPERACAO', 'UPLOAD_FTP', EnviarFTP);
      {Configurações FTP}
      EnderecoFPT  := ArquivoINI.ReadString('FTP', 'SERVIDOR', EnderecoFPT);
      Porta        := ArquivoINI.ReadString('FTP', 'PORTA', Porta);
      Usuario      := ArquivoINI.ReadString('FTP', 'USUARIO', Usuario);
      Senha        := ArquivoINI.ReadString('FTP', 'SENHA', Senha);
      DiretorioFTP := ArquivoINI.ReadString('FTP', 'DIRETORIO', DiretorioFTP);

      {Atribuir backup automatico}
      if (BackupAutomatico = 'S') then
      begin
        Timer.Interval := StrToInt(Intervalo);
        Timer.Enabled := True;
      end
      else
        Timer.Enabled := False;

    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
      MessageDlg(pchar('Erro ao carregar parâmetros.' + e.message), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmPrincipal.ConfiguraBackup;
var
  F: TextFile;
  ArquivoINI : TIniFile;
begin
//  DeleteFile(ExtractFilePath(Application.ExeName + 'Backup.bat'));
//  AssignFile(f, 'Backup.bat');
//  Rewrite(f); //abre o arquivo para escrita
//  Writeln(f, 'gbak -b -user SYSDBA -password masterkey ' + edtBase.Text + ' ' + edtCaminho.Text + '\BAKCUP_DADOS.FBK');
//  Closefile(f);

  caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.ini';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    ArquivoINI.WriteString('BASE', 'BNC', edtBase.Text);

    if cbbTipo.ItemIndex = 0 then
      ArquivoINI.WriteString('BASE', 'TIPO', 'LOCAL')
    else
      ArquivoINI.WriteString('BASE', 'TIPO', 'REDE');

    ArquivoINI.WriteString('BASE', 'CAMINHO_BACKUP', edtCaminho.Text + '\');
    ArquivoINI.WriteString('BASE', 'CAMINHO_REDE', edtCaminhoRede.Text + '\');
    ArquivoINI.WriteString('BASE', 'NOME_CLIENTE', edtCliente.Text);
  finally
    ArquivoINI.Free;
  end;

  ShowMessage('Backup configurado com sucesso! O sistema será finalizado e aplicará as alterações na próxima execução.');
  Application.Terminate;

//  mmo.Clear;
//  mmo.Lines.Add('   BACKUP CONFIGURADO COM SUCESSO! ')
end;

procedure TfrmPrincipal.CopiaArquivo(pOrigem, pDestino : string);
var
  OpStruc: TSHFileOpStruct;
  frombuf, tobuf: Array [0..128] of Char;
Begin
  fillChar( OpStruc, Sizeof(OpStruc), 0 );
  FillChar( frombuf, Sizeof(frombuf), 0 );
  FillChar( tobuf, Sizeof(tobuf), 0 );
  StrPCopy( frombuf, pOrigem );
  StrPCopy( tobuf, pDestino );
  with OpStruc do
  begin
    Wnd:= Handle;
    wFunc:= FO_COPY;
    pFrom:= @frombuf;
    pTo:=@tobuf;
    fFlags:= FOF_NOCONFIRMATION or FOF_RENAMEONCOLLISION;
    fAnyOperationsAborted:= False;
    hNameMappings:= Nil;
    lpszProgressTitle:= Nil;
  end;
  ShFileOperation( OpStruc );
end;

function TfrmPrincipal.ExecutarBackup : Boolean;
var
  c, A, gbak, backup, base, caminho : string;
  i : Integer;
  tamanho : Double;
  ArquivoINI : TIniFile;
  comando : TdosCommand;
begin
  Result := False;

  mmo.Clear;
  mmo.Lines.Add('   Aguarde - Realizando backup dos dados.');
  c := ExtractFileDir(Application.ExeName + 'Backup.exe');
  gbak := c + '\gbak.exe';
  //backup := c + '\Backup.bat';

  if not FileExists(gbak) then
  begin
    MessageDlg('ARQUIVO GBAK.EXE NÃO ENCONTRADO! ',  mtError, [mbOK], 0);
    mmo.Lines.Add('   Falha ao executar backup - Gbak.exe não encontrado!');
    Exit;
  end
  else
  begin
    //ShellExecute(handle, 'open', PChar(backup), '','',SW_SHOWNORMAL);
    //WinExec(PAnsiChar('command.com /c gbak -b -user SYSDBA -password masterkey C:\DADOS_CENTRAL\DADOS.FDB E:\DADOS\Central\BAKCUP_DADOS.FBK'),SW_SHOW);
    caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.ini';
    ArquivoINI := TIniFile.Create(caminhoINI);
    try
      base := ArquivoINI.ReadString('BASE', 'BNC', base);
      caminho := ArquivoINI.ReadString('BASE', 'CAMINHO_BACKUP', caminho);
      tamanho := ArquivoINI.ReadFloat('BASE', 'TAMANHO', tamanho);
      lblUltimoBackup.Caption := ArquivoINI.ReadString('BASE', 'ULTIMO_BAKCUP', lblUltimoBackup.Caption);

      ArquivoINI.WriteString('BASE', 'ULTIMO_BAKCUP', FormatDateTime('dd/mm/yy hh:mm:ss', Now));
    finally
      ArquivoINI.Free;
    end;

    comando := TdosCommand.create(nil);
    try
      //Atribuindo comando.
      ArquivoBackup := caminho + 'BACKUP_DADOS_' + Trim(edtCliente.Text) + '_' + FormatDateTime('ddmmyy_hhmmss', Now) + '.FBK';
      comando.commandline := 'gbak -b -user SYSDBA -password masterkey ' + base + ' ' + ArquivoBackup;
      //Informando que vou pegar o retorno da execução.
      comando.inputtooutput := True;
      try
        comando.execute;
      except
        Result := False;
        Exit;
      end;
      sleep(3000);
      Result := True;
    finally
      comando.free;
    end;

    i := 0; //Aguardo 5 minutos para que possa realizar o processo completo;
    while (i < 100) do
    begin
      mmo.Clear;
      mmo.Lines.Add('   ');
      mmo.Lines.Add('   Processo em: ' + IntToStr(i) + '%');
      Sleep(5000); //5000
      inc(i);
    end;

//    if (TamanhoArquivo(ArquivoBackup) < tamanho) then
//    begin
//      mmo.Lines.Add('   ');
//      mmo.Lines.Add('   Ainda trabalhando - Por favor aguarde!');
//      mmo.Lines.Add('   Falha ao executar Backup!');
//      mmo.Lines.Add('   ');
//    end
//    else
    if (TamanhoArquivo(ArquivoBackup) >= tamanho) then
    begin
      mmo.Lines.Add('   ');
      mmo.Lines.Add('   Aguarde o término do processo!');
      mmo.Lines.Add('   ');

      i := 0; //Mais 1 minuto para conferência
      while (i < 100) do
      begin
        mmo.Clear;
        mmo.Lines.Add('   ');
        mmo.Lines.Add('   Aguarde - Verificando: ' + IntToStr(i) + '%');
        Sleep(1000);
        inc(i);
      end;
    end;

    //Se for em rede copia para o destino na rede
    try
      if TipoBackup = 'REDE' then
      begin
        CopiaArquivo(ArquivoBackup, Trim(edtCaminhoRede.Text));
      end;
    except
      begin
        mmo.Lines.Add('   ');
        mmo.Lines.Add('   Backup não concluído por falha de rede! Entre em contato com o suporte técnico!');
        mmo.Lines.Add('   ');
      end;
      Exit;
    end;

    mmo.Lines.Add('   ');
    mmo.Lines.Add('   Backup concluído com sucesso!');
    mmo.Lines.Add('   ');
  end;

  caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.ini';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    ArquivoINI.WriteString('BASE', 'ULTIMO_BAKCUP', FormatDateTime('dd/mm/yy hh:mm:ss', Now));
    ArquivoINI.WriteFloat('BASE', 'TAMANHO', TamanhoArquivo(ArquivoBackup));
  finally
    ArquivoINI.Free;
  end;
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  pgcBackup.ActivePageIndex := 0;

  {Inicializando Variáveis}
  ArquivoBackup := EmptyStr;
  BackupAutomatico := EmptyStr;
  Intervalo := EmptyStr;
  EnviarFTP := EmptyStr;
  EnderecoFPT := EmptyStr;
  Porta := EmptyStr;
  Usuario := EmptyStr;
  Senha := EmptyStr;
  DiretorioFTP := EmptyStr;

  mmo.Clear;
  btnExecutar.SetFocus;
  CarregaConfiguracoes;
end;

function TfrmPrincipal.ObterTamanhoVolume(const Diretorio: AnsiString) : TValoresUnidade;
var
  vUnidade : Integer;
begin
//  mmo.clear;
//  mmo.Lines.Add('Tamanho Livre do disco: \' + FloattostrF(DiskFree(3) / 1073741824, fffixed, 8, 2) + ' GB.\');
//  mmo.Lines.Add('Tamanho Total do disco: \' + FloattostrF(DiskSize(3) / 1073741824, fffixed, 8, 2) + ' GB.\');
//  mmo.Lines.Add('Tamanho Ocupado do disco: \'+FloattostrF((DiskSize(3) - DiskFree(3)) / 1073741824, fffixed, 8, 2) + ' GB.\');
  try
    try
      case AnsiIndexStr(UpperCase(Copy(Diretorio, 0, 2)), ['C:', 'D:', 'E:', 'F:', 'G:', 'H:', 'I:']) of
        0 : vUnidade := 3;
        1 : vUnidade := 4;
        2 : vUnidade := 5;
        3 : vUnidade := 6;
        4 : vUnidade := 7;
        5 : vUnidade := 8;
        6 : vUnidade := 9;
      end;
    except
      RaiseLastOSError;
    end;
  finally
    //Retorna em Gigabyte
    Result.EspacoTotal := StrToFloat(FloattostrF(DiskSize(vUnidade) / 1073741824, fffixed, 8, 2));
    Result.EspacoDisponivel := StrToFloat(FloattostrF(DiskFree(vUnidade) / 1073741824, fffixed, 8, 2));
  end;
end;

procedure TfrmPrincipal.SpeedButton1Click(Sender: TObject);
begin
  OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
  if OpenDialog.Execute then
    edtBase.text := OpenDialog.FileName;
end;

procedure TfrmPrincipal.SpeedButton2Click(Sender: TObject);
begin
  OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
  if OpenDialog.Execute then
    edtCaminhoRede.text := OpenDialog.FileName;
end;

function TfrmPrincipal.TamanhoArquivo(Arquivo: string): Double;
var
  vValorByte, vValorMegaByte, vValorGibaByte : Double;
begin
  with TFileStream.Create(Arquivo, fmOpenRead or fmShareExclusive) do
  try
    vValorByte := (Size / 1024);
    vValorMegaByte := (vValorByte / 1024);
    vValorGibaByte := (vValorMegaByte / 1024);
    Result := vValorGibaByte;
  finally
   Free;
  end;
end;

procedure TfrmPrincipal.TimerTimer(Sender: TObject);
begin
  btnExecutarClick(nil);
end;

procedure TfrmPrincipal.TrayIconDblClick(Sender: TObject);
begin
  //TrayIcon.Visible := False;
  Show();
  WindowState := wsNormal;
  Application.BringToFront();
end;

function TfrmPrincipal.UploadFTP(Base : string) : Boolean;
begin
  with IdFTP do
  begin
    Sleep(900000);
    mmo.Lines.Add('   ');
    mmo.Lines.Add('   Aguarde... Realizando procedimentos internos...');
    mmo.Lines.Add('   ');
    Host := EnderecoFPT;
    Port := StrToInt(Porta);
    //ReadTimeout := 50000;
    Username := Usuario;
    Password := Senha;
    Connect;
    ChangeDir(DiretorioFTP);
    try
      Put(ArquivoBackup);
    except
      Result := False;
      ShowMessage('Erro ao realizar Upload.');
      Exit;
    end;
    Disconnect;
    ArquivoBackup := EmptyStr;
    Result := True;
    mmo.Lines.Add('   ');
    mmo.Lines.Add('   Concluído!');
    mmo.Lines.Add('   ');
  end;
end;

end.
