unit Wpp.Manager;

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
  System.NetEncoding, Vcl.Dialogs, UClassGlobal,
{$IFDEF VCL}
  Graphics,
{$ELSE}
  FMX.Graphics,
{$ENDIF}
{$IF CompilerVersion > 27.0}
  Json, Winapi.ShellAPI
{$ELSE}
  Data.DBXJson
{$ENDIF}, Wpp.THttpWrapper, Wpp.Types,
  Wpp.Utils;

type
  TWppManager = class
    public                  // THTTPMethod vem do meu global {Em type tem um exemplo}
      class function Request(const aMethod: THTTPMethod;
                             aResource: TWppRequestType = wrMensagem;
                             const aStatus: TWppStatusType = wpPronto;
                             const aTelefone: string = '';
                             const aMensagem: string = '';
                             const aCaminho: string = ''): TJSONObject;
  end;

implementation

{ TWppManager }

class function TWppManager.Request(const aMethod: THTTPMethod;
                                   aResource: TWppRequestType = wrMensagem;
                                   const aStatus: TWppStatusType = wpPronto;
                                   const aTelefone: string = '';
                                   const aMensagem: string = '';
                                   const aCaminho: string = ''): TJSONObject;
var
  LResponse: IHTTPResponse;
  LJsonBody: TJSONObject;
  LJSONObject: TJSONObject;
  LContent: string;
  status: String;

  function RetornarRecurso: string;
  begin
    Result := TGlobal.GetInstance.EmpcWhatsUpPorta;
    Result := Result + RequestTypeToStr(aResource);
  end;

  function RetornarCorpo: string;
  begin
    LJsonBody := TJSONObject.Create;
    try
      LJsonBody.AddPair('to', '55' + WppGenericUtilities.FormatarTelefone(aTelefone)); // Função para tratar telefone

      if aResource <> wrStatus then
        LJsonBody.AddPair('message', aMensagem)
      else
        LJsonBody.AddPair('status', StatusTypeToStr(aStatus));

      if aResource in [wrPdf, wrImagem] then
        LJsonBody.AddPair('path', aCaminho);

        Result := LJsonBody.ToString;
    finally
      FreeAndNil(LJsonBody);
    end;
  end;

  procedure ValidarConexao;
  var
    LResponseConn: TJSONObject;
  begin
    try
       try
         ExecuteHTTPRequest(hmGet, LContent, '', TGlobal.GetInstance.EmpcWhatsUpPorta + '/status');
         LResponseConn := TJSONObject.ParseJSONValue(LContent) as TJSONObject;
         status := LResponseConn.GetValue<string>('status', '') ;
         if status = '' then
           raise Exception.Create('Falha ao acessar servidor WhatsApp: Outros');
      except
         raise Exception.Create('Falha ao acessar servidor WhatsApp: Outros');
      end;

      if Assigned(LResponseConn) then
       begin
              if (Status = 'Desconectado') then
               raise Exception.Create('Falha ao acessar servidor WhatsApp: Cliente nao foi iniciado com sucesso!')
               else if  (Status = 'qrReadSuccess')  then
                raise Exception.Create('Falha ao acessar servidor WhatsApp: Aguarndo Terminar Conexão com whatsapp')
               else if (Status = 'notLogged') then
                raise Exception.Create('Falha ao acessar servidor WhatsApp: Aguardando leitura do QrCode')
               else if (Status <> 'inChat') then
                raise Exception.Create('Falha ao acessar servidor WhatsApp: ' + Status );
       end;
    finally
     FreeAndNil(LResponseConn);
    end;
  end;
begin
  ValidarConexao;
  LContent := ''; // Enviamos como variavel dentro da função para que dentro da função editemos o valor

  LResponse := ExecuteHTTPRequest(aMethod, LContent, RetornarCorpo, RetornarRecurso);

  // Verifica o status da resposta HTTP
  if LResponse.StatusCode <> 200 then
  begin
//    WriteLog('TWppManager.Request',
 //     Format('Erro ao obter os dados: %d - %s', [LResponse.StatusCode, LResponse.StatusText]));
    raise Exception.Create(Format('Erro ao obter os dados: %d - %s', [LResponse.StatusCode, LResponse.StatusText]));
  end;
  try
    // Tenta fazer o parsing da resposta para um JSON
    LJSONObject := TJSONObject.ParseJSONValue(LContent) as TJSONObject;
    if LJSONObject = nil then
      raise Exception.Create('Erro ao fazer o parsing do JSON da resposta.');
    Result := LJSONObject;  // Retorna o JSON com os dados
  except
    on E: Exception do
    begin
      //WriteLog('TWppManager.Request',
      //  'Erro ao processar JSON da resposta: ' + E.Message);
      //raise;  // Lança novamente a exceção para não perder o controle
    end;
  end;
end;

end.
