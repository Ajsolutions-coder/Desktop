unit UManCompactarArquivos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Buttons, System.Zip,
  Vcl.ExtCtrls;

type
  TfrmManCompactarArquivos = class(TForm)
    lbArquivosUtilizados: TLabel;
    lbArquivo: TLabel;
    lbTempoAproximado01: TLabel;
    lbTempoAproximado: TLabel;
    LabelArquivoZip: TLabel;
    sbArquivoZip: TSpeedButton;
    BtnCompactar: TButton;
    BtnDescompactar: TButton;
    lbListagem: TListBox;
    BtnRemover: TButton;
    BtnProcurar: TButton;
    pbTempoArquivo: TProgressBar;
    pbTempoAproximado: TProgressBar;
    EditArquivoZip: TEdit;
    chAbrirAposCompactacao: TCheckBox;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    tmrCompactar: TTimer;
    procedure BtnCompactarClick(Sender: TObject);
    procedure BtnProcurarClick(Sender: TObject);
    procedure BtnRemoverClick(Sender: TObject);
    procedure sbArquivoZipClick(Sender: TObject);
    procedure BtnDescompactarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tmrCompactarTimer(Sender: TObject);
  private
    { Private declarations }
    FBytesTotal, FBytesConcluido: Cardinal;
    procedure OnProgress(Sender: TObject; FileName: string; Header: TZipHeader; Position: Int64);
    function QuantidadeTotal: integer;
    function TamanhoArquivo(const AArquivo: string): integer;
    procedure ControlesEnabled;

  public
    { Public declarations }
  protected
    procedure DoCreate; override;

  end;

var
  frmManCompactarArquivos: TfrmManCompactarArquivos;

implementation

uses System.IOUtils, Vcl.FileCtrl, System.UITypes, ShellAPI;

{$R *.dfm}

{ TfrmManCompactarArquivos }

procedure TfrmManCompactarArquivos.BtnCompactarClick(Sender: TObject);
var
  lZipFile: TZipFile;
  lArquivo: string;
begin
  tmrCompactar.Enabled := False;
  FBytesConcluido := 0;
  FBytesTotal := QuantidadeTotal;
  lZipFile := TZipFile.Create;
  try
    //lZipFile.Open(SaveDialog.FileName, zmWrite);
    lZipFile.Open(EditArquivoZip.Text, zmWrite);
    lZipFile.OnProgress := OnProgress;
    for lArquivo in lbListagem.Items do
    begin
      lZipFile.Add(lArquivo);
      FBytesConcluido := FBytesConcluido + lZipFile.FileInfo[Pred(lZipFile.FileCount)].UncompressedSize;
    end;
  finally
    lZipFile.Free;
    Self.Close
  end;
end;

procedure TfrmManCompactarArquivos.BtnDescompactarClick(Sender: TObject);
var
  lUnZipper: TZipFile;
begin
  if OpenDialog.Execute then
  begin {Adicionar na listagem}
    lUnZipper := TZipFile.Create;
    try
      lUnZipper.Open(OpenDialog.FileName, zmRead);
      lUnZipper.ExtractAll(ExtractFilePath(EditArquivoZip.Text));
      lUnZipper.Close;
    finally
      FreeAndNil(lUnZipper);
    end;
  end;
end;

procedure TfrmManCompactarArquivos.BtnProcurarClick(Sender: TObject);
var
  lDirectory: string;
begin
  if OpenDialog.Execute then
  begin {Adicionar na listagem}
    for lDirectory in OpenDialog.Files do
      lbListagem.Items.Add(lDirectory);
    ControlesEnabled;
  end;
end;

procedure TfrmManCompactarArquivos.BtnRemoverClick(Sender: TObject);
begin
  lbListagem.Items.Delete(lbListagem.ItemIndex); {Remover da listagem}
  ControlesEnabled;
end;

procedure TfrmManCompactarArquivos.ControlesEnabled;
begin
  sbArquivoZip.Enabled := lbListagem.Count > 0;
  BtnCompactar.Enabled := sbArquivoZip.Enabled and (Trim(EditArquivoZip.Text) <> EmptyStr);

  BtnDescompactar.Enabled := sbArquivoZip.Enabled;
end;

procedure TfrmManCompactarArquivos.DoCreate;
begin
  inherited;

end;

procedure TfrmManCompactarArquivos.FormShow(Sender: TObject);
begin
  //BtnCompactarClick(Self);
  tmrCompactar.Enabled := True;
end;

procedure TfrmManCompactarArquivos.OnProgress(Sender: TObject; FileName: string;
  Header: TZipHeader; Position: Int64);
var
  lPercentualArquivo, lPercentualGeral: Real;
begin
  Application.ProcessMessages;
  lbArquivosUtilizados.Caption := ExtractFileName(FileName);

  lPercentualArquivo := Position / Header.UncompressedSize * 100;
  lbArquivo.Caption := FormatFloat('#.## %', lPercentualArquivo);
  pbTempoArquivo.Position := Trunc(lPercentualArquivo);


  lPercentualGeral := (FBytesConcluido + Position) / FBytesTotal * 100;
  lbTempoAproximado.Caption := FormatFloat('#.## %', lPercentualGeral);
  pbTempoAproximado.Position := Trunc(lPercentualGeral);
end;

function TfrmManCompactarArquivos.QuantidadeTotal: integer;
var
  lArquivo: string;
begin
  Result := 0;
  for lArquivo in lbListagem.Items do
    Result := Result + TamanhoArquivo(lArquivo);
end;

procedure TfrmManCompactarArquivos.sbArquivoZipClick(Sender: TObject);
begin
  SaveDialog.InitialDir := GetCurrentDir;
  if SaveDialog.Execute then
    EditArquivoZip.Text := SaveDialog.FileName;
  ControlesEnabled;
end;

function TfrmManCompactarArquivos.TamanhoArquivo(
  const AArquivo: string): integer;
var
  lStream: TFileStream;
begin
  lStream := TFileStream.Create(AArquivo, fmOpenRead);
  try
    Result := lStream.Size;
  finally
    lStream.Free;
  end;
end;

procedure TfrmManCompactarArquivos.tmrCompactarTimer(Sender: TObject);
begin
  if tmrCompactar.Enabled then
    BtnCompactarClick(Self);
end;

end.
