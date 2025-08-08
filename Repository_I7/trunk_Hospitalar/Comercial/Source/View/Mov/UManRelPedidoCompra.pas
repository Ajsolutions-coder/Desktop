unit UManRelPedidoCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxGroupBox, cxRadioGroup, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, frxClass, JvExStdCtrls, JvCombobox,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray;

type
  TfrmManRelPedidoCompra = class(TFrmManPadrao)
    pnl1: TPanel;
    grpEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxrdgrpOpcoesImpressaoPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmManRelPedidoCompra: TfrmManRelPedidoCompra;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UClassPedidoCompra, UClassGlobal;

procedure TfrmManRelPedidoCompra.AjustarControlesTela;
begin
  cxrdgrpOpcoesImpressao.SetFocus;
end;

procedure TfrmManRelPedidoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManRelPedidoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      UClassPedidoCompra.AbrirQueryRelPedidoCompra(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger);
      GerarRelatorio;
    finally
      UClassPedidoCompra.FecharQueryRelPedidoCompra();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRelPedidoCompra.cxrdgrpOpcoesImpressaoPropertiesChange(
  Sender: TObject);
begin
  inherited;
  AjustarControlesTela;
end;

procedure TfrmManRelPedidoCompra.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela;
end;

procedure TfrmManRelPedidoCompra.GerarRelatorio;
begin
  try
    //Normal
    if cxrdgrpOpcoesImpressao.ItemIndex = 0 then
    begin
      DMPedidoCompra.frxrprtPedidoCompraNormal.variables['vDescFiltros']     := QuotedStr('Pedido: ' + DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
      DMPedidoCompra.frxrprtPedidoCompraNormal.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                                          TGlobal.GetInstance.EmpEndereco + ' ' + TGlobal.GetInstance.EmpNumero + sLineBreak +
                                                                          TGlobal.GetInstance.CidNome +
                                                                          ' - ' +
                                                                          TGlobal.GetInstance.EstSigla +
                                                                          ' - ' +
                                                                          TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                          ' - ' +
                                                                          TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMPedidoCompra.frxrprtPedidoCompraNormal.ShowReport();
    end;

    //Conferencia
    if cxrdgrpOpcoesImpressao.ItemIndex = 1 then
    begin
      DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vTituloRelatorio'] := QuotedStr('Pedido de Compra CONFERÊNCIA');
      DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vDescFiltros']     := QuotedStr('Pedido: ' + DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
      DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                    '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                    '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMPedidoCompra.frxrprtRelPedidoCompraConfere.ShowReport();
    end;

    //Listagem
    if cxrdgrpOpcoesImpressao.ItemIndex = 2 then
    begin
      DMPedidoCompra.frxPedidoCompraListagem.variables['vDescFiltros'] := QuotedStr('Pedido: ' + DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsString);
      DMPedidoCompra.frxPedidoCompraListagem.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                                          TGlobal.GetInstance.EmpEndereco + ' ' + TGlobal.GetInstance.EmpNumero + sLineBreak +
                                                                          TGlobal.GetInstance.CidNome +
                                                                          ' - ' +
                                                                          TGlobal.GetInstance.EstSigla +
                                                                          ' - ' +
                                                                          TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                          ' - ' +
                                                                          TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMPedidoCompra.frxPedidoCompraListagem.variables['vTipoEmpresa'] := TGlobal.GetInstance.EmpCrt;
      DMPedidoCompra.frxPedidoCompraListagem.ShowReport();
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

end.
