unit Wpp.THttpWrapper;

interface

{$IFDEF FrameWork_FMX}
{$DEFINE FMX}
{$ELSE}
{$DEFINE VCL}
{$ENDIF}

uses
  Classes, SysUtils, DB, DateUtils, IdComponent, IdTCPConnection, IdTCPClient, IdHTTP,
  IdMultipartFormData, IdSSLOpenSSL, REST.Json, Generics.Collections, IdSSL,
  Winapi.Windows, Winapi.Messages, System.Variants,
  IdServerIOHandler, IdBaseComponent, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdCoderMIME, Forms, System.Net.HttpClient, FireDAC.Comp.Client,
  System.NetEncoding, UClassGlobal, Wpp.Types,
{$IFDEF VCL}
  Graphics,
{$ELSE}
  FMX.Graphics,
{$ENDIF}
{$IF CompilerVersion > 27.0}
  Json, Winapi.ShellAPI
{$ELSE}
  Data.DBXJson
{$ENDIF};

function ExecuteHTTPRequest(Method: THTTPMethod; var Resposta: string; const Body: string = ''; const Resource: string = ''): IHTTPResponse;

implementation

function ExecuteHTTPRequest(Method: THTTPMethod; var Resposta: string; const Body: string = ''; const Resource: string = ''): IHTTPResponse;
var
  LHTTPClient: THTTPClient;
  LResponse: IHTTPResponse;
  LRequestBody: TStringStream;
  LUrl: String;
begin
  Result := nil;
  LUrl := 'http://' + TGlobal.GetInstance.EmpcWhatsUpIp + ':';
  LHTTPClient := THTTPClient.Create;
  LHttpClient.ResponseTimeout := 1000;
  LHttpClient.SendTimeout := 1000;

  LRequestBody := TStringStream.Create(Body, TEncoding.UTF8);
  try
    LHTTPClient.AcceptEncoding := 'gzip, deflate, br';
    LHTTPClient.CustomHeaders['Content-Type'] := 'application/json';

    case Method of
      hmGet:
        LResponse :=  LHTTPClient.Get(LUrl + Resource);
      hmPost:
        LResponse := LHTTPClient.Post(LUrl + Resource, LRequestBody);
      hmPut:
        LResponse := LHTTPClient.Put(LUrl + Resource, LRequestBody);
      hmPatch:
        LResponse := LHTTPClient.Patch(LUrl + Resource, LRequestBody);
      hmDelete:
        LResponse := LHTTPClient.Delete(LUrl + Resource);
    else
      raise Exception.Create('Método HTTP não suportado.');
    end;

    Resposta := LResponse.ContentAsString;  // Armazena o conteúdo
    //WriteLog('', Resposta);  // Log do conteúdo para debug
    Result := LResponse;  // Retorna o objeto LResponse IHTTPResponse

  except
    on E: Exception do
    begin
      //WriteLog('Wpp.ThttpClientWrapper | ExecuteHTTPRequest', Format('Erro encontrado: %s', [E.Message]));
      //raise Exception.Create('Erro na requisição HTTP: ' + E.Message);
    end;
  end;
  LRequestBody.Free;
  LHTTPClient.Free;
end;

end.
