unit UManConfigura;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.ImageList, Vcl.ImgList, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons,
  cxControls, cxContainer, cxEdit, cxTextEdit, FileCtrl, ACBrBase, ACBrEnterTab, cxMaskEdit,
  cxDropDownEdit, cxCalc, Vcl.ComCtrls, System.IniFiles, Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmManConfigura = class(TForm)
    pnlTopo: TPanel;
    pnlDados: TPanel;
    pnlRodape: TPanel;
    btnConfirmar: TcxButton;
    btnFechar: TcxButton;
    dlgOpen: TOpenDialog;
    ACBrEnterTab: TACBrEnterTab;
    pgcManutencao: TPageControl;
    tsPrincipal: TTabSheet;
    pnlBancoDados: TPanel;
    grpDados: TGroupBox;
    lblUserName: TLabel;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    edtUsarName: TcxTextEdit;
    edtPassword: TEdit;
    chkWindows: TCheckBox;
    tsCloud: TTabSheet;
    pnlCloud: TPanel;
    grpCloud: TGroupBox;
    chkAmazon: TCheckBox;
    edtBucket: TcxTextEdit;
    lbl2: TLabel;
    edtBucketPasta: TcxTextEdit;
    lbl5: TLabel;
    lblMensagem: TLabel;
    tsEMail: TTabSheet;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    edtRemetente: TcxTextEdit;
    lbl21: TLabel;
    Label2: TLabel;
    edtDestinatario1: TcxTextEdit;
    lbl6: TLabel;
    edtDestinatario2: TcxTextEdit;
    edtValidade: TcxCalcEdit;
    lbl7: TLabel;
    lbl41: TLabel;
    edtDatabase: TJvComboEdit;
    edtDll: TJvComboEdit;
    edtBackup: TJvComboEdit;
    edtPorta: TcxTextEdit;
    Label1: TLabel;
    Label3: TLabel;
    edtServer: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnBackupClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure chkWindowsClick(Sender: TObject);
    procedure edtUsarNameEnter(Sender: TObject);
    procedure edtPasswordEnter(Sender: TObject);
    procedure edtDatabaseEnter(Sender: TObject);
    procedure edtBackupEnter(Sender: TObject);
    procedure chkAmazonClick(Sender: TObject);
    procedure edtBucketEnter(Sender: TObject);
    procedure edtBucketPastaEnter(Sender: TObject);
    procedure edtValidadeEnter(Sender: TObject);
    procedure edtRemetenteEnter(Sender: TObject);
    procedure edtDestinatario1Enter(Sender: TObject);
    procedure edtDestinatario2Enter(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure edtDllButtonClick(Sender: TObject);
    procedure edtDatabaseButtonClick(Sender: TObject);
    procedure edtDllEnter(Sender: TObject);
    procedure edtBackupButtonClick(Sender: TObject);
    procedure edtServerEnter(Sender: TObject);
  private
    { Private declarations }
    procedure GravarIni();
  public
    { Public declarations }
  end;

var
  frmManConfigura: TfrmManConfigura;
  podeFechar: Boolean;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TfrmManConfigura.btnBackupClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  edtBackup.Text := (selDir);
end;

procedure TfrmManConfigura.btnConfirmarClick(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja GRAVAR a Configuração?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Self.GravarIni;
    //Se o diretorio não existir crio o mesmo
    if not DirectoryExists(edtBackup.Text) then
      ForceDirectories(edtBackup.Text);
    //fecho formulario
    ModalResult := mrOk;
  end;
end;

procedure TfrmManConfigura.btnFecharClick(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja CANCELAR a operação?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    ModalResult := mrCancel;
  end;
end;

procedure TfrmManConfigura.chkAmazonClick(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar se o usuário irá fazer o backup nas nuvens.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.chkWindowsClick(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar se o backup irá iniciar junto com o windows.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtValidadeEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar a validade do backup.' +
                         sLineBreak +
                         'Aqui você informa quantos dias o arquivo ficará disponível para download.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtRemetenteEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar e-mail para receber as informações do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtDestinatario1Enter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar e-mail para receber as informações do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtDestinatario2Enter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar e-mail para receber as informações do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtDllButtonClick(Sender: TObject);
begin
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione a dll do banco de dados';
  dlgOpen.DefaultExt := '*.dll';
  dlgOpen.Filter := 'Arquivos (*.dll)|*.dll|';
  if dlgOpen.Execute then
  begin
   edtDll.Text := dlgOpen.FileName;
  end;
end;

procedure TfrmManConfigura.edtDllEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar a Dll do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtBackupEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar o caminho onde será salvo os arquivos temporários do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtBucketEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar o nome do bucket do cliente.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtBucketPastaEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar a pasta onde será copiado os arquivos do cliente.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtDatabaseButtonClick(Sender: TObject);
begin
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione o Arquivo do Banco de Dados';
  dlgOpen.DefaultExt := '*.fdb';
  dlgOpen.Filter := 'Arquivos (*.fdb)|*.fdb|';
  if dlgOpen.Execute then
  begin
   edtDatabase.Text := dlgOpen.FileName;
  end;
end;

procedure TfrmManConfigura.edtDatabaseEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar o caminho do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtPasswordEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar a senha do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtServerEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar o IP/Nome do servidor onde se encontra o banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.edtUsarNameEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar o Usuário do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfigura.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
  begin
    btnConfirmarClick(Sender);
    Exit;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    btnFecharClick(Sender);
    Exit;
  end;
end;

procedure TfrmManConfigura.FormShow(Sender: TObject);
begin
  pgcManutencao.ActivePage := tsPrincipal;
  TGlobal.GetInstance.LerIni;
  edtServer.Text      := TGlobal.GetInstance.TServer;
  edtUsarName.Text    := TGlobal.GetInstance.TUserName;
  edtPassword.Text    := TGlobal.GetInstance.TPassword;
  edtDatabase.Text    := TGlobal.GetInstance.TDatabase;
  edtBackup.Text      := TGlobal.GetInstance.TBackup;
  chkWindows.Checked  := TGlobal.GetInstance.TIniWindows;
  chkAmazon.Checked   := TGlobal.GetInstance.TContaAmazon;
  edtBucket.Text      := TGlobal.GetInstance.TBucket;
  edtBucketPasta.Text := TGlobal.GetInstance.TBucketPasta;
  edtValidade.Text    := IntToStr(TGlobal.GetInstance.TValidade);
  edtPorta.Text       := TGlobal.GetInstance.TPorta;
  edtDll.Text         := TGlobal.GetInstance.TDll;
  edtRemetente.Text   := TGlobal.GetInstance.TRemetente;
  edtDestinatario1.Text := TGlobal.GetInstance.TEmail1;
  edtDestinatario2.Text := TGlobal.GetInstance.TEmail2;
  edtServer.SetFocus;
end;

procedure TfrmManConfigura.GravarIni;
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Backup.ini';

  if FileExists(ArqINI) then
    DeleteFile(ArqINI);

  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteString('GERAL', 'Versão', '1.0');
     vINI.WriteBool('GERAL', 'Iniciar Windows', chkWindows.Checked);

     vINI.WriteString('BACKUP', 'Server', Trim(edtServer.Text));
     vINI.WriteString('BACKUP', 'UserName', Trim(edtUsarName.Text));
     vINI.WriteString('BACKUP', 'Password', Trim(edtPassword.Text));
     vINI.WriteString('BACKUP', 'Database', Trim(edtDatabase.Text));
     vINI.WriteString('BACKUP', 'Porta', Trim(edtPorta.Text));
     vINI.WriteString('BACKUP', 'Dll', Trim(edtDll.Text));
     vINI.WriteString('BACKUP', 'Backup', Trim(edtBackup.Text));
     vINI.WriteString('BACKUP', 'Validade', Trim(edtValidade.Text));

     vINI.WriteBool('CLOUD', 'Amazon', chkAmazon.Checked);
     vINI.WriteString('CLOUD', 'Bucket', Trim(edtBucket.Text));
     vINI.WriteString('CLOUD', 'Bucket_Pasta', Trim(edtBucketPasta.Text));

     vINI.WriteString('E-MAIL', 'Remetente', Trim(edtRemetente.Text));
     vINI.WriteString('E-MAIL', 'Destinatario1', Trim(edtDestinatario1.Text));
     vINI.WriteString('E-MAIL', 'Destinatario2', Trim(edtDestinatario2.Text));

     //Gravo se vai iniciar junto com o windows
     try
       TGlobal.GetInstance.GravarRegistroWindows(HKEY_LOCAL_MACHINE,
                                                'Software\Microsoft\Windows\CurrentVersion\Run',
                                                'BackupParmatech', ExtractFilePath(Application.ExeName) + 'Backup.exe',
                                                chkWindows.Checked);

     except
       raise Exception.Create('Erro ao gravar o registro no windows.');
     end;
  finally
     vINI.Free ;
  end ;
end;

procedure TfrmManConfigura.edtBackupButtonClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  edtBackup.Text := (selDir);
end;

procedure TfrmManConfigura.pgcManutencaoChange(Sender: TObject);
begin
  if (pgcManutencao.ActivePage = tsPrincipal) then
    edtUsarName.SetFocus
  else
  if (pgcManutencao.ActivePage = tsCloud) then
    chkAmazon.SetFocus
  else
  if (pgcManutencao.ActivePage = tsEMail) then
    edtRemetente.SetFocus
end;

end.
