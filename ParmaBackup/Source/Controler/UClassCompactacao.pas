unit UClassCompactacao;

interface

uses
  System.SysUtils, System.IniFiles, Vcl.Forms, ShellApi, System.Zip, System.Classes, UPrincipalForm;

type

  TCompactacao = Class

    class var FInstance: TCompactacao;
    class function GetInstance: TCompactacao;

    // Função para obter o tamanho do arquivo informado no parâmetro
    function ObterTamanhoArquivo(const NomeArquivo: string): integer;
    // Função para obter o tamanho de todos os arquivos selecionados para compactação
    function ObterTamanhoTotalParaCompactacao(pArquivo: string): integer;
    // Evento que será associado ao OnProgress do TZipFile
    procedure EventoOnProgress(Sender: TObject; FileName: string; Header: TZipHeader; Position: Int64);
    //Compacta o arquivo
    function CompactaArquivo(pOrigem, pDestino: string): Boolean;

  var
    // Variável que armazena o total de bytes para compactar (tamanho de todos os arquivos)
    BytesParaCompactar: cardinal;
    // Variável que armazena a quantidade de bytes já compactados
    BytesProcessados: cardinal;
  End;


implementation

{ TCompactacao }

function TCompactacao.CompactaArquivo(pOrigem, pDestino: string): Boolean;
var
  ZipFile: TZipFile;
  Arquivo: string;
begin
  Result := False;

  BytesProcessados := 0;

  // Obtém o tamanho total para compactação (soma do tamanho de todos os arquivos)
  BytesParaCompactar := ObterTamanhoTotalParaCompactacao(pOrigem);

  // Cria uma instância da classe TZipFIle
  ZipFile := TZipFile.Create;
  try
    // Especifica o arquivo de destino selecionado pelo componente SaveDialog
    ZipFile.Open(pDestino, zmWrite);

    // Associa o evento OnProgress
    ZipFile.OnProgress := EventoOnProgress;

    ZipFile.Add(pOrigem);

    // Atualiza a variável que armazena a quantidade de bytes processados
    BytesProcessados := BytesProcessados +
      ZipFile.FileInfo[Pred(ZipFile.FileCount)].UncompressedSize;

    Result := True;

  finally
    // Libera o objeto da memória
    ZipFile.Free;
    frmPrincipalForm.pbStatus.Refresh;
  end;
end;

procedure TCompactacao.EventoOnProgress(Sender: TObject; FileName: string;
  Header: TZipHeader; Position: Int64);
var
  PorcentagemArquivo: real;
  PorcentagemGeral: real;
begin
  Application.ProcessMessages;

  // Calcula a porcentagem de conclusão do arquivo
  PorcentagemArquivo := Position / Header.UncompressedSize * 100;

  // Calcula a porcentagem de conclusão geral
  PorcentagemGeral := (BytesProcessados + Position) / BytesParaCompactar * 100;

  // Atualiza as barras de progresso de acordo com as porcentagens
  frmPrincipalForm.pbStatus.Position := Trunc(PorcentagemGeral);
end;

class function TCompactacao.GetInstance: TCompactacao;
begin
  if not Assigned(FInstance) then
    Finstance := TCompactacao.Create;
  Result := Finstance;
end;

function TCompactacao.ObterTamanhoArquivo(const NomeArquivo: string): integer;
var
  StreamArquivo: TFileStream;
begin
  // Cria uma instância da classe TFileStream em modo de leitura do arquivo
  StreamArquivo := TFileStream.Create(NomeArquivo, fmOpenRead);
  try
    // Obtém o tamanho do arquivo
    result := StreamArquivo.Size;
  finally
    // Libera o objeto da memória
    StreamArquivo.Free;
  end;
end;

function TCompactacao.ObterTamanhoTotalParaCompactacao(pArquivo: string): integer;
begin
  result := 0;
  result := ObterTamanhoArquivo(pArquivo);
end;

end.
