unit UManRecebimentoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.ExtDlgs, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TfrmManRecebimentoConf = class(TFrmManPadrao)
    Panel4: TPanel;
    pnl2: TPanel;
    grpImpressao: TGroupBox;
    lbl6: TLabel;
    dbedtRCO_CAMINHO_REIMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    dlgOpenPicPicture: TOpenPictureDialog;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManRecebimentoConf: TfrmManRecebimentoConf;

implementation

uses
  UClassGlobal, UClassRecebimento, UDMRecebimento;

{$R *.dfm}

procedure TfrmManRecebimentoConf.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_CAMINHO_REIMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManRecebimentoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassRecebimento.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryRECEBIMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassRecebimento.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryRECEBIMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecebimento.IniciarCadastroConf();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryRECEBIMENTO_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
