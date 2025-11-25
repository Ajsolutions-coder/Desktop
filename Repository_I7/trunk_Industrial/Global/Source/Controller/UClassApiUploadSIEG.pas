unit UClassApiUploadSIEG;

interface

uses
  System.SysUtils, System.Classes,
  System.Net.URLClient,            // TNetHeaders, TNameValuePair
  System.Net.HttpClient,
  System.Net.HttpClientComponent;

type
  TApiUpload = class
  private
    FHttp: TNetHTTPClient;
    FBaseURL: string;
    FToken: string;
    function DoUpload(const AFilePath, ARelativePath, AContentType: string): string;
  public
    constructor Create(const ABaseURL, ABearerToken: string = '');
    destructor Destroy; override;

    function UploadXML(const AFilePath, ARelativePath: string = '/uploadXML'): string;
    function UploadPDF(const AFilePath, ARelativePath: string = '/uploadPDF'): string;
  end;

implementation

{ TApiUpload }

constructor TApiUpload.Create(const ABaseURL, ABearerToken: string);
begin
  inherited Create;
  FHttp := TNetHTTPClient.Create(nil);
  FBaseURL := ABaseURL.TrimRight(['/']);  // evita // na URL
  FToken := ABearerToken;
end;

destructor TApiUpload.Destroy;
begin
  FHttp.Free;
  inherited;
end;

function TApiUpload.DoUpload(const AFilePath, ARelativePath, AContentType: string): string;
var
  Resp: IHTTPResponse;
  Stream: TFileStream;
  Headers: TNetHeaders;
  URL: string;
begin
  if not FileExists(AFilePath) then
    raise Exception.Create('Arquivo não encontrado: ' + AFilePath);

  URL := FBaseURL + ARelativePath;

  // Definição dos headers
  SetLength(Headers, 1 + Ord(FToken <> ''));
  Headers[0] := TNameValuePair.Create('Content-Type', AContentType);
  if FToken <> '' then
    Headers[High(Headers)] := TNameValuePair.Create('Authorization', 'Bearer ' + FToken);

  // Upload
  Stream := TFileStream.Create(AFilePath, fmOpenRead or fmShareDenyWrite);
  try
    // Se o overload não existir, use CustomHeaders e Post simples
    try
      Resp := FHttp.Post(URL, Stream, nil, Headers);
    except
      FHttp.CustomHeaders := Headers;
      Resp := FHttp.Post(URL, Stream);
    end;

    if (Resp.StatusCode >= 200) and (Resp.StatusCode < 300) then
      Result := Resp.ContentAsString()
    else
      raise Exception.CreateFmt('Erro no upload: %d - %s'#13#10'%s',
        [Resp.StatusCode, Resp.StatusText, Resp.ContentAsString()]);
  finally
    Stream.Free;
  end;
end;

function TApiUpload.UploadXML(const AFilePath, ARelativePath: string): string;
begin
  Result := DoUpload(AFilePath, ARelativePath, 'application/xml');
end;

function TApiUpload.UploadPDF(const AFilePath, ARelativePath: string): string;
begin
  Result := DoUpload(AFilePath, ARelativePath, 'application/pdf');
end;


//COMO CHAMAR A API NO PROJETO
//uses UApiUploadExemplo;
//
//procedure TForm1.Button1Click(Sender: TObject);
//var
//  Api: TApiUpload;
//  Ret: string;
//begin
//  Api := TApiUpload.Create('https://sua-base-url-aqui', 'SEU_TOKEN_OPCIONAL');
//  try
//    Ret := Api.UploadXML('C:\Notas\exemplo.xml', '/upload'); // ajuste a rota real
//    ShowMessage('OK: ' + Ret);
//  except
//    on E: Exception do
//      ShowMessage(E.Message);
//  end;
//  Api.Free;
//end;
end.

