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
  cxControls, cxContainer, cxEdit, cxTextEdit, FileCtrl, ACBrBase, ACBrEnterTab;

type
  TfrmManConfigura = class(TForm)
    pnlTopo: TPanel;
    pnlDados: TPanel;
    pnlRodape: TPanel;
    btnConfirmar: TcxButton;
    btnFechar: TcxButton;
    grpDados: TGroupBox;
    edtUsarName: TcxTextEdit;
    lblUserName: TLabel;
    lbl1: TLabel;
    lbl3: TLabel;
    edtDatabase: TcxTextEdit;
    lbl4: TLabel;
    edtBackup: TcxTextEdit;
    btnBanco: TBitBtn;
    btnBackup: TBitBtn;
    dlgOpen: TOpenDialog;
    edtPassword: TEdit;
    chkWindows: TCheckBox;
    ACBrEnterTab: TACBrEnterTab;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnBancoClick(Sender: TObject);
    procedure btnBackupClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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
  UClassGlobal;

{$R *.dfm}

procedure TfrmManConfigura.btnBackupClick(Sender: TObject);
var
  selDir: string;
begin
  SelectDirectory('Selecione o diretório', '', selDir);
  edtBackup.Text := (selDir);
end;

procedure TfrmManConfigura.btnBancoClick(Sender: TObject);
begin
  if dlgOpen.Execute then
    edtDatabase.Text := dlgOpen.FileName;
end;

procedure TfrmManConfigura.btnConfirmarClick(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja GRAVAR a Configuração?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    TGlobal.GetInstance.GravarIni(edtUsarName.Text,
                                  edtPassword.Text,
                                  edtDatabase.Text,
                                  edtBackup.Text,
                                  chkWindows.Checked);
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
  edtUsarName.SetFocus;
  TGlobal.GetInstance.LerIni;
  edtUsarName.Text   := TGlobal.GetInstance.TUserName;
  edtPassword.Text   := TGlobal.GetInstance.TPassword;
  edtDatabase.Text   := TGlobal.GetInstance.TDatabase;
  edtBackup.Text     := TGlobal.GetInstance.TBackup;
  chkWindows.Checked := TGlobal.GetInstance.TIniWindows;
end;

end.
