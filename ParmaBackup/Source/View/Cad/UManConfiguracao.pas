unit UManConfiguracao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.FileCtrl,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, JvDBControls, JvSpin, JvDBSpinEdit, JvBaseEdits, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.DBCtrls, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxDateRanges, dxScrollbarAnnotations;

type
  TfrmManConfiguracao = class(TFrmManPadrao)
    lblMensagem: TLabel;
    pnlTopo: TPanel;
    dlgOpen: TOpenDialog;
    grpDados: TGroupBox;
    lblUserName: TLabel;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    lbl41: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl37: TLabel;
    chckCON_INICIAR_WINDOWS: TcxDBCheckBox;
    dbedtCON_SERVER: TcxDBTextEdit;
    dbedtCON_USER_NAME: TcxDBTextEdit;
    dbedtCON_PASSWORD: TcxDBTextEdit;
    dbedtCON_PORTA: TJvDBCalcEdit;
    edtCON_DIAS_ARMAZENAR: TJvDBSpinEdit;
    dbedtCON_DATABASE: TJvDBComboEdit;
    dbedtCON_BACKUP: TJvDBComboEdit;
    tsCloud: TTabSheet;
    tsEMail: TTabSheet;
    pnlCloud: TPanel;
    grpCloud: TGroupBox;
    lbl2: TLabel;
    lbl5: TLabel;
    pnl1: TPanel;
    dbcbbCON_PROTOCOLO: TDBComboBox;
    chckCON_CLOUD: TcxDBCheckBox;
    dbedtCON_BUCKET: TcxDBTextEdit;
    dbedtCON_BUCKET_PASTA: TcxDBTextEdit;
    grpEmail: TGroupBox;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    edtDestinatario: TcxTextEdit;
    cxgrdListaEMail: TcxGrid;
    cxgrdbtblvw4: TcxGridDBTableView;
    cxgrdlvl5: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw4EMA_EMAIL: TcxGridDBColumn;
    dbedtCON_DLL: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure chkWindowsClick(Sender: TObject);
    procedure chkAmazonClick(Sender: TObject);
    procedure edtBucketEnter(Sender: TObject);
    procedure edtBucketPastaEnter(Sender: TObject);
    procedure edtRemetenteEnter(Sender: TObject);
    procedure edtDestinatario1Enter(Sender: TObject);
    procedure edtDestinatario2Enter(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure edtDllEnter(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCON_DATABASEButtonClick(Sender: TObject);
    procedure dbedtCON_BACKUPButtonClick(Sender: TObject);
    procedure dbedtCON_USER_NAMEEnter(Sender: TObject);
    procedure edtCON_DIAS_ARMAZENAREnter(Sender: TObject);
    procedure dbedtCON_DATABASEEnter(Sender: TObject);
    procedure dbedtCON_BACKUPEnter(Sender: TObject);
    procedure dbedtCON_PASSWORDEnter(Sender: TObject);
    procedure dbedtCON_SERVEREnter(Sender: TObject);
    procedure dbcbbCON_PROTOCOLOEnter(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure dbedtCON_DLLButtonClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManConfiguracao: TfrmManConfiguracao;

implementation

uses
  UClassGlobal, UDMBackup, UClassBackup;

{$R *.dfm}

procedure TfrmManConfiguracao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I')) and
       (MessageDlg('Deseja cancelar a ' +
                    TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') +
                    ' da configuração?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
        Exit;

    UClassBackup.FinalizarCadastroConfig('CAN', Acao);

    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguracao.btnConfirmarClick(Sender: TObject);
  var
    vHintCon: THintWindow;
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassBackup.FinalizarCadastroConfig('CON', Acao);

    // CARREGAR PARÂMETROS DO SISTEMA
    vHintCon := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
    try
      TGlobal.GetInstance.CarregarParametrosSistema();
    finally
      FreeAndNil(vHintCon);
    end;

    try
      TGlobal.GetInstance.GravarRegistroWindows(HKEY_LOCAL_MACHINE,
                                                'Software\Microsoft\Windows\CurrentVersion\Run',
                                                'BackupParmatech', ExtractFilePath(Application.ExeName) + 'Backup.exe',
                                                TGlobal.GetInstance.TIniWindows);

//      if (TGlobal.GetInstance.TIniWindows = True) then
//        MessageDlg('Registro gravado com sucesso!', mtInformation, [mbOk], 0)
//      else
//        MessageDlg('Registro apagado com sucesso!', mtInformation, [mbOk], 0);
    except
      MessageDlg('Erro ao executar comando!', mtInformation, [mbOk], 0);
    end;

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguracao.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (DMBackup.fdqryLISTA_EMAIL.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      DMBackup.fdqryLISTA_EMAIL.Delete;
      DMBackup.fdqryLISTA_EMAIL.Refresh;
    end;
  end;
end;

procedure TfrmManConfiguracao.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not(UClassBackup.VerificaSeExisteEMail(edtDestinatario.Text)) then
  begin
    UClassBackup.InserirTabelaEMail(edtDestinatario.Text);
    edtDestinatario.Clear;
  end;
  DMBackup.fdqryLISTA_EMAIL.Refresh;
  edtDestinatario.SetFocus;
end;

procedure TfrmManConfiguracao.chkAmazonClick(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar se o usuário irá fazer o backup nas nuvens.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.chkWindowsClick(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar se o backup irá iniciar junto com o windows.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.dbcbbCON_PROTOCOLOEnter(Sender: TObject);
begin
  inherited;
  lblMensagem.Caption := 'Informar o Protocolo de conexão com o banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.dbedtCON_BACKUPButtonClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  DMBackup.fdqryTB_CONFIGURACON_BACKUP.AsString := (selDir);
end;

procedure TfrmManConfiguracao.dbedtCON_BACKUPEnter(Sender: TObject);
begin
  inherited;
  lblMensagem.Caption := 'Informar o caminho onde será salvo os arquivos temporários do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.dbedtCON_DATABASEButtonClick(Sender: TObject);
begin
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione o Arquivo do Banco de Dados';
  dlgOpen.DefaultExt := '*.fdb';
  dlgOpen.Filter := 'Arquivos (*.fdb)|*.fdb|';
  if dlgOpen.Execute then
   DMBackup.fdqryTB_CONFIGURACON_DATABASE.AsString := dlgOpen.FileName;
end;

procedure TfrmManConfiguracao.dbedtCON_DATABASEEnter(Sender: TObject);
begin
  inherited;
  lblMensagem.Caption := 'Informar o caminho do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.dbedtCON_DLLButtonClick(Sender: TObject);
begin
  inherited;
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione a dll do banco de dados';
  dlgOpen.DefaultExt := '*.dll';
  dlgOpen.Filter := 'Arquivos (*.dll)|*.dll|';
  if dlgOpen.Execute then
  begin
   DMBackup.fdqryTB_CONFIGURACON_DLL.AsString := dlgOpen.FileName;
  end;
end;

procedure TfrmManConfiguracao.dbedtCON_PASSWORDEnter(Sender: TObject);
begin
  inherited;
  lblMensagem.Caption := 'Informar a senha do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.dbedtCON_SERVEREnter(Sender: TObject);
begin
  inherited;
  lblMensagem.Caption := 'Informar o IP/Nome do servidor onde se encontra o banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.dbedtCON_USER_NAMEEnter(Sender: TObject);
begin
  inherited;
  lblMensagem.Caption := 'Informar o Usuário do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.edtRemetenteEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar e-mail para receber as informações do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.edtDestinatario1Enter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar e-mail para receber as informações do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.edtDestinatario2Enter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar e-mail para receber as informações do backup.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.edtDllEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar a Dll do banco de dados.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.edtBucketEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar o nome do bucket do cliente.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.edtBucketPastaEnter(Sender: TObject);
begin
  lblMensagem.Caption := 'Informar a pasta onde será copiado os arquivos do cliente.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.edtCON_DIAS_ARMAZENAREnter(Sender: TObject);
begin
  inherited;
  lblMensagem.Caption := 'Informar a validade do backup.' +
                         sLineBreak +
                         'Aqui você informa quantos dias o arquivo ficará disponível para download.';
  lblMensagem.Refresh;
end;

procedure TfrmManConfiguracao.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmManConfiguracao.FormShow(Sender: TObject);
begin
  inherited;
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

procedure TfrmManConfiguracao.pgcManutencaoChange(Sender: TObject);
begin
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
    dbcbbCON_PROTOCOLO.SetFocus
  else
  if (pgcManutencao.ActivePage = tsCloud) then
    chckCON_CLOUD.SetFocus
  else
  if (pgcManutencao.ActivePage = tsEMail) then
    edtDestinatario.SetFocus
end;

end.
