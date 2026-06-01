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
  cxDropDownEdit, cxCalc, Vcl.ComCtrls, System.IniFiles, Vcl.Mask, JvExMask, JvToolEdit, cxCheckBox, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, JvSpin, JvDBSpinEdit, JvBaseEdits, JvDBControls,
  Vcl.DBCtrls, UManPadrao;

type
  TfrmManConfigura = class(TFrmManPadrao)
    dlgOpen: TOpenDialog;
    ACBrEnterTab: TACBrEnterTab;
    pnlDados: TPanel;
    pgcManutencao: TPageControl;
    tsDadosPrincipais: TTabSheet;
    pnlDadosPrincipais: TPanel;
    pnlTopo: TPanel;
    pnlControles: TPanel;
    lblMensagem: TLabel;
    btnFechar: TBitBtn;
    btnCancelar: TBitBtn;
    btnConfirmar: TBitBtn;
    tsCloud: TTabSheet;
    tsEmail: TTabSheet;
    grpDados: TGroupBox;
    lblUserName: TLabel;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    lbl41: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    lbl37: TLabel;
    edtDll: TJvComboEdit;
    chckCON_INICIAR_WINDOWS: TcxDBCheckBox;
    dbcbbCON_PROTOCOLO: TJvDBComboBox;
    dbedtCON_SERVER: TcxDBTextEdit;
    dbedtCON_USER_NAME: TcxDBTextEdit;
    dbedtCON_PASSWORD: TcxDBTextEdit;
    dbedtCON_PORTA: TJvDBCalcEdit;
    edtCON_DIAS_ARMAZENAR: TJvDBSpinEdit;
    dbedtCON_DATABASE: TJvDBComboEdit;
    dbedtCON_BACKUP: TJvDBComboEdit;
    pnlCloud: TPanel;
    grpCloud: TGroupBox;
    lbl2: TLabel;
    lbl5: TLabel;
    chkAmazon: TCheckBox;
    edtBucket: TcxTextEdit;
    edtBucketPasta: TcxTextEdit;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    lbl21: TLabel;
    Label2: TLabel;
    lbl6: TLabel;
    edtRemetente: TcxTextEdit;
    edtDestinatario1: TcxTextEdit;
    edtDestinatario2: TcxTextEdit;
    procedure FormShow(Sender: TObject);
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
    procedure edtDllEnter(Sender: TObject);
    procedure edtServerEnter(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCON_DATABASEButtonClick(Sender: TObject);
    procedure dbedtCON_BACKUPButtonClick(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  frmManConfigura: TfrmManConfigura;
  podeFechar: Boolean;

implementation

uses
  UClassGlobal, UDMBackup, UClassBackup;

{$R *.dfm}

procedure TfrmManConfigura.btnCancelarClick(Sender: TObject);
begin
  try
    if (((Acao = 'A') or (Acao = 'I')) and
       (MessageDlg('Deseja cancelar a ' +
                    TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') +
                    ' da configuração?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
        Exit;

    UClassBackup.FinalizarCadastroConfig('CAN', Acao);

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfigura.btnConfirmarClick(Sender: TObject);
begin
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassBackup.FinalizarCadastroConfig('CON', Acao);

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
    end;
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

procedure TfrmManConfigura.dbedtCON_BACKUPButtonClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  DMBackup.fdqryTB_CONFIGURACON_BACKUP.AsString := (selDir);
end;

procedure TfrmManConfigura.dbedtCON_DATABASEButtonClick(Sender: TObject);
begin
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione o Arquivo do Banco de Dados';
  dlgOpen.DefaultExt := '*.fdb';
  dlgOpen.Filter := 'Arquivos (*.fdb)|*.fdb|';
  if dlgOpen.Execute then
   DMBackup.fdqryTB_CONFIGURACON_DATABASE.AsString := dlgOpen.FileName;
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
  pgcManutencao.ActivePage := tsDadosPrincipais;
  try
    UClassBackup.IniciarCadastroConfig(Acao, ParametroAbertura);
    dbcbbCON_PROTOCOLO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManConfigura.pgcManutencaoChange(Sender: TObject);
begin
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
    dbcbbCON_PROTOCOLO.SetFocus
  else
  if (pgcManutencao.ActivePage = tsCloud) then
    chkAmazon.SetFocus
  else
  if (pgcManutencao.ActivePage = tsEMail) then
    edtRemetente.SetFocus
end;

end.
