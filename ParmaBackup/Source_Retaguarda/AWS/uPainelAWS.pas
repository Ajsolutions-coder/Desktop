unit uPainelAWS;

interface

uses
  Winapi.Windows, Vcl.FileCtrl, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.Cloud.CloudAPI, StrUtils,
  Data.Cloud.AmazonAPI, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, IPPeerClient,
  System.UITypes, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox;

type
  TfrmPainelAWS = class(TForm)
    amcAmazon: TAmazonConnectionInfo;
    btnUpload: TSpeedButton;
    btnListarBuckets: TSpeedButton;
    lstListaBuckets: TListBox;
    lstListaArquivos: TListBox;
    detBucket: TEdit;
    btnCriarBucket: TSpeedButton;
    odFile: TOpenDialog;
    lbAccesKey: TLabel;
    detAccesKey: TEdit;
    lbSecretKey: TLabel;
    detSecretkey: TEdit;
    btnConectar: TSpeedButton;
    lbBucket: TLabel;
    lbFolder: TLabel;
    detFolder: TEdit;
    lbFolderList: TLabel;
    detFolderList: TEdit;
    lstListaPasta: TListBox;
    pnlTitulo: TPanel;
    pnlControles: TPanel;
    btnCancelar: TBitBtn;
    btnImprimir: TBitBtn;
    pnlFiltro: TPanel;
    lb1: TLabel;
    cbbPasta: TJvComboBox;
    btnExcluir: TBitBtn;
    btnDownload: TBitBtn;
    btnListarArquivos: TBitBtn;
    procedure btnConectarClick(Sender: TObject);
    procedure btnCriarBucketClick(Sender: TObject);
    procedure btnUploadClick(Sender: TObject);
    procedure btnDownloadClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnListarBucketsClick(Sender: TObject);
    procedure btnListarArquivosClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbPastaChange(Sender: TObject);
    procedure lstListaArquivosDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
  private
    FAmazonStorageService: TAmazonStorageService;
    procedure LoadMetaData(var metaData: TStringList);
    procedure LoadHeaders(var headers: TStringList);
    procedure MensagemSucesso;
    procedure MensagemErro;
    function GetObjectName: string;
    function GetBytesFile: TBytes;
    procedure ListarPastas();
  public
    { Public declarations }
  end;

var
  frmPainelAWS: TfrmPainelAWS;

implementation

{$R *.dfm}

procedure TfrmPainelAWS.MensagemSucesso;
begin
  MessageDlg('Operação executada com sucesso.', mtInformation, [mbOK], 0);
end;

procedure TfrmPainelAWS.MensagemErro;
begin
  MessageDlg('Erro ao executar a operação.', mtError, [mbOK], 0);
end;

procedure TfrmPainelAWS.btnConectarClick(Sender: TObject);
begin
  amcAmazon.AccountName := Trim(detAccesKey.Text);
  amcAmazon.AccountKey := Trim(detSecretkey.Text);

  FAmazonStorageService := TAmazonStorageService.Create(amcAmazon);

  //lbStorageEndpoint.Caption := 'Storage Endpoint: ' + amcAmazon.StorageEndpoint;
  //MensagemSucesso;
end;

procedure TfrmPainelAWS.btnCriarBucketClick(Sender: TObject);
begin
  FAmazonStorageService.CreateBucket(detBucket.Text, TAmazonACLType.amzbaPrivate, amzrUSEast1, nil);
  MensagemSucesso;
end;

procedure TfrmPainelAWS.btnUploadClick(Sender: TObject);
var
  content: TBytes;
  bucketName: string;
  objectName: string;
  acl: TAmazonACLType;
  headers: TStringList;
  metaData: TStringList;
  reducedRedundancy: Boolean;
begin
  if (odFile.Execute) then
  begin
    try
      objectName := GetObjectName;
      content := GetBytesFile;
      try
        metaData := TStringList.Create;
        try
          LoadMetaData(metaData);
          headers := TStringList.Create;
          try
            LoadHeaders(headers);
            try
              acl := amzbaPublicRead;
              reducedRedundancy := False;
              Screen.Cursor := crHourGlass;
              bucketName := 'parmaclientes';

              FAmazonStorageService.UploadObject(bucketName, objectName, content, reducedRedundancy, metaData, headers, acl);
              MensagemSucesso;
            except
              on e: Exception do
                ShowMessage(e.Message);
            end;
          finally
            headers.Free;
          end;
        finally
          metaData.Free;
        end;
      except
        on e: Exception do
          MensagemErro;
      end;
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmPainelAWS.cbbPastaChange(Sender: TObject);
begin
  detFolderList.Text := cbbPasta.Text;
  btnListarArquivos.Click;
end;

procedure TfrmPainelAWS.FormShow(Sender: TObject);
begin
  btnConectar.Click;
  btnListarBuckets.Click;
  ListarPastas;
  cbbPasta.SetFocus;
  //btnListarArquivos.Click;
end;

function TfrmPainelAWS.GetObjectName: string;
var
  objectName: string;
begin
  objectName := ExtractFileName(odFile.FileName);

  if (Trim(detFolder.Text) <> '') then
    objectName := Trim(detFolder.Text) + objectName;
  Result := objectName;
end;

function TfrmPainelAWS.GetBytesFile: TBytes;
var
  reader: TBinaryReader;
begin
  reader := TBinaryReader.Create(odFile.FileName);
  try
    Result := reader.ReadBytes(reader.BaseStream.Size);
  finally
    reader.Free;
  end;
end;

procedure TfrmPainelAWS.LoadMetaData(var metaData: TStringList);
begin
  metaData.Add('File-Name=' + ExtractFileName(odFile.FileName));
end;

procedure TfrmPainelAWS.lstListaArquivosDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
begin
  if odSelected in State then
  begin
    lstListaArquivos.Canvas.Brush.Color := clHighlight;
    lstListaArquivos.Canvas.Font.Color := clHighlightText;
  end else
  begin
    lstListaArquivos.Canvas.Font.Color := clBlack;
    if Odd(Index) then
      lstListaArquivos.Canvas.Brush.Color := clGradientInactiveCaption
    else
      lstListaArquivos.Canvas.Brush.Color := clWindow;
  end;
  lstListaArquivos.Canvas.TextRect(Rect, Rect.Left + 2, Rect.Top + 2,
    lstListaArquivos.Items[Index]);
end;

procedure TfrmPainelAWS.ListarPastas;
var
  vValorTexto : string;
  strBuckt, vPastaAnterior: string;
  objInfo: TAmazonObjectResult;
  bucktInfo: TAmazonBucketResult;

begin
  cbbPasta.Clear;
  vPastaAnterior := EmptyStr;

  strBuckt := lstListaBuckets.Items[0];
  bucktInfo := FAmazonStorageService.GetBucket(strBuckt, nil);

  lstListaArquivos.Items.Clear;
  for objInfo in bucktInfo.Objects do
  begin
    if (Trim(detFolderList.Text) <> '') then
    begin
      if (Pos(Trim(detFolderList.Text), objInfo.Name) > 0) then
      begin
        vValorTexto := Trim(Copy(objInfo.Name,1,Pos('/',objInfo.Name)-1)); //Copy(objInfo.Name , Pos('/', objInfo.Name) + 1, Length(objInfo.Name));

        if (vPastaAnterior <> vValorTexto) then
        begin
          vPastaAnterior := vValorTexto;
          cbbPasta.Items.Add(vValorTexto);
        end;
      end;
    end
    else
    begin
      vValorTexto := Trim(Copy(objInfo.Name,1,Pos('/',objInfo.Name)-1)); //Copy(objInfo.Name , Pos('/', objInfo.Name) + 1, Length(objInfo.Name));

      if (vPastaAnterior <> vValorTexto) then
      begin
        vPastaAnterior := vValorTexto;
        cbbPasta.Items.Add(vValorTexto);
      end;

    end;
  end;
end;

procedure TfrmPainelAWS.LoadHeaders(var headers: TStringList);
const
  fileTipe: Array of String = ['.jpg','.png','.pdf','.xml','.zip'];
begin
  case (AnsiIndexStr(ExtractFileExt(odFile.FileName), fileTipe)) of
    0 : headers.Add('Content-Type=image/jpeg');
    1 : headers.Add('Content-Type=image/png');
    2 : headers.Add('Content-Type=application/pdf');
    3 : headers.Add('Content-Type=application/xml');
    4 : headers.Add('Content-Type=application/zip');
  end;
end;

procedure TfrmPainelAWS.btnDownloadClick(Sender: TObject);
var
  stream: TStream;
  FileName: string;
  directory: string;
begin
  stream := TMemoryStream.Create;
  try
    Screen.Cursor := crHourGlass;
    FileName := lstListaArquivos.Items[lstListaArquivos.ItemIndex];
    FAmazonStorageService.GetObject(lstListaBuckets.Items[lstListaBuckets.ItemIndex], FileName, stream);
    stream.Position := 0;

    directory := ExtractFilePath(ParamStr(0));
    if (selectDirectory('Selecione a pasta', 'C:\', directory)) then
    begin
      if (not DirectoryExists(ExtractFilePath(directory + PathDelim + StringReplace(FileName, '/', '\',
        [rfReplaceAll])))) then
        ForceDirectories(ExtractFilePath(directory + PathDelim + StringReplace(FileName, '/', '\', [rfReplaceAll])));

      TMemoryStream(stream).SaveToFile(directory + PathDelim + FileName);
      MensagemSucesso;
    end;
  finally
    stream.Free;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPainelAWS.btnExcluirClick(Sender: TObject);
var
  FileName: string;
begin
  FileName := lstListaArquivos.Items[lstListaArquivos.ItemIndex];
  if (MessageDlg('Deseja realmente excluir este arquivo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    try
      try
        Screen.Cursor := crHourGlass;
        FAmazonStorageService.DeleteObject(lstListaBuckets.Items[lstListaBuckets.ItemIndex], FileName);
        MensagemSucesso;
      finally
        Screen.Cursor := crDefault;
        btnListarArquivos.Click;
      end;
    except
      MensagemErro;
    end;
  end;
end;

procedure TfrmPainelAWS.btnListarBucketsClick(Sender: TObject);
var
  list: TStrings;
  contador: Integer;
  respInfo: TCloudResponseInfo;
begin
  respInfo := TCloudResponseInfo.Create;
  try
    list := FAmazonStorageService.ListBuckets(respInfo);
    try
      lstListaBuckets.Items.Clear;
      if (Assigned(list)) then
      begin

        for contador := 0 to Pred(list.Count) do
        begin
          if (trim(list.Names[contador]) = 'parmatechbackup') then
          begin
            lstListaBuckets.Items.Add(list.Names[contador]);
          end;
        end;
      end;
    finally
      list.Free;
    end;
  finally
    respInfo.Free;
    lstListaBuckets.ItemIndex := 0;
  end;
end;

procedure TfrmPainelAWS.btnListarArquivosClick(Sender: TObject);
var
  strBuckt: string;
  objInfo: TAmazonObjectResult;
  bucktInfo: TAmazonBucketResult;
begin
  strBuckt := lstListaBuckets.Items[lstListaBuckets.ItemIndex];
  bucktInfo := FAmazonStorageService.GetBucket(strBuckt, nil);

  lstListaArquivos.Items.Clear;
  for objInfo in bucktInfo.Objects do
  begin
    if (Trim(detFolderList.Text) <> '') then
    begin
      if (Pos(Trim(detFolderList.Text), objInfo.Name) > 0) then
      begin
        lstListaArquivos.Items.Add(objInfo.Name);
      end;
    end
    else
      lstListaArquivos.Items.Add(objInfo.Name);
  end;
end;

end.
