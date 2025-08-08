unit URelFrotaVeiculo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, JvToolEdit, Vcl.Mask,
  JvExMask, JvExStdCtrls, JvCombobox, System.DateUtils, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TFrmRelVeiculo = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpPeriodo: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpVeiculo: TGroupBox;
    edtCodigoVeiculo: TJvComboEdit;
    edtDescricaoVeiculo: TcxTextEdit;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVeiculoExit(Sender: TObject);
    procedure edtCodigoVeiculoButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure CarregarDadosVeiculo();
    procedure PreencherFiltros;
  public
    { Public declarations }
  end;

var
  FrmRelVeiculo: TFrmRelVeiculo;
  vTitulo, vTipo, vVeiculo: string;
  vLinha: Integer;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassVeiculo, UDMVeiculo, UntPesquisar;

procedure TFrmRelVeiculo.btnConfirmarClick(Sender: TObject);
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
      UClassVeiculo.AbrirQueryRelFrotaVeiculosSintetico(vVeiculo, vDataInicial, vDataFinal);
      if (DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassVeiculo.FecharQueryRelFrotaVeiculosSintetico;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVeiculo.CarregarDadosVeiculo;
var
  vVeiculo : TVeiculo;
begin
  edtDescricaoVeiculo.Clear;
  if not(edtCodigoVeiculo.Text <> EmptyStr) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(StrToInt(edtCodigoVeiculo.Text));
  edtDescricaoVeiculo.Text := vVeiculo.VeiDescricao;
  if (vVeiculo.VeiId = 0) then
  begin
    edtCodigoVeiculo.Clear;
    edtCodigoVeiculo.SetFocus;
    raise Exception.Create('Veículo informado não existe.');
  end;
end;

procedure TFrmRelVeiculo.edtCodigoVeiculoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVeiculo.Text := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsString;
        CarregarDadosVeiculo;
      end;
      edtCodigoVeiculo.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVeiculo.edtCodigoVeiculoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVeiculo.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
end;

procedure TFrmRelVeiculo.ImprimirRelatorio;
//var
//  vKmRodado, vQtdeManutencao, vValorManutencao, vQtdeCarga, vValorCarga, vQtdeRegistros: Currency;
//procedure IncrementaLinha();
//begin
//  if (vLinha = 65) then
//    RDprint.Novapagina
//  else
//    vLinha := vLinha + 1;
//end;
begin
//  vKmRodado         := 0;
//  vQtdeManutencao   := 0;
//  vValorManutencao  := 0;
//  vQtdeCarga        := 0;
//  vValorCarga       := 0;
//  vQtdeRegistros    := 0;
//
//  RDprint.Abrir;
//
//  if (DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.RecordCount > 0) then
//  begin
//    DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.First; //Posiciona no primeiro registro da tabela filtrada
//    while not(DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Eof) do
//    begin
//      //SINTETICO
//      if (cbbTipoRelatorio.ItemIndex = 0) then
//      begin
//        RDprint.ImpVal(vLinha, 02, '000000', DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoVEI_ID.AsInteger, [comp12]);
//        RDprint.ImpF(vLinha, 09, Copy(DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoVEI_DESCRICAO.AsString, 01, 28), [comp20]);
//        RDprint.ImpF(vLinha, 34, DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoVEI_PLACA.AsString, [comp12]);
//        RDprint.ImpVal(vLinha, 44, '##,##0.00', DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoKM_GASTO.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 56, '###,##0', DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoQTDE_MANUTENCAO.AsInteger, [comp12]);
//        RDprint.ImpVal(vLinha, 65, '###,##0.00', DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoVALOR_MANUTENCAO.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 77, '###,##0', DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoQTDE_CARGA.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 87, '###,##0.00', DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoVALOR_CARGA.AsCurrency, [comp12]);
//        IncrementaLinha; //Incrementa linha
//      end
//      else
//      begin
////        //Filtro os dados Analiticos
////        UClassVendedor.AbrirQueryRelComissaoAnaliticoRdPrint(DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsString, vDataInicial, vDataFinal);
////        //Cabecalho da quebra por vendedor
////        RDprint.ImpF(vLinha, 02, 'NOME VENDEDOR:', [comp12, negrito]);
////        RDprint.ImpVal(vLinha, 17, '000', DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsInteger, [comp12, negrito]);
////        RDprint.ImpF(vLinha, 21, '-', [comp12, negrito]);
////        RDprint.ImpF(vLinha, 23, DMVendedor.fdqryRelComissaoSinteticoVDR_FANTASIA_APELIDO.AsString, [comp12, negrito]);
////        IncrementaLinha;
////        RDprint.LinhaH(vLinha, 01, 96, 0, false);
////        IncrementaLinha;
////
////        if (DMVendedor.fdqryRelComissaoAnalitico.RecordCount > 0) then
////        begin
////          DMVendedor.fdqryRelComissaoAnalitico.First; //Posiciona no primeiro registro da tabela filtrada
////          while not(DMVendedor.fdqryRelComissaoAnalitico.Eof) do
////          begin
////
////            RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoAnaliticoPEV_ID.AsInteger, [comp12]);
////            RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoAnaliticoPEV_DT_FATURAMENTO.AsDateTime), [comp12]);
////            RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoAnaliticoPEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoAnaliticoCLI_RSOCIAL_NOME.AsString, 1, 44), [comp12]);
////            RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL.AsCurrency, [comp12]);
////            RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL.AsCurrency), [comp12]);
////            RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO.AsCurrency, [comp12]);
////            IncrementaLinha;
////
////            DMVendedor.fdqryRelComissaoAnalitico.Next; //Proximo registro
////          end;
////        end;
//      end;
////      if (cbbTipoRelatorio.ItemIndex = 1) then
////      begin
////        RDprint.LinhaH(vLinha, 01, 96, 0, false);
////        IncrementaLinha;
////        RDprint.ImpF(vLinha, 01, 'TOTAL REGISTROS:', [comp12, negrito]);
////        RDprint.ImpF(vLinha, 43, 'TOTAL VENDEDOR ->', [comp12, negrito]);
////        RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVeiculo.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency, [comp12, negrito]);
////        RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency, [comp12, negrito]);
////        IncrementaLinha;
////        RDprint.LinhaH(vLinha, 01, 96, 0, false);
////        IncrementaLinha;
////      end;
//      vQtdeRegistros   := vQtdeRegistros + 1;
//      vQtdeManutencao  := vQtdeManutencao + DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoQTDE_MANUTENCAO.AsCurrency;
//      vValorManutencao := vValorManutencao + DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoVALOR_MANUTENCAO.AsCurrency;
//      vQtdeCarga       := vQtdeCarga + DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoQTDE_CARGA.AsCurrency;
//      vValorCarga      := vValorCarga + DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoVALOR_CARGA.AsCurrency;
//      vKmRodado        := vKmRodado + DMVeiculo.fdqryRel_Frota_Veiculo_SinteticoKM_GASTO.AsCurrency;
//      DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Next; //Proximo registro
//    end;
//  end;
//  //SINTETICO
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    RDprint.ImpF(vLinha, 01, 'TOTAL REGISTROS:           TOTAL GERAL:', [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 18, '###,##0', vQtdeRegistros, [comp12]);
//    RDprint.ImpVal(vLinha, 41, '#,###,##0.00', vKmRodado, [comp12]);
//    RDprint.ImpVal(vLinha, 56, '###,##0', vQtdeManutencao, [comp12]);
//    RDprint.ImpVal(vLinha, 65, '###,##0.00', vValorManutencao, [comp12]);
//    RDprint.ImpVal(vLinha, 77, '###,##0', vQtdeCarga, [comp12]);
//    RDprint.ImpVal(vLinha, 85, '#,###,##0.00', vValorCarga, [comp12]);
//    IncrementaLinha;
//  end
//  else
//  begin
//    RDprint.ImpF(vLinha, 46, 'TOTAL GERAL ->', [comp12, negrito]);
////    RDprint.ImpVal(vLinha, 62, '##,###,##0.00', vTotalVendido, [comp12, negrito]);:
//    IncrementaLinha;
//  end;
//  RDprint.Fechar;
end;

procedure TFrmRelVeiculo.PreencherFiltros;
begin
  vTipo          := EmptyStr;
  vVeiculo       := EmptyStr;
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

  if (edtCodigoVeiculo.Text <> EmptyStr) then
  begin
    vVeiculo := edtCodigoVeiculo.Text;
    vTitulo := vTitulo + ' \ VEICULO: ' + edtDescricaoVeiculo.Text;
  end;

end;

procedure TFrmRelVeiculo.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
//         10        20        30        40        50        60        70        80        90
//1234568790123456879012345687901234568790123456879012345687901234568790123456879012345687901234568790
//-----------------------------------------------------------------------------------------------
//                               RAZAO SOCIAL DA EMPRESA
// RELATORIO DE FROTA DE VEICULOS XXXXXXXXXXXXXXXXXXXXXXXX          EMISSAO: 01/01/9999   PAG: 999
// XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//------------------------------------------------------------------------------------------------
// CODIGO DESCRICAO                PLACA     KM RODADO QTD MANUT. VLR MANUT. QTD CARGA  VLR CARGA
//------------------------------------------------------------------------------------------------
// XXXXXX XXXXXXXXXXXXXXXXXXXXXXXX xxx-xxxx  99.999,99   999.999  999.999,99   999.999  999.999,99
//------------------------------------------------------------------------------------------------
//TOTAL REGISTRO(S): 999999  TOTAL GERAL: 9.999.999,99   999.999  999.999,99  999.999 9.999.999,99

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
//  RDprint.ImpF(03, 02, ('RELATORIO DE FROTA DE VEICULOS - ' + cbbTipoRelatorio.Text), [comp12,  negrito]);
//  RDprint.ImpF(03, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 02, vTitulo, [comp12,  negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//    RDprint.ImpF(06, 02, 'CODIGO DESCRICAO                PLACA     KM RODADO QTD MANUT. VLR MANUT. QTD CARGA  VLR CARGA', [comp12, negrito])
//  else
//    RDprint.ImpF(06, 02, 'PEDIDO FATURADO RAZAO SOCIAL                                   VLR PEDIDO COMISSAO VLR COMISSAO', [comp12, negrito]);
//
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;

end;

end.
