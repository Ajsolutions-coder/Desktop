unit u_principal;

interface

uses

  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls,

  // ############ ATENCAO AQUI ####################
  // units adicionais obrigatórias
  uTInject.ConfigCEF, uTInject, uTInject.Constant, uTInject.JS,
  uTInject.Console, uTInject.Diversos, uTInject.AdjustNumber, uTInject.Config,
  uTInject.Classes,

  // units Opcionais (dependendo do que ira fazer)
  System.NetEncoding, System.TypInfo,
  // ###############################################

  Vcl.StdCtrls, System.ImageList, Vcl.ImgList, Vcl.AppEvnts, Vcl.ComCtrls,
  Vcl.Imaging.pngimage, Vcl.Buttons, Vcl.Mask, Data.DB, Vcl.DBCtrls, Vcl.Grids,
  Vcl.DBGrids;

type
  TFrmWhastUP = class(TForm)
    Inject1: TInject;
    OpenDialog1: TOpenDialog;
    TrayIcon1: TTrayIcon;
    ImageList1: TImageList;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    memo_unReadMessagen: TMemo;
    StatusBar1: TStatusBar;
    groupEnvioMsg: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    mem_message: TMemo;
    btSendTextAndFile: TButton;
    btSendText: TButton;
    Panel1: TPanel;
    groupListaChats: TGroupBox;
    Button3: TButton;
    listaChats: TListView;
    groupListaContatos: TGroupBox;
    Splitter1: TSplitter;
    ed_num: TComboBox;
    Pnl_Config: TPanel;
    Panel2: TPanel;
    whatsOn: TImage;
    whatsOff: TImage;
    lblStatus: TLabel;
    Lbl_Avisos: TLabel;
    Timer2: TTimer;
    CheckBox5: TCheckBox;
    Label3: TLabel;
    Panel3: TPanel;
    LabeledEdit2: TLabeledEdit;
    LabeledEdit1: TLabeledEdit;
    chk_apagarMsg: TCheckBox;
    btStatusBat: TButton;
    lblNumeroConectado: TLabel;
    Label4: TLabel;
    Rdb_FormaConexao: TRadioGroup;
    SpeedButton1: TSpeedButton;
    Image1: TImage;
    Panel4: TPanel;
    Button2: TButton;
    chk_AutoResposta: TCheckBox;
    ComboBox1: TComboBox;
    Label5: TLabel;
    listaContatos: TListView;
    Pnl_FONE: TPanel;
    Edt_LengDDD: TLabeledEdit;
    Edt_LengDDI: TLabeledEdit;
    Edt_LengFone: TLabeledEdit;
    Edt_DDIPDR: TLabeledEdit;
    CheckBox4: TCheckBox;
    chk_grupos: TCheckBox;
    btSendContact: TButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    btCheckNumber: TButton;
    btIsConnected: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSendTextClick(Sender: TObject);
    procedure btSendTextAndFileClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Inject1GetUnReadMessages(Chats: TChatList);
    procedure listaChatsDblClick(Sender: TObject);
    procedure listaContatosDblClick(Sender: TObject);
    procedure TrayIcon1Click(Sender: TObject);
    procedure ApplicationEvents1Minimize(Sender: TObject);
    procedure Inject1GetStatus(Sender: TObject);
    procedure btStatusBatClick(Sender: TObject);
    procedure Inject1GetBatteryLevel(Sender: TObject);
    procedure Edt_DDIPDRExit(Sender: TObject);
    procedure ed_numChange(Sender: TObject);
    procedure ed_numSelect(Sender: TObject);
    procedure Inject1GetMyNumber(Sender: TObject);
    procedure Inject1ErroAndWarning(Sender: TObject;
      const PError, PInfoAdc: string);
    procedure Timer2Timer(Sender: TObject);
    procedure Inject1GetChatList(const Chats: TChatList);
    procedure Inject1GetAllContactList(const AllContacts: TRetornoAllContacts);
    procedure SpeedButton1Click(Sender: TObject);
    procedure Inject1GetQrCode(COnst Sender: TObject;
      const QrCode: TResultQRCodeClass);
    procedure whatsOnClick(Sender: TObject);
    procedure Inject1LowBattery(Sender: TObject);
    procedure Inject1DisconnectedBrute(Sender: TObject);
    procedure chk_3Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure btSendContactClick(Sender: TObject);
    procedure listaContatosClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure btCheckNumberClick(Sender: TObject);
    procedure Inject1GetCheckIsValidNumber(Sender: TObject; Number: string;
      IsValid: Boolean);
    procedure btIsConnectedClick(Sender: TObject);
    procedure Inject1IsConnected(Sender: TObject; Connected: Boolean);
  private
    { Private declarations }
    FIniciando: Boolean;
    Procedure ExecuteFilter;

  public
    { Public declarations }
    mensagem, conectar: string;
    function VerificaPalavraChave(pMensagem, pSessao, pTelefone,
      pContato: String): Boolean;
    procedure AddChatList(ANumber: String);
    procedure AddContactList(ANumber: String);
    procedure reconectar;
  end;

var
  FrmWhastUP: TFrmWhastUP;

implementation

uses
  Vcl.Imaging.jpeg, Datasnap.DBClient, Winapi.ShellAPI, FrmPrincipalDS;

{$R *.dfm}

procedure TFrmWhastUP.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  ReportMemoryLeaksOnShutdown := false;
  PageControl1.ActivePageIndex := 0;
  FIniciando := True;
  try
    ComboBox1.Items.Clear;
    for I := 0 to 3 do
    Begin
      ComboBox1.Items.Add(GetEnumName(TypeInfo(TLanguageInject),
        ord(TLanguageInject(I))));
    End;

    GlobalCEFApp.LogConsoleActive := True;
    ComboBox1.ItemIndex := Integer(Inject1.LanguageInject);
    TabSheet3.TabVisible := false;
    TabSheet4.TabVisible := false;
    chk_apagarMsg.Checked := Inject1.Config.AutoDelete;
    LabeledEdit1.text := Inject1.Config.ControlSendTimeSec.ToString;
    LabeledEdit2.text := Inject1.Config.SecondsMonitor.ToString;
  finally
    FIniciando := false;
  end;
end;

procedure TFrmWhastUP.AddContactList(ANumber: String);
var
  Item: TListItem;
begin
  Item := listaContatos.Items.Add;
  if Length(ANumber) < 12 then
    ANumber := '55' + ANumber;
  Item.Caption := ANumber;
  Item.SubItems.Add(Item.Caption + 'SubItem 1');
  Item.SubItems.Add(Item.Caption + 'SubItem 2');
  Item.ImageIndex := 0;
end;

procedure TFrmWhastUP.FormClose(Sender: TObject; var Action: TCloseAction);
begin

  // FreeAndNil(GlobalCEFApp);
end;

Procedure TFrmWhastUP.AddChatList(ANumber: String);
var
  Item: TListItem;
begin
  Item := listaChats.Items.Add;
  if Length(ANumber) < 12 then
    ANumber := '55' + ANumber;
  Item.Caption := ANumber;
  Item.SubItems.Add(Item.Caption + 'SubItem 1');
  Item.SubItems.Add(Item.Caption + 'SubItem 2');
  Item.ImageIndex := 2;
end;

procedure TFrmWhastUP.ApplicationEvents1Minimize(Sender: TObject);
begin
  self.Hide();
  self.WindowState := wsMinimized;
  TrayIcon1.Visible := True;
  TrayIcon1.Animate := True;
  TrayIcon1.ShowBalloonHint;
end;

procedure TFrmWhastUP.btCheckNumberClick(Sender: TObject);
begin
  if not Inject1.Auth then
    Exit;

  Inject1.CheckIsValidNumber(ed_num.text);
end;

procedure TFrmWhastUP.btSendContactClick(Sender: TObject);
begin
  try
    if not Inject1.Auth then
      Exit;

    Inject1.sendContact(ed_num.text, mem_message.text);
  finally
    ed_num.SelectAll;
    ed_num.SetFocus;
  end;
end;

procedure TFrmWhastUP.btSendTextAndFileClick(Sender: TObject);
Begin
  if not OpenDialog1.Execute then
    Exit;

  try
    if not Inject1.Auth then
      Exit;

    Inject1.SendFile(ed_num.text, OpenDialog1.FileName, mem_message.text);
  finally
    ed_num.SelectAll;
    ed_num.SetFocus;
  end;
end;

procedure TFrmWhastUP.btIsConnectedClick(Sender: TObject);
begin
  if not Inject1.Auth then
    Exit;

  Inject1.CheckIsConnected();
end;

procedure TFrmWhastUP.Button2Click(Sender: TObject);
begin
  Inject1.getAllContacts;
end;

procedure TFrmWhastUP.Button3Click(Sender: TObject);
begin
  Inject1.getAllChats;
end;

procedure TFrmWhastUP.Button4Click(Sender: TObject);
begin
  if not Inject1.Auth then
    Exit;

  Inject1.Disconnect;
end;

procedure TFrmWhastUP.Button6Click(Sender: TObject);
begin
  // Funcao experimentar para configuraca de proxy de rede(Ainda nao testada)
  // if not TInject1.ConfigureNetwork Then
  // ShowMessage('Erro ao tentar iniciar configuração');
  ShowMessage('Acesse o codigo. Access the code.');
end;

procedure TFrmWhastUP.btStatusBatClick(Sender: TObject);
begin
  if not Inject1.Auth then
    Exit;

  Inject1.GetBatteryStatus;
end;

procedure TFrmWhastUP.btSendTextClick(Sender: TObject);
begin
  try
    if not Inject1.Auth then
      Exit;

    Inject1.send(ed_num.text, mem_message.text);
  finally
    ed_num.SelectAll;
    ed_num.SetFocus;
  end;
end;

procedure TFrmWhastUP.Button7Click(Sender: TObject);
begin
  Inject1.GetUnReadMessages;
end;

procedure TFrmWhastUP.chk_3Click(Sender: TObject);
begin
  ExecuteFilter;
end;

procedure TFrmWhastUP.ed_numChange(Sender: TObject);
var
  LRet: TStringList;
  I: Integer;
  Ltexto: String;
begin
  // Esta processando outro CHANGE
  if not CheckBox5.Checked then
    Exit;

  if ed_num.AutoComplete = false Then
    Exit;

  {
    ##### modo 1
    TInject1.GetContacts(ComboBox1.Text, ComboBox1.Items);
    if ComboBox1.Items.Count <= 0 then
    ComboBox1.Style := csSimple else
    ComboBox1.Style := csOwnerDrawFixed;


    ##### modo 2
  }

  LRet := TStringList.Create;
  ed_num.AutoComplete := false;
  Ltexto := ed_num.text;
  try
    ed_num.Items.Clear;
    if LRet.Count <= 0 then
      ed_num.Style := csSimple
    else
      ed_num.Style := csDropDown;

    for I := 0 to LRet.Count - 1 do
      ed_num.Items.Add(LRet.Strings[I]);
  finally
    ed_num.text := Ltexto;
    ed_num.SelStart := Length(Ltexto);
    ed_num.AutoComplete := True;
    FreeAndNil(LRet);
  end;
end;

procedure TFrmWhastUP.ed_numSelect(Sender: TObject);
begin
  if not CheckBox5.Checked then
    Exit;

  if (ed_num.ItemIndex >= 0) and (ed_num.Items.Count > 0) then
  Begin
    ed_num.AutoComplete := false;
    ed_num.text := ed_num.Items.Strings[ed_num.ItemIndex];
    ed_num.AutoComplete := True;
  End;
end;

procedure TFrmWhastUP.ExecuteFilter;
begin
  //
end;

procedure TFrmWhastUP.Edt_DDIPDRExit(Sender: TObject);
begin
  if FIniciando then
    Exit;

  Inject1.Config.AutoDelete := chk_apagarMsg.Checked;
  // TInject1.Config.AutoStart           := chk_AutoStart.Checked;

  Inject1.Config.ControlSendTimeSec := StrToIntDef(LabeledEdit1.text, 8);
  Inject1.Config.SecondsMonitor := StrToIntDef(LabeledEdit2.text, 3);


  // TInject1.Config.ShowRandom          := .Checked;
  // TInject1.Config.SyncContacts        := .Checked;

  Inject1.AjustNumber.LengthDDI := StrToIntDef(Edt_LengDDI.text, 2);
  Inject1.AjustNumber.LengthDDD := StrToIntDef(Edt_LengDDD.text, 2);
  Inject1.AjustNumber.LengthPhone := StrToIntDef(Edt_LengFone.text, 8);
  Inject1.AjustNumber.DDIDefault := StrToIntDef(Edt_DDIPDR.text, 55);
  Inject1.AjustNumber.AllowOneDigitMore := CheckBox4.Checked;

  ExecuteFilter;

  Inject1.LanguageInject := TLanguageInject(ComboBox1.ItemIndex);
end;

procedure TFrmWhastUP.Inject1DisconnectedBrute(Sender: TObject);
begin
  // ShowMessage('Conexão foi finalizada pelo celular');
end;

procedure TFrmWhastUP.Inject1ErroAndWarning(Sender: TObject;
  const PError, PInfoAdc: string);
begin
  Timer2.Enabled := false;
  Lbl_Avisos.Caption := PError + ' -> ' + PInfoAdc;
  Lbl_Avisos.Font.Color := clBlack;

  Timer2.Enabled := True;
end;

procedure TFrmWhastUP.Inject1GetAllContactList(const AllContacts
  : TRetornoAllContacts);
var
  AContact: TContactClass;
begin
  listaContatos.Clear;

  for AContact in AllContacts.result do
  begin
    if chk_grupos.Checked = True then
    begin
      if (AContact.name = '') or (AContact.name.IsEmpty = True) then
        AddContactList(AContact.id);
    end
    else
    Begin
      AddContactList(AContact.id + ' ' + AContact.name);
    End;
  end;
  AContact := nil;
end;

procedure TFrmWhastUP.Inject1GetBatteryLevel(Sender: TObject);
begin
  Lbl_Avisos.Caption := 'O telefone ' + TInject(Sender).MyNumber + ' está com '
    + TInject(Sender).BatteryLevel.ToString + '% de bateria';
  btStatusBat.Caption := 'Status da bateria (' + TInject(Sender)
    .BatteryLevel.ToString + '%)';
end;

procedure TFrmWhastUP.Inject1GetChatList(const Chats: TChatList);
var
  AChat: TChatClass;
begin
  listaChats.Clear;
  for AChat in Chats.result do
    AddChatList('(' + AChat.unreadCount.ToString + ') ' + AChat.name + ' - ' +
      AChat.id);
end;

procedure TFrmWhastUP.Inject1GetCheckIsValidNumber(Sender: TObject;
  Number: string; IsValid: Boolean);
begin
  if IsValid then
    ShowMessage('Whatsapp Valid')
  else
    ShowMessage('Whatsapp Invalid');
end;

procedure TFrmWhastUP.Inject1GetMyNumber(Sender: TObject);
begin
  lblNumeroConectado.Caption := TInject(Sender).MyNumber;
end;

procedure TFrmWhastUP.Inject1GetQrCode(Const Sender: TObject;
  const QrCode: TResultQRCodeClass);
begin
  if Inject1.FormQrCodeType = TFormQrCodeType(Ft_none) then
    Image1.Picture := QrCode.AQrCodeImage
  else
    Image1.Picture := nil; // Limpa foto
end;

procedure TFrmWhastUP.Inject1GetStatus(Sender: TObject);
// Const PStatus : TStatusType; Const PFormQrCode: TFormQrCodeType);
var
  I: Integer;
begin
  if not Assigned(Sender) Then
    Exit;

  try
    TabSheet3.TabVisible := (TInject(Sender).Status = Inject_Initialized);
    TabSheet4.TabVisible := (TInject(Sender).Status = Inject_Initialized);
  Except
  end;

  if (TInject(Sender).Status = Inject_Initialized) then
  begin
    lblStatus.Caption := 'Online';
    lblStatus.Font.Color := $0000AE11;
    SpeedButton3.Enabled := True;
    FrmServidor.Panel1.Caption := 'ONLINE';
    FrmServidor.Panel1.Font.Color := clgreen;
    FrmServidor.TY.IconIndex := 0;

    if not FrmServidor.ButtonStart.Enabled then
      FrmServidor.TY.Hint := 'DataSnap: ON / WhatsAPP: ON'
    else
      FrmServidor.TY.Hint := 'DataSnap: OFF / WhatsAPP: ON';

    for I := 0 to Screen.CustomFormCount - 1 do
    begin
      { O Form principal fica aberto, né!!! }
      if Screen.CustomForms[I] <> Application.MainForm then
        Screen.CustomForms[I].Hide;
    end;

  end
  else
  begin
    SpeedButton3.Enabled := false;
    lblStatus.Caption := 'Offline';
    lblStatus.Font.Color := $002894FF;
    FrmServidor.Panel1.Caption := 'OFFLINE';
    FrmServidor.Panel1.Font.Color := clBlack;

    if not FrmServidor.ButtonStart.Enabled then
      FrmServidor.TY.Hint := 'DataSnap: ON / WhatsAPP: OFF'
    else
      FrmServidor.TY.Hint := 'DataSnap: OFF / WhatsAPP: OFF';

    FrmServidor.TY.IconIndex := 1;
  end;

  StatusBar1.Panels[1].text := lblStatus.Caption;
  whatsOn.Visible := SpeedButton3.Enabled;
  lblNumeroConectado.Visible := whatsOn.Visible;
  whatsOff.Visible := Not whatsOn.Visible;

  Label3.Visible := false;
  case TInject(Sender).Status of
    Server_ConnectedDown:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_Disconnected:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_Disconnecting:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_Connected:
      Label3.Caption := '';
    Server_Connecting:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Initializing:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Initialized:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_ConnectingNoPhone:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_ConnectingReaderCode:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_TimeOut:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Destroying:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Destroy:
      Label3.Caption := TInject(Sender).StatusToStr;
  end;
  If Label3.Caption <> '' Then
    Label3.Visible := True;

  If TInject(Sender).Status in [Server_ConnectingNoPhone, Server_TimeOut] Then
  Begin
    if TInject(Sender).FormQrCodeType = Ft_Desktop then
    Begin
      if TInject(Sender).Status = Server_ConnectingNoPhone then
        Inject1.FormQrCodeStop;
    end
    else
    Begin
      if TInject(Sender).Status = Server_ConnectingNoPhone then
      Begin
        if not TInject(Sender).FormQrCodeShowing then
          TInject(Sender).FormQrCodeShowing := True;
      end
      else
      begin
        TInject(Sender).FormQrCodeReloader;
      end;
    end;
  end;
end;

procedure TFrmWhastUP.Inject1GetUnReadMessages(Chats: TChatList);
var
  AChat: TChatClass;
  AMessage: TMessagesClass;
  contato, telefone: string;
begin
  for AChat in Chats.result do
  begin
    for AMessage in AChat.Messages do
    begin
      if not AChat.isGroup then // Não exibe mensages de grupos
      begin
        if not AMessage.Sender.isMe then // Não exibe mensages enviadas por mim
        begin
          memo_unReadMessagen.Clear;
          // memo_unReadMessagen.Lines.Add(PChar( 'Nome Contato: ' + Trim(AMessage.Sender.pushName)));
          // memo_unReadMessagen.Lines.Add(PChar( 'Chat Id     : ' + AChat.id));
          // memo_unReadMessagen.Lines.Add(PChar(AMessage.mediaData.&type) + 'Lat: '+AMessage.lat.ToString + ' Long: '+ AMessage.lng.ToString);
          memo_unReadMessagen.Lines.Add(PChar(AMessage.body));

          telefone := Copy(AChat.id, 3, Pos('@', AChat.id) - 3);
          contato := AMessage.Sender.pushName;
          Inject1.ReadMessages(AChat.id);

          if chk_AutoResposta.Checked then
            VerificaPalavraChave(AMessage.body, '', telefone, contato);
        end;
      end;
    end;
  end;
end;

procedure TFrmWhastUP.Inject1IsConnected(Sender: TObject; Connected: Boolean);
begin
  if Connected = True then
    ShowMessage('Conectado / Connected')
  else
    ShowMessage('Desconectado / Not connected')
end;

procedure TFrmWhastUP.Inject1LowBattery(Sender: TObject);
begin
  Timer2.Enabled := false;
  Lbl_Avisos.Caption := 'Alarme de BATERIA.  Você está com ' + TInject(Sender)
    .BatteryLevel.ToString + '%';
  Lbl_Avisos.Font.Color := clRed;
  Timer2.Enabled := True;
end;

procedure TFrmWhastUP.listaChatsDblClick(Sender: TObject);
begin
  ed_num.text := Inject1.GetChat(listaChats.Selected.Index).id;
end;

procedure TFrmWhastUP.listaContatosClick(Sender: TObject);
begin
  mem_message.text := Copy(listaContatos.Items[listaContatos.Selected.Index]
    .SubItems[1], 0, Pos('@', listaContatos.Items[listaContatos.Selected.Index]
    .SubItems[1])) + 'c.us';
end;

procedure TFrmWhastUP.listaContatosDblClick(Sender: TObject);
begin
  ed_num.text := Copy(listaContatos.Items[listaContatos.Selected.Index].SubItems
    [1], 0, Pos('@', listaContatos.Items[listaContatos.Selected.Index].SubItems
    [1])) + 'c.us';
end;

procedure TFrmWhastUP.SpeedButton1Click(Sender: TObject);
var
  I: Integer;
begin

//  if not Inject1.Auth(false) then
 // Begin
    Inject1.FormQrCodeType := TFormQrCodeType(Rdb_FormaConexao.ItemIndex);
    Inject1.FormQrCodeStart;
 // End;

  //if not Inject1.FormQrCodeShowing then
    Inject1.FormQrCodeShowing := True;

end;

procedure TFrmWhastUP.SpeedButton2Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'http://mikelustosa.kpages.online/tinject',
    '', '', 1);
end;

procedure TFrmWhastUP.SpeedButton3Click(Sender: TObject);
begin
  if not Inject1.Auth then
    Exit;

  Inject1.Logtout;
  Inject1.Disconnect;
end;

procedure TFrmWhastUP.Timer2Timer(Sender: TObject);
begin
  Lbl_Avisos.Caption := '';
  Timer2.Enabled := false;
end;

procedure TFrmWhastUP.TrayIcon1Click(Sender: TObject);
begin
  TrayIcon1.Visible := false;
  Show();
  WindowState := wsNormal;
  Application.BringToFront();
end;

function TFrmWhastUP.VerificaPalavraChave(pMensagem, pSessao, pTelefone,
  pContato: String): Boolean;
begin
  result := false;
  if (Pos('OLA', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('OLÁ', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('BOM DIA', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('BOA TARDE', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('BOA NOITE', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('INÍCIO', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('HELLO', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('HI', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('INICIO', AnsiUpperCase(pMensagem)) > 0) or
    (Pos('OI', AnsiUpperCase(pMensagem)) > 0) then
  begin
    mensagem := Inject1.Emoticons.AtendenteH + 'Olá *' + pContato + '!*\n\n' +
      'Você está no auto atendimento do *TInject*!\n\n' +
      'Digite um número:\n\n' + Inject1.Emoticons.Um + ' Suporte\n\n' +
      Inject1.Emoticons.Dois + ' Consultar CEP\n\n' + Inject1.Emoticons.Tres +
      ' Financeiro\n\n' + Inject1.Emoticons.Quatro +
      ' Horários de atendimento\n\n';
    Inject1.SendFile(pTelefone, ExtractFileDir(Application.ExeName) +
      '\Img\softmais.png', mensagem);
    result := True;
    Exit;
  end;
  Exit;
end;

procedure TFrmWhastUP.whatsOnClick(Sender: TObject);
begin
  if not Inject1.FormQrCodeShowing then
    Inject1.FormQrCodeShowing := True;
end;

procedure TFrmWhastUP.reconectar;
begin
  // Inject1.Logtout;
  // Inject1.Disconnect;
  // Inject1.
  Sleep(5000);
  Inject1.FormQrCodeType := TFormQrCodeType(0);
  Inject1.FormQrCodeStart;

  while FrmServidor.Panel1.Caption <> 'ONLINE' do
  begin
    Application.ProcessMessages;
  end;
end;

end.
