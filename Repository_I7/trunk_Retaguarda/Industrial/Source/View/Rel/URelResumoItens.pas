unit URelResumoItens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox, cxCurrencyEdit,
  cxDBEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, JvToolEdit,
  Vcl.Mask, JvExMask, Vcl.Menus, System.StrUtils, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, JvExStdCtrls, JvCombobox, UDMBase, cxImageComboBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

type
  TFrmRelResumoItens = class(TFrmRelPadrao)
    pnlDadosPrincipais: TPanel;
    GroupBox1: TGroupBox;
    pnl1: TPanel;
    grpPerido: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpVendedor: TGroupBox;
    edtVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpRegiao: TGroupBox;
    edtRegiao: TJvComboEdit;
    edtNomeRegiao: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    btnFiltrar: TBitBtn;
    grpProdutos: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbtblvwItensPEV_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_ID: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensNOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensREG_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensCID_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensEST_SIGLA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbtblvwItensVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VOLUME: TcxGridDBColumn;
    cxgrdbtblvwItensPRODUTO_NEGATIVO: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pmPedidos: TPopupMenu;
    SelecionarTodos1: TMenuItem;
    DesmarcarTodos1: TMenuItem;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    cxgrdbtblvwItensPEV_STATUS: TcxGridDBColumn;
    btnSemGrade: TBitBtn;
    cxgrdbclmnItensPEV_CARGA: TcxGridDBColumn;
    procedure SelecionarTodos1Click(Sender: TObject);
    procedure DesmarcarTodos1Click(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure ImprimirRelatorio();
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure edtRegiaoExit(Sender: TObject);
    procedure edtVendedorExit(Sender: TObject);
    procedure edtVendedorButtonClick(Sender: TObject);
    procedure edtRegiaoButtonClick(Sender: TObject);
    procedure edtVendedorChange(Sender: TObject);
    procedure edtRegiaoChange(Sender: TObject);
    procedure cbbCidadePropertiesChange(Sender: TObject);
    procedure edtDataInicialChange(Sender: TObject);
    procedure edtDataFinalChange(Sender: TObject);
    procedure btnSemGradeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosRegiao();
    procedure CarregarDadosVendedor();
    var
      vRegiao, vCidade, vVendedor, vLinha: Integer;
      vFiltro, vStatus: string;
      vDataInicial, vDataFinal: TDate;
  public
    { Public declarations }
  end;

var
  FrmRelResumoItens: TFrmRelResumoItens;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UDMCidade, UClassPedidoVenda, UClassGlobal, UClassRegiao,
  UClassVendedor, UntPesquisar, UDMVendedor, UDMRegiao;

{ TFrmRelSeparacaoPedidoVenda }

procedure TFrmRelResumoItens.btnSemGradeClick(Sender: TObject);
begin
  inherited;
  try
    // gravar pedidos selecionados para imprimir
    if (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.State in [dsEdit]) then
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Post;

    UClassPedidoVenda.ImprimirResumoSemGrade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoItens.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // gravar pedidos selecionados para imprimir
    if (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.State in [dsEdit]) then
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Post;

      // Imprimir
//      ImprimirRelatorio; RDPRINT
    UClassPedidoVenda.ImprimirResumoItensPedidos();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoItens.btnFiltrarClick(Sender: TObject);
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

procedure TFrmRelResumoItens.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  if not(edtRegiao.Text <> EmptyStr) Then
  begin
    edtNomeRegiao.Clear;
    Exit;
  end;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(edtRegiao.Text));
  try
    edtRegiao.Text := IntToStr(vRegiao.RegId);
    edtNomeRegiao.Text     := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TFrmRelResumoItens.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtVendedor.Text));
  try
    edtVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmRelResumoItens.cbbCidadePropertiesChange(
  Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
  UClassPedidoVenda.FecharQueryRelSeparacaoPedidoSel;
end;

procedure TFrmRelResumoItens.DesmarcarTodos1Click(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoItens.edtDataFinalChange(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
  UClassPedidoVenda.FecharQueryRelSeparacaoPedidoSel;
end;

procedure TFrmRelResumoItens.edtDataInicialChange(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
  UClassPedidoVenda.FecharQueryRelSeparacaoPedidoSel;
end;

procedure TFrmRelResumoItens.edtRegiaoButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, DMRegiao.fdqryPESQUISA_REGIAO, 740, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Região';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtRegiao.Text := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsString;
        CarregarDadosRegiao;
        edtRegiao.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMRegiao.fdqryPESQUISA_REGIAO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoItens.edtRegiaoChange(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
  UClassPedidoVenda.FecharQueryRelSeparacaoPedidoSel;
end;

procedure TFrmRelResumoItens.edtRegiaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoItens.edtVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      edtVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoItens.edtVendedorChange(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
  UClassPedidoVenda.FecharQueryRelSeparacaoPedidoSel;
end;

procedure TFrmRelResumoItens.edtVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoItens.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('N');
  UClassPedidoVenda.FecharQueryRelSeparacaoPedidoSel;
  DMCidade.fdqryLISTA_CIDADE.Close;
end;

procedure TFrmRelResumoItens.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) then
    btnSemGrade.Click;
end;

procedure TFrmRelResumoItens.FormShow(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE ORGANIZANDO PEDIDOS...', 000);
    UClassPedidoVenda.PrepararRelatorioItens;
  finally
    FreeAndNil(vHint);
  end;
  btnConfirmar.Enabled := False;
  DMCidade.fdqryLISTA_CIDADE.Open();
  edtRegiao.SetFocus;
end;

procedure TFrmRelResumoItens.ImprimirRelatorio;
var
  vQtdeProdutos, vVolume: Integer;
  vPesoBruto, vPesoLiquido, vMetragem: Currency;
  procedure IncrementaLinha();
  begin
//    if (vLinha = 62) then
//    begin
////      RDprint.Imp(vLinha, 1, ' ');
////      RDprint.Imp(vLinha, 95, ' ');
////      RDprint.Imp(vLinha + 1, 1, ' ');
////      RDprint.Imp(vLinha + 1, 95, ' ');
////      RDprint.Imp(vLinha + 2, 1, ' ');
//      RDprint.Imp(vLinha + 2, 83, 'CONTINUA -> ');
////      RDprint.Imp(vLinha + 2, 95, ' ');
//      RDprint.LinhaH(vLinha + 3, 01, 96, 0, false); //Imprime linha separando
//      RDprint.Novapagina;
//    end
//    else
//      vLinha := vLinha + 1;
  end;
begin
//  vQtdeProdutos := 0;
//  vVolume := 0;
//  vPesoBruto := 0;
//  vPesoLiquido := 0;
//  vMetragem := 0;
////  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
//  try
//    RDprint.Abrir;
//
//    while not (DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIR.Eof) do
//    begin
//      with RDprint do
//      begin
//        ImpVal(vLinha, 02, '##,###.###', DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRQUANTIDADE.AsCurrency, []);
//        Impf(vLinha, 14, '________', []);
//        Impf(vLinha, 24, copy(DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRPEVI_UN_VENDA.AsString, 1, 3), []);
//        Impf(vLinha, 29, copy(DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRPEVI_DESCRICAO.AsString, 1, 60), [comp20]);
//        ImpVal(vLinha, 68, '00000000', DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRPEVI_PRODUTO.AsInteger, []);
//        Impf(vLinha, 78, copy(DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRPGRU_DESCRICAO.AsString, 1, 30), [comp20]);
//        IncrementaLinha();
//      end;
//      vQtdeProdutos := vQtdeProdutos + 1;
//      vVolume       := (vVolume + DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRQUANTIDADE.AsInteger);
//      vPesoBruto    := (vPesoBruto + DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRPESO_BRUTO.AsInteger);
//      vPesoLiquido  := (vPesoLiquido + DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRPESO_LIQUIDO.AsInteger);
//      vMetragem     := (vMetragem + DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIRMETRAGEM.AsInteger);
//
//      DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIR.Next;
//    end;
//
//    RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//    IncrementaLinha();
//    RDprint.Imp(vLinha, 03, 'QTDE PRODUTOS          VOLUMES         MT.CUBICOS         PESO BRUTO         PESO LIQUIDO    ');
//    IncrementaLinha;
//    RDprint.ImpVal(vLinha, 04, '###,###,##0', vQtdeProdutos, []);
//    RDprint.ImpVal(vLinha, 22, '###,###,##0', vVolume, []);
//    RDprint.ImpVal(vLinha, 42, '###,##0.00', vMetragem, []);
//    RDprint.ImpVal(vLinha, 61, '###,##0.00', vPesoBruto, []);
//    RDprint.ImpVal(vLinha, 82, '###,##0.00', vPesoLiquido, []);
//    IncrementaLinha();
//    RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//    IncrementaLinha();
//
//    IncrementaLinha();
//    IncrementaLinha();
//    RDprint.Impf(vLinha, 2, ' ASS CONFERENTE :____________________________________________________ ', [negrito]);
//    IncrementaLinha();
//  finally
//    RDprint.Fechar;
//  end;
end;

procedure TFrmRelResumoItens.PreencherFiltros;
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

  if (edtRegiao.Text <> EmptyStr) then
  begin
    vRegiao := StrToIntDef(edtRegiao.Text, 0);
    vFiltro := vFiltro + 'REGIAO: ' + edtRegiao.Text + ' - ' + edtNomeRegiao.Text;
  end;

  if (edtVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToIntDef(edtVendedor.Text, 0);
    vFiltro := vFiltro + IfThen(vFiltro <> EmptyStr, ' // ', EmptyStr) +  'VENDEDOR: ' + edtVendedor.Text + ' - ' + edtNomeVendedor.Text;
  end;

  if (cbbCidade.Text <> EmptyStr) then
  begin
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
    vFiltro := vFiltro + IfThen(vFiltro <> EmptyStr, ' // ', EmptyStr) + 'CIDADE: ' + cbbCidade.Text;
  end;

  if (edtDataInicial.Date > 0) then
    vDataInicial := edtDataInicial.Date;
  if (edtDataFinal.Date > 0) then
    vDataFinal   := edtDataFinal.Date;
end;

procedure TFrmRelResumoItens.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;

{ Romaneio de carregamento
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
|---------------------------------------------------------------------------------------------|
|                                   MINAS RIO AUTO SERVICO                                    |
|	ROMANEIO DE SEPARACAO DE PEDIDOS   Fone - (32) 35413217                    99/99/9999 99:99 |
|---------------------------------------------------------------------------------------------|
| REGIAO: XXXXXXXXXX // VENDEDOR: XXXXXXXXXXX // CIDADE: XXXXXXXX                     PAG: 01 |
| PERIODO: DD/MM/YYYY À DD/MM/YYYY                                                            |
|---------------------------------------------------------------------------------------------|
| QUANT      QT CONF   UN   DESCRICAO MERCADORIA                     CODIGO  GRUPO            |
|---------------------------------------------------------------------------------------------|
|10.565,555  ________  CX   DESCRICAO MERCADORIA                   00000001  DESCRICAO MARCA  |
|       100            UN   DESCRICAO MERCADORIA                   00000001  DESCRICAO MARCA  |
|       100            CJT  DESCRICAO MERCADORIA                   00000001  DESCRICAO MARCA  |
|       100                 DESCRICAO MERCADORIA                   00000001  DESCRICAO MARCA  |
|                                                                                             |
|                                                                                CONTINUA ->  |
|---------------------------------------------------------------------------------------------|
| QTDE PRODUTOS            MT.CUBICOS             PESO BRUTO             PESO LIQUIDO         |
|  999.999.999            999.999.999             999.999,99               999.999,99         |
|---------------------------------------------------------------------------------------------|
}
//  RDprint.Impf(1, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
//  RDprint.Impf(02, 38, 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
//  RDprint.Imp(3, 02, 'ROMANEIO DE SEPARACAO DE PEDIDOS');
//  RDprint.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
//  RDprint.LinhaH(4, 01, 96, 0, false); //Imprime linha separando
//  RDprint.Imp(5, 2, ifthen(vFiltro = EmptyStr, 'SEM FILTRO', vFiltro ) );
//  RDprint.Imp(5, 87, 'PAG: ' + FormatFloat('00', Pagina)); // aqui é método de contagem de páginas
//  if (vDataFinal > 0) then
//  begin
//    RDprint.Imp(6, 2, 'PERIODO: ' + FormatDateTime('dd/mm/yyyy', vDataInicial) + ' A ' + FormatDateTime('dd/mm/yyyy', vDataFinal));
//    RDprint.LinhaH(7, 01, 96, 0, false); //Imprime linha separando
//    vLinha := 8;
//  end
//  else
//  begin
//     RDprint.LinhaH(6, 01, 96, 0, false); //Imprime linha separando
//    vLinha := 7;
//  end;
//  RDprint.Imp(vLinha, 02, ' QUANT      QT CONF   UN   DESCRICAO MERCADORIA                     CODIGO  GRUPO   ');
//  vLinha := vLinha + 1;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//  vLinha := vLinha + 1;
end;

procedure TFrmRelResumoItens.SelecionarTodos1Click(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoPedidosRelSeparacao('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;


end.
