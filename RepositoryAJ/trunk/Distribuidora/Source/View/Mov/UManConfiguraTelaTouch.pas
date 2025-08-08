unit UManConfiguraTelaTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.IniFiles;

type
  TfrmManConfiguraTelaTouch = class(TFrmManPadrao)
    grpPrincipal: TGroupBox;
    grpNumero: TGroupBox;
    edtColuna: TcxTextEdit;
    grp1: TGroupBox;
    edtLinha: TcxTextEdit;
    grpPrincipal1: TGroupBox;
    grpPrincipal11: TGroupBox;
    grpNumero11: TGroupBox;
    edtColunaProduto: TcxTextEdit;
    grp111: TGroupBox;
    edtLinhaProduto: TcxTextEdit;
    grpNumero1: TGroupBox;
    edtColunaCategoria: TcxTextEdit;
    grp11: TGroupBox;
    edtLinhaCategoria: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManConfiguraTelaTouch: TfrmManConfiguraTelaTouch;

implementation

uses
  UClassGlobal, UDMOrcamentoConfig;

{$R *.dfm}

procedure TfrmManConfiguraTelaTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManConfiguraTelaTouch.btnConfirmarClick(Sender: TObject);
  Var ArqINI : String ;
      INI : TIniFile ;
begin
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj) then
    MkDir(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj);

  if (DMOrcamentoConfig.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
  else
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  INI := TIniFile.Create(ArqINI);
  try
     if not(Trim(edtLinha.Text) = EmptyStr) then
       INI.WriteString('TOUCH','LINHA_MESA' , edtLinha.Text);

     if not(Trim(edtColuna.Text) = EmptyStr) then
       INI.WriteString('TOUCH','COLUNA_MESA' , edtColuna.Text);

     if not(Trim(edtLinhaCategoria.Text) = EmptyStr) then
       INI.WriteString('TOUCH','LINHA_CATEGORIA' , edtLinhaCategoria.Text);

     if not(Trim(edtColunaCategoria.Text) = EmptyStr) then
       INI.WriteString('TOUCH','COLUNA_CATEGORIA' , edtColunaCategoria.Text);

     if not(Trim(edtLinhaProduto.Text) = EmptyStr) then
       INI.WriteString('TOUCH','LINHA_PRODUTO' , edtLinhaProduto.Text);

     if not(Trim(edtColunaProduto.Text) = EmptyStr) then
       INI.WriteString('TOUCH','COLUNA_PRODUTO' , edtColunaProduto.Text);
  finally
     INI.Free ;
  end ;
  Self.Close;

end;

procedure TfrmManConfiguraTelaTouch.FormShow(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  edtColuna.SetFocus;
end;

end.
