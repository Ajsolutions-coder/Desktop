unit URelComissaoRecebimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils,
  JvExStdCtrls, JvCombobox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelComissaoRecebimento = class(TFrmRelPadrao)
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    gpbTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure ImprimirRelatorio(vTipo, vTipoRecebimento : String);
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;
  public
    { Public declarations }
  end;

var
  FrmRelComissaoRecebimento: TFrmRelComissaoRecebimento;
  vTitulo, vTipo, vTipoRecebimento: string;
  vLinha, vVendedor: Integer;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassRecebimento, UDMRecebimento, UClassVendedor,
  UntPesquisar, UDMVendedor;

procedure TFrmRelComissaoRecebimento.btnConfirmarClick(Sender: TObject);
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
      if (vTipo = 'A') and (vVendedor = 0) then
      begin
        edtCodigoVendedor.SetFocus;
        raise Exception.Create('Informe o vendedor.');
      end;

      if (vTipoRecebimento = 'E') then
      begin
        //Corrigir comissao
        UClassRecebimento.CorrigirComissaoRelatorio(vVendedor, vDataInicial, vDataFinal);
        //Abrir query
        UClassRecebimento.AbrirQueryRelComissaoSintetico(vVendedor, vDataInicial, vDataFinal);

        if (DMRecebimento.fdqryRelComissaoSintetico.RecordCount > 0) then
          ImprimirRelatorio(vTipo, vTipoRecebimento)
        else
          MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
      end
      else
      if (vTipoRecebimento = 'Q') then
      begin
//        UClassRecebimento.AbrirQueryRelComissaoBaixadosSintetico(vVendedor, vDataInicial, vDataFinal);
//        if (DMRecebimento.fdqryRelComissaoBaixadosSintetico.RecordCount > 0) then
//          ImprimirRelatorio(vTipo, vTipoRecebimento)
//        else
//          MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
      end;
    finally
      UClassRecebimento.FecharQueryRelComissaoSintetico;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelComissaoRecebimento.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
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

procedure TFrmRelComissaoRecebimento.edtCodigoVendedorButtonClick(
  Sender: TObject);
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

procedure TFrmRelComissaoRecebimento.edtCodigoVendedorExit(Sender: TObject);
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

procedure TFrmRelComissaoRecebimento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UclassRecebimento.FecharQueryRelComissaoSintetico;
  UclassRecebimento.FecharQueryRelComissaoAnalitico;
//  UclassRecebimento.FecharQueryRelComissaoBaixadosSintetico;
//  UclassRecebimento.FecharQueryRelComissaoBaixadoAnalitico;
end;

procedure TFrmRelComissaoRecebimento.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipoRelatorio.SetFocus;
end;

procedure TFrmRelComissaoRecebimento.ImprimirRelatorio(vTipo, vTipoRecebimento : String);
var
  vTotalRecebimento, vValorDescontos, vTotalDescontos, vMediaPercentual, vPercentualComissao, vValorComissao, vTotalComissao : Currency;

//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
  vTotalRecebimento := 0;
  vValorDescontos := 0;
  vTotalDescontos := 0;
  vMediaPercentual := 0;
  vPercentualComissao := 0;
  vValorComissao := 0;
  vTotalComissao := 0;

//  RDprint.Abrir;
//
//  if (vTipoRecebimento = 'E') then
//  begin
//    if (DMRecebimento.fdqryRelComissaoSintetico.RecordCount > 0) then
//    begin
//      DMRecebimento.fdqryRelComissaoSintetico.First;
//      while not(DMRecebimento.fdqryRelComissaoSintetico.Eof) do
//      begin
//        //SINTETICO
//        begin
//          RDprint.ImpF(vLinha, 02, Copy(DMRecebimento.fdqryRelComissaoSinteticoVDR_RSOCIAL_NOME.AsString, 01, 36), [comp12]);
//          RDprint.ImpVal(vLinha, 40, '##,###,##0.00', DMRecebimento.fdqryRelComissaoSinteticoVALOR_VENDA.AsCurrency, [comp12]);
//          RDprint.ImpVal(vLinha, 57, '##,###,##0.00', DMRecebimento.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency, [comp12]);
//          IncrementaLinha;
//        end;
//        if (vTipo = 'A') then //Se for Analítico
//        begin
//          //Filtro os dados Analiticos
//          UClassRecebimento.AbrirQueryRelComissaoAnalitico(vVendedor, vDataInicial, vDataFinal);
//          //Cabecalho da quebra por vendedor
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, Round(48 - (Length('RECEBIMENTOS')/2)), 'RECEBIMENTOS', [comp12,  negrito]);
//          IncrementaLinha;
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, 02, 'CÓDIGO DOCUMENTO  DATA EMISSAO DATA VENCIMENTO  VALOR RECEBIMENTO COMISSAO(%)  VALOR COMISSAO ', [comp12, negrito]);
//          IncrementaLinha;
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//
//          if (DMRecebimento.fdqryRelComissaoAnalitico.RecordCount > 0) then
//          begin
//            DMRecebimento.fdqryRelComissaoAnalitico.First;
//            while not(DMRecebimento.fdqryRelComissaoAnalitico.Eof) do
//            begin
//              RDprint.ImpVal(vLinha, 02, '000000', DMRecebimento.fdqryRelComissaoAnaliticoREC_ID.AsInteger, [comp12]);
//              RDprint.ImpF(vLinha, 10, DMRecebimento.fdqryRelComissaoAnaliticoREC_DOCUMENTO.AsString, [comp12]);
//              RDprint.ImpF(vLinha, 22, FormatDateTime('dd/mm/yy', DMRecebimento.fdqryRelComissaoAnaliticoREC_DT_EMISSAO.AsDateTime), [comp12]);
//              RDprint.ImpF(vLinha, 37, FormatDateTime('dd/mm/yy', DMRecebimento.fdqryRelComissaoAnaliticoREC_DT_VENCIMENTO.AsDateTime), [comp12]);
//              RDprint.ImpVal(vLinha, 49, '##,###,##0.00', DMRecebimento.fdqryRelComissaoAnaliticoREC_VALOR.AsCurrency, [comp12]);
//              RDprint.ImpVal(vLinha, 70, '##0.00', DMRecebimento.fdqryRelComissaoAnaliticoREC_PERC_COMISSAO.AsCurrency, [comp12]);
//              RDprint.ImpVal(vLinha, 78, '#,###,##0.00', DMRecebimento.fdqryRelComissaoAnaliticoREC_VALOR_COMISSAO.AsCurrency, [comp12]);
//              IncrementaLinha;
//
//              DMRecebimento.fdqryRelComissaoAnalitico.Next; //Proximo registro
//            end;
//          end;
//        end;
//        DMRecebimento.fdqryRelComissaoSintetico.Next;
//      end;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//  end
//  else
//  if (vTipoRecebimento = 'Q') then
//  begin
////    if (DMRecebimento.fdqryRelComissaoBaixadosSintetico.RecordCount > 0) then
////    begin
////      DMRecebimento.fdqryRelComissaoBaixadosSintetico.First;
////      while not(DMRecebimento.fdqryRelComissaoBaixadosSintetico.Eof) do
////      begin
////        //SINTETICO
////        begin
////          //Calculo o percentual da comissão. (TRANSFERIDO PARA A SP_COMISSAO_RECEBIMENTO)
//////          vPercentualComissao := ((DMRecebimento.fdqryRelComissaoBaixadosSinteticoVALOR_COMISSAO.AsCurrency
//////                                   / DMRecebimento.fdqryRelComissaoBaixadosSinteticoVALOR_RECEBIMENTOS.AsCurrency) * 100);
//////
//////          vValorDescontos := (DMRecebimento.fdqryRelComissaoBaixadosSinteticoVALOR_DESCONTOS.AsCurrency
//////                             * vPercentualComissao) / 100;
//////
//////          vValorComissao := DMRecebimento.fdqryRelComissaoBaixadosSinteticoVALOR_COMISSAO.AsCurrency - vValorDescontos;
////
////          RDprint.ImpF(vLinha, 02, Copy(DMRecebimento.fdqryRelComissaoBaixadosSinteticoVENDEDOR_NOME.AsString, 01, 36), [comp12]);
////          RDprint.ImpVal(vLinha, 28, '##,###,##0.00', DMRecebimento.fdqryRelComissaoBaixadosSinteticoTOTAL_RECEBIMENTOS.AsCurrency, [comp12]);
////          RDprint.ImpVal(vLinha, 44, '##,###,##0.00', DMRecebimento.fdqryRelComissaoBaixadosSinteticoVALOR_DESCONTOS.AsCurrency, [comp12]);
////          RDprint.ImpVal(vLinha, 57, '##,###,##0.00', DMRecebimento.fdqryRelComissaoBaixadosSinteticoPERCENTUAL_COMISSAO.AsCurrency, [comp12]);
////          RDprint.ImpVal(vLinha, 75, '##,###,##0.00', DMRecebimento.fdqryRelComissaoBaixadosSinteticoTOTAL_COMISSAO.AsCurrency, [comp12]);
////          IncrementaLinha;
////        end;
////        if (vTipo = 'A') then //Se for Analítico
////        begin
////          //Filtro os dados Analiticos
////          UClassRecebimento.AbrirQueryRelComissaoBaixadoAnalitico(vVendedor, vDataInicial, vDataFinal);
////          //Cabecalho da quebra por vendedor
////          RDprint.LinhaH(vLinha, 01, 96, 0, false);
////          IncrementaLinha;
////          RDprint.ImpF(vLinha, Round(48 - (Length('RECEBIMENTOS')/2)), 'RECEBIMENTOS', [comp12,  negrito]);
////          IncrementaLinha;
////          RDprint.LinhaH(vLinha, 01, 96, 0, false);
////          IncrementaLinha;
////          RDprint.ImpF(vLinha, 02, 'CÓDIGO  DOCUMENTO   DATA ACAO         VALOR RECEBIMENTO    COMISSAO(%)  VALOR COMISSAO ', [comp12, negrito]);
////          IncrementaLinha;
////          RDprint.LinhaH(vLinha, 01, 96, 0, false);
////          IncrementaLinha;
////
////          if (DMRecebimento.fdqryRelComissaoBaixadosAnalitico.RecordCount > 0) then
////          begin
////            DMRecebimento.fdqryRelComissaoBaixadosAnalitico.First;
////            while not(DMRecebimento.fdqryRelComissaoBaixadosAnalitico.Eof) do
////            begin
////              RDprint.ImpVal(vLinha, 02, '000000', DMRecebimento.fdqryRelComissaoBaixadosAnaliticoRIT_RECEBIMENTO.AsInteger, [comp12]);
////              RDprint.ImpF(vLinha, 10, DMRecebimento.fdqryRelComissaoBaixadosAnaliticoRIT_ORIGEM_NUMERO.AsString, [comp12]);
////              RDprint.ImpF(vLinha, 22, FormatDateTime('dd/mm/yy', DMRecebimento.fdqryRelComissaoBaixadosAnaliticoRIT_DT_ACAO.AsDateTime), [comp12]);
////              RDprint.ImpVal(vLinha, 39, '##,###,##0.00', DMRecebimento.fdqryRelComissaoBaixadosAnaliticoRIT_VALOR.AsCurrency, [comp12]);
////              RDprint.ImpVal(vLinha, 63, '##0.00', DMRecebimento.fdqryRelComissaoBaixadosAnaliticoREC_PERC_COMISSAO.AsCurrency, [comp12]);
////              RDprint.ImpVal(vLinha, 73, '#,###,##0.00', DMRecebimento.fdqryRelComissaoBaixadosAnaliticoREC_VALOR_COMISSAO.AsCurrency, [comp12]);
////              IncrementaLinha;
////
////              DMRecebimento.fdqryRelComissaoBaixadosAnalitico.Next; //Proximo registro
////            end;
////          end;
////        end;
////        vTotalRecebimento := vTotalRecebimento + DMRecebimento.fdqryRelComissaoBaixadosSinteticoTOTAL_RECEBIMENTOS.AsCurrency;
////        vTotalDescontos := vTotalDescontos + DMRecebimento.fdqryRelComissaoBaixadosSinteticoVALOR_DESCONTOS.AsCurrency;
//////        vMediaPercentual := vMediaPercentual + ((DMRecebimento.fdqryRelComissaoBaixadosSinteticoTOTAL_COMISSAO.AsCurrency
//////                                                 / DMRecebimento.fdqryRelComissaoBaixadosSinteticoTOTAL_RECEBIMENTOS.AsCurrency) * 100);
////        vMediaPercentual := vMediaPercentual + (DMRecebimento.fdqryRelComissaoBaixadosSinteticoPERCENTUAL_COMISSAO.AsCurrency);
////
////        vTotalComissao := vTotalComissao + DMRecebimento.fdqryRelComissaoBaixadosSinteticoTOTAL_COMISSAO.AsCurrency;
////
////
////        DMRecebimento.fdqryRelComissaoBaixadosSintetico.Next;
////      end;
////      //vMediaPercentual := (vMediaPercentual / DMRecebimento.fdqryRelComissaoBaixadosSintetico.RecordCount);
////
////      RDprint.LinhaH(vLinha, 01, 96, 0, false);
////      IncrementaLinha;
////      //Imprimir Totalizadores
////      if (vTipo = 'S') then
////      begin
////        RDprint.ImpF(vLinha, 02, 'TOTALIZADORES(R$) -->   ', [comp12, negrito]);
////        RDprint.ImpVal(vLinha, 29, '#,###,##0.00', vTotalRecebimento, [comp12]);
////        RDprint.ImpVal(vLinha, 45, '#,###,##0.00', vTotalDescontos, [comp12]);
////        RDprint.ImpVal(vLinha, 58, '#,###,##0.00', vMediaPercentual, [comp12]);
////        RDprint.ImpVal(vLinha, 76, '#,###,##0.00', vTotalComissao, [comp12]);
////        IncrementaLinha;
////      end;
////    end;
//  end;
//  RDprint.Fechar;
end;

procedure TFrmRelComissaoRecebimento.PreencherFiltros;
begin
  vTipo            := EmptyStr;
  vTipoRecebimento := EmptyStr;
  vVendedor        := 0;
  vTitulo          := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := ('PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text);

  case (cbbTipoRelatorio.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

//  case (cbbRecebimento.ItemIndex) of
//    0 : vTipoRecebimento := 'E';
//    1 : vTipoRecebimento := 'Q';
//  end;

  vTipoRecebimento := 'E';

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vTitulo := vTitulo + ' \ REPRESENTANTE: ' + edtNomeVendedor.Text;
  end;
end;

procedure TFrmRelComissaoRecebimento.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//RELATORIO SINTETICO
{
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
 NOME VENDEDOR                         TOTAL VENDIDO    VALOR COMISSAO
------------------------------------------------------------------------------------------------
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   99.999.999,99    9.999.999,99
}
//RELATORIO ANALITICO
{
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
                                        RECEBIMENTOS
------------------------------------------------------------------------------------------------
  CÓDIGO DOCUMENTO  DATA EMISSAO DATA VENCIMENTO  VALOR RECEBIMENTO COMISSAO(%)  VALOR COMISSAO
------------------------------------------------------------------------------------------------
  XXXXXX XXXXXXXXX   XX/XX/XXXX     XX/XX/XXXX       99.999.999,99   99.999,99    99.999.999,99
------------------------------------------------------------------------------------------------
                                                                    TOTAL GERAL -> 9.999.999,99
}

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp12,  negrito]);
//  RDprint.ImpF(04, 02, ('RELATORIO COMISSAO DE REPRESENTANTE ' + cbbTipoRelatorio.Text), [comp12,  negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//
//  if (vTipoRecebimento = 'E') then
//    RDprint.ImpF(06, 02, 'NOME REPRESENTANTE                    TOTAL VENDIDO    VALOR COMISSAO ', [comp12, negrito])
//  else
//  if (vTipoRecebimento = 'Q') then
//    RDprint.ImpF(06, 02, 'REPRESENTANTE          TOT. RECEBIDO(R$)   DEVOLUCOES(RS)     MEDIA(%)    VALOR COMISSAO (R$)', [comp12, negrito]);
//
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

end.
