unit URelVendasCopumFormaPgto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask,
  cxTextEdit, JvExStdCtrls, JvCombobox, System.StrUtils, System.DateUtils;

type
  TFrmRelVendasCupomFormaPgto = class(TFrmRelPadrao)
    pnlCliente: TPanel;
    pnlTopo: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpFormaPgto: TGroupBox;
    cbbFormaPgto: TJvComboBox;
    pnlVendedor: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    gpbOrigem: TGroupBox;
    cbbOrigem: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosCliente();
    procedure AbrirQueryRelCupons();
    procedure FecharQueryRelCupons();
    procedure ImprimirRelatorio();
  public
    { Public declarations }
  end;

var
  FrmRelVendasCupomFormaPgto: TFrmRelVendasCupomFormaPgto;
  vLinha: Integer;
  vFiltro, vOrigem, vEspecieMoeda, vFormaPgto: string;
  vDataInicial, vDataFinal: TDate;
  vCliente, vVendedor: Integer;

implementation

{$R *.dfm}



uses UClassCliente, UntPesquisar, UClassGlobal, UDMCliente, UDMOrcamento;

procedure TFrmRelVendasCupomFormaPgto.AbrirQueryRelCupons;
var
  SqlPadrao: String;
begin
  with (DMOrcamento) do
  begin
    fdqryRelCupomFormaPgto.Close;
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRelCupomFormaPgto);
    fdqryRelCupomFormaPgto.SQL.Clear;
    fdqryRelCupomFormaPgto.SQL.Add(SqlPadrao);
    fdqryRelCupomFormaPgto.SQL.Add(' where (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    fdqryRelCupomFormaPgto.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
    fdqryRelCupomFormaPgto.SQL.Add(' and not(tb_orcamento.orc_status in (''C'', ''D'')) ');
    case (AnsiIndexStr((vFormaPgto), ['DINHEIRO', 'CHEQUE', 'CARTAO', 'PRAZO'])) of
      0: fdqryRelCupomFormaPgto.SQL.Add(' and (tb_orcamento_parcela.orcp_especie_moeda = ''DN'' )' );
      1: fdqryRelCupomFormaPgto.SQL.Add(' and (tb_orcamento_parcela.orcp_especie_moeda = ''CH'' )' );
      2: fdqryRelCupomFormaPgto.SQL.Add(' and (tb_orcamento_parcela.orcp_especie_moeda = ''CC'' )' );
      3: fdqryRelCupomFormaPgto.SQL.Add(' and (tb_orcamento_parcela.orcp_especie_moeda = ''PZ'' )' );
    end;

    //Código cliente
    if (vCliente > 0) then
      fdqryRelCupomFormaPgto.SQL.Add(' and (tb_orcamento.orc_cliente = ' + IntToStr(vCliente) + ')' );
    //Código vendedor
    if (vVendedor > 0) then
      fdqryRelCupomFormaPgto.SQL.Add(' and (tb_orcamento.orc_vendedor = ' + IntToStr(vVendedor) + ')' );

    fdqryRelCupomFormaPgto.SQL.Add(' order by tb_orcamento_parcela.orcp_especie_moeda, tb_orcamento.orc_id');
//    raise Exception.Create(fdqryRelCupomFormaPgto.SQL.Text);
    fdqryRelCupomFormaPgto.Open();
  end;
end;

procedure TFrmRelVendasCupomFormaPgto.btnConfirmarClick(Sender: TObject);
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
      AbrirQueryRelCupons();
      if (DMOrcamento.fdqryRelCupomFormaPgto.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      FecharQueryRelCupons;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendasCupomFormaPgto.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtNomeCliente.Clear;
      edtCodigoCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelVendasCupomFormaPgto.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendasCupomFormaPgto.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendasCupomFormaPgto.FecharQueryRelCupons;
begin
  DMOrcamento.fdqryRelCupomFormaPgto.Close;
end;

procedure TFrmRelVendasCupomFormaPgto.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  edtDataInicial.SetFocus;
end;

procedure TFrmRelVendasCupomFormaPgto.ImprimirRelatorio;
var
  vQtdVendas, vQtdItens : Integer;
  vValorTotal, vValorMedioCupom, vValorMedioItem, vTotalizadorParcial : Currency;
  vFormaPagamento, vEspecieMoeda : string;

  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
  procedure CalcularTotais();
  begin
    vTotalizadorParcial := vTotalizadorParcial + DMOrcamento.fdqryRelCupomFormaPgtoORC_VALOR_TOTAL.AsCurrency;
    vValorTotal := vValorTotal + DMOrcamento.fdqryRelCupomFormaPgtoORC_VALOR_TOTAL.AsCurrency;
    vQtdVendas := vQtdVendas + 1;
    vValorMedioCupom := vValorTotal / vQtdVendas;
  end;
begin
  vQtdVendas          := 0;
  vQtdItens           := 0;
  vValorTotal         := 0;
  vValorMedioCupom    := 0;
  vValorMedioItem     := 0;
  vTotalizadorParcial := 0;
  vFormaPagamento     := EmptyStr;
  vEspecieMoeda       := EmptyStr;

  RDprint.Abrir;
  try
    with DMOrcamento do
    begin
      fdqryRelCupomFormaPgto.First;
      vEspecieMoeda := fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA.AsString;

      RDprint.ImpF(vLinha, 27, 'FORMA DE PAGAMENTO: ', [comp12, negrito]);
      case (AnsiIndexStr((fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA.AsString), ['DN', 'PZ', 'CC', 'CH'])) of
        0: vFormaPagamento := 'DINHEIRO';
        1: vFormaPagamento := 'PRAZO';
        2: vFormaPagamento := 'CARTAO';
        3: vFormaPagamento := 'CHEQUE';
      end;
      RDprint.ImpF(vLinha, 47, vFormaPagamento, [comp12, negrito]);
      IncrementaLinha;
      RDprint.LinhaH(vLinha, 01, 96, 0, false);
      IncrementaLinha;

      while not(fdqryRelCupomFormaPgto.Eof) do
      begin
        if (fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA.AsString <> vEspecieMoeda) then
        begin
          IncrementaLinha;
          RDprint.ImpF(vLinha, 61, '-------------- ', [comp12]);
          IncrementaLinha;
          RDprint.ImpF(vLinha, 48, 'TOTALIZADOR: ', [comp12]);
          RDprint.ImpVal(vLinha, 62, '###,##0.00', vTotalizadorParcial, [comp12]);
          IncrementaLinha;
          RDprint.LinhaH(vLinha, 01, 96, 0, false);
          IncrementaLinha;
          RDprint.ImpF(vLinha, 27, 'FORMA DE PAGAMENTO: ', [comp12, negrito]);
          case (AnsiIndexStr((fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA.AsString), ['DN', 'PZ', 'CC', 'CH'])) of
            0: vFormaPagamento := 'DINHEIRO';
            1: vFormaPagamento := 'PRAZO';
            2: vFormaPagamento := 'CARTAO';
            3: vFormaPagamento := 'CHEQUE';
          end;
          RDprint.ImpF(vLinha, 47, vFormaPagamento, [comp12, negrito]);
          IncrementaLinha;
          RDprint.LinhaH(vLinha, 01, 96, 0, false);
          IncrementaLinha;
          vEspecieMoeda := fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA.AsString;
          vTotalizadorParcial := 0;
        end;

        RDprint.ImpF(vLinha, 01, fdqryRelCupomFormaPgtoORC_DT_EMISSAO.AsString, [comp12]);
        RDprint.ImpF(vLinha, 14, Copy(fdqryRelCupomFormaPgtoCLI_RSOCIAL_NOME.AsString, 01, 36), [comp12]);
        RDprint.ImpVal(vLinha, 52, '0000000', fdqryRelCupomFormaPgtoORC_ID.AsInteger, [comp12]);
        RDprint.ImpVal(vLinha, 62, '###,##0.00', fdqryRelCupomFormaPgtoORCP_VALOR.AsCurrency, [comp12]);
        RDprint.ImpF(vLinha, 77, Copy(fdqryRelCupomFormaPgtoVDR_RSOCIAL_NOME.AsString, 01, 19), [comp12]);
        IncrementaLinha;

        CalcularTotais;
        fdqryRelCupomFormaPgto.Next;
      end;

      IncrementaLinha;
      RDprint.ImpF(vLinha, 61, '-------------- ', [comp12]);
      IncrementaLinha;
      RDprint.ImpF(vLinha, 48, 'TOTALIZADOR: ', [comp12]);
      RDprint.ImpVal(vLinha, 62, '###,##0.00', vTotalizadorParcial, [comp12]);
      IncrementaLinha;

      //Imprimir resumo
      RDprint.LinhaH(vLinha, 01, 96, 0, false);
      IncrementaLinha;
      RDprint.Impf(vLinha, 02, 'QTDE VENDA(S):           | TOTAL DE VENDAS:               | VALOR MEDIO POR CUPOM:           ', [negrito]);
      RDprint.ImpVal(vLinha, 18, '00000', vQtdVendas, [comp12]);
      RDprint.ImpVal(vLinha, 46, '###,##0.00', vValorTotal, [comp12]);
      RDprint.ImpVal(vLinha, 85, '###,##0.00', vValorMedioCupom, [comp12]);
//      IncrementaLinha;
//      RDprint.Impf(vLinha, 02, 'QTDE ITENS:              | VALOR MEDIO DO ITEM:           ', [negrito]);
//      RDprint.ImpVal(vLinha, 14, '###,##0', vQtdItens, [comp12]);
//      RDprint.ImpVal(vLinha, 50, '###,##0', vValorMedioItem, [comp12]);
      IncrementaLinha;
      RDprint.LinhaH(vLinha, 01, 96, 0, false);
      IncrementaLinha;
    end;
  finally
    RDprint.Fechar;
  end;
end;

procedure TFrmRelVendasCupomFormaPgto.PreencherFiltros;
begin
  vEspecieMoeda := EmptyStr;
  vFormaPgto    := EmptyStr;
  vOrigem       := EmptyStr;
  vFiltro       := EmptyStr;
  vCliente      := 0;
  vVendedor     := 0;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  case (cbbFormaPgto.ItemIndex) of
    0 : vFormaPgto := 'TODOS';
    1 : vFormaPgto := 'DINHEIRO';
    2 : vFormaPgto := 'CHEQUE';
    3 : vFormaPgto := 'CARTAO';
    4 : vFormaPgto := 'PRAZO';
  end;

  vFiltro := ' | ORIGEM: ' + cbbOrigem.Text + ' | FORMA DE PAGAMENTO: ' + vFormaPgto;

  //Pego código do cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := StrToInt(edtCodigoCliente.Text);
    vFiltro := vFiltro + ' | CLIENTE: ' + edtNomeCliente.Text;
  end;

  //Pego código do vendedor
  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vFiltro := vFiltro + ' | VENDEDOR: ' + edtNomeVendedor.Text;
  end;
end;

procedure TFrmRelVendasCupomFormaPgto.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
{
         10        20        30        40        50        60        70        80        90
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                              RAZAO SOCIAL DA EMPRESA
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 RELATORIO DE CUPONS POR FORMA DE PAGAMENTO                      EMISSAO: 01/01/9999   PAG: 999
 PERIODO: 01/01/1900 A 01/01/1900 HORA: XX:XX
------------------------------------------------------------------------------------------------
 EMISSAO     CLIENTE                               NR VENDA  VALOR VENDA    VENDEDOR
------------------------------------------------------------------------------------------------
                          FORMA DE PAGAMENTO: XXXXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
                                                            --------------
				       	       TOTALIZADOR: 999.999.999,99
 -----------------------------------------------------------------------------------------------
                          FORMA DE PAGAMENTO: XXXXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
 01/09/2010  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  0000000   99.999.999,99  XXXXXXXXXXXXXXXXXXX
                                                            --------------
				       	       TOTALIZADOR: 999.999.999,99
 -----------------------------------------------------------------------------------------------
 QTDE VENDA(S):  999.999  | TOTAL DE VENDAS: 99.999.999,99 | VALOR MEDIO POR CUPOM: 999.999,99
 QTDE ITENS: 999.999      | VALOR MEDIO DO ITEM: 99.999,99
------------------------------------------------------------------------------------------------
 }
  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  RDprint.ImpF(03, 02, ('RELATORIO DE CUPONS POR FORMA DE PAGAMENTO'), [comp12, negrito]);
  RDprint.ImpF(03, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12,  negrito]);
  RDprint.ImpF(03, 89, 'PAG: ' + IntToStr(Pagina), [comp12,  negrito]);
  RDprint.ImpF(04, 02, 'PERIODO: ' + FormatDateTime('dd/mm/yyyy', vDataInicial) + ' A ' + FormatDateTime('dd/mm/yyyy', vDataFinal), [comp12,  negrito]);
  RDprint.ImpF(04, 40, vFiltro, [comp12, negrito]);
  RDprint.LinhaH(05, 01, 96, 0, false);
  RDprint.ImpF(06, 02, 'EMISSAO     CLIENTE                               NR VENDA  VALOR VENDA    VENDEDOR', [comp12, negrito]);
  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

end.
