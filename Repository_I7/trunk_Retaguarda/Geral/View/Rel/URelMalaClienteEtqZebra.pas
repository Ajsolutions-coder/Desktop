unit URelMalaClienteEtqZebra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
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
  cxTextEdit;

type
  TFrmRelMalaClienteEtqZebra = class(TFrmRelPadrao)
    grpCodigoCliente: TGroupBox;
    edtCodigo: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreparaEtiqueta();
    procedure ImprimirEtiqueta();

  public
    { Public declarations }
  end;

var
  FrmRelMalaClienteEtqZebra: TFrmRelMalaClienteEtqZebra;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UClassGlobal;

procedure TFrmRelMalaClienteEtqZebra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Abrir query
    UClassCliente.AbrirQuery(StrToIntDef(edtCodigo.Text, 0));

    if (DMCliente.fdqryTB_CLIENTE.RecordCount > 0) then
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

  // UClassCliente.FecharQuery  .FecharQueryPedidoVendaEtiquetas;
end;




procedure TFrmRelMalaClienteEtqZebra.FormShow(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger > 0) then
  begin
    edtCodigo.Text := DMCliente.fdqryTB_CLIENTECLI_ID.AsString;
  end;
  edtCodigo.SetFocus;
end;

procedure TFrmRelMalaClienteEtqZebra.ImprimirEtiqueta;
begin
  DMCliente.frxEtq_Cliente_MalaDireta.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
  //DMPedidoVenda.frxEtiqueta.PrintOptions.ShowDialog   := False;    // para aparecer ou não a caixa de escolha da impressora.
  DMCliente.frxEtq_Cliente_MalaDireta.PrepareReport;
  DMCliente.frxEtq_Cliente_MalaDireta.ShowReport(True);                     // para aparecer na tela antes de imprimir.
  //DMPedidoVenda.frxEtiqueta.Print;
end;

procedure TFrmRelMalaClienteEtqZebra.PreparaEtiqueta;
var
  vQtdeEtiqueta, i: Integer;
  vPedido: string;
begin
 // vQtdeEtiqueta := 0;
 // i := 0;
//  DMCliente.fdmEtiquetas.Close;
//  DMCliente.fdmEtiquetas.Open;
//  DMCliente.fdmEtiquetas.EmptyDataSet;

//  DMCliente.fdqryRelPedidoVendaEtiquetas.First;
//  while not(DMCliente.fdqryRelPedidoVendaEtiquetas.Eof) do
//  begin

    //vQtdeEtiqueta := DMCliente.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsInteger;

    //    if (DMCliente.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger > 0) then
    //  vPedido := 'Nota Fiscal: ' + FormatFloat('000000', DMCliente.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger)
    //else
    //  vPedido := 'Pedido: ' + FormatFloat('000000', DMCliente.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger);

    //for i := 1 to vQtdeEtiqueta do
    //For i := 1 to vQtdeEtiqueta do
    //begin

    //  DMCliente.fdmEtiquetas.Insert;

        DMCliente.fdqryTB_CLIENTE   Col01_Linha01.AsString := 'Cliente: ' + DMCliente.fdqryCLI_RSOCIAL_NOME.AsString;
        DMCliente.fdqryEtiquetasCol01_Linha02.AsString := 'Cidade.: ' + DMCliente.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                              ' - ' +
                                                              DMCliente.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
        DMCliente.fdqryEtiquetasCol01_Linha03.AsString := 'Produto.: ' + DMCliente.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

        if (DMCliente.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger > 0) then
        begin
          DMCliente.fdqryEtiquetasCol01_Linha04.AsString := FormatFloat('000', i) +
                                                                '/' +
                                                                FormatFloat('000', DMCliente.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsFloat) +
                                                                StringOfChar(' ', 20) +
                                                                vPedido;
        end
        else
        begin
          DMCliente.fdqryEtiquetasCol01_Linha04.AsString := '001/001' +
                                                                StringOfChar(' ', 10) +
                                                                vPedido;
        end;

      DMCliente.fdmEtiquetas.Post;

    //end;

   // DMCliente.fdqryRelPedidoVendaEtiquetas.Next;
//  end;

 // DMCliente.fdmEtiquetas.Refresh;
//end;




end.
