unit UPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls, Vcl.StdCtrls, FireDAC.Stan.Def,
  FireDAC.Phys.IBWrapper, FireDAC.Phys.FBDef, FireDAC.Phys, FireDAC.Phys.IBBase, FireDAC.Phys.FB,
  FireDAC.Stan.Intf, FireDAC.UI.Intf, FireDAC.VCLUI.Wait, FireDAC.Comp.UI, System.UITypes, System.ImageList,
  Vcl.ImgList, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxBarBuiltInMenu, cxPC, Vcl.Buttons,
  VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart,
  VCLTee.Series, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, VCLTee.DBChart, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxEdit, cxTextEdit, FileCtrl,
  Vcl.Menus, cxButtons, cxProgressBar, Winapi.ShellAPI, Vcl.ComCtrls,
  cxRadioGroup, cxSpinEdit, cxSpinButton, cxMaskEdit, cxDropDownEdit, cxCalc,
  Vcl.Mask,
  ACBrBase, ACBrEnterTab, StrUtils, Vcl.AppEvnts, dxUIAClasses, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, JvExMask, JvToolEdit, JvBaseEdits,
  JvExExtCtrls, JvRadioGroup;

type
  TfrmPrincipal = class(TForm)
    pnlTopo: TPanel;
    FDIBBackup: TFDIBBackup;
    FDPhysFBDriverLink: TFDPhysFBDriverLink;
    FDGUIxWaitCursor: TFDGUIxWaitCursor;
    pnlPage: TPanel;
    pgcBackup: TcxPageControl;
    tsBackup: TcxTabSheet;
    tsRestore: TcxTabSheet;
    pnlBackup: TPanel;
    pnlProgresso: TPanel;
    btnConfiguracao: TBitBtn;
    pnlDados: TPanel;
    grpTamBanco: TGroupBox;
    mmoBackup: TMemo;
    lblTMBanco: TLabel;
    tsAgendamento: TcxTabSheet;
    pnlAgendamento: TPanel;
    chtDestino: TDBChart;
    graPizza: TPieSeries;
    fdmGrafico: TFDMemTable;
    fdqryGraficoGRA_LABELS: TStringField;
    fdqryGraficoGRA_PIE: TCurrencyField;
    FDIBRestore: TFDIBRestore;
    pnlRestore: TPanel;
    Panel1: TPanel;
    mmoRestore: TMemo;
    pnlDadosRestore: TPanel;
    grpArquivoRestore: TGroupBox;
    edtBackupRestaurado: TcxTextEdit;
    grpBancoRestaurado: TGroupBox;
    edtBancoRestaurado: TcxTextEdit;
    dlgOpen: TOpenDialog;
    btnArqBackup: TBitBtn;
    btnArqRestore: TBitBtn;
    pnlStatusProgresso: TPanel;
    pbStatus: TcxProgressBar;
    pnlArquivos: TPanel;
    lblOrigem: TLabel;
    lblDestino: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lblUltimoBackup: TLabel;
    Timer: TTimer;
    statBar: TStatusBar;
    pnlRodape: TPanel;
    lblStatus: TLabel;
    btnConfirmar: TcxButton;
    btnFechar: TcxButton;
    pnlAgenda: TPanel;
    rgOpcoes: TJvRadioGroup;
    edtHora: TJvCalcEdit;
    edtMinuto: TJvCalcEdit;
    btnHora: TcxSpinButton;
    cbbSemana: TComboBox;
    lbl4: TLabel;
    lbl5: TLabel;
    btnMinuto: TcxSpinButton;
    ACBrEnterTab: TACBrEnterTab;
    lblTitProxBackup: TLabel;
    lblProximoBackup: TLabel;
    tryIconUp: TTrayIcon;
    pmTryIcon: TPopupMenu;
    Minimizar1: TMenuItem;
    N1: TMenuItem;
    Fechar1: TMenuItem;
    aplEventos: TApplicationEvents;
    ilImagens: TImageList;
    tsArquivos: TcxTabSheet;
    procedure FDIBBackupProgress(ASender: TFDPhysDriverService; const AMessage: string);
    procedure FDIBRestoreProgress(ASender: TFDPhysDriverService;
      const AMessage: string);
    procedure btnArqBackupClick(Sender: TObject);
    procedure btnArqRestoreClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure rgOpcoesClick(Sender: TObject);
    procedure pgcBackupChange(Sender: TObject);
    procedure btnMinutoPropertiesChange(Sender: TObject);
    procedure btnHoraPropertiesChange(Sender: TObject);
    procedure aplEventosMinimize(Sender: TObject);
    procedure Minimizar1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure tryIconUpBalloonClick(Sender: TObject);
    procedure tryIconUpDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);

  private
    procedure AjustarControles();
    procedure HabilitarBotoes(bHabilitar: Boolean = True);
    procedure GerarBackup;
    procedure GerarRestore;
    function RetornaTamanhoArquivo(pStrArquivo: String): Double;
    procedure RetornaTamanhoDestino(pUnidade: PChar);
    procedure CopiaDeSeguranca();
    function CopiarBackup(pOrigem, pDestino: string): Boolean;
    function CopiarArquivo(pOrigem, pDestino: string): Boolean;
    procedure PreparaNomeArquivos();
    procedure MostrarMensagemStatus(pMensagem: string);
    procedure CompactarArquivo();
    procedure MostrarInformacoes();
    procedure GravarAgendamento();
    procedure HabilitarCampos();
    procedure MostraProximoBackup();
    procedure RestaurarAplicacao();
    procedure FecharAplicacao();
    Function TamanhodoArquivo(vArquivo: string): longword;
    function Extrair_Tamanho_Arquivo(Arquivo: string): Integer;


  end;

var
  frmPrincipal: TfrmPrincipal;
  vExecutaBackup: Boolean;
  vArquivoBackup, vArquivoDestino, vNomeBackup, vArquivoTemp, vUltimoBackup: string;
  vEspacoDisco, vTempoAtualiza: Double;
  pUnidade: PChar;

implementation

uses
  UClassGlobal, UManConfigura, UClassCompactacao;

{$R *.dfm}

procedure TfrmPrincipal.AjustarControles;
var
  vIni: string;
begin
  vIni := ExtractFilePath(Application.ExeName) + 'Backup.ini';
  if FileExists(vIni) then
  begin
    //Seto na aba correta
    pgcBackup.ActivePage := tsBackup;
    //Status compactação
    pnlStatusProgresso.Visible := False;
    pnlStatusProgresso.Refresh;
    //Titulo do Grafico
    chtDestino.Title.Text.Text := '';
    //Informações
    MostrarInformacoes;
  end
  else
    btnConfiguracao.Click;
end;

procedure TfrmPrincipal.btnArqRestoreClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  edtBancoRestaurado.Text := (selDir + '\BANCO_RESTAURADO.FDB');
end;

procedure TfrmPrincipal.btnConfiguracaoClick(Sender: TObject);
begin
  Application.CreateForm(TfrmManConfigura, frmManConfigura);
  try
    if (frmManConfigura.ShowModal = mrOk) then
      AjustarControles;
  finally
    FreeAndNil(frmManConfigura);
  end;
end;

procedure TfrmPrincipal.btnConfirmarClick(Sender: TObject);
begin
  try
    HabilitarBotoes(False);
    PreparaNomeArquivos;
    MostrarInformacoes;
    if (pgcBackup.ActivePage = tsBackup) then
    begin
      GerarBackup;
    end
    else
    if (pgcBackup.ActivePage = tsRestore) then
    begin
      GerarRestore;
    end
    else
    if (pgcBackup.ActivePage = tsAgendamento) then
    begin
      GravarAgendamento;
      pgcBackup.ActivePage := tsBackup;
    end;
  finally
    tryIconUp.Hint := 'Duplo Click para Restaurar';
    pbStatus.Visible := False;
    HabilitarBotoes();
  end;
end;

procedure TfrmPrincipal.btnFecharClick(Sender: TObject);
begin
  Application.Minimize;
end;

procedure TfrmPrincipal.btnHoraPropertiesChange(Sender: TObject);
begin
  edtHora.SetFocus;
end;

procedure TfrmPrincipal.btnMinutoPropertiesChange(Sender: TObject);
begin
  edtMinuto.SetFocus;
end;

procedure TfrmPrincipal.CompactarArquivo;
begin
  MostrarMensagemStatus('Aguarde... Compactando o arquivo.');
  if (TCompactacao.GetInstance.CompactaArquivo(vArquivoBackup, vArquivoTemp)) then
  begin
     MostrarMensagemStatus('Arquivo Compactado com sucesso.');
     //Copia arquivo para o destino
     if not(CopiarBackup(vArquivoTemp, vArquivoDestino)) then
       raise Exception.Create('Erro ao copiar o Backup para o diretório de destino.');
  end
  else
    MostrarMensagemStatus('Erro ao compactar o arquivo.');
end;

procedure TfrmPrincipal.CopiaDeSeguranca;
var
  vOrigem, vCopia: string;
begin
  MostrarMensagemStatus('Aguarde... Realizando cópia de segurança.');

  if FileExists(TGlobal.GetInstance.TDatabase) then
  begin
    vOrigem := TGlobal.GetInstance.TDatabase;
    vCopia := ExtractFilePath(Application.ExeName) + 'COPIA_SEGURANCA';

    if not DirectoryExists(vCopia) then
      ForceDirectories(vCopia);

    if CopiarArquivo(vOrigem, vCopia) then
    begin
      vExecutaBackup := True;
      MostrarMensagemStatus('Cópia de segurança realizada com sucesso.');
    end
    else
    begin
      vExecutaBackup := False;
      MostrarMensagemStatus('Erro ao cópiar o arquivo.');
    end;
  end
  else
  begin
    vExecutaBackup := False;
    MostrarMensagemStatus('Arquivo de origem não encontrado.');
  end
end;

function TfrmPrincipal.CopiarBackup(pOrigem, pDestino: string): Boolean;
var
  vTmOrigem, vTmDestino: Double;
begin
  MostrarMensagemStatus('Aguarde... Verificando se há espaço disponível no disco de destino.');

  vTmOrigem := RetornaTamanhoArquivo(pOrigem);
  vTmDestino := vEspacoDisco;

  if (vTmOrigem > vTmDestino) then
  begin
    MostrarMensagemStatus('Erro ao cópiar o arquivo para o disco de destino.');
    raise Exception.Create('Não há espaço suficiente no disco de destino.');
    Result := False;
    Exit;
  end;

  MostrarMensagemStatus('Aguarde... Copiando o arquivo do Backup para o destino.');

  if not(DirectoryExists(TGlobal.GetInstance.TBackup)) then
     ForceDirectories(TGlobal.GetInstance.TBackup); // aqui ele cria o diretorio mas vc pode por uma frase de alerta blza

  if FileExists(pOrigem) then
  begin
    if CopiarArquivo(pOrigem, TGlobal.GetInstance.TBackup) then
    begin
      Result := True;
      MostrarMensagemStatus('Cópia do Backup realizada com sucesso.');
    end
    else
    begin
      Result := False;
      MostrarMensagemStatus('Erro ao cópiar o Backup.');
    end;
  end
  else
  begin
    Result := False;
    MostrarMensagemStatus('Arquivo de origem não encontrado.');
  end
end;

function TfrmPrincipal.Extrair_Tamanho_Arquivo(Arquivo: string): Integer;
begin
  With TFileStream.Create(Arquivo, fmOpenRead or fmShareExclusive) do
  Try
    Result := Size;
  Finally
    Free;
  End;
end;

procedure TfrmPrincipal.aplEventosMinimize(Sender: TObject);
begin
  Self.Hide;
  Self.WindowState := wsMinimized;
  tryIconUp.Visible := True;
  tryIconUp.Animate := True;
  tryIconUp.BalloonHint := 'Duplo Click para Restaurar';
  tryIconUp.ShowBalloonHint;
end;

procedure TfrmPrincipal.btnArqBackupClick(Sender: TObject);
begin
  dlgOpen.Filter := 'Arquivo Backup (*.fbk)|*.fbk|Todos os arquivos|*.*';
  if dlgOpen.Execute then
    edtBackupRestaurado.Text := dlgOpen.FileName;
end;

procedure TfrmPrincipal.FDIBBackupProgress(ASender: TFDPhysDriverService; const AMessage: string);
begin
  mmoBackup.Lines.Add(AMessage);
end;

procedure TfrmPrincipal.FDIBRestoreProgress(ASender: TFDPhysDriverService;
  const AMessage: string);
begin
  mmoRestore.Lines.Add(AMessage);
end;

procedure TfrmPrincipal.Fechar1Click(Sender: TObject);
begin
  FecharAplicacao;
end;

procedure TfrmPrincipal.FecharAplicacao;
begin
  Self.Close;
end;

procedure TfrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := False;
  if (MessageDlg('Tem certeza que deseja sair do Backup?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CanClose := True;
    Application.Terminate;
  end;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  tryIconUp.Visible := True;
  AjustarControles();
  HabilitarBotoes();
  Self.Hide;
  Self.WindowState := wsMinimized;
  Application.ShowMainForm := False;
end;

procedure TfrmPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmPrincipal.GerarBackup;
begin
  //Verifico se o destino existe
  if not DirectoryExists(TGlobal.GetInstance.TBackup) then
  begin
    raise Exception.Create('Diretório de Destino não encontrado ou não existe.');
    Exit;
  end;
  if (tryIconUp.Visible) then
    tryIconUp.Hint := 'Aguarde... Realizando Backup.';
  //Faço cópia de segurança, pois, na rede não da pra fazer o backu
  CopiaDeSeguranca;
  //Se tudo certo com a cópia de segurança inicio o backup
  if (vExecutaBackup = True) then
  begin
    try
      MostrarMensagemStatus('Aguarde. Realizando o Backup do Banco de Dados!');
      FDIBBackup.UserName  := TGlobal.GetInstance.TUserName; // usuario da base de dados
      FDIBBackup.Password  := TGlobal.GetInstance.TPassword; // senha da base de dados
      FDIBBackup.Host      := 'LOCALHOST'; // local do servidor da base de dados
      FDIBBackup.Protocol  := ipTCPIP; // protocolo de conexao com a base de dados
      FDIBBackup.Verbose   := True; // capturar retorno/saida do servico da base de dados
      FDIBBackup.Database  := (ExtractFilePath(Application.ExeName) + 'COPIA_SEGURANCA\DADOS.fdb'); // local e nome da base de dados
      FDIBBackup.BackupFiles.Clear;
      FDIBBackup.BackupFiles.Add(ExtractFilePath(Application.ExeName) + 'BACKUP.fbk'); // local e nome do arquivo de backup
      FDIBBackup.Backup;
      //Guardo o caminho que foi gerado o backup do banco
      vArquivoBackup := (ExtractFilePath(Application.ExeName) + 'BACKUP.fbk');
      MostrarMensagemStatus('Backup realizado com sucesso!');
    except on E: Exception do
      begin
        HabilitarBotoes();
        MessageDlg('Erro ao gerar backup!' + sLineBreak + E.Message, mtError, [mbOK], 0);
      end;
    end;
    //Status compactação
    pnlStatusProgresso.Visible := True;
    pnlStatusProgresso.Refresh;
    //Dou um tempo
    Sleep(100);
    //Atualizo formulario se congelou algum componente
    Self.Refresh;
    //Compacto o arquivo de backup
    CompactarArquivo;
    //Gravo o ultimo backup realizado
    TGlobal.GetInstance.GravarUltimoBackup(vUltimoBackup);
    //Atualiza as informações
    MostrarInformacoes;
    //Pronto
    MostrarMensagemStatus('Backup realizado com sucesso.');
  end;
end;

procedure TfrmPrincipal.GerarRestore;
begin
  try
    MostrarMensagemStatus('Aguarde. Realizando o Restore!');
    FDIBRestore.UserName := TGlobal.GetInstance.TUserName; // usuario da base de dados
    FDIBRestore.Password := TGlobal.GetInstance.TPassword; // senha da base de dados
    FDIBRestore.Host := 'LOCALHOST'; //'db_srv_host' local do servidor da base de dados
    FDIBRestore.Protocol := ipTCPIP; // protocolo de conexao com a base de dados
    FDIBRestore.Verbose   := True; // capturar retorno/saida do servico da base de dados
    FDIBRestore.Database := edtBancoRestaurado.Text; // local e nome da base de dados a ser restaurada
    FDIBBackup.BackupFiles.Clear;
    FDIBRestore.BackupFiles.Add(edtBackupRestaurado.Text); // arquivo de backup
    FDIBRestore.Restore;
    MostrarMensagemStatus('Restore realizado com sucesso!');
  except on E: Exception do
    begin
      HabilitarBotoes();
      MessageDlg('Erro ao gerar restore!' + sLineBreak + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmPrincipal.GravarAgendamento;
var
  vTipo, vHora: string;
begin
  case rgOpcoes.ItemIndex of
    0 : vTipo := 'DIARIO';
    1 : vTipo := 'SEMANAL';
    2 : vTipo := 'MENSAL';
  end;

  vHora := FormatFloat('00', edtHora.Value) + ':' +
           FormatFloat('00', edtMinuto.Value) + ':' +
           '00';

  TGlobal.GetInstance.GravarAgendamento(vTipo, vHora, (cbbSemana.ItemIndex + 1) );
  MostrarInformacoes;
  TGlobal.GetInstance.TUltimoBackup := FormatDateTime('DD/MM/YYYY', now);
end;

procedure TfrmPrincipal.HabilitarBotoes(bHabilitar: Boolean);
begin
  btnConfirmar.Enabled  := bHabilitar;
  btnFechar.Enabled   := bHabilitar;

  if (pgcBackup.ActivePage = tsAgendamento) then
    btnConfirmar.Caption := 'Salvar [F12]'
  else
  if (pgcBackup.ActivePage = tsRestore) then
    btnConfirmar.Caption := 'Restaurar [F12]'
  else
    btnConfirmar.Caption := 'Backup [F12]'
end;

procedure TfrmPrincipal.HabilitarCampos;
begin
  if rgOpcoes.ItemIndex = 0 then
  begin
    edtHora.Enabled := True;
    edtMinuto.Enabled := True;
    btnHora.Enabled := True;
    btnMinuto.Enabled := True;
    cbbSemana.Enabled := False;
  end
  else
  if rgOpcoes.ItemIndex = 1 then
  begin
    edtHora.Enabled := True;
    edtMinuto.Enabled := True;
    btnHora.Enabled := True;
    btnMinuto.Enabled := True;
    cbbSemana.Enabled := True;
  end
  else
  begin
    edtHora.Enabled := False;
    edtMinuto.Enabled := False;
    btnHora.Enabled := False;
    btnMinuto.Enabled := False;
    cbbSemana.Enabled := False;
  end;
end;

procedure TfrmPrincipal.Minimizar1Click(Sender: TObject);
begin
  RestaurarAplicacao;
end;

procedure TfrmPrincipal.MostraProximoBackup();
var
  vProximo, vDiaSemana, vMesAtual, vMesBackup: string;
  vUltimoBackup, vProximoBackup: TDate;
  vHoraAtual, vHoraBackup: TTime;
  vDias, vSemanaAtual, vSemanaBackup: Integer;
begin
  //Seto default
  vDias         := 0;
  vHoraAtual    := Time;
  vHoraBackup   := TGlobal.GetInstance.TAgendaHora;
  vSemanaAtual  := TGlobal.GetInstance.RetornaDiaSemana(Now);
  vSemanaBackup := TGlobal.GetInstance.TAgendaSemana;
  vMesAtual     := FormatDateTime('MM', Now);
  vMesBackup    := Copy(TGlobal.GetInstance.TUltimoBackup, 4, 2);
  //Pego ultimo backup
  if (TGlobal.GetInstance.TUltimoBackup <> EmptyStr) then
    vUltimoBackup := StrToDate(Copy(TGlobal.GetInstance.TUltimoBackup, 1, 10))
  else
    vUltimoBackup := Now;
  //Somo os dias
  if (TGlobal.GetInstance.TAgendaTipo = 'DIARIO') then
  begin
    if (vHoraAtual >= vHoraBackup) then
      vDias := 1;
  end
  else
  if (TGlobal.GetInstance.TAgendaTipo = 'SEMANAL') then
  begin
    if (vSemanaAtual = vSemanaBackup) then
    begin
      if (vHoraAtual >= vHoraBackup) then
        vDias := 7;
    end;
  end
  else
  if (TGlobal.GetInstance.TAgendaTipo = 'MENSAL') then
  begin
    if (vMesAtual = vMesBackup) then
      vDias := 30;
  end;
  if (TGlobal.GetInstance.TAgendaTipo <> EmptyStr) then
  begin
    lblProximoBackup.Visible := True;
    lblTitProxBackup.Visible := True;
    //Calculo proximo backup
    vProximoBackup := (vUltimoBackup + vDias);
    //Descubro o dia da semana
    vDiaSemana := TGlobal.GetInstance.RetornaDiaSemanaExtenso(vProximoBackup);
    //Salvo a descrição
    vProximo := vDiaSemana +
                ' - ' +
                FormatDateTime('DD/MM/YYYY', vProximoBackup) +
                ' ' +
                FormatDateTime('HH:MM:SS', TGlobal.GetInstance.TAgendaHora);
    //Apresento o resultado
    lblProximoBackup.Caption := vProximo;
    lblProximoBackup.Refresh;
  end
  else
  begin
    lblProximoBackup.Visible := False;
    lblTitProxBackup.Visible := False;
  end;

end;

procedure TfrmPrincipal.MostrarInformacoes;
begin
  //Atualiza as variaveis
  TGlobal.GetInstance.LerIni;
  //Busco o tamanho do banco
  //lblTMBanco.Caption := FormatFloat('###,###,##0 MB', RetornaTamanhoArquivo(TGlobal.GetInstance.TDatabase));
  lblTMBanco.Caption := FormatFloat('###,###,##0 MB', TamanhodoArquivo(TGlobal.GetInstance.TDatabase));
  //Mostro origem
  if (TGlobal.GetInstance.TDatabase <> EmptyStr) then
    lblOrigem.Caption := Tglobal.GetInstance.TDatabase
  else
    lblOrigem.Caption := '*******';
  lblOrigem.Refresh;
  //Mostro Destino
  if (TGlobal.GetInstance.TBackup <> EmptyStr) then
    lblDestino.Caption := Tglobal.GetInstance.TBackup
  else
    lblDestino.Caption := '*******';
  lblDestino.Refresh;
  //Mostro ultimo backup
  if (TGlobal.GetInstance.TUltimoBackup <> EmptyStr) then
    lblUltimoBackup.Caption := TGlobal.GetInstance.TUltimoBackup
  else
    lblUltimoBackup.Caption := '*******';
  //Atualizo caption
  lblUltimoBackup.Refresh;
  //Mostrar Proximo backup
  MostraProximoBackup;
end;

procedure TfrmPrincipal.MostrarMensagemStatus(pMensagem: string);
begin
  lblStatus.Caption := pMensagem;
  lblStatus.Refresh;
end;

procedure TfrmPrincipal.pgcBackupChange(Sender: TObject);
begin
  if (pgcBackup.ActivePage = tsAgendamento) then
  begin
    case AnsiIndexStr(TGlobal.GetInstance.TAgendaTipo, ['DIARIO', 'SEMANAL','MENSAL']) of
      0 : rgOpcoes.ItemIndex := 0;
      1 : rgOpcoes.ItemIndex := 1;
      2 : rgOpcoes.ItemIndex := 2;
    end;
    edtHora.Text := Copy(FormatDateTime('HH:MM', TGlobal.GetInstance.TAgendaHora), 1, 2);
    edtMinuto.Text := Copy(FormatDateTime('HH:MM', TGlobal.GetInstance.TAgendaHora), 4, 2);
    cbbSemana.ItemIndex := (TGlobal.GetInstance.TAgendaSemana - 1);
    HabilitarCampos;
    rgOpcoes.SetFocus;
  end;
  HabilitarBotoes();
end;

procedure TfrmPrincipal.PreparaNomeArquivos;
begin
  //Monto o nome do arquivo do Backup
  vNomeBackup := 'BACKUP_' +
                 FormatDateTime('DD_MM_YYYY', Now) +
                 '_'  +
                 FormatDateTime('HH_MM_SS', Now) +
                 '.zip';
  //Armazeno data e hora do ultimo backup
  vUltimoBackup := FormatDateTime('DD/MM/YYYY', Now) +
                   ' ' +
                   FormatDateTime('HH:MM:SS', Now);
  //Backup Temporário
  vArquivoTemp := (ExtractFilePath(Application.ExeName) +  'COPIA_SEGURANCA\') + vNomeBackup;
  //Caminho do backup
  vArquivoDestino := TGlobal.GetInstance.TBackup + '\' +  vNomeBackup;
  //Busco ultimo Backup
end;

procedure TfrmPrincipal.RestaurarAplicacao;
begin
  tryIconUp.Visible := False;
  ShowWindow(Application.Handle, SW_SHOW);
  Self.Show();
  Self.WindowState := wsNormal;
  Application.BringToFront();
end;

function TfrmPrincipal.RetornaTamanhoArquivo(pStrArquivo: String): Double;
var
  SR: TSearchRec;
  lIntAux, vTmArq: Integer;
begin
  lIntAux := FindFirst(pStrArquivo, faArchive, SR);
  try
    if lIntAux = 0 then
      vTmArq := SR.Size
    else
      vTmArq := -1;
  finally
    FindClose(SR);
  end;
  //Retorno Tamanho do arquivo
  Result := Abs((vTmArq/1024));
end;

procedure TfrmPrincipal.RetornaTamanhoDestino(pUnidade: PChar);
var
  FreeAvailable, TotalSpace, TotalFree : Int64;
  vTitulo: string;
begin
  if DirectoryExists(TGlobal.GetInstance.TBackup) then
  begin
    //Pego Tamanho da unidade
    GetDiskFreeSpaceEx(pUnidade ,FreeAvailable, TotalSpace, @TotalFree);
    //Preparo o Memory Table
    fdmGrafico.Close;
    fdmGrafico.Open;
    fdmGrafico.EmptyDataSet;
    //Espaço disponivel
    fdmGrafico.Insert;
      fdqryGraficoGRA_LABELS.AsString := 'Disponível';    //Legendas
      fdqryGraficoGRA_PIE.AsCurrency  := (FreeAvailable / 1000000000);    //Pizza
    fdmGrafico.Post;
    //Espaço usando
    fdmGrafico.Insert;
      fdqryGraficoGRA_LABELS.AsString := 'Usado';    //Legendas
      fdqryGraficoGRA_PIE.AsCurrency  := ((TotalSpace - TotalFree) /1000000000);  //Pizza
    fdmGrafico.Post;
    //Atualiza
    fdmGrafico.Refresh;
    //Seta as variaveis
    vTitulo := 'Capacidade do Destino: ' + FormatFloat('###0 GB', TotalSpace / 1000000000);
    vEspacoDisco := (FreeAvailable / 1024);
  end
  else
  begin
    //Memory Table
    fdmGrafico.Close;
    vEspacoDisco := 0;
    vTitulo := 'Disco de Destino não encontrado.';
  end;
  chtDestino.Title.Text.Text := vTitulo;
end;

procedure TfrmPrincipal.rgOpcoesClick(Sender: TObject);
begin
  HabilitarCampos();
end;

function TfrmPrincipal.TamanhodoArquivo(vArquivo: string): longword;
var
  FileHandle: THandle;
  FileSize: LongWord;
begin
  //a- Get file size
  FileHandle := CreateFile(PChar(vArquivo),
    GENERIC_READ,
    0, {exclusive}
    nil, {security}
    OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL,
    0);
  FileSize   := GetFileSize(FileHandle, nil);
  Result     := FileSize div 1024;
  CloseHandle(FileHandle);
end;

procedure TfrmPrincipal.TimerTimer(Sender: TObject);
var
  vAgora, vHrBackup, vMesAtual, vMesBackup: string;
  vSemanaAtual, vSemanaBackup: Integer;
begin
  //mostro a data
  statBar.Panels[0].Text := 'Hoje:' +
                            ' ' +
                            FormatDateTime('DD/MM/YYYY', now);
  //Mostro a hora
  statBar.Panels[1].Text := 'Hora:' +
                            ' ' +
                            FormatDateTime('HH:MM:SS', now);
  //Pego a unidade de destino para saber o tamanho
  pUnidade := PChar(Copy(TGlobal.GetInstance.TBackup,1,2));
  RetornaTamanhoDestino(pUnidade);
  //Seto as variaveis
  vAgora        := FormatDateTime('HH:MM:SS', Time);
  vHrBackup     := FormatDateTime('HH:MM:SS', TGlobal.GetInstance.TAgendaHora);
  vSemanaAtual  := TGlobal.GetInstance.RetornaDiaSemana(Now);
  vSemanaBackup := TGlobal.GetInstance.TAgendaSemana;
  vMesAtual     := FormatDateTime('MM', Now);
  vMesBackup    := Copy(TGlobal.GetInstance.TUltimoBackup, 4,2);
  //Libero o backup mediante configuração
  if (TGlobal.GetInstance.TUltimoBackup <> EmptyStr) then
  begin
    if (TGlobal.GetInstance.TAgendaTipo = 'DIARIO') then
    begin
      if (vAgora = vHrBackup) then
      begin
        btnConfirmarClick(Sender);
      end;
    end
    else
    if (TGlobal.GetInstance.TAgendaTipo = 'SEMANAL') then
    begin
      if (vSemanaAtual = vSemanaBackup) then
      begin
        if (vAgora = vHrBackup) then
        begin
          btnConfirmarClick(Sender);
        end;
      end;
    end
    else
    begin
      if (vMesAtual <> vMesBackup) then
        btnConfirmarClick(Sender);
    end;
  end;
end;

procedure TfrmPrincipal.tryIconUpBalloonClick(Sender: TObject);
begin
  tryIconUp.ShowBalloonHint();
end;

procedure TfrmPrincipal.tryIconUpDblClick(Sender: TObject);
begin
  RestaurarAplicacao;
end;

function TfrmPrincipal.CopiarArquivo(pOrigem, pDestino: string): Boolean;
var
  Parametros: Pchar;
  i: integer;
begin
  try
    Result := False;
    Parametros := Pchar('"' + pOrigem + '" "' + pDestino + '" /S /Y ');
    i := Tglobal.GetInstance.ShellExecuteAndWait('open', 'xCopy', Parametros, '', SW_MINIMIZE, True);
    Result := True;
  Except
    on E:Exception do
      raise Exception.Create('Erro ao copiar: ' + E.Message);
  end;
end;

end.
