unit UClassRecebimento;

interface

uses UClassGlobal, UDMRecebimento, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
     Forms, Vcl.Dialogs, Vcl.Controls, UDMPlanoContas, UClassPlanoContas,
  UClassNaturezaOperacao, UClassMovContaRealizado, ACBrBoleto;

Type
  TRecebimento = Class
  Protected
    FRecId              : Integer;
    FRecEmpresa         : Integer;
    FRecTipo            : String;
    FRecStatus          : String;
    FRecCliente         : Integer;
    FRecDtEmissao       : TDate;
    FRecDtVencimento    : TDate;
    FRecDtEmissaoIni    : TDate;
    FRecDtVenctoIni     : TDate;
    FRecDtEmissaoFinal  : TDate;
    FRecDtVenctoFinal   : TDate;
    FRecDtLancamento    : TDate;
    FRecDocumento       : String;
    FRecValor           : Currency;
    FRecValorDesconto   : Currency;
    FRecValorDescCartao : Currency;
    FRecValorAcrescimo  : Currency;
    FRecPercComissao    : Currency;
    FRecValorComissao   : Currency;
    FRecVendedor        : Integer;
    FRecPercComissaoSup : Currency;
    FRecValorComissaoSup: Currency;
    FRecSupervisor      : Integer;
    FRecUsuario         : Integer;
    FRecAberto          : String;
    FRecObservacao      : String;
    FRecOrigem          : String;
    FRecIdOrigem        : Integer;
    FRecSistema         : String;
    FRecPagoCartao      : String;
    FRecBoleto          : String;
    FRecBoletoAntecipado: String;
    FRecEspecieMoeda    : String;
    FRecCaixa           : Integer;
    FRecPlanoContas     : Integer;
    FRecContaDebito     : Integer;
    FRecContaCredito    : Integer;
    FRecNossoNumero     : Integer;
    FRecValorTotal      : Currency;
    FRecValorJuros      : Currency;
    FRecValorMulta      : Currency;
    FRecValorAberto     : Currency;
    FRecCobrarJuros     : String;
    FRecFormaPagto      : Integer;
  Published
    property RecId             : Integer read FRecId             write FRecId             ;
    property RecEmpresa        : Integer read FRecEmpresa        write FRecEmpresa        ;
    property RecTipo           : string  read FRecTipo           write FRecTipo           ;
    property RecStatus         : string  read FRecStatus         write FRecStatus         ;
    property RecCliente        : Integer read FRecCliente        write FRecCliente        ;
    property RecDtEmissao      : TDate   read FRecDtEmissao      write FRecDtEmissao      ;
    property RecDtVencimento   : TDate   read FRecDtVencimento   write FRecDtVencimento   ;
    property RecDtEmissaoIni   : TDate   read FRecDtEmissaoIni   write FRecDtEmissaoIni   ;
    property RecDtEmissaoFinal : TDate   read FRecDtEmissaoFinal write FRecDtEmissaoFinal ;
    property RecDtVenctoIni    : TDate   read FRecDtVenctoIni    write FRecDtVenctoIni    ;
    property RecDtVenctoFinal  : TDate   read FRecDtVenctoFinal  write FRecDtVenctoFinal  ;
    property RecDtLancamento   : TDate   read FRecDtLancamento   write FRecDtLancamento   ;
    property RecDocumento      : string  read FRecDocumento      write FRecDocumento      ;
    property RecValor          : Currency    read FRecValor            write FRecValor           ;
    property RecValorDesconto  : Currency    read FRecValorDesconto    write FRecValorDesconto   ;
    property RecValorDescCartao: Currency    read FRecValorDescCartao  write FRecValorDescCartao ;
    property RecValorAcrescimo : Currency    read FRecValorAcrescimo   write FRecValorAcrescimo  ;
    property RecPercComissao   : Currency    read FRecPercComissao     write FRecPercComissao    ;
    property RecValorComissao  : Currency    read FRecValorComissao    write FRecValorComissao   ;
    property RecVendedor       : Integer     read FRecVendedor         write FRecVendedor       ;
    property RecPercComissaoSup : Currency   read FRecPercComissaoSup  write FRecPercComissaoSup    ;
    property RecValorComissaoSup : Currency  read FRecValorComissaoSup write FRecValorComissaoSup   ;
    property RecSupervisor       : Integer   read FRecSupervisor       write FRecSupervisor       ;

    property RecUsuario        : Integer read FRecUsuario        write FRecUsuario        ;
    property RecAberto         : string  read FRecAberto         write FRecAberto         ;
    property RecObservacao     : string  read FRecObservacao     write FRecObservacao     ;
    property RecOrigem         : string  read FRecOrigem         write FRecOrigem         ;
    property RecIdOrigem       : Integer read FRecIdOrigem       write FRecIdOrigem       ;
    property RecSistema        : string  read FRecSistema        write FRecSistema        ;
    property RecPagoCartao     : string  read FRecPagoCartao     write FRecPagoCartao     ;
    property RecEspecieMoeda   : string  read FRecEspecieMoeda   write FRecEspecieMoeda   ;
    property RecCaixa          : Integer read FRecCaixa          write FRecCaixa          ;
    property RecPlanoContas    : Integer read FRecPlanoContas    write FRecPlanoContas    ;
    property RecContaDebito    : Integer read FRecContaDebito    write FRecContaDebito    ;
    property RecContaCredito   : Integer read FRecContaCredito   write FRecContaCredito   ;
    property RecNossoNumero    : Integer read FRecNossoNumero    write FRecNossoNumero    ;
    property RecValorTotal    : Currency    read FRecValorTotal  write FRecValorTotal    ;
    property RecValorJuros    : Currency    read FRecValorJuros  write FRecValorJuros    ;
    property RecValorMulta    : Currency    read FRecValorMulta  write FRecValorMulta    ;
    property RecValorAberto   : Currency    read FRecValorAberto write FRecValorAberto   ;
    property RecCobrarJuros   : string      read FRecCobrarJuros write FRecCobrarJuros   ;
    property RecBoleto        : string      read FRecBoleto   write FRecBoleto   ;
    property RecBoletoAntecipado   : string  read FRecBoletoAntecipado   write FRecBoletoAntecipado   ;
    property RecFormaPagto        : Integer      read FRecFormaPagto   write FRecFormaPagto   ;
  End;

  TRecebimentoItem = Class
  Protected
    FRitRecebimento     : Integer;
    FRitSequencial      : Integer;
    FRitAcao            : String;
    FRitDtAcao          : TDate;
    FRitValor           : Currency;
    FRitValorJuros      : Currency; // Auxiliar Atualizar o Juros do Recebimento
    FRitHistorico       : String;
    FRitDtLancamento    : TDateTime;
    FRitOrigemMovimento : String;
    FRitOrigemNumero    : Integer;
    FRitUsuario         : Integer;
    FRitEspecieMoeda    : string;
    FRitCaixa           : Integer;
    FRitContaDebito     : Integer;
    FRitContaCredito    : Integer;
  Published
    property RitRecebimento     : Integer    read FRitRecebimento     write FRitRecebimento    ;
    property RitSequencial      : Integer    read FRitSequencial      write FRitSequencial     ;
    property RitAcao            : String     read FRitAcao            write FRitAcao           ;
    property RitDtAcao          : TDate      read FRitDtAcao          write FRitDtAcao         ;
    property RitValor           : Currency   read FRitValor           write FRitValor          ;
    property RitValorJuros      : Currency   read FRitValorJuros      write FRitValorJuros     ;
    property RitHistorico       : String     read FRitHistorico       write FRitHistorico      ;
    property RitDtLancamento    : TDateTime read FRitDtLancamento     write FRitDtLancamento   ;
    property RitOrigemMovimento : String     read FRitOrigemMovimento write FRitOrigemMovimento;
    property RitOrigemNumero    : Integer    read FRitOrigemNumero    write FRitOrigemNumero   ;
    property RitEspecieMoeda    : String     read FRitEspecieMoeda    write FRitEspecieMoeda   ;
    property RitUsuario         : Integer    read FRitUsuario         write FRitUsuario        ;
    property RitCaixa           : Integer    read FRitCaixa           write FRitCaixa          ;
    property RitContaDebito     : Integer    read FRitContaDebito     write FRitContaDebito    ;
    property RitContaCredito    : Integer    read FRitContaCredito    write FRitContaCredito   ;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pObjRecebimento: TRecebimento);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function IncluirRecebimento(pObjRecebimento: TRecebimento; pTransacao: TFDTransaction) : Integer;
  procedure AlterarStatusRecebimento(pRecebimento: Integer; pStatus: string; pTransacao: TFDTransaction; pDataPgto: TDate);
  procedure CalcularValorRecebimento(pAcao: string);
  function RetornaDadosRecebimento(pRecebimento: Integer; pData: TDate): TRecebimento;
  procedure DesmarcarTodosRecebimentosSelecionados(pTransacao: TFDTransaction; pEmpresa: integer = 0);

  // Retorna o total de recebimentos do cliente dependendo dos parametros informados
  // Total de crédito ou débito ou juros aberto ou baixado
  function TotalRecebimentosCliente(pCliente: integer; pAberto, pTipo: string; pTransacao: TFDTransaction): Currency;

  // Recebimento Item
  procedure AbrirQueryItem(pRecebimento: Integer);
  procedure FecharQueryItem();
  procedure IncluirMovimentacaoRecebimento(pRecebimentoItem: TRecebimentoItem; pTransacao: TFDTransaction);
  function SequencialRecItem(pRecebimento: integer; pTransacao: TFDTransaction): Integer;
  procedure ExcluirRecebimentoItem(pRecebimento, pSequencial: integer; pTransacao: TFDTransaction);

  // Baixar Recebimentos
  procedure AtualizarJurosRecebimento(pAcao: string; pRecebimento: Integer; pValorJuros: Currency; pTransacao: TFDTransaction);
  procedure LancarBaixaRecebimento(pObjRecebimentoItem: TRecebimentoItem; pTransacao: TFDTransaction);
  procedure BaixarCreditosCliente(pCliente, pOrigem_id: Integer; pValorCredito: Currency; pOrigem: string; pTransacao: TFDTransaction);
  procedure ExcluirBaixaCredito(pOrigem: string; pOrigemId: integer; pTransacao: TFDTransaction); //Cancelar Baixa de Creditos de uma certa origem
  procedure IncluirAcrescimoRecebimento(pRecebimento: Integer; pValorAcresc: Currency; pTransacao: TFDTransaction);
  function RetornaStatusRecebimento(pRecebimento: Integer; pData: TDate; pTransacao: TFDTransaction): string;
  procedure CancelarRecebimentoCriado(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
//  procedure LancarMovimentacaoPlanoContas(pObjRecebimentoItem: TRecebimentoItem; pTransacao: TFDTransaction);

  //Calcular comissão Recebimentos
  function CalculaValorComissaoRecebimento(pPercComissao, pValorRecebimento : Currency) : Currency;

  // Gerar Recebimentos
  procedure GerarRecebimentos(pFormaPagto, pIdOrigem, pCliente, pVendedor: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pObjEspecieMoeda: array of TEspecieMoeda; pValorTotal, pValorEntrada, pPercComissao: Currency; pTransacao: TFDTransaction; pContaDebito: Integer = 0; pContaCredito: Integer = 0);
  procedure ExcluirRecebimentosGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);

  // Relatorios
  procedure AbrirQueryRelContasReceberSintetico(pStatus, pSistema, pCliente, pTipoData, pBoletos, pCartao, pQuebra, pVendedor, pRegiao, pGrupoCliente, pAntecipado, pAvalista: string; pDataBase, pDataInicial, pDataFinal: TDate; pTipoRec: string = '');
  procedure FecharQueryRelContasReceberSintetico;
  procedure AbrirQueryRelContasReceberAnaliticoRDPrint(pStatus, pCliente, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelContasReceberAnalitico(pStatus, pSistema, pCliente, pTipoData, pBoletos, pCartao, pQuebra, pVendedor, pRegiao, pGrupoCliente, pAntecipado, vOrdem, pAvalista: string; pDataBase, pDataInicial, pDataFinal: TDate; pTipoRec: string = '');
  procedure FecharQueryRelContasReceberAnalitico;

  procedure AbrirQueryRelCxSintetico(pDataInicial, pDataFinal: TDate; pUsuario: Integer; pOrigem: string = '');
  procedure FecharQueryRelCxSintetico;
  procedure AbrirQueryRelCxAnalitico(pDataInicial, pDataFinal: TDate; pUsuario: Integer; pOrigem: string = '');
  procedure FecharQueryRelCxAnalitico;
  procedure AbrirQueryRelCxAnaliticoFormaPgto(pDataInicial, pDataFinal: TDate; pUsuario: Integer; pOrigem: string = '');
  procedure FecharQueryRelCxAnaliticoFormaPgto;

  // Relatórios Comissão
  procedure AbrirQueryRelComissaoSintetico(pVendedor : Integer; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelComissaoSintetico;
  procedure AbrirQueryRelComissaoAnalitico(pVendedor : Integer; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelComissaoAnalitico;

  procedure AbrirQueryRelMensalista(pVendedor : Integer; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelMensalista;

  // Retornar ID Recebimento pelo Nosso Numero de Dados Importados
  function RetornarIdRecebimentoNossoNumero(pNossoNumero, pDocumento: String; pTransacao: TFDTransaction): Integer;

  //Emitir Boletos
  procedure EmitirBoleto(pBoletoConf: Integer);
  procedure GerarBoletos(pBoletoConf: integer);
  procedure AbrirQueryImpPromissoria(pId: integer);
  procedure FecharQueryImpPromissoria();
  procedure ImprimirPromissoriasRazao(pID: Integer);
  procedure AtualizarPlanoContasRecebimento();

  // Movimentar Plano de Contas
  procedure LancarMovimentacaoPlanoContas();
  procedure AbrirQueryListaNegociacao();

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;

implementation

uses UClassCliente, UClassFormaPagto, UClassAuditoria, UClassBoleto,
  UCadBoletoConf, UDMBoleto, UClassMovimentoConta;



procedure AbrirQueryLista;
begin
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Close;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_dt_emissao').AsDate := getDate;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure AbrirQueryListaNegociacao();
begin
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Close;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_dt_emissao').AsDate := getDate;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure FecharQueryLista;
begin
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Close;
  if (DMRecebimento.fdtrnsRecebimento.Active) then
    DMRecebimento.fdtrnsRecebimento.Commit;
end;

procedure FiltrarQuery(pObjRecebimento: TRecebimento);
var
  SqlPadrao: String;
begin
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Close;
//  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecebimento.fdqryLISTA_RECEBIMENTO);
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Clear;
//  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(SqlPadrao);
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' select                                                                             ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_id,                                                         ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_empresa,                                                    ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_tipo,                                                       ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_status,                                                     ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_cliente,                                                    ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_dt_emissao,                                                 ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_dt_vencimento,                                              ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     case tb_recebimento.rec_aberto when ''S'' then (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_vencimento))) ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                                    when ''N'' then (tb_recebimento.rec_dias_atraso)                                                           ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                                    end as rec_dias_atraso,                                                                                    ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_cobrar_juros,                                               ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_juros,                                                      ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_multa,                                                      ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     (select first 1 tb_recebimento_item.rit_dt_acao                                ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     from tb_recebimento_item                                                       ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     where                                                                          ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('           (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)           ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('        and                                                                         ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('           (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id)            ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('        and                                                                         ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('           (tb_recebimento_item.rit_acao = ''RC'')                                  ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('      order by tb_recebimento_item.rit_sequencial desc) as Data_Ult_Rec,            ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_dt_lancamento,                                                                            ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_documento,                                                                                ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_valor_desconto, 0) ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('    + coalesce(tb_recebimento.rec_valor_acrescimo, 0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) as VALOR_DOCUMENTO, ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO,                                ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as JUROS_ABERTO,                                   ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) as JUROS_TOTAL, ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     (select SUM(COALESCE(tb_recebimento_item.rit_valor, 0)) VALOR from tb_recebimento_item                                                          ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('              where                                                                                                                                  ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                (                                                                                                                                    ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                   (tb_recebimento_item.rit_empresa = :rec_empresa)                                                                                  ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                and                                                                                                                                  ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                   (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id)                                                                     ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                and                                                                                                                                  ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                  (tb_recebimento_item.rit_acao = ''RC'')                                                                                            ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('                )) as VALOR_PAGO,                                                                                                                    ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_valor,                                                                                    ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_valor_desconto,                                                                           ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_valor_acrescimo,                                                                          ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_valor_juros,                                                                             ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_valor_multa,                                                                             ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_perc_comissao,                                                                           ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_valor_comissao,                                                                          ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_vendedor,                                                                                 ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_avalista,                                                                                 ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_observacao,                                                                               ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_usuario,                                                                                  ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_aberto,                                                                                   ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_selecionado,                                                                              ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_origem,                                                                                   ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_plano_contas,                                                                             ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_id_origem,                                                                                ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_nosso_numero,                                                                             ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_boleto_antecipado,                                                                        ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_boleto,                                                                                   ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_forma_pagto,                                                                              ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_ctac_banco,                                                                               ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_ctac_agencia,                                                                             ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_ctac_digito_agencia,                                                                      ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_ctac_conta,                                                                               ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_ctac_digito_conta,                                                                        ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_sistema,                                                                                  ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_recebimento.rec_cessao_titulo,                                                                            ' );
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_forma_pagto.fpg_descricao,                                                                                 ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_forma_pagto.fpg_boleto_conf,                                                                               ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_vendedor.vdr_rsocial_nome,                                                                                 ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                                  ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_cliente.cli_grupo,                                                                                         ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_cliente_grupo.clig_descricao,                                                                              ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('     tb_avalista.cli_rsocial_nome as ava_rsocial_nome                                                              ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' from tb_recebimento                                                                                               ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('    left outer join tb_vendedor on (tb_recebimento.rec_vendedor = tb_vendedor.vdr_id)                              ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('    left outer join tb_cliente on (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                 ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)                          ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('    left outer join tb_cliente tb_avalista on (tb_recebimento.rec_avalista = tb_avalista.cli_id)                   ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('    left outer join tb_emp_conf_cadastros on (tb_recebimento.rec_empresa = tb_emp_conf_cadastros.empc_empresa)     ');
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add('    left outer join tb_forma_pagto on (tb_recebimento.rec_forma_pagto = tb_forma_pagto.fpg_id)                     ');

  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' where ( tb_recebimento.rec_empresa = :rec_empresa )');


  if (pObjRecebimento.RecId > 0) then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_id = ' + IntToStr(pObjRecebimento.RecId) + ')' );

  if (pObjRecebimento.RecDocumento <> EmptyStr) then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_documento = ''' + pObjRecebimento.RecDocumento + ''')' );

  if (pObjRecebimento.RecCliente > 0) then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_cliente = ' + IntToStr(pObjRecebimento.RecCliente) + ')' );

  if (pObjRecebimento.RecStatus = 'AB') then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_aberto = ''S'')' )
  else
  if (pObjRecebimento.RecStatus <> 'TODOS') then
  begin
    if (pObjRecebimento.RecStatus = 'AB') then
      DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ((tb_recebimento.rec_status = ''AB'') or (tb_recebimento.rec_status = ''PB'') or (tb_recebimento.rec_status = ''BL'')) ' )
    else
      DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_status = ''' + pObjRecebimento.RecStatus + ''')' );
  end;

  if (pObjRecebimento.RecTipo <> 'TODOS') then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_tipo = ''' + pObjRecebimento.RecTipo + ''')' );

  if (pObjRecebimento.RecOrigem <> 'TODOS') then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_origem = ''' + pObjRecebimento.RecOrigem + ''')' );

  if (pObjRecebimento.RecIdOrigem  > 0) then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_id_origem = ' + IntToStr(pObjRecebimento.RecIdOrigem) + ')' );

  if (pObjRecebimento.RecDtEmissaoIni  > 0) then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjRecebimento.RecDtEmissaoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjRecebimento.RecDtEmissaoFinal) + ')' );

  if (pObjRecebimento.RecDtVenctoIni  > 0) then
    DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' and ( tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pObjRecebimento.RecDtVenctoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjRecebimento.RecDtVenctoFinal) + ')' );

  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Add(' order by tb_recebimento.rec_id desc');

//  raise Exception.Create(DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text);
  DMRecebimento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query para Lookup com Cliente
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query para manutenção do Recebimento
  DMRecebimento.fdqryTB_RECEBIMENTO.Close;
  DMRecebimento.fdqryTB_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryTB_RECEBIMENTO.ParamByName('rec_id').AsInteger := pAbertura.pInteger01;
  DMRecebimento.fdqryTB_RECEBIMENTO.Open;
  // Abrir Query Movimentação Recebimentos
  UclassRecebimento.AbrirQueryItem(DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  ClassRecebimentoItem: TRecebimentoItem;
  vRecID, vRecDoc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vRecID   := DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsString;
    vRecDoc := 'DOC: ' + DMRecebimento.fdqryTB_RECEBIMENTOREC_DOCUMENTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao <> 'V') and (DMRecebimento.fdqryTB_RECEBIMENTOREC_TIPO.AsString <> 'DP') then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_JUROS.AsCurrency := 0;
        DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_JUROS.AsCurrency := 0;
      end;
      if (Acao <> 'V') then
      begin
        if (DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString = 'AB') and (DMRecebimento.fdqryTB_RECEBIMENTOREC_PAGO_CARTAO.AsString = 'S') then
        begin
          DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString := 'PC';
        end
        else
        if (DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString = 'PC') and (DMRecebimento.fdqryTB_RECEBIMENTOREC_PAGO_CARTAO.AsString = 'N') then
        begin
          DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString := 'AB';
        end;
      end;
      if (Acao = 'I') and not(DMRecebimento.fdqryTB_RECEBIMENTOREC_VENC_ORIGINAL.AsDateTime > 0)  then
        DMRecebimento.fdqryTB_RECEBIMENTOREC_VENC_ORIGINAL.AsDateTime := DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
      // Gravar Recebimento
      if (DMRecebimento.fdqryTB_RECEBIMENTO.State in [dsEdit, dsInsert]) then
        DMRecebimento.fdqryTB_RECEBIMENTO.Post;
      if (DMRecebimento.fdtrnsRecebimento.Active) then
        DMRecebimento.fdtrnsRecebimento.CommitRetaining;

      if (Acao = 'I') then
      begin
        // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        ClassRecebimentoItem := TRecebimentoItem.Create;
        try
          ClassRecebimentoItem.RitRecebimento     := DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger;
          ClassRecebimentoItem.RitAcao            := 'IN';
          ClassRecebimentoItem.RitDtAcao          := getDate;
          ClassRecebimentoItem.RitValor           := DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsFloat;
          ClassRecebimentoItem.RitHistorico       := 'INCLUSAO MANUAL DO RECEBIMENTO';
          ClassRecebimentoItem.RitDtLancamento    := getNow();
          ClassRecebimentoItem.RitOrigemMovimento := 'MANUAL';
          ClassRecebimentoItem.RitOrigemNumero    := DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger;
          ClassRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassRecebimento.IncluirMovimentacaoRecebimento(ClassRecebimentoItem, DMRecebimento.fdtrnsRecebimento);
        finally
          FreeAndNil(ClassRecebimentoItem);
        end;
      end;
      // Só lança Plano de contas de for Manual (Se não for a origem já lançou)
      if (Acao <> 'V') and (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'MANUAL') then
        UClassRecebimento.LancarMovimentacaoPlanoContas();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Movimentações Recebimento
      UClassRecebimento.ExcluirRecebimentoItem(DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger, 0, DMRecebimento.fdtrnsRecebimento);
      // Cancelar Movimentação de Plano de Contas
      UClassMovimentoConta.ExcluirMovimentacaoConta('REC', DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger, DMRecebimento.fdtrnsRecebimento);
      // Excluir Recebimento
      DMRecebimento.fdqryTB_RECEBIMENTO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
       // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
      ClassRecebimentoItem := TRecebimentoItem.Create;
      try
        ClassRecebimentoItem.RitRecebimento     := DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger;
        ClassRecebimentoItem.RitAcao            := 'CN';
        ClassRecebimentoItem.RitDtAcao          := getDate;
        ClassRecebimentoItem.RitValor           := 0;
        ClassRecebimentoItem.RitHistorico       := 'CANCELAMENTO MANUAL DO RECEBIMENTO';
        ClassRecebimentoItem.RitDtLancamento    := getNow();
        ClassRecebimentoItem.RitOrigemMovimento := 'MANUAL';
        ClassRecebimentoItem.RitOrigemNumero    := DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger;
        ClassRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Recebimento
        UClassRecebimento.IncluirMovimentacaoRecebimento(ClassRecebimentoItem, DMRecebimento.fdtrnsRecebimento);
      finally
        FreeAndNil(ClassRecebimentoItem);
      end;
      // Cancelar Movimentação de Plano de Contas
      UClassMovimentoConta.CancelarMovimentacaoConta('REC', DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger, DMRecebimento.fdtrnsRecebimento);

      // Coloca Query em Edição e muda Status para CANCELADO
      DMRecebimento.fdqryTB_RECEBIMENTO.Edit;
      DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString := 'CN';
      DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString := 'N';
      if (DMRecebimento.fdqryTB_RECEBIMENTO.State in [dsEdit, dsInsert]) then
        DMRecebimento.fdqryTB_RECEBIMENTO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMRecebimento.fdqryTB_RECEBIMENTO;
      UClassAuditoria.AuditarQuery('TB_RECEBIMENTO', 'RECEBIMENTOS', vRecID, vRecDoc, Acao, getNow, QryAnterior, QryNovo, DMRecebimento.fdtrnsRecebimento, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMRecebimento.fdtrnsRecebimento.Active) then
      DMRecebimento.fdtrnsRecebimento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
//    if (Acao = 'I') then
//    begin
//      DMRecebimento.fdqryTB_RECEBIMENTO.Delete;
//      if (DMRecebimento.fdtrnsRecebimento.Active) then
//        DMRecebimento.fdtrnsRecebimento.Commit;
//    end
//    else
//    begin
      if (DMRecebimento.fdqryTB_RECEBIMENTO.State in [dsEdit]) then
        DMRecebimento.fdqryTB_RECEBIMENTO.Cancel;
      if (DMRecebimento.fdtrnsRecebimento.Active) then
        DMRecebimento.fdtrnsRecebimento.Rollback;
//    end;
  end;
  // Fechar Query Manutenção Recebimento
  DMRecebimento.fdqryTB_RECEBIMENTO.Close;
  // Fechar Query Lookup Cliente
  UClassCliente.FecharQueryPesquisa;
  // Fechar Query Movimentação Recebimento
  UClassRecebimento.FecharQueryItem;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMRecebimento.fdtrnsRecebimento.StartTransaction;
  DMRecebimento.fdqryTB_RECEBIMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMRecebimento.fdqryTB_RECEBIMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRecebimento.fdqryTB_RECEBIMENTOREC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_RECEBIMENTO');

    // 4 - Preecher os campos chave
    DMRecebimento.fdqryTB_RECEBIMENTOREC_TIPO.AsString := 'DP';

    DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString := 'AB';
    DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString := 'S';
    DMRecebimento.fdqryTB_RECEBIMENTOREC_COBRAR_JUROS.AsString := 'S';
    DMRecebimento.fdqryTB_RECEBIMENTOREC_JUROS.AsCurrency := TGlobal.GetInstance.EmpcRecJuros;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_LANCAMENTO.AsDateTime := getNow;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_EMISSAO.AsDateTime := getDate;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := getDate;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsFloat := 0;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_DESCONTO.AsFloat := 0;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_ACRESCIMO.AsFloat := 0;
    DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_JUROS.AsFloat := 0;
    // Verificar se ORIGEM foi passada por parametro
    if (pAbertura.pString01 <> EmptyStr) then
    begin
      DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString := pAbertura.pString01;
      DMRecebimento.fdqryTB_RECEBIMENTOREC_SISTEMA.AsString := 'S';
      DMRecebimento.fdqryTB_RECEBIMENTOREC_ID_ORIGEM.AsInteger := pAbertura.pInteger02;
      if (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'NEGOCIACAO') then
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CESSAO_TITULO.AsString := 'S';
    end
    else
    begin
      DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString := 'MANUAL';
      DMRecebimento.fdqryTB_RECEBIMENTOREC_SISTEMA.AsString := 'N';
    end;

    if (pAbertura.pInteger03 > 0) then
      DMRecebimento.fdqryTB_RECEBIMENTOREC_AVALISTA.AsInteger := pAbertura.pInteger03;

    if (TGlobal.GetInstance.EmpcRecCaixa > 0) then
      DMRecebimento.fdqryTB_RECEBIMENTOREC_CAIXA.AsInteger  := TGlobal.GetInstance.EmpcRecCaixa;

    UClassPlanoContas.AbrirConfPlanoContas;
    try
      if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
      end;
    finally
      UClassPlanoContas.FecharConfPlanoContas;
    end;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRecebimento.fdqryTB_RECEBIMENTO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMRecebimento.fdtrnsRecebimento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMRecebimento.fdqryTB_RECEBIMENTO.SQL.Text;
    QryAnterior.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('rec_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function IncluirRecebimento(pObjRecebimento: TRecebimento; pTransacao: TFDTransaction) : Integer;
var
  Query: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
  vRecebimentoId: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_RECEBIMENTO (REC_ID,                ');
    Query.SQL.Add('                             REC_EMPRESA,           ');
    Query.SQL.Add('                             REC_TIPO,              ');
    Query.SQL.Add('                             REC_STATUS,            ');
    Query.SQL.Add('                             REC_CLIENTE,           ');
    Query.SQL.Add('                             REC_DT_EMISSAO,        ');
    Query.SQL.Add('                             REC_VENC_ORIGINAL,     ');
    Query.SQL.Add('                             REC_DT_VENCIMENTO,     ');
    Query.SQL.Add('                             REC_DT_LANCAMENTO,     ');
    Query.SQL.Add('                             REC_DOCUMENTO,         ');
    Query.SQL.Add('                             REC_VALOR,             ');
    Query.SQL.Add('                             REC_VALOR_DESCONTO,    ');
    Query.SQL.Add('                             REC_VALOR_DESC_CARTAO, ');
    Query.SQL.Add('                             REC_VALOR_ACRESCIMO,   ');
    Query.SQL.Add('                             REC_VALOR_JUROS,       ');
    Query.SQL.Add('                             REC_VALOR_MULTA,       ');
    Query.SQL.Add('                             REC_JUROS,             ');
    Query.SQL.Add('                             REC_MULTA,             ');
    Query.SQL.Add('                             REC_COBRAR_JUROS,      ');
    Query.SQL.Add('                             REC_USUARIO,           ');
    Query.SQL.Add('                             REC_ABERTO,            ');
    Query.SQL.Add('                             REC_SELECIONADO,       ');
    Query.SQL.Add('                             REC_OBSERVACAO,        ');
    Query.SQL.Add('                             REC_ORIGEM,            ');
    Query.SQL.Add('                             REC_SISTEMA,           ');
    Query.SQL.Add('                             REC_PAGO_CARTAO,       ');
    Query.SQL.Add('                             REC_PLANO_CONTAS,      ');
    Query.SQL.Add('                             REC_CONTA_DEBITO,      ');
    Query.SQL.Add('                             REC_CONTA_CREDITO,     ');
    Query.SQL.Add('                             REC_CAIXA,             ');
    Query.SQL.Add('                             REC_NOSSO_NUMERO,      ');
    Query.SQL.Add('                             REC_PERC_COMISSAO,     ');
    Query.SQL.Add('                             REC_VALOR_COMISSAO,    ');
    Query.SQL.Add('                             REC_VENDEDOR,          ');
    Query.SQL.Add('                             REC_PERC_COMISSAO_SUPERVISOR,     ');
    Query.SQL.Add('                             REC_VALOR_COMISSAO_SUPERVISOR,    ');
    Query.SQL.Add('                             REC_SUPERVISOR,          ');
    Query.SQL.Add('                             REC_FORMA_PAGTO,       ');
    Query.SQL.Add('                             REC_ID_ORIGEM)         ');
    Query.SQL.Add('                    values (:REC_ID,                ');
    Query.SQL.Add('                            :REC_EMPRESA,           ');
    Query.SQL.Add('                            :REC_TIPO,              ');
    Query.SQL.Add('                            :REC_STATUS,            ');
    Query.SQL.Add('                            :REC_CLIENTE,           ');
    Query.SQL.Add('                            :REC_DT_EMISSAO,        ');
    Query.SQL.Add('                            :REC_VENC_ORIGINAL,     ');
    Query.SQL.Add('                            :REC_DT_VENCIMENTO,     ');
    Query.SQL.Add('                            :REC_DT_LANCAMENTO,     ');
    Query.SQL.Add('                            :REC_DOCUMENTO,         ');
    Query.SQL.Add('                            :REC_VALOR,             ');
    Query.SQL.Add('                            :REC_VALOR_DESCONTO,    ');
    Query.SQL.Add('                            :REC_VALOR_DESC_CARTAO, ');
    Query.SQL.Add('                            :REC_VALOR_ACRESCIMO,   ');
    Query.SQL.Add('                            :REC_VALOR_JUROS,       ');
    Query.SQL.Add('                            :REC_VALOR_MULTA,       ');
    Query.SQL.Add('                            :REC_JUROS,             ');
    Query.SQL.Add('                            :REC_MULTA,             ');
    Query.SQL.Add('                            :REC_COBRAR_JUROS,      ');
    Query.SQL.Add('                            :REC_USUARIO,           ');
    Query.SQL.Add('                            :REC_ABERTO,            ');
    Query.SQL.Add('                            :REC_SELECIONADO,       ');
    Query.SQL.Add('                            :REC_OBSERVACAO,        ');
    Query.SQL.Add('                            :REC_ORIGEM,            ');
    Query.SQL.Add('                            :REC_SISTEMA,           ');
    Query.SQL.Add('                            :REC_PAGO_CARTAO,       ');
    Query.SQL.Add('                            :REC_PLANO_CONTAS,      ');
    Query.SQL.Add('                            :REC_CONTA_DEBITO,      ');
    Query.SQL.Add('                            :REC_CONTA_CREDITO,     ');
    Query.SQL.Add('                            :REC_CAIXA,             ');
    Query.SQL.Add('                            :REC_NOSSO_NUMERO,      ');
    Query.SQL.Add('                            :REC_PERC_COMISSAO,     ');
    Query.SQL.Add('                            :REC_VALOR_COMISSAO,    ');
    Query.SQL.Add('                            :REC_VENDEDOR,          ');
    Query.SQL.Add('                            :REC_PERC_COMISSAO_SUPERVISOR,     ');
    Query.SQL.Add('                            :REC_VALOR_COMISSAO_SUPERVISOR,    ');
    Query.SQL.Add('                            :REC_SUPERVISOR,          ');
    Query.SQL.Add('                            :REC_FORMA_PAGTO,       ');
    Query.SQL.Add('                            :REC_ID_ORIGEM)         ');

    // Prencher Parametros
    vRecebimentoId := TGlobal.GetInstance.proximoID('TB_RECEBIMENTO');
    Query.ParamByName('REC_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('REC_ID').AsInteger              := vRecebimentoId;
    Query.ParamByName('REC_TIPO').AsString             := pObjRecebimento.RecTipo;
    Query.ParamByName('REC_STATUS').AsString           := pObjRecebimento.RecStatus;
    Query.ParamByName('REC_CLIENTE').AsInteger         := pObjRecebimento.RecCliente;
    Query.ParamByName('REC_DT_EMISSAO').AsDate         := pObjRecebimento.RecDtEmissao;
    Query.ParamByName('REC_VENC_ORIGINAL').AsDate      := pObjRecebimento.RecDtVencimento;
    Query.ParamByName('REC_DT_VENCIMENTO').AsDate      := pObjRecebimento.RecDtVencimento;
    Query.ParamByName('REC_DT_LANCAMENTO').AsDateTime  := pObjRecebimento.RecDtLancamento;
    Query.ParamByName('REC_DOCUMENTO').AsString        := pObjRecebimento.RecDocumento;
    Query.ParamByName('REC_VALOR').AsFloat             := pObjRecebimento.RecValor;
    Query.ParamByName('REC_VALOR_DESCONTO').AsFloat    := pObjRecebimento.RecValorDesconto;
    Query.ParamByName('REC_VALOR_DESC_CARTAO').AsFloat := pObjRecebimento.RecValorDescCartao;
    Query.ParamByName('REC_VALOR_ACRESCIMO').AsFloat   := pObjRecebimento.RecValorAcrescimo;
    Query.ParamByName('REC_VALOR_JUROS').AsFloat       := 0;

    Query.ParamByName('REC_USUARIO').AsInteger         := pObjRecebimento.RecUsuario;
    Query.ParamByName('REC_ABERTO').AsString           := pObjRecebimento.RecAberto;
    Query.ParamByName('REC_SELECIONADO').AsString      := 'N';


    if (pObjRecebimento.RecTipo = 'DP') then
    begin
      Query.ParamByName('REC_COBRAR_JUROS').AsString     := 'S';
      Query.ParamByName('REC_JUROS').AsFloat             := TGlobal.GetInstance.EmpcRecJuros;
      Query.ParamByName('REC_MULTA').AsFloat             := TGlobal.GetInstance.EmpcRecMulta;
      Query.ParamByName('REC_VALOR_MULTA').AsFloat       := ((pObjRecebimento.RecValor - pObjRecebimento.RecValorDesconto - pObjRecebimento.RecValorDescCartao + pObjRecebimento.RecValorAcrescimo) * TGlobal.GetInstance.EmpcRecMulta / 100);
    end
    else
    begin
      Query.ParamByName('REC_COBRAR_JUROS').AsString     := 'N';
      Query.ParamByName('REC_JUROS').AsFloat             := 0;
      Query.ParamByName('REC_MULTA').AsFloat             := 0;
      Query.ParamByName('REC_VALOR_MULTA').AsFloat       := 0;
    end;
    Query.ParamByName('REC_OBSERVACAO').AsString       := pObjRecebimento.RecObservacao;
    Query.ParamByName('REC_ORIGEM').AsString           := pObjRecebimento.RecOrigem;

    if (pObjRecebimento.RecIdOrigem > 0) then
      Query.ParamByName('REC_ID_ORIGEM').AsInteger       := pObjRecebimento.RecIdOrigem;

    Query.ParamByName('REC_NOSSO_NUMERO').AsInteger    := pObjRecebimento.RecNossoNumero;
    Query.ParamByName('REC_PERC_COMISSAO').AsCurrency  := pObjRecebimento.RecPercComissao;
    Query.ParamByName('REC_VALOR_COMISSAO').AsCurrency := pObjRecebimento.RecValorComissao;

    if (pObjRecebimento.RecVendedor > 0) then
      Query.ParamByName('REC_VENDEDOR').AsInteger      := pObjRecebimento.RecVendedor;

    Query.ParamByName('REC_PERC_COMISSAO_SUPERVISOR').AsCurrency  := pObjRecebimento.RecPercComissao;
    Query.ParamByName('REC_VALOR_COMISSAO_SUPERVISOR').AsCurrency := pObjRecebimento.RecValorComissao;

    if (pObjRecebimento.RecSupervisor > 0) then
      Query.ParamByName('REC_SUPERVISOR').AsInteger      := pObjRecebimento.RecSupervisor;

    Query.ParamByName('REC_FORMA_PAGTO').AsInteger      := pObjRecebimento.RecFormaPagto;

    Query.ParamByName('REC_SISTEMA').AsString          := pObjRecebimento.RecSistema;
    if (pObjRecebimento.RecPlanoContas > 0) then
      Query.ParamByName('REC_PLANO_CONTAS').AsInteger  := pObjRecebimento.RecPlanoContas;

    if (pObjRecebimento.RecContaDebito > 0) then
      Query.ParamByName('REC_CONTA_DEBITO').AsInteger  := pObjRecebimento.RecContaDebito;

    if (pObjRecebimento.RecContaCredito > 0) then
      Query.ParamByName('REC_CONTA_CREDITO').AsInteger  := pObjRecebimento.RecContaCredito;

    if (pObjRecebimento.RecCaixa > 0) then
      Query.ParamByName('REC_CAIXA').AsInteger         := pObjRecebimento.RecCaixa;
      
    Query.ParamByName('REC_PAGO_CARTAO').AsString      := pObjRecebimento.RecPagoCartao;
    Query.ExecSQL;
//    if (pTransacao.Active) then
//      pTransacao.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  // Incluir Movimentação Recebimento
  objRecebimentoItem := TRecebimentoItem.Create;
  try
    objRecebimentoItem.RitRecebimento     := vRecebimentoId;
    objRecebimentoItem.RitAcao            := 'IN';
    objRecebimentoItem.RitDtAcao          := pObjRecebimento.RecDtEmissao;
    objRecebimentoItem.RitValor           := pObjRecebimento.RecValor;
    objRecebimentoItem.RitHistorico       := Copy(pObjRecebimento.RecObservacao, 1, 80);
    objRecebimentoItem.RitDtLancamento    := pObjRecebimento.RecDtLancamento;
    objRecebimentoItem.RitOrigemMovimento := pObjRecebimento.RecOrigem;
    objRecebimentoItem.RitOrigemNumero    := pObjRecebimento.RecIdOrigem;
    objRecebimentoItem.RitEspecieMoeda    := pObjRecebimento.RecEspecieMoeda;
    objRecebimentoItem.RitUsuario         := pObjRecebimento.RecUsuario;
    objRecebimentoItem.RitCaixa           := pObjRecebimento.RecCaixa;
    UClassRecebimento.IncluirMovimentacaoRecebimento(objRecebimentoItem, pTransacao);
  finally
    FreeAndNil(objRecebimentoItem);
  end;
  Result := vRecebimentoId;
end;

procedure AlterarStatusRecebimento(pRecebimento: Integer; pStatus: string; pTransacao: TFDTransaction; pDataPgto: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_recebimento                            ');
    Query.SQL.Add('set tb_recebimento.rec_status = :rec_status,    ');
    if (pStatus = 'BX') then
      Query.SQL.Add('    tb_recebimento.rec_dias_atraso = (datediff(day, tb_recebimento.rec_dt_vencimento, :rec_data)),  ');
    Query.SQL.Add('    tb_recebimento.rec_aberto = :rec_aberto      ');
    Query.SQL.Add('where                                            ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)    ');
    Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)          ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('rec_status').AsString := pStatus;
    if (pStatus = 'BX') then
      Query.ParamByName('rec_data').AsDate := pDataPgto;
      
    if (pStatus = 'BX') or (pStatus = 'CN') then
      Query.ParamByName('rec_aberto').AsString := 'N'
    else
      Query.ParamByName('rec_aberto').AsString := 'S';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorRecebimento(pAcao: string);
begin
  DMRecebimento.fdqryTB_RECEBIMENTOCalcFields(DMRecebimento.fdqryTB_RECEBIMENTO);
  DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_COMISSAO.AsCurrency := DMRecebimento.fdqryTB_RECEBIMENTOFC_VALOR_COMISSAO.AsCurrency;
  if (pAcao = 'A') or (pAcao = 'I') then
  begin
    DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_MULTA.AsCurrency := DMRecebimento.fdqryTB_RECEBIMENTOFC_VALOR_MULTA.AsCurrency;
    if (pAcao = 'A') then
    DMRecebimento.fdqryTB_RECEBIMENTO.Refresh;
    DMRecebimento.fdqryTB_RECEBIMENTO.Edit;
  end;
end;

function RetornaDadosRecebimento(pRecebimento: Integer; pData: TDate): TRecebimento;
var
  Query: TFDQuery;
  vObjRecebimento: TRecebimento;
begin
  Query := TFDQuery.Create(nil);
  vObjRecebimento := TRecebimento.Create;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecebimento.fdtrnsRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                ');
    Query.SQL.Add('     tb_recebimento.rec_id,                                            ');
    Query.SQL.Add('     tb_recebimento.rec_documento,                                     ');
    Query.SQL.Add('     tb_recebimento.rec_venda,                                         ');
    Query.SQL.Add('     tb_recebimento.rec_empresa,                                       ');
    Query.SQL.Add('     tb_recebimento.rec_tipo,                                          ');
    Query.SQL.Add('     tb_recebimento.rec_status,                                        ');
    Query.SQL.Add('     tb_recebimento.rec_cliente,                                       ');
    Query.SQL.Add('     tb_recebimento.rec_dt_emissao,                                    ');
    Query.SQL.Add('     tb_recebimento.rec_dt_vencimento,                                 ');
    Query.SQL.Add('     tb_recebimento.rec_dt_lancamento,                                 ');
    Query.SQL.Add('     tb_recebimento.rec_documento,                                     ');
    Query.SQL.Add('     ( coalesce(tb_recebimento.rec_valor, 0)                           ');
    Query.SQL.Add('       - coalesce(tb_recebimento.rec_valor_desc_cartao, 0)             ');
    Query.SQL.Add('       - coalesce(tb_recebimento.rec_valor_desconto, 0)                ');
    Query.SQL.Add('       + coalesce(tb_recebimento.rec_valor_acrescimo, 0)               ');
    Query.SQL.Add('       + coalesce(tb_recebimento.rec_valor_juros, 0) ) as VALOR_DOCUMENTO, ');
    Query.SQL.Add('     (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) as VALOR_ABERTO,   ');
    Query.SQL.Add('     (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) as VALOR_JUROS,       ');
    Query.SQL.Add('     tb_recebimento.rec_valor,                                                                                                                         ');
    Query.SQL.Add('     tb_recebimento.rec_valor_desconto,                                ');
    Query.SQL.Add('     tb_recebimento.rec_valor_desc_cartao,                             ');
    Query.SQL.Add('     tb_recebimento.rec_valor_acrescimo,                               ');
    Query.SQL.Add('     tb_recebimento.rec_valor_juros,                                   ');
    Query.SQL.Add('     tb_recebimento.rec_valor_multa,                                   ');
    Query.SQL.Add('     tb_recebimento.rec_observacao,                                    ');
    Query.SQL.Add('     tb_recebimento.rec_usuario,                                       ');
    Query.SQL.Add('     tb_recebimento.rec_aberto,                                        ');
    Query.SQL.Add('     tb_recebimento.rec_selecionado,                                   ');
    Query.SQL.Add('     tb_recebimento.rec_sistema,                                       ');
    Query.SQL.Add('     tb_recebimento.rec_pago_cartao,                                   ');
    Query.SQL.Add('     tb_recebimento.rec_boleto,                                        ');
    Query.SQL.Add('     coalesce(tb_recebimento.rec_boleto_antecipado, ''N'') as rec_boleto_antecipado, ');
    Query.SQL.Add('     tb_recebimento.rec_origem,                                        ');
    Query.SQL.Add('     tb_recebimento.rec_plano_contas,                                  ');
    Query.SQL.Add('     tb_recebimento.rec_id_origem,                                     ');
    Query.SQL.Add('     tb_recebimento.rec_nosso_numero,                                  ');
    Query.SQL.Add('     tb_recebimento.rec_caixa,                                         ');
    Query.SQL.Add('     tb_recebimento.rec_juros,                                         ');
    Query.SQL.Add('     tb_recebimento.rec_multa,                                         ');
    Query.SQL.Add('     tb_recebimento.rec_perc_comissao,                                 ');
    Query.SQL.Add('     tb_recebimento.rec_valor_comissao,                                ');
    Query.SQL.Add('     tb_recebimento.rec_vendedor,                                      ');
    Query.SQL.Add('     tb_recebimento.rec_cobrar_juros,                                  ');
    Query.SQL.Add('     tb_recebimento.rec_dias_atraso                                    ');
    Query.SQL.Add(' from tb_recebimento                                                   ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)                     ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_recebimento.rec_id = :rec_id)                               ');
    Query.SQL.Add('    )                                                                  ');
    Query.ParamByName('rec_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger           := pRecebimento;
    Query.ParamByName('data').AsDate                := pData;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vObjRecebimento.RecDocumento        := Query.FieldByName('rec_documento').AsString;
      vObjRecebimento.RecStatus           := Query.FieldByName('rec_status').AsString;
      vObjRecebimento.RecCliente          := Query.FieldByName('rec_cliente').AsInteger;
      vObjRecebimento.RecValor            := Query.FieldByName('rec_valor').AsCurrency;
      vObjRecebimento.RecValorDesconto    := Query.FieldByName('rec_valor_desconto').AsCurrency;
      vObjRecebimento.RecValorAcrescimo   := Query.FieldByName('rec_valor_acrescimo').AsCurrency;
      vObjRecebimento.RecDtEmissao        := Query.FieldByName('rec_dt_emissao').AsDateTime;
      vObjRecebimento.RecDtVencimento     := Query.FieldByName('rec_dt_vencimento').AsDateTime;
      vObjRecebimento.RecCobrarJuros      := Query.FieldByName('rec_cobrar_juros').AsString;
      vObjRecebimento.RecBoleto           := Query.FieldByName('rec_boleto').AsString;
      vObjRecebimento.RecBoletoAntecipado := Query.FieldByName('rec_boleto_antecipado').AsString;
      vObjRecebimento.RecValorJuros       := Query.FieldByName('valor_juros').AsCurrency;
      vObjRecebimento.RecValorMulta       := Query.FieldByName('rec_valor_multa').AsCurrency;
      vObjRecebimento.RecValorAberto      := Query.FieldByName('valor_aberto').AsCurrency;
      vObjRecebimento.RecIdOrigem         := Query.FieldByName('rec_id_origem').AsInteger;
      vObjRecebimento.RecCaixa            := Query.FieldByName('rec_caixa').AsInteger;
      vObjRecebimento.RecSistema          := Query.FieldByName('rec_sistema').AsString;

      if (vObjRecebimento.RecDtVencimento < pData) and (vObjRecebimento.RecCobrarJuros = 'S') then
        vObjRecebimento.RecValorTotal   := Query.FieldByName('valor_documento').AsCurrency
                                         + Query.FieldByName('rec_valor_multa').AsCurrency
                                         + Query.FieldByName('valor_juros').AsCurrency
      else
        vObjRecebimento.RecValorTotal   := Query.FieldByName('valor_documento').AsCurrency;
    end
    else
      vObjRecebimento.RecId := 0;
    Result := vObjRecebimento;
  finally
    FreeAndNil(Query);
  end;

end;

procedure DesmarcarTodosRecebimentosSelecionados(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEBIMENTO                    ');
    Query.SQL.Add(' set REC_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (REC_EMPRESA = :REC_EMPRESA) and   ');
    Query.SQL.Add('       ((REC_SELECIONADO = ''S'') or (REC_SELECIONADO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('REC_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('REC_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

// Retorna o total de recebimentos do cliente dependendo dos parametros informados
// Total de crédito ou débito ou juros aberto ou baixado
function TotalRecebimentosCliente(pCliente: integer; pAberto, pTipo: string; pTransacao: TFDTransaction): Currency;
var
  Query: TFDQuery;
  vValorTotalRecebimentos: Currency;
begin
  vValorTotalRecebimentos := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                  ' );
    Query.SQL.Add('    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO      ' );
    Query.SQL.Add('from tb_recebimento                                                                                            ' );
    Query.SQL.Add('   where                                                                                                       ' );
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)                                                              ' );
    Query.SQL.Add('   and                                                                                                         ' );
    Query.SQL.Add('      (tb_recebimento.rec_aberto = :rec_aberto)                                                                ');
    Query.SQL.Add('   and                                                                                                         ' );
    Query.SQL.Add('      (tb_recebimento.rec_cliente = :rec_cliente)                                                              ' );
    Query.SQL.Add('   and                                                                                                         ' );
    Query.SQL.Add('      (tb_recebimento.rec_tipo = :rec_tipo)                                                                      ' );
    Query.ParamByName('rec_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_aberto').AsString           := pAberto;
    Query.ParamByName('rec_cliente').AsInteger         := pCliente;
    Query.ParamByName('rec_tipo').AsString             := pTipo;
    Query.Open;
    while not(Query.Eof) do
    begin
      vValorTotalRecebimentos := vValorTotalRecebimentos + Query.FieldByName('VALOR_ABERTO').AsCurrency;
      Query.Next;
    end;
    Result := vValorTotalRecebimentos;
  finally
    FreeAndNil(Query);
  end;
end;

// Recebimento Item
procedure AbrirQueryItem(pRecebimento: Integer);
begin
  DMRecebimento.fdqryLISTA_REC_ITEM.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryLISTA_REC_ITEM.ParamByName('rit_recebimento').AsInteger := pRecebimento;
  DMRecebimento.fdqryLISTA_REC_ITEM.Open();
end;

procedure FecharQueryItem();
begin
  DMRecebimento.fdqryLISTA_REC_ITEM.Close;
  if (DMRecebimento.fdtrnsRecebimento.Active) then
    DMRecebimento.fdtrnsRecebimento.Commit;
end;

procedure IncluirMovimentacaoRecebimento(pRecebimentoItem: TRecebimentoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_RECEBIMENTO_ITEM (RIT_EMPRESA,            ');
    Query.SQL.Add('                                 RIT_RECEBIMENTO,        ');
    Query.SQL.Add('                                 RIT_SEQUENCIAL,         ');
    Query.SQL.Add('                                 RIT_ACAO,               ');
    Query.SQL.Add('                                 RIT_DT_ACAO,            ');
    Query.SQL.Add('                                 RIT_VALOR,              ');
    Query.SQL.Add('                                 RIT_HISTORICO,          ');
    Query.SQL.Add('                                 RIT_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                 RIT_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                 RIT_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                 RIT_ESPECIE_MOEDA,      ');
    Query.SQL.Add('                                 RIT_CAIXA,              ');
    Query.SQL.Add('                                 RIT_USUARIO)            ');
    Query.SQL.Add('                        values (:RIT_EMPRESA,            ');
    Query.SQL.Add('                                :RIT_RECEBIMENTO,        ');
    Query.SQL.Add('                                :RIT_SEQUENCIAL,         ');
    Query.SQL.Add('                                :RIT_ACAO,               ');
    Query.SQL.Add('                                :RIT_DT_ACAO,            ');
    Query.SQL.Add('                                :RIT_VALOR,              ');
    Query.SQL.Add('                                :RIT_HISTORICO,          ');
    Query.SQL.Add('                                :RIT_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                :RIT_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                :RIT_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                :RIT_ESPECIE_MOEDA,      ');
    Query.SQL.Add('                                :RIT_CAIXA,              ');
    Query.SQL.Add('                                :RIT_USUARIO)            ');
    // Prencher Parametros
    Query.ParamByName('RIT_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('RIT_RECEBIMENTO').AsInteger     := pRecebimentoItem.RitRecebimento;
    Query.ParamByName('RIT_SEQUENCIAL').AsInteger      := UClassRecebimento.SequencialRecItem(pRecebimentoItem.FRitRecebimento, pTransacao);
    Query.ParamByName('RIT_ACAO').AsString             := pRecebimentoItem.RitAcao;
    Query.ParamByName('RIT_DT_ACAO').AsDate            := pRecebimentoItem.RitDtAcao;
    Query.ParamByName('RIT_VALOR').AsFloat             := pRecebimentoItem.RitValor;
    Query.ParamByName('RIT_HISTORICO').AsString        := pRecebimentoItem.RitHistorico;
    Query.ParamByName('RIT_DT_LANCAMENTO').AsDateTime  := pRecebimentoItem.RitDtLancamento;
    Query.ParamByName('RIT_ORIGEM_MOVIMENTO').AsString := pRecebimentoItem.RitOrigemMovimento;
    Query.ParamByName('RIT_ORIGEM_NUMERO').AsInteger   := pRecebimentoItem.RitOrigemNumero;
    Query.ParamByName('RIT_ESPECIE_MOEDA').AsString    := pRecebimentoItem.RitEspecieMoeda;
    Query.ParamByName('RIT_USUARIO').AsInteger         := pRecebimentoItem.RitUsuario;
    if (pRecebimentoItem.RitCaixa > 0) then
      Query.ParamByName('RIT_CAIXA').AsInteger           := pRecebimentoItem.RitCaixa
    else
      Query.ParamByName('RIT_CAIXA').IsNull;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialRecItem(pRecebimento: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_recebimento_item.rit_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_recebimento_item                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :rit_empresa) and                     ');
    Query.SQL.Add('  (tb_recebimento_item.rit_recebimento = :rit_recebimento)                 ');
    Query.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rit_recebimento').AsInteger := pRecebimento;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirRecebimentoItem(pRecebimento, pSequencial: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_RECEBIMENTO_ITEM                ');
    Query.SQL.Add(' where (RIT_EMPRESA = :RIT_EMPRESA)             ');
    Query.SQL.Add('  and (RIT_RECEBIMENTO = :RIT_RECEBIMENTO)      ');
    if (pSequencial > 0) then
      Query.SQL.Add('  and (RIT_SEQUENCIAL = :RIT_SEQUENCIAL)        ');

    Query.ParamByName('RIT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('RIT_RECEBIMENTO').AsInteger := pRecebimento;
    if (pSequencial > 0) then
      Query.ParamByName('RIT_SEQUENCIAL').AsInteger := pSequencial;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarJurosRecebimento(pAcao: string; pRecebimento: Integer; pValorJuros: Currency; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  situacao: string;
begin
  // Gravar valor de Juros no Campo se Houver cobranca
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_recebimento                                   ');
    if (pAcao = 'RC') then
      Query.SQL.Add('set tb_recebimento.rec_valor_juros = coalesce(tb_recebimento.rec_valor_juros, 0) + :Valor ')
    else
    if (pAcao = 'CN') then
      Query.SQL.Add('set tb_recebimento.rec_valor_juros = coalesce(tb_recebimento.rec_valor_juros, 0) - :Valor ');
    Query.SQL.Add('where                                                   ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)           ');
    Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)                 ');

    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('Valor').AsCurrency := pValorJuros;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LancarBaixaRecebimento(pObjRecebimentoItem: TRecebimentoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  situacao: string;
begin
  // Inserir Recebimento Ítem
  UClassRecebimento.IncluirMovimentacaoRecebimento(pObjRecebimentoItem, pTransacao);
  // Buscar situação atual do documento após lancada a baixa
  situacao := UClassRecebimento.RetornaStatusRecebimento(pObjRecebimentoItem.RitRecebimento, pObjRecebimentoItem.FRitDtAcao, pTransacao);
  UClassRecebimento.AlterarStatusRecebimento(pObjRecebimentoItem.RitRecebimento, situacao, pTransacao, pObjRecebimentoItem.RitDtAcao);
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := pTransacao;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add('update tb_recebimento                            ');
//    Query.SQL.Add('set tb_recebimento.rec_status = :rec_status,     ');
//    Query.SQL.Add('    tb_recebimento.rec_dias_atraso = (datediff(day, tb_recebimento.rec_dt_vencimento, :rec_data)),  ');
//    Query.SQL.Add('    tb_recebimento.rec_aberto = :rec_aberto      ');
//    Query.SQL.Add('where                                            ');
//    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)    ');
//    Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)          ');
//    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('rec_id').AsInteger := pObjRecebimentoItem.FRitRecebimento;
//    Query.ParamByName('rec_status').AsString := situacao;
//    Query.ParamByName('rec_data').AsDateTime := pObjRecebimentoItem.RitDtAcao;
//    if (situacao = 'BX') then
//      Query.ParamByName('rec_aberto').AsString := 'N'
//    else
//      Query.ParamByName('rec_aberto').AsString := 'S';
//    Query.ExecSQL;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
end;

procedure BaixarCreditosCliente(pCliente, pOrigem_id: Integer; pValorCredito: Currency; pOrigem: string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  vValorBaixado, vValorRestante: Currency;
  objRecebimentoItem: TRecebimentoItem;
begin
  vValorRestante := pValorCredito;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                  ' );
    Query.SQL.Add('    tb_recebimento.rec_id,   ');
    Query.SQL.Add('    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO      ' );
    Query.SQL.Add('from tb_recebimento                                                                                                                                     ' );
    Query.SQL.Add('   where                                                                                                                                                ' );
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)                                                                                                       ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_aberto = ''S'')                                                                                                         ');
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_cliente = :rec_cliente)                                                                                                       ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_tipo = ''CR'')                                                                                                               ' );
    Query.ParamByName('rec_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_cliente').AsInteger         := pCliente;
    Query.Open;
    Query.First;
    while not(Query.Eof) and (vValorRestante > 0) do
    begin
      // Incluir Baixar Recebimento com Entrada
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        if (vValorRestante > Query.FieldByName('VALOR_ABERTO').AsCurrency) then
          vValorBaixado := Query.FieldByName('VALOR_ABERTO').AsCurrency
        else
          vValorBaixado := vValorRestante;

        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento := Query.FieldByName('rec_id').AsInteger;
        ObjRecebimentoItem.RitAcao := 'RC';
        ObjRecebimentoItem.RitEspecieMoeda := 'CR';
        ObjRecebimentoItem.RitDtAcao := getDate;
        ObjRecebimentoItem.RitDtLancamento := getNow;
        ObjRecebimentoItem.RitValor := vValorBaixado;
        ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO ' + pOrigem + ': ' + IntToStr(pOrigem_id);
        ObjRecebimentoItem.RitOrigemMovimento := pOrigem;
        ObjRecebimentoItem.RitOrigemNumero := pOrigem_id;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, pTransacao);
        vValorRestante := vValorRestante - vValorBaixado;
      finally
        FreeAndnil(ObjRecebimentoItem);
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirBaixaCredito(pOrigem: string; pOrigemId: integer; pTransacao: TFDTransaction); //Cancelar Baixa de Creditos de uma certa origem
var
  Query, QueryUpdate: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                      ');
    Query.SQL.Add('    tb_recebimento.rec_id,                                   ');
    Query.SQL.Add('    tb_recebimento_item.rit_sequencial                       ');
    Query.SQL.Add('from tb_recebimento_item                                     ');
    Query.SQL.Add('   left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa) ');
    Query.SQL.Add('where                                                               ');
    Query.SQL.Add('      (tb_recebimento_item.rit_empresa = :rit_empresa)              ');
    Query.SQL.Add('   and (tb_recebimento_item.rit_origem_movimento = :rit_origem_movimento)     ');
    Query.SQL.Add('   and (tb_recebimento_item.rit_origem_numero = :rit_origem_numero) ');
    Query.SQL.Add('   and (tb_recebimento_item.rit_acao = ''RC'')                      ');
    Query.SQL.Add('   and (tb_recebimento.rec_tipo = ''CR'')                           ');
    Query.SQL.Add(' order by tb_recebimento_item.rit_sequencial desc                   ');
    Query.ParamByName('rit_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rit_origem_numero').AsInteger    := pOrigemId;
    Query.ParamByName('rit_origem_movimento').AsString := pOrigem;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      // Deletar item recebimento (Baixa do credito)
      UClassRecebimento.ExcluirRecebimentoItem(Query.FieldByName('rec_id').AsInteger, Query.FieldByName('rit_sequencial').AsInteger, pTransacao);
      // Atualizar status recebimento
      UClassRecebimento.AlterarStatusRecebimento(Query.FieldByName('rec_id').AsInteger,
                                                 UClassRecebimento.RetornaStatusRecebimento(Query.FieldByName('rec_id').AsInteger, getDate, pTransacao),
                                                 pTransacao, 0);
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirAcrescimoRecebimento(pRecebimento: Integer; pValorAcresc: Currency; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  try
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEBIMENTO set                       ');
    Query.SQL.Add('     REC_VALOR_ACRESCIMO = :REC_VALOR_ACRESCIMO ');
    Query.SQL.Add(' where (REC_ID = :REC_ID) and                    ');
    Query.SQL.Add('       (REC_EMPRESA = :REC_EMPRESA)              ');

    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('rec_valor_acrescimo').AsCurrency := pValorAcresc;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaStatusRecebimento(pRecebimento: Integer; pData: TDate; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
  situacao: string;
  vValorTotal, vValorAberto: Currency;
begin
  // Verifica qual o status atual do recebimento comparando seu valor em aberto com o valor total do recebimento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                           ');
    Query.SQL.Add(' (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) as valor_aberto,        ');
    Query.SQL.Add(' (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_valor_desconto, 0)     ');
    Query.SQL.Add('  + coalesce(tb_recebimento.rec_valor_acrescimo, 0) + coalesce(tb_recebimento.rec_valor_juros, 0)) as valor_documento,                           ');
    Query.SQL.Add('  (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) as VALOR_JUROS,           ');
    Query.SQL.Add('   tb_recebimento.rec_cobrar_juros,                                                                                                              ');
    Query.SQL.Add('   coalesce(tb_recebimento.rec_valor_multa, 0) as rec_valor_multa,                                                                               ');
    Query.SQL.Add('   (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_vencimento)) as rec_dt_vencimento,                                               ');
    Query.SQL.Add('   tb_recebimento.rec_pago_cartao                                                                                                                ');
    Query.SQL.Add('from tb_recebimento ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :empresa) and ');
    Query.SQL.Add('  (tb_recebimento.rec_id = :rec_id) ');
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('data').AsDate := pData;
    Query.Open;
    Query.FetchAll;

    vValorTotal  := Query.FieldByName('valor_documento').AsCurrency;
    vValorAberto := Query.FieldByName('valor_aberto').AsCurrency;
    if (Query.FieldByName('rec_cobrar_juros').AsString = 'S') and (Query.FieldByName('rec_dt_vencimento').AsDateTime < pData) then
    begin
      vValorTotal  := vValorTotal  + Query.FieldByName('valor_juros').AsCurrency + Query.FieldByName('rec_valor_multa').AsCurrency;
    end;
    if (Query.RecordCount > 0) then
    begin
      if (vValorAberto <= 0) then
      begin
        situacao := 'BX';
      end
      else
      if (TGlobal.GetInstance.Arredondar(vValorAberto, 2) >= TGlobal.GetInstance.Arredondar(vValorTotal, 2)) then
      begin
        if (Query.FieldByName('rec_pago_cartao').AsString = 'S') then
          situacao := 'PC'
        else
          situacao := 'AB';
      end
      else
      if (TGlobal.GetInstance.Arredondar(vValorAberto, 2) > 0) and (TGlobal.GetInstance.Arredondar(vValorAberto, 2) < TGlobal.GetInstance.Arredondar(vValorTotal, 2)) then
      begin
        situacao := 'PB';
      end;
    end
    else
      situacao := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := situacao;
end;

procedure CancelarRecebimentoCriado(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  QueryDocumentos, QueryItem, Query: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
  function RetornarEspecieMoedaCredito(pRecebimento: integer): string;
  begin
    try
      QueryItem := TFDQuery.Create(nil);
      QueryItem.Connection := DMBase.fdconBase;
      QueryItem.Transaction := pTransacao;
      QueryItem.Close;
      QueryItem.SQL.Clear;
      QueryItem.SQL.Add('select first 1                                 ');
      QueryItem.SQL.Add('    tb_recebimento_item.rit_especie_moeda      ');
      QueryItem.SQL.Add('from tb_recebimento_item                       ');
      QueryItem.SQL.Add('where                                          ');
      QueryItem.SQL.Add('      (tb_recebimento_item.rit_empresa = :rit_empresa)         ');
      QueryItem.SQL.Add('   and                                                         ');
      QueryItem.SQL.Add('      (tb_recebimento_item.rit_recebimento = :rit_recebimento) ');
      QueryItem.SQL.Add('   and                                                         ');
      QueryItem.SQL.Add('      (tb_recebimento_item.rit_acao =   ''IN'')                ');
      QueryItem.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QueryItem.ParamByName('rit_recebimento').AsInteger := pRecebimento;
      QueryItem.Open();
      if (QueryItem.RecordCount > 0) then
        Result := QueryItem.FieldByName('rit_especie_moeda').AsString
      else
        Result := EmptyStr;
      QueryItem.Close;
    finally
      FreeAndNil(QueryItem);
    end;
  end;
begin
  // PRIMEIRO - SELECIONAR OS DOCUMENTOS QUE FORAM GERADOS
  try
    QueryDocumentos := TFDQuery.Create(nil);
    try
      QueryDocumentos.Connection := DMBase.fdconBase;
      QueryDocumentos.Transaction := pTransacao;
      QueryDocumentos.Close;
      QueryDocumentos.SQL.Clear;
      QueryDocumentos.SQL.Add('select ');
      QueryDocumentos.SQL.Add('  tb_recebimento.rec_tipo, ');
      QueryDocumentos.SQL.Add('  tb_recebimento.rec_id, ');
      QueryDocumentos.SQL.Add('  ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebimento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0) ) as rec_valor_documento, ');
      QueryDocumentos.SQL.Add('  tb_recebimento.rec_tipo ');
      QueryDocumentos.SQL.Add('from tb_recebimento ');
      QueryDocumentos.SQL.Add('where ');
      QueryDocumentos.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) and ');
      QueryDocumentos.SQL.Add('  (tb_recebimento.rec_status <> ''CN'') and ');
      QueryDocumentos.SQL.Add('  (tb_recebimento.rec_origem = :rec_origem ) and ');
      QueryDocumentos.SQL.Add('  (tb_recebimento.rec_id_origem = :rec_id_origem) ');
      QueryDocumentos.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QueryDocumentos.ParamByName('rec_origem').AsString := pOrigem;
      QueryDocumentos.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
      QueryDocumentos.Open;
      if (QueryDocumentos.RecordCount > 0) then
      begin
        Query := TFDQuery.Create(nil);
        try
          Query.Connection := DMBase.fdconBase;
          Query.Transaction := pTransacao;
          while not(QueryDocumentos.Eof) do
          begin
            // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
            objRecebimentoItem := TRecebimentoItem.Create;
            try
              objRecebimentoItem.RitRecebimento     := QueryDocumentos.FieldByName('rec_id').AsInteger;
              objRecebimentoItem.RitAcao            := 'CN';
              objRecebimentoItem.RitDtAcao          := getDate;
              objRecebimentoItem.RitValor           := QueryDocumentos.FieldByName('rec_valor_documento').AsFloat;
              objRecebimentoItem.RitHistorico       := 'CANCELAMENTO DO RECEBIMENTO PELO ' + pOrigem + ' NÚMERO: ' + IntToStr(pIdOrigem);
              objRecebimentoItem.RitDtLancamento    := getNow();
              objRecebimentoItem.RitOrigemMovimento := pOrigem;
              objRecebimentoItem.RitOrigemNumero    := pIdOrigem;
              objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
              // Se recebimento for do tipo CRÉDITO precisar buscar a Especie que foi incluído para cancelar
              if (QueryDocumentos.FieldByName('rec_tipo').AsString = 'CR') then
                objRecebimentoItem.RitEspecieMoeda := RetornarEspecieMoedaCredito(QueryDocumentos.FieldByName('rec_id').AsInteger);

              // Incluir Movimentação para o Recebimento
              UClassRecebimento.IncluirMovimentacaoRecebimento(objRecebimentoItem, DMRecebimento.fdtrnsRecebimento);
            finally
              FreeAndNil(objRecebimentoItem);
            end;

            // (2) - Atualizar recebimento para status de cancelado
            Query.Close;
            Query.SQL.Clear;
            Query.SQL.Add('update tb_recebimento                            ');
            Query.SQL.Add('set tb_recebimento.rec_status = :rec_status,  ');
            Query.SQL.Add('    tb_recebimento.rec_aberto = ''N''            ');
            Query.SQL.Add('where (tb_recebimento.rec_id = :rec_id) and      ');
            Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)');
            Query.ParamByName('rec_id').AsInteger := QueryDocumentos.FieldByName('rec_id').AsInteger;
            Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
            Query.ParamByName('rec_status').AsString := 'CN';
            Query.ExecSQL;

            QueryDocumentos.Next;
          end;
          Query.Close;
        finally
          FreeAndNil(Query);
        end;
      end;
      QueryDocumentos.Close;
    finally
      FreeAndNil(QueryDocumentos);
    end;
  except
    on E : Exception do
    begin
      if (pTransacao.Active) then
        pTransacao.RollbackRetaining;
      raise Exception.Create('Erro ao Cancelar Recebimento Gerado: '+E.Message);
    end;
  end;
end;


//procedure LancarMovimentacaoPlanoContas(pObjRecebimentoItem: TRecebimentoItem; pTransacao: TFDTransaction);
//var
//  ObjMovConta: TMovimentoConta;
//begin
//  ObjMovConta := TMovimentoConta.Create;
//  try
//    // Alimentar Objeto para passar por parametro
//    ObjMovConta.MovContaDebito   := pObjRecebimentoItem.RitContaDebito;
//    ObjMovConta.MovContaCredito  := pObjRecebimentoItem.RitContaCredito;
//    ObjMovConta.MovStatus        := 'P';
//    ObjMovConta.MovDtEmissao     := pObjRecebimentoItem.RitDtAcao;
//    ObjMovConta.MovDtCompensado  := pObjRecebimentoItem.RitDtAcao;
//    ObjMovConta.MovDtAgendado    := pObjRecebimentoItem.RitDtAcao;
//    ObjMovConta.MovDtLancamento  := getNow;
//    ObjMovConta.MovValor         := pObjRecebimentoItem.RitValor;
//    ObjMovConta.MovCompensado    := 'S';
//    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
//    ObjMovConta.MovHistorico     := pObjRecebimentoItem.RitHistorico;
//    ObjMovConta.MovObservacao    := EmptyStr;
//    ObjMovConta.MovOrigem        := pObjRecebimentoItem.RitOrigemMovimento;
//    ObjMovConta.MovIdOrigem      := pObjRecebimentoItem.RitOrigemNumero;
//
//    // Lançar movimentação conta bancária
//      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, pTransacao);
//
//
//  finally
//    FreeAndnil(ObjMovConta);
//  end;
//
//end;

//Função que retorna o valor da comissão por recebimento à partir do valor do recebimento e percentual de comissão.
function CalculaValorComissaoRecebimento(pPercComissao, pValorRecebimento : Currency) : Currency;
begin
  Result := 0;
  try
    Result := TGlobal.GetInstance.Arredondar(((pValorRecebimento * pPercComissao) / 100), 2);
  except
    on E : Exception do
    begin
      Result := 0;
      raise Exception.Create('Erro ao calcular comissão do recebimento: ' + E.Message);
    end;
  end;
end;

// Para Gerar Financeiro passar como Parametro
// pFormaPagto         = Id Forma Pagamento
// pIdOrigem           = Id da Movimentação que está Gerando Financeiro
// pCliente            = Cliente pra quem vai gerar Recebimentos
// pOrigem             = Movimentação que está gerando financeiro (Nota Fiscal, Pedido, Cupom)
// pDocumento          = Base para Documento do Recebimento (Numero da Nota, Numero Cupom)
// pObservação         = Observação do Recebimento
// pVendedor           = Código vendedor
// pValorTotal         = Valor Total do Financeiro que será gerado
// pValorEntrada       = Valor da Entrada (Valor à Vista)
// pPercentualComissao = Percentual de comissao para se calcular o valor correto da comissão por cada recebimento
// pTransacao          = Transação da Movimentação que está Gerando Financeiro

procedure GerarRecebimentos(pFormaPagto, pIdOrigem, pCliente, pVendedor: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pObjEspecieMoeda: array of TEspecieMoeda; pValorTotal, pValorEntrada, pPercComissao: Currency; pTransacao: TFDTransaction; pContaDebito: Integer = 0; pContaCredito: Integer = 0);
var
  QueryParcelas, Query: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
  objRecebimento: TRecebimento;
  vFormaPagto: TFormaPagto;
  vNrParcelas, vIndiceParcelas, vQtdeIndice: Integer;
  vValorParcela, vValorTotalParcelado, vValorDescCartao, vValorComissao: Currency;

  procedure IncluirValoresEntrada();
  var
    vIndiceEspecieMoeda: Integer;
  begin
    Query := TFDQuery.Create(nil);
    try
      // Buscar ID do Recebimento que será baixado
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      Query.SQL.Add(' select first 1 tb_recebimento.rec_id from tb_recebimento ');
      Query.SQL.Add(' where                                                    ');
      Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)          ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem)    ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_sistema = :rec_sistema)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')              '); //Alterado por diego 24/08/2016
      Query.SQL.Add(' order by tb_recebimento.rec_id                           ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_origem').AsString := pOrigem;
      Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
      Query.ParamByName('rec_sistema').AsString := pSistema;
      Query.Open();

      // Percorree Array de Especie de Moeda incluindo valores de entrada separados DINHEIRO, CARTAO, CHEQUE
      for vIndiceEspecieMoeda := Low(pObjEspecieMoeda) to High(pObjEspecieMoeda) do
      begin
        // Incluir Baixar Recebimento com Entrada
        objRecebimentoItem := TRecebimentoItem.Create;
        try
          if (Query.RecordCount > 0) then
          begin
            objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
            objRecebimentoItem.RitAcao            := 'RC';
            objRecebimentoItem.RitDtAcao          := getDate;
            objRecebimentoItem.RitValor           := pObjEspecieMoeda[vIndiceEspecieMoeda].EspValor;
            objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO À VISTA';
            objRecebimentoItem.RitDtLancamento    := getNow;
            objRecebimentoItem.RitOrigemMovimento := pOrigem;
            objRecebimentoItem.RitOrigemNumero    := pIdOrigem;
            objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
            objRecebimentoItem.RitEspecieMoeda    := pObjEspecieMoeda[vIndiceEspecieMoeda].EspMoeda;
            UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, pTransacao);
          end
          else
            raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
        finally
          FreeAndNil(objRecebimentoItem);
        end;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  vValorComissao := 0;
  // 1º - ABRIR FORMA PAGAMENTO
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(pFormaPagto);
  try
    // 2º - LANÇAR ENTRADA
    // if (vFormaPagto.FpgEntrada = 'S') and (pValorEntrada > 0) then
    if (pValorEntrada > 0) then
    begin
      if (pValorEntrada <= 0) then
        raise Exception.Create('Erro Forma de Pagamento com Entrada e Valor da Entrada não informado. VERIFIQUE!');

      vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, pValorEntrada);

      objRecebimento := TRecebimento.Create;
      try
        objRecebimento.RecTipo          := 'DP';
        objRecebimento.RecStatus        := 'AB';
        objRecebimento.RecCliente       := pCliente;
        objRecebimento.RecVendedor      := pVendedor;
        objRecebimento.RecDtEmissao     := getDate;
        objRecebimento.RecDtVencimento  := getDate; // Verificar Vencimento
        objRecebimento.RecDtLancamento  := getNow();
        objRecebimento.RecDocumento     := pDocumento+'-E';
        objRecebimento.RecValor         := pValorEntrada;
        objRecebimento.RecPercComissao  := pPercComissao;
        objRecebimento.RecValorComissao := vValorComissao;
        objRecebimento.RecAberto        := 'S';
        objRecebimento.RecUsuario       := TGlobal.GetInstance.UsuId;
        objRecebimento.RecOrigem        := pOrigem;
        objRecebimento.RecIdOrigem      := pIdOrigem;
        objRecebimento.RecObservacao    := pObservacao;
        objRecebimento.RecSistema       := pSistema;
        objRecebimento.RecCaixa         := TGlobal.GetInstance.EmpcRecCaixa;
        objRecebimento.RecPagoCartao    := 'N';
        objRecebimento.RecFormaPagto      := pFormaPagto;
        UClassPlanoContas.AbrirConfPlanoContas;
        try
          objRecebimento.RecPlanoContas   := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
        finally
          UClassPlanoContas.FecharConfPlanoContas;
        end;

        UClassRecebimento.IncluirRecebimento(objRecebimento, pTransacao);
      finally
        FreeAndNil(objRecebimento);
      end;
      IncluirValoresEntrada();
      // Diminui Valor de Entrada do Valor Total
      pValorTotal := pValorTotal - pValorEntrada;
    end;

    // 3º - BUSCAR PARCELAS DA FORMA DE PAGAMENTO
    try
      QueryParcelas := TFDQuery.Create(nil);
      try
        QueryParcelas.Connection := DMBase.fdconBase;
        QueryParcelas.Transaction := pTransacao;
        QueryParcelas.Close;
        QueryParcelas.SQL.Clear;
        QueryParcelas.SQL.Add('select                                                                 ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_forma_pagto,                          ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_sequencia,                            ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_prazo_dias,                           ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_especie_moeda                         ');
        QueryParcelas.SQL.Add('from tb_forma_pagto_parcelas                                           ');
        QueryParcelas.SQL.Add('where                                                                  ');
        QueryParcelas.SQL.Add('   (                                                                   ');
        QueryParcelas.SQL.Add('      (tb_forma_pagto_parcelas.fpgp_forma_pagto = :fpgp_forma_pagto)   ');
        QueryParcelas.SQL.Add('   )                                                                   ');
        QueryParcelas.SQL.Add('order by tb_forma_pagto_parcelas.fpgp_sequencia                        ');
        QueryParcelas.ParamByName('fpgp_forma_pagto').AsInteger := pFormaPagto;
        QueryParcelas.Open();
        QueryParcelas.FetchAll;
        if (QueryParcelas.RecordCount <= 0) then
          raise Exception.Create('Forma de Pagamento sem Parcelas.');
        QueryParcelas.First;
        // Se Forma de Pagamento com Entrada Numero de Parcelas recebe menos 1 pois a entrada já foi lançada
        if (vFormaPagto.FpgEntrada = 'N') then
          vNrParcelas := QueryParcelas.RecordCount
        else
        if (vFormaPagto.FpgEntrada = 'S') then
        begin
          vNrParcelas := QueryParcelas.RecordCount - 1;
          QueryParcelas.Next;
        end;
        // Se Numero de Parcelas = 0 e Valor a ser Parcelado > 0 disparo erro
        if (vNrParcelas = 0 ) and (pValorTotal > 0) then
          raise Exception.Create('Forma de Pagamento não pode parcelar o Valor à Prazo. VERIFIQUE!');

        //4º -  SE EXISTIREM PARCELAS LANÇAR RECEBIMENTOS PARCELADOS
        if ((vNrParcelas > 0) and (pValorTotal > 0)) then
        begin
          vValorTotalParcelado := 0;
          vValorDescCartao := 0;
          vIndiceParcelas := 1;
          vValorComissao := 0;

          // Calcular valor da parcela
          vValorParcela := TGlobal.GetInstance.Arredondar((pValorTotal / vNrParcelas),2);

          // Calcular valor da comissão da parcela
          vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, vValorParcela);

          // Calcular Valor descontado pela operadora do cartão, se pagamento no Cartão
          if (QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC') then
            vValorDescCartao := (vValorParcela * vFormaPagto.FpgTaxaCartao) / 100;

          while not(QueryParcelas.Eof) do
          begin
            // Se for a ultima parcela Valor da Parcela será Valor total - Total Parcelado
            if (vIndiceParcelas = vNrParcelas) then
            begin
              vValorParcela := pValorTotal - vValorTotalParcelado;
              vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, vValorParcela);
            end;

            // Alimenta Total Parcelado
            vValorTotalParcelado := vValorTotalParcelado + vValorParcela;
            Inc(vIndiceParcelas);

            objRecebimento := TRecebimento.Create;
            try
              objRecebimento.RecTipo            := 'DP';
              objRecebimento.RecStatus          := TGlobal.GetInstance.iif(QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC', 'PC', 'AB');;
              objRecebimento.RecCliente         := pCliente;
              objRecebimento.RecVendedor        := pVendedor;
              objRecebimento.RecDtEmissao       := getDate;
              objRecebimento.RecDtVencimento    := getDate + QueryParcelas.FieldByName('fpgp_prazo_dias').AsInteger;
              objRecebimento.RecDtLancamento    := getNow();
              objRecebimento.RecDocumento       := pDocumento+'-'+IntToStr(vIndiceParcelas - 1);
              objRecebimento.RecValor           := vValorParcela;
              objRecebimento.RecPercComissao    := pPercComissao;
              objRecebimento.RecValorComissao   := vValorComissao;
              objRecebimento.RecValorDescCartao := vValorDescCartao;
              objRecebimento.RecAberto          := 'S';
              objRecebimento.RecUsuario         := TGlobal.GetInstance.UsuId;
              objRecebimento.RecOrigem          := pOrigem;
              objRecebimento.RecIdOrigem        := pIdOrigem;
              objRecebimento.RecObservacao      := pObservacao;
              objRecebimento.RecSistema         := pSistema;
              objRecebimento.RecCaixa           := TGlobal.GetInstance.EmpcRecCaixa;
              objRecebimento.RecFormaPagto      := pFormaPagto;
              UClassPlanoContas.AbrirConfPlanoContas;
              try
                objRecebimento.RecPlanoContas   := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
              finally
                UClassPlanoContas.FecharConfPlanoContas;
              end;
              if (pContaDebito > 0) then
                objRecebimento.RecContaDebito   := pContaDebito;
              if (pContaCredito > 0) then
                objRecebimento.RecContaCredito  := pContaCredito;
              objRecebimento.RecPagoCartao      := TGlobal.GetInstance.iif(QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC', 'S', 'N');
              UClassRecebimento.IncluirRecebimento(objRecebimento, pTransacao);
            finally
              FreeAndNil(objRecebimento);
            end;
            QueryParcelas.Next;
          end;
        end;
      finally
        FreeAndNil(QueryParcelas);
      end;
    finally
      FreeAndNil(vFormaPagto);
    end;
  except
    on E : Exception do
    begin
      UClassRecebimento.ExcluirRecebimentosGerados(pOrigem, pIdOrigem, pTransacao);
      raise Exception.Create('Erro ao Gerar Recebimentos: '+E.Message);
    end;
  end;
end;

procedure ExcluirRecebimentosGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    // Excluir Movimentações dos Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_recebimento.rec_id from tb_recebimento    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)     ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')         ');   // Alterado por diego 17/08/2016
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem) ');
    Query.SQL.Add(' order by tb_recebimento.rec_id                      ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_Origem').AsString := pOrigem;
    Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      UClassRecebimento.ExcluirRecebimentoItem(Query.FieldByName('rec_id').AsInteger, 0, pTransacao);
      Query.Next;
    end;

    // Excluir Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_recebimento    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')          ');  // Alterado por diego 17/08/2016
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)     ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem) ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_origem').AsString := pOrigem;
    Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Relatorios
procedure AbrirQueryRelContasReceberSintetico(pStatus, pSistema, pCliente, pTipoData, pBoletos, pCartao, pQuebra, pVendedor, pRegiao, pGrupoCliente, pAntecipado, pAvalista: string; pDataBase, pDataInicial, pDataFinal: TDate; pTipoRec: string = '');
var
  SqlPadrao: String;
begin
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Close;
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Clear;
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' select                                                                                                                                                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    tb_cliente.cli_id,                                                                                                                                               ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                                                                                                     ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    tb_cliente.cli_telefone,                                                                                                                                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    tb_regiao.reg_descricao,                                                                                                                                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                                                                                                                                ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    sum(coalesce(tb_recebimento.rec_valor, 0)) as rec_valor,                                                                                                          ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    sum(coalesce(tb_recebimento.rec_valor, 0) -                                                                                                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('        coalesce(tb_recebimento.rec_valor_desc_cartao, 0) -                                                                                                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('        coalesce(tb_recebimento.rec_valor_desconto, 0) +                                                                                                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('        coalesce(tb_recebimento.rec_valor_acrescimo, 0) +                                                                                                             ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('        coalesce(iif(tb_recebimento.rec_cobrar_juros = ''S'' and :DataBase > tb_recebimento.rec_dt_vencimento, coalesce(tb_recebimento.rec_valor_multa, 0) +          ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('                      (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase)) , 0), 0)                ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('      +  (coalesce(tb_recebimento.rec_valor_juros, 0) ) ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    )as VALOR_DOCUMENTO,                                                                                                                                               ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    sum((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase))) as VALOR_ABERTO,');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    sum((select                                                                                                                                      ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('        SUM(COALESCE(tb_rec_item.rit_valor, 0)) VALOR                                                                                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    from tb_recebimento_item tb_rec_item                                                                                                                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    where                                                                                                                                            ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('       (                                                                                                                                             ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('          (tb_rec_item.rit_empresa = :rec_empresa)                                                                                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('       and                                                                                                                                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('          (tb_rec_item.rit_recebimento = tb_recebimento.rec_id)                                                                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('       and                                                                                                                                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('         (tb_rec_item.rit_acao = ''RC'')                                                                                                     ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('       ))) as VALOR_PAGO,                                                                                                                            ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    case :Tipo_Quebra when ''CLIENTE''       then tb_cliente.cli_rsocial_nome                                                                                             ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('                      when ''VENDEDOR''      then tb_vendedor.vdr_fantasia_apelido                                                                                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('                      when ''REGIAO''        then tb_regiao.reg_descricao                                                                                                 ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('                      when ''GRUPO CLIENTE'' then tb_cliente_grupo.clig_descricao                                                                                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('    end as rec_tipo_quebra                                                                                                                                                ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' from tb_recebimento                                                                                                                                                      ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('   left outer join tb_cliente on (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('   left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_vendedor.vdr_id)                                                                                          ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                                ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)                                                                                  ');
//  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('   left outer join tb_recebimento_item on (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento_item.rit_acao <> ''IN'') ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' where (tb_recebimento.rec_empresa = :rec_empresa)                                                                                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_dt_emissao <= :DataBase)                                                                                                                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_status <> ''CN'')                                                                                                                                ');

  if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
  begin
    if (pDataBase = getDate) then
    begin
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and ( ');
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add('      (tb_recebimento.rec_status in (''AB'', ''PB'')) ');
      if (pBoletos = 'S') or (pBoletos = 'T') then
        DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' or (tb_recebimento.rec_status = ''BL'') ');
      if (pCartao = 'S') then
        DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' or (tb_recebimento.rec_status = ''PC'') ');
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' ) ');
    end
    else
    begin
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase)) > 0)                                            ');
    end;
  end
  else
  if (pStatus <> EmptyStr) and (pStatus = 'B')then  // Baixados
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_status in (''BX'', ''PB'')) ')
  else
  if (pStatus <> EmptyStr) and (pStatus = 'BL')then  // Boletos
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_status = ''BL'') ')
  else
  if (pStatus <> EmptyStr) and (pStatus = 'PC')then  // Cartao
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_status = ''PC'') ');

  if (pBoletos = 'S') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_boleto = ''S'') ')
  else
  if (pBoletos = 'N') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (coalesce(tb_recebimento.rec_boleto, ''N'') <> ''S'') ');

  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_tipo <> ''CR'') ');

  if (pTipoRec <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and ( tb_recebimento.rec_origem = ''CHQ.REC'')' );

  if (pSistema = 'S') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_sistema = ''S'') ')
  else
  if (pSistema = 'N') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (coalesce(tb_recebimento.rec_sistema, ''N'') <> ''S'') ');

  if (pAntecipado = 'S') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_boleto_antecipado = ''S'') ')
  else
  if (pAntecipado = 'N') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (coalesce(tb_recebimento.rec_boleto_antecipado, ''N'') <> ''S'') ');

  if (pCliente <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_cliente = ' + pCliente + ')' );

  if (pVendedor <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_cliente.cli_vendedor = ' + pVendedor + ')' );

  if (pAvalista <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(pAvalista);

  if (pRegiao <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_cliente.cli_regiao = ' + pRegiao + ')' );

  if (pGrupoCliente <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_cliente.cli_grupo = ' + pGrupoCliente + ')' );

  if (pTipoData = 'E') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
  else
  if (pTipoData = 'V') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
  else
  if (pTipoData = 'L') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento_item.rit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
  else
  if (pTipoData = 'P') then
  begin
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and (tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' and ((tb_recebimento.rec_dt_vencimento - tb_recebimento.rec_venc_original) > 0) ' );
  end;

  if (pQuebra = 'CLIENTE') or (pQuebra = EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' group by tb_cliente.cli_rsocial_nome, tb_cliente.cli_id, tb_cliente.cli_telefone, rec_tipo_quebra, tb_vendedor.vdr_fantasia_apelido, tb_regiao.reg_descricao ')
  else
  if (pQuebra = 'VENDEDOR') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' group by rec_tipo_quebra, tb_vendedor.vdr_fantasia_apelido, tb_cliente.cli_rsocial_nome, tb_cliente.cli_telefone, tb_cliente.cli_id, tb_regiao.reg_descricao ')
  else
  if (pQuebra = 'REGIAO') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' group by rec_tipo_quebra, tb_regiao.reg_descricao, tb_cliente.cli_rsocial_nome, tb_cliente.cli_telefone, tb_cliente.cli_id, tb_vendedor.vdr_fantasia_apelido ')
  else
  if (pQuebra = 'GRUPO CLIENTE') then
    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' group by rec_tipo_quebra, tb_regiao.reg_descricao, tb_cliente.cli_rsocial_nome, tb_cliente.cli_telefone, tb_cliente.cli_id, tb_vendedor.vdr_fantasia_apelido ');

  if (pQuebra = 'CLIENTE') or (pQuebra = EmptyStr) then
  begin
    if (pStatus = 'A') then
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' order by tb_cliente.cli_rsocial_nome, tb_cliente.cli_id, rec_tipo_quebra, tb_vendedor.vdr_fantasia_apelido, tb_regiao.reg_descricao, VALOR_ABERTO desc')
    else
    if (pStatus = 'B') then
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' order by tb_cliente.cli_rsocial_nome, tb_cliente.cli_id, rec_tipo_quebra, tb_vendedor.vdr_fantasia_apelido, tb_regiao.reg_descricao, VALOR_PAGO desc')
    else
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' order by tb_cliente.cli_rsocial_nome, tb_cliente.cli_id, rec_tipo_quebra, tb_vendedor.vdr_fantasia_apelido, tb_regiao.reg_descricao, VALOR_DOCUMENTO desc');
  end
  else
  begin
    if (pQuebra = 'VENDEDOR') then
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' order by rec_tipo_quebra, tb_vendedor.vdr_fantasia_apelido, tb_cliente.cli_rsocial_nome, tb_cliente.cli_id, tb_regiao.reg_descricao ')
    else
    if (pQuebra = 'REGIAO') then
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' order by rec_tipo_quebra, tb_regiao.reg_descricao, tb_cliente.cli_rsocial_nome, tb_cliente.cli_id, tb_vendedor.vdr_fantasia_apelido ')
    else
    if (pQuebra = 'GRUPO CLIENTE') then
      DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.Add(' order by rec_tipo_quebra, tb_regiao.reg_descricao, tb_cliente.cli_rsocial_nome, tb_cliente.cli_id, tb_vendedor.vdr_fantasia_apelido ');
  end;
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.ParamByName('rec_empresa').AsInteger := TGLobal.GetInstance.EmpId;
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.ParamByName('Tipo_Quebra').AsString := pQuebra;
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.ParamByName('DataBase').AsDate      := pDataBase;

//  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlreceber.txt');

  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Open();
end;

procedure FecharQueryRelContasReceberSintetico;
begin
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Close;
  if (DMRecebimento.fdtrnsRecebimento.Active) then
    DMRecebimento.fdtrnsRecebimento.Commit;
end;

procedure AbrirQueryRelContasReceberAnaliticoRDPrint(pStatus, pCliente, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecebimento.fdqryRel_Contas_Receber_Analitico);
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Clear;
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(SqlPadrao);
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' where (tb_recebimento.rec_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_status in (''AB'', ''PB'', ''PC'', ''BL'')) ')
  else
  if (pStatus <> EmptyStr) and (pStatus = 'B')then  // Baixados
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_status in (''BX'', ''PB'')) ')
  else
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_status <> ''CN'') ');

  if (pCliente <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_cliente = ' + pCliente + ')' );

  if (pTipoData = 'E') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
  else
  if (pTipoData = 'V') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_id desc');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.Open();
end;

procedure AbrirQueryRelContasReceberAnalitico(pStatus, pSistema, pCliente, pTipoData, pBoletos, pCartao, pQuebra, pVendedor, pRegiao, pGrupoCliente, pAntecipado, vOrdem, pAvalista: string; pDataBase, pDataInicial, pDataFinal: TDate; pTipoRec: string = '');
var
  SqlPadrao: String;
begin
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.Close;
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Clear;
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' select distinct                                                                    ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_cliente.cli_id,                                                             ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                   ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_cliente.cli_telefone,                                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_regiao.reg_descricao,                                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_recebimento.rec_id,                                                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     case tb_recebimento.rec_tipo when ''DP'' then ''DÉBITO''                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                  when ''CR'' then ''CRÉDITO''                      ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                  when ''JR'' then ''JUROS''                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                  end as rec_tipo,                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     case tb_recebimento.rec_status when ''AB'' then ''ABERTO''                     ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                    when ''BX'' then ''BAIXADO''                    ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                    when ''PB'' then ''PARC.BX''                    ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                    when ''PC'' then ''PG.CC''                      ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                    when ''BL'' then ''BOLETO''                     ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                    when ''BN'' then ''NEGOCIADO''                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                    end as rec_status,                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('    case tb_recebimento.rec_sistema when ''S'' then ''SIM''                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                    else ''NAO''                                    ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                   end as rec_sistema,                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_recebimento.rec_documento,                                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_recebimento.rec_dt_emissao,                                                 ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_recebimento.rec_dt_vencimento,                                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_recebimento.rec_valor,                                                      ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('       (coalesce(tb_recebimento.rec_valor, 0)                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('         - coalesce(tb_recebimento.rec_valor_desc_cartao, 0)                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('         - coalesce(tb_recebimento.rec_valor_desconto, 0)                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('         + coalesce(tb_recebimento.rec_valor_acrescimo, 0)                          ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('         + coalesce(iif(tb_recebimento.rec_cobrar_juros = ''S'' and :DataBase > tb_recebimento.rec_dt_vencimento, coalesce(tb_recebimento.rec_valor_multa, 0) +  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                 (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase)), 0), 0)  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('         + (coalesce(tb_recebimento.rec_valor_juros, 0)                           ) ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('        ) as VALOR_DOCUMENTO,                                                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase))) as VALOR_ABERTO,  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     (select SUM(COALESCE(tb_rec_item.rit_valor, 0)) VALOR from tb_recebimento_item tb_rec_item                                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('              where                                                                                                                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                (                                                                                                                                    ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                   (tb_rec_item.rit_empresa = :rec_empresa)                                                                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                and                                                                                                                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                   (tb_rec_item.rit_recebimento = tb_recebimento.rec_id)                                                                     ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                and                                                                                                                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                  (tb_rec_item.rit_acao = ''RC'')                                                                                            ');

  if (pTipoData = 'L') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_rec_item.rit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                )) as VALOR_PAGO,                                                                                                                    ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     case :Tipo_Quebra when ''CLIENTE''       then tb_recebimento.rec_cliente || '' - '' || tb_cliente.cli_rsocial_nome || ''  Telefone: '' || coalesce(tb_cliente.cli_telefone, ''#########'') ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                       when ''EMISSAO''       then tb_recebimento.rec_dt_emissao                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                       when ''VENCIMENTO''    then tb_recebimento.rec_dt_vencimento                        ');

  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                       when ''VENDEDOR''      then tb_vendedor.vdr_fantasia_apelido                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                       when ''REGIAO''        then tb_regiao.reg_descricao                                 ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                       when ''GRUPO CLIENTE'' then tb_cliente_grupo.clig_descricao                         ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                       when ''LIQUIDAÇÃO''    then (select first 1 tb_rec_liquidacao.rit_dt_acao from tb_recebimento_item tb_rec_liquidacao ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                                  where                                                                                     ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                                  ((tb_rec_liquidacao.rit_empresa = :rec_empresa)                                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                                  and                                                                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                                  (tb_rec_liquidacao.rit_recebimento = tb_recebimento.rec_id)                               ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                                  and                                                                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                                  (tb_rec_liquidacao.rit_acao <> ''IN''))                                                   ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('                                                  order by tb_rec_liquidacao.rit_sequencial desc)                                           ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     end as rec_tipo_quebra,                                                                               ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     tb_recebimento.rec_forma_pagto,                                                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     (tb_recebimento.rec_forma_pagto || '' - '' || tb_forma_pagto.fpg_descricao) as fpg_descricao,         ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('     (select first 1 tb_rec_data.rit_dt_acao from tb_recebimento_item tb_rec_data                          ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('      where                                                                                                ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('      ((tb_rec_data.rit_empresa = :rec_empresa)                                                            ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('      and                                                                                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('      (tb_rec_data.rit_recebimento = tb_recebimento.rec_id)                                                ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('      and                                                                                                  ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('      (tb_rec_data.rit_acao <> ''IN''))                                                                    ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('      order by tb_rec_data.rit_sequencial desc) as rit_dt_acao                                             ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' from tb_recebimento                                                                                                                                     ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('    left outer join tb_cliente on (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                       ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('    left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_vendedor.vdr_id)                                                                        ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                              ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)                                                                ');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('    left outer join tb_forma_pagto on (tb_recebimento.rec_forma_pagto = tb_forma_pagto.fpg_id)                                                           ');

  if (pTipoData = 'L') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('    left outer join tb_recebimento_item on (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento_item.rit_acao <> ''IN'') ');

  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' where (tb_recebimento.rec_empresa = :rec_empresa )');
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_dt_emissao <= :DataBase)' );
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_status <> ''CN'') ');

  if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
  begin
    if (pDataBase = getDate) then
    begin
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and ( ');
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add('  (tb_recebimento.rec_status in (''AB'', ''PB'')) ');
      if (pBoletos = 'S') or (pBoletos = 'T') then
        DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' or (tb_recebimento.rec_status = ''BL'') ');
      if (pCartao = 'S') then
        DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' or (tb_recebimento.rec_status = ''PC'') ');
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(') ');
    end
    else
    begin
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase)) > 0) ');
    end;
  end
  else
  if (pStatus = 'B')then  // Baixados
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_status in (''BX'', ''PB'')) ')
  else
  if (pStatus = 'BL')then  // Boleto
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_status = ''BL'') ')
  else
  if (pStatus = 'PC')then  // Cartao
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_status = ''PC'') ');

  if (pBoletos = 'S') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_boleto = ''S'') ')
  else
  if (pBoletos = 'N') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (coalesce(tb_recebimento.rec_boleto, ''N'') <> ''S'') ');

  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_tipo <> ''CR'') ');

  if (pSistema = 'S') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_sistema = ''S'') ')
  else
  if (pSistema = 'N') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (coalesce(tb_recebimento.rec_sistema, ''N'') <> ''S'') ');

  if (pTipoRec <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and ( tb_recebimento.rec_origem = ''CHQ.REC'')' );

  if (pBoletos <> 'N') then
  begin
    if (pAntecipado = 'S') then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_boleto_antecipado = ''S'') ')
    else
    if (pAntecipado = 'N') then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (coalesce(tb_recebimento.rec_boleto_antecipado, ''N'') <> ''S'') ');
  end;

  if (pCliente <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_cliente = ' + pCliente + ')' );

  if (pVendedor <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_cliente.cli_vendedor = ' + pVendedor + ')' );

  if (pAvalista <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(pAvalista);

  if (pRegiao <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_cliente.cli_regiao = ' + pRegiao + ')' );

  if (pGrupoCliente <> EmptyStr) then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_cliente.cli_grupo = ' + pGrupoCliente + ')' );

  if (pTipoData = 'E') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
  else
  if (pTipoData = 'V') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
  else
  if (pTipoData = 'L') then
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento_item.rit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )

  else
  if (pTipoData = 'P') then
  begin
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and (tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' and ((tb_recebimento.rec_dt_vencimento - tb_recebimento.rec_venc_original) > 0)         ' );
  end;

  if (pQuebra = 'CLIENTE') then
  begin
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_cliente.cli_rsocial_nome, tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_cliente.cli_rsocial_nome, tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_cliente.cli_rsocial_nome, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_cliente.cli_rsocial_nome, VALOR_DOCUMENTO');
  end
  else
  if (pQuebra = 'EMISSAO') then
  begin
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_emissao, tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_emissao, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_emissao, VALOR_DOCUMENTO');
  end
  else
  if (pQuebra = 'VENCIMENTO') then
  begin
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_vencimento, tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_vencimento, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_recebimento.rec_dt_vencimento, VALOR_DOCUMENTO');
  end
  else
  if (pQuebra = 'LIQUIDACAO') then
  begin
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, VALOR_DOCUMENTO');
  end
  else
  if (pQuebra = 'VENDEDOR') then
  begin
    //DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento.rec_dt_vencimento, tb_cliente.cli_rsocial_nome, tb_recebimento.rec_id desc')
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_vendedor.vdr_fantasia_apelido, VALOR_DOCUMENTO');
  end
  else
  if (pQuebra = 'NOTA FISCAL') then
  begin
    //DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_vencimento, tb_cliente.cli_rsocial_nome')
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, VALOR_DOCUMENTO');
  end
  else
  if (pQuebra = 'REGIAO') then
  begin
    //DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_regiao.reg_descricao, tb_recebimento.rec_dt_vencimento, tb_cliente.cli_rsocial_nome, tb_recebimento.rec_id desc')
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_regiao.reg_descricao, tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_regiao.reg_descricao, tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_regiao.reg_descricao, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by tb_regiao.reg_descricao, VALOR_DOCUMENTO');
  end
  else
  if (pQuebra = 'GRUPO CLIENTE') then
  begin
    //DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_vencimento, tb_cliente.cli_rsocial_nome')
    if vOrdem = 'EMISSAO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_emissao')
    else
    if vOrdem = 'VENCIMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_dt_vencimento')
    else
    if vOrdem = 'DOCUMENTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, tb_recebimento.rec_documento')
    else
    if vOrdem = 'VALOR DCTO' then
      DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.Add(' order by rec_tipo_quebra, VALOR_DOCUMENTO');
  end;

  DMRecebimento.fdqryRel_Contas_Receber_Analitico.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.ParamByName('Tipo_Quebra').AsString := pQuebra;
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.ParamByName('DataBase').AsDate := pDataBase;

//  DMRecebimento.fdqryRel_Contas_Receber_Analitico.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlreceber.txt');

  DMRecebimento.fdqryRel_Contas_Receber_Analitico.Open();
end;

procedure FecharQueryRelContasReceberAnalitico;
begin
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.Close;
end;

//Relatórios fechamento de caixa
procedure AbrirQueryRelCxSintetico(pDataInicial, pDataFinal: TDate; pUsuario: Integer; pOrigem: string = '');
var
  SqlPadrao: String;
begin
  DMRecebimento.fdqryRel_Cx_Sintetico.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecebimento.fdqryRel_Cx_Sintetico);
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Clear;
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add(SqlPadrao);

  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add(' where                                                                                   ');
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('    (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')      ');
  if (pOrigem <> '') then
    DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('  and (tb_recebimento_item.rit_origem_movimento = ' + QuotedStr(pOrigem) + ')      ');
  if (pUsuario > 0) then
    DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('  and (tb_recebimento_item.rit_usuario = ' + IntToStr(pUsuario) + ')      ');
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('  and                                                                                    ');
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('    (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('  and ((tb_recebimento_item.rit_especie_moeda = ''DN'') or (tb_recebimento_item.rit_especie_moeda = ''CH'') or (tb_recebimento_item.rit_especie_moeda = ''CC'') or (tb_recebimento_item.rit_especie_moeda = ''BL'')) ');
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('  and                                                                                    ');
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC'')   ');
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('        or                                                                               ');
  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add('        (tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''IN'') and (tb_recebimento_item.rit_origem_movimento <> ''MANUAL''))  ');

  DMRecebimento.fdqryRel_Cx_Sintetico.SQL.Add(' group by tb_recebimento_item.rit_dt_acao, tb_recebimento_item.rit_especie_moeda         ');

  DMRecebimento.fdqryRel_Cx_Sintetico.Open();
end;

procedure FecharQueryRelCxSintetico;
begin
  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Close;
  if (DMRecebimento.fdtrnsRecebimento.Active) then
    DMRecebimento.fdtrnsRecebimento.Commit;
end;

procedure AbrirQueryRelCxAnalitico(pDataInicial, pDataFinal: TDate; pUsuario: Integer; pOrigem: string = '');
var
  SqlPadrao: String;
begin
  DMRecebimento.fdqryRel_Cx_Analitico.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecebimento.fdqryRel_Cx_Analitico);
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Clear;
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add(SqlPadrao);
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add(' where                                                                                   ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('    (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')      ');
  if (pOrigem <> '') then
    DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('  and (tb_recebimento_item.rit_origem_movimento = ' + QuotedStr(pOrigem) + ')          ');
  if (pUsuario > 0) then
    DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('  and (tb_recebimento_item.rit_usuario = ' + IntToStr(pUsuario) + ')      ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('  and                                                                                    ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('    (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('  and ((tb_recebimento_item.rit_especie_moeda = ''DN'') or (tb_recebimento_item.rit_especie_moeda = ''CH'') or (tb_recebimento_item.rit_especie_moeda = ''CC'') or (tb_recebimento_item.rit_especie_moeda = ''BL''))   ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('  and                                                                                    ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC'')   ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('        or                                                                               ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('        (tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''IN'') and (tb_recebimento_item.rit_origem_movimento <> ''MANUAL''))  ');


  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add(' group by tb_recebimento_item.rit_dt_acao,          ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('     tb_recebimento_item.rit_especie_moeda,         ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('     tb_recebimento.rec_cliente,                    ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('     tb_cliente.cli_rsocial_nome,                   ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('     tb_estado.est_sigla,                           ');
  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('     tb_cidade.cid_nome                             ');

  DMRecebimento.fdqryRel_Cx_Analitico.SQL.Add('Order by tb_recebimento_item.rit_dt_acao, tb_recebimento_item.rit_especie_moeda');
  DMRecebimento.fdqryRel_Cx_Analitico.Open();

end;

procedure FecharQueryRelCxAnalitico;
begin
  DMRecebimento.fdqryRel_Contas_Receber_Analitico.Close;
  if (DMRecebimento.fdtrnsRecebimento.Active) then
    DMRecebimento.fdtrnsRecebimento.Commit;
end;

procedure AbrirQueryRelCxAnaliticoFormaPgto(pDataInicial, pDataFinal: TDate; pUsuario: Integer; pOrigem: string = '');
var
  SqlPadrao: String;
begin
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto);
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Clear;
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add(SqlPadrao);
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add(' where                                                                                   ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('    (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')      ');
  if (pOrigem <> '') then
    DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('  and (tb_recebimento_item.rit_origem_movimento = ' + QuotedStr(pOrigem) + ')          ');
  if (pUsuario > 0) then
    DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('  and (tb_recebimento_item.rit_usuario = ' + IntToStr(pUsuario) + ')      ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('  and                                                                                    ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('    (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('  and ((tb_recebimento_item.rit_especie_moeda = ''DN'') or (tb_recebimento_item.rit_especie_moeda = ''CH'') or (tb_recebimento_item.rit_especie_moeda = ''CC'') or (tb_recebimento_item.rit_especie_moeda = ''BL''))   ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('  and                                                                                    ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC'')   ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('        or                                                                               ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add('        (tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''IN'') and (tb_recebimento_item.rit_origem_movimento <> ''MANUAL''))  ');
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.SQL.Add(' group by tb_recebimento_item.rit_especie_moeda         ');

  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.Open();
end;

procedure FecharQueryRelCxAnaliticoFormaPgto;
begin
  DMRecebimento.fdqryRel_Cx_Analitico_Forma_Pgto.Close;
  if (DMRecebimento.fdtrnsRecebimento.Active) then
    DMRecebimento.fdtrnsRecebimento.Commit;
end;

// Retornar ID Recebimento pelo Nosso Numero de Dados Importados
function RetornarIdRecebimentoNossoNumero(pNossoNumero, pDocumento: String; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                               ');
    Query.SQL.Add('    coalesce(tb_recebimento.rec_id, 0) as rec_id                     ');
    Query.SQL.Add('from tb_recebimento                                                  ');
    Query.SQL.Add('   where                                                             ');
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)                    ');
    Query.SQL.Add('   and                                                               ');
    Query.SQL.Add('      (Trim(tb_recebimento.rec_documento) = :rec_documento)          ');
    Query.SQL.Add('   and                                                               ');
    Query.SQL.Add('      (tb_recebimento.rec_status <> ''CN'')                          ');


    if not(pNossoNumero = EmptyStr) then
    begin
      Query.SQL.Add('   and                                                               ');
      Query.SQL.Add('      (Trim(leading ''0'' from tb_recebimento.rec_nosso_numero) = :rec_nosso_numero) ');
      Query.ParamByName('rec_nosso_numero').AsString    := pNossoNumero;
    end;

    Query.ParamByName('rec_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_documento').AsString       := pDocumento;

    Query.Open;
    Result := Query.FieldByName('rec_id').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

procedure EmitirBoleto(pBoletoConf: Integer);
var
  vStatusNF: string;
  vAberturaPedido: TParametro;
  vBoletoConf: integer;
begin
  try
    // Boletos
//    vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
//    if (vBoletoConf = 0) then
//    begin
//      if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
//      begin
//        Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
//        try
//          FrmCadBoletoConf.ShowModal;
//        finally
//          FreeAndNil(FrmCadBoletoConf);
//        end;
//      end
//      else
//        Exit;
//    end;
    vBoletoConf := pBoletoConf;
    try
      // abrir Query Pedido e Recebimntos
      vAberturaPedido.pInteger01 := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
      UClassRecebimento.GerarBoletos(vBoletoConf);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure GerarBoletos(pBoletoConf: integer);
var
  vBoleto:  TBoleto;
  vCliente, vAvalista: TCliente;
  vParcela, vTM: Integer;
  vAberturaConf: TParametro;
begin
  // NÃO EXCLUIR BOLETOS ass: Diego
  vParcela := 0;
  vTM := 0;
  // Incluir Boletos SISTEMA = SIM
  vAberturaConf.pInteger01 := pBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO BOLETOS...', 000);
  try
    vBoleto := TBoleto.Create;
    vCliente := UClassCliente.RetornarDadosCliente(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_CLIENTE.AsInteger);
    try
      vBoleto.BolId                   := TGlobal.GetInstance.proximoID('TB_BOLETO');
      vBoleto.BolBoletoConf           := pBoletoConf;
      vBoleto.BolSelecionado          := 'S';
      vBoleto.BolStatus               := 'A';
      vBoleto.BolCarteira             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
      vBoleto.BolEspecieDoc           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
      vBoleto.BolDocumento            := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString;
      vBoleto.BolParcela              := vParcela + 1;
      vBoleto.BolDtDocumento          := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
      vBoleto.BolDtVencimento         := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
      vBoleto.BolDtLancamento         := getNow;
//      vBoleto.BolNossoNumero          := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsString;

      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PAG_FACIL.AsString = 'S') then
      begin
        vTM := Length(DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString);

        if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString <> 'BL') then
        begin
          vBoleto.BolNossoNumero := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString +
                                    TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(TGlobal.GetInstance.proximoID('TB_PAG_FACIL')), '0', (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TAM_NOSSO_NUM.AsInteger - vTM));

          vBoleto.BolAvalistaNome := TGlobal.GetInstance.EmpRazao_social;
          vBoleto.BolAvalistaCnpjCpf := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj);
          vBoleto.BolAvalistaEndereco := TGlobal.GetInstance.EmpEndereco;
          vBoleto.BolAvalistaNumero := TGlobal.GetInstance.EmpNumero;
          vBoleto.BolAvalistaCompl := TGlobal.GetInstance.EmpComplemento;
          vBoleto.BolAvalistaBairro := TGlobal.GetInstance.EmpBairro;
          vBoleto.BolAvalistaCidade := TGlobal.GetInstance.CidNome;
          vBoleto.BolAvalistaUf := TGlobal.GetInstance.EstSigla;
          vBoleto.BolAvalistaFone := TGlobal.GetInstance.EmpTelefone;
          vBoleto.BolAvalistaCep := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCep);
        end
        else
          vBoleto.BolNossoNumero := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_NOSSO_NUMERO.AsString;
      end
      else
      begin
        //Na GramDecor como o id está maior que 1.000.000 tive que fazer essa rotina para funcionar
        //pois, o boleto do santander estava dando problema
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsInteger > 0) then
          vBoleto.BolNossoNumero := IntToStr(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger -
                                             DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsInteger)
        else
        begin
          if (DMBoleto.ACBrBoleto.Banco.TipoCobranca = cobSicred) then
          begin
            vBoleto.BolNossoNumero := Copy(TGlobal.GetInstance.PreencherEspacoEsquerda(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsString,
                                                                                       '0',
                                                                                       10), 6, 5);

          end
          else
            vBoleto.BolNossoNumero := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsString;
        end;
      end;

      vBoleto.BolValorDocumento       := DMRecebimento.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency;
      vBoleto.BolValorAbatimento      := 0;
      vBoleto.BolDtAbatimento         := 0;
      vBoleto.BolValorMoraJuros       := 0;
      vBoleto.BolDtMoraJuros          := 0;
      vBoleto.BolValorDesconto        := 0;
      vBoleto.BolDtDesconto           := 0;
      vBoleto.BolPercentualMulta      := 0;
      vBoleto.BolDtProtesto           := 0;
      vBoleto.BolcProtestoTipo        := EmptyStr;
      vBoleto.BolcJurosTipo           := EmptyStr;

      // abatimento
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
      begin
        vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
          vBoleto.BolDtAbatimento  := (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
      end;

      // Desconto
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency > 0) then
      begin
        vBoleto.BolValorDesconto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency;
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger > 0) then
          vBoleto.BolDtDesconto := (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger);
      end;

      // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
      begin
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
        begin
          // Taxa juros mensal transformar em Valor Por dia
          vBoleto.BolCodigoMora := '1';
          vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
          vBoleto.BolPercentualJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
        end
        else
        begin
          vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
          vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
        end;

        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
          vBoleto.BolDtMoraJuros := (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
        else
          vBoleto.BolDtMoraJuros := 0;
      end;

      // Multa
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
      begin
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
        begin
          vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMRecebimento.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency)
        end
        else
        begin
          vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
        end;
      end;

      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_DIAS.AsInteger > 0) then
        vBoleto.BolDtMulta := (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_DIAS.AsInteger)
      else
        vBoleto.BolDtMulta := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;

      if not(vBoleto.BolDtMoraJuros > 0) then
        vBoleto.BolDtMoraJuros := 0;

      // Protesto
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
      begin
        vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
        vBoleto.BolDtProtesto    := (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
      end;

      vBoleto.BolLocalPag             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString;  //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';
      vBoleto.BolMensagem             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MENSAGEM.AsString;   //'MORA DE 0,57 AO DIA, A PARTIR DE ' + DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString + '. SE NÃO PAGO ENVIAR PARA CARTÓRIO 5 DIAS CORRIDOS APÓS O VENCIMENTO.';
      vBoleto.BolRecebimento          := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
      vBoleto.BolOrigem               := 'MANUAL';
      vBoleto.BolIdOrigem             := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;

      vBoleto.BolSacadoNome           := vCliente.CliRSocialNome;
      vBoleto.BolSacadoCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
      vBoleto.BolSacadoEndereco       := vCliente.CliEndereco;
      vBoleto.BolSacadoNumero         := vCliente.CliNumero;
      vBoleto.BolSacadoCompl          := vCliente.CliComplemento;
      vBoleto.BolSacadoBairro         := vCliente.CliBairro;
      vBoleto.BolSacadoCidade         := vCliente.CliCidade.CidNome;
      vBoleto.BolSacadoUf             := vCliente.CliCidade.CidUF;
      vBoleto.BolSacadoCep            := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);

      if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_AVALISTA.AsInteger > 0) then
      begin
        vAvalista := UClassCliente.RetornarDadosCliente(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_AVALISTA.AsInteger);
        try
          vBoleto.BolAvalistaNome           := vAvalista.CliRSocialNome;
          vBoleto.BolAvalistaCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vAvalista.CliCnpjCpf);
          vBoleto.BolAvalistaEndereco       := vAvalista.CliEndereco;
          vBoleto.BolAvalistaNumero         := vAvalista.CliNumero;
          vBoleto.BolAvalistaCompl          := vAvalista.CliComplemento;
          vBoleto.BolAvalistaBairro         := vAvalista.CliBairro;
          vBoleto.BolAvalistaCidade         := vAvalista.CliCidade.CidNome;
          vBoleto.BolAvalistaUf             := vAvalista.CliCidade.CidUF;
          vBoleto.BolAvalistaFone           := vAvalista.CliTelefone;
          vBoleto.BolAvalistaCep            := TGlobal.GetInstance.RemoveMascara(vAvalista.CliCep);
        finally
          FreeAndNil(vAvalista);
        end;
      end;
      // Incluir Boleto
      if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') then
        UClassBoleto.IncluirBoleto(vBoleto, DMRecebimento.fdtrnsRecebimento);
    finally
      FreeAndNil(vCliente);
      FreeAndNil(vBoleto);
    end;
    DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
  finally
    FreeAndNil(vHint);
    UClassBoleto.FecharQueryBoletoConf;
  end;

  if (DMRecebimento.fdtrnsRecebimento.Active) then
    DMRecebimento.fdtrnsRecebimento.CommitRetaining;

  try
    // Abrir Query Boletos
    UClassBoleto.FiltrarQueryListaBoletos(EmptyStr, EmptyStr, EmptyStr, 'MANUAL', DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsString, EmptyStr, EmptyStr, 0, 0);
    // Imprimir boletos originados desse PDV
    UClassBoleto.ImprimirBoletos;
    UClassBoleto.MarcarBoletos('N');
  finally
    UClassBoleto.FecharQueryListaBoletos;
  end;
end;

procedure AbrirQueryRelComissaoSintetico(pVendedor : Integer; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: string;
begin
  DMRecebimento.fdqryRelComissaoSintetico.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecebimento.fdqryRelComissaoSintetico);
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Clear;
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add(SqlPadrao);
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add(' where                                                                                   ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('       (                                                                                 ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('          (tb_recebimento.rec_empresa = :rec_empresa)                                    ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('       and                                                                               ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('          (tb_recebimento.rec_dt_emissao between :data_inicial and :data_final)          ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('       and                                                                               ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('          (tb_recebimento.rec_vendedor > 0)                                              ');

  if (pVendedor > 0) then
  begin
    DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('       and                                                                             ');
    DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('          (tb_recebimento.rec_vendedor = :rec_vendedor)                                ');
    DMRecebimento.fdqryRelComissaoSintetico.ParamByName('rec_vendedor').AsInteger := pVendedor;
  end;

  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('       and                                                                               ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('          (tb_recebimento.rec_tipo = ''DP'')                                             ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('       )                                                                                 ');
  DMRecebimento.fdqryRelComissaoSintetico.SQL.Add('    group by tb_vendedor.vdr_rsocial_nome                                                ');

  DMRecebimento.fdqryRelComissaoSintetico.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryRelComissaoSintetico.ParamByName('data_inicial').AsDate := pDataInicial;
  DMRecebimento.fdqryRelComissaoSintetico.ParamByName('data_final').AsDate := pDataFinal;
  DMRecebimento.fdqryRelComissaoSintetico.Open();
end;

procedure FecharQueryRelComissaoSintetico;
begin
  DMRecebimento.fdqryRelComissaoSintetico.Close();
end;

procedure AbrirQueryRelComissaoAnalitico(pVendedor : Integer; pDataInicial, pDataFinal: TDate);
begin
  DMRecebimento.fdqryRelComissaoAnalitico.Close();
  DMRecebimento.fdqryRelComissaoAnalitico.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryRelComissaoAnalitico.ParamByName('data_inicial').AsDate := pDataInicial;
  DMRecebimento.fdqryRelComissaoAnalitico.ParamByName('data_final').AsDate := pDataFinal;
  DMRecebimento.fdqryRelComissaoAnalitico.ParamByName('rec_vendedor').AsInteger := pVendedor;
  DMRecebimento.fdqryRelComissaoAnalitico.Open();
end;

procedure FecharQueryRelComissaoAnalitico;
begin
  DMRecebimento.fdqryRelComissaoAnalitico.Close();
end;

procedure AbrirQueryRelMensalista(pVendedor : Integer; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: string;
begin
  DMRecebimento.fdqryRelMensalistaVendedor.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecebimento.fdqryRelMensalistaVendedor);
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Clear;
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add(SqlPadrao);
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add(' where                                                                                   ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('       (                                                                                 ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('          (tb_recebimento.rec_empresa = :rec_empresa)                                    ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('       and                                                                               ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('          (tb_recebimento.rec_dt_vencimento between :data_inicial and :data_final)          ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('       and                                                                               ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('          (tb_recebimento.rec_tipo = ''DP'')                                             ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('       and                                                                               ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('          (tb_recebimento.rec_status <> ''CN'')                                           ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('       and                                                                               ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('          (tb_recebimento.rec_valor_comissao > 0)                                        ');

  if (pVendedor > 0) then
  begin
    DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('       and                                                                               ');
    DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('          (tb_recebimento.rec_vendedor = :rec_vendedor)                                  ');
    DMRecebimento.fdqryRelMensalistaVendedor.ParamByName('rec_vendedor').AsInteger := pVendedor;
  end;

  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add('       )                                                                                 ');
  DMRecebimento.fdqryRelMensalistaVendedor.SQL.Add(' group by tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_id, tb_cliente.cli_fantasia_apelido, tb_cliente.cli_id');

  DMRecebimento.fdqryRelMensalistaVendedor.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryRelMensalistaVendedor.ParamByName('data_inicial').AsDate := pDataInicial;
  DMRecebimento.fdqryRelMensalistaVendedor.ParamByName('data_final').AsDate := pDataFinal;
  DMRecebimento.fdqryRelMensalistaVendedor.Open();

  if (pVendedor = 0) then
  begin
    DMRecebimento.fdqryRelMensalistaPreposto.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMRecebimento.fdqryRelMensalistaPreposto.Open();
  end;
end;

procedure FecharQueryRelMensalista;
begin
  DMRecebimento.fdqryRelMensalistaVendedor.Close();
end;


// Movimentar Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
  // Se não for Origem Manual não movimento pois origem já movimentou
  if not(DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'MANUAL') then
    Exit;
//  // se for Juros não movimenta pois juros movimenta plano de contas qdo baixado
//  if (DMRecebimento.fdqryTB_RECEBIMENTOREC_TIPO.AsString = 'JR') then
//  begin
//    // Excluir Movimentação de Plano de Contas
//    UClassMovimentoConta.ExcluirMovimentacaoConta('REC', DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger, DMRecebimento.fdtrnsRecebimento);
//    Exit;
//  end;
  if not(DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger > 0) or not(DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger > 0) then
    Exit;
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger;
    ObjMovConta.MovContaCredito  := DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF RECEBIMENTO MANUAL: ' + DMRecebimento.fdqryTB_RECEBIMENTOREC_DOCUMENTO.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'REC';
    ObjMovConta.MovIdOrigem      := DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger;

    ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('REC', DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsInteger, DMRecebimento.fdtrnsRecebimento);

    if (ObjMovConta.MovId > 0) then
      UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMRecebimento.fdtrnsRecebimento)
    else
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMRecebimento.fdtrnsRecebimento);

  finally
    FreeAndnil(ObjMovConta);
  end;
end;

procedure AbrirQueryImpPromissoria(pId: integer);
begin
  DMRecebimento.fdqryIMP_PROMISSORIAS.Close;
  DMRecebimento.fdqryIMP_PROMISSORIAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecebimento.fdqryIMP_PROMISSORIAS.ParamByName('rec_id').AsInteger := pId;
  DMRecebimento.fdqryIMP_PROMISSORIAS.Open;
end;

procedure ImprimirPromissoriasRazao(pID: Integer);
var
  vOrdem: Integer;
  vCliente: TCliente;
begin
  // Memory Table Capa
  DMRecebimento.fdmPromissorias.Close;
  DMRecebimento.fdmPromissorias.Open;
  DMRecebimento.fdmPromissorias.EmptyDataSet;
  UClassRecebimento.AbrirQueryImpPromissoria(pID);
  try
    if (DMRecebimento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    begin
      DMRecebimento.fdqryIMP_PROMISSORIAS.First;
      while not(DMRecebimento.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        vOrdem := vOrdem + 1;

        vCliente := UClassCliente.RetornarDadosCliente(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_CLIENTE.AsInteger);

        DMRecebimento.fdmPromissorias.Insert;
          DMRecebimento.fdqryPromissoriasPRO_EMPRESA.AsString         := TGlobal.GetInstance.EmpFantasia;
          DMRecebimento.fdqryPromissoriasPRO_EMPRESA_DADOS.AsString   := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                         TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                         TGlobal.GetInstance.CidNome     + ' - ' +
                                                                         TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                         TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                         TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
          DMRecebimento.fdqryPromissoriasPRO_EMPRESA_CNPJ.AsString    := TGlobal.GetInstance.EmpCnpj;
          DMRecebimento.fdqryPromissoriasPRO_EMPRESA_RAZAO.AsString   := TGlobal.GetInstance.EmpRazao_social;
          DMRecebimento.fdqryPromissoriasPRO_ORDEM.AsInteger          := vOrdem;
          DMRecebimento.fdqryPromissoriasPRO_DOCUMENTO.AsString       := DMRecebimento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString;
          DMRecebimento.fdqryPromissoriasPRO_NUMERO_VENDA.AsString    := DMRecebimento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsString;
          DMRecebimento.fdqryPromissoriasPRO_DT_EMISSAO.AsDateTime    := DMRecebimento.fdqryIMP_PROMISSORIASREC_DT_EMISSAO.AsDateTime;
          DMRecebimento.fdqryPromissoriasPRO_DT_VENCIMENTO.AsDateTime := DMRecebimento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime;
          DMRecebimento.fdqryPromissoriasPRO_VALOR.AsCurrency         := DMRecebimento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency;
          DMRecebimento.fdqryPromissoriasPRO_EXTENSO.AsString         := TGlobal.GetInstance.valorPorExtenso(DMRecebimento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency);
          DMRecebimento.fdqryPromissoriasPRO_CNPJ_CPF_SACADO.AsString := vCliente.CliCnpjCpf;
          DMRecebimento.fdqryPromissoriasPRO_SACADO.AsString          := IntToStr(vCliente.CliId) + ' - ' +
                                                                         vCliente.CliRSocialNome;
          DMRecebimento.fdqryPromissoriasPRO_END_SACADO.AsString      := vCliente.CliEndereco + ', ' +
                                                                         vCliente.CliNumero;
          DMRecebimento.fdqryPromissoriasPRO_BAI_SACADO.AsString      := vCliente.CliBairro;
          DMRecebimento.fdqryPromissoriasPRO_CID_SACADO.AsString      := vCliente.CliCidade.CidNome;
          DMRecebimento.fdqryPromissoriasPRO_EST_SACADO.AsString      := vCliente.CliCidade.CidUF;
          DMRecebimento.fdqryPromissoriasPRO_CEP_SACADO.AsString      := vCliente.CliCidade.CidCep;
          DMRecebimento.fdqryPromissoriasPRO_TEL_SACADO.AsString      := vCliente.CliTelefone;
          DMRecebimento.fdqryPromissoriasPRO_VENDEDOR.AsString        := DMRecebimento.fdqryIMP_PROMISSORIASREC_VENDEDOR.AsString + ' - ' +
                                                                         DMRecebimento.fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO.AsString;
        DMRecebimento.fdmPromissorias.Post;
        DMRecebimento.fdqryIMP_PROMISSORIAS.Next;
      end;

      DMRecebimento.fdmPromissorias.Refresh;
      DMRecebimento.frxImprimir_Promissoria.ShowReport();
    end;
  finally
    UClassRecebimento.FecharQueryImpPromissoria();
    FreeAndNil(vCliente);
  end;
end;

procedure FecharQueryImpPromissoria();
begin
  DMRecebimento.fdqryIMP_PROMISSORIAS.Close;
end;

procedure AtualizarPlanoContasRecebimento();
var
  Query: TFDQuery;
  vNatOp: TNaturezaOperacao;
  ObjMovConta: TMovimentoConta;
begin
  Query := TFDQuery.Create(nil);
  UClassPlanoContas.AbrirConfPlanoContas;
  vNatOp := UClassNaturezaOperacao.RetornarNatOpPadrao;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    // Alimentar Contas Recebimentos tipo DEBITO
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEBIMENTO                              ');
    Query.SQL.Add(' set                                                ');
    Query.SQL.Add('     REC_PLANO_CONTAS = :REC_PLANO_CONTAS,          ');
    Query.SQL.Add('     REC_CONTA_DEBITO = :REC_CONTA_DEBITO,          ');
    Query.SQL.Add('     REC_CONTA_CREDITO = :REC_CONTA_CREDITO         ');
    Query.SQL.Add(' where                                              ');
    Query.SQL.Add('       (REC_EMPRESA = :REC_EMPRESA)                 ');
    Query.SQL.Add('     and                                            ');
    Query.SQL.Add('       (REC_TIPO = ''DP'')                          ');
    Query.ParamByName('rec_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_plano_contas').AsInteger   := vNatOp.NopPlanoContas;
    Query.ParamByName('rec_conta_debito').AsInteger   := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
    Query.ParamByName('rec_conta_credito').AsInteger  := vNatOp.NopPlanoContas;
    Query.ExecSQL;

    // Alimentar Contas Recebimentos tipo CREDITO
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEBIMENTO                       ');
    Query.SQL.Add(' set                                         ');
    Query.SQL.Add('     REC_PLANO_CONTAS = :REC_PLANO_CONTAS,   ');
    Query.SQL.Add('     REC_CONTA_DEBITO = :REC_CONTA_DEBITO,   ');
    Query.SQL.Add('     REC_CONTA_CREDITO = :REC_CONTA_CREDITO  ');
    Query.SQL.Add(' where                                       ');
    Query.SQL.Add('       (REC_EMPRESA = :REC_EMPRESA)          ');
    Query.SQL.Add('     and                                     ');
    Query.SQL.Add('       (REC_TIPO = ''CR'')                   ');
    Query.ParamByName('rec_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_plano_contas').AsInteger   := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.AsInteger;
    Query.ParamByName('rec_conta_debito').AsInteger   := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.AsInteger;
    Query.ParamByName('rec_conta_credito').AsInteger  := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger;
    Query.ExecSQL;

    // Percorrer Recebimentos e lançar movimentação plano de contas
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                            ');
    Query.SQL.Add('     tb_recebimento.rec_id,                        ');
    Query.SQL.Add('     tb_recebimento.rec_tipo,                      ');
    Query.SQL.Add('     tb_recebimento.rec_dt_emissao,                ');
    Query.SQL.Add('     tb_recebimento.rec_documento,                 ');
    Query.SQL.Add('     tb_recebimento.rec_valor,                     ');
    Query.SQL.Add('     tb_recebimento.rec_conta_debito,              ');
    Query.SQL.Add('     tb_recebimento.rec_conta_credito              ');
    Query.SQL.Add(' from tb_recebimento                               ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('    (                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa) ');
    Query.SQL.Add('    and                                            ');
    Query.SQL.Add('       (                                           ');
    Query.SQL.Add('          (tb_recebimento.rec_tipo = ''DP'')       ');
    Query.SQL.Add('        or                                         ');
    Query.SQL.Add('          (tb_recebimento.rec_tipo = ''CR'')       ');
    Query.SQL.Add('       )                                           ');
    Query.SQL.Add('    and                                            ');
    Query.SQL.Add('       (tb_recebimento.rec_aberto = ''S'')         ');
    Query.SQL.Add('    )                                              ');

    Query.ParamByName('rec_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.Open;
    Query.FetchAll;
    Query.First;
    while not(Query.Eof) do
    begin
      ObjMovConta := TMovimentoConta.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjMovConta.MovContaDebito   := Query.FieldByName('rec_conta_debito').AsInteger;
        ObjMovConta.MovContaCredito  := Query.FieldByName('rec_conta_credito').AsInteger;
        ObjMovConta.MovStatus        := 'P';
        ObjMovConta.MovDtEmissao     := getDate;
        ObjMovConta.MovDtCompensado  := getDate;
        ObjMovConta.MovDtAgendado    := getDate;
        ObjMovConta.MovDtLancamento  := getNow;
        ObjMovConta.MovValor         := Query.FieldByName('rec_valor').AsCurrency;;
        ObjMovConta.MovCompensado    := 'S';
        ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
        ObjMovConta.MovHistorico     := 'MOVIMENTO REF REC. IMPORTADO: ' + Query.FieldByName('rec_documento').AsString;
        ObjMovConta.MovObservacao    := EmptyStr;
        ObjMovConta.MovOrigem        := 'REC';
        ObjMovConta.MovIdOrigem      := Query.FieldByName('rec_id').AsInteger;

        ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('REC', Query.FieldByName('rec_id').AsInteger, DMRecebimento.fdtrnsRecebimento);

        if (ObjMovConta.MovId > 0) then
          UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMRecebimento.fdtrnsRecebimento)
        else
          UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMRecebimento.fdtrnsRecebimento);

      finally
        FreeAndnil(ObjMovConta);
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(vNatOp);
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

end.
