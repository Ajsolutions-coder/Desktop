unit UComandos;

interface
uses UParametro, Forms, DateUtils, SysUtils, StrUtils, IdICMPClient, TLHelp32, Winapi.Windows, Math;

  function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
  function getDate(): TDate;
  function getNow(): TDateTime;
  function PingIp(Host: String): Boolean;

  function KillTask(sFile: string): Boolean;
  procedure TrimAppMemorySize;
  function SoNumero(fField : String): String;
  function LimparEspacoPonto(fField : String): String;
  function RemoveMascara(texto: string): string;
  function getGUID: String;
  function Arredondar(Value: Extended; Decimals: Integer): Extended;

implementation

function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
begin
  if (Condicao) then
    Result := RetornaTrue
  else
    Result := RetornaFalse;
end;

function getDate(): TDate;
begin
  Result := Date();
   // Teste Diego 19/05/2022
//  Query := TFDQuery.Create(nil);
//  DMBase.fdwcrsrBase.ScreenCursor := gcrNone;
//  try
//
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMBase.fdtrnsBase;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add('select current_date from rdb$database ');
//    Query.Open;
//    Result := Query.FieldByName('current_date').AsDateTime;
//    Query.Close;
//  finally
//    DMBase.fdwcrsrBase.ScreenCursor := gcrSQLWait;
//    FreeAndNil(Query);
//  end;
end;

function getNow(): TDateTime;
begin
   Result := Now();
   // Teste Diego 19/05/2022
//  Query := TFDQuery.Create(nil);
//  try
//    DMBase.fdwcrsrBase.ScreenCursor := gcrNone;
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMBase.fdtrnsBase;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add('select current_timestamp from rdb$database ');
//    Query.Open;
//    Result := Query.FieldByName('current_timestamp').AsDateTime;
//    Query.Close;
//    DMBase.fdwcrsrBase.ScreenCursor := gcrSQLWait;
//  finally
//    FreeAndNil(Query);
//  end;
end;

function PingIp(Host: String): Boolean;
var
  ICMP: TIdICMPClient;
begin
  try
    ICMP := TIdICMPClient.Create(nil);
    with ICMP do
    begin
      PacketSize := 32;
      Host := Host;
      ReceiveTimeout := 500;
      Ping;
    end;
    Result := (ICMP.ReplyStatus.BytesReceived > 0);
  finally
    ICMP.Free;
  end
end;

function KillTask(sFile: string): Boolean;
var
  verSystem: TOSVersionInfo;
  hdlSnap, hdlProcess: THandle;
  bPath, bLoop: Bool;
  peEntry: TProcessEntry32;
  arrPid: Array [0 .. 1023] of dword;
  iC: dword;
  k, iCount: Integer;
  arrModul: Array [0 .. 299] of char;
  hdlModul: HMODULE;
begin
  Result := False;
  TrimAppMemorySize;
  TerminateProcess(OpenProcess(PROCESS_TERMINATE, False, GetCurrentProcessID), 0);

  Result := True;
end;

procedure TrimAppMemorySize;
var
  MainHandle: THandle;
begin
  try
    MainHandle := OpenProcess(PROCESS_ALL_ACCESS, False, GetCurrentProcessID);
    SetProcessWorkingSetSize(MainHandle, $FFFFFFFF, $FFFFFFFF);
    CloseHandle(MainHandle);
  except
  end;
  Application.ProcessMessages;
end;

function SoNumero(fField : String): String;
var
  I : Byte;
begin
   Result := '';
   for I := 1 To Length(fField) do
       if fField [I] In ['0'..'9'] Then
            Result := Result + fField [I];
end;

function LimparEspacoPonto(fField : String): String;
var
  I : Byte;
begin
   Result := '';
   fField := trim(FField);
   for I := 1 To Length(fField) do
       if (fField [I] <> ' ') and (fField [I] <> '.') Then
            Result := Result + fField [I];
end;

function RemoveMascara(texto: string): string;
{ Função que serve para nao aceitar caracteres especiais tipo .-(),;/ }
const
  Remove = '.-(),;\/& ';
var
  x: Integer;
begin
  Result := '';
  for x := 1 to length(texto) do
    if POS(texto[x], Remove) <> 0 then

    else
      Result := Result + texto[x];
end;

function getGUID: String;
var
  vID: String;
begin
  vID := ReplaceStr(TGUID.NewGuid.ToString(), '{', '');
  vID := ReplaceStr(vID, '}', '');
  Result := vID;
end;

function Arredondar(Value: Extended; Decimals: Integer): Extended;
var
  Factor, Fraction: Extended;
begin
  Factor := IntPower(10, Decimals);
  { A conversão para string e depois para float evita erros de arredondamentos indesejáveis. }
  Value := StrToFloat(FloatToStr(Value * Factor));
  Result := Int(Value);
  Fraction := Frac(Value);
  if Fraction >= 0.5 then
    Result := Result + 1
  else if Fraction <= -0.5 then
    Result := Result - 1;
  Result := Result / Factor;
end;


end.
