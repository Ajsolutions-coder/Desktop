unit UClassIni;

interface

  uses System.IniFiles, System.SysUtils, Vcl.Forms, Winapi.Windows, System.ZLib,
  Vcl.Dialogs, System.Classes;

Type
  TConfigIni = Class
  Protected
    FPUrl : string;
    FPWinRar : string;
    FPExe : string;

  Published
    property pUrl :string read FPUrl write FPUrl;
    property pWinRar :string read FPWinRar write FPWinRar;
    property pExe :string read FPExe write FPExe;
  End;

  procedure GravarIni(pUrl, pWinRar, pExe: string);
  function CarregarConfiguracao(): TConfigIni;
  function VerifiarVersaoSistema(Prog: string): Integer;

implementation

procedure GravarIni(pUrl, pWinRar, pExe: string);
Var ArqINI : String ;
    INI : TIniFile ;
begin
  ArqINI := (ExtractFilePath(Application.ExeName) + '\Atualizacao.ini');

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteString('CONFIG','URL', pUrl);
     INI.WriteString('CONFIG','WINRAR', pWinRar);
     INI.WriteString('CONFIG','EXE', pExe);
  finally
     INI.Free ;
  end ;
end;

function CarregarConfiguracao(): TConfigIni;
var
  ArqINI: TIniFile;
  vConfigura: TConfigIni;
begin
  vConfigura := TConfigIni.Create;
  try
    ArqINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + '\Atualizacao.ini');
    vConfigura.pUrl := ArqINI.ReadString('CONFIG','URL', vConfigura.pUrl);
    vConfigura.pWinrar := ArqINI.ReadString('CONFIG','WINRAR', vConfigura.pWinRar);
    vConfigura.pExe := ArqINI.ReadString('CONFIG','EXE', vConfigura.pExe);
  finally
    ArqINI.Free;
  end;
  Result := vConfigura;
end;

function VerifiarVersaoSistema(Prog: string): Integer;
var
 VerInfoSize: DWORD;
 VerInfo: Pointer;
 VerValueSize: DWORD;
 VerValue: PVSFixedFileInfo;
 Dummy: DWORD;
 V1, V2, V3, V4: Word;
begin
  try
    VerInfoSize := GetFileVersionInfoSize(PChar(Prog), Dummy);
    GetMem(VerInfo, VerInfoSize);
    GetFileVersionInfo(PChar(prog), 0, VerInfoSize, VerInfo);
    VerQueryValue(VerInfo, '', Pointer(VerValue), VerValueSize);
    with (VerValue^) do
    begin
      V1 := dwFileVersionMS shr 16;
      V2 := dwFileVersionMS and $FFFF;
      V3 := dwFileVersionLS shr 16;
      V4 := dwFileVersionLS and $FFFF;
    end;
    FreeMem(VerInfo, VerInfoSize);
    Result := StrToIntDef(StringReplace(Format('%d.%d.%d.%d', [v1, v2, v3, v4]), '.', '', [rfReplaceAll, rfIgnoreCase]), 0);
  except
    Result := 9999;
  end;
end;

end.
