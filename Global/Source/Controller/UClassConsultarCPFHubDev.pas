unit uClassHubDevCPF;

interface

uses
  System.SysUtils,
  System.Classes,
  System.JSON,
  IdHTTP,
  IdSSLOpenSSL;

type
  THubDevCPF = class
  private
    const
      HUBDEV_TOKEN = 'COLE_AQUI_SEU_TOKEN'; // <<< SEU TOKEN FIXO
      HUBDEV_URL   = 'https://ws.hubdodesenvolvedor.com.br/v2/cadastrocpf/';
  private
    FNome        : string;
    FCep         : string;
    FEndereco    : string;
    FNumero      : string;
    FComplemento : string;
    FBairro      : string;
    FCidade      : string;
    FUF          : string;
  public
    property Nome        : string read FNome;
    property Cep         : string read FCep;
    property Endereco    : string read FEndereco;
    property Numero      : string read FNumero;
    property Complemento : string read FComplemento;
    property Bairro      : string read FBairro;
    property Cidade      : string read FCidade;
    property UF          : string read FUF;

    function ConsultarCPF(const ACPFClean: string): Boolean;
  end;

implementation

function THubDevCPF.ConsultarCPF(const ACPFClean: string): Boolean;
var
  HTTP : TIdHTTP;
  SSL  : TIdSSLIOHandlerSocketOpenSSL;
  JSON : TJSONObject;
  URL  : string;
begin
  Result := False;

  HTTP := TIdHTTP.Create(nil);
  SSL  := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  try
    SSL.SSLOptions.Method := sslvTLSv1_2;
    SSL.SSLOptions.Mode   := sslmClient;

    HTTP.IOHandler := SSL;
    HTTP.Request.ContentType := 'application/json';
    HTTP.Request.Accept := 'application/json';

    URL := HUBDEV_URL +
           '?cpf=' + ACPFClean +
           '&token=' + HUBDEV_TOKEN;

    JSON := TJSONObject.ParseJSONValue(HTTP.Get(URL)) as TJSONObject;
    try
      // 🔹 Campos conforme retorno padrão HubDev
      FNome        := JSON.GetValue('nome').Value;
      FCep         := JSON.GetValue('cep').Value;
      FEndereco    := JSON.GetValue('logradouro').Value;
      FNumero      := JSON.GetValue('numero').Value;
      FComplemento := JSON.GetValue('complemento').Value;
      FBairro      := JSON.GetValue('bairro').Value;
      FCidade      := JSON.GetValue('cidade').Value;
      FUF          := JSON.GetValue('uf').Value;

      Result := True;
    finally
      JSON.Free;
    end;
  finally
    HTTP.Free;
    SSL.Free;
  end;
end;

end.

