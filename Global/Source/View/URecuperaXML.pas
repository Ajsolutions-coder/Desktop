unit URecuperaXML;

interface

uses UrlMon, MSHtml, pcnAuxiliar,
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, OleCtrls, SHDocVw, ExtCtrls, ComCtrls, WinInet, Menus,
  Vcl.Buttons, Vcl.Mask, ActiveX, Vcl.Imaging.jpeg;


type
  TFrmRecuperaXML = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Memo2: TMemo;
    Panel1: TPanel;
    WBXML: TWebBrowser;
    tsSefaz: TTabSheet;
    pnl6: TPanel;
    WebBrowser1: TWebBrowser;
    pnl1: TPanel;
    pnlSefaz: TPanel;
    lblStatus: TLabel;
    pbConectandoSefaz: TProgressBar;
    pnlDados: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCaptcha: TEdit;
    medtChaveNFe: TMaskEdit;
    pnlBtnImportar: TPanel;
    btnPegarHTML: TButton;
    btnNovaConsulta: TButton;
    btnGerarXML: TButton;
    pnlCaptcha: TPanel;
    lbl3: TLabel;
    btnImportar: TBitBtn;
    imgCaptcha: TImage;
    procedure btnPegarHTMLClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNovaConsultaClick(Sender: TObject);
    procedure btnGerarXMLClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
    procedure lbl3Click(Sender: TObject);
    procedure WebBrowser1DocumentComplete(ASender: TObject; const pDisp: IDispatch; const URL: OleVariant);
    procedure WebBrowser1ProgressChange(ASender: TObject; Progress, ProgressMax: Integer);
    procedure BitBtn1Click(Sender: TObject);
    procedure medtChaveNFeKeyPress(Sender: TObject; var Key: Char);
    procedure edtCaptchaKeyPress(Sender: TObject; var Key: Char);
    procedure medtChaveNFeEnter(Sender: TObject);
    procedure medtChaveNFeExit(Sender: TObject);
    procedure edtCaptchaEnter(Sender: TObject);
    procedure edtCaptchaExit(Sender: TObject);
    procedure medtChaveNFeChange(Sender: TObject);
  private
    { Private declarations }
    function DownloadFile(SourceFile, DestFile: string): Boolean;
    function StripHTML(S: string): string;
    procedure DeleteIECache;
    procedure PegarHTML;
    procedure GeraXml;
    procedure NovaConsulta;
    Function DeleteChar(const Ch: Char; const S: string): string;
    procedure MostrarImagem;
  public
    { Public declarations }
    vgChaveNfe: AnsiString;
    FPath: string;
  end;

var
  FrmRecuperaXML: TFrmRecuperaXML;

implementation

uses ACBrHTMLtoXML;

{$R *.dfm}


function TFrmRecuperaXML.DeleteChar(const Ch: Char; const S: string): string;

var

  Posicao: integer;

begin

  Result := S;

  Posicao := Pos(Ch, Result);

  while Posicao > 0 do

  begin

    Delete(Result, Posicao, 1);

    Posicao := Pos(Ch, Result);

  end;

end;

procedure TFrmRecuperaXML.DeleteIECache;
var
  lpEntryInfo: PInternetCacheEntryInfo;
  hCacheDir: LongWord;
  dwEntrySize: LongWord;
begin { DeleteIECache }
  dwEntrySize := 0;

  FindFirstUrlCacheEntry(nil, TInternetCacheEntryInfo(nil^), dwEntrySize);

  GetMem(lpEntryInfo, dwEntrySize);

  if dwEntrySize>0 then
    lpEntryInfo^.dwStructSize := dwEntrySize;

  hCacheDir := FindFirstUrlCacheEntry(nil, lpEntryInfo^, dwEntrySize);

  if hCacheDir<>0 then
  begin
    repeat
      DeleteUrlCacheEntry(lpEntryInfo^.lpszSourceUrlName);
      FreeMem(lpEntryInfo, dwEntrySize);
      dwEntrySize := 0;
      FindNextUrlCacheEntry(hCacheDir, TInternetCacheEntryInfo(nil^), dwEntrySize);
      GetMem(lpEntryInfo, dwEntrySize);
      if dwEntrySize>0 then
        lpEntryInfo^.dwStructSize := dwEntrySize;
    until not FindNextUrlCacheEntry(hCacheDir, lpEntryInfo^, dwEntrySize)
  end; { hCacheDir<>0 }
  FreeMem(lpEntryInfo, dwEntrySize);

  FindCloseUrlCache(hCacheDir)
end; { DeleteIECache }


function TFrmRecuperaXML.DownloadFile(SourceFile, DestFile: string): Boolean;
const BufferSize = 1024;
var
  hSession, hURL: HInternet;
  Buffer: array[1..BufferSize] of Byte;
  BufferLen: DWORD;
  f: File;
  sAppName: string;
begin
 sAppName := ExtractFileName(Application.ExeName);
 hSession := InternetOpen(PChar(sAppName),INTERNET_OPEN_TYPE_PRECONFIG,nil, nil, 0);
 try
   hURL := InternetOpenURL(hSession,PChar(SourceFile),nil,0,0,0);
   try
     AssignFile(f, DestFile);
     Rewrite(f,1);
     repeat
       InternetReadFile(hURL, @Buffer,SizeOf(Buffer), BufferLen);
       BlockWrite(f, Buffer, BufferLen)
     until BufferLen = 0;
     CloseFile(f);
     Result := True;
   finally
     InternetCloseHandle(hURL)
   end
 finally
   InternetCloseHandle(hSession)
 end;
end;
procedure TFrmRecuperaXML.edtCaptchaEnter(Sender: TObject);
begin
   // verificar o camponente
   if (Sender is TEdit) then   // mudar a cor do componente
      TEdit(Sender).Color := clInfoBk;
end;

procedure TFrmRecuperaXML.edtCaptchaExit(Sender: TObject);
begin
   // verificar o camponente
   if (Sender is TEdit) then   // mudar a cor do componente
      TEdit(Sender).Color:=clWindow;
end;

procedure TFrmRecuperaXML.edtCaptchaKeyPress(Sender: TObject; var Key: Char);
begin
   If key = #13 then begin
      SelectNext(ActiveControl,true,true);
      key := #0;
   end;
end;

procedure TFrmRecuperaXML.medtChaveNFeChange(Sender: TObject);
begin
   if Length(medtChaveNFe.Text) = 108 Then
      edtCaptcha.SetFocus;
end;

procedure TFrmRecuperaXML.medtChaveNFeEnter(Sender: TObject);
begin
   // verificar o camponente
   if (Sender is TEdit) then   // mudar a cor do componente
      TEdit(Sender).Color := clInfoBk;
end;

procedure TFrmRecuperaXML.medtChaveNFeExit(Sender: TObject);
begin
   // verificar o camponente
   if (Sender is TEdit) then   // mudar a cor do componente
      TEdit(Sender).Color:=clWindow;
end;

procedure TFrmRecuperaXML.medtChaveNFeKeyPress(Sender: TObject; var Key: Char);
begin
   If key = #13 then begin
      SelectNext(ActiveControl,true,true);
      key := #0;
   end;
end;

{begin
  try
    Result := UrlDownloadToFile(nil, PChar(SourceFile), PChar(DestFile), 0,
      nil) = 0;
  except
    Result := False;
  end;
end;   }

function TFrmRecuperaXML.StripHTML(S: string): string;
var
  TagBegin, TagEnd, TagLength: integer;
begin
  TagBegin := Pos( '<', S);      // search position of first <

  while (TagBegin > 0) do begin  // while there is a < in S
    TagEnd    := Pos('>', S);              // find the matching >
    TagLength := TagEnd - TagBegin + 1;
    Delete(S, TagBegin, TagLength);     // delete the tag
    TagBegin := Pos( '<', S);            // search for next <
  end;

  Result := S;                   // give the result
end;

procedure TFrmRecuperaXML.btnPegarHTMLClick(Sender: TObject);
begin
  PegarHTML;
end;

procedure TFrmRecuperaXML.PegarHTML;
begin

  if Length(vgChaveNFe) < 44 Then

     begin
        MessageDlg('A Chave digitada não contém 44 caracteres! Verifique.',mtError,[mbok],0);
        medtChaveNFe.SetFocus;
        exit;
     end;

  if not ValidarChave('NFe'+vgChaveNFe) then

     begin
        MessageDlg('A Chave digitada é Inválida! Verifique.',mtError,[mbok],0);
        medtChaveNFe.SetFocus;
        exit;
     end;

  if trim(edtCaptcha.Text) = '' then

     begin
        MessageDlg('Digite o valor da imagem.',mtError,[mbok],0);
        edtCaptcha.SetFocus;
        exit;
     end;

  Memo2.Lines.Clear;
  btnImportar.Enabled         := False;
  btnPegarHTML.Enabled    := False;
  btnNovaConsulta.Enabled := False;
  btnGerarXML.Enabled     := False;
  try
     WebBrowser1.OleObject.Document.all.Item('ctl00$ContentPlaceHolder1$txtChaveAcessoCompleta', 0).value := vgChaveNFe;
     WebBrowser1.OleObject.Document.all.Item('ctl00$ContentPlaceHolder1$txtCaptcha', 0).value := edtCaptcha.Text;
     WebBrowser1.OleObject.Document.all.Item('ctl00$ContentPlaceHolder1$btnConsultar', 0).click;
  except
     btnNovaConsulta.Enabled := True;
     raise;
  end;
  PageControl1.ActivePageIndex := 0;
end;

procedure TFrmRecuperaXML.FormCreate(Sender: TObject);
begin
  NovaConsulta;
end;

procedure TFrmRecuperaXML.WebBrowser1DocumentComplete(ASender: TObject;
  const pDisp: IDispatch; const URL: OleVariant);
var
  k, i: Integer;
  Source: string;
  textoNFe : IHTMLDocument2;
begin
  Application.ProcessMessages;
  if WebBrowser1.LocationURL = 'http://www.nfe.fazenda.gov.br/portal/consulta.aspx?tipoConsulta=completa&tipoConteudo=XbSeqxE8pl8=' then
  begin
//    for k := 0 to WebBrowser1.OleObject.Document.Images.Length - 1 do
//     begin
//       Source := WebBrowser1.OleObject.Document.Images.Item(k).Src;
//       if (Source = 'http://www.nfe.fazenda.gov.br/scripts/srf/intercepta/captcha.aspx?opt=image') then
//       begin
//         dest := ExtractFilePath(ParamStr(0)) + 'captcha.gif';
//         DownloadFile(Source, dest);
//       end;
//     end;
//     ImgCaptcha.Picture.LoadFromFile(dest);
    MostrarImagem;
    btnPegarHTML.Enabled := True;
  end
  else if WebBrowser1.LocationURL = 'https://www.nfe.fazenda.gov.br/portal/visualizacaoNFe/completa/Default.aspx' then
  begin
    WebBrowser1.Navigate('https://www.nfe.fazenda.gov.br/PORTAL/visualizacaoNFe/completa/impressao.aspx');
  end
  else if WebBrowser1.LocationURL = 'http://www.nfe.fazenda.gov.br/portal/consultaCompleta.aspx?tipoConteudo=XbSeqxE8pl8=' then
  begin
    textoNFe := WebBrowser1.Document as IHTMLDocument2;
    repeat
      Application.ProcessMessages;
    until Assigned(textoNFe.body);
    Memo2.Lines.Text := StripHTML(textoNFe.body.innerHTML);
    Memo2.Lines.Text := StringReplace(Memo2.Lines.Text,'&nbsp;','',[rfReplaceAll, rfIgnoreCase]);

    i := 0;
    while i < memo2.Lines.Count-1 do
    begin
      if trim(Memo2.Lines[i]) = '' then
      begin
        Memo2.Lines.Delete(i);
        i := i - 1;
      end;
      if pos('function',Memo2.lines[i])>0 then
      begin
        Memo2.Lines.Delete(i);
        i := i - 1;
      end;
      if pos('document',Memo2.lines[i])>0 then
      begin
        Memo2.Lines.Delete(i);
        i := i - 1;
      end;
      if pos('{',Memo2.lines[i])>0 then
      begin
        Memo2.Lines.Delete(i);
        i := i - 1;
      end;
      if pos('}',Memo2.lines[i])>0 then
      begin
        Memo2.Lines.Delete(i);
        i := i - 1;
      end;

      i := i + 1;
    end;
    ImgCaptcha.Picture      := nil;
    btnGerarXML.Enabled := True;
    GeraXml;

  end
  else if WebBrowser1.LocationURL = 'https://www.nfe.fazenda.gov.br/portal/inexistente_completa.aspx' then
  begin
    MessageDlg('NF-e INEXISTENTE na base nacional, favor consultar esta NF-e no site da SEFAZ de origem.',mtError,[mbok],0);
    ImgCaptcha.Picture          := nil;
    btnGerarXML.Enabled     := True;
    btnNovaConsulta.Enabled := True;
  end
  else
  begin
    MessageDlg('Sem conexão com a SEFAZ. Erro carregando URL: ' + WebBrowser1.LocationURL ,mtError,[mbok],0);
    ImgCaptcha.Picture          := nil;
    btnGerarXML.Enabled     := True;
    btnNovaConsulta.Enabled := True;
  end;
  PageControl1.ActivePage := tsSefaz;
  medtChaveNFe.SetFocus;
end;

procedure TFrmRecuperaXML.WebBrowser1ProgressChange(ASender: TObject; Progress,
  ProgressMax: Integer);
begin
  if ProgressMax = 0 then
  begin
    pbConectandoSefaz.Visible := False;
    lblStatus.Visible    := False;
    exit;
  end
  else
  begin
    pbConectandoSefaz.Visible := True;
    lblStatus.Visible    := True;
    try
     pbConectandoSefaz.Max := ProgressMax;
     if (Progress <> -1) and (Progress <= ProgressMax) then
       pbConectandoSefaz.Position := Progress
     else
     begin
       pbConectandoSefaz.Visible := False;
       lblStatus.Visible    := False;
     end;
    except
     on EDivByZero do
       exit;
    end;
  end;
end;

procedure TFrmRecuperaXML.btnNovaConsultaClick(Sender: TObject);
begin
  NovaConsulta;
end;

procedure TFrmRecuperaXML.NovaConsulta;
begin
  btnNovaConsulta.Enabled := False;
  btnGerarXML.Enabled     := False;
  edtcaptcha.Text:='';
  btnImportar.Enabled     := True;
  DeleteIECache;
  Memo2.Lines.Clear;
  try
      WebBrowser1.Navigate('http://www.nfe.fazenda.gov.br/portal/consulta.aspx?tipoConsulta=completa&tipoConteudo=XbSeqxE8pl8=');
  except
      raise;
  end;
  PageControl1.ActivePage := tsSefaz;
end;

procedure TFrmRecuperaXML.BitBtn1Click(Sender: TObject);
begin
   vgChaveNfe := DeleteChar(' ', medtChaveNFe.Text);
   PegarHTML;
end;

procedure TFrmRecuperaXML.btnGerarXMLClick(Sender: TObject);
begin
  GeraXML;
end;

procedure TFrmRecuperaXML.GeraXml;
begin
  FPath:=GerarXML(Memo2.Lines.Text);
  WBXML.Navigate(FPath);
  MessageBox(0,PChar('XML '+FPath+' gerado com sucesso!'),'Informação',
    MB_ICONINFORMATION+MB_TASKMODAL);
  btnNovaConsulta.Enabled := True;
  btnPegarHTML.Enabled    := True;
  medtChaveNFe.Clear;
  edtCaptcha.Clear;
  NovaConsulta;
end;

procedure TFrmRecuperaXML.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if Key=vk_escape then
  Close;
end;

procedure TFrmRecuperaXML.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFrmRecuperaXML.Button1Click(Sender: TObject);
begin
  PegarHTML;
end;

procedure TFrmRecuperaXML.lbl3Click(Sender: TObject);
begin
  NovaConsulta;
end;

procedure TFrmRecuperaXML.MostrarImagem;
var
    viewObject : IViewObject;
    r : TRect;
    bitmapdst, bitmap : TBitmap;
    RectOrigem, RectDestino: TRect;
    BitmapFont, BitmapDest, MyBMPImage: TBitmap;
begin
  try
      if WebBrowser1.Document <> nil then
      begin
          WebBrowser1.Document.QueryInterface(IViewObject, viewObject);
          if Assigned(viewObject) then
          begin
              try
                  bitmap := TBitmap.Create;
                  bitmapdst := TBitmap.Create;
                  try
                      bitmap.Height := WebBrowser1.Height;
                      bitmap.Width := WebBrowser1.Width;
                      r  := Rect(0, 0, bitmap.width-1, bitmap.height-1);
                      viewObject.Draw(DVASPECT_CONTENT, 1, nil, nil, Application.Handle, bitmap.Canvas.Handle, @r, nil, nil, 0);
                      RectOrigem  := Rect(50, 330, 320, 450);
                      RectDestino := Rect(0, 0, 351, 340);
                      Bitmapdst.Width  := 272;
                      Bitmapdst.Height := 154;
                      Bitmapdst.Canvas.CopyRect(RectDestino, Bitmap.Canvas, RectOrigem);
                      with TJPEGImage.Create do
                      try
                          Assign(bitmapdst);
                          //SaveToFile(ExtractFilePath(Application.ExeName)+'captcha.jpg');
                          SaveToFile('captcha2.jpg'); //JPG
                      finally
                          Free;
                      end;
                  finally
                      bitmapdst.Free;
                      bitmap.Free;
                  end;
              finally
                    viewObject._Release;
              end;
              ImgCaptcha.Picture.LoadFromFile( 'captcha2.jpg' );
          end;
      end;
  except
  end;
end;
end.


