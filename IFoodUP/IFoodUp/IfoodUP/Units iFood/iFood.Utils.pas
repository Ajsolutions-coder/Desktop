unit iFood.Utils;

interface

{$IFDEF FrameWork_FMX}
  {$DEFINE FMX}
{$ELSE}
  {$DEFINE VCL}
{$ENDIF}

uses
  Classes, SysUtils, DB, REST.Response.Adapter, DateUtils, Windows, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP,

  {$IFDEF VCL}
    PNGImage,
    Graphics
  {$ELSE}
    FMX.Graphics
  {$ENDIF},
  {$IF CompilerVersion > 27.0}
    JSON
  {$ELSE}
    Data.DBXJson
  {$ENDIF};

{$IF CompilerVersion > 27.0}
  function JsonToDataset(aDataset: TDataset; aJSON: string): boolean;
{$ENDIF}
function DataSetToStringList(aDataset: TDataset; aField: string;
  aStringList: TStringList): boolean;
function JsonGetValue(aConteudo, aName: string): string;

function StrToEnumerado(out ok: boolean; const s: string;
  const AString: array of string; const AEnumerados: array of variant): variant;
function EnumeradoToStr(const t: variant; const AString: array of string;
  const AEnumerados: array of variant): variant;
function MudarTimeZone(aData: TDateTime; aUF: string): TDateTime;

function GetDataDaPascoa(const ano: Integer): TDateTime;
function DateTimeTodhUTC(DataHora: TDateTime; const TZD: string): string;
function GetUTC(UF: string; const DataHora: TDateTime): string;
function GetUTCSistema: String;
function IsHorarioDeVerao(const UF: string; const DataHora: TDateTime): boolean;
function GetInicioDoHorarioDeVerao(const ano: Integer): TDateTime;
function GetPrimeiroDomingoDoMes(const ano, mes: Integer): TDateTime;
function GetTerceiroDomingoDoMes(const ano, mes: Integer): TDateTime;
function GetFimDoHorarioDeVerao(const ano: Integer): TDateTime;
function GetDataDoCarnaval(const ano: Integer): TDateTime;
function IntToStrZero(const Numero: Integer; const tamanho: Integer): string;
{$IFDEF VCL}
  procedure GetImageByUrl(URL: string; APicture: TPicture);
{$ENDIF}
function IsGUIDValid(aGUID: string): boolean;

implementation

function IsGUIDValid(aGUID: string): boolean;
var
gGUID: TGUID;
begin
  try
    gGUID  := StringToGUID('{'+aGUID+'}');
    Result := True;
  except
    Result := False;
  end;
end;

{$IFDEF VCL}
procedure GetImageByUrl(URL: string; APicture: TPicture);
var
  Jpeg: TPNGImage;
  Strm: TMemoryStream;
  vIdHTTP : TIdHTTP;
begin
  Jpeg := TPNGImage.Create;
  Strm := TMemoryStream.Create;
  vIdHTTP := TIdHTTP.Create(nil);
  try
    vIdHTTP.Get(URL, Strm);
    if (Strm.Size > 0) then
    begin
      Strm.Position := 0;
      Jpeg.LoadFromStream(Strm);
      APicture.Assign(Jpeg);
    end;
  finally
    Strm.Free;
    Jpeg.Free;
    vIdHTTP.Free;
  end;
end;
{$ENDIF}

function MudarTimeZone(aData: TDateTime; aUF: string): TDateTime;
begin
  if aUF = '' then
    Result := aData
  else
    Result := IncHour(aData,
      StrToIntDef(Copy(IntToStr(StrToIntDef(GetUTC(aUF, aData), 0)), 1, 2), 0));
end;

function IntToStrZero(const Numero: Integer; const tamanho: Integer): string;
begin
  Result := StringOfChar('0', tamanho) + IntToStr(Numero);
  Result := Copy(Result, Length(Result) - tamanho + 1, tamanho);
end;

function DateTimeTodhUTC(DataHora: TDateTime; const TZD: string): string;
begin
  Result := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss.zzz', DataHora) + TZD;
end;

function GetUTC(UF: string; const DataHora: TDateTime): string;
const
  UTC5 = '.AC.';
  UTC4 = '.AM.RR.RO.MT.MS.';
  UTC3 = '.AP.PA.MA.PI.TO.GO.CE.RN.PB.PE.AL.SE.BA.MG.ES.RJ.SP.PR.SC.RS.DF.';
var
  HorarioDeVerao: boolean;
begin
  if UF = 'Sistema' then
    Result := GetUTCSistema
  else
  begin
    if (UF = '') then
      UF := 'DF';

    HorarioDeVerao := IsHorarioDeVerao(UF, DataHora);
    Result := '-0300'; // TimeZone de Brasília

    if AnsiPos('.' + UF + '.', UTC4) > 0 then
    begin
      Result := '-0400';
      if HorarioDeVerao then
        Result := '-0300';
    end
    else if AnsiPos('.' + UF + '.', UTC3) > 0 then
    begin
      Result := '-0300';
      if HorarioDeVerao then
        Result := '-0200';
    end
    else if AnsiPos('.' + UF + '.', UTC5) > 0 then
      Result := '-0500';
  end;
end;

function GetUTCSistema: String;
  function TimeZoneBias: Integer;
  var
    zoneinfo: TTimeZoneInformation;
    bias: Integer;
  begin
    case GetTimeZoneInformation(zoneinfo) of
      2:
        bias := zoneinfo.bias + zoneinfo.DaylightBias;
      1:
        bias := zoneinfo.bias + zoneinfo.StandardBias;
    else
      bias := zoneinfo.bias;
    end;
    Result := bias * (-1);
  end;
var
  bias: Integer;
  h, m: Integer;
begin
  bias := TimeZoneBias;
  if bias >= 0 then
    Result := '+'
  else
    Result := '-';
  bias := Abs(bias);
  h := bias div 60;
  m := bias mod 60;
  Result := Result + Format('%.2d%.2d', [h, m]);
end;

function IsHorarioDeVerao(const UF: string; const DataHora: TDateTime): boolean;
const
  UFHV = '.MT.MS.GO.MG.ES.RJ.SP.PR.SC.RS.DF.';
var
  dia: word;
  mes: word;
  ano: word;
  anoInicio: Integer;
  anoFim: Integer;
begin
  DecodeDate(DataHora, ano, mes, dia);

  { Mês de inicio do horário de verão: Outubro;
    Mês de fim do horário de verão: Fevereiro;

    * Se a data verificada for de um mês menor que outubro: Ex: 10/08/2010 (Agosto)
    O inicio do horário de verão será OUTUBRO do ano anterior (10/2009);
    O fim do horário de verão será FEVEREIRO do mesmo ano (02/2010);

    * Se a data verificada for de um mês maior ou igual outubro: Ex: 10/11/2010 (Novembro)
    O inicio do horário de verão será OUTUBRO do mesmo ano (10/2010);
    O fim do horário de verão será FEVEREIRO do ano seguinte (02/2011);


    ** ATENÇÃO **
    No dia 29/04/2019 foi assinado um decreto onde encerra o horário de verão
    * http://legislacao.planalto.gov.br/legisla/legislacao.nsf/Viw_Identificacao/DEC%209.772-2019?OpenDocument.

    Para datas anteriores (antes de 2019) continua recebendo o horário de verão}

  anoInicio := Ano;
  anoFim    := Ano;
  if mes < 10 then
    anoInicio := ano - 1
  else
    anoFim    := ano + 1;

  Result := False;
  if (GetInicioDoHorarioDeVerao(AnoInicio) <= DataHora) and
     (GetFimDoHorarioDeVerao(AnoFim) >= DataHora) and
     (AnsiPos(UF, UFHV) > 0)
  then
    Result := True;
end;

function GetInicioDoHorarioDeVerao(const Ano: Integer): TDateTime;
begin
  if Ano >= 2019 then
  begin
    //http://www.planalto.gov.br/ccivil_03/_Ato2019-2022/2019/Decreto/D9772.htm
    Result := 0;
  end
  else if Ano = 2018 then
  begin
    //http://www.planalto.gov.br/ccivil_03/_ato2015-2018/2017/decreto/D9242.htm
    Result := GetPrimeiroDomingoDoMes(Ano, 11);
  end
  else
  begin
    {Até 2017, o inicio do horário de verão era no terceiro domingo do mes de outubro}
    Result := GetTerceiroDomingoDoMes(Ano, 10);
  end;
end;

function GetPrimeiroDomingoDoMes(const ano, mes: Integer): TDateTime;
var
  i: Integer;
begin
  { O laço vai até 7 pois até o dia 7 tem que ter passado pelo menos um domingo. }
  Result := 0;
  for i := 1 to 7 do
  begin
    if DayOfWeek(EncodeDate(ano, mes, i)) = 1 then
    begin
      Result := EncodeDate(ano, mes, i);
      break;
    end;
  end;
end;

function GetTerceiroDomingoDoMes(const ano, mes: Integer): TDateTime;
begin
  Result := GetPrimeiroDomingoDoMes(ano, mes) + 14;
end;

function GetFimDoHorarioDeVerao(const Ano: Integer): TDateTime;
var
  DomingoCarnaval: TDateTime;
  TerceiroDomingoFevereiro: TDateTime;
begin
  //http://www.planalto.gov.br/ccivil_03/_Ato2019-2022/2019/Decreto/D9772.htm
  Result := 0;
  if ano > 2019 then
    exit;

  DomingoCarnaval          := GetDataDoCarnaval(Ano) - 2; // Carnaval é na terça - 2 = Domingo
  TerceiroDomingoFevereiro := GetTerceiroDomingoDoMes(Ano, 2);
  if DomingoCarnaval <> TerceiroDomingoFevereiro then
    Result := TerceiroDomingoFevereiro
  else
    Result := IncDay(TerceiroDomingoFevereiro, 7);
end;

function GetDataDoCarnaval(const ano: Integer): TDateTime;
var
  pascoa: TDateTime;
begin
  pascoa := GetDataDaPascoa(ano);
  Result := IncDay(pascoa, -47);
end;

function GetDataDaPascoa(const ano: Integer): TDateTime;
var
  x: Integer;
  y: Integer;
  a: Integer;
  b: Integer;
  c: Integer;
  d: Integer;
  e: Integer;
  dia: word;
  mes: word;
begin
  x := 24;
  y := 5;
  a := ano MOD 19;
  b := ano MOD 4;
  c := ano MOD 7;
  d := (19 * a + x) MOD 30;
  e := (2 * b + 4 * c + 6 * d + y) MOD 7;
  if (d + e) > 9 then
  begin
    dia := (d + e - 9);
    mes := 4;
  end
  else
  begin
    dia := (d + e + 22);
    mes := 3;
  end;
  Result := EncodeDate(ano, mes, dia);
end;

function JsonGetValue(aConteudo, aName: string): string;
var
  JsonObject: TJSONObject;
begin
  Result := '';
  if (aConteudo = '') or (aName = '') then
    exit;

  JsonObject := TJSONObject.ParseJSONValue(aConteudo) as TJSONObject;
  try
    Result := JsonObject.GetValue(aName).Value;
  finally
    JsonObject.Free;
  end;
end;

{$IF CompilerVersion > 27.0}
function JsonToDataset(aDataset: TDataset; aJSON: string): boolean;
var
  JObj: TJSONArray;
  vConv: TCustomJSONDataSetAdapter;
begin
  Result := False;
  if (aJSON = EmptyStr) or (aJSON = '') then
    exit;

  if Copy(aJSON, 1, 1) <> '[' then
    aJSON := '[' + aJSON + ']';

  JObj  := TJSONObject.ParseJSONValue(aJSON) as TJSONArray;
  vConv := TCustomJSONDataSetAdapter.Create(Nil);
  try
    {Apenas no Delphi 10.3 (Rio) existe essa propriedade: StringFieldSize
    portanto em versões anteriores é necessário alterar o valor diretamente na unit REST.Response.Adapter
    conforme a print - http://prntscr.com/oyt9li}
    vConv.StringFieldSize := 5000;

    vConv.Dataset := aDataset;
    vConv.UpdateDataSet(JObj);
  finally
    vConv.Free;
    JObj.Free;
  end;
  Result := True;
end;
{$ENDIF}

function DataSetToStringList(aDataset: TDataset; aField: string;
  aStringList: TStringList): boolean;
var
  Field: TField;
begin
  Result := False;
  if aDataset = nil then
    exit;

  if aStringList = nil then
    exit;

  if aField = '' then
    exit;

  Field := aDataset.FieldByName(aField);
  aStringList.BeginUpdate;
  aStringList.Clear;
  try
    aDataset.DisableControls;
    try
      aDataset.First;
      while not aDataset.Eof do
      begin
        aStringList.Add(Field.AsString);
        aDataset.Next;
      end;
    finally
      aDataset.EnableControls;
    end;
    Result := True;
  finally
    aStringList.EndUpdate;
  end;
end;

function StrToEnumerado(out ok: boolean; const s: string;
  const AString: array of string; const AEnumerados: array of variant): variant;
var
  i: Integer;
begin
  Result := -1;
  for i := Low(AString) to High(AString) do
    if AnsiSameText(s, AString[i]) then
      Result := AEnumerados[i];
  ok := Result <> -1;
  if not ok then
    Result := AEnumerados[0];
end;

function EnumeradoToStr(const t: variant; const AString: array of string;
  const AEnumerados: array of variant): variant;
var
  i: Integer;
begin
  Result := '';
  for i := Low(AEnumerados) to High(AEnumerados) do
    if t = AEnumerados[i] then
      Result := AString[i];
end;

end.
