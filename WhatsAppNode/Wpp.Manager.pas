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
  public
    class function Request(const aMethod: THTTPMethod;
                           aResource: TWppRequestType = wrMensagem;
                           const aStatus: TWppStatusType = wpPronto;
                           const aTelefone: string = '';
                           const aMensagem: string = '';
                           const aCaminho: string = ''): TJSONObject;
    class function EnviarExcel(const aTelefone, aCaminho: string): TJSONObject;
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
      LJsonBody.AddPair('to', '55' + WppGenericUtilities.FormatarTelefone(aTelefone)); // trata telefone

      if aResource <> wrStatus then
        LJsonBody.AddPair('message', aMensagem)
      else
        LJsonBody.AddPair('status', StatusTypeToStr(aStatus));

      if aResource in [wrPdf, wrImagem, wrExcel] then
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
          raise Exception.Create('Falha ao acessar servidor WhatsApp: Cliente não foi iniciado com sucesso!')
        else if (Status = 'qrReadSuccess') then
          raise Exception.Create('Falha ao acessar servidor WhatsApp: Aguardando terminar conexão com WhatsApp')
        else if (Status = 'notLogged') then
          raise Exception.Create('Falha ao acessar servidor WhatsApp: Aguardando leitura do QR Code')
        else if (Status <> 'inChat') then
          raise Exception.Create('Falha ao acessar servidor WhatsApp: ' + Status);
      end;
    finally
      FreeAndNil(LResponseConn);
    end;
  end;
begin
  ValidarConexao;
  LContent := '';

  LResponse := ExecuteHTTPRequest(aMethod, LContent, RetornarCorpo, RetornarRecurso);


  if LResponse.StatusCode <> 200 then
    raise Exception.Create(Format('Erro ao obter os dados: %d - %s', [LResponse.StatusCode, LResponse.StatusText]));

  LJSONObject := TJSONObject.ParseJSONValue(LContent) as TJSONObject;
  if LJSONObject = nil then
    raise Exception.Create('Erro ao fazer o parsing do JSON da resposta.');

  Result := LJSONObject;
end;

class function TWppManager.EnviarExcel(const aTelefone, aCaminho: string): TJSONObject;
var
  Ext: string;
begin
  if not FileExists(aCaminho) then
    raise Exception.CreateFmt('Arquivo Excel não encontrado: %s', [aCaminho]);

  Ext := LowerCase(ExtractFileExt(aCaminho));
  if not (Ext = '.xls') and not (Ext = '.xlsx') then
    raise Exception.Create('O arquivo informado não é um Excel (.xls ou .xlsx)');

  Result := Request(hmPost, wrPDF, wpPronto, aTelefone, ' ', aCaminho);
end;

end.

