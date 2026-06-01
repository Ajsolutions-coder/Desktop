unit UClassGeocodificacao;

interface

uses
  System.SysUtils;

function ObterLatLonPorEndereco(const AEndereco: string; out ALatitude, ALongitude: Double;
  out AMensagem: string): Boolean;

implementation

uses
  System.JSON,
  System.Classes,
  System.NetEncoding,
  System.Net.URLClient,
  System.Net.HttpClient,
  System.Net.HttpClientComponent,
  System.StrUtils;

function StringToFloatUS(const AValue: string): Double;
var
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Create;
  FS.DecimalSeparator := '.';
  Result := StrToFloat(Trim(AValue), FS);
end;

function LimparEspacos(const S: string): string;
begin
  Result := Trim(S);
  while Pos('  ', Result) > 0 do
    Result := StringReplace(Result, '  ', ' ', [rfReplaceAll]);

  Result := StringReplace(Result, ',,', ',', [rfReplaceAll]);
  Result := StringReplace(Result, ' ,', ',', [rfReplaceAll]);
  Result := StringReplace(Result, ', ', ', ', [rfReplaceAll]);
end;

function NormalizarEndereco(const S: string): string;
begin
  Result := UpperCase(Trim(S));

  Result := StringReplace(Result, ' AV. ', ' AVENIDA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' AV ', ' AVENIDA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' R. ', ' RUA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' R ', ' RUA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' AL. ', ' ALAMEDA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' TRAV. ', ' TRAVESSA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' EST. ', ' ESTRADA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' ROD. ', ' RODOVIA ', [rfReplaceAll]);
  Result := StringReplace(Result, ' Nº ', ' ', [rfReplaceAll]);
  Result := StringReplace(Result, ' NO ', ' ', [rfReplaceAll]);

  Result := StringReplace(Result, ';', ',', [rfReplaceAll]);
  Result := StringReplace(Result, #9, ' ', [rfReplaceAll]);
  Result := StringReplace(Result, #13, ' ', [rfReplaceAll]);
  Result := StringReplace(Result, #10, ' ', [rfReplaceAll]);

  Result := LimparEspacos(Result);
end;

function RemoverComplemento(const S: string): string;
const
  PALAVRAS: array[0..10] of string = (
    ' APTO ', ' AP ', ' BLOCO ', ' BL ', ' CASA ', ' FUNDOS ',
    ' SALA ', ' LOJA ', ' ANDAR ', ' LOTE ', ' QUADRA '
  );
var
  I, P: Integer;
  R: string;
begin
  R := ' ' + UpperCase(S) + ' ';
  for I := Low(PALAVRAS) to High(PALAVRAS) do
  begin
    P := Pos(PALAVRAS[I], R);
    if P > 0 then
    begin
      Result := Trim(Copy(R, 1, P - 1));
      Exit;
    end;
  end;
  Result := Trim(S);
end;

function RemoverNumero(const S: string): string;
var
  I: Integer;
begin
  Result := S;
  for I := Length(Result) downto 1 do
  begin
    if CharInSet(Result[I], ['0'..'9']) then
      Delete(Result, I, 1);
  end;
  Result := LimparEspacos(Result);
  Result := StringReplace(Result, ', ,', ',', [rfReplaceAll]);
  Result := Trim(Result);
end;

function ConsultarNominatim(const AConsulta: string; out ALatitude, ALongitude: Double;
  out AErro, AJsonBruto: string): Boolean;
var
  Http: TNetHTTPClient;
  Resp: IHTTPResponse;
  Url: string;
  JsonValue: TJSONValue;
  JsonArr: TJSONArray;
  JsonObj: TJSONObject;
  SLat, SLon: string;
  Conteudo: string;
begin
  Result := False;
  ALatitude := 0;
  ALongitude := 0;
  AErro := '';
  AJsonBruto := '';

  Http := TNetHTTPClient.Create(nil);
  try
    Http.ConnectionTimeout := 15000;
    Http.ResponseTimeout := 15000;
    Http.UserAgent := 'Mozilla/5.0 (Delphi Geocoding)';
    Http.CustomHeaders['Accept-Language'] := 'pt-BR,pt;q=0.9';

    Url :=
      'https://nominatim.openstreetmap.org/search?' +
      'format=jsonv2&addressdetails=1&limit=5&countrycodes=br&q=' +
      TNetEncoding.URL.Encode(AConsulta);

    try
      Resp := Http.Get(Url);
    except
      on E: Exception do
      begin
        AErro := 'Erro ao consultar API: ' + E.Message;
        Exit;
      end;
    end;

    if not Assigned(Resp) then
    begin
      AErro := 'Sem resposta da API.';
      Exit;
    end;

    if Resp.StatusCode <> 200 then
    begin
      AErro := 'HTTP ' + Resp.StatusCode.ToString + ' - ' + Resp.StatusText;
      Exit;
    end;

    Conteudo := Resp.ContentAsString(TEncoding.UTF8);
    AJsonBruto := Conteudo;

    if Trim(Conteudo) = '' then
    begin
      AErro := 'Resposta vazia da API.';
      Exit;
    end;

    JsonValue := TJSONObject.ParseJSONValue(Conteudo);
    try
      if not Assigned(JsonValue) then
      begin
        AErro := 'JSON inválido.';
        Exit;
      end;

      if not (JsonValue is TJSONArray) then
      begin
        AErro := 'Resposta não é array JSON.';
        Exit;
      end;

      JsonArr := TJSONArray(JsonValue);

      if JsonArr.Count = 0 then
      begin
        AErro := 'Nenhum resultado.';
        Exit;
      end;

      JsonObj := JsonArr.Items[0] as TJSONObject;

      SLat := JsonObj.GetValue<string>('lat', '');
      SLon := JsonObj.GetValue<string>('lon', '');

      if (SLat = '') or (SLon = '') then
      begin
        AErro := 'Latitude/longitude ausentes.';
        Exit;
      end;

      ALatitude := StringToFloatUS(SLat);
      ALongitude := StringToFloatUS(SLon);
      Result := True;
    finally
      JsonValue.Free;
    end;
  finally
    Http.Free;
  end;
end;

function ObterLatLonPorEndereco(const AEndereco: string; out ALatitude, ALongitude: Double;
  out AMensagem: string): Boolean;
var
  Tentativas: TStringList;
  I: Integer;
  EndNorm, EndSemCompl, EndSemNumero: string;
  Erro, JsonBruto: string;
begin
  Result := False;
  ALatitude := 0;
  ALongitude := 0;
  AMensagem := '';

  if Trim(AEndereco) = '' then
  begin
    AMensagem := 'Endereço vazio.';
    Exit;
  end;

  EndNorm := NormalizarEndereco(AEndereco);
  EndSemCompl := RemoverComplemento(EndNorm);
  EndSemNumero := RemoverNumero(EndSemCompl);

  Tentativas := TStringList.Create;
  try
    Tentativas.Duplicates := dupIgnore;
    Tentativas.Sorted := False;

    Tentativas.Add(EndNorm);
    Tentativas.Add(EndSemCompl);
    Tentativas.Add(EndSemNumero);

    if Pos(', BRASIL', EndNorm) = 0 then
    begin
      Tentativas.Add(EndNorm + ', BRASIL');
      Tentativas.Add(EndSemCompl + ', BRASIL');
      Tentativas.Add(EndSemNumero + ', BRASIL');
    end;

    for I := 0 to Tentativas.Count - 1 do
    begin
      if Trim(Tentativas[I]) = '' then
        Continue;

      if ConsultarNominatim(Tentativas[I], ALatitude, ALongitude, Erro, JsonBruto) then
      begin
        AMensagem := 'OK - encontrado com: ' + Tentativas[I];
        Result := True;
        Exit;
      end;
    end;

    AMensagem :=
      'Não foi possível localizar. Endereço original: ' + AEndereco +
      ' | Normalizado: ' + EndNorm +
      ' | Último erro: ' + Erro;
  finally
    Tentativas.Free;
  end;
end;

end.
