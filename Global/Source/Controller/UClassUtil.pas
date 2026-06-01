unit UClassUtil;


interface

uses db, Messages, SysUtils, FireDAC.Comp.Client, ACBrValidador, ActnMan, Forms,
  REST.Response.Adapter, System.JSON,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdSMTP, IdMessage, IdIPWatch, FireDAC.FMXUI.Wait,
  IdExplicitTLSClientServerBase, System.Classes, IdAttachmentFile, windows,
  FireDAC.Phys, FireDAC.Comp.UI, FireDAC.Phys.FB,  DateUtils,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, IdICMPClient, FireDAC.Stan.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.VCLUI.Wait, Dialogs, Printers, WinSpool, StrUtils, IniFiles,
  TLHelp32, PsAPI, Vcl.Imaging.jpeg, Vcl.Grids, ComObj, System.Variants, shellapi,
  MMSystem, CxGridDBTableView, IdHTTP, blcksock, cxTextEdit, Soap.EncdDecd, vcl.Controls;


Type
  TUtil = Class
  private
  Protected

  Published
    procedure JsonToDataset(aDataset: TDataSet; aJSON: string);
    function RetornarJson(pURL: string; pAttAutomatica: Boolean): string;
    function JsonToDate(pDataJson: string): TDateTime;
    function JsonToDateTime(pValor: String; tipo: TFieldType): TDateTime;
    function JsonToCurrency(pDataJson: string): Currency;
    function RetornarCaminhoApi(): String;
    function JsonToField(field: TField; tipo: TFieldType): Variant;
    function EnviarJson(pURL, Json: string): string;
    function getGUID: String;
    procedure destruirConexao(var con: TFDConnection);
    function getConexao: TFDConnection;
    function IsJson(aStr: AnsiString): Boolean;
    function FormatarJSON(const AJSON: String): String;
  End;

implementation

{ TUtil }

uses UClassGlobal, UDMBase;


procedure TUtil.destruirConexao(var con: TFDConnection);
begin
  if Assigned(con) then
  begin
    if (TFDTransaction(con.Transaction).Active) then
      TFDTransaction(con.Transaction).Commit;
    con.Connected := false;
    if Assigned(con.Transaction) then
      FreeAndNil(con.Transaction);
    FreeAndNil(con);
  end;
end;

function TUtil.EnviarJson(pURL, Json: string): string;
var
  lHTTP: TIdHTTP;
  IdSSL: TIdSSLIOHandlerSocketOpenSSL;
  lStream: TStringStream;
  jsonStringData: string;
begin
  try
    jsonStringData := EmptyStr;
    Result := jsonStringData;

    lHTTP := TIdHTTP.Create(nil);
    IdSSL := TIdSSLIOHandlerSocketOpenSSL.Create(nil); // SSL
    IdSSL.SSLOptions.Method := sslvTLSv1_2;
    lHTTP.IOHandler := IdSSL;

    lHTTP.Request.Username := 'testserver';
    lHTTP.Request.Password := 'testserver';
    lHTTP.Request.BasicAuthentication := True;
    lHTTP.Request.ContentType := 'application/x-www-form-urlencoded';
    lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
    lHTTP.HandleRedirects := True;
    lHTTP.ReadTimeout := 120000000;
    lHTTP.ConnectTimeout := 10000;
    lStream := TStringStream.Create('dados=' + Json, TEncoding.UTF8);
    try
      lStream.Position := 0;
      jsonStringData := lHTTP.post(pURL, lStream);
    finally
      lHTTP.Free;
      lStream.Free;
    end;

    Result := Trim(jsonStringData);
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function TUtil.FormatarJSON(const AJSON: String): String;
{$IfDef FPC}
var
  jpar: TJSONParser;
  j: TJsonObject;
{$EndIf}
begin
  Result := AJSON;
  {$IfDef FPC}
  try
    j := TJSONObject.Create();
    try
      Result := j.Decode(Result);
    finally
      j.Free;
    end;
    jpar := TJSONParser.Create(Result, [joUTF8]);
    try
      Result := jpar.Parse.FormatJSON([], 2);
    finally
      jpar.Free;
    end;
  except
    Result := AJSON;
  end;
  {$EndIf}
end;

function TUtil.getConexao: TFDConnection;
var
  ArquivoINI: TIniFile;
  servidor, banco, vendorLib, Usuario, Senha, CharSet: String;
  con: TFDConnection;
  Trans: TFDTransaction;
  FBDriverLink: TFDPhysFBDriverLink;
begin
  con := TFDConnection.Create(nil);
  Trans := TFDTransaction.Create(con);
  con.TxOptions.Isolation := xiReadCommitted;
  Trans.Options.Isolation := xiReadCommitted;
  Trans.Options.AutoCommit := True;
  Trans.Options.AutoStart := True;
  con.TxOptions.AutoCommit := True;
  con.TxOptions.AutoStart := True;

  ArquivoINI := TIniFile.Create(DMBase.caminhoINI);
  CharSet := ArquivoINI.ReadString('BASE', 'CHARSET', Charset);
  if Charset = '' then
    CharSet:= 'WIN1252';

  with con.FormatOptions
  do begin
    OwnMapRules := True;
    DefaultParamDataType := ftVariant;

    MapRules.Clear;
    with MapRules.Add do
    begin
      SourceDataType := dtInt64;
      TargetDataType := dtInt32;
    end;

    with MapRules.Add do
    begin
      SourceDataType := dtFmtBCD;
      TargetDataType := dtBCD;
    end;

    if CharSet <> 'WIN1252' then
    with MapRules.Add do
    begin
      SourceDataType := dtWideString;
      TargetDataType := dtAnsiString;
    end;

  end;


  try
    servidor := ArquivoINI.ReadString('BASE', 'SRV', servidor);
    banco := ArquivoINI.ReadString('BASE', 'BNC', banco);
    vendorLib := ArquivoINI.ReadString('BASE', 'LIB', vendorLib);

    Usuario := ArquivoINI.ReadString('BASE', 'USUARIO_BD', 'SYSDBA');
    Senha := ArquivoINI.ReadString('BASE', 'SENHA_BD', 'masterkey');

  finally
    ArquivoINI.Free;
  end;
  con.Params.Values['DriverID'] := 'FB';
  con.Params.Values['Database'] := Trim(banco);
  con.Params.Values['User_Name'] := iif(Trim(Usuario) <> EmptyStr, Trim(Usuario), 'SYSDBA');
  con.Params.Values['Password'] := iif(Trim(senha) <> EmptyStr, Trim(senha), 'masterkey');
  con.Params.Values['CharacterSet'] :=  CharSet;
  if (UpperCase(Trim(servidor)) = 'LOCAL') then
  begin
    con.Params.Values['Protocol'] := 'Local';
    con.Params.Values['Server'] := '';
    con.Params.Values['Port'] := '';
  end
  else
  if (Copy(UpperCase(Trim(servidor)), 1, 6) = 'LOCAL/') then
  begin
    con.Params.Values['Protocol'] := 'Local';
    con.Params.Values['Server'] := '';
    con.Params.Values['Port'] := Copy(UpperCase(Trim(servidor)), Pos('/', Trim(servidor)) + 1, Length(Trim(servidor)));
  end
  else
  begin
    con.Params.Values['Protocol'] := 'TCPIP';
    con.Params.Values['Server'] := Trim(servidor);
    con.Params.Values['Port'] := '';

    con.ResourceOptions.AutoReconnect := false;
  end;

  try
//    con.Params.Pooled := True;
    con.Transaction := Trans;
    con.Connected := false;
    con.Connected := true;
    Result := con;

  except
    on E:Exception do
    begin
      raise Exception.Create('Erro ao retornar conexão.' + e.message);
    end;
  end;
end;

function TUtil.getGUID: String;
var
  vID: String;
begin
  vID := ReplaceStr(TGUID.NewGuid.ToString(), '{', '');
  vID := ReplaceStr(vID, '}', '');
  Result := vID;
end;

function TUtil.IsJson(aStr: AnsiString): Boolean;
var
  s: String;
  t: Integer;
begin
  s := Trim(aStr);
  t := Length(s);
  Result := ((s[1] = #91) and (s[t] = #93)) or
            ((s[1] = #123) and (s[t] = #125));
end;

function TUtil.JsonToCurrency(pDataJson: string): Currency;
begin
  pDataJson := ReplaceStr(pDataJson, '.', ',');

  result := Tglobal.GetInstance.Arredondar(StrToCurrDef(pDataJson, 0), 2);
end;

procedure TUtil.JsonToDataset(aDataset: TDataSet; aJSON: string);
var
  JObj: TJSONArray;
  vConv: TCustomJSONDataSetAdapter;
begin
  try
    if (aJSON = EmptyStr) then
    begin
      Exit;
    end;

    JObj := TJSONObject.ParseJSONValue(aJSON) as TJSONArray;
    vConv := TCustomJSONDataSetAdapter.Create(Nil);

    try
      vConv.Dataset := aDataset;
      vConv.UpdateDataSet(JObj);
    finally
      vConv.Free;
      JObj.Free;
    end;
  except
    on ex: Exception do
    begin
      raise Exception.Create('JsonToDataset Erro: ' + ex.Message);
    end;
  end;
end;

function TUtil.JsonToDate(pDataJson: string): TDateTime;
var
  vDataStr: string;
  vData: TDateTime;
begin
// 'yyyy-mm-dd hh:mm:ss';
  vDataStr := Copy(pDataJson, 9, 2) + '/' + Copy(pDataJson, 6, 2) + '/' + Copy(pDataJson, 1, 4);
  vData := StrToDate(vDataStr);
  Result := vData;
end;

function TUtil.JsonToDateTime(pValor: String; tipo: TFieldType): TDateTime;
begin
  try
    if (pValor = '') or  (UpperCase(pValor) = 'NULL') then
    begin
      result := 0;
    end
//    else
//    if (TGlobal.GetInstance.IsNumerico(pValor)) then
//    begin
//      result := TDateTime(StrToInt(pValor));
//    end
    else
    if (tipo in [ftDate])then
    begin
      result := ISO8601ToDate(copy(pValor, 1, 10));
    end
    else
    if (tipo in [ftDateTime, ftTimeStamp]) then
    begin
      result := ISO8601ToDate(pValor);
    end
  except
    result := 0;
  end;
end;

function TUtil.JsonToField(field: TField; tipo: TFieldType): Variant;
var
  vTemp: String;
  vDataTemp: TDateTime;
  vBlobField: TBlobField;
  BStream: TBytesStream;
begin
  try
    if not(field.DataSet.State in [dsEdit]) then
      field.DataSet.Edit;

    if (field.value = null) then
    begin
      result := field.value;
      exit;
    end
    else
    if (tipo = ftInteger) then
    begin

    end
    else
    if (tipo = ftString) then
    begin
      field.AsString := field.AsString;
    end
    else
    if (tipo in [ftDate, ftDateTime, ftTimeStamp, ftTime]) then
    begin
      if (field.asString = '') or  (UpperCase(field.asString) = 'NULL') then
      begin
        field.Clear;
      end
      else
      if (tipo in [ftTime])then
      begin
        try
          vTemp := FormatDateTime('dd/MM/YYYY', Date) + ' ' + ReplaceStr(field.asString, 'T', '');
          vDataTemp := StrToDateTime(vTemp);
          field.value := vDataTemp;
        except
          field.Clear;
        end;
      end
      else
      if (tipo in [ftDate])then
      begin
        try
          field.value := ISO8601ToDate(copy(field.asString, 1, 10));
        except
          field.Clear;
        end;
      end
      else
      if (tipo in [ftDateTime, ftTimeStamp]) then
      begin
        try
          field.value := ISO8601ToDate(field.asString);
        except
          field.Clear;
        end;
      end
    end
    else
    if (tipo in [ftBlob]) then
    begin
      if (field.AsString <> '') then
      begin
        BStream := TBytesStream.Create(DecodeBase64(field.AsString));
        try
          bStream.Position := 0;
          TBlobField(field).LoadFromStream(BStream);
          result := TBlobField(field).value;
          exit;
        finally
          BStream.Free;
        end;
      end;
    end;

    result := field.value;
  except
    on ex: Exception do
    begin
      raise Exception.Create('Erro no campo ' + field.FieldName + sLineBreak + ex.Message);
      field.Clear;
    end;
  end;
end;

function TUtil.RetornarCaminhoApi: String;
begin
//  Result := 'http://' + TGlobal.GetInstance.EmpcHostApi + ':' + TGlobal.GetInstance.EmpcPortaApi;
end;

function TUtil.RetornarJson(pURL: string; pAttAutomatica: Boolean): string;
var
  lHTTP: TIdHTTP;
  IdSSL: TIdSSLIOHandlerSocketOpenSSL;
  lStream: TStringStream;
  jsonStringData: string;
  vTentativa: Integer;
  tentarNovamente: Boolean;
  msgErro: string;

  function PerguntarUsuarioTentarNovamente(const MsgErro: string): Boolean;
  var
    vResp: Boolean;
  begin
//    // Se já estiver na main thread, pergunta direto.
//    if TThread.Current.ThreadID = MainThreadID then
//      Exit(MsgBoxUp('Erro na comunicação com Servidor.' + sLineBreak +
//                   MsgErro + sLineBreak + sLineBreak +
//                   'Deseja tentar novamente?', 'Sim', 'Não') = mrYes);
//
//    // Se estiver em thread secundária, sincroniza para obter o resultado.
//    vResp := False;
//    TThread.Synchronize(nil,
//      procedure
//      begin
//        vResp := (MsgBoxUp('Erro na comunicação com Servidor.' + sLineBreak +
//                           MsgErro + sLineBreak + sLineBreak +
//                           'Deseja tentar novamente?', 'Sim', 'Não') = mrYes);
//      end);

    Result := vResp;
  end;
begin
  // se não for automatico porém a tela de atualizar não estiver aberta, então sempre será automatico
//  if (not(pAttAutomatica)) and not(Assigned(FrmAtualizaDadosApi) and (FrmAtualizaDadosApi.Showing)) then
//  begin
//    pAttAutomatica := True;
//  end;

  try
    jsonStringData := EmptyStr;
    Result := jsonStringData;
    lStream := TStringStream.Create('json content here', TEncoding.UTF8);
    lHTTP := TIdHTTP.Create(nil);
    vTentativa := 0;
    try
      IdSSL := TIdSSLIOHandlerSocketOpenSSL.Create(nil); // SSL
      IdSSL.SSLOptions.Method := sslvTLSv1_2;
      lHTTP.IOHandler := IdSSL;

      lHTTP.Request.Username := 'testserver';
      lHTTP.Request.Password := 'testserver';
      lHTTP.Request.BasicAuthentication := True;
      lHTTP.Request.ContentType := 'application/json';
      // lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
      lHTTP.HandleRedirects := True;
      lHTTP.ReadTimeout := 50000;
      lHTTP.ConnectTimeout := 20000;
      vTentativa := 1;
      while (vTentativa > 0) do
      begin
        try
          lHTTP.get(pURL, lStream);
          lStream.Position := 0;
          jsonStringData := lStream.ReadString(lStream.Size);
          vTentativa := 0;
        except
          on E: Exception do
          begin
            Application.ProcessMessages;
            if (pAttAutomatica) then
            begin
              vTentativa := vTentativa + 1;
              if (vTentativa > 3) then
                raise Exception.Create(E.Message);
            end
            else
            begin
              //TAtualizarDadosApi.MostrarProgresso('Tentativa ' + IntToStr(vTentativa), '', true, true);
              vTentativa := vTentativa + 1;
              msgErro := E.Message; // captura antes
              tentarNovamente := False;
              if (vTentativa > 3) then
              begin
                tentarNovamente := PerguntarUsuarioTentarNovamente(msgErro);
                if tentarNovamente  then
                begin
                  vTentativa := 1
                end
                else
                  raise Exception.Create(E.Message);
              end;
            end;
          end;
        end;
      end;

    finally
      lHTTP.Free;
      lStream.Free;
    end;

    Result := Trim(jsonStringData);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro de conexão: ' + E.Message);
    end;
  end;
end;

end.
