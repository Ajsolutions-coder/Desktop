unit UAtualizacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, dxGDIPlusClasses,
  Vcl.StdCtrls, Vcl.ComCtrls, IdComponent, IdTCPConnection, IdTCPClient, IdHTTP,
  IdBaseComponent, IdAntiFreezeBase, Vcl.IdAntiFreeze, Vcl.Buttons, ConverterDMP2GDI,
  ShellApi, LZExpand;

type
  TfrmPrincipal = class(TForm)
    pnlFundo: TPanel;
    pnl1: TPanel;
    imgLogo: TImage;
    img1: TImage;
    lblAtualizacao: TLabel;
    idAntiFreeze: TIdAntiFreeze;
    idHttp: TIdHTTP;
    pbProgresso: TProgressBar;
    pnl2: TPanel;
    lblStatus: TLabel;
    btnCancelar: TBitBtn;
    btnFechar: TBitBtn;
    dlgSave: TSaveDialog;
    tmrTempo: TTimer;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure idHttpWorkBegin(ASender: TObject; AWorkMode: TWorkMode;
      AWorkCountMax: Int64);
    procedure idHttpWork(ASender: TObject; AWorkMode: TWorkMode;
      AWorkCount: Int64);
    procedure idHttpWorkEnd(ASender: TObject; AWorkMode: TWorkMode);
    procedure FormShow(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure tmrTempoTimer(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarIni;
    function RetornaPorcentagem(pValorMaximo, pValorAtual: real): string;
    function RetornaKiloBytes(pValorAtual: real): string;
    procedure BaixarAtualizacao();
    procedure BaixarVersao();
    function RetornaVersaoAtualizacao(): Integer;
    procedure PodeDescompactarAtualizacao();
    procedure CopyFile(Const sourcefilename, targetfilename: String);
  public
    { Public declarations }
  end;

var
  frmPrincipal: TfrmPrincipal;
  vUrlDonwnload, vWinRar, vExe: string;

implementation

uses
  UClassIni, UManConfiguracao, UClassDescompactar;

{$R *.dfm}

procedure TfrmPrincipal.BaixarAtualizacao;
var
  fileDownload : TFileStream;
  vDestino: string;
begin
  vDestino := ExtractFilePath(Application.ExeName) + '\Atualizacao\Atualizacao.rar';
  fileDownload := TFileStream.Create(vDestino, fmCreate);
  try
    pbprogresso.Visible := True;
    lblStatus.Visible   := True;
    IdHTTP.Get(vUrlDonwnload + 'Atualizacao.rar', fileDownload);
  finally
    FreeAndNil(fileDownload);
  end;
end;

procedure TfrmPrincipal.BaixarVersao;
var
  fileDownload : TFileStream;
  vDestino, vCaminhoEXE, vCopiaOrigem, vCopiaDestino: string;
  vVersaoSistema, vVersaoAtualizacao: Integer;
  vStatus: Boolean;
begin
  tmrTempo.Enabled := False;

  //Informo caminho para download
  vDestino := ExtractFilePath(Application.ExeName) + '\Atualizacao\Versao.txt';

  fileDownload := TFileStream.Create(vDestino, fmCreate);
  try
    pbprogresso.Visible := True;
    lblStatus.Visible   := True;
    IdHTTP.Get(vUrlDonwnload + 'Versao.txt', fileDownload);
  finally
    FreeAndNil(fileDownload);
  end;

  //Seto o caminho do arquivo do sistema que quero atualizar
  vCaminhoEXE := ExtractFilePath(Application.ExeName) + vExe;

  if FileExists(vCaminhoEXE) then
  begin
    //Apago exe da versão anterior
    if FileExists(ExtractFilePath(Application.ExeName) + 'Atualizacao\' + vExe) then
      vStatus := DeleteFile(ExtractFilePath(Application.ExeName) + 'Atualizacao\' + vExe);
    //Pego a versão do aquivo de atualizacao
    vVersaoAtualizacao := RetornaVersaoAtualizacao;
    //Pego a versão do sistema principal
    vVersaoSistema := UClassIni.VerifiarVersaoSistema(vCaminhoEXE);
    //Verifico se a versão baixada é maior que a atual
    if (vVersaoAtualizacao > vVersaoSistema) then
    begin
      lblAtualizacao.Caption := 'Atualizando o Sistema... Aguarde!';
      lblAtualizacao.Refresh;
      BaixarAtualizacao;

      lblAtualizacao.Caption := 'Descompactando atualização.';
      lblAtualizacao.Refresh;

      //executa a descompactação no diretório criado
      PodeDescompactarAtualizacao;

      lblAtualizacao.Caption := 'Atualização descompactada com sucesso.';
      lblAtualizacao.Refresh;
      Sleep(2000);

      vCopiaOrigem := ExtractFilePath(Application.ExeName) + 'Atualizacao\' + vExe;
      vCopiaDestino := ExtractFilePath(Application.ExeName) + vExe;

      if FileExists(ExtractFilePath(Application.ExeName) + 'Principal.Exe') then
        vStatus := DeleteFile(ExtractFilePath(Application.ExeName) + vExe);

      CopyFile(vCopiaOrigem, vCopiaDestino);

      lblAtualizacao.Caption := 'Copiando atualização.';
      lblAtualizacao.Refresh;
      Sleep(2000);
      lblAtualizacao.Caption := 'Sistema atualizado com sucesso.';
      lblAtualizacao.Refresh;
    end;
  end;

  //Chamo o exe do sistema
  ShellExecute(Handle,
               'open',
               pchar(ExtractFilePath(Application.ExeName) + vExe),
               nil,
               nil,
               sw_show);

  Application.Terminate;
end;

procedure TfrmPrincipal.btnCancelarClick(Sender: TObject);
begin
  IdHTTP.Disconnect;
end;

procedure TfrmPrincipal.btnConfiguracaoClick(Sender: TObject);
begin
  Application.CreateForm(TfrmManConfiguracao, frmManConfiguracao);
  try
    frmManConfiguracao.ShowModal;
  finally
    FreeAndNil(frmManConfiguracao);
    CarregarIni;
  end;
end;

procedure TfrmPrincipal.btnFecharClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.CarregarIni;
var
  vConfigIni: TConfigIni;
begin
  tmrTempo.Enabled := False;
  vConfigIni := UClassIni.CarregarConfiguracao;
  try
    vUrlDonwnload := vConfigIni.pUrl;
    vWinRar := vConfigIni.pWinRar;
    vExe := vConfigIni.pExe;
  finally
    FreeAndNil(vConfigIni);
    tmrTempo.Enabled := True;
  end;
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  lblAtualizacao.Caption := 'Verificando se há atualização... Aguarde!';
  lblAtualizacao.Refresh;
  CarregarIni;
  if (vUrlDonwnload = EmptyStr) then
    btnConfiguracaoClick(Self);
end;

procedure TfrmPrincipal.idHttpWork(ASender: TObject; AWorkMode: TWorkMode;
  AWorkCount: Int64);
begin
  pbProgresso.Position := AWorkCount;
  lblStatus.Caption    := 'Baixando ... ' + RetornaKiloBytes(AWorkCount);
  frmPrincipal.Caption := 'Download em ... ' + RetornaPorcentagem(pbprogresso.Max, AWorkCount);
end;

procedure TfrmPrincipal.idHttpWorkBegin(ASender: TObject; AWorkMode: TWorkMode;
  AWorkCountMax: Int64);
begin
  pbProgresso.Max := AWorkCountMax;
end;

procedure TfrmPrincipal.idHttpWorkEnd(ASender: TObject; AWorkMode: TWorkMode);
begin
  pbProgresso.Position := 0;
  frmPrincipal.Caption := 'Finalizado ...';
  lblStatus.Caption    := 'Download Finalizado ...';
  pbProgresso.Visible  := false;
end;

procedure TfrmPrincipal.CopyFile(Const sourcefilename, targetfilename: String);
Var
  S, T: TFileStream;
Begin
  S := TFileStream.Create( sourcefilename, fmOpenRead );
  try
    T := TFileStream.Create( targetfilename, fmOpenWrite or fmCreate );
    try
      T.CopyFrom(S, S.Size ) ;
    finally
      T.Free;
    end;
  finally
    S.Free;
  end;
end;


procedure TfrmPrincipal.PodeDescompactarAtualizacao;
Var
  DescompactarWinrar :TDescompactarWinrar;
  vArquivoOriginal, vExtensao, vDestino: string;
begin
  vArquivoOriginal := ExtractFilePath(Application.ExeName) + 'Atualizacao\Atualizacao.rar';
  vExtensao := '*.exe';
  vDestino := ExtractFilePath(Application.ExeName) + 'Atualizacao';
  Try
    DescompactarWinrar := TDescompactarWinrar.Create;
    with DescompactarWinrar do
    begin
      ArquivoOriginal := vArquivoOriginal;
      Extensao := vExtensao;
      PathDestino := vDestino;
      PathInstalacao := vWinRar;
      Descompactar;
    end;
  Finally
    FreeAndNil(DescompactarWinrar);
  end;
end;

function TfrmPrincipal.RetornaKiloBytes(pValorAtual: real): string;
var
  vResultado : real;
begin
  vResultado := ((pValorAtual / 1024) / 1024);
  Result    := FormatFloat('0.000 KBs', vResultado);
end;

function TfrmPrincipal.RetornaPorcentagem(pValorMaximo,
  pValorAtual: real): string;
var
  vResultado: Real;
begin
  vResultado := ((pValorAtual * 100) / pValorMaximo);
  Result    := FormatFloat('0%', vResultado);
end;


function TfrmPrincipal.RetornaVersaoAtualizacao: Integer;
var
  vArquivo: TextFile; { declarando a variável "arq" do tipo arquivo texto }
  vLinha: string;
begin
  AssignFile(vArquivo, ExtractFilePath(Application.ExeName) + '\Atualizacao\Versao.txt');

  {$I-}         // desativa a diretiva de Input
  Reset(vArquivo);   // [ 3 ] Abre o arquivo texto para leitura
  {$I+}         // ativa a diretiva de Input

  while (not eof(vArquivo)) do
  begin
    readln(vArquivo, vLinha); // [ 6 ] Lê uma linha do arquivo
  end;

  CloseFile(vArquivo); // [ 8 ] Fecha o arquivo texto aberto

  Result := StrToIntDef(StringReplace(vLinha, '.', '', [rfReplaceAll, rfIgnoreCase]), 0);
end;

procedure TfrmPrincipal.tmrTempoTimer(Sender: TObject);
var
  vPastaAtualizacao: string;
begin
  //Alimento a variavel
  vPastaAtualizacao := ExtractFilePath(Application.ExeName) + 'Atualizacao';
  //cria um diretório de teste para descompactarmos
  if not DirectoryExists(vPastaAtualizacao) then
    MkDir(vPastaAtualizacao);
  if FileExists(ExtractFilePath(Application.ExeName) + '\Atualizacao.ini') then
    BaixarVersao;
end;

end.
