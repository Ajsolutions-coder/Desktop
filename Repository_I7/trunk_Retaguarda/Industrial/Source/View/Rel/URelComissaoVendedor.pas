unit URelComissaoVendedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, System.DateUtils, JvBaseEdits, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelComissaoVendedor = class(TFrmRelPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    grpPeriodo: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    gpbOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure cbbOrdemChange(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure CarregarDadosVendedor();
    procedure PreencherFiltros;
    procedure HabilitaDesabilitaVendedor;

  public
    { Public declarations }
  end;

var
  frmRelComissaoVendedor: TfrmRelComissaoVendedor;
  vTitulo, vOrdem, vTipo, vVendedor, vCarga: string;
  vLinha, i: Integer;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UDMVendedor, UClassVendedor;

procedure TfrmRelComissaoVendedor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      UClassVendedor.AbrirQueryRelComissaoSinteticoRdPrint(vOrdem, vVendedor, vCarga, vDataInicial, vDataFinal);
      if (DMVendedor.fdqryRelComissaoSintetico.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassVendedor.FecharQueryRelComissaoSinteticoRdPrint;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoVendedor.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelComissaoVendedor.cbbOrdemChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaVendedor;
end;

procedure TfrmRelComissaoVendedor.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoVendedor.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelComissaoVendedor.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  edtDataFinal.Date := EndOfTheMonth(edtDataInicial.Date);
end;

procedure TfrmRelComissaoVendedor.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipoRelatorio.SetFocus;
  HabilitaDesabilitaVendedor;
end;

procedure TfrmRelComissaoVendedor.HabilitaDesabilitaVendedor;
begin
  if (cbbTipoRelatorio.ItemIndex = 0) then
  begin
    edtCodigoVendedor.Enabled := False;
    edtCodigoVendedor.Text := '';
    edtNomeVendedor.Text := ''
  end
  else
    edtCodigoVendedor.Enabled := True;
end;

procedure TfrmRelComissaoVendedor.ImprimirRelatorio;
var
  vTotalVendido, vTotalComissao, vVendedorTotal, vVendedorComissao, vTotalDevolucao, vDevolucao, vComissaoFinal: Currency;
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      //RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
begin
//  i              := 0;
//  vTotalVendido  := 0;
//  vTotalComissao := 0;
//  vDevolucao     := 0;
//  vComissaoFinal := 0;
//  vTotalDevolucao := 0;
//  RDprint.Abrir;
//  if (DMVendedor.fdqryRelComissaoSintetico.RecordCount > 0) then
//  begin
//    DMVendedor.fdqryRelComissaoSintetico.First; //Posiciona no primeiro registro da tabela filtrada
//    while not(DMVendedor.fdqryRelComissaoSintetico.Eof) do
//    begin
//      i := i + 1;
//      //SINTETICO
//      if (cbbTipoRelatorio.ItemIndex = 0) then
//      begin
//        RDprint.ImpVal(vLinha, 2, '000', i, [comp12]);
//        RDprint.ImpF(vLinha, 6, Copy(DMVendedor.fdqryRelComissaoSinteticoVDR_FANTASIA_APELIDO.AsString, 01, 23), [comp12]);
//        RDprint.ImpVal(vLinha, 30, '###,##0', DMVendedor.fdqryRelComissaoSinteticoNR_PEDIDOS.AsInteger, [comp12]);
//        RDprint.ImpVal(vLinha, 38, '###,##0', DMVendedor.fdqryRelComissaoSinteticoNR_CLIENTES.AsInteger, [comp12]);
//        RDprint.ImpVal(vLinha, 46, '###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 57, '##0.00', ((DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency), [comp12]);
//        RDprint.ImpVal(vLinha, 66, '##,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 76, '##,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 87, '##,##0.00', (DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency), [comp12]);
//        IncrementaLinha; //Incrementa linha
//      end
//      else
//      begin
//        //Filtro os dados Analiticos
//        UClassVendedor.AbrirQueryRelComissaoAnaliticoRdPrint(DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsString, vDataInicial, vDataFinal);
//        UClassVendedor.AbrirQueryRelComissaoDevolucaoRdPrint(DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsString, vDataInicial, vDataFinal);
//        //Cabecalho da quebra por vendedor
//        RDprint.ImpF(vLinha, 02, 'NOME VENDEDOR:', [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 17, '000', DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsInteger, [comp12, negrito]);
//        RDprint.ImpF(vLinha, 21, '-', [comp12, negrito]);
//        RDprint.ImpF(vLinha, 23, DMVendedor.fdqryRelComissaoSinteticoVDR_FANTASIA_APELIDO.AsString, [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        if (DMVendedor.fdqryRelComissaoAnalitico.RecordCount > 0) then
//        begin
//          RDprint.ImpF(vLinha, 02, 'PEDIDOS VENDA', [comp12, negrito]);
//          IncrementaLinha;
//          DMVendedor.fdqryRelComissaoAnalitico.First; //Posiciona no primeiro registro da tabela filtrada
//          while not(DMVendedor.fdqryRelComissaoAnalitico.Eof) do
//          begin
//
//            RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoAnaliticoPEV_ID.AsInteger, [comp12]);
//            RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoAnaliticoPEV_DT_FATURAMENTO.AsDateTime), [comp12]);
//            RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoAnaliticoPEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoAnaliticoCLI_RSOCIAL_NOME.AsString, 1, 44), [comp12]);
//            RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL.AsCurrency, [comp12]);
//            RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL.AsCurrency), [comp12]);
//            RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO.AsCurrency, [comp12]);
//            IncrementaLinha;
//
//            DMVendedor.fdqryRelComissaoAnalitico.Next; //Proximo registro
//          end;
//        end;
//        if (DMVendedor.fdqryRelComissaoDevolucao.RecordCount > 0) then
//          RDprint.ImpF(vLinha, 43, 'TOTAL VENDA ->', [comp12, negrito])
//        else
//        begin
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, 43, 'TOTAL VENDEDOR ->', [comp12, negrito]);
//        end;
//        RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency, [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency), [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency, [comp12, negrito]);
//        IncrementaLinha;
//
//        // DEVOLUCOES
//        vTotalDevolucao := 0;
//        if (DMVendedor.fdqryRelComissaoDevolucao.RecordCount > 0) then
//        begin
//          RDprint.ImpF(vLinha, 02, 'DEVOLUCOES', [comp12, negrito]);
//        IncrementaLinha;
//          DMVendedor.fdqryRelComissaoDevolucao.First; //Posiciona no primeiro registro da tabela filtrada
//          while not(DMVendedor.fdqryRelComissaoDevolucao.Eof) do
//          begin
//
//            RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoDevolucaoDEV_PEDIDO.AsInteger, [comp12]);
//            RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoDevolucaoDEV_DT_EMISSAO.AsDateTime), [comp12]);
//            RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoDevolucaoDEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoDevolucaoCLI_RSOCIAL_NOME.AsString, 1, 44), [comp12]);
//            RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVendedor.fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency, [comp12]);
//            RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoDevolucaoDEV_VALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency), [comp12]);
//            RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoDevolucaoDEV_VALOR_COMISSAO.AsCurrency, [comp12]);
//            IncrementaLinha;
//
//            vTotalDevolucao := vTotalDevolucao + DMVendedor.fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency;
//            DMVendedor.fdqryRelComissaoDevolucao.Next; //Proximo registro
//          end;
//          RDprint.ImpF(vLinha, 43, 'TOTAL DEVOLUCAO ->', [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 62, '##,###,##0.00', vTotalDevolucao, [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency * 100) / vTotalDevolucao), [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency, [comp12, negrito]);
//          IncrementaLinha;
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, 43, 'TOTAL VENDEDOR ->', [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 62, '##,###,##0.00', (DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency - vTotalDevolucao), [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 78, '##0.00', (((DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency) * 100) / (DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency - vTotalDevolucao)), [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 85, '#,###,##0.00', (DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency), [comp12, negrito]);
//          IncrementaLinha;
//        end;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//      end;
//
//      vTotalVendido  := vTotalVendido + DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency - vTotalDevolucao;
//      vTotalComissao := vTotalComissao + DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency;
//      vDevolucao     := vDevolucao + DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency;
//      vComissaoFinal := vComissaoFinal + (DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV.AsCurrency);
//      DMVendedor.fdqryRelComissaoSintetico.Next; //Proximo registro
//    end;
//  end;
//  //SINTETICO
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    RDprint.ImpF(vLinha, 02, 'TOTAL GERAL ->', [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 43, '##,###,##0.00', vTotalVendido, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 57, '##0.00', ((vTotalComissao * 100) / vTotalVendido), [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 66, '###,##0.00', vTotalComissao, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 76, '##,##0.00', vDevolucao, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 87, '##,##0.00', vComissaoFinal, [comp12, negrito]);
//
//    IncrementaLinha;
//  end
//  else
//  begin
//    RDprint.ImpF(vLinha, 46, 'TOTAL GERAL ->', [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 62, '##,###,##0.00', vTotalVendido, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 78, '##0.00', (((vTotalComissao - vDevolucao) * 100) / vTotalVendido), [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 85, '#,###,##0.00', (vTotalComissao - vDevolucao), [comp12, negrito]);
//    IncrementaLinha;
//  end;
//  RDprint.Fechar;
end;

procedure TfrmRelComissaoVendedor.PreencherFiltros;
begin
  vTipo          := EmptyStr;
  vOrdem         := EmptyStr;
  vVendedor      := EmptyStr;
  vCarga         := EmptyStr;
  vTitulo        := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := ('PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text);

  case (cbbTipoRelatorio.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case (cbbOrdem.ItemIndex) of
    0 : vOrdem := 'VALOR COMISSAO';
    1 : vOrdem := 'TOTAL VENDA';
    2 : vOrdem := 'NR CLIENTES';
    3 : vOrdem := 'NR PEDIDOS';
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    vTitulo := vTitulo + ' \ VENDEDOR: ' + edtNomeVendedor.Text;
  end;
end;

procedure TfrmRelComissaoVendedor.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//RELATORIO SINTETICO
{
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
 ORD VENDEDOR                 NR PED. NR CLI. VLR.VENDA COMIS(%) VLR COMIS  VLR DEV. TOTAL COMIS
------------------------------------------------------------------------------------------------
 XXX XXXXXXXXXX              100.100 100.100 999.999,99 999,99   99.999,99 99.999,99  999.999,99
------------------------------------------------------------------------------------------------
                                          99.999.999,99 999,99  999.999,99 99.999,99  999.999,99
}
//RELATORIO ANALITICO
{
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
 PEDIDO FATURADO CLIENTE - RAZAO SOCIAL                         VLR PEDIDO COMISSAO VLR COMISSAO
------------------------------------------------------------------------------------------------
 NOME VENDEDOR: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     NR PEDIDOS: 000.000 NR CLIENTES: 000.000
------------------------------------------------------------------------------------------------
Pedidos Venda
 XXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99.999.999,99  9.999.999,99
                                                  TOTAL VENDA    ->  99.999.999,99  9.999.999,99
Devoluções
 XXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99.999.999,99  9.999.999,99
                                                 TOTAL DEVOLUCAO ->  99.999.999,99  9.999.999,99
                                                 TOTAL VENDEDOR  ->  99.999.999,99  9.999.999,99
------------------------------------------------------------------------------------------------
                                                     TOTAL GERAL ->  99.999.999,99  9.999.999,99
}
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp12,  negrito]);
//  RDprint.ImpF(04, 02, ('RELATORIO COMISSAO DE VENDEDOR ' + cbbTipoRelatorio.Text), [comp12,  negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//    RDprint.ImpF(06, 02, 'ORD VENDEDOR                 NR PED. NR CLI. VLR.VENDA COMIS(%) VLR COMIS  VLR DEV. TOTAL COMIS', [comp12, negrito])
//  else
//    RDprint.ImpF(06, 02, 'PEDIDO FATURADO CLIENTE - RAZAO SOCIAL                         VLR TOTAL  COMISSAO VLR COMISSAO', [comp12, negrito]);
//
//  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

end.
