unit UClassHospedagem;
interface

uses UClassGlobal, UDMHospedagem, DB, FireDAC.Comp.Client, UDMBase, SysUtils, DateUtils,
  UClassRecebimento, UClassMovimentoConta, UClassMovimentoCaixa,
  UManChequeRecebido, UClassContaBancaria, IniFiles, Vcl.Forms, Vcl.Dialogs, Vcl.Controls;

Type
  TIniciarDia = Class
  Protected
    FDiaAberto: string;
    FDtCaixa: TDate;
  Published
    property DiaAberto : string read FDiaAberto write FDiaAberto;
    property DtCaixa : TDate read FDtCaixa write FDtCaixa;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pNumero, pCliente: String; pData: TDate; pMostrarTudo: string = 'N');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FecharQuery;
  procedure AbrirFormasPagto();
  procedure CalcularValorHospedagem(pAcao: string);
  function CalcularValorDiaria(pDataInicial, pDataFinal: TDate; pHoraInicial, pHoraFinal: TTime): Currency;
  function BuscaValoresDiaria(pTipo: string; pData: TDate): Currency;
  function RetornaQueryPesquisaFicha(phospedagem: integer): TFDQuery;

  // hospede
  procedure AbrirListaHospede(pAbertura: TParametro);
  procedure FecharListaHospede();
  function SequenciaHospede(pHospedagem: Integer): Integer;
  procedure FinalizarCadastroHospede(Botao, Acao: string);
  procedure IniciarCadastroHospede(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryHospede(pAbertura: TParametro);
  procedure ExcluirHospedes(pHospedagem: integer);
  Procedure AbrirQueryHistorico(pCliente: Integer);
  procedure AbrirListaDatasReservadas(pAbertura: TParametro);
  procedure FecharListaDatasReservadas();

  // produtos
  procedure AbrirListaProdutos(pAbertura: TParametro);
  procedure FecharListaProdutos();
  function SequenciaProdutos(pHospedagem: Integer): Integer;
  procedure FinalizarCadastroProdutos(Botao, Acao: string);
  procedure IniciarCadastroProdutos(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryProdutos(pAbertura: TParametro);
  procedure ExcluirProdutos(pHospedagem: integer);
  procedure MovimentarEstoque(pAcao : string);

  procedure FiltrarQueryHospedagem(pStatus, pTipoData, pHospedagem, pApartamento, pCliente, pConvenio: string; pDataInicial, pDataFinal: TDate);
  function RetornarHospedagemAP(pApto: integer): integer;
  procedure AtualizarStatusApto(pApto: integer; pStatus: string = '');
  procedure AtualizarStatusAptoManutencao(pApto: integer);
  procedure AtualizarStatusFichaImpressao(pHospedagem, pCliente: integer);

  // Financeiro
  procedure AbrirListaMovCaixa(pAbertura: TParametro);
  procedure FecharListaCaixa();
  procedure MovimentarConta(pCaixa: integer; pEspecieMoeda, pTipo: string; pValor: Currency);
  procedure LancarValorEntrada(pValor: Currency; pSistema: string);
  procedure AbrirQueryListaRecebimentos(pHospedagem: integer);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
  procedure FecharQueryListaCheques();
  procedure LancarMovimentacaoContaBancaria(pBanco, pAgencia, pConta: string; pValor: Currency);
  procedure ExcluirFinanceiro();
  procedure GerarRecebimentosPravoPDV();
  procedure GerarParcelasPDV(pParcelas, pDias: integer; pValor: Currency);

  procedure AbrirQueryListaPeriodo();
  procedure FecharQueryListaPeriodo();

  //Relatório
  procedure AbrirQueryRelatorioReserva(pStatus: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelatorioHospedagem(pHospedagem: Integer; pDataInicio, pDataTermino: TDate; pOpcao: string);
  procedure AbrirQueryHospedagemTemporaria(pDataInicial, pDataFinal: TDate; pHoraInicial, pHoraFinal: TTime);
  procedure GravarConsumoHospedagem();
  procedure FecharQueryRelatorioHospedagem;
  procedure AbrirQueryListaApto;
  procedure FecharQueryListaApto;
  procedure ImprimirResumoHospedagem;
  procedure AbrirQueryRelFichaHospede(pHospedagem, pCliente: Integer; pTipo: string);
  procedure AbrirQueryRelProdutoVendido(pStatus, pGrupo: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelProdutoVendidoPorHora(pGrupo: string; pDataInicial, pDataFinal: TDateTime);

  //Hospedagem Valores
  procedure AbrirQueryListaValores(pAbertura: TParametro);
  procedure FecharQueryListaValores();
  procedure FinalizarCadastroValores(Botao, Acao: string);
  procedure IniciarCadastroValores(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryValores(pAbertura: TParametro);

  //Hospedagem Ligaçoes
  procedure LerArquivoLigacoesEfetuadas();
  procedure AbrirQueryListaLigacoes(pAbertura: TParametro);
  procedure FecharQueryListaLigacoes();

  //Configuracao
  procedure AbrirQueryConfig;
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  //Iniciar caixa
  function VerificaSeDiaIniciado(pCaixa: integer): TIniciarDia;
  procedure IncluirInicioDia(pCaixa: Integer; pDataMovimento: TDate);
  procedure DeletarInicioDia(pCaixa: Integer; pDataMovimento: TDate);
  procedure AbrirListaFormaPagto();
  procedure AtualizarPrevisaoSaida();

  var
    QryAnterior, QryNovo: TFDQuery;
    QryAnteriorHospede, QryNovoHospede: TFDQuery;
    QryAnteriorProd, QryNovoProd: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    vAcaoConf: string;

implementation

uses UClassAuditoria, UClassChequeRecebido, UClassApto, URelOpcaoHospedagem, UClassProduto;

procedure AbrirQueryLista;
begin
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Close;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.ParamByName('data').AsDate := getDate;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Open();
end;

procedure FecharQueryLista;
begin
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Close;
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Refresh;
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Refresh;
  DMHospedagem.fdqryLISTA_HOSP_VALORES.Refresh;
  DMHospedagem.fdqryLISTA_RESERVADO.Refresh;
end;

procedure FiltrarQuery(pNumero, pCliente: String; pData: TDate; pMostrarTudo: string);
var
  SqlPadrao: String;
begin
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Close;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Clear;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add(' select                                                                                                          ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    case                                                                                                         ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('         when ((coalesce(tb_hospedagem.hos_id, 0) = 0) and (tb_apartamento.ap_status <> ''M'')) then ''L''       ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('         when ((coalesce(tb_hospedagem.hos_id, 0) = 0) and (tb_apartamento.ap_status = ''M'')) then ''M''        ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('         when (coalesce(tb_hospedagem.hos_id, 0) > 0) then tb_hospedagem.hos_status                              ');

  if (pMostrarTudo = 'N') then
  begin
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('         when ((coalesce(tb_hospedagem.hos_id, 0) > 0) and (tb_hospedagem.hos_status = ''F'')) then tb_apartamento.ap_status ');
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('         when ((coalesce(tb_hospedagem.hos_id, 0) > 0) and (tb_hospedagem.hos_status = ''R'')) then ''R''                    ');
  end;

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    end as status,                                                                                               ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_apartamento.ap_id,                                                                                        ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_apartamento.ap_descricao,                                                                                 ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_apartamento.ap_status,                                                                                    ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_tipo_ap.tap_abrev,                                                                                        ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_tipo_ap.tap_descricao,                                                                                    ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_empresa,                                                                                   ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_id,                                                                                        ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_status,                                                                                    ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_dt_inicio,                                                                                 ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_hr_inicio,                                                                                 ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_dt_termino,                                                                                ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_hr_termino,                                                                                ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_dt_chegada,                                                                                ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_hr_chegada,                                                                                ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_dt_saida,                                                                                  ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_hr_saida,                                                                                  ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_cliente,                                                                                   ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_apartamento,                                                                               ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_tipo_apartamento,                                                                          ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_convenio,                                                                                  ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_dt_lancamento,                                                                             ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_usuario,                                                                                   ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_pessoa_reservou,                                                                           ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_telefone_reservou,                                                                         ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_diaria,                                                                              ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_desconto,                                                                                  ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_observacao,                                                                                ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_qtde_hospede,                                                                              ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_casal,                                                                                     ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_total_diaria,                                                                              ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_total_produtos,                                                                            ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_total,                                                                               ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_receber,                                                                             ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_recebido,                                                                            ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_dinheiro,                                                                            ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_acrescimo,                                                                           ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_desconto,                                                                            ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_tipo_acrescimo,                                                                            ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_tipo_desconto,                                                                             ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_acrescimo,                                                                                 ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_valor_diferenca,                                                                           ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_caixa,                                                                                     ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_placa,                                                                                     ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_dias,                                                                                      ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_hospedagem.hos_sub_total,                                                                                 ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                                                 ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_caixa.cax_descricao,                                                                                      ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    tb_usuario.usu_nome,                                                                                         ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('    (tb_apartamento.ap_status) as ap_situacao                                                                    ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add(' from tb_apartamento                                                                                             ');

  if (pMostrarTudo = 'N') then
  begin
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   left outer join tb_hospedagem on (tb_apartamento.ap_empresa = tb_hospedagem.hos_empresa) and (tb_apartamento.ap_id = tb_hospedagem.hos_apartamento) and ');
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('                                    ((:data between tb_hospedagem.hos_dt_chegada and tb_hospedagem.hos_dt_saida)) and (tb_hospedagem.hos_status <> ''F'') ');
  end
  else
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   left outer join tb_hospedagem on (tb_apartamento.ap_empresa = tb_hospedagem.hos_empresa) and (tb_apartamento.ap_id = tb_hospedagem.hos_apartamento) and ((:data between tb_hospedagem.hos_dt_chegada and tb_hospedagem.hos_dt_saida)) ');

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_cliente.cli_id) ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   left outer join tb_usuario on (tb_hospedagem.hos_usuario = tb_usuario.usu_id)                                 ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   left outer join tb_caixa on (tb_hospedagem.hos_empresa = tb_caixa.cax_empresa) and (tb_hospedagem.hos_caixa = tb_caixa.cax_id) ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = tb_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_ap.tap_id) ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   where                                                                                        ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('      (                                                                                         ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('         (tb_apartamento.ap_empresa = :ap_empresa)                                              ');

  if (pNumero <> EmptyStr) then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add(' and (tb_apartamento.ap_id = ' + pNumero + ')');

  if (pCliente <> EmptyStr) then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add(' and (tb_hospedagem.hos_cliente = ' + pCliente + ')');

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('      )                                                                                         ');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Add('   order by 2, 8                                                                                ');

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.ParamByName('data').AsDate := pData;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassHospedagem.AbrirListaHospede(pAbertura);
  UClassHospedagem.AbrirListaProdutos(pAbertura);
  UClassHospedagem.AbrirListaMovCaixa(pAbertura);
  UClassHospedagem.AbrirQueryListaRecebimentos(pAbertura.pInteger01);
  UClassHospedagem.AbrirQueryListaCheques(pAbertura);
  UClassHospedagem.AbrirQueryListaValores(pAbertura);
  UClassHospedagem.AbrirQueryListaLigacoes(pAbertura);
  UClassHospedagem.AbrirListaFormaPagto;
  UClassHospedagem.AbrirQueryConfig;

  DMHospedagem.fdqryTB_HOSPEDAGEM.Close;
  DMHospedagem.fdqryTB_HOSPEDAGEM.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryTB_HOSPEDAGEM.ParamByName('hos_id').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryTB_HOSPEDAGEM.Open;
end;

procedure FecharQuery;
begin
  DMHospedagem.fdqryLISTA_RECEBIMENTO.Close;
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Close;
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Close;
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMHospedagem.fdqryLISTA_HOSP_VALORES.Close;
  DMHospedagem.fdqryLISTA_HOSP_LIGACAO.Close;
  DMHospedagem.fdqryTB_HOSPEDAGEM.Close;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vApID, vApNome, vApartamento, vStatus: string; // Variavel para armazenar ID e Nome para Auditoria
  vDtInicio, vDtTermino: TDate;
  vApto: TApto;
  vHospedagem: Integer;
begin
  vApartamento := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsString;
  vDtInicio := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_INICIO.AsDateTime;
  vDtTermino := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime;
  vHospedagem := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vApID := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
    vApNome := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsString;
    vStatus := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString;
    if (Acao = 'V') then
    begin
      if (DMHospedagem.fdqryTB_HOSPEDAGEM.State in [dsEdit, dsInsert]) then
        DMHospedagem.fdqryTB_HOSPEDAGEM.Post;
    end
    else
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'G') or (Acao = 'T') or (Acao = 'F') or (Acao = 'P')then
    begin
      if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString = 'O') or
         (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString = 'R')
      then
      begin
        if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime > 0) then
        begin
          DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := 'F';
          DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime;
        end
        else
        if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_INICIO.AsDateTime > 0) then
          DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := 'O'
        else
          DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := 'R';
      end;

      UClassHospedagem.CalcularValorHospedagem(Acao);

//      if (Acao = 'I') or (Acao = 'A') then
//        UClassHospedagem.MovimentarEstoque(Acao);

      if (DMHospedagem.fdqryTB_HOSPEDAGEM.State in [dsEdit, dsInsert]) then
        DMHospedagem.fdqryTB_HOSPEDAGEM.Post;

      vApto := UClassApto.RetornaDadosApto(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);
      try
        if (vApto.PAptoStatus <> 'M') then
          UClassHospedagem.AtualizarStatusApto(StrToIntDef(vApartamento, 0));
      finally
        FreeAndNil(vApto);
      end;

      if (((Acao = 'T') and (vStatus <> 'R')) or (Acao = 'F')) then
      begin
        if ((Acao = 'T') and (vStatus <> 'R')) then
          UClassHospedagem.AtualizarStatusAptoManutencao(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger)
        else
        if ((Acao = 'F') and (vDtTermino > 0)) then
          UClassHospedagem.AtualizarStatusAptoManutencao(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);
      end;

      //Lançar Troco
      if (Acao = 'F') and (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency > 0) then
      begin
        if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency > 0) then
          UClassHospedagem.MovimentarConta(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger,
                                     DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString,
                                     'D',
                                     DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency);
      end;

      if (Acao = 'F') then
      begin
        UClassHospedagem.ImprimirResumoHospedagem;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      UClassHospedagem.ExcluirHospedes(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger);
      UClassHospedagem.ExcluirProdutos(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger);
      UClassHospedagem.MovimentarEstoque('C');
      UClassHospedagem.ExcluirFinanceiro();
      DMHospedagem.fdqryTB_HOSPEDAGEM.Delete;
      vApto := UClassApto.RetornaDadosApto(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);
      try
        if (vApto.PAptoStatus <> 'M') then
          UClassHospedagem.AtualizarStatusApto(StrToIntDef(vApartamento, 0));
      finally
        FreeAndNil(vApto);
      end;
    end
    else
    if (Acao = 'C') then
    begin
      // Cancelando o pedido
      DMHospedagem.fdqryTB_HOSPEDAGEM.Edit;
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := 'C';
      DMHospedagem.fdqryTB_HOSPEDAGEM.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMHospedagem.fdqryTB_HOSPEDAGEM;
      UClassAuditoria.AuditarQuery('TB_HOSPEDAGEM',
                                   'HOSPEDAGEM',
                                   vApID,
                                   vApNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMHospedagem.fdtrnsHospedagem,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMHospedagem.fdtrnsHospedagem.Active) then
      DMHospedagem.fdtrnsHospedagem.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassHospedagem.ExcluirHospedes(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger);
      UClassHospedagem.ExcluirProdutos(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger);
      UClassHospedagem.ExcluirFinanceiro();

      DMHospedagem.fdqryTB_HOSPEDAGEM.Delete;
      //UClassHospedagem.AtualizarStatusApto(StrToIntDef(vApartamento, 0));
      if (DMHospedagem.fdtrnsHospedagem.Active) then
        DMHospedagem.fdtrnsHospedagem.Commit;
    end
    else
    begin
      if (DMHospedagem.fdqryTB_HOSPEDAGEM.State in [dsEdit]) then
        DMHospedagem.fdqryTB_HOSPEDAGEM.Cancel;
      if (DMHospedagem.fdtrnsHospedagem.Active) then
        DMHospedagem.fdtrnsHospedagem.Rollback;
    end;
  end;
  UClassHospedagem.FecharQuery;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMHospedagem.fdtrnsHospedagem.StartTransaction;
  DMHospedagem.fdqryTB_HOSPEDAGEM.Close;
  if (Acao = 'I') or ((Acao = 'G') and not(pAbertura.pInteger01 > 0)) then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMHospedagem.fdqryTB_HOSPEDAGEM.Insert;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_HOSPEDAGEM');
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_LANCAMENTO.AsDateTime := getNow;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsString := DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsString;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_CHEGADA.AsDateTime := pAbertura.pData01;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime   := pAbertura.pData01;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_CHEGADA.AsDateTime := getNow;

    if (Acao = 'G') then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_INICIO.AsDateTime := pAbertura.pData01;

      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime := pAbertura.pData01;

      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_SAIDA.AsDateTime := pAbertura.pData02;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime := pAbertura.pData02;

      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := 'O';
    end
    else
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := 'R';

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger;

    if (Acao = 'I') then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_TOTAL.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBER.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBIDO.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DINHEIRO.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_ACRESCIMO.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DESCONTO.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_DIARIA.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_PRODUTOS.AsCurrency := 0;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_SUB_TOTAL.AsCurrency := 0;
    end;

    //Atualizo o id para mostrar no formulário
    pAbertura.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;

    if (DMHospedagem.fdqryTB_HOSPEDAGEM.State in [dsEdit, dsInsert]) then
      DMHospedagem.fdqryTB_HOSPEDAGEM.Post;
    if (DMHospedagem.fdtrnsHospedagem.Active) then
      DMHospedagem.fdtrnsHospedagem.CommitRetaining;

    UClassHospedagem.AbrirQuery(pAbertura);

    DMHospedagem.fdqryTB_HOSPEDAGEM.Edit;
  end;
  if (Acao = 'A') or (Acao = 'G') or (Acao = 'T') or (Acao = 'F') or (Acao = 'P') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMHospedagem.fdtrnsHospedagem;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMHospedagem.fdqryTB_HOSPEDAGEM.SQL.Text;
    QryAnterior.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('hos_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMHospedagem.fdqryTB_HOSPEDAGEM.Edit;

    if (Acao = 'G') then
    begin
      if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime > 0) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime := pAbertura.pData02;

      if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_SAIDA.AsDateTime > 0) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_SAIDA.AsDateTime := pAbertura.pData02;
    end
    else
    if (Acao = 'F') then
    begin
      //if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime > 0) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime := getDate;

      //if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime > 0) then
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime := GetTime;
    end;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirFormasPagto();
begin
//  DMHospedagem.fdmtbFormasPagto.Close;
//  DMHospedagem.fdmtbFormasPagto.Open;
//  DMHospedagem.fdmtbFormasPagto.EmptyDataSet;
//  DMHospedagem.fdmtbFormasPagto.Insert;
//  DMHospedagem.fdmtbFormasPagtoDESCRICAO.AsString := 'BOLETO';
//  DMHospedagem.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'PZ';
//  DMHospedagem.fdmtbFormasPagto.Post;
//  DMHospedagem.fdmtbFormasPagto.Insert;
//  DMHospedagem.fdmtbFormasPagtoDESCRICAO.AsString := 'CARTAO CREDITO';
//  DMHospedagem.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CC';
//  DMHospedagem.fdmtbFormasPagto.Post;
//  DMHospedagem.fdmtbFormasPagto.Insert;
//  DMHospedagem.fdmtbFormasPagtoDESCRICAO.AsString := 'CARTAO DEBITO';
//  DMHospedagem.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CD';
//  DMHospedagem.fdmtbFormasPagto.Post;
////  DMHospedagem.fdmtbFormasPagto.Insert;
////  DMHospedagem.fdmtbFormasPagtoDESCRICAO.AsString := 'CHEQUE';
////  DMHospedagem.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CH';
////  DMHospedagem.fdmtbFormasPagto.Post;
//  DMHospedagem.fdmtbFormasPagto.Insert;
//  DMHospedagem.fdmtbFormasPagtoDESCRICAO.AsString := 'DINHEIRO';
//  DMHospedagem.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'DN';
//  DMHospedagem.fdmtbFormasPagto.Post;
end;

function RetornaQueryPesquisaFicha(phospedagem: integer): TFDQuery;
begin
  DMHospedagem.fdqryPESQUISA_FICHA.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryPESQUISA_FICHA.ParamByName('hos_id').AsInteger := phospedagem;
  Result := DMHospedagem.fdqryPESQUISA_FICHA;
end;

procedure CalcularValorHospedagem(pAcao: string);
begin
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') or (pAcao = 'G')  then
  begin
    DMHospedagem.fdqryTB_HOSPEDAGEMCalcFields(DMHospedagem.fdqryTB_HOSPEDAGEM);

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DIAS.AsInteger :=  DaysBetween(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime,
                                                                      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_INICIO.AsDateTime);

    if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DIAS.AsInteger = 0) or (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime = 0) or (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_INICIO.AsDateTime = 0) then
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DIAS.AsInteger := 1;

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_DIARIA.AsCurrency := UClassHospedagem.CalcularValorDiaria(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_INICIO.AsDateTime,
                                                                                                       DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime,
                                                                                                       DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_INICIO.AsDateTime,
                                                                                                       DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime);

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_LIGACAO.AsCurrency := DMHospedagem.fdqryTB_HOSPEDAGEMFC_TOTAL_LIGACAO.AsCurrency;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_PRODUTOS.AsCurrency := DMHospedagem.fdqryTB_HOSPEDAGEMFC_TOTAL_PRODUTOS.AsCurrency;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_SUB_TOTAL.AsCurrency := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_PRODUTOS.AsCurrency + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_DIARIA.AsCurrency;

    if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TIPO_ACRESCIMO.AsString = 'S') then
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMHospedagem.fdqryTB_HOSPEDAGEMHOS_SUB_TOTAL.AsCurrency * DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ACRESCIMO.AsCurrency / 100), 2)
    else
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_ACRESCIMO.AsCurrency := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ACRESCIMO.AsCurrency;

    if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TIPO_DESCONTO.AsString = 'S') then
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMHospedagem.fdqryTB_HOSPEDAGEMHOS_SUB_TOTAL.AsCurrency * DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DESCONTO.AsCurrency / 100), 2)
    else
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DESCONTO.AsCurrency := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DESCONTO.AsCurrency;

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBIDO.AsCurrency := DMHospedagem.fdqryTB_HOSPEDAGEMFC_TOTAL_RECEBIDO.AsCurrency;

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(((DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_PRODUTOS.AsCurrency
                                                                                                  + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_TOTAL_DIARIA.AsCurrency
                                                                                                  + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_LIGACAO.AsCurrency
                                                                                                  + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_ACRESCIMO.AsCurrency)
                                                                                                  - DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DESCONTO.AsCurrency) ,2);

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBER.AsCurrency :=  DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_TOTAL.AsCurrency;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBIDO.AsCurrency - DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBER.AsCurrency;
  end;
end;

// hospede
procedure AbrirListaHospede(pAbertura: TParametro);
begin
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Close;
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.ParamByName('hhos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.ParamByName('hhos_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Open();
end;

procedure FecharListaHospede();
begin
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Close;
end;

function SequenciaHospede(pHospedagem: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_hosp_hospede.hhos_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_hosp_hospede                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_hosp_hospede.hhos_empresa = :hhos_empresa) and                     ');
    Query.SQL.Add('  (tb_hosp_hospede.hhos_hospedagem = :hhos_hospedagem) ');
    Query.ParamByName('hhos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('hhos_hospedagem').AsInteger := pHospedagem;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure FinalizarCadastroHospede(Botao, Acao: string);
var
  vApID, vApNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vApID := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
    vApNome := DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMHospedagem.fdqryTB_HOSP_HOSPEDE.State in [dsEdit, dsInsert]) then
        DMHospedagem.fdqryTB_HOSP_HOSPEDE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMHospedagem.fdqryTB_HOSP_HOSPEDE.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMHospedagem.fdqryTB_HOSP_HOSPEDE;
      UClassAuditoria.AuditarQuery('TB_HOSPEDAGEM', 'HOSPEDAGEM', vApID, vApNome, Acao, getNow, QryAnteriorHospede, QryNovoHospede, DMHospedagem.fdtrnsHospedagem, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMHospedagem.fdqryTB_HOSP_HOSPEDE.State in [dsEdit]) then
      DMHospedagem.fdqryTB_HOSP_HOSPEDE.Cancel;
  end;
  DMHospedagem.fdqryTB_HOSP_HOSPEDE.Close;
end;

procedure IniciarCadastroHospede(Acao: string; pAbertura: TParametro);
begin
  DMHospedagem.fdqryTB_HOSP_HOSPEDE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryHospede(pAbertura);

    // 2 - Incluir o novo registro
    DMHospedagem.fdqryTB_HOSP_HOSPEDE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_HOSPEDAGEM.AsInteger := pAbertura.pInteger01;
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_SEQUENCIA.AsInteger := UClassHospedagem.SequenciaHospede(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_DT_LANCAMENTO.AsDateTime := getNow;
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_DATA_CHEGADA.AsDateTime  := getDate;
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_HORA_CHEGADA.AsDateTime  := getNow;
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;
    DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_IMPRESSO.AsString        := 'N';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryHospede(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMHospedagem.fdqryTB_HOSP_HOSPEDE.Edit;

    // Copiar Query para Auditar
    QryAnteriorHospede := TFDQuery.Create(nil);
    QryAnteriorHospede.Connection := DMBase.fdconBase;
    QryAnteriorHospede.Transaction := DMHospedagem.fdtrnsHospedagem;
    QryAnteriorHospede.Close;
    QryAnteriorHospede.SQL.Clear;
    QryAnteriorHospede.SQL.Text := DMHospedagem.fdqryTB_HOSP_HOSPEDE.SQL.Text;
    QryAnteriorHospede.ParamByName('hhos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorHospede.ParamByName('hhos_hospedagem').AsInteger := pAbertura.pInteger01;
    QryAnteriorHospede.ParamByName('hhos_sequencia').AsInteger := pAbertura.pInteger02;
    QryAnteriorHospede.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryHospede(pAbertura);
  end;
end;

procedure AbrirQueryHospede(pAbertura: TParametro);
begin
  DMHospedagem.fdqryTB_HOSP_HOSPEDE.Close;
  DMHospedagem.fdqryTB_HOSP_HOSPEDE.ParamByName('hhos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryTB_HOSP_HOSPEDE.ParamByName('hhos_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryTB_HOSP_HOSPEDE.ParamByName('hhos_sequencia').AsInteger := pAbertura.pInteger02;
  DMHospedagem.fdqryTB_HOSP_HOSPEDE.Open;
end;

procedure ExcluirHospedes(pHospedagem: integer);
var
  Query: TFDQuery;
  vHospedagem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_HOSP_HOSPEDE              ');
    Query.SQL.Add(' where (HHOS_EMPRESA = :HHOS_EMPRESA) and ');
    Query.SQL.Add(' (HHOS_HOSPEDAGEM = :HHOS_HOSPEDAGEM)  ');

    Query.ParamByName('HHOS_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('HHOS_HOSPEDAGEM').AsInteger := pHospedagem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

Procedure AbrirQueryHistorico(pCliente: Integer);
begin
  DMHospedagem.fdqryLISTA_HISTORICO.Close;
  DMHospedagem.fdqryLISTA_HISTORICO.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HISTORICO.ParamByName('hos_cliente').AsInteger := pCliente;
  DMHospedagem.fdqryLISTA_HISTORICO.Open();
end;

// produtos
procedure AbrirListaProdutos(pAbertura: TParametro);
begin
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Close;
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.ParamByName('hprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.ParamByName('hprd_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Open();
end;

procedure FecharListaProdutos();
begin
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Close;
end;

function SequenciaProdutos(pHospedagem: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_hosp_produto.hprd_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_hosp_produto                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_hosp_produto.hprd_empresa = :hprd_empresa) and                     ');
    Query.SQL.Add('  (tb_hosp_produto.hprd_hospedagem = :hprd_hospedagem) ');
    Query.ParamByName('hprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('hprd_hospedagem').AsInteger := pHospedagem;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure FinalizarCadastroProdutos(Botao, Acao: string);
var
  vProdID, vProdNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vProdID := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
    vProdNome := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin

      MovimentarEstoque(Acao);

      if (DMHospedagem.fdqryTB_HOSP_PRODUTO.State in [dsEdit, dsInsert]) then
        DMHospedagem.fdqryTB_HOSP_PRODUTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      MovimentarEstoque(Acao);
      DMHospedagem.fdqryTB_HOSP_PRODUTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMHospedagem.fdqryTB_HOSP_PRODUTO;
      UClassAuditoria.AuditarQuery('TB_HOSP_PRODUTO', 'PEDIDOS HOSPEDES', vProdID, vProdNome, Acao, getNow, QryAnteriorProd, QryNovoProd, DMHospedagem.fdtrnsHospedagem, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMHospedagem.fdqryTB_HOSP_PRODUTO.State in [dsEdit]) then
      DMHospedagem.fdqryTB_HOSP_PRODUTO.Cancel;
  end;
  DMHospedagem.fdqryTB_HOSP_PRODUTO.Close;
end;

procedure IniciarCadastroProdutos(Acao: string; pAbertura: TParametro);
begin
  DMHospedagem.fdqryTB_HOSP_PRODUTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryProdutos(pAbertura);

    // 2 - Incluir o novo registro
    DMHospedagem.fdqryTB_HOSP_PRODUTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_HOSPEDAGEM.AsInteger := pAbertura.pInteger01;
    DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_SEQUENCIA.AsInteger := UClassHospedagem.SequenciaProdutos(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_DT_LANCAMENTO.AsDateTime := getNow;
    DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_DATA.AsDateTime  := getDate;
    DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_HORA.AsDateTime  := getNow;
    DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdutos(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMHospedagem.fdqryTB_HOSP_PRODUTO.Edit;

    // Copiar Query para Auditar
    QryAnteriorProd := TFDQuery.Create(nil);
    QryAnteriorProd.Connection := DMBase.fdconBase;
    QryAnteriorProd.Transaction := DMHospedagem.fdtrnsHospedagem;
    QryAnteriorProd.Close;
    QryAnteriorProd.SQL.Clear;
    QryAnteriorProd.SQL.Text := DMHospedagem.fdqryTB_HOSP_PRODUTO.SQL.Text;
    QryAnteriorProd.ParamByName('hprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorProd.ParamByName('hprd_hospedagem').AsInteger := pAbertura.pInteger01;
    QryAnteriorProd.ParamByName('hprd_sequencia').AsInteger := pAbertura.pInteger02;
    QryAnteriorProd.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdutos(pAbertura);
  end;
end;

procedure AbrirQueryProdutos(pAbertura: TParametro);
begin
  DMHospedagem.fdqryTB_HOSP_PRODUTO.Close;
  DMHospedagem.fdqryTB_HOSP_PRODUTO.ParamByName('hprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryTB_HOSP_PRODUTO.ParamByName('hprd_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryTB_HOSP_PRODUTO.ParamByName('hprd_sequencia').AsInteger := pAbertura.pInteger02;
  DMHospedagem.fdqryTB_HOSP_PRODUTO.Open();
end;

procedure ExcluirProdutos(pHospedagem: integer);
var
  Query: TFDQuery;
  vHospedagem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_HOSP_PRODUTO              ');
    Query.SQL.Add(' where (HPRD_EMPRESA = :HPRD_EMPRESA) and ');
    Query.SQL.Add(' (HPRD_HOSPEDAGEM = :HPRD_HOSPEDAGEM)     ');

    Query.ParamByName('HPRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('HPRD_HOSPEDAGEM').AsInteger := pHospedagem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQueryHospedagem(pStatus, pTipoData, pHospedagem, pApartamento, pCliente, pConvenio: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO);
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Clear;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(SqlPadrao);
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' where (tb_hospedagem.hos_empresa = :hos_empresa )');
  //Status venda
  if (pStatus <> EmptyStr) then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' and (tb_hospedagem.hos_status = ' + QuotedStr(pStatus) + ')' );
  //Código pedido do cliente
  if (pHospedagem <> EmptyStr) then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' and (tb_hospedagem.hos_id = ' + QuotedStr(pHospedagem) + ')' );
  //Código pedido do vendedor
  if (pApartamento <> EmptyStr) then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' and (tb_hospedagem.hos_apartamento = ' + QuotedStr(pApartamento) + ')' );
  //Código pedido de venda
  if (pCliente <> EmptyStr) then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' and (tb_hospedagem.hos_cliente = ' + QuotedStr(pCliente) + ')' );
  //Código pedido de venda
  if (pConvenio <> EmptyStr) then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' and (tb_hospedagem.hos_convenio = ' + QuotedStr(pConvenio) + ')' );
  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'RESERVA') then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' and (tb_hospedagem.hos_dt_chegada >= ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ')' + ' and (tb_hospedagem.hos_dt_saida >= ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')');
  //Data Faturamento
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'HOSPEDAGEM') then
    DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' and (tb_hospedagem.hos_dt_inicio >= ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ')' + ' and (tb_hospedagem.hos_dt_termino >= ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')');

  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Add(' order by tb_hospedagem.hos_dt_chegada desc');
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.ParamByName('hos_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.Open();
end;

function RetornarHospedagemAP(pApto: integer): integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                           ');
    Query.SQL.Add('     coalesce(tb_hospedagem.hos_id, 0) as hos_id          ');
    Query.SQL.Add(' from tb_hospedagem                                       ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('    (                                                     ');
    Query.SQL.Add('       (tb_hospedagem.hos_empresa = :hos_empresa)         ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_hospedagem.hos_apartamento = :hos_apartamento) ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_hospedagem.hos_status = ''O'')                 ');
    Query.SQL.Add('    )                                                     ');
    Query.SQL.Add('    order by tb_hospedagem.hos_id desc                    ');

    Query.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('hos_apartamento').AsInteger := pApto;
    Query.Open;
    Result := Query.FieldByName('hos_id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusApto(pApto: integer; pStatus: string = '');
var
  Query: TFDQuery;
  vHospedagem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_APARTAMENTO                        ');
    Query.SQL.Add(' set AP_STATUS = :status                      ');
    Query.SQL.Add(' where (AP_EMPRESA = :AP_EMPRESA) and         ');
    Query.SQL.Add('       (AP_ID = :AP_ID)                       ');
    Query.ParamByName('AP_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('AP_ID').AsInteger := pApto;
    vHospedagem := UclassHospedagem.RetornarHospedagemAP(pApto);
    if (vHospedagem > 0) then
      Query.ParamByName('status').AsString := 'O'
    else
      Query.ParamByName('status').AsString := 'L';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusAptoManutencao(pApto: integer);
var
  Query: TFDQuery;
  vHospedagem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_APARTAMENTO                        ');
    Query.SQL.Add(' set AP_STATUS = ''M''                        ');
    Query.SQL.Add(' where (AP_EMPRESA = :AP_EMPRESA) and         ');
    Query.SQL.Add('       (AP_ID = :AP_ID)                       ');
    Query.ParamByName('AP_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('AP_ID').AsInteger := pApto;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusFichaImpressao(pHospedagem, pCliente: integer);
var
  Query: TFDQuery;
  vHospedagem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_HOSP_HOSPEDE                       ');
    Query.SQL.Add(' set HHOS_IMPRESSO = ''S''                    ');
    Query.SQL.Add(' where (HHOS_EMPRESA = :HHOS_EMPRESA) and     ');
    Query.SQL.Add('       (HHOS_HOSPEDAGEM = :HHOS_HOSPEDAGEM)   ');

    if (pCliente > 0) then
    begin
      Query.SQL.Add('   and (HHOS_CLIENTE = :HHOS_CLIENTE)   ');
      Query.ParamByName('HHOS_CLIENTE').AsInteger := pCliente;
    end;

    Query.ParamByName('HHOS_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('HHOS_HOSPEDAGEM').AsInteger := pHospedagem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


// Financeiro
procedure AbrirListaMovCaixa(pAbertura: TParametro);
begin
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('id_origem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.Open();
end;

procedure FecharListaCaixa();
begin
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.Close;
end;

procedure MovimentarConta(pCaixa: integer; pEspecieMoeda, pTipo: string; pValor: Currency);
var
  objMovConta: TMovimentoCaixa;
begin
  objMovConta := TMovimentoCaixa.Create;
  try
    objMovConta.MovDebitoCredito := pTipo;
    objMovConta.MovEspecieMoeda := pEspecieMoeda;
    objMovConta.MovDtEmissao    := getDate;
    objMovConta.MovDtLancamento := getNow;
    objMovConta.MovValor        := pValor;
    objMovConta.MovCaixa        := pCaixa;
    objMovConta.MovCompensado   := 'S';
    objMovConta.MovDtCompensado := getDate;
    objMovConta.MovDtAgendado   := getDate;
    objMovConta.MovUsuario      := TGlobal.GetInstance.UsuId;
    if (pTipo = 'D') then
      objMovConta.MovHistorico    := 'MOVIMENTO REF TROCO DA HOSPEDAGEM: ' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString
    else
    begin
      if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS.AsInteger > 0) then
      begin
        objMovConta.MovHistorico := 'RECEBIDO EM ' + DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString + ' NA HOSPEDAGEM: ' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString; //'MOVIMENTO REF HOSPEDAGEM: ' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString ;
      end
      else
        objMovConta.MovHistorico := 'MOVIMENTO REF HOSPEDAGEM: ' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString ;
    end;
    objMovConta.MovStatus       := 'P';
    objMovConta.MovOrigem       := 'HOSPEDAGEM';
    objMovConta.MovIdOrigem     := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    objMovConta.MovPlanoConta   := DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS.AsInteger;
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(objMovConta, DMHospedagem.fdtrnsHospedagem);
  finally
    FreeAndNil(objMovConta);
  end;

//  vConta := UClassConta.RetornarDadosConta(pConta);
//  try
//    UClassPedidoVenda.LancarMovimentacaoPlanoContas(vConta.CntPlanoContas,
//                                                    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger,
//                                                    vIDMov,
//                                                    pDescMoeda,
//                                                    'MOV.CONTA',
//                                                    getDate,
//                                                    pValor);
//  finally
//    FreeAndNil(vConta);
//  end;
end;

procedure LancarValorEntrada(pValor: Currency; pSistema: string);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  vIdRecebimento: Integer;
begin
  if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString <> 'CH') then
    UClassHospedagem.MovimentarConta(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger,
                                     DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString,
                                     'C',
                                     pValor);

  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo            := 'DP';
    objRecebimento.RecStatus          := 'AB';
    objRecebimento.RecCliente         := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger;
    objRecebimento.RecVendedor        := 0;
    objRecebimento.RecDtEmissao       := getDate;
    objRecebimento.RecDtVencimento    := getDate;
    objRecebimento.RecDtLancamento    := getNow();
    objRecebimento.RecDocumento       := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString + '-' + DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
    objRecebimento.RecValor           := pValor;
    objRecebimento.RecPercComissao    := 0;
    objRecebimento.RecValorComissao   := 0;
    objRecebimento.RecValorDescCartao := 0;
    objRecebimento.RecAberto          := 'S';
    objRecebimento.RecUsuario         := TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem          := 'HOSPEDAGEM';
    objRecebimento.RecIdOrigem        := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    objRecebimento.RecObservacao      := 'RECEBIDO EM ' + DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString + ' NA HOSPEDAGEM: ' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
    objRecebimento.RecSistema         := pSistema;
    objRecebimento.RecPagoCartao      := 'N';
    objRecebimento.RecEspecieMoeda    := DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
    //objRecebimento.RecPlanoContas     := DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS.AsInteger;
    vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, DMHospedagem.fdtrnsHospedagem);
  finally
    FreeAndNil(objRecebimento);
  end;

  ObjRecebimentoItem := TRecebimentoItem.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjRecebimentoItem.RitRecebimento := vIdRecebimento;
    ObjRecebimentoItem.RitAcao := 'RC';
    ObjRecebimentoItem.RitDtAcao := getDate;
    ObjRecebimentoItem.RitDtLancamento := getNow;
    ObjRecebimentoItem.RitValor := pValor;
    ObjRecebimentoItem.RitHistorico := 'BAIXADO PELA VENDA: ' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
    ObjRecebimentoItem.RitOrigemMovimento := 'VENDA';
    ObjRecebimentoItem.RitOrigemNumero := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
    ObjRecebimentoItem.RitEspecieMoeda := DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
    // Lançar Baixa no Recebimento
    UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMHospedagem.fdtrnsHospedagem);
  finally
    FreeAndnil(ObjRecebimentoItem);
  end;
end;

procedure AbrirQueryListaRecebimentos(pHospedagem: integer);
begin
  DMHospedagem.fdqryLISTA_RECEBIMENTO.Close;
  DMHospedagem.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_RECEBIMENTO.ParamByName('rec_id_origem').AsInteger := pHospedagem;
  DMHospedagem.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure FecharQueryListaRecebimentos();
begin
  DMHospedagem.fdqryLISTA_RECEBIMENTO.Close;
end;

// Cheques
procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('id_origem').AsInteger := pAberturaItem.pInteger01;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;


procedure FecharQueryListaCheques();
begin
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

procedure LancarMovimentacaoContaBancaria(pBanco, pAgencia, pConta: string; pValor: Currency);
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := pBanco;
    ObjContaBancariaMov.CbcmBancoAgencia  := pAgencia;
    ObjContaBancariaMov.CbcmNumeroConta   := pConta;
    ObjContaBancariaMov.CbcmDebitoCredito := 'C';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := pValor;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := getDate;
    ObjContaBancariaMov.CbcmDtAgendado    := getDate;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'CREDITO REF HOSPEDAGEM: ' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'HOSPEDAGEM';
    ObjContaBancariaMov.CbcmIdOrigem      := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMHospedagem.fdtrnsHospedagem);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

procedure ExcluirFinanceiro();
var
  registro: TBookmark;
  vAberturaCheque: TParametro;
begin
  try
    if (DMHospedagem.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      UClassRecebimento.ExcluirRecebimentosGerados('HOSPEDAGEM',
                                                   DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger,
                                                   DMHospedagem.fdtrnsHospedagem);
    DMHospedagem.fdqryLISTA_RECEBIMENTO.Refresh;

    // Excluir Movimentação de Contas
    UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('HOSPEDAGEM', DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger, DMHospedagem.fdtrnsHospedagem);
    DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.Refresh;
    // Excluir Movimentação de Conta Bancaria
    UClassContaBancaria.ExcluirMovimentacaoContaBancaria('HOSPEDAGEM', DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger, DMHospedagem.fdtrnsHospedagem);

    // Excluir Movimentação de Plano de Contas
    UClassMovimentoConta.ExcluirMovimentacaoConta('HOSPEDAGEM', DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger, DMHospedagem.fdtrnsHospedagem);

    // Excluir Cheques
    if (DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        vAberturaCheque.pInteger01 := DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        vAberturaCheque.pTransacao := DMHospedagem.fdtrnsHospedagem;
        try
          UClassChequeRecebido.IniciarCadastro('E', vAberturaCheque);
        finally
          UClassChequeRecebido.FinalizarCadastro('CON', 'E');
        end;
        DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Next;
      end;
    end;
    DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

procedure GerarRecebimentosPravoPDV();
var
  objRecebimento: TRecebimento;
  vPercComissao: Currency;
begin
  DMHospedagem.fdmtbRECEBIMENTO.First;
  while not(DMHospedagem.fdmtbRECEBIMENTO.Eof) do
  begin
    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo            := 'DP';
      if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
        objRecebimento.RecStatus          := 'PC'
      else
        objRecebimento.RecStatus          := 'AB';
      objRecebimento.RecEspecieMoeda    := DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
      objRecebimento.RecCliente         := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger;
      objRecebimento.RecVendedor        := 0;
      objRecebimento.RecDtEmissao       := getDate;
      objRecebimento.RecDtVencimento    := DMHospedagem.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
      objRecebimento.RecDtLancamento    := getNow();
      objRecebimento.RecDocumento       := DMHospedagem.fdmtbRECEBIMENTOREC_DOCUMENTO.AsString + '-' + DMHospedagem.fdmtbRECEBIMENTOREC_SEQ.AsString;
      objRecebimento.RecValor           := DMHospedagem.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;
      objRecebimento.RecPercComissao    := 0;
      objRecebimento.RecValorComissao   := 0;
      objRecebimento.RecValorDescCartao := 0;
      objRecebimento.RecAberto          := 'S';
      objRecebimento.RecUsuario         := TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem          := 'HOSPEDAGEM';
      objRecebimento.RecIdOrigem        := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
      objRecebimento.RecObservacao      := 'INCLUSÃO DO REC. A PRAZO PELA HOSPEDAGEM:' + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
      objRecebimento.RecSistema         := 'S';
      objRecebimento.RecPlanoContas     :=  DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS.AsInteger;
      objRecebimento.RecContaCredito    := 0;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMHospedagem.fdtrnsHospedagem);
    finally
      FreeAndNil(objRecebimento);
    end;
    DMHospedagem.fdmtbRECEBIMENTO.Next;
  end;
end;

procedure GerarParcelasPDV(pParcelas, pDias: integer; pValor: Currency);
var
  vValorParcelado: Currency;
  I, vDias: Integer;
begin
  DMHospedagem.fdmtbRECEBIMENTO.EmptyDataSet;

  if (pValor > 0) then
  begin
    vValorParcelado := 0;
    vDias := 0;
    for I := 1 to pParcelas do
    begin
      vDias := vDias + pDias;
      DMHospedagem.fdmtbRECEBIMENTO.Insert;
      DMHospedagem.fdmtbRECEBIMENTOREC_SEQ.AsInteger := I;
      DMHospedagem.fdmtbRECEBIMENTOREC_DOCUMENTO.AsString := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
      DMHospedagem.fdmtbRECEBIMENTOREC_DIAS.AsInteger := vDias;
      DMHospedagem.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := getDate + vDias;
      // Se for a ultima parcela recebe o restante
      if (I = pParcelas) then
        DMHospedagem.fdmtbRECEBIMENTOREC_VALOR.AsCurrency := pValor - vValorParcelado
      else
        DMHospedagem.fdmtbRECEBIMENTOREC_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((pValor / pParcelas), 2);

      vValorParcelado := vValorParcelado + DMHospedagem.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;

      DMHospedagem.fdmtbRECEBIMENTO.Post;
    end;
  end;
end;

procedure AbrirQueryListaPeriodo;
begin
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.Close;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.ParamByName('data').AsDate := getDate;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.Open();
end;

procedure FecharQueryListaPeriodo;
begin
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.Close;
end;

//Relatório
procedure AbrirQueryRelatorioReserva(pStatus: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao, SqlPadraoH: String;
begin
  DMHospedagem.fdqryREL_RESERVA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMHospedagem.fdqryREL_RESERVA);
  DMHospedagem.fdqryREL_RESERVA.SQL.Clear;
  DMHospedagem.fdqryREL_RESERVA.SQL.Add(SqlPadrao);
  DMHospedagem.fdqryREL_RESERVA.SQL.Add(' where (tb_apartamento.ap_empresa = :ap_empresa )');

  //Status venda
  if (pStatus <> EmptyStr) then
    DMHospedagem.fdqryREL_RESERVA.SQL.Add(' and (tb_hospedagem.hos_status = ' + QuotedStr(pStatus) + ')' );

  DMHospedagem.fdqryREL_RESERVA.SQL.Add(' order by tb_hospedagem.hos_apartamento                                 ');

  DMHospedagem.fdqryREL_RESERVA.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryREL_RESERVA.ParamByName('data').AsDate := pDataInicial;
  DMHospedagem.fdqryREL_RESERVA.Open();

  //Hospedes
  DMHospedagem.fdqryREL_RESERVA_HOSP.Close;
  SqlPadraoH := TGlobal.GetInstance.RetornarCorpoSql(DMHospedagem.fdqryREL_RESERVA_HOSP);
  DMHospedagem.fdqryREL_RESERVA_HOSP.SQL.Clear;
  DMHospedagem.fdqryREL_RESERVA_HOSP.SQL.Add(SqlPadraoH);
  DMHospedagem.fdqryREL_RESERVA_HOSP.SQL.Add(' where (tb_hosp_hospede.hhos_empresa = :ap_empresa)');

  //Status venda
  if (pStatus <> EmptyStr) then
    DMHospedagem.fdqryREL_RESERVA_HOSP.SQL.Add(' and (tb_hospedagem.hos_status = ' + QuotedStr(pStatus) + ')' );

  DMHospedagem.fdqryREL_RESERVA_HOSP.SQL.Add(' order by tb_cliente.cli_rsocial_nome                                 ');

  DMHospedagem.fdqryREL_RESERVA_HOSP.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryREL_RESERVA_HOSP.Open();
end;

procedure AbrirQueryRelatorioHospedagem(pHospedagem: Integer; pDataInicio, pDataTermino: TDate; pOpcao: string);
begin
  DMHospedagem.fdmREL_HOSP_DIARIA.Close;
  DMHospedagem.fdmREL_HOSP_DIARIA.Open;
  DMHospedagem.fdmREL_HOSP_DIARIA.EmptyDataSet;

  DMHospedagem.fdmREL_HOSP_PRODUTO.Close;
  DMHospedagem.fdmREL_HOSP_PRODUTO.Open;
  DMHospedagem.fdmREL_HOSP_PRODUTO.EmptyDataSet;

  DMHospedagem.fdqryREL_HOSPEDAGEM.Close;
  DMHospedagem.fdqryREL_HOSPEDAGEM.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryREL_HOSPEDAGEM.ParamByName('hos_id').AsInteger := pHospedagem;
  DMHospedagem.fdqryREL_HOSPEDAGEM.Open();

  if ((pOpcao = 'T') or (pOpcao = 'C')) then
  begin
    DMHospedagem.fdqryREL_HOSP_PROD.Close;
    DMHospedagem.fdqryREL_HOSP_PROD.ParamByName('hprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagem.fdqryREL_HOSP_PROD.ParamByName('hprd_hospedagem').AsInteger := pHospedagem;
    DMHospedagem.fdqryREL_HOSP_PROD.Open();

    DMHospedagem.fdqryREL_HOSP_LIGACAO.Close;
    DMHospedagem.fdqryREL_HOSP_LIGACAO.ParamByName('hlig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagem.fdqryREL_HOSP_LIGACAO.ParamByName('hlig_hospedagem').AsInteger := pHospedagem;
    DMHospedagem.fdqryREL_HOSP_LIGACAO.Open();

    if (DMHospedagem.fdqryREL_HOSP_PROD.RecordCount > 0) then
      UClassHospedagem.GravarConsumoHospedagem;
  end;

  DMHospedagem.fdqryREL_HOSP_REC.Close;
  DMHospedagem.fdqryREL_HOSP_REC.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryREL_HOSP_REC.ParamByName('rec_id_origem').AsInteger := pHospedagem;
  DMHospedagem.fdqryREL_HOSP_REC.Open();

  if ((pOpcao = 'T') or (pOpcao = 'D')) then
  begin
    DMHospedagem.fdqryREL_HOSP_HSPD.Close;
    DMHospedagem.fdqryREL_HOSP_HSPD.ParamByName('hhos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagem.fdqryREL_HOSP_HSPD.ParamByName('hhos_hospedagem').AsInteger := pHospedagem;
    DMHospedagem.fdqryREL_HOSP_HSPD.Open();

    if (DMHospedagem.fdqryREL_HOSPEDAGEM.RecordCount > 0) then
      UClassHospedagem.AbrirQueryHospedagemTemporaria(DMHospedagem.fdqryREL_HOSPEDAGEMHOS_DT_INICIO.AsDateTime,
                                                      pDataTermino, //DMHospedagem.fdqryREL_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime,
                                                      DMHospedagem.fdqryREL_HOSPEDAGEMHOS_HR_INICIO.AsDateTime,
                                                      DMHospedagem.fdqryREL_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime);
  end;
end;

procedure AbrirQueryHospedagemTemporaria(pDataInicial, pDataFinal: TDate; pHoraInicial, pHoraFinal: TTime);
var
  vDataHoraF, vDataHoraI: TDateTime;
  vHoraF, vHoraI: TTime;
  vDataAtual: TDate;
  vVlrDiara, vTotalDiaria, vQtdeHosp: Currency;
begin
   vVlrDiara := 0;
   vTotalDiaria := 0;
   vQtdeHosp := 1;
   //pHoraFinal := 0;

   vHoraI := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_IN.AsDateTime;
   vHoraF := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT.AsDateTime;

   if (pDataFinal = 0) and (pHoraFinal = 0) then
   begin
     pDataFinal := getDate;
     pHoraFinal := GetTime;
   end;

   if (pHoraInicial >= vHoraI) then
     pDataInicial := pDataInicial + 1;

   if (pHoraFinal > vHoraF) then
     pDataFinal := pDataFinal + 1;

   if (pHoraFinal = 0) then
   begin
     pHoraFinal := GetTime;
     if (pHoraFinal > vHoraF) then
       pDataFinal := pDataFinal + 1;
   end;

   vDataAtual := pDataInicial;

   vVlrDiara := DMHospedagem.fdqryREL_HOSPEDAGEMHOS_VALOR_DIARIA.AsCurrency;

   repeat

     if (BuscaValoresDiaria('DIARIA', vDataAtual) > 0) then
       vVlrDiara := BuscaValoresDiaria('DIARIA',vDataAtual);

     if (BuscaValoresDiaria('HOSPEDES', vDataAtual) > 0) then
       vQtdeHosp := BuscaValoresDiaria('HOSPEDES', vDataAtual);

     DMHospedagem.fdmREL_HOSP_DIARIA.Insert;
       DMHospedagem.fdqryREL_HOSP_DIARIAHOSP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
       DMHospedagem.fdqryREL_HOSP_DIARIAHOSP_DATA.AsDateTime := vDataAtual;
       DMHospedagem.fdqryREL_HOSP_DIARIAHOSP_QTDE.AsCurrency := vQtdeHosp;
       DMHospedagem.fdqryREL_HOSP_DIARIAHOSP_VALOR_DIARIA.AsCurrency := vVlrDiara;
       DMHospedagem.fdqryREL_HOSP_DIARIAHOSP_VALOR_TOTAL.AsCurrency := vVlrDiara;
     DMHospedagem.fdmREL_HOSP_DIARIA.Post;

     vDataAtual := vDataAtual + 1;

   until (vDataAtual > pDataFinal);

  DMHospedagem.fdmREL_HOSP_DIARIA.Refresh;
  DMHospedagem.fdmREL_HOSP_DIARIA.First;
end;

procedure GravarConsumoHospedagem();
begin
  DMHospedagem.fdqryREL_HOSP_PROD.First;
  while not(DMHospedagem.fdqryREL_HOSP_PROD.Eof) do
  begin
    DMHospedagem.fdmREL_HOSP_PRODUTO.Insert;
      DMHospedagem.fdqryREL_HOSP_PRODUTOHPRD_HOSPEDAGEM.AsInteger := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_HOSPEDAGEM.AsInteger;
      DMHospedagem.fdqryREL_HOSP_PRODUTOHPRD_PRODUTO.AsInteger := DMHospedagem.fdqryREL_HOSP_PRODHPRD_PRODUTO.AsInteger;
      DMHospedagem.fdqryREL_HOSP_PRODUTOHPRD_UNIDADE.AsString := DMHospedagem.fdqryREL_HOSP_PRODHPRD_UNIDADE.AsString;
      DMHospedagem.fdqryREL_HOSP_PRODUTOPRD_DESCRICAO.AsString := DMHospedagem.fdqryREL_HOSP_PRODPRD_DESCRICAO.AsString;
      DMHospedagem.fdqryREL_HOSP_PRODUTOPGRU_DESCRICAO.AsString := DMHospedagem.fdqryREL_HOSP_PRODPGRU_DESCRICAO.AsString;
      DMHospedagem.fdqryREL_HOSP_PRODUTOHPRD_QUANTIDADE.AsCurrency := DMHospedagem.fdqryREL_HOSP_PRODHPRD_QUANTIDADE.AsCurrency;
      DMHospedagem.fdqryREL_HOSP_PRODUTOHPRD_VALOR_TOTAL.AsCurrency := DMHospedagem.fdqryREL_HOSP_PRODHPRD_VALOR_TOTAL.AsCurrency;
    DMHospedagem.fdmREL_HOSP_PRODUTO.Post;
    DMHospedagem.fdqryREL_HOSP_PROD.Next;
  end;
  DMHospedagem.fdmREL_HOSP_PRODUTO.Refresh;
end;

procedure FecharQueryRelatorioHospedagem;
begin
  DMHospedagem.fdqryREL_HOSPEDAGEM.Close;
  DMHospedagem.fdqryREL_HOSP_PROD.Close;
  DMHospedagem.fdqryREL_HOSP_REC.Close;
end;

procedure AbrirQueryListaApto;
begin
  DMHospedagem.fdqryLISTA_APTO.Close;
  DMHospedagem.fdqryLISTA_APTO.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_APTO.Open();
end;

procedure FecharQueryListaApto;
begin
  DMHospedagem.fdqryLISTA_APTO.Close;
end;

procedure ImprimirResumoHospedagem;
begin
  try
    Application.CreateForm(TfrmRelOpcaoHospedagem, frmRelOpcaoHospedagem);
    frmRelOpcaoHospedagem.vTipoImpressao := 'P';
    frmRelOpcaoHospedagem.ShowModal;
  finally
    FreeAndNil(frmRelOpcaoHospedagem);
  end;
end;

procedure AbrirQueryRelFichaHospede(pHospedagem, pCliente: Integer; pTipo: string);
begin
  DMHospedagem.fdqryREL_FICHA_HOSP.Close;
  DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Clear;
  if ((pTipo = 'I') or (pTipo = 'T')) then
  begin
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' select                                                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_apartamento,                                                         ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_dt_saida,                                                            ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_hospedagem,                                                       ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_data_chegada,                                                     ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_hora_chegada,                                                     ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_data_saida,                                                       ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_hora_saida,                                                       ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_dt_lancamento,                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_cliente,                                                          ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                           ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_cnpj_cpf,                                                               ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_ie_rg,                                                                  ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_endereco,                                                               ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_numero,                                                                 ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_bairro,                                                                 ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_complemento,                                                            ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_telefone,                                                               ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_cep,                                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cidade.cid_nome,                                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_estado.est_sigla,                                                                   ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_dt_nascimento,                                                          ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    coalesce(tb_cliente.cli_profissao, ''NAO INFORMADA'') as cli_profissao,                ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    coalesce(tb_cliente.cli_estado_civil, ''NAO INFORMADO'') as cli_estado_civil,          ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hosp_hospede.hhos_placa                                                             ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' from tb_hospedagem                                                                        ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   left outer join tb_hosp_hospede on (tb_hosp_hospede.hhos_empresa = tb_hospedagem.hos_empresa) and (tb_hosp_hospede.hhos_hospedagem = tb_hospedagem.hos_id) ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   left outer join tb_cliente on (tb_hosp_hospede.hhos_empresa = tb_cliente.cli_empresa) and (tb_hosp_hospede.hhos_cliente = tb_cliente.cli_id)               ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.cli_cidade)                                                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   left outer join tb_estado on (tb_estado.est_id = tb_cidade.cid_estado)                                                                                     ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' where                                                                                     ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   (                                                                                       ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('      (tb_hospedagem.hos_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )           ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   and                                                                                     ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('      (tb_hosp_hospede.hhos_hospedagem = ' + IntToStr(pHospedagem) + ' )                              ');

    if (pCliente > 0) then
      DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' and (tb_hosp_hospede.hhos_cliente = ' + IntToStr(pCliente) + ' )                        ')
    else
    begin
      DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('  and                                                                                      ');
      DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('     not (tb_hosp_hospede.hhos_cliente = tb_hospedagem.hos_cliente)                        ');
    end;

    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   )                                                                                       ');
  end;

  if (pTipo = 'T') then
  begin
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('                                                                                           ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' union                                                                                     ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('                                                                                           ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' select                                                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_apartamento,                                                         ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_dt_saida,                                                            ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_id,                                                                  ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_dt_chegada,                                                          ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_hr_chegada,                                                          ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_dt_saida,                                                            ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_hr_saida,                                                            ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_dt_lancamento,                                                       ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_cliente,                                                             ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                           ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_cnpj_cpf,                                                               ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_ie_rg,                                                                  ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_endereco,                                                               ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_numero,                                                                 ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_bairro,                                                                 ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_complemento,                                                            ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_telefone,                                                               ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_cep,                                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cidade.cid_nome,                                                                    ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_estado.est_sigla,                                                                   ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_cliente.cli_dt_nascimento,                                                          ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    coalesce(tb_cliente.cli_profissao, ''NAO INFORMADA'') as cli_profissao,                ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    coalesce(tb_cliente.cli_estado_civil, ''NAO INFORMADO'') as cli_estado_civil,          ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('    tb_hospedagem.hos_casal                                                                ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' from tb_hospedagem                                                                         ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_cliente.cli_id) ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.cli_cidade)                                                                ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   left outer join tb_estado on (tb_estado.est_id = tb_cidade.cid_estado)                                                                 ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add(' where                                                                                      ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   (                                                                                       ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('      (tb_hospedagem.hos_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   and                                                                                     ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('      (tb_hospedagem.hos_id = ' + IntToStr(pHospedagem) + ' )                              ');

//    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   and                                                                                     ');
//    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('      (tb_cliente.cli_tipo_pessoa <> ''J'')                                                ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('                                                                                           ');
    DMHospedagem.fdqryREL_FICHA_HOSP.SQL.Add('   )                                                                                       ');
  end;

  DMHospedagem.fdqryREL_FICHA_HOSP.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlficha.txt');
  DMHospedagem.fdqryREL_FICHA_HOSP.Open();
end;

//********************* HOSPEDAGEM VALORES
procedure AbrirQueryListaValores(pAbertura: TParametro);
begin
  DMHospedagem.fdqryLISTA_HOSP_VALORES.ParamByName('hosv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSP_VALORES.ParamByName('hosv_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryLISTA_HOSP_VALORES.Open();
  DMHospedagem.fdqryLISTA_HOSP_VALORES.Refresh;
end;

procedure FecharQueryListaValores;
begin
  DMHospedagem.fdqryLISTA_HOSP_VALORES.Close;
  if (DMHospedagem.fdtrnsHospedagem.Active) then
    DMHospedagem.fdtrnsHospedagem.Commit;
end;

procedure AbrirQueryValores(pAbertura: TParametro);
begin
  DMHospedagem.fdqryTB_HOSP_VALORES.Close;
  DMHospedagem.fdqryTB_HOSP_VALORES.ParamByName('hosv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryTB_HOSP_VALORES.ParamByName('hosv_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryTB_HOSP_VALORES.ParamByName('hosv_data_valor').AsDate := pAbertura.pData01;
  DMHospedagem.fdqryTB_HOSP_VALORES.Open;
end;

procedure FinalizarCadastroValores(Botao, Acao: string);
var
  vProdID, vProdNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vProdID := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsString;
    vProdNome := DMHospedagem.fdqryTB_HOSP_VALORESHOSV_DATA_VALOR.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMHospedagem.fdqryTB_HOSP_VALORES.State in [dsEdit, dsInsert]) then
        DMHospedagem.fdqryTB_HOSP_VALORES.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMHospedagem.fdqryTB_HOSP_VALORES.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMHospedagem.fdqryTB_HOSP_VALORES;
      UClassAuditoria.AuditarQuery('TB_HOSP_VALORES', 'VALORES DIARIAS', vProdID, vProdNome, Acao, getNow, QryAnteriorProd, QryNovoProd, DMHospedagem.fdtrnsHospedagem, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMHospedagem.fdqryTB_HOSP_VALORES.State in [dsEdit]) then
      DMHospedagem.fdqryTB_HOSP_VALORES.Cancel;
  end;
  DMHospedagem.fdqryTB_HOSP_VALORES.Close;
end;

procedure IniciarCadastroValores(Acao: string; pAbertura: TParametro);
begin
  DMHospedagem.fdqryTB_HOSP_VALORES.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryValores(pAbertura);

    // 2 - Incluir o novo registro
    DMHospedagem.fdqryTB_HOSP_VALORES.Insert;

    // 3 - Buscar o ultimo sequencial
    DMHospedagem.fdqryTB_HOSP_VALORESHOSV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagem.fdqryTB_HOSP_VALORESHOSV_HOSPEDAGEM.AsInteger := pAbertura.pInteger01;
    DMHospedagem.fdqryTB_HOSP_VALORESHOSV_DATA_VALOR.AsDateTime := getDate;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryValores(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMHospedagem.fdqryTB_HOSP_VALORES.Edit;

    // Copiar Query para Auditar
    QryAnteriorProd := TFDQuery.Create(nil);
    QryAnteriorProd.Connection := DMBase.fdconBase;
    QryAnteriorProd.Transaction := DMHospedagem.fdtrnsHospedagem;
    QryAnteriorProd.Close;
    QryAnteriorProd.SQL.Clear;
    QryAnteriorProd.SQL.Text := DMHospedagem.fdqryTB_HOSP_VALORES.SQL.Text;
    QryAnteriorProd.ParamByName('hospv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorProd.ParamByName('hospv_hospedagem').AsInteger := pAbertura.pInteger01;
    QryAnteriorProd.ParamByName('hospv_data_valor').AsDate := pAbertura.pData01;
    QryAnteriorProd.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryValores(pAbertura);
  end;
end;

//Configuracao
procedure AbrirQueryConfig;
begin
  DMHospedagem.fdqryTB_HOSP_CONFIG.Close;
  DMHospedagem.fdqryTB_HOSP_CONFIG.ParamByName('hspc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryTB_HOSP_CONFIG.Open();
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassHospedagem.AbrirQueryConfig;
  // Se não encontrar registro inclui um registro de configuração
  if (DMHospedagem.fdqryTB_HOSP_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMHospedagem.fdqryTB_HOSP_CONFIG.Insert;
    DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMHospedagem.fdqryTB_HOSP_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMHospedagem.fdtrnsHospedagem;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMHospedagem.fdqryTB_HOSP_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('hspc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMHospedagem.fdqryTB_HOSP_CONFIG;
    UClassAuditoria.AuditarQuery('TB_HOSP_CONFIG', 'HOSPEDAGEM CONFIG', DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMPRESA.AsString, 'CONFIGURACAO HOSPEDAGEM', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMHospedagem.fdtrnsHospedagem, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMHospedagem.fdqryTB_HOSP_CONFIG.State in [dsEdit, dsInsert]) then
    DMHospedagem.fdqryTB_HOSP_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMHospedagem.fdtrnsHospedagem.Active) then
      DMHospedagem.fdtrnsHospedagem.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMHospedagem.fdqryTB_HOSP_CONFIG.State in [dsEdit]) then
      DMHospedagem.fdqryTB_HOSP_CONFIG.Cancel;
    if (DMHospedagem.fdtrnsHospedagem.Active) then
      DMHospedagem.fdtrnsHospedagem.Rollback;
  end;
  DMHospedagem.fdqryTB_HOSP_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

function CalcularValorDiaria(pDataInicial, pDataFinal: TDate; pHoraInicial, pHoraFinal: TTime): Currency;
var
  vDataHoraF, vDataHoraI: TDateTime;
  vHoraF, vHoraI: TTime;
  vDataAtual: TDate;
  vVlrDiara, vTotalDiaria: Currency;
begin
   vVlrDiara := 0;
   vTotalDiaria := 0;
   vHoraI := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_IN.AsDateTime;
   vHoraF := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT.AsDateTime;

   if (pHoraInicial >= vHoraI) then
     pDataInicial := pDataInicial + 1;

   if (pHoraFinal > vHoraF) then
     pDataFinal := pDataFinal + 1;

   vDataAtual := pDataInicial;

   vVlrDiara := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA.AsCurrency;

   repeat

     if (BuscaValoresDiaria('DIARIA', vDataAtual) > 0) then
       vVlrDiara := BuscaValoresDiaria('DIARIA', vDataAtual);

     vTotalDiaria := vTotalDiaria + vVlrDiara;

     vDataAtual := vDataAtual + 1;

   until (vDataAtual > pDataFinal);

   Result := vTotalDiaria;
end;

function BuscaValoresDiaria(pTipo: string; pData: TDate): Currency;
begin
  Result := 0;
  If (DMHospedagem.fdqryLISTA_HOSP_VALORES.Locate('HOSV_DATA_VALOR', pData,[])) then
  begin
    if (pTipo = 'DIARIA') then
      Result := DMHospedagem.fdqryLISTA_HOSP_VALORESHOSV_NOVO_VALOR.AsCurrency;

    if (pTipo = 'HOSPEDES') then
      Result := DMHospedagem.fdqryLISTA_HOSP_VALORESHOSV_QTDE_HOSPEDE.AsCurrency;
  end
  else
  begin
    if (pTipo = 'HOSPEDES') then
      Result := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_QTDE_HOSPEDE.AsCurrency;
  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vPrecoCusto: Currency;
  ObjMovConta: TMovimentoConta;
begin
  vPrecoCusto := 0;
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E') or (pAcao = 'T') then
  begin
    if (pAcao = 'C') then
    begin
      UClassProduto.ExcluirMovimentacaoEstoque('HOSP',
                                               DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger,
                                               0,
                                               DMHospedagem.fdtrnsHospedagem);
    end
    else
    begin
      UClassProduto.ExcluirMovimentacaoEstoque('HOSP',
                                               DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger,
                                               DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_SEQUENCIA.AsInteger,
                                               DMHospedagem.fdtrnsHospedagem);
    end;
  end;

  // Se for igual a EXCLUI não processa
  if ((pAcao <> 'E') and (pAcao <> 'C'))  then
  begin
//    DMHospedagem.fdqryLISTA_HOSP_PRODUTO.DisableControls;
//    try
//      DMHospedagem.fdqryLISTA_HOSP_PRODUTO.First;
//      while not(DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Eof) do
//      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'HOSP';
          objProdutoMov.PrdmOrigemNumero     := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_HOSPEDAGEM.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_QUANTIDADE.AsFloat;
          objProdutoMov.PrdmDtLancamento     := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_DATA.AsDateTime;
          objProdutoMov.PrdmOrigemItem       := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_SEQUENCIA.AsInteger;

          if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') or (pAcao = 'T') then
          begin
            objProdutoMov.PrdmDtMovimento      := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_DATA.AsDateTime;
            objProdutoMov.PrdmTipo             := 'SAI';
            objProdutoMov.PrdmHistorico        := 'SAÍDA REF A HOSPEDAGEM: '+ DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_HOSPEDAGEM.AsString;
          end;
          // Se for Cancelamento
          if (pAcao = 'C') then
          begin
            objProdutoMov.PrdmDtMovimento      := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_DATA.AsDateTime;
            objProdutoMov.PrdmTipo           := 'ENT';
            objProdutoMov.PrdmHistorico      := 'ENTRADA REF AO CANC DA HOSPEDAGEM: '+ DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_HOSPEDAGEM.AsString;
          end;
          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMHospedagem.fdtrnsHospedagem);
          // Lançar Movimento Plano de Contas
          if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') or (pAcao = 'T') then
          begin
            vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
          end;
        finally
          FreeAndNil(objProdutoMov);
        end;
//        DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Next;
//      end;
//    finally
//      DMHospedagem.fdqryLISTA_HOSP_PRODUTO.EnableControls;
//    end;
  end;
end;

//Relatorios
procedure AbrirQueryRelProdutoVendido(pStatus, pGrupo: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMHospedagem.fdqryREL_PROD_VENDIDOS.Close;
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Clear;

  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  with recursive n as (                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      select                                                               ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          tb_hosp_produto.hprd_produto as n1,                              ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          tb_produto.prd_descricao as n2,                                  ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          cast(tb_hosp_produto.hprd_dt_lancamento as date) as n3,          ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          sum(coalesce(tb_hosp_produto.hprd_quantidade, 0))  as n4,        ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          sum(coalesce(tb_hosp_produto.hprd_valor_total, 0)) as n5         ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      from tb_hosp_produto                                                 ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         left outer join tb_hospedagem on (tb_hospedagem.hos_empresa = tb_hosp_produto.hprd_empresa) and (tb_hospedagem.hos_id = tb_hosp_produto.hprd_hospedagem) ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         left outer join tb_produto on (tb_hosp_produto.hprd_empresa = tb_produto.prd_empresa) and (tb_hosp_produto.hprd_produto = tb_produto.prd_id)             ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      where                                                                ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         (                                                                 ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                           (tb_hosp_produto.hprd_empresa = :hprd_empresa)                  ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         and                                                               ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                           (tb_hosp_produto.hprd_dt_lancamento between :datainicial and :datafinal) ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         and                                                               ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                           (tb_hospedagem.hos_status <> ''C'')                             ');

  if (pStatus <> EmptyStr)  then
  begin
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  and                                                                                   ');
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('    (tb_hospedagem.hos_status = ' + QuotedStr(pStatus) +         ')                     ');
  end;

  if (pGrupo <> EmptyStr)  then
  begin
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  and                                                                                   ');
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('    (tb_produto.prd_grupo = ' + QuotedStr(pGrupo) +              ')                     ');
  end;

  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         )                                                                ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      group by 1, 2, 3                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                                                                                          ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('        union all                                                                         ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                                                                                          ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      select                                                              ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          tb_orcamento_item.orci_produto as n1,                           ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          tb_produto.prd_descricao as n2,                                 ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          cast(tb_orcamento.orc_dt_lancamento as date) as n3,             ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          sum(coalesce(tb_orcamento_item.orci_quantidade, 0))  as n4,     ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          sum(coalesce(tb_orcamento_item.orci_valor_total, 0)) as n5      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      from tb_orcamento_item                                              ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         left outer join tb_orcamento on (tb_orcamento.orc_empresa = tb_orcamento_item.orci_empresa) and (tb_orcamento.orc_id = tb_orcamento_item.orci_orcamento) ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)         ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      where                                                               ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         (                                                                ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                           (tb_orcamento_item.orci_empresa = :hprd_empresa)               ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         and                                                              ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                           (tb_orcamento.orc_dt_lancamento between :datainicial and :datafinal) ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         and                                                              ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                           (tb_orcamento.orc_status <> ''C'')                             ');

  if (pStatus <> EmptyStr)  then
  begin
    if (pStatus = 'O')  then
    begin
      DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  and                                                                                   ');
      DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('    (tb_orcamento.orc_status = ''D'')                                                   ');
    end
    else
    if (pStatus = 'F')  then
    begin
      DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  and                                                                                   ');
      DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('    ((tb_orcamento.orc_status = ''F'') or (tb_orcamento.orc_status = ''I''))            ');
    end;
  end;

  if (pGrupo <> EmptyStr)  then
  begin
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  and                                                                                   ');
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('    (tb_produto.prd_grupo = ' + QuotedStr(pGrupo) +              ')                     ');
  end;

  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         )                                                                ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                      group by 1, 2, 3                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('        order by 3, 2                                                                     ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       )                                                                                  ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  select                                                                                  ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       (n.n1) as hprd_produto,                                                            ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       (n.n2) as prd_descricao,                                                           ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       (n.n3) as hos_dt_termino,                                                          ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       sum(n.n4) as hprd_quantidade,                                                      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       sum(n.n5) as hprd_valor_total                                                      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  from n                                                                                  ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  group by hprd_produto, prd_descricao, hos_dt_termino                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  order by hos_dt_termino, prd_descricao                                                  ');

  DMHospedagem.fdqryREL_PROD_VENDIDOS.ParamByName('hprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryREL_PROD_VENDIDOS.ParamByName('datainicial').AsDate := pDataInicial;
  DMHospedagem.fdqryREL_PROD_VENDIDOS.ParamByName('datafinal').AsDate := pDataFinal;

  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlvendidos.txt');

  DMHospedagem.fdqryREL_PROD_VENDIDOS.Open();
end;

procedure AbrirQueryRelProdutoVendidoPorHora(pGrupo: string; pDataInicial, pDataFinal: TDateTime);
var
  SqlPadrao: String;
begin
  DMHospedagem.fdqryREL_PROD_VENDIDOS.Close;
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Clear;
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add(' with recursive n as (                                                                                         ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     select                                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         tb_hosp_produto.hprd_produto as n1,                                                   ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         tb_produto.prd_descricao as n2,                                                       ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         cast(tb_hosp_produto.hprd_dt_lancamento as date) as n3,                               ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         sum(coalesce(tb_hosp_produto.hprd_quantidade, 0))  as n4,                             ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         sum(coalesce(tb_hosp_produto.hprd_valor_total, 0)) as n5                              ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     from tb_hosp_produto                                                                      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        left outer join tb_hospedagem on (tb_hospedagem.hos_empresa = tb_hosp_produto.hprd_empresa) and (tb_hospedagem.hos_id = tb_hosp_produto.hprd_hospedagem) ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        left outer join tb_produto on (tb_hosp_produto.hprd_empresa = tb_produto.prd_empresa) and (tb_hosp_produto.hprd_produto = tb_produto.prd_id)             ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     where                                                                                     ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        (                                                                                      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          (tb_hosp_produto.hprd_empresa = :hprd_empresa)                                       ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        and                                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          (tb_hosp_produto.hprd_dt_lancamento between :datainicial and :datafinal)             ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        and                                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          (tb_hospedagem.hos_status <> ''C'')                                                  ');

  if (pGrupo <> EmptyStr)  then
  begin
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  and                                                               ');
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('    (tb_produto.prd_grupo = ' + QuotedStr(pGrupo) +              ') ');
  end;

  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        )                                                                                      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     group by 1, 2, 3                                                                          ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       union all                                                                                               ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     select                                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         tb_orcamento_item.orci_produto as n1,                                                 ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         tb_produto.prd_descricao as n2,                                                       ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         cast(tb_orcamento.orc_dt_lancamento as date) as n3,                                   ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         sum(coalesce(tb_orcamento_item.orci_quantidade, 0))  as n4,                           ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                         sum(coalesce(tb_orcamento_item.orci_valor_total, 0)) as n5                            ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     from tb_orcamento_item                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        left outer join tb_orcamento on (tb_orcamento.orc_empresa = tb_orcamento_item.orci_empresa) and (tb_orcamento.orc_id = tb_orcamento_item.orci_orcamento) ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)         ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     where                                                                                     ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        (                                                                                      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          (tb_orcamento_item.orci_empresa = :hprd_empresa)                                     ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        and                                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          (tb_orcamento.orc_dt_lancamento between :datainicial and :datafinal)                 ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        and                                                                                    ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                          (tb_orcamento.orc_status <> ''C'')                                                   ');

  if (pGrupo <> EmptyStr)  then
  begin
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('  and                                                               ');
    DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('    (tb_produto.prd_grupo = ' + QuotedStr(pGrupo) +              ') ');
  end;

  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                        )                                                                                      ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('                     group by 1, 2, 3                                                                          ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('       order by 3, 2                                                                                           ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('      )                                                                                                        ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add(' select                                                                                                        ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('      (n.n1) as hprd_produto,                                                                                  ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('      (n.n2) as prd_descricao,                                                                                 ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('      (n.n3) as hos_dt_termino,                                                                                ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('      sum(n.n4) as hprd_quantidade,                                                                            ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add('      sum(n.n5) as hprd_valor_total                                                                            ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add(' from n                                                                                                        ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add(' group by hprd_produto, prd_descricao, hos_dt_termino                                                          ');
  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.Add(' order by hos_dt_termino, prd_descricao;                                                                       ');

  DMHospedagem.fdqryREL_PROD_VENDIDOS.ParamByName('hprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryREL_PROD_VENDIDOS.ParamByName('datainicial').AsDateTime := pDataInicial;
  DMHospedagem.fdqryREL_PROD_VENDIDOS.ParamByName('datafinal').AsDateTime := pDataFinal;

  DMHospedagem.fdqryREL_PROD_VENDIDOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlvendidos.txt');

  DMHospedagem.fdqryREL_PROD_VENDIDOS.Open();
end;

procedure AbrirListaDatasReservadas(pAbertura: TParametro);
begin
  DMHospedagem.fdqryLISTA_RESERVADO.Close;
  DMHospedagem.fdqryLISTA_RESERVADO.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_RESERVADO.ParamByName('ap_id').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryLISTA_RESERVADO.Open();
end;

procedure FecharListaDatasReservadas();
begin
  DMHospedagem.fdqryLISTA_RESERVADO.Close;
end;

//Ligaçoes
procedure LerArquivoLigacoesEfetuadas;
var
  vHint: THintWindow;
  vLinha, vApto, vTipo: string;
  nreg, i: integer;
  var arq: TextFile;
  Query: TFDQuery;
  vDataLig, vDtChegada, vDtSaida, vData, vHora: TDateTime;
begin
  try
    if not FileExists(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO_LIGACAO.AsString) then
    begin
      raise Exception.Create('Caminho do arquivo de Ligações não configurado.');
    end;
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE. IMPORTANDO AS LIGAÇÕES...', 100);
    AssignFile(arq, DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO_LIGACAO.AsString);
    Reset(arq); { abre o arquivo texto para leitura }
    nreg := 0;
    while (not Eof(arq)) do { enquanto não atingir a marca de final de arquivo }
    begin
      Readln(arq, vLinha); { lê uma linha, com os dados de um aluno, do arquivo }

      nreg := nreg + 1;

      vTipo := Trim(Copy(vLinha, 55, 01));
      vApto := Trim(Copy(vLinha, 01, 05));

      if not(vApto = EmptyStr) then
      begin
        vData := StrToDate(Copy(vLinha, 6, 8));
        vHora := StrToTime(Copy(vLinha, 14, 5));
        vDataLig := vData + vHora;
        vDtChegada := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_CHEGADA.AsDateTime + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_CHEGADA.AsDateTime;
        vDtSaida := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime + DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_SAIDA.AsDateTime;
      end;

      if
        (vTipo = 'O') and
        (vApto = DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsString) and
        (vApto = DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsString) and
        ((vDataLig >= vDtChegada) and (vDataLig <= vDtSaida))
      then
      begin
        Query := TFDQuery.Create(nil);
        try
          Query.Connection := DMBase.fdconBase;
          Query.Transaction := DMHospedagem.fdtrnsHospedagem;
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' update or insert into TB_HOSP_LIGACOES (HLIG_EMPRESA,       ');
          Query.SQL.Add('                                         HLIG_HOSPEDAGEM,    ');
          Query.SQL.Add('                                         HLIG_APTO,          ');
          Query.SQL.Add('                                         HLIG_DATA,          ');
          Query.SQL.Add('                                         HLIG_HORA,          ');
          Query.SQL.Add('                                         HLIG_DURACAO,       ');
          Query.SQL.Add('                                         HLIG_TELEFONE,      ');
          Query.SQL.Add('                                         HLIG_VALOR)         ');
          Query.SQL.Add('                                 values (:HLIG_EMPRESA,      ');
          Query.SQL.Add('                                         :HLIG_HOSPEDAGEM,   ');
          Query.SQL.Add('                                         :HLIG_APTO,         ');
          Query.SQL.Add('                                         :HLIG_DATA,         ');
          Query.SQL.Add('                                         :HLIG_HORA,         ');
          Query.SQL.Add('                                         :HLIG_DURACAO,      ');
          Query.SQL.Add('                                         :HLIG_TELEFONE,     ');
          Query.SQL.Add('                                         :HLIG_VALOR)        ');
          Query.SQL.Add('                               matching (HLIG_EMPRESA,       ');
          Query.SQL.Add('                                         HLIG_HOSPEDAGEM,    ');
          Query.SQL.Add('                                         HLIG_APTO,          ');
          Query.SQL.Add('                                         HLIG_DATA,          ');
          Query.SQL.Add('                                         HLIG_HORA)          ');

          // Prencher Parametros
          Query.ParamByName('HLIG_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
          Query.ParamByName('HLIG_HOSPEDAGEM').AsInteger := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
          Query.ParamByName('HLIG_APTO').AsString        := Trim(Copy(vLinha, 1, 5)); { recupera apartamento - Ramal}
          Query.ParamByName('HLIG_DATA').AsDate          := vData;
          Query.ParamByName('HLIG_HORA').AsTime          := vHora;
          Query.ParamByName('HLIG_DURACAO').AsString     := Copy(vLinha, 19, 8); { recupera apartamento - Duração}
          Query.ParamByName('HLIG_TELEFONE').AsString    := Copy(vLinha, 27, 15); { recupera apartamento - Telefone}
          Query.ParamByName('HLIG_VALOR').AsCurrency     := StrToFloat(Trim(Copy(vLinha, 43, 12))); { recupera apartamento - Valor}
          Query.ExecSQL;
          Query.Close;
          if (DMHospedagem.fdtrnsHospedagem.Active) then
            DMHospedagem.fdtrnsHospedagem.Commit;
        finally
          FreeAndNil(Query);
        end;
      end;

      if (StrToIntDef(vApto, 0) >= 600) then
        delete(vLinha, 1, i);
    end;
  finally
    CloseFile(arq);
    FreeAndNil(vHint);
    DMHospedagem.fdqryLISTA_HOSP_LIGACAO.Refresh;
  end;
end;

procedure AbrirQueryListaLigacoes(pAbertura: TParametro);
begin
  DMHospedagem.fdqryLISTA_HOSP_LIGACAO.Close();
  DMHospedagem.fdqryLISTA_HOSP_LIGACAO.ParamByName('hlig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_HOSP_LIGACAO.ParamByName('hlig_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagem.fdqryLISTA_HOSP_LIGACAO.Open();
end;

procedure FecharQueryListaLigacoes();
begin
  DMHospedagem.fdqryLISTA_HOSP_LIGACAO.Close;
  if (DMHospedagem.fdtrnsHospedagem.Active) then
    DMHospedagem.fdtrnsHospedagem.Commit;
end;

//Iniciando Caixa
function VerificaSeDiaIniciado(pCaixa: integer): TIniciarDia;
var
  Query: TFDQuery;
  vDiaAberto: TIniciarDia;
begin
  vDiaAberto := TIniciarDia.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1                                              ');
    Query.SQL.Add('   tb_fechamento_cx_fin.fcx_dt_fechamento                   ');
    Query.SQL.Add('from tb_fechamento_cx_fin                                   ');
    Query.SQL.Add('where                                                       ');
    Query.SQL.Add('  (                                                         ');
    Query.SQL.Add('     (tb_fechamento_cx_fin.fcx_empresa = :fcx_empresa)      ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('     (tb_fechamento_cx_fin.fcx_status <> ''C'')             ');
    Query.SQL.Add('  )                                                         ');
    Query.SQL.Add('order by tb_fechamento_cx_fin.fcx_dt_fechamento desc        ');
    Query.ParamByName('fcx_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    if (Query.RecordCount > 0) then
      vDiaAberto.DtCaixa := Query.FieldByName('fcx_dt_fechamento').AsDateTime
    else
      vDiaAberto.DtCaixa := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vDiaAberto;
end;

procedure IncluirInicioDia(pCaixa: Integer; pDataMovimento: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_FECHAMENTO_CAIXA_INICIAR (FCXI_EMPRESA,            ');
    Query.SQL.Add('                                                    FCXI_CAIXA,              ');
    Query.SQL.Add('                                                    FCXI_DT_MOVIMENTO,       ');
    Query.SQL.Add('                                                    FCXI_FINALIZADO,         ');
    Query.SQL.Add('                                                    FCXI_ID)                 ');
    Query.SQL.Add(' values (:FCXI_EMPRESA,                                                      ');
    Query.SQL.Add('         :FCXI_CAIXA,                                                        ');
    Query.SQL.Add('         :FCXI_DT_MOVIMENTO,                                                 ');
    Query.SQL.Add('         :FCXI_FINALIZADO,                                                   ');
    Query.SQL.Add('         :FCXI_ID)                                                           ');
    Query.SQL.Add(' matching (FCXI_EMPRESA, FCXI_CAIXA)                                         ');
    // Prencher Parametros
    Query.ParamByName('FCXI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCXI_CAIXA').AsInteger     := pCaixa;
    Query.ParamByName('FCXI_DT_MOVIMENTO').AsDate := pDataMovimento;
    Query.ParamByName('FCXI_FINALIZADO').AsString := 'N';
    Query.ParamByName('FCXI_ID').AsInteger        := TGlobal.GetInstance.proximoID('TB_FECHAMENTO_CX_FIN');
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure DeletarInicioDia(pCaixa: Integer; pDataMovimento: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_FECHAMENTO_CAIXA_INICIAR        ');
    Query.SQL.Add(' where (FCXI_EMPRESA = :FCXI_EMPRESA) and       ');
    Query.SQL.Add('       (FCXI_CAIXA = :FCXI_CAIXA) and           ');
    Query.SQL.Add('       (FCXI_DT_MOVIMENTO = :FCXI_DT_MOVIMENTO) ');
    // Prencher Parametros
    Query.ParamByName('FCXI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCXI_CAIXA').AsInteger     := pCaixa;
    Query.ParamByName('FCXI_DT_MOVIMENTO').AsDate := pDataMovimento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Finalizar
procedure AbrirListaFormaPagto();
begin
  DMHospedagem.fdqryLISTA_FORMA_PGTO.Close;
  DMHospedagem.fdqryLISTA_FORMA_PGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagem.fdqryLISTA_FORMA_PGTO.Open;
end;

procedure AtualizarPrevisaoSaida();
var
  Query, QuerySel: TFDQuery;
begin
  QuerySel := TFDQuery.Create(nil);
  Query := TFDQuery.Create(nil);
  try
    QuerySel.Connection := DMBase.fdconBase;
    QuerySel.Transaction := DMHospedagem.fdtrnsHospedagem;

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMHospedagem.fdtrnsHospedagem;

    QuerySel.Close;
    QuerySel.SQL.Clear;
    QuerySel.SQL.Add(' select                                                                                                 ');
    QuerySel.SQL.Add('     tb_hospedagem.hos_id                                                                               ');
    QuerySel.SQL.Add(' from tb_apartamento                                                                                    ');
    QuerySel.SQL.Add('    left outer join tb_hospedagem on (tb_apartamento.ap_empresa = tb_hospedagem.hos_empresa) and        ');
    QuerySel.SQL.Add('                                     (tb_apartamento.ap_id = tb_hospedagem.hos_apartamento) and         ');
    QuerySel.SQL.Add('                                     ((current_date > tb_hospedagem.hos_dt_saida) and                   ');
    QuerySel.SQL.Add('                                     (tb_hospedagem.hos_dt_termino is null))                            ');
    QuerySel.SQL.Add(' where                                                                                                  ');
    QuerySel.SQL.Add('    ((tb_apartamento.ap_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )                         ');
    QuerySel.SQL.Add('     and                                                                                                ');
    QuerySel.SQL.Add('       not(tb_hospedagem.hos_dt_saida is null))                                                         ');
    QuerySel.Open();
    if (QuerySel.RecordCount > 0) then
    begin
      QuerySel.Last;
      QuerySel.First;
      while not (QuerySel.Eof) do
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update TB_HOSPEDAGEM                    ');
        Query.SQL.Add(' set                                     ');
        Query.SQL.Add('     HOS_DT_SAIDA = current_date         ');
        Query.SQL.Add(' where (HOS_EMPRESA = :HOS_EMPRESA) and  ');
        Query.SQL.Add('       (HOS_ID = :HOS_ID)                ');
        // Prencher Parametros
        Query.ParamByName('HOS_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('HOS_ID').AsInteger      := QuerySel.FieldByName('hos_id').AsInteger;
        Query.ExecSQL;

        QuerySel.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  end;
end;
end.
