unit URelComissaoNayna;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit,
  Vcl.StdCtrls, JvExStdCtrls, JvCombobox, cxTextEdit, Vcl.Mask, JvExMask,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.DateUtils,
  JvBaseEdits, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmRelComissaoNayna = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpMes: TGroupBox;
    pnl2: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    pnl3: TPanel;
    grpEmpresa: TGroupBox;
    cbbEmpresa: TcxLookupComboBox;
    grpAno: TGroupBox;
    cbbMes: TJvComboBox;
    edtAno: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure GerarRelatorio();
    procedure ImprimirRelatorio();
    procedure CarregarDadosVendedor();
    procedure HabilitaDesabilitaVendedor;
    procedure PreencherFiltros;

  public
    { Public declarations }
  end;

var
  frmRelComissaoNayna: TfrmRelComissaoNayna;
  vTitulo, vTipoRelatorio, vMesAno: string;
  vPrimeiroDiaMes, vUltimoDiaMes, vDiaMes: TDate;
  vLinha, vEmpresa, vVendedor, vQtdeSemanas, vQualDiaSemana, i: Integer;
  vDiaInicioSemana: array[1..5] of TDate;
  vDiaFimSemana: array[1..5] of TDate;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UDMEmpresa, UClassVendedor, UClassGlobal, UntPesquisar, UDMVendedor,
  UClassEmpresa;

procedure TfrmRelComissaoNayna.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    try
      if (cbbMes.Text = EmptyStr) then
      begin
        cbbMes.SetFocus;
        raise Exception.Create('MÊS não pode ser vazio');
      end;
      if (edtAno.Text = EmptyStr) then
      begin
        edtAno.SetFocus;
        raise Exception.Create('ANO não pode ser vazio');
      end;
      PreencherFiltros; //Preencho as variaveis necessarias
      UClassVendedor.AbrirQueryRelVendedor(vVendedor, vEmpresa, vDataInicial, vDataFinal);
      if (DMVendedor.fdqryREL_VENDEDOR_NAYNA.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    finally
      UClassVendedor.FecharQueryRelVendedor;
      UClassVendedor.FecharQueryRelComissaoNayna;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoNayna.CarregarDadosVendedor;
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

procedure TfrmRelComissaoNayna.edtCodigoVendedorButtonClick(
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

procedure TfrmRelComissaoNayna.edtCodigoVendedorExit(
  Sender: TObject);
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

procedure TfrmRelComissaoNayna.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassEmpresa.FecharQueryLista;
end;

procedure TfrmRelComissaoNayna.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  //cbbMes.ItemIndex := (Monthof(getNow) - 1);;
  //edtAno.text := IntToStr(YearOf(getNow));
  tsConfRDPrint.TabVisible := False;
  cbbEmpresa.SetFocus;
  HabilitaDesabilitaVendedor;
  UClassEmpresa.AbrirQueryLista;
end;

procedure TfrmRelComissaoNayna.HabilitaDesabilitaVendedor;
begin
  if (cbbTipoRelatorio.ItemIndex = 1) then
    begin
      grpVendedor.Enabled := False;
      edtCodigoVendedor.Text := '';
      edtNomeVendedor.Text := ''
    end
  else
    grpVendedor.Enabled := True;
end;

procedure TfrmRelComissaoNayna.ImprimirRelatorio;
begin

end;

procedure TfrmRelComissaoNayna.GerarRelatorio;
//var
//  vCodigoEmpresa, vCodigoVendedor, vContadorSemana, vQtdeEmpresa, vContadorEmpresa: Integer;
//  vVendaVendedor, vTrocaVendedor, vBonificacaoVendedor, vDevolucaoVendedor, vComissaoVendedor: Currency;
//  vVendaEmpresa, vTrocaEmpresa, vBonificacaoEmpresa, vDevolucaoEmpresa, vComissaoEmpresa: Currency;
//  vVendaPedido, vTrocaPedido, vBonificacaoPedido, vDevolucaoPedido, vComissaoPedido: Currency;
//procedure IncrementaLinha();
//begin
//  if (vLinha = 65) then
//    RDprint.Novapagina
//  else
//    vLinha := vLinha + 1;
//end;
begin
//  vContadorEmpresa    := 0;
//  i                   := 0;
//  RDprint.Abrir;
//  //Varro todos os vendedores
//  if (DMVendedor.fdqryREL_VENDEDOR_NAYNA.RecordCount > 0) then
//  begin
//    DMVendedor.fdqryREL_VENDEDOR_NAYNA.First; //Posiciona no primeiro registro da tabela filtrada
//    while not(DMVendedor.fdqryREL_VENDEDOR_NAYNA.Eof) do
//    begin
//       vPrimeiroDiaMes := StrToDate('01/' + IntToStr(cbbMes.ItemIndex + 1) + '/' + Trim(edtAno.Text)); //Pego primeiro dia do mês
//       vUltimoDiaMes := EndOfTheMonth(vPrimeiroDiaMes); //Pego último dia do mês
//       vQtdeSemanas := WeeksBetween(vPrimeiroDiaMes, vUltimoDiaMes); //Pego a Quantidades de semana o mês escolhido
//       vQualDiaSemana := DayOfWeek(vPrimeiroDiaMes); //Vejo que dia da semana é o dia 1º
//       //Quebro a semana
//       i                   := (i + 1);
//       vContadorSemana     := 0;
//       vDiaMes             := vPrimeiroDiaMes;
//       //Vejo quantas empresas o vendedor está cadastrado
//       UClassVendedor.AbrirQueryRelEmpresa(DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_ID.AsInteger); //Abrindo Query
//       if (DMVendedor.fdqryREL_EMPRESA_NAYNA.RecordCount > 0) then
//         vQtdeEmpresa := DMVendedor.fdqryREL_EMPRESA_NAYNAVRD_QTDE_EMPRESA.AsInteger;
//
//       repeat
//         //Forço para pegar primeiro dia da semana
//         if ((vContadorSemana = 0) and (DayOfWeek(vDiaMes) <> 7)) then //Pego a primeira data da semana
//         begin
//           vContadorSemana     := vContadorSemana + 1;
//           vDiaInicioSemana[vContadorSemana] := vDiaMes;
//         end;
//
//         vDiaMes        := vDiaMes + 1; //Incremento + 1 na data corrente
//         vQualDiaSemana := DayOfWeek(vDiaMes); //Vejo qual o dia da semana a data pertence
//
//         if (vQualDiaSemana = 1) then //Pego a primeira data da semana
//         begin
//           vContadorSemana     := vContadorSemana + 1;
//           vDiaInicioSemana[vContadorSemana] := vDiaMes;
//         end;
//
//         if ((vQualDiaSemana = 7) or (DaysBetween(vDiaMes, vUltimoDiaMes) = 0)) then //Pego a ultima data da semana
//         begin
//           vDiaFimSemana[vContadorSemana] := vDiaMes;
//           UClassVendedor.AbrirQueryRelComissaoNayna(DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_EMPRESA.AsInteger, DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_ID.AsInteger, vDiaInicioSemana[vContadorSemana], vDiaFimSemana[vContadorSemana]); //Abrindo Query
//
//           //Imprimir o relatorio
//           if (DMVendedor.fdqryREL_COMISSAO_NAYNA.RecordCount > 0) then
//           begin
//
//             DMVendedor.fdqryREL_COMISSAO_NAYNA.First; //Posiciona no primeiro registro da tabela filtrada
//
//             if (vCodigoVendedor <> DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_ID.AsInteger) then
//             begin
//               //Imprimo o vendedor corrente
//               vCodigoVendedor := DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_ID.AsInteger;
//               RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//               IncrementaLinha; //Incrementa linha
//               RDprint.ImpF(vLinha, 01, 'VENDEDOR:', [negrito]);
//               RDprint.ImpVal(vLinha, 11, '00000', DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_ID.AsInteger, [negrito]);
//               RDprint.ImpF(vLinha, 16, ' - ' + DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_FANTASIA_APELIDO.AsString, [negrito]);
//               IncrementaLinha; //Incrementa linha
//             end;
//
//             while not(DMVendedor.fdqryREL_COMISSAO_NAYNA.Eof) do
//             begin
//               //Preencho os valores
//               vVendaPedido       := DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_TOTAL.AsCurrency;
//               vTrocaPedido       := DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_TROCA.AsCurrency;
//               vBonificacaoPedido := DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_BONIFICACAO.AsCurrency;
//               vDevolucaoPedido   := DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_DEVOLUCAO.AsCurrency;
//               vComissaoPedido    :=((DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_TOTAL.AsCurrency
//                                     - DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_TROCA.AsCurrency
//                                     - DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_BONIFICACAO.AsCurrency
//                                     - DMVendedor.fdqryREL_COMISSAO_NAYNAPEV_VALOR_DEVOLUCAO.AsCurrency)
//                                     * (DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_COMISSAO.AsCurrency) / 100);
//               //Quebro a empresa
//               if (vCodigoEmpresa <> DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_EMPRESA.AsInteger) then
//               begin
//                 vCodigoEmpresa := DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_EMPRESA.AsInteger;
//                 RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//                 IncrementaLinha; //Incrementa linha
//                 RDprint.ImpF(vLinha, 01, 'EMPRESA.: ', [negrito]);
//                 RDprint.ImpVal(vLinha, 11, '00000', DMVendedor.fdqryREL_VENDEDOR_NAYNAVDR_EMPRESA.AsInteger, [comp12, negrito]);
//                 RDprint.ImpF(vLinha, 16, ' - ' + DMVendedor.fdqryREL_VENDEDOR_NAYNAEMP_FANTASIA.AsString, [comp12,  negrito]);
//                 IncrementaLinha; //Incrementa linha
//                 RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//                 IncrementaLinha; //Incrementa linha
//               end;
//               //Imprimo a semana
//               RDprint.ImpVal(vLinha, 01, '0', vContadorSemana, [comp12]);
//               RDprint.ImpF(vLinha, 02, 'ª', [comp12]);
//               RDprint.ImpF(vLinha, 04, 'SEMANA DE', [comp12]);
//               RDprint.ImpVal(vLinha, 14, '00', StrToInt(Copy(DateToStr(vDiaInicioSemana[vContadorSemana]), 1, 2)), [comp12]);
//               RDprint.ImpF(vLinha, 17, 'A', [comp12]);
//               RDprint.ImpVal(vLinha, 19, '00', StrToInt(Copy(DateToStr(vDiaFimSemana[vContadorSemana]), 1, 2)), [comp12]);
//               //Imprimo os valores
//               RDprint.ImpVal(vLinha, 29, '#,###,##0.00', vVendaPedido, [comp12]);
//               RDprint.ImpVal(vLinha, 43, '#,###,##0.00', vTrocaPedido, [comp12]);
//               RDprint.ImpVal(vLinha, 57, '#,###,##0.00', vBonificacaoPedido, [comp12]);
//               RDprint.ImpVal(vLinha, 71, '#,###,##0.00', vDevolucaoPedido, [comp12]);
//               RDprint.ImpVal(vLinha, 85, '#,###,##0.00', vComissaoPedido, [comp12]);
//               IncrementaLinha; //Incrementa linha
//               //Acumulo os valores de cada vendedor
//               vVendaVendedor       := vVendaVendedor + vVendaPedido;
//               vTrocaVendedor       := vTrocaVendedor + vTrocaPedido;
//               vBonificacaoVendedor := vBonificacaoVendedor + vBonificacaoPedido;
//               vDevolucaoVendedor   := vDevolucaoVendedor + vDevolucaoPedido;
//               vComissaoVendedor    := vComissaoVendedor + vComissaoPedido;
//               //Acumulo os valores de cada empresa
//               vVendaEmpresa       := vVendaEmpresa + vVendaPedido;
//               vTrocaEmpresa       := vTrocaEmpresa + vTrocaPedido;
//               vBonificacaoEmpresa := vBonificacaoEmpresa + vBonificacaoPedido;
//               vDevolucaoEmpresa   := vDevolucaoEmpresa + vDevolucaoPedido;
//               vComissaoEmpresa    := vComissaoEmpresa + vComissaoPedido;
//               DMVendedor.fdqryREL_COMISSAO_NAYNA.Next; //Proximo registro
//             end;
//
//           end;
//
//           UClassVendedor.FecharQueryRelComissaoNayna; //Fecho a query
//         end;
//
//       until (DaysBetween(vDiaMes, vUltimoDiaMes) = 0);
//
//       vContadorEmpresa := vContadorEmpresa + 1;
//       i                := 0;
//
//       RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//       IncrementaLinha; //Incrementa linha
//       RDprint.ImpF(vLinha, 13, 'TOTAL EMPRESA:', [comp12,  negrito]);
//       RDprint.ImpVal(vLinha, 29, '#,###,##0.00', vVendaEmpresa, [comp12]);
//       RDprint.ImpVal(vLinha, 43, '#,###,##0.00', vTrocaEmpresa, [comp12]);
//       RDprint.ImpVal(vLinha, 57, '#,###,##0.00', vBonificacaoEmpresa, [comp12]);
//       RDprint.ImpVal(vLinha, 71, '#,###,##0.00', vDevolucaoEmpresa, [comp12]);
//       RDprint.ImpVal(vLinha, 85, '#,###,##0.00', vComissaoEmpresa, [comp12]);
//       IncrementaLinha; //Incrementa linha
//       vVendaEmpresa       := 0;
//       vTrocaEmpresa       := 0;
//       vBonificacaoEmpresa := 0;
//       vDevolucaoEmpresa   := 0;
//       vComissaoEmpresa    := 0;
//
//       if (vQtdeEmpresa = vContadorEmpresa) then
//       begin
//         RDprint.LinhaH(vLinha, 01, 96, 0, false); //Imprime linha separando
//         IncrementaLinha; //Incrementa linha
//         RDprint.ImpF(vLinha, 12, 'TOTAL VENDEDOR:', [comp12,  negrito]);
//         RDprint.ImpVal(vLinha, 29, '#,###,##0.00', vVendaVendedor, [comp12]);
//         RDprint.ImpVal(vLinha, 43, '#,###,##0.00', vTrocaVendedor, [comp12]);
//         RDprint.ImpVal(vLinha, 57, '#,###,##0.00', vBonificacaoVendedor, [comp12]);
//         RDprint.ImpVal(vLinha, 71, '#,###,##0.00', vDevolucaoVendedor, [comp12]);
//         RDprint.ImpVal(vLinha, 85, '#,###,##0.00', vComissaoVendedor, [comp12]);
//         IncrementaLinha; //Incrementa linha
//         vVendaVendedor       := 0;
//         vTrocaVendedor       := 0;
//         vBonificacaoVendedor := 0;
//         vDevolucaoVendedor   := 0;
//         vComissaoVendedor    := 0;
//         vContadorEmpresa     := 0;
//       end;
//
//       DMVendedor.fdqryREL_VENDEDOR_NAYNA.Next; //Proximo registro
//    end;
//
//  end;
//  RDprint.Fechar;
end;

procedure TfrmRelComissaoNayna.PreencherFiltros;
begin
  vEmpresa       := 0;
  vTipoRelatorio := EmptyStr;
  vMesAno        := EmptyStr;
  vVendedor      := 0;
  vTitulo        := EmptyStr;

  if (cbbEmpresa.Text <> EmptyStr) then
  begin
    vEmpresa := DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsInteger;
    vTitulo := vTitulo + 'EMPRESA: ' + DMEmpresa.fdqryLISTA_EMPRESAEMP_FANTASIA.AsString;
  end
  else
    vTitulo := vTitulo + 'EMPRESA: TODAS';

  case (cbbTipoRelatorio.ItemIndex) of
    0 : vTipoRelatorio := 'N';
    1 : vTipoRelatorio := 'G';
  end;

  vMesAno        := (cbbMes.Text + ' ' + Trim(edtAno.Text));
  vTitulo := vTitulo + ' \ MES: ' + vMesAno;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vTitulo := vTitulo + ' \ VENDEDOR: ' + edtNomeVendedor.Text;
  end;

  vDataInicial := StrToDate('01/' + IntToStr(cbbMes.ItemIndex + 1) + '/' + Trim(edtAno.Text)); //Pego primeiro dia do mês
  vDataFinal   := EndOfTheMonth(vDataInicial); //Pego último dia do mês
end;

procedure TfrmRelComissaoNayna.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
{
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
                                                            EMISSAO: 01/01/9999         PAG: 999
------------------------------------------------------------------------------------------------
                           VENDA LIQUIDA         TROCA     BONIFICAO     DEVOLUCAO  VLR COMISSAO
------------------------------------------------------------------------------------------------
VENDEDOR: XXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
EMPRESA1: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
1ª SEMANA DE XX A XX       99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
2ª SEMANA DE XX A XX       99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
3ª SEMANA DE XX A XX       99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
4ª SEMANA DE XX A XX       99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
5ª SEMANA DE XX A XX       99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
------------------------------------------------------------------------------------------------
            TOTAL EMPRESA: 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
------------------------------------------------------------------------------------------------
           TOTAL VENDEDOR: 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
------------------------------------------------------------------------------------------------
              TOTAL GERAL: 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99 99.999.999,99
}
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp12,  negrito]);
//  RDprint.ImpF(04, 02, 'RELATORIO COMISSAO DE VENDEDOR', [comp12,  negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 01,'                           VENDA LIQUIDA         TROCA     BONIFICAO     DEVOLUCAO  VLR COMISSAO', [comp12, negrito]);
//  vLinha := 7;
end;

end.
