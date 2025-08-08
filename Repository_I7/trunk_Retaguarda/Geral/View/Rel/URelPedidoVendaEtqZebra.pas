unit URelPedidoVendaEtqZebra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, Printers, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelPedidoVendaEtqZebra = class(TFrmRelPadrao)
    grpCodigoPedido: TGroupBox;
    edtCodigo: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    //procedure ImprimirEtqFast();
    procedure PreparaEtiqueta();
    procedure ImprimirEtiqueta();
  public
    { Public declarations }
  end;

var
  FrmRelPedidoVendaEtqZebra: TFrmRelPedidoVendaEtqZebra;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UDMPedidoVenda, UClassGlobal;

procedure TFrmRelPedidoVendaEtqZebra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Abrir query
    UClassPedidoVenda.AbrirQueryPedidoVendaEtiquetas(StrToIntDef(edtCodigo.Text, 0),
                                                     StrToIntDef(edtCodigo.Text, 0));

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      PreparaEtiqueta;
      ImprimirEtiqueta;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

  UClassPedidoVenda.FecharQueryPedidoVendaEtiquetas;
end;

procedure TFrmRelPedidoVendaEtqZebra.FormShow(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
  begin
    edtCodigo.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
  end;
  edtCodigo.SetFocus;
end;

procedure TFrmRelPedidoVendaEtqZebra.ImprimirEtiqueta;
begin
  DMPedidoVenda.frxEtiqueta.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
  //DMPedidoVenda.frxEtiqueta.PrintOptions.ShowDialog   := False;    // para aparecer ou não a caixa de escolha da impressora.
  DMPedidoVenda.frxEtiqueta.PrepareReport;
  DMPedidoVenda.frxEtiqueta.ShowReport(True);                     // para aparecer na tela antes de imprimir.
  //DMPedidoVenda.frxEtiqueta.Print;
end;

procedure TFrmRelPedidoVendaEtqZebra.PreparaEtiqueta;
var
  vQtdeEtiqueta, i: Integer;
  vPedido: string;
begin
  vQtdeEtiqueta := 0;
  i := 0;
  DMPedidoVenda.fdmEtiquetas.Close;
  DMPedidoVenda.fdmEtiquetas.Open;
  DMPedidoVenda.fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;
  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin

    vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsInteger;

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger > 0) then
      vPedido := 'Nota Fiscal: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger)
    else
      vPedido := 'Pedido: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger);

    //for i := 1 to vQtdeEtiqueta do
    For i := 1 to vQtdeEtiqueta do
    begin
      DMPedidoVenda.fdmEtiquetas.Insert;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := 'Cliente: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := 'Cidade.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                              ' - ' +
                                                              DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := 'Produto.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

        if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger > 0) then
        begin
          DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := FormatFloat('000', i) +
                                                                '/' +
                                                                FormatFloat('000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsFloat) +
                                                                StringOfChar(' ', 20) +
                                                                vPedido;
        end
        else
        begin
          DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := '001/001' +
                                                                StringOfChar(' ', 10) +
                                                                vPedido;
        end;

      DMPedidoVenda.fdmEtiquetas.Post;

    end;

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;

  DMPedidoVenda.fdmEtiquetas.Refresh;
end;

end.
