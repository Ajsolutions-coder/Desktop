unit UManPedidoVendaImprimir;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer, cxTextEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TFrmManPedidoVendaImprimir = class(TFrmManPadrao)
    grpCodigoPedido: TGroupBox;
    edtCodigoInicio: TcxTextEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCodigoFinal: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vEspelho: string;
  end;

var
  FrmManPedidoVendaImprimir: TFrmManPedidoVendaImprimir;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UClassGlobal, UDMPedidoVenda;

procedure TFrmManPedidoVendaImprimir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManPedidoVendaImprimir.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (vEspelho <> 'S') then
    begin
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO.AsString = 'R') then
      begin
        if StrToIntDef(edtCodigoInicio.Text, 0) > StrToIntDef(edtCodigoFinal.Text, 0) then
        begin
          MessageDlg('Código inicial não pode ser maior que o código do pedido final - VERIFIQUE!', mtInformation, [mbOK], 0);
        end;
        UClassPedidoVenda.ImprimirPedido(0, StrToIntDef(edtCodigoInicio.Text, 0), StrToIntDef(edtCodigoFinal.Text, 0));
      end
      else
        UClassPedidoVenda.ImprimePedidoFast(StrToIntDef(edtCodigoInicio.Text, 0), StrToIntDef(edtCodigoFinal.Text, 0), 0);
    end
    else
    begin
      UClassPedidoVenda.AbrirQueryEspelhoPedioVenda(StrToIntDef(edtCodigoInicio.Text, 0), StrToIntDef(edtCodigoFinal.Text, 0));
      if (DMPedidoVenda.fdqryPedidoVendaEspelho.RecordCount > 0) then
      begin
        if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_ESPELHO.AsString) then
        begin
          // Abro o arquivo para impressão
          DMPedidoVenda.frxPedidoEspelho.Clear;
          DMPedidoVenda.frxPedidoEspelho.LoadFromFile(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_ESPELHO.AsString);
          DMPedidoVenda.frxPedidoEspelho.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
          DMPedidoVenda.frxPedidoEspelho.ShowReport();
        end;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaImprimir.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharQueryConf;
end;

procedure TFrmManPedidoVendaImprimir.FormShow(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
  begin
    edtCodigoInicio.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    edtCodigoFinal.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    UClassPedidoVenda.AbrirQueryConf;
  end;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  edtCodigoInicio.SetFocus;
end;

end.
