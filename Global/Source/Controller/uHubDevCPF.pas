unit uHubDevCPF;

interface

uses
  System.SysUtils, System.Classes, System.JSON,
  System.Net.URLClient, System.Net.HttpClient, System.Net.HttpClientComponent;

type
  THubTelefone = record
    Telefone: string;
  end;

  THubEndereco = record
    Logradouro: string;
    Numero: string;
    Complemento: string;
    Bairro: string;
    Cidade: string;
    UF: string;
    CEP: string;
  end;

  THubEmail = record
    Email: string;
  end;

  THubPessoaPF = record
    CPF: string;
    NomeCompleto: string;
    NomeMae: string;
    DataNascimento: string;
    Genero: string;
    Telefones: TArray<THubTelefone>;
    Enderecos: TArray<THubEndereco>;
    Emails: TArray<THubEmail>;
  end;


function ConsultarCadastroPF(
  const ACpf, AToken: string;
  out APessoa: THubPessoaPF
): Boolean;

implementation

function ConsultarCadastroPF(
  const ACpf, AToken: string;
  out APessoa: THubPessoaPF
): Boolean;
var
  Http: TNetHTTPClient;
  Resp: string;
  Json, ResultObj: TJSONObject;
  Arr: TJSONArray;
  I: Integer;
begin
  Result := False;
  Http := TNetHTTPClient.Create(nil);
  try
    Resp := Http.Get(
      Format(
        'https://ws.hubdodesenvolvedor.com.br/v2/cadastropf/?cpf=%s&token=%s',
        [ACpf, AToken]
      )
    ).ContentAsString;

    Json := TJSONObject.ParseJSONValue(Resp) as TJSONObject;
    try
      if not Json.GetValue<Boolean>('status') then
        Exit;

      ResultObj := Json.GetValue<TJSONObject>('result');

      APessoa.CPF            := ResultObj.GetValue<string>('documento');
      APessoa.NomeCompleto   := ResultObj.GetValue<string>('nomeCompleto');
      APessoa.NomeMae        := ResultObj.GetValue<string>('nomeDaMae');
      APessoa.DataNascimento := ResultObj.GetValue<string>('dataDeNascimento');
      APessoa.Genero         := ResultObj.GetValue<string>('genero');

      // Telefones
      Arr := ResultObj.GetValue<TJSONArray>('listaTelefones');
      SetLength(APessoa.Telefones, Arr.Count);
      for I := 0 to Arr.Count - 1 do
        APessoa.Telefones[I].Telefone :=
          Arr.Items[I].GetValue<string>('telefoneComDDD');

      // Endereços
      Arr := ResultObj.GetValue<TJSONArray>('listaEnderecos');
      SetLength(APessoa.Enderecos, Arr.Count);
      for I := 0 to Arr.Count - 1 do
      begin
        APessoa.Enderecos[I].Logradouro  := Arr.Items[I].GetValue<string>('logradouro');
        APessoa.Enderecos[I].Numero      := Arr.Items[I].GetValue<string>('numero');
        APessoa.Enderecos[I].Complemento := Arr.Items[I].GetValue<string>('complemento');
        APessoa.Enderecos[I].Bairro      := Arr.Items[I].GetValue<string>('bairro');
        APessoa.Enderecos[I].Cidade      := Arr.Items[I].GetValue<string>('cidade');
        APessoa.Enderecos[I].UF           := Arr.Items[I].GetValue<string>('uf');
        APessoa.Enderecos[I].CEP          := Arr.Items[I].GetValue<string>('cep');
      end;

      // Emails
      Arr := ResultObj.GetValue<TJSONArray>('listaEmails');
      SetLength(APessoa.Emails, Arr.Count);
      for I := 0 to Arr.Count - 1 do
        APessoa.Emails[I].Email :=
          Arr.Items[I].GetValue<string>('enderecoEmail');

      Result := True;
    finally
      Json.Free;
    end;
  finally
    Http.Free;
  end;
end;

end.

