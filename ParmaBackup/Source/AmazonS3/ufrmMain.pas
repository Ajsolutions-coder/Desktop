unit ufrmMain;

//Find the latest version of this code at:
//http://www.itwriting.com/s3.php

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, inifiles, ComCtrls, StdCtrls, msxml2_tlb, uS3Thread, xmldom, XMLIntf,
  msxmldom, XMLDoc;

type
  TfrmMain = class(TForm)
    PageControl1: TPageControl;
    DocumentTab: TTabSheet;
    ErrorTab: TTabSheet;
    XMLTab: TTabSheet;
    RichEdit1: TRichEdit;
    btnBold: TButton;
    btnItalic: TButton;
    btnNormal: TButton;
    Memo1: TMemo;
    TreeView1: TTreeView;
    btnLoad: TButton;
    btnSave: TButton;
    btnCreateBucket: TButton;
    btnListBuckets: TButton;
    btnListBucket: TButton;
    btnDeleteBucket: TButton;
    btnDeleteBucketItem: TButton;
    chkUseSSL: TCheckBox;
    chkUsePrefix: TCheckBox;
    Label2: TLabel;
    Label3: TLabel;
    EbBucketName: TEdit;
    lbMessage: TLabel;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    Label1: TLabel;
    btnSaveFile: TButton;
    btnGetFile: TButton;
    ebObjectName: TEdit;
    chkEncodeObjectNames: TCheckBox;
    lstItems: TListBox;
    lbItemName: TLabel;
    btnCancel: TButton;
    Label4: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnLoadClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnCreateBucketClick(Sender: TObject);
    procedure btnDeleteBucketClick(Sender: TObject);
    procedure btnListBucketsClick(Sender: TObject);
    procedure btnListBucketClick(Sender: TObject);
    procedure btnDeleteBucketItemClick(Sender: TObject);
    procedure btnSaveFileClick(Sender: TObject);
    procedure btnGetFileClick(Sender: TObject);
    procedure ButtonEnable(bVal: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ThreadDone(sender: TObject);
    procedure lstItemsClick(Sender: TObject);
  private
    { Private declarations }

    theThread: TS3Thread;

    procedure ParseNodes(XMLNodes: IXmlDomNodeList; TreeNode: TTreeNode);
    procedure ParseXML(XMLRootNode: IXMLDomNode);

  public
    { Public declarations }
    function IsThreadNil: boolean;
  end;

var
  frmMain: TfrmMain;

implementation

uses uS3Storage;

var
  FS3Storage: TS3Storage;

{$R *.dfm}

function GetObjectName: string;
begin
  if frmMain.chkEncodeObjectNames.Checked then
    Result := FS3Storage.EncodeString(frmMain.ebObjectName.Text)
  else
    Result := trim(frmMain.ebObjectName.Text);

end;

function GetBucketName: string;
var
  EncodedName: string;
begin

  if frmMain.chkEncodeObjectNames.Checked then
    EncodedName := FS3Storage.EncodeString(frmMain.EbBucketName.Text)
  else
    EncodedName := trim(frmMain.EbBucketName.Text);

  if frmMain.chkUsePrefix.Checked then
    Result := Fs3Storage.GetUniqueBucketName(EncodedName)
  else
    Result := EncodedName;

end;

function TFrmMain.IsThreadNil: boolean;
begin
  result := (self.theThread = nil);
end;

procedure TfrmMain.ParseXML(XMLRootNode: IXMLDomNode);
var
  tn: TTreeNode;
begin

  self.TreeView1.Items.Clear;

  tn := self.TreeView1.Items.AddChild(nil, XMLRootNode.NodeName);

  if XMLRootNode.HasChildNodes then
    self.ParseNodes(XMLRootNode.ChildNodes, tn);

end;

procedure TfrmMain.ParseNodes(XMLNodes: IXMLDomNodeList; TreeNode: TTreeNode);
var
  iLength: integer;
  iCount: integer;
  XMLNode: IXMLDomNode;
  Tn: TTreeNode;
begin

  iLength := XMLNodes.length;

  for iCount := 0 to iLength - 1 do begin

    XMLNode := XMLNodes.item[iCount];

    if XMLNode.NodeName = '#text' then
      self.TreeView1.Items.AddChild(TreeNode, XmlNode.NodeValue)
    else begin
      tn := self.TreeView1.Items.AddChild(TreeNode, XMLNode.NodeName);

      if XMLNode.HasChildNodes then begin
        ParseNodes(XMLNode.ChildNodes, tn);
      end;

    end;


  end;




end;

procedure TfrmMain.FormCreate(Sender: TObject);
var
  inifile: TIniFile;
  publickey: string;
  privatekey: string;
begin

  inifile := TIniFile.Create(ExtractFilepath(application.ExeName) + '\s3app.ini');

  privatekey := inifile.ReadString('KEYS', 'PrivateKey', '');
  publickey := inifile.ReadString('KEYS', 'PublicKey', '');

//create the s3Storage object
  FS3Storage := TS3Storage.create(publickey, privatekey);
  self.theThread := nil;

end;

procedure TfrmMain.FormDestroy(Sender: TObject);

begin

  FS3Storage.Abort;
  FS3Storage.free;

end;


procedure TfrmMain.FormShow(Sender: TObject);
begin
  if (FS3Storage.PublicKey = '') or (FS3Storage.PublicKey = 'YOUR KEY HERE') then
    MessageDlg('No key is set; you must sign up to S3 and edit s3app.ini to use this application',
      mtInformation, [mbOK], 0);

end;

procedure TfrmMain.btnLoadClick(Sender: TObject);
var theStream: TMemoryStream;
begin
  self.ButtonEnable(false);
  lbMessage.Caption := '';
  theStream := TMemoryStream.Create;
  theThread := TS3Thread.Create('GET', GetBucketName, GetObjectName, theStream, FS3Storage, false);
  theThread.OnTerminate := ThreadDone;
  thethread.Resume;
end;


procedure TfrmMain.btnSaveClick(Sender: TObject);
var
  theStream: TMemoryStream;
begin
  self.ButtonEnable(false);
  lbMessage.Caption := '';
  theStream := TMemoryStream.Create;
  self.RichEdit1.lines.SaveToStream(theStream);
  self.theThread := TS3Thread.Create('PUT', GetBucketName, GetObjectName, theStream, FS3Storage, false);
  theThread.OnTerminate := ThreadDone;
  theThread.Resume;
end;

procedure TfrmMain.btnCreateBucketClick(Sender: TObject);
begin

  lbMessage.Caption := '';
  FS3Storage.UseSSL := self.chkUseSSL.Checked;

  if not Fs3Storage.createBucket(GetBucketName) then
  begin
    self.Memo1.Text := fs3storage.Error.Text;
    lbMessage.Caption := 'Error';
  end;
end;

procedure TfrmMain.btnDeleteBucketClick(Sender: TObject);

begin
  lbMessage.Caption := '';
    FS3Storage.UseSSL := self.chkUseSSL.Checked;

  if (trim(ebBucketName.text) = '') then begin
    MessageDlg('No bucket specified.', mtInformation, [mbOK, mbCancel], 0);
    exit;
  end;

  if not (MessageDlg('This will delete the bucket: ' + trim(ebBucketName.Text) + '. OK to continue?', mtInformation, [mbOK, mbCancel],
    0) = mrOK) then
    exit;

  if not FS3Storage.DeleteBucket(GetBucketName) then
  begin
    self.Memo1.Text := Fs3Storage.Error.Text;
    lbMessage.Caption := 'Error';
  end;

end;



procedure TfrmMain.btnListBucketsClick(Sender: TObject);
var
  theStream: TMemoryStream;
  theNodeList: IXMLDomNodeList;
  iNodeCount: integer;
  theNode: IXMLDomNode;
  theXML: TStringList;
  theDoc: IXMLDomDocument2;

begin

  lbMessage.Caption := '';
  self.lstItems.Clear;

  FS3Storage.UseSSL := self.chkUseSSL.Checked;

  theStream := TMemoryStream.Create;
  theXML := TStringList.Create;

  try

    if not Fs3Storage.ListBuckets(thestream) then begin
      self.Memo1.Text := fs3storage.Error.Text;
      lbMessage.Caption := 'Error';
      self.PageControl1.ActivePage := self.ErrorTab;
    end else begin

      theStream.Position := 0;

      theDoc := CoDomDocument60.Create;
      theDoc.async := false;
      theXML.LoadFromStream(theStream);
      theDoc.LoadXML(theXML.GetText);

      Self.TreeView1.Items.Clear;

 //have a look at the XML
      theStream.Position := 0;
      self.Memo1.Lines.LoadFromStream(theStream);

      ParseXML(theDoc.documentElement);

//now populate the list
      theDoc.setProperty('SelectionNamespaces', 'xmlns:aws=''' + theDoc.documentElement.namespaceURI + '''');

      theNodeList := theDoc.selectNodes('//aws:Bucket/aws:Name');
      self.lbItemName.Caption := 'Buckets';

      for INodeCount := 0 to theNodeList.length - 1 do begin
        theNode := theNodeList.item[iNodeCount];
        if self.chkUsePrefix.Checked then
          self.lstItems.Items.Add(FS3Storage.StripKeyFromBucketName(theNode.text))
        else
          self.lstItems.Items.Add(theNode.text);
      end;

      self.PageControl1.ActivePage := self.XMLTab;
    end;
  finally
    theXML.Free;
    theStream.Free;
  end;

end;


procedure TfrmMain.btnListBucketClick(Sender: TObject);
var
  theStream: TMemoryStream;
  theDoc: IXMLDomDocument2;
  theXML: TStringList;
  theNodeList: IXMLDomNodeList;
  theNode: IXMLDomNode;
  iNodeCount: integer;

begin

  lbMessage.Caption := '';
  self.lstItems.Clear;

  theStream := TMemoryStream.Create;
  theXML := TStringList.Create;
    FS3Storage.UseSSL := self.chkUseSSL.Checked;

  try

    if not Fs3Storage.ListBucketItems(GetBucketName, thestream) then begin
      self.Memo1.Text := fs3storage.Error.Text;
      lbMessage.Caption := '';
      self.PageControl1.ActivePage := self.ErrorTab;
    end else begin

      theStream.Position := 0;

      theDoc := CoDomDocument60.Create;

      theXML.LoadFromStream(theStream);
      theDoc.async := false;
      theDoc.loadXML(theXML.GetText);

      ParseXML(theDoc.DocumentElement);


      //now populate the list
      theDoc.setProperty('SelectionNamespaces', 'xmlns:aws=''' + theDoc.documentElement.namespaceURI + '''');
      theNodeList := theDoc.selectNodes('//aws:Contents/aws:Key');


      self.lbItemName.Caption := 'Bucket items';

      for INodeCount := 0 to theNodeList.length - 1 do begin
        theNode := theNodeList.item[iNodeCount];
        self.lstItems.Items.Add(theNode.text);
      end;

      self.PageControl1.ActivePage := self.XMLTab;

    end;


  finally
    theXML.Free;
    theStream.Free;
  end;
end;

procedure TfrmMain.btnDeleteBucketItemClick(Sender: TObject);
begin

  lbMessage.Caption := '';

  if (trim(ebObjectName.text) = '') then begin
    MessageDlg('No item specified.', mtInformation, [mbOK, mbCancel], 0);
    exit;
  end;

  if not (MessageDlg('This will delete the item: ' + trim(ebObjectName.Text) + '. OK to continue?', mtInformation, [mbOK, mbCancel],
    0) = mrOK) then
    exit;

    FS3Storage.UseSSL := self.chkUseSSL.Checked;

  if not FS3Storage.DeleteS3Object(GetBucketName, GetObjectName) then
  begin
    self.Memo1.Text := Fs3Storage.Error.Text;
    lbMessage.Caption := 'Error';
  end;

end;

procedure TfrmMain.btnSaveFileClick(Sender: TObject);
var
  sFileName: string;
  theStream: TFileStream;

begin
  self.ButtonEnable(false);

  lbMessage.Caption := '';

//get the file name
  if self.OpenDialog1.Execute then
    sFileName := self.OpenDialog1.FileName
  else begin
   self.ButtonEnable(true);
   exit;
  end;

  self.ebObjectName.Text := ExtractFileName(sFileName);

  theStream := TFileStream.Create(sFileName, fmOpenRead);

  self.theThread := TS3Thread.Create('PUTFILE', GetBucketName, GetObjectName, theStream, FS3Storage, true);
          theThread.OnTerminate := ThreadDone;
  theThread.Resume;
end;

procedure TfrmMain.btnGetFileClick(Sender: TObject);
var
  sFileName: string;
  theStream: TFileStream;

begin
  self.ButtonEnable(false);

  lbMessage.Caption := '';

  self.SaveDialog1.FileName := self.ebObjectName.text;

//get the file name
  if self.SaveDialog1.Execute then
    sFileName := self.SaveDialog1.FileName
  else begin
   self.ButtonEnable(true);
   exit;
  end;

  theStream := TFileStream.Create(sFileName, fmCreate);

  self.theThread := TS3Thread.Create('GETFILE', GetBucketName, GetObjectName, theStream, FS3Storage, true);
    theThread.OnTerminate := ThreadDone;
  theThread.Resume;

end;

procedure TfrmMain.lstItemsClick(Sender: TObject);
var
  iItem: integer;
begin

  iItem := lstItems.ItemIndex;

  if iItem > -1 then begin
    if lbItemName.Caption = 'Buckets' then
      self.EbBucketName.Text := self.lstItems.Items[iItem]
    else
      self.ebObjectName.Text := self.lstItems.Items[iItem];
  end;

end;

procedure TfrmMain.ButtonEnable(bVal: Boolean);
begin
  self.btnLoad.Enabled := bVal;
  self.btnSave.Enabled := bVal;
  self.btnCreateBucket.Enabled := bVal;
  self.btnListBuckets.Enabled := bVal;
  self.btnListBucket.Enabled := bVal;
  self.btnDeleteBucket.Enabled := bVal;
  self.btnDeleteBucketItem.Enabled := bVal;
  self.btnSaveFile.Enabled := bVal;
  self.btnGetFile.Enabled := bVal;
  self.btnCancel.Enabled := not bVal;
end;

procedure TfrmMain.btnCancelClick(Sender: TObject);
begin
  FS3Storage.Abort;
  self.theThread.Terminate;
end;

procedure TfrmMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin

  if self.theThread <> nil then begin
    MessageDlg('Thread is still active', mtInformation, [mbOK], 0);
    canClose := false;
  end;

end;

Procedure TFrmMain.ThreadDone(sender: TObject);
var
thisThread: TS3Thread; //could alternatively directly address theThread variable
begin

   thisThread := TS3Thread(Sender);

    try

    lbMessage.Caption := thisThread.theMessage;

    if thisThread.op = 'GET' then begin

      if thisThread.success then begin
        thisThread.ResultStream.Position := 0;
        self.RichEdit1.Lines.LoadFromStream(thisThread.ResultStream);
        self.PageControl1.ActivePage := self.DocumentTab;
      end
      else begin
        self.Memo1.Text := Fs3Storage.Error.Text;
        self.PageControl1.ActivePage := self.ErrorTab;
      end;

    end;

    if thisThread.op = 'PUT' then begin
      if not thisThread.success then
        self.Memo1.Text := Fs3Storage.Error.Text;
    end;

    if thisThread.Op = 'PUTFILE' then begin
      if not thisThread.success then
        self.Memo1.Text := Fs3Storage.Error.Text;
    end;

    if thisThread.Op = 'GETFILE' then begin
      if not thisThread.success then begin
        self.Memo1.Text := Fs3Storage.Error.Text;
        self.PageControl1.ActivePage := self.ErrorTab;
      end;
    end;

  finally
    thisThread.ResultStream.Free;
    self.theThread := nil;
    self.ButtonEnable(true);
  end;

end;

end.

