unit UBuscarFotosWeb;

interface

uses
  Winapi.Windows, Winapi.Messages, SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, Vcl.OleCtrls, SHDocVw, Vcl.Buttons, WinInet, JvExStdCtrls,
  JvListComb, JPEG, Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, Vcl.ComCtrls;

type
  TFrmBuscarFotosWeb = class(TForm)
    WebBrowser: TWebBrowser;
    ImageList1: TImageList;
    ListView1: TListView;
    Label1: TLabel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    Label2: TLabel;
    ProgressBar1: TProgressBar;
    procedure ListView1DblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure WebBrowserDocumentComplete(ASender: TObject;
      const pDisp: IDispatch; const URL: OleVariant);
    procedure WebBrowserDownloadBegin(Sender: TObject);
    procedure WebBrowserProgressChange(ASender: TObject;
      Progress, ProgressMax: Integer);
  private
    FDownCount: Integer;
    function DownloadArquivo(const AOrigem, ADestino: String): Boolean;
    function ListarArquivos(const Mascara: string; Lista: TStrings;
      const IncluirCaminho, IncluirDiretorios, IncluirPontos: Boolean): Integer;
    procedure LimparArquivos;

    { Private declarations }
  public
    procedure CarregarFotos(busca: string);
    { Public declarations }
  end;

var
  FrmBuscarFotosWeb: TFrmBuscarFotosWeb;

implementation

uses UManProduto, UDMProduto;

{$R *.dfm}

procedure TFrmBuscarFotosWeb.BitBtn1Click(Sender: TObject);
begin
  LimparArquivos;
  close;
end;

procedure TFrmBuscarFotosWeb.CarregarFotos(busca: string);
var
  vInd: Integer;
  vSource: String;
  i: Integer;
  s1: TStringList;
  JPG: TJPegImage;
  bmp: TBitmap;
  ConsultaEndereco, consulta: string;
begin

  FDownCount := 0;

  consulta := busca;
  ConsultaEndereco := 'https://www.google.com/search?q=' + trim(consulta) +
    '&hl=pt-BR&sxsrf=ALeKk02HpVirjtMasVBtnrP9OlJii_jDOA:1623332762185&source=lnms&tbm=isch&sa=X&ved=2ahUKEwjgqZHlmY3xAhUqHrkGHUbNCqUQ_AUoAnoECAIQBA&biw=1920&bih=937';
  WebBrowser.Navigate(ConsultaEndereco);

end;

function TFrmBuscarFotosWeb.DownloadArquivo(const AOrigem,
  ADestino: String): Boolean;
const
  BufferSize = 2048;
var
  hSession, hURL: HInternet;
  Buffer: array [1 .. BufferSize] of Byte;
  BufferLen: DWORD;
  f: File;
  sAppName: string;
begin
  Result := False;
  sAppName := ExtractFileName(Application.ExeName);
  hSession := InternetOpen(PChar(sAppName), INTERNET_OPEN_TYPE_PRECONFIG,
    nil, nil, 0);
  try
    hURL := InternetOpenURL(hSession, PChar(AOrigem), nil, 0, 0, 0);
    try
      if Assigned(hURL) then
      begin
        AssignFile(f, ADestino);
        Rewrite(f, 1);
        repeat
          InternetReadFile(hURL, @Buffer, SizeOf(Buffer), BufferLen);
          BlockWrite(f, Buffer, BufferLen)
        until BufferLen = 0;
        CloseFile(f);
        Result := True;
      end;
    finally
      InternetCloseHandle(hURL);
    end
  finally
    InternetCloseHandle(hSession);
  end
end;

procedure TFrmBuscarFotosWeb.LimparArquivos;
var
  i: Integer;
  s1: TStringList;
begin
  s1 := TStringList.Create;

  if not fileexists(ExtractFilePath(Application.ExeName) + '\imagens') then
    CreateDir(ExtractFilePath(Application.ExeName) + '\imagens');

  if ListarArquivos(ExtractFilePath(Application.ExeName) + '\imagens' +
    '\*.jpg', s1, True, True, True) > 0 then
    for i := 0 to Pred(s1.Count) do
    begin
      try
        if fileexists(s1[i]) then
          deleteFile(s1[i]);
      except

      end;
      // ShowMessage(s1[i]);
    end;
  s1.Free;
end;

function TFrmBuscarFotosWeb.ListarArquivos(const Mascara: string;
  Lista: TStrings; const IncluirCaminho, IncluirDiretorios,
  IncluirPontos: Boolean): Integer;
var
  i: Integer;
  s: string;

  procedure ListarArquivosPath(const Mascara: string; Lista: TStrings;
    const IncluirCaminho, IncluirDiretorios, IncluirPontos: Boolean);
  var
    DirInfo: TSearchRec;
    i: Integer;
  begin
    i := FindFirst(Mascara, faAnyFile, DirInfo);
    while i = 0 do
    begin
      if (IncluirDiretorios or ((DirInfo.Attr and faDirectory) <> faDirectory))
        and (IncluirPontos or ((DirInfo.Name <> '.') and (DirInfo.Name <> '..'))
        ) and ((DirInfo.Attr and faVolumeID) <> faVolumeID) then
        if IncluirCaminho then
          Lista.add(ExtractFilePath(Mascara) + DirInfo.Name)
        else
          Lista.add(DirInfo.Name);
      i := FindNext(DirInfo);
    end;
    SysUtils.FindClose(DirInfo);
  end;

begin
  Result := Lista.Count;

  if Pos(';', Mascara) = 0 then
    ListarArquivosPath(Mascara, Lista, IncluirCaminho, IncluirDiretorios,
      IncluirPontos)
  else
    for i := 1 to Length(Mascara) do
    begin
      if Mascara[i] <> ';' then
        s := s + Mascara[i];
      if (Mascara[i] = ';') or (i = Length(Mascara)) then
      begin
        ListarArquivosPath(s, Lista, IncluirCaminho, IncluirDiretorios,
          IncluirPontos);
        s := '';
      end;
    end;

  Result := Lista.Count - Result;
end;

procedure TFrmBuscarFotosWeb.ListView1DblClick(Sender: TObject);
begin

  try
    DMProduto.fdqryTB_PRODUTOPRD_IMAGEM.LoadFromFile
      (ListView1.Items.Item[ListView1.ItemIndex].caption);
  except
    ShowMessage('Erro ao carregar imagems!');
  end;

  LimparArquivos;

  close;

end;

procedure TFrmBuscarFotosWeb.WebBrowserDocumentComplete(ASender: TObject;
  const pDisp: IDispatch; const URL: OleVariant);
var
  vInd: Integer;
  vSource: String;
  i: Integer;
  s1: TStringList;
  JPG: TJPegImage;
  bmp: TBitmap;
  ConsultaEndereco, consulta: string;
  Item: TListItem;
begin
  Dec(FDownCount);
  ProgressBar1.Position := 0;

  for vInd := 0 to WebBrowser.OleObject.Document.Images.Length - 1 do
  begin
    vSource := WebBrowser.OleObject.Document.Images.Item(vInd).Src;
    if (vSource <> '') then
    begin
      DownloadArquivo(vSource, ExtractFilePath(Application.ExeName) +
        '\imagens\Imagem' + IntToStr(vInd) + '.jpg');
    end;
  end;

  s1 := TStringList.Create;
  ImageList1.Clear;
  ListView1.Items.Clear;
  ListView1.Items.BeginUpdate;

  JPG := TJPegImage.Create;
  bmp := TBitmap.Create;

  try
    if ListarArquivos(ExtractFilePath(Application.ExeName) + '\imagens' +
      '\*.jpg', s1, True, True, True) > 0 then
      for i := 0 to Pred(s1.Count) do
      begin
        try
          JPG.LoadFromFile(s1[i]);
          bmp.Assign(JPG);
          bmp.Height := 200;
          bmp.Width := 200;
          Item := ListView1.Items.add;
          Item.imageindex := ImageList1.add(bmp, bmp);
          Item.caption := s1[i];
          Application.ProcessMessages;
        except

        end;

      end;

  finally
    s1.Free;
    Item.Free;
    ListView1.Items.EndUpdate;
    JPG.Free;
    bmp.Free;

  end;

end;

procedure TFrmBuscarFotosWeb.WebBrowserDownloadBegin(Sender: TObject);
begin
  Inc(FDownCount);
  ProgressBar1.Position := 0;
end;

procedure TFrmBuscarFotosWeb.WebBrowserProgressChange(ASender: TObject;
  Progress, ProgressMax: Integer);
begin
  if (ProgressMax <> 0) and (Progress <> 0) and (FDownCount <> 0) then

  begin
    ProgressBar1.Position := Trunc(Progress / ProgressMax) * 100;
    ProgressBar1.Update;
    Sleep(100);
    Application.ProcessMessages;
  end;
end;

end.
