unit UClassDescompactar;

interface

uses
  Windows, Dialogs;

  Type
    TDescompactarWinrar = class
  private

    FExtensao: String;
    FPathDestino: String;
    FArquivoOriginal: String;
    FPathInstalacao: String;
    procedure SetArquivoOriginal(const Value: String);
    procedure SetPathDestino(const Value: String);
    procedure SetExtensao(const Value: String);
    procedure SetPathInstalacao(const Value: String);

    { private declarations }
    protected

    { protected declarations }
    public
    { public declarations }
    property PathDestino : String read FPathDestino write SetPathDestino;
    property Extensao : String read FExtensao write SetExtensao;
    property ArquivoOriginal : String read FArquivoOriginal write SetArquivoOriginal;
    property PathInstalacao : String read FPathInstalacao write SetPathInstalacao;
    procedure Descompactar;
  end;

implementation

{ TDescompactarWinrar }
procedure TDescompactarWinrar.Descompactar;
Var
  cmd : String;
begin
  Cmd := PathInstalacao + ' x ' + ArquivoOriginal + ' ' + Extensao + ' ' + PathDestino;
  WinExec( PAnsiChar(AnsiString(Cmd)), SW_HIDE);
end;

procedure TDescompactarWinrar.SetArquivoOriginal(const Value: String);
begin
  FArquivoOriginal := Value;
end;

procedure TDescompactarWinrar.SetPathDestino(const Value: String);
begin
  FPathDestino := Value;
end;

procedure TDescompactarWinrar.SetPathInstalacao(const Value: String);
begin
  FPathInstalacao := Value;
end;

procedure TDescompactarWinrar.SetExtensao(const Value: String);
begin
  FExtensao := Value;
end;

end.
