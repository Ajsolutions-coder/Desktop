unit UPrincipalForm;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxEdit, cxTextEdit, Vcl.FileCtrl,
  Vcl.Menus, cxButtons, cxProgressBar, Winapi.ShellAPI, Vcl.ComCtrls,
  cxRadioGroup, cxSpinEdit, cxSpinButton, cxMaskEdit, cxDropDownEdit, cxCalc,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvExExtCtrls, JvRadioGroup,
  ACBrBase, ACBrEnterTab, StrUtils, Vcl.AppEvnts, IPPeerClient, Data.Cloud.CloudAPI,
  Data.Cloud.AmazonAPI, LZExpand, IniFiles, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, ACBrMail, System.DateUtils, dxGDIPlusClasses, cxCheckBox,
  cxDBEdit, cxImageComboBox, UDMBackup, UClassBackup, cxCalendar, cxDBProgressBar,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, AWS4D, System.Threading,
  System.IOUtils;

type
  TfrmPrincipalForm = class(TForm)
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
    pnlDados: TPanel;
    mmoBackup: TMemo;
    chtDestino: TDBChart;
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
    pnlArquivo: TPanel;
    tsArquivosBucket: TcxTabSheet;
    pnlArquivoCloud: TPanel;
    fdmListaArqCloud: TFDMemTable;
    fdqryListaArqCloudLAC_NOME_ARQUIVO: TStringField;
    cxgrdListaArquivoCloud: TcxGrid;
    cxgrdbtblvw4: TcxGridDBTableView;
    cxgrdlvl5: TcxGridLevel;
    dsListaArqCloud: TDataSource;
    cxgrdbclmncxgrdbtblvw4LAC_NOME_ARQUIVO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4LAC_DATA: TcxGridDBColumn;
    fdqryListaArqCloudLAC_TAMANHO: TStringField;
    cxgrdbclmncxgrdbtblvw4LAC_TAMANHO: TcxGridDBColumn;
    fdqryListaArqCloudLAC_DATA: TStringField;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyleRepository2: TcxStyleRepository;
    cxStyle2: TcxStyle;
    cxStyleRepository3: TcxStyleRepository;
    cxStyle3: TcxStyle;
    pnlControlesItens: TPanel;
    btnExcluirItem: TBitBtn;
    pnlRodape: TPanel;
    lblStatus: TLabel;
    btnConfirmar: TcxButton;
    btnFechar: TcxButton;
    ACBrMail: TACBrMail;
    btn1: TBitBtn;
    pmOpcoes: TPopupMenu;
    mniEmpresa1: TMenuItem;
    mniConfiguraes1: TMenuItem;
    mniN2: TMenuItem;
    Agendameno1: TMenuItem;
    btnOpcoes: TcxButton;
    tmrBackup: TTimer;
    conAmazon: TAmazonConnectionInfo;
    tsAuditoria: TcxTabSheet;
    cxgrdListaArquivoCloud1: TcxGrid;
    cxgrdbtblvw41: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw4LAC_NOME_ARQUIVO1: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4LAC_TAMANHO1: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4LAC_DATA1: TcxGridDBColumn;
    cxgrdlvl51: TcxGridLevel;
    cxstyl1: TcxStyle;
    graPizza: TPieSeries;
    cxgrdAuditoria: TcxGrid;
    cxgrdbtblvwView1: TcxGridDBTableView;
    cxgrdlvlLevel1: TcxGridLevel;
    cxgrdbclmnView1AUD_ID: TcxGridDBColumn;
    cxgrdbclmnView1AUD_DATA: TcxGridDBColumn;
    cxgrdbclmnView1AUD_HORA: TcxGridDBColumn;
    cxgrdbclmnView1AUD_REALIZADO: TcxGridDBColumn;
    cxgrdbclmnView1AUD_UPLOAD: TcxGridDBColumn;
    cxgrdbclmnView1AUD_EMAIL: TcxGridDBColumn;
    cxgrdbclmnView1AUD_CAMINHO_BACKUP: TcxGridDBColumn;
    cxgrdbclmnReenviar: TcxGridDBColumn;
    grpTamBanco: TGroupBox;
    lblTMBanco: TLabel;
    btnDownload: TBitBtn;
    pb1: TcxDBProgressBar;
    procedure FDIBBackupProgress(ASender: TFDPhysDriverService; const AMessage: string);
    procedure FDIBRestoreProgress(ASender: TFDPhysDriverService;
      const AMessage: string);
    procedure btnArqBackupClick(Sender: TObject);
    procedure btnArqRestoreClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure rgOpcoesClick(Sender: TObject);
    procedure pgcBackupChange(Sender: TObject);
    procedure aplEventosMinimize(Sender: TObject);
    procedure Minimizar1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure tryIconUpBalloonClick(Sender: TObject);
    procedure tryIconUpDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure btnListarArquivoClick(Sender: TObject);
    procedure btnListarBucketClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure mniEmpresa1Click(Sender: TObject);
    procedure mniConfiguraes1Click(Sender: TObject);
    procedure Agendameno1Click(Sender: TObject);
    procedure tmrBackupTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnDownloadClick(Sender: TObject);

  private
    FAmazonStorageService: TAmazonStorageService;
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
    procedure Amazon_Upload(pFileName, pTipoAcao: String);
    procedure Amazon_Upload2(pFileName: string);
    procedure ExcecutarUpload(pNomeArquivo: string);

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pDescricao, pDataModificacao: string; pTamanho: Double);

    function CalculaTamanhoArquivo(pTamanho: double): string;

    procedure EnviarEmailSucesso(pFileName, pTmArquivo: string);
    procedure EnviarEmailParmaBackup(pFileName, pTmArquivo: string);

    Function WinExecAndWait(const Path:  PChar; const Visibility:  Word; const Wait:  Boolean):  Boolean;

    procedure OnProgress(const ACount: Int64);


    procedure DeleteOldFiles(const FolderPath: string; DaysOld: Integer);
  end;

type
  TOnProgressEvent = procedure(const ACount: Int64) of object;
  TProgressStream = class(TStream)
  strict private
    FStream: TStream;
    FByteStream: TBytesStream;
  protected
    function GetSize: Int64; override;
    procedure SetSize(NewSize: Longint); overload; override;
    procedure SetSize(const NewSize: Int64); overload; override;
  public
    OnProgress: TOnProgressEvent;
    function Read(var Buffer; Count: Longint): Longint; overload; override;
    function Write(const Buffer; Count: Longint): Longint; overload; override;
    function Read(Buffer: TBytes; Offset, Count: Longint): Longint; overload; override;
    function Write(const Buffer: TBytes; Offset, Count: Longint): Longint; overload; override;
    function Seek(Offset: Longint; Origin: Word): Longint; overload; override;
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; overload; override;
    constructor Create(const AStream: TStream);
  end;

CONST
  AccountKey  = 'HaTEIBAOKoUXguuMGPyaukfk7l5ar6ekQ0B+OmCk';
  AccountName = 'AKIA4CF3KI46WFJPW624';
  StorageEndPoint  = 's3.amazonaws.com';
  Bucket  = 'parmabackup';
  Region = 'us-east-1';

var
  frmPrincipalForm: TfrmPrincipalForm;
  vExecutaBackup: Boolean;
  vArquivoBackup, vArquivoDestino, vNomeBackup, vArquivoTemp, vUltimoBackup: string;
  vEspacoDisco, vTempoAtualiza: Double;
  pUnidade: PChar;
  Service: TAmazonStorageService;
  ConAmazon: TAmazonConnectionInfo;
  vHoraInicioBackup: TDateTime;
  vAuditoria: TAuditoria;

implementation

uses
  UClassGlobal, UManConfiguracao, UClassCompactacao, UBemVindo, UManSolicitaLicenca,
  UClassAtivacao, UManEmpresa, UManAgendamento, UClassLicencas, UClassControleVersao, UControleVersao;

var
  vParametroEmpresa, vParametroAgenda: TParametro;
  vMensagem: String;

{$R *.dfm}

procedure TfrmPrincipalForm.EnviarEmailParmaBackup(pFileName, pTmArquivo: string);
var
vTempoBackup: string;
  pListaDestinatarios: TStringList;
  i: Integer;
  pDifDias, vHoraTerminoBackup: TDateTime;
begin
  vHoraTerminoBackup := Now;
  pDifDias := (vHoraTerminoBackup - vHoraInicioBackup);
  vTempoBackup := IntToStr(Trunc(pDifDias) * 24 + HourOf(pDifDias)) + ' horas, ' +
                  FormatDateTime('nn "minutos e" ss "segundos"', pDifDias);
  try
    try
      pListaDestinatarios := TStringList.Create;
      // Enviar Email
      ACBrMail.Clear;
      ACBrMail.Host := 'smtp.gmail.com';
      ACBrMail.Port := '587';
      ACBrMail.Username := 'backup.parmatech@gmail.com';
      ACBrMail.Password := 'xylb hcxv dubu bmtk';
      ACBrMail.From := 'backup.parmatech@gmail.com';
      ACBrMail.SetSSL := False;
      ACBrMail.SetTLS := True;
      ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
      ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)

      ACBrMail.Subject := 'Backup executado com sucesso.';

      ACBrMail.AltBody.Text := sLineBreak +
                               sLineBreak +
                               '>>>> Dados do Backup <<<<' +
                               sLineBreak +
                               'Remetente: ' + TGlobal.GetInstance.EmpFantasia +
                               sLineBreak +
                               'Iniciado: ' + FormatDateTime('DD/MM/YYYY HH:MM:SS', vHoraInicioBackup) +
                               sLineBreak +
                               'Finalizado: ' + FormatDateTime('DD/MM/YYYY HH:MM:SS', vHoraTerminoBackup) +
                               sLineBreak +
                               'Tempo gasto: ' + vTempoBackup +
                               sLineBreak +
                               'Tamanho do arquivo: ' + pTmArquivo;

      pListaDestinatarios.Add('thiagoparmatech@gmail.com');
//      pListaDestinatarios.Add('adrianorufinoduriguetto@gmail.com');

      for i := 0 to pListaDestinatarios.Count -1 do
      begin
        ACBrMail.AddAddress(pListaDestinatarios[i]);
      end;

      ACBrMail.Send(false);

      //Atualizar historico
      //vAuditoria.AudUpLoad := 'S';
      vAuditoria.AudEmail  := 'S';
      UClassBackup.IncluirHistorico(vAuditoria);
    except
      //except silencioso
    end;
  finally
    FreeAndNil(pListaDestinatarios);
  end;
end;

procedure TfrmPrincipalForm.EnviarEmailSucesso(pFileName, pTmArquivo: string);
var
  vTempoBackup: string;
  pListaDestinatarios: TStringList;
  i: Integer;
  pDifDias, vHoraTerminoBackup: TDateTime;
begin
  vHoraTerminoBackup := Now;
  pDifDias := (vHoraTerminoBackup - vHoraInicioBackup);
  vTempoBackup := IntToStr(Trunc(pDifDias) * 24 + HourOf(pDifDias)) + ' horas, ' +
                  FormatDateTime('nn "minutos e" ss "segundos"', pDifDias);
  try
    try
      pListaDestinatarios := TStringList.Create;
      // Enviar Email
      ACBrMail.Clear;
      ACBrMail.Host := 'smtp.gmail.com';
      ACBrMail.Port := '587';
      ACBrMail.Username := 'backup.parmatech@gmail.com';
      ACBrMail.Password := 'xylb hcxv dubu bmtk';
      ACBrMail.From := 'backup.parmatech@gmail.com';
      ACBrMail.SetSSL := False;
      ACBrMail.SetTLS := True;
      ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
      ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)

      ACBrMail.Subject := 'Backup executado com sucesso.';

      ACBrMail.AltBody.Text := sLineBreak +
                               'Prezado usuário do ParmaBackup.' +
                               sLineBreak +
                               sLineBreak +
                               'Se você está visualizando está mensagem, seu backup foi executado com sucesso.' +
                               sLineBreak +
                               sLineBreak +
                               '>>>> Dados do Backup <<<<' +
                               sLineBreak +
                               'Empresa: ' + TGlobal.GetInstance.EmpFantasia +
                               sLineBreak +
                               'Iniciado: ' + FormatDateTime('DD/MM/YYYY HH:MM:SS', vHoraInicioBackup) +
                               sLineBreak +
                               'Finalizado: ' + FormatDateTime('DD/MM/YYYY HH:MM:SS', vHoraTerminoBackup) +
                               sLineBreak +
                               'Tempo gasto: ' + vTempoBackup +
                               sLineBreak +
                               'Tamanho do arquivo: ' + pTmArquivo;

      DMBackup.fdqryLISTA_EMAIL.First;
      while not(DMBackup.fdqryLISTA_EMAIL.Eof) do
      begin
        pListaDestinatarios.Add(Trim(DMBackup.fdqryLISTA_EMAILEMA_EMAIL.AsString));
        DMBackup.fdqryLISTA_EMAIL.Next
      end;

      for i := 0 to pListaDestinatarios.Count -1 do
      begin
        ACBrMail.AddAddress(pListaDestinatarios[i]);
      end;

      ACBrMail.Send(false);

      MostrarMensagemStatus('Backup realizado com sucesso.');
    except
      on E: Exception do
        MostrarMensagemStatus('Erro ao enviar e-mail.');
    end;
  finally
    FreeAndNil(pListaDestinatarios);
  end;
end;


Procedure TfrmPrincipalForm.ExcecutarUpload(pNomeArquivo: string);
var
//  vDestinoS3, dir : String;
//  Arquivo: TFileStream;
//  S3 : String;
//  FileBytes: TArray<Byte>;
//    vDestinoS3: String;
      txt: TextFile;
      dir, vLinhaComando, vDestinoS3: string;
      Sh: TShellExecuteInfo;
      CodigoSaida: DWORD;

begin
     vDestinoS3 := TGlobal.GetInstance.TBucket;

     if not(TGlobal.GetInstance.TBucketPasta = EmptyStr) then
        vDestinoS3 := TGlobal.GetInstance.TBucket + '/' + TGlobal.GetInstance.TBucketPasta;

//     Service.UploadObject(vDestinoS3, ExtractFileName(pNomeArquivo), FByteStream.Bytes);


      dir := ExtractFilePath(pNomeArquivo);

      if FileExists(dir + 'S3.bat') then
        DeleteFile(PChar(dir + 'S3.bat'));

      vDestinoS3 := TGlobal.GetInstance.TBucket;

      if not(TGlobal.GetInstance.TBucketPasta = EmptyStr) then
        vDestinoS3 := TGlobal.GetInstance.TBucket + '/' + TGlobal.GetInstance.TBucketPasta;

      AssignFile(txt, dir + 'S3.bat');
      Rewrite(txt);

      vLinhaComando := StringReplace('aws s3 cp ' +
                                   pNomeArquivo +
                                   ' s3://' +
                                   vDestinoS3 +
                                   '/' +
                                   ExtractFileName(pNomeArquivo), '\', '/', [rfReplaceAll]);

      Write(txt,vLinhaComando);

      CloseFile(txt);

      WinExecandWait(PCHAR(dir + 'S3.bat'), SW_SHOWMINIMIZED, True);

      //Atualizar historico
      vAuditoria.AudUpLoad := 'S';
      UClassBackup.IncluirHistorico(vAuditoria);
end;

procedure TfrmPrincipalForm.Agendameno1Click(Sender: TObject);
var
  vAcao: string;
begin
  vParametroAgenda.pInteger01 := UClassBackup.RetornaConfiguracao('AGENDAMENTO');
  if (vParametroAgenda.pInteger01 = 0) then
    vAcao := 'I'
  else
    vAcao := 'A';

  try
    frmManAgendamento := TfrmManAgendamento.Create(Self, vAcao, vParametroAgenda);
    frmManAgendamento.ShowModal;
  finally
    frmManAgendamento.Release;
    FreeAndNil(frmManAgendamento);
  end;
end;

procedure TfrmPrincipalForm.AjustarControles;
var
  vIni: string;
begin
//  vIni := ExtractFilePath(Application.ExeName) + 'Backup.ini';
//
//  if FileExists(vIni) then
//  begin
    //Seto na aba correta
    pgcBackup.ActivePage := tsBackup;
    //Status compactação
    pnlStatusProgresso.Visible := False;
    pnlStatusProgresso.Refresh;
    //Titulo do Grafico
    chtDestino.Title.Text.Text := '';
    //Informações
    MostrarInformacoes;
    //Configura as abas
    tsArquivosBucket.TabVisible := TGlobal.GetInstance.TContaAmazon;
    //Configura as abas
    tsAuditoria.TabVisible := False;
//  end
//  else
//    btnConfiguracao.Click;
end;

procedure TfrmPrincipalForm.btnArqRestoreClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  edtBancoRestaurado.Text := (selDir + '\BANCO_RESTAURADO.FDB');
end;

procedure TfrmPrincipalForm.btnConfirmarClick(Sender: TObject);
begin
  try
    //pego a hora inicial do backup
    vHoraInicioBackup := Now;
    //organizo os botões
    HabilitarBotoes(False);
    PreparaNomeArquivos;
    MostrarInformacoes;
    if (pgcBackup.ActivePage = tsBackup) then
      GerarBackup
    else
    if (pgcBackup.ActivePage = tsRestore) then
      GerarRestore;
  finally
    tryIconUp.Hint := 'Duplo Click para Restaurar';
    pbStatus.Visible := False;
    HabilitarBotoes();
  end;
end;

procedure TfrmPrincipalForm.btnDownloadClick(Sender: TObject);
begin
  Amazon_Upload(fdqryListaArqCloudLAC_NOME_ARQUIVO.AsString, 'DOWNLOAD');
  Amazon_Upload(EmptyStr, 'LISTAR_ARQUIVO');
  pb1.Visible := False;
end;

procedure TfrmPrincipalForm.btnExcluirItemClick(Sender: TObject);
begin
  Amazon_Upload(fdqryListaArqCloudLAC_NOME_ARQUIVO.AsString, 'EXCLUIR_ARQUIVO');
  Amazon_Upload(EmptyStr, 'LISTAR_ARQUIVO');
end;



procedure TfrmPrincipalForm.btnFecharClick(Sender: TObject);
begin
  Application.Minimize;
end;

function TfrmPrincipalForm.CalculaTamanhoArquivo(pTamanho: double): string;
const
  B  = 1;         // Byte
  KB = 1024 * B;  // Kilobyte
  MB = 1024 * KB; // Megabyte
  GB = 1024 * MB; // Gigabyte
var
  Resultado       : String;
begin

  //*** Veirifica se o tamanho total do arquivo é em: B, KB, MB ou GB...
  if pTamanho > GB then
     Resultado := FormatFloat('###,###,##0.0 GB', pTamanho/GB)
  else
  if pTamanho > MB then
     Resultado := FormatFloat('###,###,##0.0 MB', pTamanho/MB)
  else
  if pTamanho > KB then
     Resultado := FormatFloat('###,###,##0 KB', pTamanho/KB)
  else
     Resultado := FormatFloat('###,###,##0 bytes', pTamanho);

  Result := Resultado;
end;

procedure TfrmPrincipalForm.CompactarArquivo;
begin
  MostrarMensagemStatus('Aguarde... Compactando o arquivo.');

  if (not(TGlobal.GetInstance.TServer = 'LOCALHOST') and
      not(TGlobal.GetInstance.TServer = '127.0.0.1'))
  then
  begin
    vArquivoBackup := '\\' + TGlobal.GetInstance.TServer + '\' +
                      StringReplace(TGlobal.GetInstance.TBackup, ':' , '', [rfReplaceAll]) +
                      '\COPIA_SEGURANCA\' + 'BACKUP.fbk';
  end
  else
    vArquivoBackup := (TGlobal.GetInstance.TBackup + '\COPIA_SEGURANCA\' + 'BACKUP.fbk');

  if (TCompactacao.GetInstance.CompactaArquivo(vArquivoBackup, vArquivoTemp)) then
  begin
      //Atualizar historico
     vAuditoria.AudCaminhoBackup := vArquivoTemp;
     UClassBackup.IncluirHistorico(vAuditoria);

     MostrarMensagemStatus('Arquivo Compactado com sucesso.');

     //Copia arquivo para o destino
     if not(CopiarBackup(vArquivoTemp, vArquivoDestino)) then
       raise Exception.Create('Erro ao copiar o Backup para o diretório de destino.');

     MostrarMensagemStatus('Backup realizado.');
  end
  else
    MostrarMensagemStatus('Erro ao compactar o arquivo.');
end;

procedure TfrmPrincipalForm.CopiaDeSeguranca;
var
  vOrigem, vCopia: string;
  vCaminhoBanco: string;
begin
  MostrarMensagemStatus('Aguarde... Realizando cópia de segurança.');

  if (not(TGlobal.GetInstance.TServer = 'LOCALHOST') and
      not(TGlobal.GetInstance.TServer = '127.0.0.1'))
  then
  begin
    vCaminhoBanco := '\\' +
                     TGlobal.GetInstance.TServer +
                     '\'  +
                     StringReplace(TGlobal.GetInstance.TDatabase, ':' , '', [rfReplaceAll]);
  end
  else
    vCaminhoBanco := TGlobal.GetInstance.TDatabase;

  if FileExists(vCaminhoBanco) then
  begin
    vOrigem := vCaminhoBanco;
    vCopia := TGlobal.GetInstance.TBackup + '\COPIA_SEGURANCA';

    if (TGlobal.GetInstance.TValidade > 0) then
      DeleteOldFiles(vCopia, TGlobal.GetInstance.TValidade)
    else
      DeleteOldFiles(vCopia, 15);

    if not System.SysUtils.DirectoryExists(vCopia) then
      System.SysUtils.ForceDirectories(vCopia);

    vExecutaBackup := True;
    MostrarMensagemStatus('Cópia de segurança realizada com sucesso.');
  end
  else
  begin
    vExecutaBackup := False;
    MostrarMensagemStatus('Arquivo de origem não encontrado.');
  end
end;

function TfrmPrincipalForm.CopiarBackup(pOrigem, pDestino: string): Boolean;
var
  vTmOrigem, vTmDestino: Double;
  vNomBackAmazon: string;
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

  if not(System.SysUtils.DirectoryExists(TGlobal.GetInstance.TBackup)) then
     System.SysUtils.ForceDirectories(TGlobal.GetInstance.TBackup); // aqui ele cria o diretorio mas vc pode por uma frase de alerta blza

  if FileExists(pOrigem) then
  begin
    if (TGlobal.GetInstance.TContaAmazon = True) then
    begin
      vNomBackAmazon := TGlobal.GetInstance.TBackup + '\COPIA_SEGURANCA\' +  vNomeBackup;

      //subo o arquivo
      MostrarMensagemStatus('Aguarde. Fazendo Upload do arquivo!');
      ExcecutarUpload(vNomBackAmazon);

      //Listo os arquivos
      MostrarMensagemStatus('Aguarde. Enviando E-Mail!');
      Amazon_Upload(vNomeBackup, 'ENVIAR_EMAIL');

      //Listo os arquivos
      Amazon_Upload(EmptyStr, 'LISTAR_ARQUIVO');
    end
    else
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
    end;
  end
  else
  begin
    Result := False;
    MostrarMensagemStatus('Arquivo de origem não encontrado.');
  end
end;

procedure TfrmPrincipalForm.DeleteOldFiles(const FolderPath: string;
  DaysOld: Integer);
var
  FileItem: string;
  FileDate: TDateTime;
begin
  if not DirectoryExists(FolderPath) then
  begin
    MessageDlg('Pasta não encontrada: ' + FolderPath, mtInformation, [mbOK], 0);
    Exit;
  end;

  for FileItem in TDirectory.GetFiles(FolderPath) do
  begin
    FileDate := TFile.GetLastWriteTime(FileItem); // Obtém a data de modificação do arquivo

    if DaysBetween(Now, FileDate) >= DaysOld then
    begin
      try
        DeleteFile(FileItem); // Exclui o arquivo
      except
        on E: Exception do
          MessageDlg('Erro ao excluir!' + sLineBreak + E.Message, mtError, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmPrincipalForm.btnListarArquivoClick(Sender: TObject);
begin
  Amazon_Upload(EmptyStr, 'LISTAR_ARQUIVO');
end;

procedure TfrmPrincipalForm.btnListarBucketClick(Sender: TObject);
begin
  Amazon_Upload(EmptyStr, 'LISTAR_BUCKET');
end;

procedure TfrmPrincipalForm.Amazon_Upload(pFileName, pTipoAcao: String);
var
  objInfo: TAmazonObjectResult;
  bucktInfo: TAmazonBucketResult;

  vDataBackup: TDateTime;
  vDias: Integer;

  strBuckt: string;

  stream: TStream;
  directory: string;

  ResponseInfo: TCloudResponseInfo;
  StorageService: TAmazonStorageService;
  ObjectName: string;
  ProgressStream: TProgressStream;
  MetaData: TStrings;
  Properties: TStrings;
  ContentLength: Int64;

begin
  // create file
  ConAmazon := TAmazonConnectionInfo.Create(nil);
  try
    // amazon connection parameters
    ConAmazon.AccountKey := AccountKey;
    ConAmazon.AccountName := AccountName;
//    ConAmazon.QueueEndpoint := 'queue.amazonaws.com';
//    ConAmazon.StorageEndpoint := 's3-us-east-1.amazonaws.com';
//    ConAmazon.TableEndpoint := 'sdb.amazonaws.com';
//    ConAmazon.UseDefaultEndpoints := False;
//    ConAmazon.Bucket := 'parmabackup';

    FAmazonStorageService := TAmazonStorageService.Create(ConAmazon);

    if (pTipoAcao = 'LISTAR_ARQUIVO') then
    begin
      //strBuckt := lstListaBuckets.Items[lstListaBuckets.ItemIndex];
      if (Trim(TGlobal.GetInstance.TBucket) <> '') then
      begin
        bucktInfo := FAmazonStorageService.GetBucket(TGlobal.GetInstance.TBucket, nil);

        PreparaTabelaSelecao;

        for objInfo in bucktInfo.Objects do
        begin
          if (Trim(TGlobal.GetInstance.TBucketPasta) <> '') then
          begin
            if (Pos(Trim(TGlobal.GetInstance.TBucketPasta), objInfo.Name) > 0) then
            begin
              //Deleto o arquivo com mais de dias configurado
              if (TGlobal.GetInstance.TValidade > 0) then
              begin
                try
                  //Quebro o nome do arquivo para pegar a data do backup
                  vDataBackup :=  StrToDateTime(FormatDateTime('DD/MM/YYYY', StrToDateTime(Copy(StringReplace(objInfo.Name, TGlobal.GetInstance.TBucketPasta + '/' , '', [rfReplaceAll]),8,2) + '/' +
                                                                                           Copy(StringReplace(objInfo.Name, TGlobal.GetInstance.TBucketPasta + '/' , '', [rfReplaceAll]),10,2) + '/' +
                                                                                           Copy(StringReplace(objInfo.Name, TGlobal.GetInstance.TBucketPasta + '/' , '', [rfReplaceAll]),12,4))));

                  //Dias passados
                  vDias := DaysBetween(vDataBackup, now);

                  if (vDias > TGlobal.GetInstance.TValidade) then
                  begin
                    FAmazonStorageService.DeleteObject(TGlobal.GetInstance.TBucket,
                                                       objInfo.Name);
                  end
                  else
                  begin
                    InserirTabelaSelecao(objInfo.Name,
                                         objInfo.LastModified,
                                         objInfo.Size);
                  end;
                except
                  // silencioso
                end;
              end
              else
              begin
                InserirTabelaSelecao(objInfo.Name,
                                     objInfo.LastModified,
                                     objInfo.Size);
              end;
            end;
          end;
        end;
      end;

    end
    else
    if (pTipoAcao = 'EXCLUIR_ARQUIVO') then
    begin
      if (MessageDlg('Deseja realmente excluir este arquivo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        try
          FAmazonStorageService.DeleteObject(TGlobal.GetInstance.TBucket,
                                             TGlobal.GetInstance.TBucketPasta + '/' + pFileName);
          MessageDlg('Arquivo deletado com sucesso!', mtInformation, [mbOK], 0);
        except
          MessageDlg('Erro ao deletar o arquivo.', mtInformation, [mbOK], 0);
        end;
      end;
    end
    else
    if (pTipoAcao = 'ENVIAR_EMAIL') then
    begin
      //strBuckt := lstListaBuckets.Items[lstListaBuckets.ItemIndex];
      if (Trim(TGlobal.GetInstance.TBucket) <> '') then
      begin
        bucktInfo := FAmazonStorageService.GetBucket(TGlobal.GetInstance.TBucket, nil);

        for objInfo in bucktInfo.Objects do
        begin
          if (Trim(TGlobal.GetInstance.TBucketPasta) <> '') then
          begin
            if (Pos(Trim(TGlobal.GetInstance.TBucketPasta), objInfo.Name) > 0) then
            begin
              if (pFileName = StringReplace(objInfo.Name, TGlobal.GetInstance.TBucketPasta + '/' , '', [rfReplaceAll])) then
              begin
                EnviarEmailParmaBackup(pFileName, CalculaTamanhoArquivo(objInfo.Size));
                EnviarEmailSucesso(pFileName, CalculaTamanhoArquivo(objInfo.Size));
              end;
            end;
          end;
        end;
      end;
    end
    else
    if (pTipoAcao = 'DOWNLOAD') then
    begin
      pb1.Visible := True;
      pb1.Refresh;
      try
        StorageService := TAmazonStorageService.Create(conAmazon);
        ResponseInfo := TCloudResponseInfo.Create;
        try
          ObjectName := ExtractFileName(TGlobal.GetInstance.TBucketPasta + '/' + pFileName);
          if StorageService.GetObjectProperties(TGlobal.GetInstance.TBucket, ObjectName, Properties, MetaData) then
          begin
            try
              ContentLength := StrToInt(Properties.Values['Content-Length']);
            finally
              MetaData.Free;
              Properties.Free;
            end;

            directory := TGlobal.GetInstance.TBackup + '\DOWNLOAD_AWS\';
            if (not DirectoryExists(ExtractFilePath(directory + PathDelim + StringReplace(pFileName, '/', '\', [rfReplaceAll])))) then
              ForceDirectories(ExtractFilePath(directory + PathDelim + StringReplace(pFileName, '/', '\', [rfReplaceAll])));

            stream := TFileStream.Create(directory + '/' + pFileName, fmCreate or fmOpenWrite);
            ProgressStream := TProgressStream.Create(stream);
            ProgressStream.OnProgress := OnProgress;
            pb1.Properties.Max := ContentLength;
            pb1.Position := 0;
            pb1.Refresh;
            try
              StorageService.GetObject(TGlobal.GetInstance.TBucket, ObjectName, ProgressStream);
            finally
              ProgressStream.Free;
              stream.Free;
            end;
          end;
        finally
          StorageService.Free;
          ResponseInfo.Free;
        end;
        MessageDlg('Downaload executdo com sucesso!', mtInformation, [mbOK], 0);
      except
        MessageDlg('Erro ao executar downaload o arquivo.', mtInformation, [mbOK], 0);
      end;
    end;
  finally
    ConAmazon.Free;
  end;
end;

procedure TfrmPrincipalForm.Amazon_Upload2(pFileName: string);
var
  Service: TAmazonStorageService;
  ConAmazon: TAmazonConnectionInfo;
  info : TCloudResponseInfo;
  upload_stream : TFileStream;
  bytes : TBytes;
begin
  // create file
  upload_stream := TFileStream.Create(pFileName, fmOpenRead);
  try
    // filestream to tBytes
    upload_stream.Position := 0;
    SetLength(bytes, upload_stream.Size);
    upload_stream.Write(bytes[0], upload_stream.Size);
    ConAmazon := TAmazonConnectionInfo.Create(nil);
    try
      // amazon connection parameters
      ConAmazon.AccountKey := AccountKey;
      ConAmazon.AccountName := AccountName;
//      ConAmazon.QueueEndpoint := 'queue.amazonaws.com';
//      ConAmazon.StorageEndpoint := 's3-us-east-1.amazonaws.com';
//      ConAmazon.TableEndpoint := 'sdb.amazonaws.com';
//      ConAmazon.UseDefaultEndpoints := False;
      // storage objects
      info := TCloudResponseInfo.Create;
      Service := TAmazonStorageService.Create(ConAmazon);
      try
        // upload document to storage
        Service.UploadObject(TGlobal.GetInstance.TBucket, ExtractFileName(pFileName), bytes, TRUE, nil, nil, amzbaPrivate, info);
      finally
        info.Free;
        Service.Free;
      end;
    finally
      ConAmazon.Free;
    end;
  finally
    upload_stream.Free;
  end;

end;

procedure TfrmPrincipalForm.aplEventosMinimize(Sender: TObject);
begin
  Self.Hide;
  Self.WindowState := wsMinimized;
  tryIconUp.Visible := True;
  tryIconUp.Animate := True;
  {tryIconUp.BalloonHint := 'Duplo Click para Restaurar';
  tryIconUp.ShowBalloonHint;     }
end;

procedure TfrmPrincipalForm.btn1Click(Sender: TObject);
begin
  Amazon_Upload(vNomeBackup, 'ENVIAR_EMAIL');
//  Amazon_Upload2('C:\ParmaBackup\BACKUP_16052024_074318.zip');
end;

procedure TfrmPrincipalForm.btnArqBackupClick(Sender: TObject);
begin
  dlgOpen.Filter := 'Arquivo Backup (*.fbk)|*.fbk|Todos os arquivos|*.*';
  if dlgOpen.Execute then
    edtBackupRestaurado.Text := dlgOpen.FileName;
end;

procedure TfrmPrincipalForm.FDIBBackupProgress(ASender: TFDPhysDriverService; const AMessage: string);
begin
  mmoBackup.Lines.Add(AMessage);
end;

procedure TfrmPrincipalForm.FDIBRestoreProgress(ASender: TFDPhysDriverService;
  const AMessage: string);
begin
  mmoRestore.Lines.Add(AMessage);
end;

procedure TfrmPrincipalForm.Fechar1Click(Sender: TObject);
begin
  FecharAplicacao;
end;

procedure TfrmPrincipalForm.FecharAplicacao;
begin
  Self.Close;
end;

procedure TfrmPrincipalForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DMBackup.fdqryTB_CONFIGURA.Close;
  DMBackup.fdqryTB_AGENDA_DIA.Close;
  DMBackup.fdqryLISTA_AGENDA_HORA.Close;
  DMBackup.fdqryLISTA_EMAIL.Close;
  DMBackup.fdqryLISTA_AUDITORIA.Close;
end;

procedure TfrmPrincipalForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
//  CanClose := False;
//  if (MessageDlg('Tem certeza que deseja sair do Backup?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
//  begin
    CanClose := True;
    Application.Terminate;
//  end;
end;

procedure TfrmPrincipalForm.FormCreate(Sender: TObject);
var
  cArqIni : String;
  Retorno: TModalResult;
begin
  tryIconUp.Visible := True;
  Self.Hide;
  Self.WindowState := wsMinimized;
  Application.ShowMainForm := False;

  cArqIni := ExtractFilePath(Application.ExeName) + 'Ativacao.ini';

  if not FileExists(cArqIni) then
  begin
    Application.CreateForm(TFrmBemVindo, FrmBemVindo);
    try
      Retorno := FrmBemVindo.ShowModal;
      if (Retorno = mrRetry) then
      begin
        Application.CreateForm(TfrmManSolicitaLicenca, frmManSolicitaLicenca);
        try
          frmManSolicitaLicenca.ShowModal;
        finally
          FreeAndNil(frmManSolicitaLicenca);
        end;
      end
      else
      if not(Retorno = mrOk) then
        Application.Terminate;
    finally
      FreeAndNil(FrmBemVindo);
    end;
  end
  else
  begin
    if (UClassAtivacao.ValidaChave) then
    begin
      // Atualizar Atualizações
      UClassControleVersao.AtualizarScript;

      // Verificar Versão se não estiver atualizado abre controle de versões
      if (UClassControleVersao.VerificarAtualizacaoPendente) then
      begin
        Application.CreateForm(TFrmControleVersao, FrmControleVersao);
        try
          FrmControleVersao.ShowModal;
        finally
          FreeAndNil(FrmControleVersao);
        end;
      end;
    end;
  end;

  TGlobal.GetInstance.CarregarParametrosSistema;

  // Se não for Demo e não for usuario de configuração valida Licença
  // Se a Empresa Logada não possuir CNPJ/CPF Abre o Cadastro de Empresa para atualizar os dados
  if (TGlobal.GetInstance.EmpCnpj = EmptyStr) then
  begin
    MessageDlg('É necessário atualizar os dados da empresa para utilizar o sistema.', mtInformation, [mbOk], 0);
    try
      vParametroEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
      FrmManEmpresa := TFrmManEmpresa.Create(Self, 'I', vParametroEmpresa);
      if not(FrmManEmpresa.ShowModal = mrOk) then
      begin
        Application.Terminate;
        exit;
      end;
    finally
      FreeAndNil(FrmManEmpresa);
      //Carrgo os parametros
      TGlobal.GetInstance.CarregarParametrosSistema();
    end;
  end;

  vMensagem := EmptyStr;

  // ValidarLicenca
  // Se passar na validação Grava Serial
  if (UClassLicencas.ValidarLicenca(vMensagem)) then
  begin
    if (vMensagem <> EmptyStr) then
    begin
      MessageDlg(vMensagem, mtInformation, [mbOk], 0);
      Application.Terminate;
    end;
  end
  else
  begin
    raise Exception.Create(vMensagem);
  end;

  AjustarControles();
  HabilitarBotoes();

  if (TGlobal.GetInstance.TContaAmazon = True) then
    Amazon_Upload(EmptyStr, 'LISTAR_ARQUIVO');

  if (TGlobal.GetInstance.TValidade > 0) then
    TGlobal.GetInstance.DeletarArquivosVencidos;
end;

procedure TfrmPrincipalForm.FormKeyDown(Sender: TObject; var Key: Word;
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
  end
  else
  if (Key = VK_F10) then
  begin
     btnExcluirItemClick(Sender);
     Exit;
  end;
end;

procedure TfrmPrincipalForm.GerarBackup;
begin
  //Verifico se o destino existe
  if not System.SysUtils.DirectoryExists(TGlobal.GetInstance.TBackup) then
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
      //Passando parametro historico
      vAuditoria := TAuditoria.Create;
      try
        vAuditoria.AudId            := UClassBackup.ProximoIdHistorico();
        vAuditoria.AudData          := getNow;
        vAuditoria.AudHora          := GetTime;
        vAuditoria.AudRealizado     := 'N';
        vAuditoria.AudUpLoad        := 'N';
        vAuditoria.AudEmail         := 'N';
        vAuditoria.AudCaminhoBackup := EmptyStr;
        UClassBackup.IncluirHistorico(vAuditoria);

        vArquivoBackup := (TGlobal.GetInstance.TBackup + '\COPIA_SEGURANCA\' + 'BACKUP.fbk');

        MostrarMensagemStatus('Aguarde. Realizando o Backup do Banco de Dados!');

        FDPhysFBDriverLink.VendorLib := TGlobal.GetInstance.TDll; // dll Conexão

        FDIBBackup.UserName  := TGlobal.GetInstance.TUserName; // usuario da base de dados
        FDIBBackup.Password  := TGlobal.GetInstance.TPassword; // senha da base de dados
        FDIBBackup.Host      := TGlobal.GetInstance.TServer; // local do servidor da base de dados

        FDIBBackup.DriverLink := FDPhysFBDriverLink;

        If (TGlobal.GetInstance.TProtocolo = 'LOCAL') then
          FDIBBackup.Protocol  := ipLocal // protocolo de conexao com a base de dados
        else
          FDIBBackup.Protocol  := ipTCPIP; // protocolo de conexao com a base de dados

        FDIBBackup.Verbose   := True; // capturar retorno/saida do servico da base de dados
        FDIBBackup.Database  := TGlobal.GetInstance.TDatabase; // local do backup
        FDIBBackup.Port      := StrToIntDef(TGlobal.GetInstance.TPorta, 0); // local do backup
        FDIBBackup.BackupFiles.Clear;
        FDIBBackup.BackupFiles.Add(vArquivoBackup); // local e nome do arquivo de backup
        FDIBBackup.Backup;

        //Atualizar historico
        vAuditoria.AudRealizado     := 'S';
        UClassBackup.IncluirHistorico(vAuditoria);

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
      if (TGlobal.GetInstance.TContaAmazon = False) then
        MostrarMensagemStatus('Backup realizado com sucesso.');
    finally
      FreeAndNil(vAuditoria);
    end;
  end;
end;

procedure TfrmPrincipalForm.GerarRestore;
begin
  try
    MostrarMensagemStatus('Aguarde. Realizando o Restore!');
    FDIBRestore.UserName := TGlobal.GetInstance.TUserName; // usuario da base de dados
    FDIBRestore.Password := TGlobal.GetInstance.TPassword; // senha da base de dados
    FDIBRestore.Host     := TGlobal.GetInstance.TServer; //'db_srv_host' local do servidor da base de dados
    FDIBRestore.Protocol := ipTCPIP; // protocolo de conexao com a base de dados
    FDIBRestore.Port     := StrToIntDef(TGlobal.GetInstance.TPorta, 0); // protocolo de conexao com a base de dados
    FDIBRestore.Verbose  := True; // capturar retorno/saida do servico da base de dados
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

procedure TfrmPrincipalForm.GravarAgendamento;
var
  vTipo, vHora: string;
begin
end;

procedure TfrmPrincipalForm.HabilitarBotoes(bHabilitar: Boolean);
begin
  btnConfirmar.Enabled  := bHabilitar;
  btnFechar.Enabled   := bHabilitar;

  if (pgcBackup.ActivePage = tsRestore) then
    btnConfirmar.Caption := 'Restaurar [F12]'
  else
    btnConfirmar.Caption := 'Backup [F12]'
end;

procedure TfrmPrincipalForm.HabilitarCampos;
begin
end;

procedure TfrmPrincipalForm.InserirTabelaSelecao(pDescricao, pDataModificacao: string; pTamanho: Double);
const
  B  = 1;         // Byte
  KB = 1024 * B;  // Kilobyte
  MB = 1024 * KB; // Megabyte
  GB = 1024 * MB; // Gigabyte
var
  vRetornaData: string;
begin
  vRetornaData := Copy(pDataModificacao, 1, 10) +
                  ' ' +
                  Copy(pDataModificacao, 12, 8);

  fdmListaArqCloud.Insert;
    fdqryListaArqCloudLAC_NOME_ARQUIVO.AsString := StringReplace(pDescricao, TGlobal.GetInstance.TBucketPasta + '/' , '', [rfReplaceAll]); ;
    fdqryListaArqCloudLAC_TAMANHO.AsString := CalculaTamanhoArquivo(pTamanho);
    fdqryListaArqCloudLAC_DATA.AsString := vRetornaData;
  fdmListaArqCloud.Post;

  fdmListaArqCloud.Refresh;
  fdmListaArqCloud.Last;
end;

procedure TfrmPrincipalForm.Minimizar1Click(Sender: TObject);
begin
  RestaurarAplicacao;
end;

procedure TfrmPrincipalForm.mniConfiguraes1Click(Sender: TObject);
var
  vAcao: string;
begin

  vParametroEmpresa.pInteger01 := UClassBackup.RetornaConfiguracao('CONFIGURACAO');
  if (vParametroEmpresa.pInteger01 = 0) then
    vAcao := 'I'
  else
    vAcao := 'A';

  try
    frmManConfiguracao := TfrmManConfiguracao.Create(Self, vAcao, vParametroEmpresa);
    frmManConfiguracao.ShowModal;
  finally
    frmManConfiguracao.Release;
    FreeAndNil(frmManConfiguracao);
  end;

  AjustarControles();
  HabilitarBotoes();
end;

procedure TfrmPrincipalForm.mniEmpresa1Click(Sender: TObject);
begin
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vParametroEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
    FreeAndNil(FrmManEmpresa);
  end;
end;

procedure TfrmPrincipalForm.MostraProximoBackup();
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

procedure TfrmPrincipalForm.MostrarInformacoes;
begin
  //Busco o tamanho do banco
  //lblTMBanco.Caption := FormatFloat('###,###,##0 MB', RetornaTamanhoArquivo(TGlobal.GetInstance.TDatabase));
  lblTMBanco.Caption := FormatFloat('###,###,##0 MB', TamanhodoArquivo(TGlobal.GetInstance.TDatabase));

  //Mostro origem
  if (TGlobal.GetInstance.TDatabase <> EmptyStr) then
    lblOrigem.Caption := UpperCase(Tglobal.GetInstance.TDatabase)
  else
    lblOrigem.Caption := '*******';

  lblOrigem.Refresh;

  //Mostro Destino
  if (TGlobal.GetInstance.TBackup <> EmptyStr) then
    lblDestino.Caption := UpperCase(Tglobal.GetInstance.TBackup)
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

  //Pego a unidade de destino para saber o tamanho
  pUnidade := PChar(Copy(TGlobal.GetInstance.TBackup,1,2));
  RetornaTamanhoDestino(pUnidade);
end;

procedure TfrmPrincipalForm.MostrarMensagemStatus(pMensagem: string);
begin
  lblStatus.Caption := pMensagem;
  lblStatus.Refresh;
end;

procedure TfrmPrincipalForm.OnProgress(const ACount: Int64);
begin
  pb1.Position := pb1.Position + ACount;
  Application.ProcessMessages;
end;

procedure TfrmPrincipalForm.pgcBackupChange(Sender: TObject);
begin
  if (pgcBackup.ActivePage = tsArquivosBucket) then
  begin
    pb1.Visible := False;
    Amazon_Upload(EmptyStr, 'LISTAR_ARQUIVO');
  end;

  HabilitarBotoes();
end;

procedure TfrmPrincipalForm.PreparaNomeArquivos;
begin
  //Monto o nome do arquivo do Backup
  vNomeBackup := 'BACKUP_' +
                 FormatDateTime('DDMMYYYY', Now) +
                 '_'  +
                 FormatDateTime('HHMMSS', Now) +
                 '.zip';
  //Armazeno data e hora do ultimo backup
  vUltimoBackup := FormatDateTime('DD/MM/YYYY', Now) +
                   ' ' +
                   FormatDateTime('HH:MM:SS', Now);
  //Backup Temporário
  vArquivoTemp := TGlobal.GetInstance.TBackup + '\COPIA_SEGURANCA\' + vNomeBackup;
  //Caminho do backup
  vArquivoDestino := TGlobal.GetInstance.TBackup + '\' +  vNomeBackup;
  //Busco ultimo Backup
end;

procedure TfrmPrincipalForm.PreparaTabelaSelecao;
begin
  fdmListaArqCloud.Close;
  fdmListaArqCloud.Open;
  fdmListaArqCloud.EmptyDataSet;
end;

procedure TfrmPrincipalForm.RestaurarAplicacao;
begin
  tryIconUp.Visible := False;
  ShowWindow(Application.Handle, SW_SHOW);
  Self.Show();
  Self.WindowState := wsNormal;
  Application.BringToFront();
end;

function TfrmPrincipalForm.RetornaTamanhoArquivo(pStrArquivo: String): Double;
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

procedure TfrmPrincipalForm.RetornaTamanhoDestino(pUnidade: PChar);
var
  FreeAvailable, TotalSpace, TotalFree : Int64;
  vTitulo: string;
begin
  if System.SysUtils.DirectoryExists(TGlobal.GetInstance.TBackup) then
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

procedure TfrmPrincipalForm.rgOpcoesClick(Sender: TObject);
begin
  HabilitarCampos();
end;

function TfrmPrincipalForm.TamanhodoArquivo(vArquivo: string): longword;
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

procedure TfrmPrincipalForm.TimerTimer(Sender: TObject);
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

  statBar.Panels[2].Text := 'Válido até: ' + FormatDateTime('DD/MM/YYYY', Tglobal.GetInstance.ValidadeLicenca);

  //Seto as variaveis
//  vAgora        := FormatDateTime('HH:MM:SS', Time);
  vAgora        := FormatDateTime('HH:MM', Time);
  vHrBackup     := FormatDateTime('HH:MM:SS', TGlobal.GetInstance.TAgendaHora);
  vSemanaAtual  := TGlobal.GetInstance.RetornaDiaSemana(Now);
  vSemanaBackup := TGlobal.GetInstance.TAgendaSemana;
  vMesAtual     := FormatDateTime('MM', Now);
  vMesBackup    := Copy(TGlobal.GetInstance.TUltimoBackup, 4,2);

  //  //Libero o backup mediante configuração
//  if (TGlobal.GetInstance.TUltimoBackup <> EmptyStr) then
//  begin
//    if (TGlobal.GetInstance.TAgendaTipo = 'DIARIO') then
//    begin
//      if (vAgora = vHrBackup) then
//      begin
//        btnConfirmarClick(Sender);
//      end;
//    end
//    else
//    if (TGlobal.GetInstance.TAgendaTipo = 'SEMANAL') then
//    begin
//      if (vSemanaAtual = vSemanaBackup) then
//      begin
//        if (vAgora = vHrBackup) then
//        begin
//          btnConfirmarClick(Sender);
//        end;
//      end;
//    end
//    else
//    begin
//      if (vMesAtual <> vMesBackup) then
//        btnConfirmarClick(Sender);
//    end;
//  end;
end;

procedure TfrmPrincipalForm.tmrBackupTimer(Sender: TObject);
var
  vAgora, vHrBackup: string;
  vSemanaAtual: Integer;
begin
  //Pego a unidade de destino para saber o tamanho
  pUnidade := PChar(Copy(TGlobal.GetInstance.TBackup,1,2));
  RetornaTamanhoDestino(pUnidade);

  //Seto as variaveis
  vAgora        := FormatDateTime('HH:MM', Time);
  vHrBackup     := FormatDateTime('HH:MM:SS', TGlobal.GetInstance.TAgendaHora);
  vSemanaAtual  := TGlobal.GetInstance.RetornaDiaSemana(Now);

  if (TGlobal.GetInstance.vDiaSemana[vSemanaAtual] = 'S') then
  begin
    if DMBackup.fdqryLISTA_AGENDA_HORA.Locate('HOR_HORA', vAgora) then
      btnConfirmarClick(Sender);
  end;
end;

procedure TfrmPrincipalForm.tryIconUpBalloonClick(Sender: TObject);
begin
  tryIconUp.ShowBalloonHint();
end;

procedure TfrmPrincipalForm.tryIconUpDblClick(Sender: TObject);
begin
  RestaurarAplicacao;
end;

function TfrmPrincipalForm.WinExecAndWait(const Path: PChar; const Visibility: Word; const Wait: Boolean): Boolean;
var
  ProcessInformation:  TProcessInformation;
  StartupInfo:  TStartupInfo;
begin
  FillChar(StartupInfo, SizeOf(TStartupInfo), 0);
  with StartupInfo do
  begin
    cb          := SizeOf(TStartupInfo);
    lpReserved  := NIL;
    lpDesktop   := NIL;
    lpTitle     := NIL;
    dwFlags     := STARTF_USESHOWWINDOW;
    wShowWindow := Visibility;
    cbReserved2 := 0;
    lpReserved2 := NIL
  end;

  result := CreateProcess(NIL,       {address of module name}
                          Path,      {address of command line}
                          NIL,       {address of process security attributes}
                          NIL,       {address of thread security attributes}
                          FALSE,     {new process inherits handle}
                          NORMAL_PRIORITY_CLASS,   {creation flags}
                          NIL,       {address of new environment block}
                          NIL,       {address of current directory name}
                          StartupInfo,
                          ProcessInformation);
  if Result then
  begin
    with ProcessInformation do
    begin
      if Wait then
      WaitForSingleObject(hProcess, INFINITE);
      CloseHandle(hThread);
      CloseHandle(hProcess)
    end;
  end;
end;

function TfrmPrincipalForm.CopiarArquivo(pOrigem, pDestino: string): Boolean;
Var
  S, T: TFileStream;
Begin
  Result := False;
  S := TFileStream.Create(pOrigem, fmOpenRead);
  try
    T := TFileStream.Create(pDestino + '\' + ExtractFileName(pOrigem), fmOpenWrite or fmCreate );
    try
      T.CopyFrom(S, S.Size ) ;
    finally
      T.Free;
    end;
  finally
    S.Free;
  end;
  Result := True;
end;

{ TProgressStream }

constructor TProgressStream.Create(const AStream: TStream);
begin
  FStream := AStream;
end;

function TProgressStream.GetSize: Int64;
begin
  Result := FStream.Size;
end;

procedure TProgressStream.SetSize(NewSize: Longint);
begin
  FStream.Size := NewSize;
end;

procedure TProgressStream.SetSize(const NewSize: Int64);
begin
  FStream.Size := NewSize;
end;

function TProgressStream.Read(var Buffer; Count: Longint): Longint;
begin
  Result := FStream.Read(Buffer, Count);
end;

function TProgressStream.Write(const Buffer; Count: Longint): Longint;
begin
  Result := FStream.Write(Buffer, Count);
end;

function TProgressStream.Read(Buffer: TBytes; Offset, Count: Longint): Longint;
begin
  Result := FStream.Read(Buffer, Offset, Count);
end;

function TProgressStream.Write(const Buffer: TBytes; Offset, Count: Longint): Longint;
begin
  Result := FStream.Write(Buffer, Offset, Count);
  if Assigned(OnProgress) then
  begin
    OnProgress(Count);
  end;
end;

function TProgressStream.Seek(Offset: Longint; Origin: Word): Longint;
begin
  Result := FStream.Seek(Offset, Origin);
end;

function TProgressStream.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
begin
  Result := FStream.Seek(Offset, Origin);
end;

end.
