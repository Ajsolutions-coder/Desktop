unit UFrmAtualizarDadosNFCe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmAtualizarDadosNFCe = class(TFrmManPadrao)
    pnl5: TPanel;
    grpChassi: TGroupBox;
    edtChassi: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnl51: TPanel;
    grpChassi1: TGroupBox;
    cxTextEdit1: TcxTextEdit;
    grpDataSaida: TGroupBox;
    lbl42: TLabel;
    lbl52: TLabel;
    edtSaidaInicial: TJvDateEdit;
    edtSaidaFinal: TJvDateEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  frmAtualizarDadosNFCe: TfrmAtualizarDadosNFCe;
  vDataInicial, vDataFinal, vSaidaInicial, vSaidaFinal: TDate;

implementation

uses
  UClassGlobal, UClassNotaFiscalEmitida;

{$R *.dfm}

procedure TfrmAtualizarDadosNFCe.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmAtualizarDadosNFCe.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (vSaidaFinal < vSaidaInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Saída Final não pode ser menor que a Data Saída Inicial - VERIFIQUE!!!');
    end;

    UClassNotaFiscalEmitida.AtualizarNCMGeral(vDataInicial,
                                              vDataFinal,
                                              vSaidaInicial,
                                              vSaidaFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmAtualizarDadosNFCe.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro

  vDataInicial   := 0;
  vDataFinal     := 0;
  vSaidaInicial  := 0;
  vSaidaFinal    := 0;

  edtEmissaoInicial.SetFocus;
end;

procedure TfrmAtualizarDadosNFCe.PreencherFiltros;
begin
  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;

  vSaidaInicial  := edtSaidaInicial.Date;
  vSaidaFinal    := edtSaidaFinal.Date;
end;

end.
