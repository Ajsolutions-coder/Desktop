unit frMsgTEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, Vcl.ComCtrls, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinWXI;

type
  TFrmMsgTEF = class(TForm)
    pnlFundo: TPanel;
    pgcTEF: TPageControl;
    tsMsg: TTabSheet;
    pnlMensagemTEF: TPanel;
    pMensagemOperador: TPanel;
    lTituloMsgOperador: TLabel;
    lMensagemOperador: TLabel;
    pMensagemCliente: TPanel;
    lTituloMensagemCliente: TLabel;
    lMensagemCliente: TLabel;
    tsQrCode: TTabSheet;
    pnlQrCode: TPanel;
    imgQRCode: TImage;
    lblQrCod: TLabel;
    lblImprimir: TLabel;
    lblGerandoQrCode: TLabel;
    btnFechar: TcxButton;
    procedure lblCancelarDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
    procedure CancelarOp;
  public
    { Public declarations }
  end;

var
  FrmMsgTEF: TFrmMsgTEF;

implementation

{$R *.dfm}

uses UDMTEF, UClassTEF, UDMBase, UClassGlobal;

procedure TFrmMsgTEF.btnFecharClick(Sender: TObject);
begin
  CancelarOp;
end;

procedure TFrmMsgTEF.CancelarOp;
begin
  DMTEF.FTempoDeEspera := 0;

  if (DMTEF.FTipoBotaoOperacao = bopCancelarEsperaTEF) then
  begin
    FrmMsgTEF.pMensagemOperador.Visible := True;
    lMensagemOperador.Caption := 'Operação Cancelada Pelo Operador';
    Application.ProcessMessages;
//    Sleep(2000);
    DMTEF.FCanceladoPeloOperador := True;
//    Self.Close;
  end
  else
  if (DMTEF.FTipoBotaoOperacao = bopCancelarVenda) then
  begin
    FrmMsgTEF.pMensagemOperador.Visible := True;
    lMensagemOperador.Caption := 'Cancelando operação';
    Application.ProcessMessages;
//    Sleep(2000);
    DMTEF.ACBrTEFD1.CancelarTransacoesPendentes;
//    Self.Close;
  end
  else
  begin
    Self.Close;
  end;

end;

procedure TFrmMsgTEF.FormCreate(Sender: TObject);
begin
  Self.BorderStyle := bsNone;
end;

procedure TFrmMsgTEF.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_ESCAPE) then
  begin
    CancelarOp;
  end
  else
  begin
    if (pgcTEF.ActivePage = tsQrCode) and (key = VK_F7) then
    begin
      UClassTEf.ImprimirQrCode;
    end;
  end;
end;

procedure TFrmMsgTEF.FormShow(Sender: TObject);
begin
  tsMsg.TabVisible := False;
  tsMsg.Visible := True;
  tsQrCode.TabVisible := False;
  tsQrCode.Visible := True;
  pgcTEF.ActivePage := tsMsg;

  if (DMTEF.FTipoBotaoOperacao = bopLiberarCaixa) then
    btnFechar.Caption := 'Fechar [ESC]'
  else
    btnFechar.Caption := 'Cancelar Operação [ESC]';
end;

procedure TFrmMsgTEF.lblCancelarDblClick(Sender: TObject);
begin
  CancelarOp;
end;

end.
