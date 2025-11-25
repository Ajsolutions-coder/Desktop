unit URelPedidoVendaImprimir;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelPedidoVendaImprimir = class(TFrmRelPadrao)
    pnlDadosPrincipais: TPanel;
    grpCodigoPedido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCodigoInicio: TcxTextEdit;
    edtCodigoFinal: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
    procedure PreparaEtiqueta();
    procedure ImprimirEtiqueta();
  public
    { Public declarations }
  end;

var
  frmRelPedidoVendaImprimir: TfrmRelPedidoVendaImprimir;
  vLinha: Integer;

implementation

uses
  UClassPedidoVenda, UDMPedidoVenda, UClassGlobal;

{$R *.dfm}

procedure TfrmRelPedidoVendaImprimir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmRelPedidoVendaImprimir.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Abrir query
    UClassPedidoVenda.AbrirQueryPedidoVendaEtiquetas(StrToIntDef(edtCodigoInicio.Text, 0),
                                                     StrToIntDef(edtCodigoFinal.Text, 0));

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      PreparaEtiqueta;
      ImprimirEtiqueta;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    UClassPedidoVenda.FecharQueryPedidoVendaEtiquetas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoVendaImprimir.FormShow(Sender: TObject);
begin
  inherited;
  //tsConfRDPrint.TabVisible := False;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
  begin
    edtCodigoInicio.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    edtCodigoFinal.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
  end;
  edtCodigoInicio.SetFocus;
end;

procedure TfrmRelPedidoVendaImprimir.ImprimirEtiqueta;
var
  vTmEtq: Integer;
  procedure IncrementaLinha();
  begin
//    if (vLinha = 9) then
//    begin
//      RDprint.Novapagina;
//    end
//    else
//      vLinha := vLinha + 1;
  end;
begin
  //Pode começar a imprimir
//  RDprint.Abrir;
//  try
//    vLinha  := 1;
//    DMPedidoVenda.fdmEtiquetas.First;
//    while not(DMPedidoVenda.fdmEtiquetas.Eof) do
//   begin
//
//      //Linha 1
//      RDprint.ImpF(vLinha, 01, 'Empresa.: ' + TGlobal.GetInstance.EmpRazao_social, []);
//      IncrementaLinha();
//
//      RDprint.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 2
//
//      RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, []);
//      IncrementaLinha();
//
//      //Linha 3
//
//      RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, []);
//      IncrementaLinha();
//
//      RDprint.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 4
//      RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString, []);
//      IncrementaLinha();
//
//      RDprint.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 5
//      RDprint.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString, []);
//      IncrementaLinha();
//
//      //Espaço
//      RDprint.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      RDprint.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      DMPedidoVenda.fdmEtiquetas.Next;
//    end;
//  finally
//    RDprint.Fechar;
//  end;
end;

procedure TfrmRelPedidoVendaImprimir.PreparaEtiqueta;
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

procedure TfrmRelPedidoVendaImprimir.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
  vLinha := 0;
end;


end.
