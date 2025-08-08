unit UManRecepcaoPedidoConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManRecepcaoPedidoConfig = class(TFrmManPadrao)
    grpCadastros: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    dbcbbRPC_OUTRA_EMPRESA: TJvDBComboBox;
    dbcbbRPC_EMPRESA_PADRAO: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManRecepcaoPedidoConfig: TfrmManRecepcaoPedidoConfig;

implementation

uses
  UClassRecepcaoPedido, UDMRecepcaoPedido, UClassGlobal, UDMEmpresa;

{$R *.dfm}

procedure TfrmManRecepcaoPedidoConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração da Recepção do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassRecepcaoPedido.FinalizarCadastroRecConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryPED_REC_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecepcaoPedidoConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração da Recepção do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;

    UClassRecepcaoPedido.FinalizarCadastroRecConf('CON');

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryPED_REC_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecepcaoPedidoConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.IniciarCadastroRecConf();

    dbcbbRPC_OUTRA_EMPRESA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryPED_REC_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
