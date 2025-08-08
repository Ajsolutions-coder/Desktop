unit UClassGlobal;

interface

uses
  System.SysUtils, System.IniFiles, Vcl.Forms, ShellApi, System.Zip,
  Winapi.Windows, Registry;

type

  TGlobal = Class
  Protected
    FUserName       : string;
    FPassword       : string;
    FDatabase       : string;
    FBackup         : string;
    FUltimoBackup   : string;
    FIniWindows     : Boolean;

    FAgendaTipo     : String;
    FAgendaHora     : TTime;
    FAgendaSemana   : Integer;

  Published
    property TUserName         :  string   read FUserName       write FUserName;
    property TPassword         :  string   read FPassword       write FPassword;
    property TDatabase         :  string   read FDatabase       write FDatabase;
    property TBackup           :  string   read FBackup         write FBackup;
    property TUltimoBackup     :  string   read FUltimoBackup   write FUltimoBackup;
    property TIniWindows       :  Boolean  read FIniWindows     write FIniWindows;

    property TAgendaTipo       :  string  read FAgendaTipo     write FAgendaTipo;
    property TAgendaHora       :  TTime   read FAgendaHora     write FAgendaHora;
    property TAgendaSemana     :  Integer read FAgendaSemana   write FAgendaSemana;

    class var FInstance: TGlobal;
    class function GetInstance: TGlobal;

    procedure LerIni();
    procedure GravarIni(pUserName, pPassword, pDatabase, pBackup: string; pIniWindows: Boolean);
    procedure GravarUltimoBackup(pUltimoBackup: string);
    procedure GravarAgendamento(pTipo, pHora: string; pSemana: Integer);
    procedure GravarRegistroWindows(pRaiz: HKEY; pChave, pValor, pEndereco: string; pIncluir: Boolean);
    function ShellExecuteAndWait(Operation, FileName, Parameter, Directory: String; Show: Word; bWait: Boolean): Longint;
    function RetornaDiaSemana(pData: TDate): integer;
    function RetornaDiaSemanaExtenso(pData: TDate): string;

  End;

implementation

procedure TGlobal.LerIni();
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Backup.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     TUserName     := vINI.ReadString('BACKUP', 'UserName', 'SYSDBA');
     TPassword     := vINI.ReadString('BACKUP', 'Password', 'masterkey');
     TDatabase     := vINI.ReadString('BACKUP', 'Database', TDatabase);
     TBackup       := vINI.ReadString('BACKUP', 'Backup', TBackup);
     TUltimoBackup := vINI.ReadString('BACKUP', 'Ultimo Backup', TUltimoBackup);
     TIniWindows   := vINI.ReadBool('BACKUP', 'Iniciar Windows', TIniWindows);

     TAgendaTipo   := vINI.ReadString('AGENDAMENTO', 'Tipo', TAgendaTipo);
     TAgendaHora   := vINI.ReadTime('AGENDAMENTO', 'Hora', TAgendaHora);
     TAgendaSemana := vINI.ReadInteger('AGENDAMENTO', 'Semana', TAgendaSemana);
  finally
     vINI.Free ;
  end ;
end;

function TGlobal.RetornaDiaSemana(pData: TDate): integer;
begin
  Result := DayOfWeek(pData);
end;

function TGlobal.RetornaDiaSemanaExtenso(pData: TDate): string;
const
  vSemana : array[1..7] of string = ('DOMINGO',
                                     'SEGUNDA-FEIRA',
                                     'TERCA-FEIRA',
                                     'QUARTA-FEIRA',
                                     'QUINTA-FEIRA',
                                     'SEXTA-FEIRA',
                                     'SABADO');
var
  vDiaSemana: string;
begin
  Result := vSemana[DayOfWeek(pData)];
end;

class function TGlobal.GetInstance: TGlobal;
begin
  if not Assigned(FInstance) then
    Finstance := TGlobal.Create;
  Result := Finstance;
end;

procedure TGlobal.GravarIni(pUserName, pPassword, pDatabase, pBackup: string; pIniWindows: Boolean);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Backup.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteString('BACKUP', 'UserName', pUserName);
     vINI.WriteString('BACKUP', 'Password', pPassword);
     vINI.WriteString('BACKUP', 'Database', pDatabase);
     vINI.WriteString('BACKUP', 'Backup', pBackup);
     vINI.WriteBool('BACKUP', 'Iniciar Windows', pIniWindows);
     //Gravo se vai iniciar junto com o windows
     try
       GravarRegistroWindows(HKEY_LOCAL_MACHINE,
                             'Software\Microsoft\Windows\CurrentVersion\Run',
                             'BackupMinasNFe', ExtractFilePath(Application.ExeName) + 'Backup.exe',
                             pIniWindows);

     except
       raise Exception.Create('Erro ao gravar o registro no windows.');
     end;
  finally
     vINI.Free ;
  end ;
end;

procedure TGlobal.GravarRegistroWindows(pRaiz: HKEY; pChave, pValor, pEndereco: string; pIncluir: Boolean);
var
  Registro: TRegistry;
begin
  Registro := TRegistry.Create(KEY_WRITE); // Chama o construtor do objeto
  Registro.RootKey := pRaiz; //Define a chave raiz
  Registro.OpenKey(pChave, True); //Cria a chave
  if (pIncluir) then
    Registro.WriteString(pValor, '"' + pEndereco + '"') //Grava o endereço da sua aplicação no Registro
  else
    Registro.DeleteValue(pValor);
  Registro.CloseKey; // Fecha a chave e o objeto
  Registro.Free;
end;

procedure TGlobal.GravarUltimoBackup(pUltimoBackup: string);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Backup.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteString('BACKUP', 'Ultimo Backup', pUltimoBackup);
  finally
     vINI.Free ;
  end ;
end;

procedure TGlobal.GravarAgendamento(pTipo, pHora: string; pSemana: Integer);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Backup.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteString('AGENDAMENTO', 'Tipo', pTipo);
     vINI.WriteString('AGENDAMENTO', 'Hora', pHora);
     vINI.WriteInteger('AGENDAMENTO', 'Semana', pSemana);
  finally
     vINI.Free ;
  end ;
end;


function TGlobal.ShellExecuteAndWait(Operation, FileName, Parameter, Directory: String; Show: Word; bWait: Boolean): Longint;
var
  bOK: Boolean;
  Info: TShellExecuteInfo;
begin
  FillChar(Info, SizeOf(Info), Chr(0));
  Info.cbSize := SizeOf(Info);
  Info.fMask := SEE_MASK_NOCLOSEPROCESS;
  Info.lpVerb := PChar(Operation);
  Info.lpFile := PChar(FileName);
  Info.lpParameters := PChar(Parameter);
  Info.lpDirectory := PChar(Directory);
  Info.nShow := Show;
  bOK := Boolean(ShellExecuteEx(@Info));
  if bOK then
  begin
    if bWait then
    begin
      while WaitForSingleObject(Info.hProcess, 100) = WAIT_TIMEOUT do
        Application.ProcessMessages;
        bOK := GetExitCodeProcess(Info.hProcess, DWORD(Result));
      end
    else
    Result := 0;
  end;
  if not bOK then
    Result := -1;
end;

end.

