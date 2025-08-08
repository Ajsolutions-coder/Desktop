unit UPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons, Vcl.StdCtrls, Vcl.Buttons, cxTextEdit, Vcl.ExtCtrls, ACBrBase, ACBrEnterTab, System.ImageList, Vcl.ImgList,
  Vcl.FileCtrl;

type
  TfrmPrincipal = class(TForm)
    pnlTopo: TPanel;
    pnlDados: TPanel;
    grpDados: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtPastaOrigem: TcxTextEdit;
    edtPastaDestino: TcxTextEdit;
    btnBanco: TBitBtn;
    btnBackup: TBitBtn;
    chkWindows: TCheckBox;
    pnlRodape: TPanel;
    btnConfirmar: TcxButton;
    btnFechar: TcxButton;
    trycnIcon: TTrayIcon;
    pmTryIcon: TPopupMenu;
    Minimizar1: TMenuItem;
    N1: TMenuItem;
    Fechar1: TMenuItem;
    ACBrEnterTab: TACBrEnterTab;
    ilImagens: TImageList;
    dlgOpen: TOpenDialog;
    btnMinimizar: TcxButton;
    tmrTime: TTimer;
    procedure Minimizar1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure trycnIconBalloonClick(Sender: TObject);
    procedure trycnIconDblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnBancoClick(Sender: TObject);
    procedure btnBackupClick(Sender: TObject);
    procedure btnMinimizarClick(Sender: TObject);
  private
    { Private declarations }
    procedure RestaurarAplicacao();
    procedure FecharAplicacao();
    procedure AjustarControles();
    procedure PodeCopiarArquivos();
    function CopiarArquivo(pOrigem, pDestino: string): Boolean;

  public
    { Public declarations }
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

uses
  UClassGlobal;

{$R *.dfm}

{ TfrmPrincipal }

procedure TfrmPrincipal.AjustarControles;
var
  vIni: string;
begin
  vIni := ExtractFilePath(Application.ExeName) + 'Config.ini';
  if FileExists(vIni) then
  begin
    TGlobal.GetInstance.LerIni;
    edtPastaOrigem.Text := TGlobal.GetInstance.TPastaOrigem;
    edtPastaDestino.Text := TGlobal.GetInstance.TPastaDestino;
    chkWindows.Checked := TGlobal.GetInstance.TIniWindows;
  end;
end;

procedure TfrmPrincipal.btnBackupClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  edtPastaDestino.Text := (selDir);
end;

procedure TfrmPrincipal.btnBancoClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  edtPastaOrigem.Text := (selDir);
end;

procedure TfrmPrincipal.btnConfirmarClick(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja GRAVAR a Configuração?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    TGlobal.GetInstance.GravarIni(edtPastaOrigem.Text,
                                  edtPastaDestino.Text,
                                  chkWindows.Checked);
    //Se o diretorio não existir crio o mesmo
    if not DirectoryExists(edtPastaDestino.Text) then
      ForceDirectories(edtPastaDestino.Text);
    //fecho formulario
    ModalResult := mrOk;

    btnMinimizarClick(Self);
  end;
end;

procedure TfrmPrincipal.btnFecharClick(Sender: TObject);
begin
  FecharAplicacao;
end;

procedure TfrmPrincipal.btnMinimizarClick(Sender: TObject);
begin
  trycnIcon.Visible := True;
  AjustarControles;
  Self.Hide;
  Self.WindowState := wsMinimized;
  Application.ShowMainForm := False;

  tmrTime.Enabled := True;

  PodeCopiarArquivos;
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
  if (MessageDlg('Tem certeza que deseja sair do SysTray?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CanClose := True;
    Application.Terminate;
  end;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  trycnIcon.Visible := True;
  AjustarControles;
  Self.Hide;
  Self.WindowState := wsMinimized;
  Application.ShowMainForm := False;

  tmrTime.Enabled := True;

  PodeCopiarArquivos;
end;

procedure TfrmPrincipal.Minimizar1Click(Sender: TObject);
begin
  RestaurarAplicacao;
  tmrTime.Enabled := False;
end;

procedure TfrmPrincipal.PodeCopiarArquivos;
var
  vOrigem, vCopia: string;
begin
  vOrigem := TGlobal.GetInstance.TPastaOrigem;
  if DirectoryExists(TGlobal.GetInstance.TPastaOrigem) then
  begin
    vOrigem := TGlobal.GetInstance.TPastaOrigem;
    vCopia := TGlobal.GetInstance.TPastaDestino;

    if not DirectoryExists(vCopia) then
      ForceDirectories(vCopia);

    if CopiarArquivo(vOrigem, vCopia) then
    begin
      //MostrarMensagemStatus('Cópia de segurança realizada com sucesso.');
    end
    else
    begin
      //MostrarMensagemStatus('Erro ao cópiar o arquivo.');
    end;
  end
  else
  begin
    //MostrarMensagemStatus('Arquivo de origem não encontrado.');
  end
end;

procedure TfrmPrincipal.RestaurarAplicacao;
begin
  trycnIcon.Visible := False;
  ShowWindow(Application.Handle, SW_SHOW);
  Self.Show();
  Self.WindowState := wsNormal;
  Application.BringToFront();
end;

procedure TfrmPrincipal.trycnIconBalloonClick(Sender: TObject);
begin
  trycnIcon.ShowBalloonHint();
end;

procedure TfrmPrincipal.trycnIconDblClick(Sender: TObject);
begin
  RestaurarAplicacao;
end;

end.
