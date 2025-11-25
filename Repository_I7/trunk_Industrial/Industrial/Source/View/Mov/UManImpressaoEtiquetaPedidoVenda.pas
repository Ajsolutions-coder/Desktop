unit UManImpressaoEtiquetaPedidoVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.StdCtrls, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer, cxTextEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, frxClass, frxDBSet, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmManImpressaoEtiquetaPedidoVenda = class(TFrmManPadrao)
    grpProdutos: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdItensDBTableView1: TcxGridDBTableView;
    cxgrdItensItens: TcxGridLevel;
    cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA: TcxGridDBColumn;
    grpCabecalho: TGroupBox;
    btnFiltrarDados: TBitBtn;
    edtCodigo: TcxTextEdit;
    btnRepetirQtde: TBitBtn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CX: TcxGridDBColumn;
    cxstylrpstry1: TcxStyleRepository;
    cxstyl1: TcxStyle;
    fdmEtiquetas: TFDMemTable;
    fdqryEtiquetasCol01_Linha01: TStringField;
    fdqryEtiquetasCol01_Linha02: TStringField;
    fdqryEtiquetasCol01_Linha03: TStringField;
    fdqryEtiquetasCol01_Linha04: TStringField;
    fdqryEtiquetasCol02_Linha01: TStringField;
    fdqryEtiquetasCol02_Linha02: TStringField;
    fdqryEtiquetasCol02_Linha03: TStringField;
    fdqryEtiquetasCol02_Linha04: TStringField;
    frxdbdtstEtiqueta: TfrxDBDataset;
    frxEtiqueta: TfrxReport;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarDadosClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnRepetirQtdeClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETAPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CXPropertiesEditValueChanged(
      Sender: TObject);
  private
    { Private declarations }
    procedure PreparaEtiqueta();
    procedure ImprimirEtiqueta();

  public
    { Public declarations }
  end;

var
  frmManImpressaoEtiquetaPedidoVenda: TfrmManImpressaoEtiquetaPedidoVenda;

implementation

uses
  UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, URelPedidoVendaEtiquetas;

{$R *.dfm}

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  if (edtCodigo.Text = EmptyStr) then
  begin
    edtCodigo.SetFocus;
    raise Exception.Create('Informe o número do Pedido.');
  end;

  try
    UClassPedidoVenda.AbrirQueryPedidoVendaEtiquetas(StrToIntDef(edtCodigo.Text, 0));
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

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnFiltrarDadosClick(
  Sender: TObject);
begin
  inherited;
  try
    if (edtCodigo.Text = EmptyStr) then
    begin
      edtCodigo.SetFocus;
      raise Exception.Create('Informe o número do Pedido.');
    end;
    UClassPedidoVenda.AbrirQueryListaItensEtiquetas(StrToInt(edtCodigo.Text));
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnRepetirQtdeClick(
  Sender: TObject);
begin
  inherited;
  try
    if (edtCodigo.Text = EmptyStr) then
    begin
      edtCodigo.SetFocus;
      raise Exception.Create('Informe o número do Pedido.');
    end;
    UClassPedidoVenda.AtualizarQuantidadeItemEtiqueta(StrToInt(edtCodigo.Text));
    UClassPedidoVenda.AtualizarQuantidadeItemEtiquetaCX(StrToInt(edtCodigo.Text));
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETAPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Post;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CXPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Post;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharQueryListaItensEtiquetas;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) then
    btnFiltrarDadosClick(Sender)
  else
  if (Key = VK_F3) then
    btnRepetirQtdeClick(Sender);
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigo.SetFocus;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.ImprimirEtiqueta;
begin
  try
    frxEtiqueta.variables['vNomeEmpresa'] := QuotedStr('Empresa: ' + TGlobal.GetInstance.EmpFantasia);
    frxEtiqueta.PrepareReport();
    frxEtiqueta.Print();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.PreparaEtiqueta;
var
  vQtdeEtiqueta, i, vVolume: Integer;
begin
  vColuna := 0;
  vQtdeEtiqueta := 0;
  vVolume := 0;
  fdmEtiquetas.Close;
  fdmEtiquetas.Open;
  fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;
  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_VOLUME.AsInteger > 0) then
    begin
      if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_VOLUME.AsInteger > 0) then
      begin
        vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger *
                         DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_VOLUME.AsInteger;
      end
      else
      begin
//        vQtdeEtiqueta := (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger /
//                          DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_VOLUME.AsInteger);
      end;
    end
    else
      vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA.AsInteger;

    for i := 1 to vQtdeEtiqueta do
    begin

      vVolume := vVolume + 1;

      if (vVolume > DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_VOLUME.AsInteger) then
        vVolume := 1;

      fdmEtiquetas.Insert;
        fdqryEtiquetasCol01_Linha01.AsString := 'Cliente: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString;
        fdqryEtiquetasCol01_Linha02.AsString := 'Cidade.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                              ' - ' +
                                                              DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
        fdqryEtiquetasCol01_Linha03.AsString := 'Produto.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

        if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_VOLUME.AsInteger > 0) then
        begin
          fdqryEtiquetasCol01_Linha04.AsString := FormatFloat('000', vVolume) +
                                                  '/' +
                                                  FormatFloat('000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_VOLUME.AsFloat) +
                                                  StringOfChar(' ', 10) +
                                                  'Pedido: ' +
                                                  FormatFloat('######0', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsFloat);
        end
        else
        begin
          fdqryEtiquetasCol01_Linha04.AsString := '001/001' +
                                                  StringOfChar(' ', 10) +
                                                  'Pedido: ' +
                                                  FormatFloat('######0', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsFloat);
        end;

      fdmEtiquetas.Post;
    end;

    i := 0;
    vVolume := 0;
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;

  fdmEtiquetas.Refresh;
end;

end.
