unit URelPedidoVendaImprimirMod2;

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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelPedidoVendaImprimirMod2 = class(TFrmRelPadrao)
    pnlDadosPrincipais: TPanel;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    gridItensDBTableView1ItensPEV_SELECIONADO: TcxGridDBColumn;
    gridItensDBTableView1ItensPEV_STATUS: TcxGridDBColumn;
    gridItensDBTableView1ItensPEV_ID: TcxGridDBColumn;
    gridItensDBTableView1ItensPEV_DT_EMISSAO: TcxGridDBColumn;
    gridItensDBTableView1ItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    gridItensDBTableView1ItensPEV_CLIENTE: TcxGridDBColumn;
    gridItensDBTableView1ItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableView1ItensCID_NOME: TcxGridDBColumn;
    gridItensDBTableView1ItensEST_SIGLA: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    grp1: TGroupBox;
    pnl1: TPanel;
    grpInicial: TGroupBox;
    edtDataInicial: TJvDateEdit;
    btnFiltrar: TBitBtn;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFinal: TGroupBox;
    edtDataFinal: TJvDateEdit;
    btnEtiqueta100x80: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnEtiqueta100x80Click(Sender: TObject);
  private
    { Private declarations }
    procedure PreparaEtiqueta();
    procedure PreparaEtiqueta2();
    procedure ImprimirEtiqueta();
    procedure ImprimirEtiqueta2();
    procedure PreencherFiltros();

    function MontaSqlSelecao(): string;
  public
    { Public declarations }
  end;

var
  frmRelPedidoVendaImprimirMod2: TfrmRelPedidoVendaImprimirMod2;
  vRegiao, vCidade, vVendedor, vLinha: Integer;
  vFiltro, vStatus: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassPedidoVenda, UDMPedidoVenda, UClassGlobal;

{$R *.dfm}

procedure TfrmRelPedidoVendaImprimirMod2.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmRelPedidoVendaImprimirMod2.btnConfirmarClick(Sender: TObject);
var
  vPedidosSelecionados: string;
begin
  inherited;
  try
    //Abrir query
    UClassPedidoVenda.AbrirQueryPedidoVendaEtiquetas(0,0, MontaSqlSelecao);

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      PreparaEtiqueta;
      ImprimirEtiqueta;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    UClassPedidoVenda.FecharQueryPedidoVendaEtiquetas;
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Filtered := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoVendaImprimirMod2.btnEtiqueta100x80Click(Sender: TObject);
begin
  inherited;
  try
    //Abrir query
    UClassPedidoVenda.AbrirQueryPedidoVendaEtiquetas(0,0, MontaSqlSelecao);

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      PreparaEtiqueta;
      ImprimirEtiqueta2;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    UClassPedidoVenda.FecharQueryPedidoVendaEtiquetas;
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Filtered := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoVendaImprimirMod2.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassPedidoVenda.AbrirQueryPedidoVendaSel(vStatus, vRegiao, vVendedor, vCidade, vDataInicial, vDataFinal);
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Refresh;
    UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
    btnConfirmar.Enabled := (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoVendaImprimirMod2.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
  begin
    btnFiltrar.Click;
  end;
end;

procedure TfrmRelPedidoVendaImprimirMod2.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
end;

procedure TfrmRelPedidoVendaImprimirMod2.ImprimirEtiqueta;
begin
  try
    DMPedidoVenda.fdmEtiquetas.Refresh;

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      // Abro o arquivo para impressão
      DMPedidoVenda.frxEtiquetaGrade.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxEtiquetaGrade.PrepareReport();
      DMPedidoVenda.frxEtiquetaGrade.ShowReport();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;

end;

procedure TfrmRelPedidoVendaImprimirMod2.ImprimirEtiqueta2;
begin
  try
    DMPedidoVenda.fdmEtiquetas.Refresh;

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      // Abro o arquivo para impressão
      DMPedidoVenda.frxEtiquetaGrade100x80.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxEtiquetaGrade100x80.PrepareReport();
      DMPedidoVenda.frxEtiquetaGrade100x80.ShowReport();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

function TfrmRelPedidoVendaImprimirMod2.MontaSqlSelecao: string;
var
  vSql: string;
begin
  vSql := EmptyStr;

  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Filtered := False;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Filter := 'PEV_SEL_IMPRESSAO = ''S''';
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Filtered := True;

  if (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.RecordCount > 0) then
  begin
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.First;
    vSql := 'and (';
    while not(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Eof) do
    begin
      vSql := vSql + '(tb_pedido_venda.pev_id = ' + QuotedStr(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SELPEV_ID.AsString) + ')';

      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Next;

      if not(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelPedidoVendaImprimirMod2.PreencherFiltros;
begin
  vRegiao := 0;
  vCidade := 0;
  vVendedor := 0;
  vDataInicial := 0;
  vDataFinal := 0;
  vFiltro := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'G';
    3 : vStatus := 'F';
    4 : vStatus := 'C';
  end;

  if (edtDataInicial.Date > 0) then
    vDataInicial := edtDataInicial.Date;

  if (edtDataFinal.Date > 0) then
    vDataFinal   := edtDataFinal.Date;
end;

procedure TfrmRelPedidoVendaImprimirMod2.PreparaEtiqueta;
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
        DMPedidoVenda.fdqryEtiquetasETQ_CLIENTE.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryEtiquetasETQ_CIDADE.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                              ' - ' +
                                                              DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
        DMPedidoVenda.fdqryEtiquetasETQ_PRODUTO.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

        DMPedidoVenda.fdqryEtiquetasETQ_VOLUME.AsString := FormatFloat('000', i) +
                                                           '/' +
                                                           FormatFloat('000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsFloat);

        DMPedidoVenda.fdqryEtiquetasETQ_GRADE.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasGRA_DESCRICAO.AsString;
        DMPedidoVenda.fdqryEtiquetasETQ_PEDIDO.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsString;
        DMPedidoVenda.fdqryEtiquetasETQ_CARGA.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsString;

      DMPedidoVenda.fdmEtiquetas.Post;
    end;

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;

  DMPedidoVenda.fdmEtiquetas.Refresh;
end;

procedure TfrmRelPedidoVendaImprimirMod2.PreparaEtiqueta2;
var
  vQtdeEtiqueta, i, vQtdeVolumes, vContador: Integer;
  vPedido, vProduto: string;
begin
  vQtdeEtiqueta := 0;
  i := 0;
  vQtdeVolumes := 0;
  vContador := 0;
  vProduto := EmptyStr;

  DMPedidoVenda.fdmEtiquetas.Close;
  DMPedidoVenda.fdmEtiquetas.Open;
  DMPedidoVenda.fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Last;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;

  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin
    vQtdeVolumes := vQtdeVolumes + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVG_QUANTIDADE.AsInteger;

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;

  vProduto := EmptyStr;

  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin

      vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVG_QUANTIDADE.AsInteger;

      //tdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVG_QUANTIDADE.AsInteger;

      if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger > 0) then
        vPedido := 'Nota Fiscal: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger)
      else
        vPedido := 'Pedido: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger);

      //for i := 1 to vQtdeEtiqueta do
      For i := 1 to vQtdeEtiqueta do
      begin
        vContador := vContador + 1;

        DMPedidoVenda.fdmEtiquetas.Insert;
          DMPedidoVenda.fdqryEtiquetasETQ_CLIENTE.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString;
          DMPedidoVenda.fdqryEtiquetasETQ_CIDADE.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                                ' - ' +
                                                                DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
          DMPedidoVenda.fdqryEtiquetasETQ_PRODUTO.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

          DMPedidoVenda.fdqryEtiquetasETQ_VOLUME.AsString := FormatFloat('000', vContador) +
                                                             '/' +
                                                             FormatFloat('000', vQtdeVolumes);

          DMPedidoVenda.fdqryEtiquetasETQ_GRADE.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasGRA_DESCRICAO.AsString;
          DMPedidoVenda.fdqryEtiquetasETQ_PEDIDO.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsString;
          DMPedidoVenda.fdqryEtiquetasETQ_CARGA.AsString := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE.AsString;

        DMPedidoVenda.fdmEtiquetas.Post;
      end;

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;

  DMPedidoVenda.fdmEtiquetas.Refresh;
end;

procedure TfrmRelPedidoVendaImprimirMod2.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
  vLinha := 0;
end;


end.
