unit UFrmSuprimentoSangria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDropDownEdit,
  cxDBLookupComboBox, cxTextEdit, cxMaskEdit, cxCalc, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, cxLookupEdit, cxDBLookupEdit, ACBrBase,
  ACBrEnterTab;

type
  TfrmSuprimentoSangria = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    lblDescricao: TLabel;
    pnlValor: TPanel;
    lbl1: TLabel;
    Label1: TLabel;
    edtValor: TcxCalcEdit;
    cbbMoeda: TcxLookupComboBox;
    lbl7: TLabel;
    lbl6: TLabel;
    pnlDescricao: TPanel;
    grpDescricao: TGroupBox;
    edtDescricao: TEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtValorExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSuprimentoSangria: TfrmSuprimentoSangria;
  vPodeFechar: Boolean;
  vValor: Currency;
  vAbertura: TParametro;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UClassConfiguracao, UClassECF;

procedure TfrmSuprimentoSangria.btnCancelarClick(Sender: TObject);
begin
  inherited;

  if ParametroAbertura.pString01 = 'Suprimento'  then
  begin
    MessageDlg('Obrigatório informar suprimento.', mtError, [mbOK], 0);
    cbbMoeda.SetFocus;
    Exit;
  end;

  //Gero o arquivo para saber se inicei o dia
  if (not(FileExists(ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT'))) then
  begin
    FileCreate(ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT');
    UClassECF.EmitirLeituraX;
  end;

  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmSuprimentoSangria.btnConfirmarClick(Sender: TObject);
var
  vTipoOperacao: string;
begin
  inherited;
  vTipoOperacao := EmptyStr;
  vValor        := edtValor.Value;
  //Gero o arquivo para saber se inicei o dia
  if (not(FileExists(ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT'))) then
    FileCreate(ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT');
  if (ParametroAbertura.pString01 = 'Suprimento') then
  begin
    DMCupomFiscal.ECFImpressora.Suprimento(vValor, Copy(Trim(edtDescricao.Text), 1, 96) , 'SUPRIMENTO', cbbMoeda.Text);
    vTipoOperacao := 'S';
  end;
  if (ParametroAbertura.pString01 = 'Sangria') then
  begin
    DMCupomFiscal.ECFImpressora.Sangria(vValor, Copy(Trim(edtDescricao.Text), 1, 96) , 'SANGRIA', cbbMoeda.Text);
    vTipoOperacao := 'R';
  end;
  //Incluir sangria ou suprimento no banco
  UClassCupomFiscal.IncluirSangriaSuprimento(TConfiguracaoECF.GetInstance.ECF_ID, vValor, DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString, vTipoOperacao, Copy(Trim(edtDescricao.Text), 1, 96));
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmSuprimentoSangria.edtValorExit(Sender: TObject);
begin
  inherited;
  if (edtValor.Value > 0) then
  begin
    btnConfirmar.Enabled := True;
    //btnConfirmar.SetFocus;
  end;
end;

procedure TfrmSuprimentoSangria.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Key := 0;
    Exit;
  end;
  inherited;
end;

procedure TfrmSuprimentoSangria.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  //Tipo da operação
  lblDescricao.Caption := ParametroAbertura.pString01;
  // Abrir query das Formas de Pagamento
  UClassCupomFiscal.AbrirQueryFormaPagtoECF(TConfiguracaoECF.GetInstance.ECF_ID);
  vPodeFechar := False;
  cbbMoeda.SetFocus;
  keybd_event(VK_DOWN, 0, 0, 0);
  keybd_event(VK_UP, 0, 0, 0);
  btnConfirmar.Enabled := False;
end;

end.
