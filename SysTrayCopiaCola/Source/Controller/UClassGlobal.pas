unit UClassGlobal;

interface

uses
  System.SysUtils, System.IniFiles, Vcl.Forms, ShellApi, System.Zip,
  Winapi.Windows, Registry;

type

  TGlobal = Class
  Protected
    FPastaOrigem    : string;
    FPastaDestino   : string;
    FIniWindows     : Boolean;

  Published
    property TPastaOrigem      :  string   read FPastaOrigem    write FPastaOrigem;
    property TPastaDestino     :  string   read FPastaDestino   write FPastaDestino;
    property TIniWindows       :  Boolean  read FIniWindows     write FIniWindows;

    class var FInstance: TGlobal;
    class function GetInstance: TGlobal;

    procedure LerIni();
    procedure GravarIni(pPastaOrigem, pPastaDestino: string; pIniWindows: Boolean);
    procedure GravarRegistroWindows(pRaiz: HKEY; pChave, pValor, pEndereco: string; pIncluir: Boolean);
    function ShellExecuteAndWait(Operation, FileName, Parameter, Directory: String; Show: Word; bWait: Boolean): Longint;

  End;

implementation

procedure TGlobal.LerIni();
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Config.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     TPastaOrigem     := vINI.ReadString('PASTA', 'Origem', TPastaOrigem);
     TPastaDestino       := vINI.ReadString('PASTA', 'Destino', TPastaDestino);
     TIniWindows   := vINI.ReadBool('PASTA', 'Iniciar Windows', TIniWindows);
  finally
     vINI.Free ;
  end ;
end;

class function TGlobal.GetInstance: TGlobal;
begin
  if not Assigned(FInstance) then
    Finstance := TGlobal.Create;
  Result := Finstance;
end;

procedure TGlobal.GravarIni(pPastaOrigem, pPastaDestino: string; pIniWindows: Boolean);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Config.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteString('PASTA', 'Origem', pPastaOrigem);
     vINI.WriteString('PASTA', 'Destino', pPastaDestino);
     vINI.WriteBool('PASTA', 'Iniciar Windows', pIniWindows);
     //Gravo se vai iniciar junto com o windows
     try
       GravarRegistroWindows(HKEY_LOCAL_MACHINE,
                             'Software\Microsoft\Windows\CurrentVersion\Run',
                             'BackupMinasNFe', ExtractFilePath(Application.ExeName) + 'SysTray.exe',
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

