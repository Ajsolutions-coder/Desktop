unit UClassBoleto;

interface

uses UDMBoleto, ACBrBoleto, System.SysUtils, DB, UClassGlobal, Forms, FireDAC.Comp.Client,
  UDMBase, IniFiles, Winapi.Windows, Vcl.Controls, System.DateUtils, System.Variants, UClassRecebimento, UClassContaBancaria,
  UClassMovimentoConta, UClassPlanoContas, UDMPlanoContas,
  UClassMovContaRealizado, UClassCliente, ACBrBoletoConversao;

Type
  TBoleto = Class
  Protected
    FBolId                  : Integer;
    FBolSelecionado         : String;
    FBolStatus              : String;
    FBolDocumento           : String;
    FBolEspecieDoc          : String;
    FBolParcela             : Integer;
    FBolDtDocumento         : TDate;
    FBolDtVencimento        : TDate;
    FBolDtLancamento        : TDate;
    FBolNossoNumero         : String;
    FBolValorDocumento      : Currency;
    FBolSacadoNome          : String;
    FBolSacadoCnpjCpf       : String;
    FBolSacadoEndereco      : String;
    FBolSacadoNumero        : String;
    FBolSacadoCompl         : String;
    FBolSacadoBairro        : String;
    FBolSacadoCidade        : String;
    FBolSacadoUf            : String;
    FBolSacadoCep           : String;

    FBolAvalistaNome          : String;
    FBolAvalistaCnpjCpf       : String;
    FBolAvalistaEndereco      : String;
    FBolAvalistaNumero        : String;
    FBolAvalistaCompl         : String;
    FBolAvalistaBairro        : String;
    FBolAvalistaCidade        : String;
    FBolAvalistaUf            : String;
    FBolAvalistaCep           : String;
    FBolAvalistaFone          : String;

    FBolLocalPag            : String;
    FBolValorAbatimento     : Currency;
    FBolValorMoraJuros      : Currency;
    FBolValorDesconto       : Currency;
    FBolValorMulta          : Currency;
    FBolPercentualMulta     : Currency;
    FBolPercentualJuros     : Currency;
    FBolDtMulta             : TDate;
    FBolDtMoraJuros         : TDate;
    FBolDtDesconto          : TDate;
    FBolDtAbatimento        : TDate;
    FBolDtProtesto          : TDate;
    FBolMensagem            : String;
    FBolRecebimento         : integer;
    FBolOrigem              : string;
    FBolIdOrigem            : Integer;
    FBolCarteira            : string;
    FBolcProtestoTipo       : string;
    FBolcProtestoDias       : Integer;
    FBolcJurosTipo          : string;
    FBolcJurosValor         : Currency;
    FBolcJurosDias          : Integer;
    FBolcAbatValor          : Currency;
    FBolcAbatDias           : Integer;
    FBolcDescValor          : Currency;
    FBolcDescDias           : Integer;
    FBolcMultaValor         : Currency;
    FBolTipoProtesto        : string;
    FBolCodigoMora          : string;
    FBolBoletoConf          : Integer;

  Published
    property  BolId                  : Integer   read  FBolId                write  FBolId               ;
    property  BolSelecionado         : String    read  FBolSelecionado       write  FBolSelecionado      ;
    property  BolStatus              : String    read  FBolStatus            write  FBolStatus           ;
    property  BolDocumento           : String    read  FBolDocumento         write  FBolDocumento        ;
    property  BolEspecieDoc          : String    read  FBolEspecieDoc        write  FBolEspecieDoc       ;
    property  BolCarteira            : String    read  FBolCarteira          write  FBolCarteira         ;
    property  BolParcela             : Integer   read  FBolParcela           write  FBolParcela          ;
    property  BolDtDocumento         : TDate     read  FBolDtDocumento       write  FBolDtDocumento      ;
    property  BolDtVencimento        : TDate     read  FBolDtVencimento      write  FBolDtVencimento     ;
    property  BolDtLancamento        : TDate     read  FBolDtLancamento      write  FBolDtLancamento     ;
    property  BolNossoNumero         : String    read  FBolNossoNumero       write  FBolNossoNumero      ;
    property  BolValorDocumento      : Currency  read  FBolValorDocumento    write  FBolValorDocumento   ;
    property  BolSacadoNome          : String    read  FBolSacadoNome        write  FBolSacadoNome       ;
    property  BolSacadoCnpjCpf       : String    read  FBolSacadoCnpjCpf     write  FBolSacadoCnpjCpf    ;
    property  BolSacadoEndereco      : String    read  FBolSacadoEndereco    write  FBolSacadoEndereco   ;
    property  BolSacadoNumero        : String    read  FBolSacadoNumero      write  FBolSacadoNumero     ;
    property  BolSacadoCompl         : String    read  FBolSacadoCompl       write  FBolSacadoCompl      ;
    property  BolSacadoBairro        : String    read  FBolSacadoBairro      write  FBolSacadoBairro     ;
    property  BolSacadoCidade        : String    read  FBolSacadoCidade      write  FBolSacadoCidade     ;
    property  BolSacadoUf            : String    read  FBolSacadoUf          write  FBolSacadoUf         ;
    property  BolSacadoCep           : String    read  FBolSacadoCep         write  FBolSacadoCep        ;

    property  BolAvalistaNome          : String    read FBolAvalistaNome       write  FBolAvalistaNome        ;
    property  BolAvalistaCnpjCpf       : String    read FBolAvalistaCnpjCpf    write  FBolAvalistaCnpjCpf     ;
    property  BolAvalistaEndereco      : String    read FBolAvalistaEndereco   write  FBolAvalistaEndereco    ;
    property  BolAvalistaNumero        : String    read FBolAvalistaNumero     write  FBolAvalistaNumero      ;
    property  BolAvalistaCompl         : String    read FBolAvalistaCompl      write  FBolAvalistaCompl       ;
    property  BolAvalistaBairro        : String    read FBolAvalistaBairro     write  FBolAvalistaBairro      ;
    property  BolAvalistaCidade        : String    read FBolAvalistaCidade     write  FBolAvalistaCidade      ;
    property  BolAvalistaUf            : String    read FBolAvalistaUf         write  FBolAvalistaUf          ;
    property  BolAvalistaCep           : String    read FBolAvalistaCep        write  FBolAvalistaCep         ;
    property  BolAvalistaFone          : String    read FBolAvalistaFone       write  FBolAvalistaFone        ;

    property  BolLocalPag            : String    read  FBolLocalPag          write  FBolLocalPag         ;
    property  BolValorAbatimento     : Currency  read  FBolValorAbatimento   write  FBolValorAbatimento  ;
    property  BolValorMoraJuros      : Currency  read  FBolValorMoraJuros    write  FBolValorMoraJuros   ;
    property  BolValorDesconto       : Currency  read  FBolValorDesconto     write  FBolValorDesconto    ;
    property  BolPercentualJuros     : Currency  read  FBolPercentualJuros   write  FBolPercentualJuros  ;
    property  BolPercentualMulta     : Currency  read  FBolPercentualMulta   write  FBolPercentualMulta  ;
    property  BolDtMulta             : TDate     read  FBolDtMulta           write  FBolDtMulta      ;
    property  BolDtMoraJuros         : TDate     read  FBolDtMoraJuros       write  FBolDtMoraJuros      ;
    property  BolDtDesconto          : TDate     read  FBolDtDesconto        write  FBolDtDesconto       ;
    property  BolDtAbatimento        : TDate     read  FBolDtAbatimento      write  FBolDtAbatimento     ;
    property  BolDtProtesto          : TDate     read  FBolDtProtesto        write  FBolDtProtesto       ;
    property  BolMensagem            : String    read  FBolMensagem          write  FBolMensagem         ;
    property  BolRecebimento         : Integer   read  FBolRecebimento       write  FBolRecebimento      ;
    property  BolOrigem              : string    read  FBolOrigem            write  FBolOrigem           ;
    property  BolIdOrigem            : Integer   read  FBolIdOrigem          write  FBolIdOrigem         ;
    property BolTipoProtesto         : string    read  FBolTipoProtesto      write  FBolTipoProtesto     ;
    property BolCodigoMora           : string    read  FBolCodigoMora        write  FBolCodigoMora       ;
    property BolcProtestoTipo        : string    read  FBolcProtestoTipo     write  FBolcProtestoTipo    ;
    property BolcProtestoDias        : Integer   read  FBolcProtestoDias     write  FBolcProtestoDias    ;
    property BolcJurosTipo           : string    read  FBolcJurosTipo        write  FBolcJurosTipo       ;
    property BolcJurosValor          : Currency  read  FBolcJurosValor       write  FBolcJurosValor      ;
    property BolcJurosDias           : Integer   read  FBolcJurosDias        write  FBolcJurosDias       ;
    property BolcAbatValor           : Currency  read  FBolcAbatValor        write  FBolcAbatValor       ;
    property BolcAbatDias            : Integer   read  FBolcAbatDias         write  FBolcAbatDias        ;
    property BolcDescValor           : Currency  read  FBolcDescValor        write  FBolcDescValor       ;
    property BolcDescDias            : Integer   read  FBolcDescDias         write  FBolcDescDias        ;
    property BolcMultaValor          : Currency  read  FBolcMultaValor       write  FBolcMultaValor      ;
    property BolBoletoConf           : Integer   read  FBolBoletoConf        write  FBolBoletoConf       ;
End;

Type
  TBoletoConfig = Class
  Protected
    FBolBoletoConf          : Integer;
    FBolBoletoConvenio      : string;
    FBolBoletoConta         : string;
    FBolBoletoAgencia       : string;
    FBolBoletoBanco         : string;
    FBolBoletoNomeBanco     : string;

  Published
    property BolBoletoConf           : Integer   read  FBolBoletoConf        write  FBolBoletoConf       ;
    property BolBoletoConvenio       : string    read  FBolBoletoConvenio    write  FBolBoletoConvenio   ;
    property BolBoletoAgencia        : string    read  FBolBoletoAgencia     write  FBolBoletoAgencia    ;
    property BolBoletoConta          : string    read  FBolBoletoConta       write  FBolBoletoConta      ;
    property BolBoletoBanco          : string    read  FBolBoletoBanco       write  FBolBoletoBanco      ;
    property BolBoletoNomeBanco      : string    read  FBolBoletoNomeBanco   write  FBolBoletoNomeBanco  ;
End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQueryListaBoletos(pDocumento, pStatus, pRemessa, pOrigem, pOrigemID, pTipo, pConf: string; pDataIni, pDataFinal: TDate);
  procedure FecharQueryListaBoletos();
  procedure AbrirQueryBoletoConf(pAbertura: TParametro);
  procedure FecharQueryBoletoConf();
  procedure AbrirListaBoletoRetorno(pEncontrados: Boolean);
  procedure FecharListaBoletoRetorno();
  procedure AbrirQueryBoletoRetorno();
  procedure FecharQueryBoletoRetorno();
  procedure ConfigurarComponenteACBrBoleto();
  procedure AdicionarBoleto(pBoleto: TBoleto; pTipoOcorrencia: string = '');
  procedure ImprimirBoletos;
  procedure MarcarBoletos(str: string);
  procedure AtualizarDadosBoleto(pNossoNumero: string; pDtLancamento: TDateTime);
  procedure IncluirBoleto(pBoleto: TBoleto; pTransacao: TFDTransaction);
  procedure ExcluirBoletos(pOrigem: string; pBoleto, pOrigemId: Integer; pTransacao: TFDTransaction);
  procedure CancelarBoleto();
  procedure ExcluirBoleto();
  function VerificarExistenciaBoletos(pOrigem:string; pIdOrigem: integer; pTransacao: TFDTransaction): Boolean;
  function RetornaQueryPesquisaConfig(): TFDQuery;
  procedure FecharQueryPesquisaConfig();
  function RetornarDadosBoleto(pRecebimento: integer): TBoleto;
  function RetornarDadosBoletoConfig(pConfig: integer; pEmpresa: integer = 0): TBoletoConfig;
  procedure RetornarBoletoDescontado(pRecebimento: Integer; pData: TDate; pValorDocumento, pValorJuros: Currency);
  procedure AlterarVencimento(pBoleto, pRecebimento: Integer; pNovaData, pDtProtesto: TDate);

  // ler Retorno
  function RetornarValorAbertoRecebimento(pRecebimento: integer; pData: TDate): Currency;
  function RetornarJurosAbertoRecebimento(pRecebimento: integer; pData: TDate): Currency;
  function RetornarMultaRecebimento(pRecebimento: integer; pData: TDate): Currency;
  function RetornarAcaoBanco(pTitulo: TACBrTitulo): String;
  procedure AbrirArquivoRetorno(pCaminhoArquivo: string);
  procedure MoverArquivoRetornoLidos(pCaminhoArquivo: string);
  procedure IncluirRecebimentoJuros(pIdRecebimento: Integer; pValor: Currency);
  procedure LancarPlanoContasRealizadoJuros(pDocOrigem: String; pDocIDOrigem: Integer; pValor: Currency);
  procedure BaixarBoletoRetorno();
  procedure TransferirBoletoDesconto();
  procedure RetornarBoletoDesconto();
  procedure ProcessarArquivo(pTipo: string);
  procedure AtualizarStatusBoleto(pRecebimento: integer; pStatus: string; pDataBaixa: TDate);
  procedure AtualizarDadosRecebimento(pRecebimento: integer; pStatus: string; pJuros, pMulta, pValorMulta: Currency; pTransacao: TFDTransaction);
  procedure GravarRetornoArquivoBoleto();
  procedure GravarRetornoArquivoBoletos2(pCaminhoArquivo: string);
  procedure BaixarBoletoManual(pRecebimento: Integer; pDataBaixa: TDate; pValor: Currency);

 // Movimentação Plano de Contas
  procedure LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer; pHistorico, pOrigem: String; pValor: Currency; pIDOrigem: Integer = 0);

  //Relatorios
  procedure AbrirQueryRelBoleto(pStatus, pTipoData, pVendedor: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelBoleto;
  procedure AbrirQueryRelBoletoRetornoLidos(pTipo, pStatus, pConfig: string; pDataInicial, pDataFinal: TDateTime);
  procedure FecharQueryRelBoletoRetornoLidos;

  // Gerar Remessa
  procedure AbrirQueryBoletoSemRemessa(pDataInicial, pDataFinal: TDate; pTipoOcorrencia: string);
  procedure FecharQueryBoletoSemRemessa();
  procedure AbrirQueryRemessa();
  procedure FecharQueryRemessa();
  procedure GerarRemessa(QtdeDias: Integer; TipoDiasBoleto, TipoOcorrencia: string; ChecaProtesto: Boolean);
  procedure IncluirRemessa(pIdRemessa, pNrRemessa: Integer; pNomeArquivo: string; pProtestoTipo: string; pProtestoDias: Integer);
  function ProximoIdRemessa(): integer;
  procedure AtualizarBoletosRemessa(pNumeroRemessa: integer);
  procedure AtualizarStatusBoletosRemessa(pNumeroRemessa: integer; pStatus: string);
  procedure CancelarRemessa(pNumeroRemessa: integer);
  procedure AtualizarStatusRemessa(pNumeroRemessa: integer; pStatus: string);
  procedure SelecionarBoletosSemRemessa(pSelecionado: String);

  // Configuração
  procedure AbrirQueryConf();
  procedure FecharQueryConf();
  procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroConf(Botao, Acao: string);
  procedure AlterarPadraoOutrasConf(pConf: Integer);
  function RetornarConfiguracaoPadrao(): Integer;

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoConf, vSqlPadraoBol: string;
    vMensagem: string;

    // Variaveis utilizadas para processar retorno
    vValorRecebimento, vValorJuros, vValorAcrescimo, vValorMulta: Currency;
    vValorContasReceber, vValorMoraJurosRec, vValorBoletosReceber, vValorMoraJurosBol, vValorBolDescontado, vValorDescontadoPago, vValorDebitado, vValorDespesaDesconto: Currency;


implementation

uses UClassAuditoria, UManBoletoRetorno;

procedure AbrirQueryLista();
begin
  // Salvar sql padrao e retorna-la qdo fechar query
  vSqlPadraoBol := DMBoleto.fdqryLISTA_BOLETO.SQL.Text;
  DMBoleto.fdqryLISTA_BOLETO.Close;
  DMBoleto.fdqryLISTA_BOLETO.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryLISTA_BOLETO.ParamByName('bol_status').AsString  := 'A';
  DMBoleto.fdqryLISTA_BOLETO.Open;
end;

procedure FecharQueryLista();
begin
  DMBoleto.fdqryLISTA_BOLETO.Close();
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.Commit;
end;

procedure FiltrarQueryListaBoletos(pDocumento, pStatus, pRemessa, pOrigem, pOrigemID, pTipo, pConf: string; pDataIni, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBoleto.fdqryLISTA_BOLETO.Close;
  // Salvar sql padrao e retorna-la qdo fechar query
  if (vSqlPadraoBol = EmptyStr) then
    vSqlPadraoBol := DMBoleto.fdqryLISTA_BOLETO.SQL.Text;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBoleto.fdqryLISTA_BOLETO);
  DMBoleto.fdqryLISTA_BOLETO.SQL.Clear;
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('   select                                                    ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_empresa,                                  ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_id,                                       ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_boleto_conf,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_remessa,                                  ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_selecionado,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_status,                                   ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_carteira,                                 ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_documento,                                ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_parcela,                                  ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_documento,                             ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_vencimento,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_especie_doc,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_lancamento,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_nosso_numero,                             ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_valor_documento,                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_nome,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_cnpj_cpf,                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_endereco,                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_numero,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_compl,                             ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_bairro,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_cidade,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_uf,                                ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_sacado_cep,                               ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_nome,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_cnpj_cpf,                        ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_endereco,                        ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_numero,                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_compl,                           ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_bairro,                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_cidade,                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_uf,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_cep,                             ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_avalista_fone,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_local_pag,                                ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_valor_abatimento,                         ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_codigo_mora,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_valor_mora_juros,                         ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_valor_desconto,                           ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_percentual_multa,                         ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_mora_juros,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_desconto,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_baixa,                                 ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_abatimento,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_protesto,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_antecipacao,                           ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_dt_ret_desc,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_tipo_protesto,                            ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_mensagem,                                 ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_remessa_canc,                             ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto.bol_recebimento,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto_conf.bolc_banco,                              ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto_conf.bolc_banco_nome,                         ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_boleto_conf.bolc_cedente_nome,                       ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     (tb_boleto_conf.bolc_cedente_agencia||''-''||tb_boleto_conf.bolc_cedente_agencia_dig) as Agencia,     ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     (tb_boleto_conf.bolc_cedente_conta||''-''||tb_boleto_conf.bolc_cedente_conta_dig) as Conta,           ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_recebimento.rec_cliente,                                                                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('     tb_recebimento.rec_venc_original                                                                     ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' from tb_boleto                                                                                          ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('    left outer join tb_boleto_conf on (tb_boleto.bol_boleto_conf = tb_boleto_conf.bolc_id) ');
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('    left outer join tb_recebimento on (tb_boleto.bol_empresa = tb_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_recebimento.rec_id)   ');
//  DMBoleto.fdqryLISTA_BOLETO.SQL.Add(SqlPadrao);
  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('where (tb_boleto.bol_empresa = :bol_empresa)');
  if (pConf <> EmptyStr)then
    DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_boleto_conf = ' + pConf + ')');

  if (pOrigem <> EmptyStr)then
    DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_origem = ' + QuotedStr(pOrigem) + ')');

  if (pOrigemID <> EmptyStr)then
    DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_id_origem = ' + pOrigemID + ')');

  if (pDocumento <> EmptyStr)then
    DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_documento = ' + QuotedStr(pDocumento) + ') ');

  if (pStatus = 'A')then
    DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_status in (''A'', ''E'', ''T'')) ')
  else
  if (pStatus <> EmptyStr)then
    DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_status = ' + QuotedStr(pStatus) + ') ');

  if (pRemessa <> EmptyStr)then
    DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_remessa = ' + pRemessa + ') ');

  if (pTipo = 'B') then
  begin
    if ((pDataIni  > 0) and (pDataFinal >= pDataIni)) then
      DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_dt_baixa between ' + TGlobal.GetInstance.DataSQL(pDataIni) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');
  end
  else
  if (pTipo = 'D') then
  begin
    if ((pDataIni  > 0) and (pDataFinal >= pDataIni)) then
      DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_dt_documento between ' + TGlobal.GetInstance.DataSQL(pDataIni) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');
  end
  else
  if (pTipo = 'V') then
  begin
    if ((pDataIni  > 0) and (pDataFinal >= pDataIni)) then
      DMBoleto.fdqryLISTA_BOLETO.SQL.Add(' and (tb_boleto.bol_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataIni) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');
  end;

  DMBoleto.fdqryLISTA_BOLETO.SQL.Add('order by tb_boleto.bol_recebimento asc');

  DMBoleto.fdqryLISTA_BOLETO.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryLISTA_BOLETO.Open();
end;

procedure FecharQueryListaBoletos();
begin
  if (vSqlPadraoBol <> EmptyStr) then
  begin
    DMBoleto.fdqryLISTA_BOLETO.SQL.Text := vSqlPadraoBol;
    vSqlPadraoBol := EmptyStr;
  end;
  DMBoleto.fdqryLISTA_BOLETO.Close();
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.Commit;
end;

procedure AbrirQueryBoletoConf(pAbertura: TParametro);
begin
  DMBoleto.fdqryTB_BOLETO_CONF.Close();
  DMBoleto.fdqryTB_BOLETO_CONF.ParamByName('bolc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryTB_BOLETO_CONF.ParamByName('bolc_id').AsInteger      := pAbertura.pInteger01;
  DMBoleto.fdqryTB_BOLETO_CONF.Open();
end;

procedure FecharQueryBoletoConf();
begin
  DMBoleto.fdqryTB_BOLETO_CONF.Close();
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.Commit;
end;

procedure AbrirListaBoletoRetorno(pEncontrados: Boolean);
var
  SqlPadrao: String;
begin
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBoleto.fdqryLISTA_RETORNO_BOLETO);
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Clear;
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add(SqlPadrao);
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add(' where                                                                   ');
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('    (                                                                    ');
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('      (tb_boleto_retorno.bolr_empresa = :bolr_empresa)                   ');
  if (pEncontrados = True)  then
  begin
    DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('  and                                                                  ');
    DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('    (tb_boleto_retorno.bolr_status_boleto <> ' + QuotedStr('NE') +  ') ');
    DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('  and                                                                  ');
    DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('    (tb_boleto_retorno.bolr_status_boleto <> ' + QuotedStr('NN') +  ') ');
  end
  else
  begin
    DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('  and                                                                  ');
    DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('    (tb_boleto_retorno.bolr_status_boleto in (''NE'', ''NN'')) ');
  end;
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add('    )                                                                    ');
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.SQL.Add(' Order by tb_boleto.bol_dt_vencimento desc                               ');
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.ParamByName('bolr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.Open();
end;

procedure FecharListaBoletoRetorno();
begin
  DMBoleto.fdqryLISTA_RETORNO_BOLETO.Close();
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.Commit;
end;

procedure AbrirQueryBoletoRetorno();
begin
  DMBoleto.fdqryTB_RETORNO_BOLETO.Close();
  DMBoleto.fdqryTB_RETORNO_BOLETO.ParamByName('bolr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryTB_RETORNO_BOLETO.Open();
end;

procedure FecharQueryBoletoRetorno();
begin
  DMBoleto.fdqryTB_RETORNO_BOLETO.Close();
end;

procedure ConfigurarComponenteACBrBoleto();
begin
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'C') then
    DMBoleto.ACBrBoletoFCFR.FastReportFile :=     ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETOCARNE.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'F') then
    DMBoleto.ACBrBoletoFCFR.FastReportFile :=     ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETOFATURA.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'R') then
    DMBoleto.ACBrBoletoFCFR.FastReportFile :=     ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETOFR.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'N') then
    DMBoleto.ACBrBoletoFCFR.FastReportFile :=     ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETONOVO.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'L') then
    DMBoleto.ACBrBoletoFCFR.FastReportFile :=     ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETONOVOALPHA.FR3'
  else
    DMBoleto.ACBrBoletoFCFR.FastReportFile :=     ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETO.FR3';

  DMBoleto.ACBrBoleto.ACBrBoletoFC.DirLogo        := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_LOGO.AsString;
  DMBoleto.ACBrBoleto.ACBrBoletoFC.Filtro         := fiNenhum;
  DMBoleto.ACBrBoleto.ACBrBoletoFC.LayOut         := lPadraoEntrega;
  DMBoleto.ACBrBoleto.ACBrBoletoFC.MostrarPreview := (DMBoleto.fdqryTB_BOLETO_CONFBOLC_VISUALIZAR.AsString = 'S');
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_LAYOUT_CONV.AsString = '400') then
    DMBoleto.ACBrBoleto.LayoutRemessa             := c400
  else
    DMBoleto.ACBrBoleto.LayoutRemessa             := c240;

  DMBoleto.ACBrBoleto.DirArqRemessa             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_REMESSA.AsString;
  DMBoleto.ACBrBoleto.DirArqRetorno             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString;
  DMBoleto.ACBrBoleto.Banco.Numero              := DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger;
//  DMBoleto.ACBrBoleto.Banco.Digito              := DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger;
  DMBoleto.ACBrBoleto.Banco.Nome                := DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO_NOME.AsString;
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 1) then
    DMBoleto.ACBrBoleto.Banco.TipoCobranca := cobBancoDoBrasil
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 237) then
    DMBoleto.ACBrBoleto.Banco.TipoCobranca := cobBradesco
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 104) then
    DMBoleto.ACBrBoleto.Banco.TipoCobranca := cobCaixaEconomica
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 756) then
    DMBoleto.ACBrBoleto.Banco.TipoCobranca := cobBancoob
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 33) then
    DMBoleto.ACBrBoleto.Banco.TipoCobranca := cobSantander
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 341) then
    DMBoleto.ACBrBoleto.Banco.TipoCobranca := cobItau
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 748) then
    DMBoleto.ACBrBoleto.Banco.TipoCobranca := cobSicred
  else
    raise Exception.Create('Boleto não implementado para banco informado - Verifique!');


  DMBoleto.ACBrBoleto.Cedente.Nome              := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_NOME.AsString;
  DMBoleto.ACBrBoleto.Cedente.CodigoCedente     := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_COD.AsString;
  DMBoleto.ACBrBoleto.Cedente.CodigoTransmissao := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_TRANSMISSAO.AsString;
  DMBoleto.ACBrBoleto.Cedente.Agencia           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_AGENCIA.AsString;
  DMBoleto.ACBrBoleto.Cedente.AgenciaDigito     := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_AGENCIA_DIG.AsString;
  DMBoleto.ACBrBoleto.Cedente.Conta             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONTA.AsString;
  DMBoleto.ACBrBoleto.Cedente.ContaDigito       := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONTA_DIG.AsString;
  DMBoleto.ACBrBoleto.Cedente.DigitoVerificadorAgenciaConta   := DMBoleto.fdqryTB_BOLETO_CONFBOLC_AG_CONTA_DIG.AsString;
  DMBoleto.ACBrBoleto.Cedente.Convenio          := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONVENIO.AsString;
  if (Length(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF.AsString) = 14) and TGlobal.GetInstance.ValidarDocumento(vMensagem, 'CNPJ','', DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF.AsString) then
    DMBoleto.ACBrBoleto.Cedente.TipoInscricao           := pJuridica
  else
    DMBoleto.ACBrBoleto.Cedente.TipoInscricao           := pFisica;
  DMBoleto.ACBrBoleto.Cedente.CNPJCPF           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF.AsString;
  DMBoleto.ACBrBoleto.Cedente.Logradouro        := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_ENDERECO.AsString;
  DMBoleto.ACBrBoleto.Cedente.NumeroRes         := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_NUMERO.AsString;
  DMBoleto.ACBrBoleto.Cedente.Complemento       := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_COMPL.AsString;
  DMBoleto.ACBrBoleto.Cedente.Bairro            := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_BAIRRO.AsString;
  DMBoleto.ACBrBoleto.Cedente.Cidade            := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CIDADE.AsString;
  DMBoleto.ACBrBoleto.Cedente.UF                := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_UF.AsString;
  DMBoleto.ACBrBoleto.Cedente.CEP               := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CEP.AsString;

  DMBoleto.ACBrBoleto.Cedente.Modalidade         := DMBoleto.fdqryTB_BOLETO_CONFBOLC_VARIACAO.AsString;
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO_CARTEIRA.AsString = 'R') then
    DMBoleto.ACBrBoleto.Cedente.TipoCarteira       := tctRegistrada
  else
    DMBoleto.ACBrBoleto.Cedente.TipoCarteira       := tctSimples;

  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_RESPONSAVEL_EMISSAO.AsString = 'B') then
    DMBoleto.ACBrBoleto.Cedente.ResponEmissao      := tbBancoEmite
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_RESPONSAVEL_EMISSAO.AsString = 'R') then
    DMBoleto.ACBrBoleto.Cedente.ResponEmissao      := tbBancoReemite
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_RESPONSAVEL_EMISSAO.AsString = 'N') then
    DMBoleto.ACBrBoleto.Cedente.ResponEmissao      := tbBancoNaoReemite
  else
    DMBoleto.ACBrBoleto.Cedente.ResponEmissao      := tbCliEmite;

  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MODALIDADE.AsString = 'V') then
    DMBoleto.ACBrBoleto.Cedente.CaracTitulo := tcVinculada
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MODALIDADE.AsString = 'C') then
    DMBoleto.ACBrBoleto.Cedente.CaracTitulo := tcCaucionada
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MODALIDADE.AsString = 'D') then
    DMBoleto.ACBrBoleto.Cedente.CaracTitulo := tcDescontada
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MODALIDADE.AsString = 'N') then
    DMBoleto.ACBrBoleto.Cedente.CaracTitulo := tcVendor
  else
    DMBoleto.ACBrBoleto.Cedente.CaracTitulo := tcSimples;
end;

procedure AdicionarBoleto(pBoleto: TBoleto; pTipoOcorrencia: string = '');
var
  Titulo : TACBrTitulo;
begin
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TAM_NOSSO_NUM.AsInteger > 0) then
    DMBoleto.ACBrBoleto.Banco.TamanhoMaximoNossoNum := DMBoleto.fdqryTB_BOLETO_CONFBOLC_TAM_NOSSO_NUM.AsInteger;

  Titulo := DMBoleto.ACBrBoleto.CriarTituloNaLista;
  with Titulo do
  begin
    Vencimento        := pBoleto.BolDtVencimento;
    DataDocumento     := pBoleto.BolDtDocumento;
    NumeroDocumento   := pBoleto.BolDocumento;
    EspecieDoc        := pBoleto.BolEspecieDoc;
    EspecieMod        := 'R$';
    Aceite            := atNao;
    DataProcessamento := getNow;
    Carteira          := pBoleto.BolCarteira;
    NossoNumero       := pBoleto.BolNossoNumero;
    SeuNumero         := pBoleto.BolNossoNumero;
    ValorDocumento    := pBoleto.BolValorDocumento;
    Sacado.NomeSacado := pBoleto.BolSacadoNome;
    Sacado.CNPJCPF    := TGlobal.GetInstance.RemoveMascara(pBoleto.BolSacadoCnpjCpf);

    if (Length(Sacado.CNPJCPF) = 11) and TGlobal.GetInstance.ValidarDocumento(vMensagem, 'CPF','', Sacado.CNPJCPF) then
      Sacado.Pessoa   := pFisica
    else
    if (Length(Sacado.CNPJCPF) = 14) and TGlobal.GetInstance.ValidarDocumento(vMensagem, 'CNPJ','', Sacado.CNPJCPF) then
      Sacado.Pessoa   := pJuridica
    else
      Sacado.Pessoa   := pOutras;

    Sacado.Logradouro := pBoleto.BolSacadoEndereco;
    Sacado.Numero     := pBoleto.BolSacadoNumero;
    Sacado.Bairro     := pBoleto.BolSacadoBairro;
    Sacado.Cidade     := pBoleto.BolSacadoCidade;
    Sacado.UF         := pBoleto.BolSacadoUf;
    Sacado.CEP        := pBoleto.BolSacadoCep;

    // Avalista ................................................................
    if (Trim(pBoleto.BolAvalistaNome) <> EmptyStr) then
    begin
      Sacado.Avalista := pBoleto.BolAvalistaNome;
      Sacado.SacadoAvalista.NomeAvalista := pBoleto.BolAvalistaNome;
      Sacado.SacadoAvalista.CNPJCPF    := TGlobal.GetInstance.RemoveMascara(pBoleto.BolAvalistaCnpjCpf);

      if (Length(Sacado.SacadoAvalista.CNPJCPF) = 11) and TGlobal.GetInstance.ValidarDocumento(vMensagem, 'CPF','', Sacado.SacadoAvalista.CNPJCPF) then
        Sacado.SacadoAvalista.Pessoa   := pFisica
      else
      if (Length(Sacado.SacadoAvalista.CNPJCPF) = 14) and TGlobal.GetInstance.ValidarDocumento(vMensagem, 'CNPJ','', Sacado.SacadoAvalista.CNPJCPF) then
        Sacado.SacadoAvalista.Pessoa   := pJuridica
      else
        Sacado.SacadoAvalista.Pessoa   := pOutras;

      Sacado.SacadoAvalista.Logradouro  := pBoleto.BolAvalistaEndereco;
      Sacado.SacadoAvalista.Numero      := pBoleto.BolAvalistaNumero;
      Sacado.SacadoAvalista.Bairro      := pBoleto.BolAvalistaBairro;
      Sacado.SacadoAvalista.Cidade      := pBoleto.BolAvalistaCidade;
      Sacado.SacadoAvalista.UF          := pBoleto.BolAvalistaUf;
      Sacado.SacadoAvalista.CEP         := pBoleto.BolAvalistaCep;
      Sacado.SacadoAvalista.Fone        := pBoleto.BolAvalistaFone;
    end;
    // .........................................................................

    LocalPagamento    := pBoleto.BolLocalPag;

    // Garantir codigo mora possua valor
    if (pBoleto.BolCodigoMora <> '2') then
      CodigoMora        := '1'
    else
      CodigoMora        := pBoleto.BolCodigoMora;
    ValorMoraJuros    := pBoleto.BolValorMoraJuros;

    ValorDesconto     := pBoleto.BolValorDesconto;
    ValorAbatimento   := pBoleto.BolValorAbatimento;

    // Se não houver data de mora Juros informa data vencimento
    if (pBoleto.BolDtMoraJuros < pBoleto.BolDtVencimento) then
      DataMoraJuros     := pBoleto.BolDtVencimento
    else
      DataMoraJuros     := pBoleto.BolDtMoraJuros;

    DataDesconto      := pBoleto.BolDtDesconto;
    DataAbatimento    := pBoleto.BolDtAbatimento;

    if (pBoleto.BolDtProtesto > 0) then
    begin
      if (pBoleto.BolTipoProtesto = 'Corridos') then
        TipoDiasProtesto  := diCorridos
      else
      if (pBoleto.BolTipoProtesto = 'Uteis') then
        TipoDiasProtesto  := diUteis;
      DataProtesto      := pBoleto.BolDtProtesto;
    end;

    PercentualMulta   := pBoleto.BolPercentualMulta;
    Parcela           := pBoleto.BolParcela;
    DataMulta         := pBoleto.BolDtVencimento;

    if (pTipoOcorrencia = 'S') then
    begin
      DataProtesto := 0;
      if (pBoleto.BolDtVencimento <= getDate) then
        OcorrenciaOriginal.Tipo := toRemessaCancelarInstrucaoProtesto
      else
        OcorrenciaOriginal.Tipo := toRemessaOutrasOcorrencias;
    end
    else
    begin
      if (pBoleto.BolStatus = 'A') then
        OcorrenciaOriginal.Tipo := toRemessaRegistrar
      else
      if (pBoleto.BolStatus = 'C') then
        OcorrenciaOriginal.Tipo := toRemessaBaixar;
    end;

    // Se banco for 104 - Caixa Econômica informa data de Baixa = Data que o banco vai devolver Boleto que não for pago
    // Vou colocar 30 dias após vencimento
    if (DMBoleto.ACBrBoleto.Banco.TipoCobranca = cobCaixaEconomica) then
      DataBaixa := pBoleto.BolDtVencimento + 30;

    //    TotalParcelas     := DMBoleto.fdqryLISTA_BOLETOBOL_PARCELA.AsInteger + 1;
    DMBoleto.ACBrBoleto.ImprimirMensagemPadrao := True;
    if (pBoleto.BolMensagem <> EmptyStr) then
      Mensagem.Add(pBoleto.BolMensagem);
    // Comentado em 16/05/2016 para evitar problema com Alteração do nosso numero no boleto
 //  AtualizarDadosBoleto(NossoNumero, DataProcessamento);
  end;
end;

procedure ImprimirBoletos;
var
  registro: TBookmark;
  vHint: THintWindow;
  vBoleto: TBoleto;
  vAberturaConf: TParametro;
begin
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE...IMPRIMIRNDO BOLETOS...', 100);
  try
    registro := DMBoleto.fdqryLISTA_BOLETO.GetBookmark;
    DMBoleto.fdqryLISTA_BOLETO.EnableControls;
    DMBoleto.fdqryLISTA_BOLETO.First;
    // Percorrer Boleto e Adicionar os Selecionados
    while not(DMBoleto.fdqryLISTA_BOLETO.Eof) do
    begin
      if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString = 'C') then
      begin
        DMBoleto.fdqryLISTA_BOLETO.Next;
        continue;
      end;
      vAberturaConf.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;
      UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
      UClassBoleto.ConfigurarComponenteACBrBoleto();
      vBoleto := TBoleto.Create;
      try
        vBoleto.BolDtVencimento       := DMBoleto.fdqryLISTA_BOLETOBOL_DT_VENCIMENTO.AsDateTime;
        vBoleto.BolDtDocumento        := DMBoleto.fdqryLISTA_BOLETOBOL_DT_DOCUMENTO.AsDateTime;
        vBoleto.BolDocumento          := DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;
        vBoleto.BolEspecieDoc         := DMBoleto.fdqryLISTA_BOLETOBOL_ESPECIE_DOC.AsString;
        vBoleto.BolCarteira           := DMBoleto.fdqryLISTA_BOLETOBOL_CARTEIRA.AsString;
        vBoleto.BolNossoNumero        := DMBoleto.fdqryLISTA_BOLETOBOL_NOSSO_NUMERO.AsString;
        vBoleto.BolValorDocumento     := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency;
        vBoleto.BolSacadoNome         := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_NOME.AsString;
        vBoleto.BolSacadoCnpjCpf      := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_CNPJ_CPF.AsString;
        vBoleto.BolSacadoEndereco     := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_ENDERECO.AsString;
        vBoleto.BolSacadoNumero       := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_NUMERO.AsString;
        vBoleto.BolSacadoBairro       := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_BAIRRO.AsString;
        vBoleto.BolSacadoCidade       := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_CIDADE.AsString;
        vBoleto.BolSacadoUf           := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_UF.AsString;
        vBoleto.BolSacadoCep          := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_CEP.AsString;

        vBoleto.BolAvalistaNome         := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_NOME.AsString;
        vBoleto.BolAvalistaCnpjCpf      := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_CNPJ_CPF.AsString;
        vBoleto.BolAvalistaEndereco     := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_ENDERECO.AsString;
        vBoleto.BolAvalistaNumero       := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_NUMERO.AsString;
        vBoleto.BolAvalistaBairro       := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_BAIRRO.AsString;
        vBoleto.BolAvalistaCidade       := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_CIDADE.AsString;
        vBoleto.BolAvalistaUf           := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_UF.AsString;
        vBoleto.BolAvalistaCep          := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_CEP.AsString;

        vBoleto.BolLocalPag           := DMBoleto.fdqryLISTA_BOLETOBOL_LOCAL_PAG.AsString;
        vBoleto.BolCodigoMora         := DMBoleto.fdqryLISTA_BOLETOBOL_CODIGO_MORA.AsString;
        vBoleto.BolValorMoraJuros     := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_MORA_JUROS.AsCurrency;
        vBoleto.BolValorDesconto      := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DESCONTO.AsCurrency;
        vBoleto.BolValorAbatimento    := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_ABATIMENTO.AsCurrency;
        vBoleto.BolDtMoraJuros        := DMBoleto.fdqryLISTA_BOLETOBOL_DT_MORA_JUROS.AsDateTime;
        vBoleto.BolDtDesconto         := DMBoleto.fdqryLISTA_BOLETOBOL_DT_DESCONTO.AsDateTime;
        vBoleto.BolDtAbatimento       := DMBoleto.fdqryLISTA_BOLETOBOL_DT_ABATIMENTO.AsDateTime;
        vBoleto.BolTipoProtesto       := DMBoleto.fdqryLISTA_BOLETOBOL_TIPO_PROTESTO.AsString;
        vBoleto.BolDtProtesto         := DMBoleto.fdqryLISTA_BOLETOBOL_DT_PROTESTO.AsDateTime;
        vBoleto.BolPercentualMulta    := DMBoleto.fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA.AsCurrency;
        vBoleto.BolMensagem           := DMBoleto.fdqryLISTA_BOLETOBOL_MENSAGEM.AsString;
        vBoleto.BolParcela            := DMBoleto.fdqryLISTA_BOLETOBOL_PARCELA.AsInteger;
        AdicionarBoleto(vBoleto);
      finally
        FreeAndNil(vBoleto);
        UClassBoleto.FecharQueryBoletoConf;
      end;
      DMBoleto.fdqryLISTA_BOLETO.Next;
    end;
  finally
    FreeAndNil(vHint);
  end;
  // Imprimir Boletos Selecionados
  DMBoleto.ACBrBoleto.Imprimir;
  // Limpar Boletos
  DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
  if (Registro <> nil) and (DMBoleto.fdqryLISTA_BOLETO.RecordCount > 0) then
  begin
    DMBoleto.fdqryLISTA_BOLETO.GotoBookmark(Registro);
    DMBoleto.fdqryLISTA_BOLETO.FreeBookmark(Registro);
  end;
end;

procedure MarcarBoletos(str: string);
var
  registro: TBookmark;
begin
  registro := DMBoleto.fdqryLISTA_BOLETO.GetBookmark;
  DMBoleto.fdqryLISTA_BOLETO.DisableControls;
  try
    DMBoleto.fdqryLISTA_BOLETO.First;
    while not(DMBoleto.fdqryLISTA_BOLETO.Eof) do
    begin
      DMBoleto.fdqryLISTA_BOLETO.Edit;
      DMBoleto.fdqryLISTA_BOLETOBOL_SELECIONADO.AsString := str;
      DMBoleto.fdqryLISTA_BOLETO.Post;
      DMBoleto.fdqryLISTA_BOLETO.Next
    end;
  finally
    if (Registro <> nil) and (DMBoleto.fdqryLISTA_BOLETO.RecordCount > 0) then
    begin
      DMBoleto.fdqryLISTA_BOLETO.GotoBookmark(Registro);
      DMBoleto.fdqryLISTA_BOLETO.FreeBookmark(Registro);
    end;
    DMBoleto.fdqryLISTA_BOLETO.EnableControls;
  end;
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.CommitRetaining;
end;

procedure AtualizarDadosBoleto(pNossoNumero: string; pDtLancamento: TDateTime);
begin
  DMBoleto.fdqryLISTA_BOLETO.Edit;
  DMBoleto.fdqryLISTA_BOLETOBOL_NOSSO_NUMERO.AsString := pNossoNumero;
  DMBoleto.fdqryLISTA_BOLETOBOL_DT_LANCAMENTO.AsDateTime := pDtLancamento;
  if (DMBoleto.fdqryLISTA_BOLETO.State in [dsEdit, dsInsert]) then
    DMBoleto.fdqryLISTA_BOLETO.Post;
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.CommitRetaining;
end;

procedure IncluirBoleto(pBoleto: TBoleto; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  vJuros, vMulta, vValorMulta: Currency;
  vObjContaBancaria: TContaBancaria;
  vObjRecebimento: TRecebimento;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update or insert into TB_BOLETO (bol_empresa,           ');
    Query.SQL.Add('                       bol_id,                          ');
    Query.SQL.Add('                       bol_boleto_conf,                 ');
    Query.SQL.Add('                       bol_selecionado,                 ');
    Query.SQL.Add('                       bol_status,                      ');
    Query.SQL.Add('                       bol_especie_doc,                 ');
    Query.SQL.Add('                       bol_carteira,                    ');
    Query.SQL.Add('                       bol_documento,                   ');
    Query.SQL.Add('                       bol_parcela,                     ');
    Query.SQL.Add('                       bol_dt_documento,                ');
    Query.SQL.Add('                       bol_dt_vencimento,               ');
    Query.SQL.Add('                       bol_dt_lancamento,               ');
    Query.SQL.Add('                       bol_nosso_numero,                ');
    Query.SQL.Add('                       bol_valor_documento,             ');
    Query.SQL.Add('                       bol_sacado_nome,                 ');
    Query.SQL.Add('                       bol_sacado_cnpj_cpf,             ');
    Query.SQL.Add('                       bol_sacado_endereco,             ');
    Query.SQL.Add('                       bol_sacado_numero,               ');
    Query.SQL.Add('                       bol_sacado_compl,                ');
    Query.SQL.Add('                       bol_sacado_bairro,               ');
    Query.SQL.Add('                       bol_sacado_cidade,               ');
    Query.SQL.Add('                       bol_sacado_uf,                   ');
    Query.SQL.Add('                       bol_sacado_cep,                  ');
    Query.SQL.Add('                       bol_avalista_nome,               ');
    Query.SQL.Add('                       bol_avalista_cnpj_cpf,           ');
    Query.SQL.Add('                       bol_avalista_endereco,           ');
    Query.SQL.Add('                       bol_avalista_numero,             ');
    Query.SQL.Add('                       bol_avalista_compl,              ');
    Query.SQL.Add('                       bol_avalista_bairro,             ');
    Query.SQL.Add('                       bol_avalista_cidade,             ');
    Query.SQL.Add('                       bol_avalista_uf,                 ');
    Query.SQL.Add('                       bol_avalista_cep,                ');
    Query.SQL.Add('                       bol_avalista_fone,               ');
    Query.SQL.Add('                       bol_local_pag,                   ');
    Query.SQL.Add('                       bol_valor_abatimento,            ');
    Query.SQL.Add('                       bol_valor_mora_juros,            ');
    Query.SQL.Add('                       bol_valor_desconto,              ');
    Query.SQL.Add('                       bol_percentual_multa,            ');
    Query.SQL.Add('                       bol_dt_multa,                    ');
    Query.SQL.Add('                       bol_dt_mora_juros,               ');
    Query.SQL.Add('                       bol_dt_desconto,                 ');
    Query.SQL.Add('                       bol_dt_abatimento,               ');
    Query.SQL.Add('                       bol_dt_protesto,                 ');
    Query.SQL.Add('                       bol_codigo_mora,                 ');
    Query.SQL.Add('                       bol_tipo_protesto,               ');
    Query.SQL.Add('                       bol_mensagem,                    ');
    Query.SQL.Add('                       bol_origem,                      ');
    Query.SQL.Add('                       bol_id_origem,                   ');
    Query.SQL.Add('                       bol_recebimento)                 ');
    Query.SQL.Add('              values (:bol_empresa,                     ');
    Query.SQL.Add('                      :bol_id,                          ');
    Query.SQL.Add('                      :bol_boleto_conf,                 ');
    Query.SQL.Add('                      :bol_selecionado,                 ');
    Query.SQL.Add('                      :bol_status,                      ');
    Query.SQL.Add('                      :bol_especie_doc,                 ');
    Query.SQL.Add('                      :bol_carteira,                    ');
    Query.SQL.Add('                      :bol_documento,                   ');
    Query.SQL.Add('                      :bol_parcela,                     ');
    Query.SQL.Add('                      :bol_dt_documento,                ');
    Query.SQL.Add('                      :bol_dt_vencimento,               ');
    Query.SQL.Add('                      :bol_dt_lancamento,               ');
    Query.SQL.Add('                      :bol_nosso_numero,                ');
    Query.SQL.Add('                      :bol_valor_documento,             ');
    Query.SQL.Add('                      :bol_sacado_nome,                 ');
    Query.SQL.Add('                      :bol_sacado_cnpj_cpf,             ');
    Query.SQL.Add('                      :bol_sacado_endereco,             ');
    Query.SQL.Add('                      :bol_sacado_numero,               ');
    Query.SQL.Add('                      :bol_sacado_compl,                ');
    Query.SQL.Add('                      :bol_sacado_bairro,               ');
    Query.SQL.Add('                      :bol_sacado_cidade,               ');
    Query.SQL.Add('                      :bol_sacado_uf,                   ');
    Query.SQL.Add('                      :bol_sacado_cep,                  ');
    Query.SQL.Add('                      :bol_avalista_nome,               ');
    Query.SQL.Add('                      :bol_avalista_cnpj_cpf,           ');
    Query.SQL.Add('                      :bol_avalista_endereco,           ');
    Query.SQL.Add('                      :bol_avalista_numero,             ');
    Query.SQL.Add('                      :bol_avalista_compl,              ');
    Query.SQL.Add('                      :bol_avalista_bairro,             ');
    Query.SQL.Add('                      :bol_avalista_cidade,             ');
    Query.SQL.Add('                      :bol_avalista_uf,                 ');
    Query.SQL.Add('                      :bol_avalista_cep,                ');
    Query.SQL.Add('                      :bol_avalista_fone,               ');
    Query.SQL.Add('                      :bol_local_pag,                   ');
    Query.SQL.Add('                      :bol_valor_abatimento,            ');
    Query.SQL.Add('                      :bol_valor_mora_juros,            ');
    Query.SQL.Add('                      :bol_valor_desconto,              ');
    Query.SQL.Add('                      :bol_percentual_multa,            ');
    Query.SQL.Add('                      :bol_dt_multa,                    ');
    Query.SQL.Add('                      :bol_dt_mora_juros,               ');
    Query.SQL.Add('                      :bol_dt_desconto,                 ');
    Query.SQL.Add('                      :bol_dt_abatimento,               ');
    Query.SQL.Add('                      :bol_dt_protesto,                 ');
    Query.SQL.Add('                      :bol_codigo_mora,                 ');
    Query.SQL.Add('                      :bol_tipo_protesto,               ');
    Query.SQL.Add('                      :bol_mensagem,                    ');
    Query.SQL.Add('                      :bol_origem,                      ');
    Query.SQL.Add('                      :bol_id_origem,                   ');
    Query.SQL.Add('                      :bol_recebimento)                 ');
    Query.SQL.Add(' matching (bol_empresa, bol_id)                         ');

    Query.ParamByName('bol_empresa').AsInteger           :=  TGlobal.GetInstance.EmpId;
    Query.ParamByName('bol_id').AsInteger                :=  pBoleto.BolId;
    Query.ParamByName('bol_boleto_conf').AsInteger       :=  pBoleto.BolBoletoConf;
    Query.ParamByName('bol_selecionado').AsString        :=  pBoleto.BolSelecionado;
    Query.ParamByName('bol_status').AsString             :=  pBoleto.BolStatus;
    Query.ParamByName('bol_especie_doc').AsString        :=  pBoleto.BolEspecieDoc;
    Query.ParamByName('bol_carteira').AsString           :=  pBoleto.BolCarteira;
    Query.ParamByName('bol_documento').AsString          :=  pBoleto.BolDocumento;
    Query.ParamByName('bol_parcela').AsInteger           :=  pBoleto.BolParcela;
    Query.ParamByName('bol_dt_documento').AsDate         :=  pBoleto.BolDtDocumento;
    Query.ParamByName('bol_dt_vencimento').AsDate        :=  pBoleto.BolDtVencimento;
    Query.ParamByName('bol_dt_lancamento').AsDateTime    :=  getNow;
    Query.ParamByName('bol_nosso_numero').AsString       :=  pBoleto.BolNossoNumero;
    Query.ParamByName('bol_valor_documento').AsCurrency  :=  pBoleto.BolValorDocumento;
    Query.ParamByName('bol_sacado_nome').AsString        :=  pBoleto.BolSacadoNome;
    Query.ParamByName('bol_sacado_cnpj_cpf').AsString    :=  pBoleto.BolSacadoCnpjCpf;
    Query.ParamByName('bol_sacado_endereco').AsString    :=  pBoleto.BolSacadoEndereco;
    Query.ParamByName('bol_sacado_numero').AsString      :=  pBoleto.BolSacadoNumero;
    Query.ParamByName('bol_sacado_compl').AsString       :=  pBoleto.BolSacadoCompl;
    Query.ParamByName('bol_sacado_bairro').AsString      :=  pBoleto.BolSacadoBairro;
    Query.ParamByName('bol_sacado_cidade').AsString      :=  pBoleto.BolSacadoCidade;
    Query.ParamByName('bol_sacado_uf').AsString          :=  pBoleto.BolSacadoUf;
    Query.ParamByName('bol_sacado_cep').AsString         :=  pBoleto.BolSacadoCep;
    Query.ParamByName('bol_avalista_nome').AsString      :=  pBoleto.BolAvalistaNome;
    Query.ParamByName('bol_avalista_cnpj_cpf').AsString  :=  pBoleto.BolAvalistaCnpjCpf;
    Query.ParamByName('bol_avalista_endereco').AsString  :=  pBoleto.BolAvalistaEndereco;
    Query.ParamByName('bol_avalista_numero').AsString    :=  pBoleto.BolAvalistaNumero;
    Query.ParamByName('bol_avalista_compl').AsString     :=  pBoleto.BolAvalistaCompl;
    Query.ParamByName('bol_avalista_bairro').AsString    :=  pBoleto.BolAvalistaBairro;
    Query.ParamByName('bol_avalista_cidade').AsString    :=  pBoleto.BolAvalistaCidade;
    Query.ParamByName('bol_avalista_uf').AsString        :=  pBoleto.BolAvalistaUf;
    Query.ParamByName('bol_avalista_cep').AsString       :=  pBoleto.BolAvalistaCep;
    Query.ParamByName('bol_avalista_fone').AsString      :=  pBoleto.BolAvalistaFone;
    Query.ParamByName('bol_local_pag').AsString          :=  pBoleto.BolLocalPag;
    Query.ParamByName('bol_valor_abatimento').AsCurrency :=  pBoleto.BolValorAbatimento;
    Query.ParamByName('bol_valor_mora_juros').AsCurrency :=  pBoleto.BolValorMoraJuros;
    Query.ParamByName('bol_valor_desconto').AsCurrency   :=  pBoleto.BolValorDesconto;
    Query.ParamByName('bol_percentual_multa').AsCurrency :=  pBoleto.BolPercentualMulta;
    Query.ParamByName('bol_dt_mora_juros').AsDate        :=  pBoleto.BolDtMoraJuros;
    Query.ParamByName('bol_dt_desconto').AsDate          :=  pBoleto.BolDtDesconto;
    Query.ParamByName('bol_dt_abatimento').AsDate        :=  pBoleto.BolDtAbatimento;
    Query.ParamByName('bol_dt_protesto').AsDate          :=  pBoleto.BolDtProtesto;
    Query.ParamByName('bol_codigo_mora').AsString        :=  pBoleto.BolCodigoMora;
    Query.ParamByName('bol_tipo_protesto').AsString      :=  pBoleto.BolTipoProtesto;
    Query.ParamByName('bol_mensagem').AsString           :=  pBoleto.BolMensagem;
    Query.ParamByName('bol_recebimento').AsInteger       :=  pBoleto.BolRecebimento;
    Query.ParamByName('bol_origem').AsString             :=  pBoleto.BolOrigem;
    Query.ParamByName('bol_id_origem').AsInteger         :=  pBoleto.BolIdOrigem;
    Query.ParamByName('bol_dt_multa').AsDate             :=  pBoleto.BolDtMulta;
    Query.ExecSQL;
    Query.Close;


    vJuros := pBoleto.BolPercentualJuros;

    vMulta := pBoleto.BolPercentualMulta;

    vValorMulta := TGlobal.GetInstance.Arredondar((pBoleto.BolValorDocumento * pBoleto.BolPercentualMulta / 100), 2);

    // Atualizar os dados do recebimento
    UClassBoleto.AtualizarDadosRecebimento(pBoleto.BolRecebimento, 'BL', vJuros, vMulta, vValorMulta, pTransacao);

    //
    UClassPlanoContas.AbrirConfPlanoContas;
    try
      vObjContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString,
                                                                          DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString,
                                                                          DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString);
      try
        if (vObjContaBancaria.CbcContaBoletos > 0) then
        begin
          // Valor Recebido Boletos Normais, Debita na Conta Ativo e Crédita na Contas à Receber
          UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaBoletos, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, 'EMISSAO BOLETO: ' + pBoleto.BolDocumento, 'BOLETO', pBoleto.BolValorDocumento, pBoleto.BolId);
        end;
      finally
        FreeAndNil(vObjContaBancaria);
      end;

      vObjRecebimento := UClassRecebimento.RetornaDadosRecebimento(pBoleto.BolRecebimento, getDate);
      try
        if (vObjRecebimento.RecValorDesconto > 0) and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) then
          UClassBoleto.LancarMovimentacaoPlanoContas(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, 'EMISSAO BOLETO: ' + pBoleto.BolDocumento, 'BOLETO', vObjRecebimento.RecValorDesconto, pBoleto.BolId);
      finally
        FreeAndNil(vObjRecebimento);
      end;
    finally
      UClassPlanoContas.FecharConfPlanoContas;
    end;

  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirBoletos(pOrigem: string; pBoleto, pOrigemId: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_boleto             ');
    Query.SQL.Add(' where (bol_empresa = :bol_empresa)');
    if (pBoleto > 0) then
      Query.SQL.Add('   and (bol_id = :bol_id)  ');

    if (pOrigem <> EmptyStr) then
      Query.SQL.Add('   and (bol_origem = :bol_origem)  ');

    if (pOrigemId > 0) then
      Query.SQL.Add('   and (bol_id_origem = :bol_id_origem)  ');

    Query.ParamByName('bol_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    if (pBoleto > 0) then
      Query.ParamByName('bol_id').AsInteger          := pBoleto;

    if (pOrigem <> EmptyStr) then
      Query.ParamByName('bol_origem').AsString       := pOrigem;

    if (pOrigemId > 0) then
      Query.ParamByName('bol_id_origem').AsInteger   := pOrigemId;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarBoleto();
var
  vBoletoID, vBoletoDesc: string;
  vJuros, vMulta, vValorMulta: Currency;
begin
  vBoletoID   := DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsString;
  vBoletoDesc := 'DOCUMENTO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;

  DMBoleto.fdqryLISTA_BOLETO.Edit;
  DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString := 'C';
  DMBoleto.fdqryLISTA_BOLETO.Post;

  vJuros := 0;
    if (DMBoleto.fdqryLISTA_BOLETOBOL_CODIGO_MORA.AsString = '2') then
      vJuros := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_MORA_JUROS.AsCurrency;
  vMulta := DMBoleto.fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA.AsCurrency;

  vValorMulta := TGlobal.GetInstance.Arredondar((DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency * DMBoleto.fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA.AsCurrency / 100), 2);

  UClassBoleto.AtualizarDadosRecebimento(DMBoleto.fdqryLISTA_BOLETOBOL_RECEBIMENTO.AsInteger, 'AB', vJuros, vMulta, vValorMulta, DMBoleto.fdtrnsBoleto);

  // Cancelar Movimentação de Plano de Contas
  UClassMovimentoConta.CancelarMovimentacaoConta('BOLETO', DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger, DMBoleto.fdtrnsBoleto);

  UClassAuditoria.AuditarQuery('TB_BOLETO', 'BOLETO', vBoletoID, vBoletoDesc, 'C', getNow, QryAnteriorConf, QryNovoConf, DMBoleto.fdtrnsBoleto, TGlobal.GetInstance.UsuId);
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.CommitRetaining;
end;

procedure ExcluirBoleto();
var
  vBoletoID, vBoletoDesc: string;
begin
  vBoletoID   := DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsString;
  vBoletoDesc := 'DOCUMENTO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;
  DMBoleto.fdqryLISTA_BOLETO.Delete;
  UClassAuditoria.AuditarQuery('TB_BOLETO', 'BOLETO', vBoletoID, vBoletoDesc, 'E', getNow, QryAnteriorConf, QryNovoConf, DMBoleto.fdtrnsBoleto, TGlobal.GetInstance.UsuId);
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.CommitRetaining;
end;

function VerificarExistenciaBoletos(pOrigem:string; pIdOrigem: integer; pTransacao: TFDTransaction): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     count (tb_boleto.bol_id) as Qtde                      ');
    Query.SQL.Add(' from tb_boleto                                            ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('       (tb_boleto.bol_empresa = :bol_empresa)              ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add('       (tb_boleto.bol_origem = :bol_origem)                ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add('       (tb_boleto.bol_id_origem = :bol_id_origem)          ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add(' (tb_boleto.bol_status <> ''C'')                           ');

    Query.ParamByName('bol_empresa').AsInteger   := TGlobal.GetInstance.EmpId ;
    Query.ParamByName('bol_origem').AsString     := pOrigem;
    Query.ParamByName('bol_id_origem').AsInteger := pIdOrigem;
    Query.Open();
    if (Query.FieldByName('Qtde').AsInteger > 0) then
      Result := True
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaQueryPesquisaConfig(): TFDQuery;
begin
  DMBoleto.fdqryPESQUISA_BOL_CONF.ParamByName('bolc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMBoleto.fdqryPESQUISA_BOL_CONF;
end;

procedure FecharQueryPesquisaConfig;
begin
  DMBoleto.fdqryPESQUISA_BOL_CONF.Close;
end;

function RetornarDadosBoleto(pRecebimento: integer): TBoleto;
var
  Query: TFDQuery;
  vBoleto: TBoleto;
begin
  vBoleto := TBoleto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                ');
    Query.SQL.Add('     tb_boleto.bol_empresa,                    ');
    Query.SQL.Add('     tb_boleto.bol_id,                         ');
    Query.SQL.Add('     tb_boleto.bol_remessa,                    ');
    Query.SQL.Add('     tb_boleto.bol_selecionado,                ');
    Query.SQL.Add('     tb_boleto.bol_documento,                  ');
    Query.SQL.Add('     tb_boleto.bol_dt_documento,               ');
    Query.SQL.Add('     tb_boleto.bol_dt_vencimento,              ');
    Query.SQL.Add('     tb_boleto.bol_especie_doc,                ');
    Query.SQL.Add('     tb_boleto.bol_dt_lancamento,              ');
    Query.SQL.Add('     tb_boleto.bol_nosso_numero,               ');
    Query.SQL.Add('     tb_boleto.bol_valor_documento,            ');
    Query.SQL.Add('     tb_boleto.bol_sacado_nome,                ');
    Query.SQL.Add('     tb_boleto.bol_sacado_cnpj_cpf,            ');
    Query.SQL.Add('     tb_boleto.bol_sacado_endereco,            ');
    Query.SQL.Add('     tb_boleto.bol_sacado_numero,              ');
    Query.SQL.Add('     tb_boleto.bol_sacado_compl,               ');
    Query.SQL.Add('     tb_boleto.bol_sacado_bairro,              ');
    Query.SQL.Add('     tb_boleto.bol_sacado_cidade,              ');
    Query.SQL.Add('     tb_boleto.bol_sacado_uf,                  ');
    Query.SQL.Add('     tb_boleto.bol_sacado_cep,                 ');
    Query.SQL.Add('     tb_boleto.bol_local_pag,                  ');
    Query.SQL.Add('     tb_boleto.bol_valor_abatimento,           ');
    Query.SQL.Add('     tb_boleto.bol_valor_mora_juros,           ');
    Query.SQL.Add('     tb_boleto.bol_valor_desconto,             ');
    Query.SQL.Add('     tb_boleto.bol_percentual_multa,           ');
    Query.SQL.Add('     tb_boleto.bol_dt_mora_juros,              ');
    Query.SQL.Add('     tb_boleto.bol_dt_desconto,                ');
    Query.SQL.Add('     tb_boleto.bol_dt_abatimento,              ');
    Query.SQL.Add('     tb_boleto.bol_dt_protesto,                ');
    Query.SQL.Add('     tb_boleto.bol_mensagem,                   ');
    Query.SQL.Add('     tb_boleto.bol_recebimento,                ');
    Query.SQL.Add('     tb_boleto.bol_origem,                     ');
    Query.SQL.Add('     tb_boleto.bol_id_origem,                  ');
    Query.SQL.Add('     tb_boleto.bol_status,                     ');
    Query.SQL.Add('     tb_boleto.bol_parcela,                    ');
    Query.SQL.Add('     tb_boleto.bol_dt_baixa,                   ');
    Query.SQL.Add('     tb_boleto.bol_carteira,                   ');
    Query.SQL.Add('     tb_boleto.bol_remessa_canc,               ');
    Query.SQL.Add('     tb_boleto.bol_codigo_mora,                ');
    Query.SQL.Add('     tb_boleto.bol_tipo_protesto,              ');
    Query.SQL.Add('     tb_boleto.bol_boleto_conf                 ');
    Query.SQL.Add(' from tb_boleto                                ');
    Query.SQL.Add(' where                                         ');
    Query.SQL.Add('    (                                          ');
    Query.SQL.Add('       (tb_boleto.bol_empresa = :bol_empresa)  ');
    Query.SQL.Add('    and                                        ');
    Query.SQL.Add('       (tb_boleto.bol_recebimento = :bol_recebimento) ');
//    Query.SQL.Add('    and                                               ');
//    Query.SQL.Add('       (tb_boleto.bol_status <> ''C'')                ');
    Query.SQL.Add('    )                                                 ');
    Query.SQL.Add('    order by tb_boleto.bol_id desc                    ');     // Alterado por Diego 29/04/2017 para pegar ultimo boleto emitido independente do status

    Query.ParamByName('bol_empresa').AsInteger   := TGlobal.GetInstance.EmpId ;
    Query.ParamByName('bol_recebimento').AsInteger     := pRecebimento;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      // Acabr de implementar os outros campos Ass: Diego
      vBoleto.BolId             := Query.FieldByName('bol_id').AsInteger;
      vBoleto.BolStatus         := Query.FieldByName('bol_status').AsString;
      vBoleto.BolDocumento      := Query.FieldByName('bol_documento').AsString;
      vBoleto.BolCarteira       := Query.FieldByName('bol_carteira').AsString;
      vBoleto.BolParcela        := Query.FieldByName('bol_parcela').AsInteger;
      vBoleto.BolDtDocumento    := Query.FieldByName('bol_dt_documento').AsDateTime;
      vBoleto.BolDtVencimento   := Query.FieldByName('bol_dt_vencimento').AsDateTime;
      vBoleto.BolNossoNumero    := Query.FieldByName('bol_nosso_numero').Asstring;
      vBoleto.BolValorDocumento := Query.FieldByName('bol_valor_documento').AsCurrency;
    end
    else
      vBoleto.BolId := 0;

    Result := vBoleto;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosBoletoConfig(pConfig: integer; pEmpresa: integer = 0): TBoletoConfig;
var
  Query: TFDQuery;
  vBoletoConfig: TBoletoConfig;
begin
  vBoletoConfig := TBoletoConfig.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                       ');
    Query.SQL.Add('     tb_boleto_conf.bolc_id,                          ');
    Query.SQL.Add('     tb_boleto_conf.bolc_cedente_convenio,            ');
    Query.SQL.Add('     tb_boleto_conf.bolc_cedente_agencia,             ');
    Query.SQL.Add('     tb_boleto_conf.bolc_cedente_conta,               ');
    Query.SQL.Add('     tb_boleto_conf.bolc_banco,                       ');
    Query.SQL.Add('     tb_boleto_conf.bolc_banco_nome                   ');
    Query.SQL.Add(' from tb_boleto_conf                                  ');
    Query.SQL.Add(' where                                                ');
    Query.SQL.Add('    (                                                 ');
    if (pEmpresa > 0) then
      Query.SQL.Add('       (tb_boleto_conf.bolc_empresa = :bolc_empresa)  and  ');
    Query.SQL.Add('       (tb_boleto_conf.bolc_id = :bolc_id)            ');
    Query.SQL.Add('    )                                                 ');
    if (pEmpresa > 0) then
      Query.ParamByName('bolc_empresa').AsInteger := pEmpresa ;
    Query.ParamByName('bolc_id').AsInteger        := pConfig;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      vBoletoConfig.BolBoletoConf      := Query.FieldByName('bolc_id').AsInteger;
      vBoletoConfig.BolBoletoConvenio  := Query.FieldByName('bolc_cedente_convenio').AsString;
      vBoletoConfig.BolBoletoAgencia   := Query.FieldByName('bolc_cedente_agencia').AsString;
      vBoletoConfig.BolBoletoConta     := Query.FieldByName('bolc_cedente_conta').AsString;
      vBoletoConfig.BolBoletoBanco     := Query.FieldByName('bolc_banco').AsString;
      vBoletoConfig.BolBoletoNomeBanco := Query.FieldByName('bolc_banco_nome').AsString;
    end
    else
      vBoletoConfig.BolBoletoConf := 0;

    Result := vBoletoConfig;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RetornarBoletoDescontado(pRecebimento: Integer; pData: TDate; pValorDocumento, pValorJuros: Currency);
var
  vObjContaBancaria: TContaBancaria;
  ObjContaBancariaMov: TContaBancariaMov;
  vBoletoID, vBoletoDesc: string;
begin
  vBoletoID   := DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsString;
  vBoletoDesc := 'RETORNO DO DESCONTO DOCUMENTO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;
   // Lançar Movimentações Plano de Contas
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString <> EmptyStr) then
  begin
    vObjContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString,
                                                                        DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString,
                                                                        DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString);
    try
       // Lançar Movimentação bancária se existir conta à Movimentar
      ObjContaBancariaMov := TContaBancariaMov.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjContaBancariaMov.CbcmBanco         := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString;
        ObjContaBancariaMov.CbcmBancoAgencia  := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString;
        ObjContaBancariaMov.CbcmNumeroConta   := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString;
        ObjContaBancariaMov.CbcmDebitoCredito := 'D';
        ObjContaBancariaMov.CbcmDtEmissao     := getDate;
        ObjContaBancariaMov.CbcmValor         := (pValorDocumento + pValorJuros);
        ObjContaBancariaMov.CbcmCompensado    := 'S';
        ObjContaBancariaMov.CbcmStatus        := 'P';
        ObjContaBancariaMov.CbcmDtCompensado  := pData;
        ObjContaBancariaMov.CbcmDtAgendado    := pData;
        ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
        ObjContaBancariaMov.CbcmDtLancamento  := getNow;
        ObjContaBancariaMov.CbcmHistorico     := 'RETORNO DE DESCONTO BOLETO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;
        ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
        ObjContaBancariaMov.CbcmOrigem        := 'BOLETO';
        ObjContaBancariaMov.CbcmIdOrigem      := DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger;

        // Lançar movimentação conta bancária
        UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBoleto.fdtrnsBoleto);
      finally
        FreeAndnil(ObjContaBancariaMov);
      end;

      if (vObjContaBancaria.CbcContaAtivo > 0) then
      begin
        // Valor Recebido Boletos Normais, Debita na Conta Ativo e Crédita na Boletos Receber
        if (vObjContaBancaria.CbcContaDesconto > 0) and (pValorDocumento > 0) then
          UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaDesconto, vObjContaBancaria.CbcContaAtivo, 'RETORNO DE BOLETO DESCONTADO DOC: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString, 'RET.DESCONTO', pValorDocumento, DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger);

        // Valor Recebido à mais do que Valor dos titulos Débita na Conta Ativo e Crédita na Conta de Mora/Juros
        if (vObjContaBancaria.CbcContaDespesas > 0) and (pValorJuros > 0) then
          UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaDespesas, vObjContaBancaria.CbcContaAtivo, 'JUROS REF RETORNO BOLETO DESCONTADO DOC: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString, 'RET.DESCONTO', pValorJuros, DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger);
      end;
    finally
      FreeAndNil(vObjContaBancaria);
    end;
  end;
  UClassBoleto.AtualizarStatusBoleto(pRecebimento, 'E', pData);
  UClassAuditoria.AuditarQuery('TB_BOLETO', 'BOLETO', vBoletoID, vBoletoDesc, 'A', getNow, nil, nil, DMBoleto.fdtrnsBoleto, TGlobal.GetInstance.UsuId);
  // Comitar e fechar Transação
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.CommitRetaining;
end;

procedure AlterarVencimento(pBoleto, pRecebimento: Integer; pNovaData, pDtProtesto: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update TB_BOLETO                           ');
    Query.SQL.Add('  set                                        ');
    if (pDtProtesto > 0) then
      Query.SQL.Add('      BOL_DT_PROTESTO = :BOL_DT_PROTESTO, ');

    Query.SQL.Add('      BOL_DT_VENCIMENTO = :BOL_DT_VENCIMENTO ');
    Query.SQL.Add('  where (BOL_EMPRESA = :BOL_EMPRESA) and     ');
    Query.SQL.Add('        (BOL_ID = :BOL_ID)                   ');

    Query.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bol_id').AsInteger := pBoleto;
    Query.ParamByName('bol_dt_vencimento').AsDate := pNovaData;
    if (pDtProtesto > 0) then
      Query.ParamByName('bol_dt_protesto').AsDate := pDtProtesto;
    Query.ExecSQL;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update TB_RECEBIMENTO                          ');
    Query.SQL.Add('  set                                        ');
    Query.SQL.Add('      REC_DT_VENCIMENTO = :REC_DT_VENCIMENTO ');
    Query.SQL.Add('  where (REC_EMPRESA = :REC_EMPRESA) and     ');
    Query.SQL.Add('        (REC_ID = :REC_ID)                   ');

    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('rec_dt_vencimento').AsDate := pNovaData;
    Query.ExecSQL;

    if (DMBoleto.fdtrnsBoleto.Active) then
      DMBoleto.fdtrnsBoleto.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

// com JUROS e multa
function RetornarValorAbertoRecebimento(pRecebimento: integer; pData: TDate): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  first 1        ');
    Query.SQL.Add('    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) as VALOR_ABERTO ');
    Query.SQL.Add(' from tb_recebimento     ');
    Query.SQL.Add(' where                   ');
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('   and                                              ');
    Query.SQL.Add('      (tb_recebimento.rec_id = :rec_id)             ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('data').AsDate := pData;
    Query.Open();
    Result := Query.FieldByName('VALOR_ABERTO').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarJurosAbertoRecebimento(pRecebimento: integer; pData: TDate): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  first 1        ');
    Query.SQL.Add('    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) as valor_juros ');
    Query.SQL.Add(' from tb_recebimento     ');
    Query.SQL.Add(' where                   ');
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('   and                                              ');
    Query.SQL.Add('      (tb_recebimento.rec_id = :rec_id)             ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('data').AsDateTime := pData;
    Query.Open();
    Result := Query.FieldByName('valor_juros').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarMultaRecebimento(pRecebimento: integer; pData: TDate): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                     ');
    Query.SQL.Add('   (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_vencimento)) as proximo_dia_util,  ');
    Query.SQL.Add('    tb_recebimento.rec_cobrar_juros,        ');
    Query.SQL.Add('    coalesce(tb_recebimento.rec_valor_multa, 0) as rec_valor_multa ');
    Query.SQL.Add(' from tb_recebimento     ');
    Query.SQL.Add(' where                   ');
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('   and                                              ');
    Query.SQL.Add('      (tb_recebimento.rec_id = :rec_id)             ');

    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.Open();
    // Retorna valor da Multa apenas se COBRA MORA JUROS = SIM e Proximo dia util após vencimento menor q Data Baixa
    if (Query.FieldByName('rec_cobrar_juros').AsString = 'S') and (Query.FieldByName('proximo_dia_util').AsDateTime < pData) then
      Result := Query.FieldByName('rec_valor_multa').AsCurrency
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarAcaoBanco(pTitulo: TACBrTitulo): String;
var
  vAcao: string;
begin
  // Metodo que retorna o que deve ser feito de acordo com ocorrencia de cada banco
  // NN - NAO PROCESSAR
  // PR - JÁ PROCESSADO
  // EC - ENTRADA CONFIRMADA
  // ER - ENTRADA RECUSADA
  // BX - BAIXAR
  // DS - DESCONTADO
  // RD - RETORNO DO DESCONTO PARA CARTEIRA NORMAL

  vAcao := '';
  // SICOOB OBS: NAO ENCONTRANDO NENHUM DOS CODIGOS A BAIXO RETORNA OCORRENCIA NAO IMPLEMENTADA E NÂO PROCESSA BOLETO
  if (pTitulo.ACBrBoleto.Banco.TipoCobranca = cobBancoob) then
  begin
    // Entrada de Titulo '02-CONFIRMAÇÃO ENTRADA TÍTULO'
    if (pTitulo.OcorrenciaOriginal.Tipo in [toRetornoRegistroConfirmado]) then
      vAcao := 'EC'
    else

    if (pTitulo.OcorrenciaOriginal.Tipo in [toRetornoRegistroRecusado]) then
      vAcao := 'ER'
    else
    // Baixa Normal '06-LIQUIDAÇÃO NORMAL'
    if (pTitulo.OcorrenciaOriginal.CodigoBanco = '06') then
      vAcao := 'BX'
    else
    // Mover para carteira de Desconto '48-CONFIRMAÇÃO DE INSTRUÇÃO DE TRANSFERÊNCIA DE CARTEIRA'
    if (pTitulo.OcorrenciaOriginal.CodigoBanco = '48') then
      vAcao := 'DS'
    else
    // Voltar da carteira de desconto para carteira normal '04-TRANSFERENCIA DE CARTEIRA - ENTRADA'
    if (pTitulo.OcorrenciaOriginal.CodigoBanco = '04') then
      vAcao := 'RD'
    else
      vAcao := 'NN';
  end
  else
  // Demais Bancos BB, BRADESCO, SANTANDER, CAIXA
  begin
    // Entrada de Titulo '02-CONFIRMAÇÃO ENTRADA TÍTULO' // 09 - Baixado Automaticamente via Arquivo Motivo: 10.Baixa Comandada pelo cliente
    if (pTitulo.OcorrenciaOriginal.Tipo in [toRetornoRegistroConfirmado]) then
      vAcao := 'EC'
    else
    // Entrada Recusada '03-COMANDO RECUSADO'
    if (pTitulo.OcorrenciaOriginal.Tipo in [toRetornoRegistroRecusado]) then
      vAcao := 'ER'
    else
    // Baixa Normal - Tudo que for Liquidado '06-LIQUIDAÇÃO SEM REGISTRO',  '17 – lIQUIDAÇÃO APÓS BAIXA OU TÍTULO NÃO REGISTRADO'
    if (pTitulo.OcorrenciaOriginal.Tipo in [toRetornoLiquidado, toRetornoLiquidadoSemRegistro,toRetornoLiquidadoAposBaixaOuNaoRegistro,
                                            toRetornoLiquidadoEmCartorio, toRetornoLiquidadoParcialmente, toRetornoLiquidadoPorConta,
                                            toRetornoLiquidadoSaldoRestante]) then
      vAcao := 'BX'
    else
    // Tudo relacionado a desconto será feito banco a banco
    if (pTitulo.ACBrBoleto.Banco.TipoCobranca = cobBradesco) then
    begin
      vAcao := 'NN';
      if (pTitulo.ACBrBoleto.LayoutRemessa = c400) then
      begin
        // Mover para carteira de Desconto 'Ocorrencia: 10-BAIXADO PELO BANCO - Motivo: 20 - TITULO BAIXADO E TRANSFERIDO PARA DESCONTO'
        if (pTitulo.OcorrenciaOriginal.CodigoBanco = '10') and (pTitulo.MotivoRejeicaoComando[0] = '20') then
          vAcao := 'DS';
      end;
    end
    else
    if (pTitulo.ACBrBoleto.Banco.TipoCobranca = cobBancoDoBrasil) then
    begin
      vAcao := 'NN';
      if (pTitulo.ACBrBoleto.LayoutRemessa = c400) then
      begin
        // Mover para carteira de Desconto 'Ocorrencia: '72-Alteração de tipo de cobrança' - Motivo: 00-transferência de título de cobrança simples para descontada ou vice-versa'
        if (pTitulo.OcorrenciaOriginal.CodigoBanco = '72') then
          vAcao := 'DS';
      end;
    end
    else
    if (pTitulo.ACBrBoleto.Banco.TipoCobranca = cobSantander) then
    begin
      vAcao := 'NN';
      if (pTitulo.ACBrBoleto.LayoutRemessa = c400) then
      begin
        // 05 - Transferencia para carteira Desconto
        if (pTitulo.OcorrenciaOriginal.CodigoBanco = '05') then
          vAcao := 'DS'
        else  // 04 - Transferencia para carteira Simples
        if (pTitulo.OcorrenciaOriginal.CodigoBanco = '04') then
          vAcao := 'RD'
      end;
    end
    else
      vAcao := 'NN';
  end;
  Result := vAcao;
end;

procedure AbrirArquivoRetorno(pCaminhoArquivo: string);
var
 i, j: Integer;
 vAcaoProcessar: string;
 vIdRecebimento: integer;
 vObjRecebimento: TRecebimento;
 vBoleto: TBoleto;
begin
  DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
  //Configurar banco
  ConfigurarComponenteACBrBoleto;
  //Leio os retornos da boleta
  DMBoleto.ACBrBoleto.NomeArqRetorno := pCaminhoArquivo;
  // Cedente do arquivo for diferente do configurado da erro
  DMBoleto.ACBrBoleto.LeCedenteRetorno := True;
  DMBoleto.ACBrBoleto.LerRetorno;

  if (StrToInt(DMBoleto.ACBrBoleto.Cedente.Conta) <> DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONTA.AsInteger) then
    raise Exception.Create('Arquivo não pertende a Conta Bancária que apontada pela Configuração - VERIFIQUE!');

  DMBoleto.fdmtbRETORNO.Open;
  FrmManBoletoRetorno.pbProgresso.Visible := True;
  FrmManBoletoRetorno.pbProgresso.Properties.Text := 'Abrindo Arquivo';
  FrmManBoletoRetorno.pbProgresso.Position := 1;
  FrmManBoletoRetorno.pbProgresso.Properties.Min := 1;
  FrmManBoletoRetorno.pbProgresso.Properties.Max := DMBoleto.ACBrBoleto.ListadeBoletos.Count;
  for i := 0 to DMBoleto.ACBrBoleto.ListadeBoletos.Count-1 do
  begin
    FrmManBoletoRetorno.pbProgresso.Position := i + 1;
    FrmManBoletoRetorno.pbProgresso.Refresh;

    DMBoleto.fdmtbRETORNO.Insert;

    // Se for Santander tirar o digito verificador
    if (DMBoleto.ACBrBoleto.Banco.TipoCobranca = cobSantander) then
      DMBoleto.fdmtbRETORNORET_ID.AsInteger := StrToIntDef(Copy(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero, 1, (Length(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero) - 1)), 0)
    else
      DMBoleto.fdmtbRETORNORET_ID.AsInteger := StrToIntDef(TGlobal.GetInstance.RemovePalavra(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero, DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONVENIO.AsString), 0);

    DMBoleto.fdmtbRETORNORET_DT_ARQUIVO.AsDateTime         := DMBoleto.ACBrBoleto.DataArquivo;
    DMBoleto.fdmtbRETORNORET_DT_PROCESSAMENTO.AsDateTime   := getDate;
    DMBoleto.fdmtbRETORNORET_NOSSO_NUMERO.AsString         := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero;
    DMBoleto.fdmtbRETORNORET_DOCUMENTO.AsString            := Trim(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NumeroDocumento);
    DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime           := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DataOcorrencia;
    DMBoleto.fdmtbRETORNORET_DT_DOCUMENTO.AsDateTime       := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DataDocumento;
    DMBoleto.fdmtbRETORNORET_CARTEIRA.AsString             := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].Carteira;
    DMBoleto.fdmtbRETORNORET_CODIGO_OCORRENCIA.AsString    := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].OcorrenciaOriginal.CodigoBanco;
    DMBoleto.fdmtbRETORNORET_TIPO_OCORRENCIA.AsString      := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].OcorrenciaOriginal.Descricao;
    DMBoleto.fdmtbRETORNORET_SACADO_NOME.AsString          := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].Sacado.NomeSacado;
    DMBoleto.fdmtbRETORNORET_SACADO_CNPJ_CPF.AsString      := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].Sacado.CNPJCPF;

    if (DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].MotivoRejeicaoComando.Count > 0) then
    begin
      DMBoleto.fdmtbRETORNORET_CODIGO_MOTIVO.AsString      := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].MotivoRejeicaoComando[0];
      DMBoleto.fdmtbRETORNORET_MOTIVO_OCORRENCIA.AsString  := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DescricaoMotivoRejeicaoComando[0];
    end;

    // Verificar se é um numero importado
    if (DMBoleto.fdmtbRETORNORET_ID.AsInteger > 0) then
    begin
      if not(DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO_BAIXA.AsString = 'D') then
      begin
        vIdRecebimento := UClassRecebimento.RetornarIdRecebimentoNossoNumero(DMBoleto.fdmtbRETORNORET_ID.AsString,
                                                                             Trim(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NumeroDocumento),
                                                                             DMBoleto.fdtrnsBoleto);
      end
      else
      begin
        vIdRecebimento := UClassRecebimento.RetornarIdRecebimentoNossoNumero(EmptyStr,
                                                                             Trim(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NumeroDocumento),
                                                                             DMBoleto.fdtrnsBoleto);
      end;
    end;

    if (vIdRecebimento > 0) then
      DMBoleto.fdmtbRETORNORET_ID.AsInteger := vIdRecebimento;

    vObjRecebimento := TRecebimento.Create;
    vObjRecebimento := UClassRecebimento.RetornaDadosRecebimento(DMBoleto.fdmtbRETORNORET_ID.AsInteger, DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime);
    try
      DMBoleto.fdmtbRETORNORET_DT_VENCIMENTO.AsDateTime   := vObjRecebimento.RecDtVencimento;
      DMBoleto.fdmtbRETORNORET_VALOR_JUROS.AsCurrency     := vObjRecebimento.RecValorJuros;
      DMBoleto.fdmtbRETORNORET_VALOR_MULTA.AsCurrency     := vObjRecebimento.RecValorMulta;
      DMBoleto.fdmtbRETORNORET_VALOR_ABERTO.AsCurrency    := vObjRecebimento.RecValorAberto;
      DMBoleto.fdmtbRETORNORET_VALOR_TOTAL.AsCurrency     := vObjRecebimento.RecValorTotal;
      DMBoleto.fdmtbRETORNORET_COBRAR_JUROS.AsString      := vObjRecebimento.RecCobrarJuros;
      DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString        := vObjRecebimento.RecBoletoAntecipado;
      //alterado para pegar valor do boleto no sistema ass: Diego 06/01/2016
      DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency := vObjRecebimento.RecValor;
      DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorRecebido;
      DMBoleto.fdmtbRETORNORET_VALOR_RESTANTE.AsCurrency      := (DMBoleto.fdmtbRETORNORET_VALOR_ABERTO.AsCurrency - DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency);
      DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString := vObjRecebimento.RecStatus;

      vAcaoProcessar := '';

      // Situações em que Recebimento não receberá processamento ............................
      // Se não for Encontrado
      if (DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString = EmptyStr) then
      begin
        DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'RECEBIMENTO NÃO ENCONTRADO';
        vAcaoProcessar := 'NN';
      end
      else  // Se numero do documento no sistema diferente do arquivo
      if ((vObjRecebimento.RecValor + vObjRecebimento.RecValorAcrescimo - vObjRecebimento.RecValorDesconto) <> DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorDocumento) then
      begin
        DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'VALOR DOC DO ARQ DIFERE DO SISTEMA.';
        vAcaoProcessar := 'NN';
      end
      else  // Se Estiver Baixado
      if (DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString = 'BX') then
      begin
        DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'RECEBIMENTO JÁ FOI BAIXADO';
        vAcaoProcessar := 'PR';
      end
      else
      if (DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString = 'PB') then
      begin
        DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'RECEBIMENTO PARCIALMENTE BAIXADO';
        vAcaoProcessar := 'PR';
      end
      else  // Se Estiver Cancelado
      if (DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString = 'CN') then
      begin
        DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'RECEBIMENTO CANCELADO';
        vAcaoProcessar := 'PR';
      end
      else // Se Estiver Negociado
      if (DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString = 'BN') then
      begin
        DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'RECEBIMENTO NEGOCIADO';
        vAcaoProcessar := 'NN';
      end;

      // ....................................................................................
      // Se for sofrer Procesamento Busca o que vai ser feito de acordo com cada banco
      if (vAcaoProcessar = '') then
      begin
        vAcaoProcessar := UClassBoleto.RetornarAcaoBanco(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i]);

        if (vAcaoProcessar = 'NN') then
          DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'OCORRENCIA NAO IMPLEMENTADA'
        else
        if (vAcaoProcessar = 'EC') then
        begin
          DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'ENTRADA CONFIRMADA';
        end
        else
        if (vAcaoProcessar = 'ER') then
            DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'ENTRADA RECUSADA'
        else
        if (vAcaoProcessar = 'BX') then
        begin
          if (DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString = 'S') then
            DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'LIQUIDADO NA CARTEIRA DE DESCONTO'
          else
          if (DMBoleto.fdmtbRETORNORET_VALOR_ABERTO.AsCurrency > DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency) then
            DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'VALOR RECEBIDO MENOR QUE VALOR ABERTO'
          else
          if (DMBoleto.fdmtbRETORNORET_VALOR_ABERTO.AsCurrency < DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency) then
            DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'VALOR RECEBIDO MAIOR QUE VALOR ABERTO'
          else
            DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'LIQUIDADO';
        end
        else
        if (vAcaoProcessar = 'DS') then
        begin
          DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'TRANSFERIDO PARA DESCONTO';
          if (DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString = 'S') then
            vAcaoProcessar := 'PR'
        end
        else
        if (vAcaoProcessar = 'RD') then
        begin
          DMBoleto.fdmtbRETORNORET_SITUACAO.AsString := 'RETORNO DO DESCONTO';
          if (DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString <> 'S') then
            vAcaoProcessar := 'PR'
        end;

      end;

      DMBoleto.fdmtbRETORNORET_STATUS.AsString := vAcaoProcessar;
      DMBoleto.fdmtbRETORNO.Post;
    finally
      FreeAndNil(vObjRecebimento);
    end;
    Application.ProcessMessages;
  end;
  FrmManBoletoRetorno.pbProgresso.Visible := False;
end;

procedure GravarRetornoArquivoBoleto();
var
 i, vRecebimento: Integer;
 vStatusRecebimento: string;
 vBoleto: TBoleto;
begin
  //Abro a tabela para inclusão
  UClassBoleto.AbrirQueryBoletoRetorno;
  try
    vRecebimento := DMBoleto.fdmtbRETORNORET_ID.AsInteger;
    if (vRecebimento = 0) or not(DMBoleto.fdqryTB_RETORNO_BOLETO.Locate('BOLR_ID_RECEBIMENTO; BOLR_NOME_ARQUIVO_RETORNO; BOLR_DT_ARQUIVO; BOLR_OCORRENCIA_BANCO', VarArrayOf([vRecebimento, DMBoleto.ACBrBoleto.NomeArqRetorno, DMBoleto.fdmtbRETORNORET_DT_ARQUIVO.AsDateTime, DMBoleto.fdmtbRETORNORET_CODIGO_OCORRENCIA.AsString]))) then
    begin
      DMBoleto.fdqryTB_RETORNO_BOLETO.Insert;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_EMPRESA.AsInteger                 := TGlobal.GetInstance.EmpId;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_ID.AsInteger                      := TGlobal.GetInstance.proximoID('TB_BOLETO_RETORNO');
    end
    else
      DMBoleto.fdqryTB_RETORNO_BOLETO.Edit;

    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_ARQUIVO.AsDateTime             := DMBoleto.fdmtbRETORNORET_DT_ARQUIVO.AsDateTime;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_PROCESSAMENTO.AsDateTime       := DMBoleto.fdmtbRETORNORET_DT_PROCESSAMENTO.AsDateTime;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_VENCIMENTO.AsDateTime          := DMBoleto.fdmtbRETORNORET_DT_VENCIMENTO.AsDateTime;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_DOCUMENTO.AsDateTime           := DMBoleto.fdmtbRETORNORET_DT_DOCUMENTO.AsDateTime;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_OCORRENCIA.AsDateTime          := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_BAIXA.AsDateTime               := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NUMERO_DOCUMENTO.AsString         := DMBoleto.fdmtbRETORNORET_DOCUMENTO.AsString;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NOSSO_NUMERO.AsString             := DMBoleto.fdmtbRETORNORET_NOSSO_NUMERO.AsString;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_ID_RECEBIMENTO.AsInteger          := vRecebimento;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_CARTEIRA.AsString                 := DMBoleto.fdmtbRETORNORET_CARTEIRA.AsString;

    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_OCORRENCIA_BANCO.AsString         := Copy(UpperCase(DMBoleto.fdmtbRETORNORET_TIPO_OCORRENCIA.AsString), 1, 100);

    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_MOTIVO_BANCO.AsString             := DMBoleto.fdmtbRETORNORET_MOTIVO_OCORRENCIA.AsString;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_CONFIG.Asinteger                  := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger;

    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency := DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency := DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency;

    // Alterado para calcular desconto e Mora/Juros de acordo com valor do Sistema e não com Arquivo Retorno (Não retorna corretamente quand não envia remessa)
    if (DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency >= DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency) then
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DESCONTO.AsCurrency         := TGlobal.GetInstance.Arredondar((DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency - DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency), 2);//DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DESCONTO.AsCurrency         := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorDesconto;
    if (DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency >= DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency) then
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_MORA_JUROS.AsCurrency       := TGlobal.GetInstance.Arredondar((DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency - DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency), 2); //DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_MORA_JUROS.AsCurrency       := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorMoraJuros;

    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NOME_SACADO.AsString              := DMBoleto.fdmtbRETORNORET_SACADO_NOME.AsString;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_CNPJ_SACADO.AsString              := DMBoleto.fdmtbRETORNORET_SACADO_CNPJ_CPF.AsString;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString            := DMBoleto.fdmtbRETORNORET_STATUS.AsString;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString                 := DMBoleto.fdmtbRETORNORET_SITUACAO.AsString;
    DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NOME_ARQUIVO_RETORNO.AsString := DMBoleto.ACBrBoleto.NomeArqRetorno;
    DMBoleto.fdqryTB_RETORNO_BOLETO.Post;
  finally
    //Fecho a tabela de inclusão
    UClassBoleto.FecharQueryBoletoRetorno;
  end;
end;

procedure GravarRetornoArquivoBoletos2(pCaminhoArquivo: string);
var
 i, vRecebimento: Integer;
 vStatusRecebimento: string;
 vBoleto: TBoleto;
begin
  //Configurar banco
  UClassBoleto.ConfigurarComponenteACBrBoleto;
  //Leio os retornos da boleta
  DMBoleto.ACBrBoleto.NomeArqRetorno := pCaminhoArquivo;
  DMBoleto.ACBrBoleto.LerRetorno;
  DMBoleto.fdmtbRETORNO.open;
  for i := 0 to DMBoleto.ACBrBoleto.ListadeBoletos.Count-1 do
  begin
    try
      if not(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorRecebido > 0) then
        Continue;
      //Abro a tabela para inclusão
      UClassBoleto.AbrirQueryBoletoRetorno;
      // Verificar se já existe esse retorno se não existir inclui, se já existir altera
      // Se for Santander tirar o digito verificador
      if (DMBoleto.ACBrBoleto.Banco.TipoCobranca = cobSantander) then
        vRecebimento := StrToIntDef(Copy(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero, 1, (Length(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero) - 1)), 0)
      else
        vRecebimento := StrToIntDef(TGlobal.GetInstance.RemovePalavra(DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero, DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONVENIO.AsString), 0);

      if (vRecebimento = 0) or not(DMBoleto.fdqryTB_RETORNO_BOLETO.Locate('BOLR_ID_RECEBIMENTO; BOLR_STATUS_BOLETO', VarArrayOf([vRecebimento, DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString]))) then
      begin
        DMBoleto.fdqryTB_RETORNO_BOLETO.Insert;
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_EMPRESA.AsInteger                 := TGlobal.GetInstance.EmpId;
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_ID.AsInteger                      := TGlobal.GetInstance.proximoID('TB_BOLETO_RETORNO');
      end
      else
        DMBoleto.fdqryTB_RETORNO_BOLETO.Edit;

      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_VENCIMENTO.AsDateTime          := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].Vencimento;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_DOCUMENTO.AsDateTime           := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DataDocumento;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_PROCESSAMENTO.AsDateTime       := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DataProcessamento;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_OCORRENCIA.AsDateTime          := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DataOcorrencia;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_CREDITO.AsDateTime             := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DataCredito;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_BAIXA.AsDateTime               := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].DataOcorrencia;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NUMERO_DOCUMENTO.AsString         := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NumeroDocumento;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NOSSO_NUMERO.AsString             := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].NossoNumero;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_ID_RECEBIMENTO.AsInteger          := vRecebimento;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_CARTEIRA.AsString                 := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].Carteira;
      //alterado para pegar valor do sistema ass: Diego 06/01/2016
      vBoleto := UClassBoleto.RetornarDadosBoleto(DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_ID_RECEBIMENTO.AsInteger);
      try
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency        := vBoleto.BolValorDocumento; //DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorDocumento;
      finally
        FreeAndNil(vBoleto);
      end;

      if (DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].OcorrenciaOriginal.CodigoBanco = '02') then
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency  := 0
      else
         DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorRecebido;

      // Alterado para calcular desconto e Mora/Juros de acordo com valor do Sistema e não com Arquivo Retorno (Não retorna corretamente quand não envia remessa)
      if (DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency >= DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency) then
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DESCONTO.AsCurrency         := TGlobal.GetInstance.Arredondar((DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency - DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency), 2);//DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DESCONTO.AsCurrency         := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorDesconto;
      if (DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency >= DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency) then
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_MORA_JUROS.AsCurrency       := TGlobal.GetInstance.Arredondar((DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO.AsCurrency - DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO.AsCurrency), 2); //DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_MORA_JUROS.AsCurrency       := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorMoraJuros;

      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_DESPESA_COBRANCA.AsCurrency := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorDespesaCobranca;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_ABATIMENTO.AsCurrency       := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorAbatimento;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_IOF.AsCurrency              := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorIOF;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_OUTRAS_DESPESAS.AsCurrency  := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorOutrasDespesas;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_OUTROS_CREDITOS.AsCurrency  := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorOutrosCreditos;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_VALOR_PAGO.AsCurrency             := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorPago;

      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NOME_SACADO.AsString              := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].Sacado.NomeSacado;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_CNPJ_SACADO.AsString              := DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].Sacado.CNPJCPF;

      if (DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].ValorRecebido > 0) and (vRecebimento > 0) then
      begin
        vStatusRecebimento := UClassRecebimento.RetornaStatusRecebimento(DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_ID_RECEBIMENTO.AsInteger, DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_DT_BAIXA.AsDateTime, DMBoleto.fdtrnsBoleto);

        if ((vStatusRecebimento = 'AB') or (vStatusRecebimento = 'BL')) then
        begin
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'AB';
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'RECEBIMENTO ABERTO';
        end
        else
        if (vStatusRecebimento = 'BX') then
        begin
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'BX';
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'RECEBIMENTO BAIXADO';
        end
        else
        if (vStatusRecebimento = 'PB') then
        begin
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'PB';
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'PARCIALMENTE BAIXADO';
        end
        else
        if (vStatusRecebimento = EmptyStr) then
        begin
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'NE';
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'RECEBIMENTO NÃO ENCONTRADO';
         end
        else
        if (vStatusRecebimento = 'CN') then
        begin
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'CN';
          DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'RECEBIMENTO CANCELADO';
        end;
      end
      else
      if (vRecebimento > 0) then
      begin
        // SE for BRADESCO
        if (DMBoleto.ACBrBoleto.Banco.Numero = 237) then
        begin
          if (DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].OcorrenciaOriginal.CodigoBanco = '10') and (DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].MotivoRejeicaoComando[0] = '20') then
          begin
            DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'AT';
            DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'BOLETO DESCONTADO';
          end
          else
          if (DMBoleto.ACBrBoleto.ListadeBoletos.Objects[i].OcorrenciaOriginal.CodigoBanco = '02') then
          begin
            DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'DB';
            DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'BOLETO DEB. NA CONTA (FOI DESCONTADO E CLIENTE NAO PAGOU)';
          end;
        end;
      end
      else
      begin
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO.AsString := 'NE';
        DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_SITUACAO.AsString := 'RECEBIMENTO NÃO ENCONTRADO';
      end;
      DMBoleto.fdqryTB_RETORNO_BOLETOBOLR_NOME_ARQUIVO_RETORNO.AsString := DMBoleto.ACBrBoleto.NomeArqRetorno;
      DMBoleto.fdqryTB_RETORNO_BOLETO.Post;

    finally
      //Fecho a tabela de inclusão
      UClassBoleto.FecharQueryBoletoRetorno;
    end;
  end;
end;

procedure BaixarBoletoManual(pRecebimento: Integer; pDataBaixa: TDate; pValor: Currency);
var
  ObjRecebimentoItem: TRecebimentoItem;
  vValorRecebimento, vValorJuros, vValorAcrescimo: Currency;
  vBoletoID, vBoletoDesc: string;
  ObjContaBancariaMov : TContaBancariaMov;
  vObjContaBancaria: TContaBancaria;
begin
  DMBoleto.fdtrnsBoleto.StartTransaction;
  vBoletoID   := DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsString;
  vBoletoDesc := 'BAIXA MANUAL DOCUMENTO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;

  ObjRecebimentoItem := TRecebimentoItem.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjRecebimentoItem.RitRecebimento := pRecebimento;
    ObjRecebimentoItem.RitAcao := 'RC';
    ObjRecebimentoItem.RitDtAcao := pDataBaixa;
    ObjRecebimentoItem.RitDtLancamento := getNow;
    vValorRecebimento := RetornarValorAbertoRecebimento(pRecebimento, pDataBaixa);
    vValorJuros       := RetornarJurosAbertoRecebimento(pRecebimento, ObjRecebimentoItem.RitDtAcao);
    vValorAcrescimo   := (pValor - vValorRecebimento);
    if (vValorAcrescimo < 0) then
      vValorAcrescimo := 0;

    if (vValorJuros > 0) then
          UClassRecebimento.AtualizarJurosRecebimento('RC', ObjRecebimentoItem.RitRecebimento,
                                                          vValorJuros,
                                                          DMBoleto.fdtrnsBoleto);

    // Se valor recebido for maior que valor do recebimento inclui acrescimo no recebimento
    if (vValorAcrescimo > 0) then
      UClassRecebimento.IncluirAcrescimoRecebimento(pRecebimento,
                                                    vValorAcrescimo,
                                                    DMBoleto.fdtrnsBoleto);

    ObjRecebimentoItem.RitValor := pValor;
    ObjRecebimentoItem.RitHistorico := 'BAIXADO MANUALMENTE';
    ObjRecebimentoItem.RitOrigemMovimento := 'BOLETO';
    ObjRecebimentoItem.RitOrigemNumero := pRecebimento;
    ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
    ObjRecebimentoItem.RitEspecieMoeda := 'BL';
    // Lançar Baixa no Recebimento
    UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBoleto.fdtrnsBoleto);

    UClassMovContaRealizado.LancarMovContaRealizado('BOLETO', 'REC',
                                                          pRecebimento,
                                                          pRecebimento,
                                                          pValor, DMBoleto.fdtrnsBoleto);

    // Lançar Movimentação bancária se existir conta à Movimentar
    if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString <> EmptyStr) and (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString <> 'T') then
    begin
      ObjContaBancariaMov := TContaBancariaMov.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjContaBancariaMov.CbcmBanco         := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString;
        ObjContaBancariaMov.CbcmBancoAgencia  := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString;
        ObjContaBancariaMov.CbcmNumeroConta   := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString;
        ObjContaBancariaMov.CbcmDebitoCredito := 'C';
        ObjContaBancariaMov.CbcmDtEmissao     := getDate;
        ObjContaBancariaMov.CbcmValor         := pValor;
        ObjContaBancariaMov.CbcmCompensado    := 'S';
        ObjContaBancariaMov.CbcmStatus        := 'P';
        ObjContaBancariaMov.CbcmDtCompensado  := pDataBaixa;
        ObjContaBancariaMov.CbcmDtAgendado    := pDataBaixa;
        ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
        ObjContaBancariaMov.CbcmDtLancamento  := getNow;
        ObjContaBancariaMov.CbcmHistorico     := 'CREDITO REF BX.MANUAL BOLETO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;
        ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
        ObjContaBancariaMov.CbcmOrigem        := 'BOLETO';
        ObjContaBancariaMov.CbcmIdOrigem      := DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger;

        // Lançar movimentação conta bancária
        UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBoleto.fdtrnsBoleto);
      finally
        FreeAndnil(ObjContaBancariaMov);
      end;
    end;
  finally
    FreeAndnil(ObjRecebimentoItem);
  end;
   // Lançar Plano Contas
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString <> EmptyStr) then
  begin
    vObjContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString,
                                                                      DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString,
                                                                      DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString);

    try
      UClassPlanoContas.AbrirConfPlanoContas;
      if (vObjContaBancaria.CbcContaAtivo > 0) then
      begin
        // Boleto Aberto (Não foi Antecipado / Descontado)
        if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString <> 'T') and (DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency > 0) then
        begin
          // Debita na Conta Ativo e Crédita na Contas à Receber
          UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaAtivo, vObjContaBancaria.CbcContaBoletos, 'BX. MANUAL BOLETO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString, 'BOLETO', DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency, DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger);
          // Se valor Recebido maior que valor do Documento Débita na Conta Ativo e Crédita na Conta Mora/Juros
          if (pValor > DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaAtivo, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger, 'MORA JUROS BX. MANUAL BOLETO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString, 'BOLETO', (pValor - DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency), DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger);
        end
        else // Boleto Antecipado
        if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString = 'T') and (DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency > 0) then
        begin
          // Debita na Conta Desconto e Crédita na Contas à Receber
          UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaDesconto, vObjContaBancaria.CbcContaBoletos, 'BX. MANUAL BOLETO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString, 'BOLETO', DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency, DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger);
        end
      end;
    finally
      FreeAndNil(vObjContaBancaria);
      UClassPlanoContas.FecharConfPlanoContas;
    end;
  end;

  UClassBoleto.AtualizarStatusBoleto(pRecebimento, 'B', pDataBaixa);
  UClassAuditoria.AuditarQuery('TB_BOLETO', 'BOLETO', vBoletoID, vBoletoDesc, 'A', getNow, nil, nil, DMBoleto.fdtrnsBoleto, TGlobal.GetInstance.UsuId);
  // Comitar e fechar Transação
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.CommitRetaining;
end;

// Movimentação Plano de Contas
procedure LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer; pHistorico, pOrigem: String; pValor: Currency; pIDOrigem: Integer = 0);
var
  registro: TBookmark;
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := pContaDebito;
    ObjMovConta.MovContaCredito  := pContaCredito;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := getDate;
    ObjMovConta.MovDtCompensado  := getDate;
    ObjMovConta.MovDtAgendado    := getDate;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := pValor;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pHistorico;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := pOrigem;
    ObjMovConta.MovIdOrigem      := pIDOrigem;

    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMBoleto.fdtrnsBoleto)
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

procedure MoverArquivoRetornoLidos(pCaminhoArquivo: string);
begin
  //se o diretório não existe crio
  if not(DirectoryExists(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString + '\Retonos Lidos')) then
    CreateDir(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString + '\Retonos Lidos');
  //movo o arquivo original para a pasta de retorno lidos
  MoveFile(PChar(pCaminhoArquivo),PChar(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString + '\Retonos Lidos\' + ExtractFileName(pCaminhoArquivo)));
  //se depois de mover o arquivo ainda continuar na pasta de origem e o mesmo existir na pasta de retorno lidos deleto da pasta de origem
  if (FileExists(PChar(pCaminhoArquivo)) And FileExists(PChar(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString + '\Retonos Lidos\' + ExtractFileName(pCaminhoArquivo)))) then
    deletefile(PChar(pCaminhoArquivo));
end;

procedure IncluirRecebimentoJuros(pIdRecebimento: Integer; pValor: Currency);
var
  objRecebimento, objRecNovo: TRecebimento;
  ObjMovConta: TMovimentoConta;
  vIdRec: Integer;
begin
  objRecebimento := UClassRecebimento.RetornaDadosRecebimento(pIdRecebimento, getDate);
  objRecNovo := TRecebimento.Create;
  try
    objRecNovo.RecTipo          := 'JR';
    objRecNovo.RecStatus        := 'AB';
    objRecNovo.RecCliente       := objRecebimento.RecCliente;
    objRecNovo.RecDtEmissao     := getDate;
    objRecNovo.RecDtVencimento  := getDate; // Verificar Vencimento
    objRecNovo.RecDtLancamento  := getNow();
    objRecNovo.RecDocumento     := objRecebimento.RecDocumento + 'JR';
    objRecNovo.RecValor         := pValor;
    objRecNovo.RecPercComissao  := 0;
    objRecNovo.RecValorComissao := 0;
    objRecNovo.RecPercComissaoSup  := 0;
    objRecNovo.RecValorComissaoSup := 0;
    objRecNovo.RecAberto        := 'S';
    objRecNovo.RecUsuario       := TGlobal.GetInstance.UsuId;
    objRecNovo.RecOrigem        := 'JUROS.BOL';
    objRecNovo.RecIdOrigem      := objRecebimento.RecId;
    objRecNovo.RecSistema       := objRecebimento.RecSistema;
    objRecNovo.RecCaixa         := objRecebimento.RecCaixa;
    objRecNovo.RecPagoCartao    := 'N';
    UClassPlanoContas.AbrirConfPlanoContas;
    try
      objRecNovo.RecPlanoContas  := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger;
      objRecNovo.RecContaDebito  := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
      objRecNovo.RecContaCredito := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger;
    finally
      UClassPlanoContas.FecharConfPlanoContas;
    end;
    vIdRec := UClassRecebimento.IncluirRecebimento(objRecNovo, DMBoleto.fdtrnsBoleto);

    if not(objRecNovo.RecContaDebito > 0) or not(objRecNovo.RecContaCredito > 0) then
      Exit;
    ObjMovConta := TMovimentoConta.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovConta.MovContaDebito   := objRecNovo.RecContaDebito;
      ObjMovConta.MovContaCredito  := objRecNovo.RecContaCredito;
      ObjMovConta.MovStatus        := 'P';
      ObjMovConta.MovDtEmissao     := getDate;
      ObjMovConta.MovDtCompensado  := getDate;
      ObjMovConta.MovDtAgendado    := getDate;
      ObjMovConta.MovDtLancamento  := getNow;
      ObjMovConta.MovValor         := pValor;
      ObjMovConta.MovCompensado    := 'S';
      ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovConta.MovHistorico     := 'MOVIMENTO REF JUROS BOLETO: ' + objRecNovo.RecDocumento;
      ObjMovConta.MovObservacao    := EmptyStr;
      ObjMovConta.MovOrigem        := 'REC';
      ObjMovConta.MovIdOrigem      := vIdRec;
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMBoleto.fdtrnsBoleto);
    finally
      FreeAndnil(ObjMovConta);
    end;
  finally
    FreeAndNil(objRecNovo);
    FreeAndNil(objRecebimento);
  end;
end;

procedure LancarPlanoContasRealizadoJuros(pDocOrigem: String; pDocIDOrigem: Integer; pValor: Currency);
var
  vMovContaRealizado: TMovContaRealizado;
begin
  UClassPlanoContas.AbrirConfPlanoContas;
  vMovContaRealizado := TMovContaRealizado.Create;
  try
    if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger > 0) then
      exit;
    vMovContaRealizado.MovrDtEmissao      := getDate;
    vMovContaRealizado.MovrPlanoContas := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger;
    vMovContaRealizado.MovrTipo        := 'R';
    vMovContaRealizado.MovrValor         := pValor;
    vMovContaRealizado.MovrUsuario       := TGlobal.GetInstance.UsuId;
    vMovContaRealizado.MovrDtLancamento  := getNow;
    vMovContaRealizado.MovrOrigem        := 'BOLETO';
    vMovContaRealizado.MovrIdOrigem      := pDocIDOrigem;
    vMovContaRealizado.MovrDocOrigem     := pDocOrigem;
    vMovContaRealizado.MovrDocIdOrigem   := pDocIDOrigem;

    UClassMovContaRealizado.IncluirMovimentacaoContaRealizado(vMovContaRealizado, DMBoleto.fdtrnsBoleto);
  finally
    FreeAndNil(vMovContaRealizado);
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

procedure BaixarBoletoRetorno();
var
  ObjRecebimentoItem: TRecebimentoItem;
  ObjContaBancariaMov: TContaBancariaMov;
  vStatus: string;
  vValorNovoRec: Currency;

begin
  if (DMBoleto.fdmtbRETORNORET_STATUS.AsString = 'BX') and (DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency > 0) then
  begin
    ObjRecebimentoItem := TRecebimentoItem.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjRecebimentoItem.RitRecebimento := DMBoleto.fdmtbRETORNORET_ID.AsInteger;
      ObjRecebimentoItem.RitAcao := 'RC';
      ObjRecebimentoItem.RitDtAcao := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
      ObjRecebimentoItem.RitDtLancamento := getNow;
      vValorRecebimento := RetornarValorAbertoRecebimento(DMBoleto.fdmtbRETORNORET_ID.AsInteger, DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime);
      // Retorna Valor da Multa se COBRAR_JUROS = 'S' e Data do Pagamento maior que proximo dia ultil após vencimento
      // Comentado Diego 11/07/2016
      // vValorMulta := RetornarMultaRecebimento(DMBoleto.fdmtbRETORNORET_ID.AsInteger, DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime);
      vValorJuros       := RetornarJurosAbertoRecebimento(DMBoleto.fdmtbRETORNORET_ID.AsInteger, DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime);
      // Se valor recebido for maior que valor do recebimento inclui acrescimo no recebimento
      vValorAcrescimo := (DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency - vValorRecebimento);
      // Comentado Diego 11/07/2016
      // vValorAcrescimo := (vValorAcrescimo - vValorJuros - vValorMulta);
      if (vValorAcrescimo < 0) then
        vValorAcrescimo := 0;

      if (vValorJuros > 0) then
      begin
        UClassRecebimento.AtualizarJurosRecebimento('RC', ObjRecebimentoItem.RitRecebimento,
                                                        vValorJuros,
                                                        DMBoleto.fdtrnsBoleto);



      end;
      // Se valor recebido for maior que valor do recebimento inclui acrescimo no recebimento
      if (vValorAcrescimo > 0) then
        UClassRecebimento.IncluirAcrescimoRecebimento(DMBoleto.fdmtbRETORNORET_ID.AsInteger,
                                                      vValorAcrescimo,
                                                      DMBoleto.fdtrnsBoleto);

      ObjRecebimentoItem.RitValor := DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency;
      ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO ARQUIVO DE RETORNO: ' + DMBoleto.ACBrBoleto.NomeArqRetorno;
      ObjRecebimentoItem.RitOrigemMovimento := 'BOLETO';
      ObjRecebimentoItem.RitOrigemNumero := DMBoleto.fdmtbRETORNORET_ID.AsInteger;
      ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
      ObjRecebimentoItem.RitEspecieMoeda := 'BL';


      // Lançar Baixa no Recebimento
      UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBoleto.fdtrnsBoleto);


      // Aqui se status do recebimento for parcialmente aberto muda pra BX e inclui um novo recebimento
      vStatus :=  UClassRecebimento.RetornaStatusRecebimento(DMBoleto.fdmtbRETORNORET_ID.AsInteger,
                                                 getDate, DMBoleto.fdtrnsBoleto);
      vValorNovoRec := 0;
      if (vStatus = 'PB') then
      begin
        vValorNovoRec := (DMBoleto.fdmtbRETORNORET_VALOR_ABERTO.AsCurrency - DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency);

        if (vValorNovoRec > 0) then
        begin
          UClassRecebimento.AlterarStatusRecebimento(DMBoleto.fdmtbRETORNORET_ID.AsInteger, 'BX', DMBoleto.fdtrnsBoleto,
                                                     DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime);
          UClassBoleto.IncluirRecebimentoJuros(DMBoleto.fdmtbRETORNORET_ID.AsInteger, vValorNovoRec);
        end;
      end;

      // Movimentar Plano contas REalizado
      UClassMovContaRealizado.LancarMovContaRealizado('BOLETO', 'REC',
                                                          DMBoleto.fdmtbRETORNORET_ID.AsInteger,
                                                          DMBoleto.fdmtbRETORNORET_ID.AsInteger,
                                                          DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency, DMBoleto.fdtrnsBoleto);

      // Movimentar Plano de Contas Juros
      if ((DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency - DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency) > 0) then
        UClassBoleto.LancarPlanoContasRealizadoJuros('BOLETO', DMBoleto.fdmtbRETORNORET_ID.AsInteger,
                                                     (DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency -
                                                      DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency));


      // Lançar Movimentação bancária se existir conta à Movimentar e Boleto não tiver sido antecipado
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString <> EmptyStr) and not(DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString = 'S') then
      begin
        ObjContaBancariaMov := TContaBancariaMov.Create;
        try
          // Alimentar Objeto para passar por parametro
          ObjContaBancariaMov.CbcmBanco         := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString;
          ObjContaBancariaMov.CbcmBancoAgencia  := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString;
          ObjContaBancariaMov.CbcmNumeroConta   := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString;
          ObjContaBancariaMov.CbcmDebitoCredito := 'C';
          ObjContaBancariaMov.CbcmDtEmissao     := getDate;
          ObjContaBancariaMov.CbcmValor         := DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency;
          ObjContaBancariaMov.CbcmCompensado    := 'S';
          ObjContaBancariaMov.CbcmStatus        := 'P';
          ObjContaBancariaMov.CbcmDtCompensado  := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
          ObjContaBancariaMov.CbcmDtAgendado    := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
          ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
          ObjContaBancariaMov.CbcmDtLancamento  := getNow;
          ObjContaBancariaMov.CbcmHistorico     := copy('CREDITO REF BX BOLETO: ' + DMBoleto.fdmtbRETORNORET_DOCUMENTO.AsString + ' ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno , 01, 100);
          ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
          ObjContaBancariaMov.CbcmOrigem        := 'BOLETO';
          ObjContaBancariaMov.CbcmIdOrigem      := DMBoleto.fdmtbRETORNORET_ID.AsInteger;

          // Lançar movimentação conta bancária
          UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBoleto.fdtrnsBoleto);
        finally
          FreeAndnil(ObjContaBancariaMov);
        end;

        // Alimentar Variaveis pra lançar plano de contas
        // Valor a Creditar no Contas a Receber
        if (DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString = 'AB') then
        begin
          vValorContasReceber := (vValorContasReceber + DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency);
          // Valor a Creditar Mora Juros = Valor Rcebido - Valor Doc
          vValorMoraJurosRec := (vValorMoraJurosRec + (DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency - DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency));
        end
        else
        if (DMBoleto.fdmtbRETORNORET_STATUS_REC.AsString = 'BL') then
        begin
          // QDO FOR BOLETO É VALOR DO DOCUMENTO
          vValorBoletosReceber := (vValorBoletosReceber + DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency);
          // Valor a Creditar Mora Juros = Valor Rcebido - Valor Doc
          vValorMoraJurosBol := (vValorMoraJurosBol + (DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency - DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency));
        end
      end;
      // Alimentar Variaveis pra lançar plano de contas
      // Se boleto foi antecipado Alimenta Valor Descontado Pago
      if (DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString = 'S') then
      begin
        vValorDescontadoPago := (vValorDescontadoPago + DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency);
      end;
    finally
      FreeAndnil(ObjRecebimentoItem);
    end;
    UClassBoleto.AtualizarStatusBoleto(DMBoleto.fdmtbRETORNORET_ID.AsInteger, 'B', DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime);
  end;

end;

procedure TransferirBoletoDesconto();
var
  ObjContaBancariaMov: TContaBancariaMov;
begin
   // Se Status for TD Transfere os boletos para carteira de desconto
  if (DMBoleto.fdmtbRETORNORET_STATUS.AsString = 'DS') and (DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString <> 'S') then
  begin
    // Antecipar Boleto
    UClassBoleto.AtualizarStatusBoleto(DMBoleto.fdmtbRETORNORET_ID.AsInteger, 'T', DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime);

    // Alimentar Variaveis pra lançar plano de contas
    // Valor a Creditar no Contas a Receber
    vValorBolDescontado := (vValorBolDescontado + DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency);

    // Lançar Movimentação bancária se boleto foi antecipado ou descontado                                                      desc.
    ObjContaBancariaMov := TContaBancariaMov.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjContaBancariaMov.CbcmBanco         := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString;
      ObjContaBancariaMov.CbcmBancoAgencia  := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString;
      ObjContaBancariaMov.CbcmNumeroConta   := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString;
      ObjContaBancariaMov.CbcmDebitoCredito := 'C';
      ObjContaBancariaMov.CbcmDtEmissao     := getDate;
      ObjContaBancariaMov.CbcmValor         := DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency;
      ObjContaBancariaMov.CbcmCompensado    := 'S';
      ObjContaBancariaMov.CbcmStatus        := 'P';
      ObjContaBancariaMov.CbcmDtCompensado  := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
      ObjContaBancariaMov.CbcmDtAgendado    := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
      ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
      ObjContaBancariaMov.CbcmDtLancamento  := getNow;
      ObjContaBancariaMov.CbcmHistorico     := copy('CREDITO REF DESC. BOLETO: ' + DMBoleto.fdmtbRETORNORET_DOCUMENTO.AsString + ' ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno , 01, 100);
      ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
      ObjContaBancariaMov.CbcmOrigem        := 'BOLETO';
      ObjContaBancariaMov.CbcmIdOrigem      := DMBoleto.fdmtbRETORNORET_ID.AsInteger;

      // Lançar movimentação conta bancária
      UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBoleto.fdtrnsBoleto);
    finally
      FreeAndnil(ObjContaBancariaMov);
    end;
  end;
end;

procedure RetornarBoletoDesconto();
var
  ObjContaBancariaMov: TContaBancariaMov;
  vObjContaBancaria: TContaBancaria;
begin
  if (DMBoleto.fdmtbRETORNORET_STATUS.AsString = 'RD') and (DMBoleto.fdmtbRETORNORET_ANTECIPADO.AsString = 'S')  then
  begin
    // Voltar boleto da carteira de desconto para carteira de cliente
    UClassBoleto.AtualizarStatusBoleto(DMBoleto.fdmtbRETORNORET_ID.AsInteger, 'E', 0);

    // Alimentar Variaveis pra lançar plano de contas
    // Valor a Creditar no Contas a Receber
    vValorDebitado := (vValorDebitado + DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency);
    if (DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency > DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency) then
      vValorDespesaDesconto := vValorDespesaDesconto + (DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency - DMBoleto.fdmtbRETORNORET_VALOR_DOCUMENTO.AsCurrency);

    // Lançar Movimentação bancária de Débito se boleto que havia sido antecipado voltar pra carteira normal (Cliente não pagou o banco)
    ObjContaBancariaMov := TContaBancariaMov.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjContaBancariaMov.CbcmBanco         := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString;
      ObjContaBancariaMov.CbcmBancoAgencia  := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString;
      ObjContaBancariaMov.CbcmNumeroConta   := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString;
      ObjContaBancariaMov.CbcmDebitoCredito := 'D';
      ObjContaBancariaMov.CbcmDtEmissao     := getDate;
      ObjContaBancariaMov.CbcmValor         := DMBoleto.fdmtbRETORNORET_VALOR_RECEBIDO.AsCurrency;
      ObjContaBancariaMov.CbcmCompensado    := 'S';
      ObjContaBancariaMov.CbcmStatus        := 'P';
      ObjContaBancariaMov.CbcmDtCompensado  := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
      ObjContaBancariaMov.CbcmDtAgendado    := DMBoleto.fdmtbRETORNORET_DT_BAIXA.AsDateTime;
      ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
      ObjContaBancariaMov.CbcmDtLancamento  := getNow;
      ObjContaBancariaMov.CbcmHistorico     := copy('DEBITO REF NAO PAG BOLETO: ' + DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString + ' ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno , 01, 100);
      ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
      ObjContaBancariaMov.CbcmOrigem        := 'BOLETO';
      ObjContaBancariaMov.CbcmIdOrigem      := DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger;

      // Lançar movimentação conta bancária
      UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBoleto.fdtrnsBoleto);
    finally
      FreeAndnil(ObjContaBancariaMov);
    end;
  end;
end;

procedure ProcessarArquivo(pTipo: string);
var
  vObjContaBancaria: TContaBancaria;
begin
  vValorContasReceber   := 0;
  vValorMoraJurosRec    := 0;
  vValorBoletosReceber  := 0;
  vValorMoraJurosBol    := 0;
  vValorBolDescontado   := 0;
  vValorDescontadoPago  := 0;
  vValorDebitado        := 0;
  vValorDespesaDesconto := 0;

  if (pTipo = 'DS') then
  begin
    DMBoleto.fdmtbRETORNO.Filtered := False;
    DMBoleto.fdmtbRETORNO.Filter := 'RET_STATUS = ''DS'' or RET_STATUS = ''RD''';
    DMBoleto.fdmtbRETORNO.Filtered := True;
  end;
  try
    FrmManBoletoRetorno.pbProgresso.Position := 1;
    FrmManBoletoRetorno.pbProgresso.Properties.Min := 1;
    FrmManBoletoRetorno.pbProgresso.Properties.Max := DMBoleto.fdmtbRETORNO.RecordCount;
    DMBoleto.fdmtbRETORNO.First;
    while not(DMBoleto.fdmtbRETORNO.Eof) do
    begin
      if (DMBoleto.fdmtbRETORNORET_STATUS.AsString = 'DS') then
        TransferirBoletoDesconto()
      else
      if (DMBoleto.fdmtbRETORNORET_STATUS.AsString = 'RD') then
        RetornarBoletoDesconto()
      else
      if (DMBoleto.fdmtbRETORNORET_STATUS.AsString = 'BX') then
        BaixarBoletoRetorno();

      // Gravar retorno boleto Se status for diferente de PROCESSADO, ENTRADA CONFIRMADA e ENTRADA RECUSADA
//      if (DMBoleto.fdmtbRETORNORET_STATUS.AsString <> 'PR') and
//         (DMBoleto.fdmtbRETORNORET_STATUS.AsString <> 'EC') and
//         (DMBoleto.fdmtbRETORNORET_STATUS.AsString <> 'ER') then

      if (DMBoleto.fdmtbRETORNORET_STATUS.AsString <> 'PR') then
        GravarRetornoArquivoBoleto();

      FrmManBoletoRetorno.pbProgresso.Position := DMBoleto.fdmtbRETORNO.RecNo;
      FrmManBoletoRetorno.pbProgresso.Refresh;
      Application.ProcessMessages;
      DMBoleto.fdmtbRETORNO.Next;
    end;
    // Lançar Movimentações Plano de Contas
    if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString <> EmptyStr) then
    begin
      vObjContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString,
                                                                          DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString,
                                                                          DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString);
      UClassPlanoContas.AbrirConfPlanoContas;
      try
        if (vObjContaBancaria.CbcContaAtivo > 0) then
        begin
          // Valor Recebido Boletos Debita na Conta Ativo e Crédita na Boletos em aberto
          if (vValorBoletosReceber > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaAtivo, vObjContaBancaria.CbcContaBoletos, 'BX. BOLETOS ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'ARQ.RET', vValorBoletosReceber);

          // Valor Recebido à mais do que Valor dos titulos Débita na Boletos Aberto e Crédita na Conta de Mora/Juros
          if (vValorMoraJurosBol > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaAtivo, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger, 'MORA JUROS BOLETOS ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'ARQ.RET', vValorMoraJurosBol);

          // Valor Recebido Recebimentos que não estão com STATUS BOLETO, Debita na Conta Ativo e Crédita na Contas a receber
          if (vValorContasReceber > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaAtivo, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, 'BX. BOLETOS ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'ARQ.RET', vValorContasReceber);

          // Valor Recebido à mais do que Valor dos titulos Débita na Contas a receber e Crédita na Conta de Mora/Juros
          if (vValorMoraJurosRec > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger, 'MORA JUROS BOLETOS ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'ARQ.RET', vValorMoraJurosRec);

          // Valor boletos Descontados tem que Debitar na Conta Ativo e Créditar na Conta Desconto
          if (vObjContaBancaria.CbcContaDesconto > 0) and (vValorBolDescontado > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaAtivo, vObjContaBancaria.CbcContaDesconto, 'BOLETOS DESCONTADOS ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'ARQ.RET', vValorBolDescontado);

          // Valor Cliente Pagou e já havia sido Descontado já esta no Ativo tem que Debitar na Conta Desconto e Creditar no Contas a receber
          if (vObjContaBancaria.CbcContaDesconto > 0) and (vValorDescontadoPago > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaDesconto, vObjContaBancaria.CbcContaBoletos, 'BX. BOLETOS DESCONTADOS ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'ARQ.RET', vValorDescontadoPago);

          // Valor que foi Descontado porém cliente não pagou, tem que Creditar na Conta Desconto e Creditar na conta Ativo
          if  (vObjContaBancaria.CbcContaDesconto > 0) and (vValorDebitado > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaDesconto, vObjContaBancaria.CbcContaAtivo, 'BOL. DESC. DEBITADO ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'ARQ.RET', vValorDebitado);

         // Valor descontado pelo banco qdo boleto volta da carteira de desconto pra normal
          if (vObjContaBancaria.CbcContaDespesas > 0) and (vValorDespesaDesconto > 0) then
            UClassBoleto.LancarMovimentacaoPlanoContas(vObjContaBancaria.CbcContaDespesas, vObjContaBancaria.CbcContaAtivo, 'DESPESAS RETORNO BOLETO DESCONTADO ARQ RET: ' + DMBoleto.ACBrBoleto.NomeArqRetorno, 'RET.DESCONTO', vValorDespesaDesconto);

        end;
      finally
        FreeAndNil(vObjContaBancaria);
        UClassPlanoContas.FecharConfPlanoContas;
      end;

    end;

    // Comitar e fechar Transação
    if (DMBoleto.fdtrnsBoleto.Active) then
      DMBoleto.fdtrnsBoleto.CommitRetaining;
  finally
    DMBoleto.fdmtbRETORNO.Filtered := False;
  end;
end;

procedure AtualizarStatusBoleto(pRecebimento: integer; pStatus: string; pDataBaixa: TDate);
var
  Query: TFDQuery;
  vBoleto: TBoleto;
  vBoletoID: Integer;
begin
  vBoleto := UClassBoleto.RetornarDadosBoleto(pRecebimento);
  try
    vBoletoID := vBoleto.BolId;
  finally
    FreeAndNil(vBoleto);
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    // Se encontrou boleto altera seu status
    if (vBoletoID > 0) then
    begin
      Query.SQL.Add(' update TB_BOLETO                                         ');
      Query.SQL.Add(' set                                                      ');
      if (pStatus = 'B') then
        Query.SQL.Add('    TB_BOLETO.bol_dt_baixa = :bol_dt_baixa,             ')
      else
      if (pStatus = 'T') then
        Query.SQL.Add('    TB_BOLETO.bol_dt_antecipacao = :bol_dt_antecipacao, ')
      else
      if (pStatus = 'E') then
        Query.SQL.Add('    TB_BOLETO.bol_dt_ret_desc = :bol_dt_ret,            ');
      Query.SQL.Add('      BOL_STATUS = :bol_status                            ');
      Query.SQL.Add(' where (TB_BOLETO.bol_empresa = :bol_empresa) and         ');
      Query.SQL.Add('       (TB_BOLETO.bol_id = :bol_id)     ');

      Query.ParamByName('bol_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
      Query.ParamByName('bol_id').AsInteger          := vBoletoID;
      Query.ParamByName('bol_status').AsString       := pStatus;
      if (pStatus = 'B') then
        Query.ParamByName('bol_dt_baixa').AsDate    := pDataBaixa
      else
      if (pStatus = 'T') then
        Query.ParamByName('bol_dt_antecipacao').AsDate    := pDataBaixa
      else
      if (pStatus = 'E') then
        Query.ParamByName('bol_dt_ret').AsDate    := pDataBaixa;
      Query.ExecSQL();
    end;

    // Atualizar Campo Antecipado do Recebimento se não for Baixa
    if (pStatus = 'T') or (pStatus = 'E') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_RECEBIMENTO                               ');
      Query.SQL.Add('  set REC_BOLETO_ANTECIPADO = :rec_boleto_antecipado, ');
      Query.SQL.Add('      REC_STATUS = :rec_status ');
      Query.SQL.Add(' where (TB_RECEBIMENTO.rec_empresa = :rec_empresa) and    ');
      Query.SQL.Add('       (TB_RECEBIMENTO.rec_id = :rec_id)                  ');
      Query.ParamByName('rec_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := pRecebimento;
      if (pStatus = 'T') then
      begin
        Query.ParamByName('rec_boleto_antecipado').AsString := 'S';
        Query.ParamByName('rec_status').AsString := 'BL';
        Query.ExecSQL;
      end
      else
      if (pStatus = 'E') then
      begin
        Query.ParamByName('rec_boleto_antecipado').AsString := 'N';
        Query.ParamByName('rec_status').AsString := 'BL';
        Query.ExecSQL;
      end;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarDadosRecebimento(pRecebimento: integer; pStatus: string; pJuros, pMulta, pValorMulta: Currency; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    // Se recebimento for boleto marca flag BOLETO = S , se tiver cancelando boleto e voltando status par AB flag Boleto = N

    Query.SQL.Add('update tb_recebimento set                      ');
    Query.SQL.Add('    tb_recebimento.rec_juros = :rec_juros,     ');
    Query.SQL.Add('    tb_recebimento.rec_multa = :rec_multa,     ');
    Query.SQL.Add('    tb_recebimento.rec_valor_multa = :rec_valor_multa,     ');
    if (pStatus = 'BL') then
    begin
      Query.SQL.Add('    tb_recebimento.rec_boleto = ''S'',       ');
    end
    else
    if (pStatus = 'AB') then
    begin
      Query.SQL.Add('    tb_recebimento.rec_boleto = ''N'',       ');
    end;
    Query.SQL.Add('   tb_recebimento.rec_status = :rec_status     ');


    Query.SQL.Add('where                                            ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)    ');
    Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)          ');
    Query.SQL.Add('  and (tb_recebimento.rec_aberto = ''S'')          ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('rec_juros').AsCurrency := pJuros;
    Query.ParamByName('rec_multa').AsCurrency := pMulta;
    Query.ParamByName('rec_valor_multa').AsCurrency := pValorMulta;
    Query.ParamByName('rec_status').AsString := pStatus;
    Query.ExecSQL();

    // se tiver mudando o recebimento para boleta altera tb o registro de inclusão do recebimento
    // se estiver cancelando a boleto e portanto mudando recebimento para AB muda especie de moeda do registro de inclusão para vazio
    if (pStatus = 'BL') or (pStatus = 'AB') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_recebimento_item                                       ');
      Query.SQL.Add('set tb_recebimento_item.rit_especie_moeda = :rit_especie_moeda ');
      Query.SQL.Add('where                                                            ');
      Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :rit_empresa)              ');
      Query.SQL.Add('  and (tb_recebimento_item.rit_recebimento = :rit_recebimento)  ');
      Query.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rit_recebimento').AsInteger := pRecebimento;
      if (pStatus = 'BL') then
        Query.ParamByName('rit_especie_moeda').AsString := pStatus
      else
        Query.ParamByName('rit_especie_moeda').Clear;
      Query.ExecSQL();
    end;
  finally
    FreeAndNil(Query);
  end;
end;

//Relatorios
procedure AbrirQueryRelBoleto(pStatus, pTipoData, pVendedor: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBoleto.fdqryRELATORIO_BOLETO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBoleto.fdqryRELATORIO_BOLETO);
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Clear;
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add(SqlPadrao);

  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add(' where                                                                ');
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('    (                                                                 ');
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('      (tb_boleto.bol_empresa = :bol_empresa)                          ');
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('    and                                                               ');
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('      (case :tipo_quebra when ''E'' then tb_boleto.bol_dt_documento   ');
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('                         when ''V'' then tb_boleto.bol_dt_vencimento  ');
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('      end between :data_inicial and :data_final)                      ');

  if (pStatus <> EmptyStr)  then
  begin
    if (pStatus = 'A') then
    begin
      DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('  and                                                               ');
      DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('    ((tb_boleto.bol_status = ' + QuotedStr(pStatus) +             ') ');
      DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('  or (tb_boleto.bol_status = ''E'') or (tb_boleto.bol_status = ''T'')) ');
    end
    else
    begin
      DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('  and                                                               ');
      DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('    (tb_boleto.bol_status = ' + QuotedStr(pStatus) +             ') ');
    end;
  end;

  if (pVendedor <> EmptyStr)  then
  begin
    DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('  and                                                               ');
    DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('    (tb_pdv.pdv_vendedor = ' + QuotedStr(pVendedor) +            ') ');
  end;

  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add('    )                                                                 ');
  DMBoleto.fdqryRELATORIO_BOLETO.SQL.Add(' order by bol_data_quebra, tb_boleto.bol_id                           ');

  DMBoleto.fdqryRELATORIO_BOLETO.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryRELATORIO_BOLETO.ParamByName('tipo_quebra').AsString := pTipoData;
  DMBoleto.fdqryRELATORIO_BOLETO.ParamByName('data_inicial').AsDate := pDataInicial;
  DMBoleto.fdqryRELATORIO_BOLETO.ParamByName('data_final').AsDate := pDataFinal;

  DMBoleto.fdqryRELATORIO_BOLETO.Open();
end;

procedure FecharQueryRelBoleto;
begin
  DMBoleto.fdqryRELATORIO_BOLETO.Close;
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.Commit;
end;

procedure AbrirQueryRelBoletoRetornoLidos(pTipo, pStatus, pConfig: string; pDataInicial, pDataFinal: TDateTime);
var
  SqlPadrao: String;
begin
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBoleto.fdqryRETORNO_BOLETOS_LIDOS);
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Clear;
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add(SqlPadrao);
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add(' where                                                                                 ');
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('    (                                                                                  ');
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('      (tb_boleto_retorno.bolr_empresa = :bolr_empresa)                                 ');

  if (pStatus <> EmptyStr) then
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add(' and (tb_boleto_retorno.bolr_status_boleto = ' + QuotedStr(pStatus)+ ')  ');

  if (pTipo = 'P') then
  begin
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('      (tb_boleto_retorno.bolr_dt_processamento between :data_inicial and :data_final)  ');
  end
  else
  if (pTipo = 'A') then
  begin
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('      (tb_boleto_retorno.bolr_dt_arquivo between :data_inicial and :data_final)  ');
  end
  else
  if (pTipo = 'B') then
  begin
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('      (tb_boleto_retorno.bolr_dt_baixa between :data_inicial and :data_final)  ');
  end
  else
  if (pTipo = 'V') then
  begin
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('      (tb_boleto_retorno.bolr_dt_vencimento between :data_inicial and :data_final)  ');
  end;

  if (pConfig <> EmptyStr) then
  begin
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('   and                                                                                 ');
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('      (tb_boleto_retorno.bolr_config = :bolr_config)                                       ');
    DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.ParamByName('bolr_config').AsString   := pConfig;
  end;

  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add('   )                                                                                   ');
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.SQL.Add(' order by tb_boleto_retorno.bolr_config, bolr_quebra, tb_boleto_retorno.bolr_ocorrencia_banco, tb_recebimento.rec_documento    ');

  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.ParamByName('bolr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.ParamByName('pTData').AsString        := pTipo;
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.ParamByName('data_inicial').AsDate    := pDataInicial;
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.ParamByName('data_final').AsDate      := pDataFinal;
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.Open;

  //Resumo
  DMBoleto.fdqryRETORNO_RESUMO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBoleto.fdqryRETORNO_RESUMO);
  DMBoleto.fdqryRETORNO_RESUMO.SQL.Clear;
  DMBoleto.fdqryRETORNO_RESUMO.SQL.Add(SqlPadrao);
  DMBoleto.fdqryRETORNO_RESUMO.SQL.Add(' where                                                                                 ');
  DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('    (                                                                                  ');
  DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('      (tb_boleto_retorno.bolr_empresa = :bolr_empresa)                                 ');

  if (pStatus <> EmptyStr) then
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add(' and (tb_boleto_retorno.bolr_status_boleto = ' + QuotedStr(pStatus)+ ')  ');

  if (pTipo = 'P') then
  begin
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('      (tb_boleto_retorno.bolr_dt_processamento between :data_inicial and :data_final)  ');
  end
  else
  if (pTipo = 'A') then
  begin
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('      (tb_boleto_retorno.bolr_dt_arquivo between :data_inicial and :data_final)  ');
  end
  else
  if (pTipo = 'B') then
  begin
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('      (tb_boleto_retorno.bolr_dt_baixa between :data_inicial and :data_final)  ');
  end
  else
  if (pTipo = 'V') then
  begin
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('    and                                                                                ');
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('      (tb_boleto_retorno.bolr_dt_vencimento between :data_inicial and :data_final)     ');
  end;

  if (pConfig <> EmptyStr) then
  begin
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('   and                                                                                 ');
    DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('      (tb_boleto_retorno.bolr_config = :bolr_config)                                   ');
    DMBoleto.fdqryRETORNO_RESUMO.ParamByName('bolr_config').AsString   := pConfig;
  end;

  DMBoleto.fdqryRETORNO_RESUMO.SQL.Add('   )                                                                                     ');
  DMBoleto.fdqryRETORNO_RESUMO.SQL.Add(' group by tb_boleto_retorno.bolr_ocorrencia_banco, bolr_situacao                         ');
  DMBoleto.fdqryRETORNO_RESUMO.SQL.Add(' Order by tb_boleto_retorno.bolr_ocorrencia_banco                                        ');

  DMBoleto.fdqryRETORNO_RESUMO.ParamByName('bolr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryRETORNO_RESUMO.ParamByName('data_inicial').AsDate    := pDataInicial;
  DMBoleto.fdqryRETORNO_RESUMO.ParamByName('data_final').AsDate      := pDataFinal;
  DMBoleto.fdqryRETORNO_RESUMO.Open;
end;

procedure FecharQueryRelBoletoRetornoLidos;
begin
  DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.Close;
  if (DMBoleto.fdtrnsBoleto.Active) then
    DMBoleto.fdtrnsBoleto.Commit;
end;

// Gerar Remessa
procedure AbrirQueryBoletoSemRemessa(pDataInicial, pDataFinal: TDate; pTipoOcorrencia: string);
begin
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Close;
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.ParamByName('bol_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.ParamByName('bol_boleto_conf').AsInteger := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger;
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.ParamByName('data_inicial').AsDate       := pDataInicial;
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.ParamByName('data_final').AsDate         := pDataFinal;
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.ParamByName('tipo').AsString             := pTipoOcorrencia;
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Open;
end;

procedure FecharQueryBoletoSemRemessa();
begin
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Close;
end;

procedure AbrirQueryRemessa();
begin
  DMBoleto.fdqryLISTA_REMESSA_BOLETO.Close;
  DMBoleto.fdqryLISTA_REMESSA_BOLETO.ParamByName('bltr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryLISTA_REMESSA_BOLETO.Open;
end;

procedure FecharQueryRemessa();
begin
  DMBoleto.fdqryLISTA_REMESSA_BOLETO.Close;
end;

procedure GerarRemessa(QtdeDias: Integer; TipoDiasBoleto, TipoOcorrencia: string; ChecaProtesto: Boolean);
var
  vBoleto: TBoleto;
  vNumeroRemessa, vIdRemessa: Integer;
  vNomeArquivo: string;
begin
  // Limpar lista de boletos
  DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
  // Configurar Componente
  UClassBoleto.ConfigurarComponenteACBrBoleto();
  // Percorrer boletos sem remessa e incluí-los no componente
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.DisableControls;
  try
    DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.First;
    while not(DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Eof) do
    begin
      if (DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SELECIONADO.AsString = 'S') then
      begin
      // Adicionar boleto ao componente
        vBoleto := TBoleto.Create;
        try
          vBoleto.BolStatus             := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_STATUS.AsString;
          vBoleto.BolDtVencimento       := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_VENCIMENTO.AsDateTime;
          vBoleto.BolDtDocumento        := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_DOCUMENTO.AsDateTime;
          vBoleto.BolDocumento          := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DOCUMENTO.AsString;
          vBoleto.BolEspecieDoc         := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_ESPECIE_DOC.AsString;
          vBoleto.BolCarteira           := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_CARTEIRA.AsString;
          vBoleto.BolNossoNumero        := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_NOSSO_NUMERO.AsString;
          vBoleto.BolValorDocumento     := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_DOCUMENTO.AsCurrency;
          vBoleto.BolSacadoNome         := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_NOME.AsString;
          vBoleto.BolSacadoCnpjCpf      := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_CNPJ_CPF.AsString;
          vBoleto.BolSacadoEndereco     := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_ENDERECO.AsString;
          vBoleto.BolSacadoNumero       := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_NUMERO.AsString;
          vBoleto.BolSacadoBairro       := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_BAIRRO.AsString;
          vBoleto.BolSacadoCidade       := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_CIDADE.AsString;
          vBoleto.BolSacadoUf           := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_UF.AsString;
          vBoleto.BolSacadoCep          := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_CEP.AsString;
          vBoleto.BolAvalistaNome       := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_NOME.AsString;
          vBoleto.BolAvalistaCnpjCpf    := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_CNPJ_CPF.AsString;
          vBoleto.BolAvalistaEndereco   := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_ENDERECO.AsString;
          vBoleto.BolAvalistaNumero     := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_NUMERO.AsString;
          vBoleto.BolAvalistaBairro     := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_BAIRRO.AsString;
          vBoleto.BolAvalistaCidade     := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_CIDADE.AsString;
          vBoleto.BolAvalistaUf         := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_UF.AsString;
          vBoleto.BolAvalistaCep        := DMBoleto.fdqryLISTA_BOLETOBOL_AVALISTA_CEP.AsString;

          vBoleto.BolLocalPag           := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_LOCAL_PAG.AsString;
          vBoleto.BolCodigoMora         := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_CODIGO_MORA.AsString;
          vBoleto.BolValorMoraJuros     := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_MORA_JUROS.AsCurrency;

          vBoleto.BolValorDesconto      := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_DESCONTO.AsCurrency;
          vBoleto.BolValorAbatimento    := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_ABATIMENTO.AsCurrency;
          vBoleto.BolDtMoraJuros        := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_MORA_JUROS.AsDateTime;
          vBoleto.BolDtDesconto         := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_DESCONTO.AsDateTime;
          vBoleto.BolDtAbatimento       := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_ABATIMENTO.AsDateTime;

          if (ChecaProtesto = True) then
          begin
             vBoleto.BolDtProtesto      := (DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_VENCIMENTO.AsDateTime + QtdeDias);
             // esta linha aqui não existia, tive que colocá-la
             vBoleto.BolTipoProtesto    := TipoDiasBoleto;
          end
          else
          begin
             vBoleto.BolDtProtesto      := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_PROTESTO.AsDateTime;
          end;

          vBoleto.BolPercentualMulta    := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_PERCENTUAL_MULTA.AsCurrency;
          vBoleto.BolMensagem           := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_MENSAGEM.AsString;
          vBoleto.BolParcela            := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_PARCELA.AsInteger;

          // Se for Sicoob sempre transforma e cnab 400 transforma em tx mensal (*30)
          if (DMBoleto.ACBrBoleto.Banco.TipoCobranca = cobBancoob) and (DMBoleto.ACBrBoleto.LayoutRemessa = c400) then
          begin
            vBoleto.BolValorMoraJuros     := TGlobal.GetInstance.Arredondar(DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSAREC_JUROS.AsCurrency * 30, 2);
          end
          else
            vBoleto.BolValorMoraJuros     := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_MORA_JUROS.AsCurrency;

          UClassBoleto.AdicionarBoleto(vBoleto, TipoOcorrencia);
        finally
          FreeAndNil(vBoleto);
        end;
      end;
      DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Next;
    end;
  finally
    DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.EnableControls;
  end;

  try
    // Gerar remessa
    vIdRemessa := UClassBoleto.ProximoIdRemessa;
    vNumeroRemessa := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ULT_REMESSA.AsInteger + 1;
    DMBoleto.ACBrBoleto.NomeArqRemessa := 'REM' + FormatDateTime('ddmmyyyy', Date) + FormatCurr('00000', vNumeroRemessa) + '.rem';
    vNomeArquivo   := ExtractFileName(DMBoleto.ACBrBoleto.GerarRemessa(vNumeroRemessa));
    // Limpar Boletos
    DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
    // Gravar na tabela de boleto remessa
    UClassBoleto.IncluirRemessa(vIdRemessa, vNumeroRemessa, vNomeArquivo, TipoDiasBoleto, QtdeDias);
    // Atualizar remessa dos boletos
    UClassBoleto.AtualizarBoletosRemessa(vIdRemessa);
  finally
    DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
  end;
end;

procedure IncluirRemessa(pIdRemessa, pNrRemessa: Integer; pNomeArquivo: string; pProtestoTipo: string; pProtestoDias: Integer);
var
  Query: TFDQuery;
  tipo : string;
begin
  Query := TFDQuery.Create(nil);
  tipo  := ' ';
  try
    if (pProtestoTipo = 'Corridos') then
       begin
          tipo := 'C';
       end
       else
       begin
          tipo := 'U';
       end;
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  insert into TB_BOLETO_REMESSA (BLTR_EMPRESA,          ');
    Query.SQL.Add('                               BLTR_ID,                 ');
    Query.SQL.Add('                               BLTR_NR_REMESSA,         ');
    Query.SQL.Add('                               BLTR_BOLETO_CONF,        ');
    Query.SQL.Add('                               BLTR_DT_EMISSAO,         ');
    Query.SQL.Add('                               BLTR_DT_LANCAMENTO,      ');
    Query.SQL.Add('                               BLTR_USUARIO,            ');
    Query.SQL.Add('                               BLTR_STATUS,             ');
    Query.SQL.Add('                               BLTR_ARQUIVO,            ');
    Query.SQL.Add('                               BLTR_PROTESTO_TIPO,      ');
    Query.SQL.Add('                               BLTR_PROTESTO_DIAS)      ');
    Query.SQL.Add('                      values (:BLTR_EMPRESA,            ');
    Query.SQL.Add('                              :BLTR_ID,                 ');
    Query.SQL.Add('                              :BLTR_NR_REMESSA,         ');
    Query.SQL.Add('                              :BLTR_BOLETO_CONF,        ');
    Query.SQL.Add('                              :BLTR_DT_EMISSAO,         ');
    Query.SQL.Add('                              :BLTR_DT_LANCAMENTO,      ');
    Query.SQL.Add('                              :BLTR_USUARIO,            ');
    Query.SQL.Add('                              :BLTR_STATUS,             ');
    Query.SQL.Add('                              :BLTR_ARQUIVO,            ');
    Query.SQL.Add('                              :BLTR_PROTESTO_TIPO,      ');
    Query.SQL.Add('                              :BLTR_PROTESTO_DIAS)      ');

    Query.ParamByName('BLTR_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BLTR_ID').AsInteger             := pIdRemessa;
    Query.ParamByName('BLTR_NR_REMESSA').AsInteger     := pNrRemessa;
    Query.ParamByName('BLTR_BOLETO_CONF').AsInteger    := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger;
    Query.ParamByName('BLTR_DT_EMISSAO').AsDateTime    := getDate;
    Query.ParamByName('BLTR_DT_LANCAMENTO').AsDateTime := getNow;
    Query.ParamByName('BLTR_USUARIO').AsInteger        := TGlobal.GetInstance.UsuId;
    Query.ParamByName('BLTR_STATUS').AsString          := 'G';
    Query.ParamByName('BLTR_ARQUIVO').AsString         := pNomeArquivo;
    Query.ParamByName('BLTR_PROTESTO_TIPO').AsString   := tipo;
    Query.ParamByName('BLTR_PROTESTO_DIAS').AsInteger  := pProtestoDias;

    Query.ExecSQL;

    // Att Ultima Remessa
    DMBoleto.fdqryTB_BOLETO_CONF.Edit;
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_ULT_REMESSA.AsInteger := pNrRemessa;
    DMBoleto.fdqryTB_BOLETO_CONF.Post;
  finally
    FreeAndNil(Query);
  end;
end;

function ProximoIdRemessa(): integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                       ');
    Query.SQL.Add('   coalesce(max(tb_boleto_remessa.bltr_id), 0) + 1 as proximo ');
    Query.SQL.Add(' from tb_boleto_remessa                                       ');
    Query.SQL.Add(' where                                                        ');
    Query.SQL.Add('   (tb_boleto_remessa.bltr_empresa = :bltr_empresa)           ');
    Query.ParamByName('bltr_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.Open;
    Result := Query.FieldByName('proximo').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarBoletosRemessa(pNumeroRemessa: integer);
begin
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.DisableControls;
  try
    DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.First;
    while not(DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Eof) do
    begin
      if (DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SELECIONADO.AsString = 'S') then
      begin
        DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Edit;
        if (DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_STATUS.AsString = 'A') then
        begin
          DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_STATUS.AsString   := 'E';
          DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_REMESSA.AsInteger := pNumeroRemessa;
        end
        else
        if (DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_STATUS.AsString = 'C') then
        begin
          DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_REMESSA_CANC.AsInteger := pNumeroRemessa;
        end;
        DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Post;
      end;
      DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Next;
    end;
  finally
    DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.EnableControls;
  end;
end;

procedure AtualizarStatusBoletosRemessa(pNumeroRemessa: integer; pStatus: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_BOLETO                                     ');
    Query.SQL.Add(' set BOL_STATUS = :bol_status                         ');
    Query.SQL.Add(' where (TB_BOLETO.bol_empresa = :bol_empresa) and     ');
    Query.SQL.Add('       (TB_BOLETO.bol_remessa = :bol_remessa) ');

    Query.ParamByName('bol_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bol_remessa').AsInteger     := pNumeroRemessa;
    Query.ParamByName('bol_status').AsString       := pStatus;
    Query.ExecSQL();

  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarRemessa(pNumeroRemessa: integer);
var
  Query: TFDQuery;
begin
  // Mudar status dos boletos para ABERTO, somente se estiver como ENVIADO
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_BOLETO                                     ');
    Query.SQL.Add(' set BOL_STATUS = :bol_status,                        ');
    Query.SQL.Add('     BOL_remessa = null                               ');
    Query.SQL.Add(' where (TB_BOLETO.bol_empresa = :bol_empresa) and     ');
    Query.SQL.Add('       (TB_BOLETO.bol_remessa = :bol_remessa) and     ');
    Query.SQL.Add('       (TB_BOLETO.bol_status = ''E'')                 ');
    Query.ParamByName('bol_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bol_remessa').AsInteger     := pNumeroRemessa;
    Query.ParamByName('bol_status').AsString       := 'A';
    Query.ExecSQL();
  finally
    FreeAndNil(Query);
  end;

  // Limpar remessa
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_BOLETO                                       ');
    Query.SQL.Add('    set bol_remessa_canc = null                         ');
    Query.SQL.Add(' where (TB_BOLETO.bol_empresa = :bol_empresa) and       ');
    Query.SQL.Add('       (TB_BOLETO.bol_remessa_canc = :bol_remessa_canc) ');

    Query.ParamByName('bol_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bol_remessa_canc').AsInteger     := pNumeroRemessa;
    Query.ExecSQL();
  finally
    FreeAndNil(Query);
  end;
  // Limpar rem
  UClassBoleto.AtualizarStatusRemessa(pNumeroRemessa, 'C');
end;

procedure AtualizarStatusRemessa(pNumeroRemessa: integer; pStatus: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_boleto_remessa                     ');
    Query.SQL.Add(' set bltr_status = :bltr_status               ');
    Query.SQL.Add(' where (bltr_empresa = :bltr_empresa) and     ');
    Query.SQL.Add('       (bltr_id      = :bltr_id)              ');

    Query.ParamByName('bltr_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bltr_id').AsInteger       := pNumeroRemessa;
    Query.ParamByName('bltr_status').AsString    := pStatus;
    Query.ExecSQL();
  finally
    FreeAndNil(Query);
  end;
end;

procedure SelecionarBoletosSemRemessa(pSelecionado: String);
var
  Registro: TBookmark;
begin
  if not(DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Active) then
    exit;
  // Percorrer boletos sem remessa e incluí-los no componente
  Registro := DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.GetBookmark;
  DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.DisableControls;
  try
    DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.First;
    while not(DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Eof) do
    begin
      if (DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SELECIONADO.AsString <> pSelecionado) then
      begin
        DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Edit;
        DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSABOL_SELECIONADO.AsString   := pSelecionado;
        DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Post;
      end;
      DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.Next;
    end;
  finally
    if (Registro <> nil) and (DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.RecordCount > 0) then
    begin
      DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.GotoBookmark(Registro);
      DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.FreeBookmark(Registro);
    end;
    DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.EnableControls;
  end;
end;

// Configuração
procedure AbrirQueryConf();
begin
  DMBoleto.fdqryLISTA_BOLETO_CONF.Close;
  DMBoleto.fdqryLISTA_BOLETO_CONF.ParamByName('bolc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBoleto.fdqryLISTA_BOLETO_CONF.Open;
end;

procedure FecharQueryConf();
begin
  DMBoleto.fdqryLISTA_BOLETO_CONF.Close;
end;

// Configuração impressão boleto
procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
begin
  // Se não encontrar registro inclui um registro de configuração
  if (Acao = 'I') then
  begin
    pAbertura.pInteger01 := 0;
    UClassBoleto.AbrirQueryBoletoConf(pAbertura);
    DMBoleto.fdqryTB_BOLETO_CONF.Insert;
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BOLETO_CONF');
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_VISUALIZAR.AsString := 'S';
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString := 'A';
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_PADRAO.AsString := 'N';
  end
  else // Se encontrar coloca em edição
  if (Acao = 'A') then
  begin
    UClassBoleto.AbrirQueryBoletoConf(pAbertura);
    DMBoleto.fdqryTB_BOLETO_CONF.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMBoleto.fdtrnsBoleto;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMBoleto.fdqryTB_BOLETO_CONF.SQL.Text;
    QryAnteriorConf.ParamByName('bolc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end
  else
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    UClassBoleto.AbrirQueryBoletoConf(pAbertura);
  end;
end;

procedure FinalizarCadastroConf(Botao, Acao: string);
var
  vAudID, vAudNome: string;
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsString;
    vAudNome := 'CONVENIO: ' + DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONVENIO.AsString;
    // Gravar Auditoria
    QryNovoConf := DMBoleto.fdqryTB_BOLETO_CONF;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Gravar Pedido conf
      if (DMBoleto.fdqryTB_BOLETO_CONF.State in [dsEdit, dsInsert]) then
        DMBoleto.fdqryTB_BOLETO_CONF.Post;
      // Se for padrão remove padrão dos demais
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PADRAO.AsString = 'S') then
        UClassBoleto.AlterarPadraoOutrasConf(DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger);
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMBoleto.fdqryTB_BOLETO_CONF.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMBoleto.fdqryTB_BOLETO_CONF;
      UClassAuditoria.AuditarQuery('TB_BOLETO_CONF', 'BOLETO CONF', vAudID, vAudNome, Acao, getNow, QryAnterior, QryNovo, DMBoleto.fdtrnsBoleto, TGlobal.GetInstance.UsuId);
    end; // Comitar e fechar Transação
    if (DMBoleto.fdtrnsBoleto.Active) then
      DMBoleto.fdtrnsBoleto.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMBoleto.fdqryTB_BOLETO_CONF.State in [dsEdit]) then
      DMBoleto.fdqryTB_BOLETO_CONF.Cancel;
    if (DMBoleto.fdtrnsBoleto.Active) then
      DMBoleto.fdtrnsBoleto.Rollback;
  end;
  DMBoleto.fdqryTB_BOLETO_CONF.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AlterarPadraoOutrasConf(pConf: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_boleto_conf set                       ');
    Query.SQL.Add('   tb_boleto_conf.bolc_padrao = ''N''            ');
    Query.SQL.Add(' where                                           ');
    Query.SQL.Add('   (tb_boleto_conf.bolc_empresa = :bolc_empresa) ');
    Query.SQL.Add(' and                                             ');
    Query.SQL.Add('   (tb_boleto_conf.bolc_id <> :bolc_id)          ');

    Query.ParamByName('bolc_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bolc_id').AsInteger       := pConf;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;

end;

function RetornarConfiguracaoPadrao(): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBoleto.fdtrnsBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                    ');
    Query.SQL.Add('   coalesce(tb_boleto_conf.bolc_id, 0) as bolc_id  ');
    Query.SQL.Add(' from tb_boleto_conf                               ');
    Query.SQL.Add(' where (bolc_empresa = :bolc_empresa) and          ');
    Query.SQL.Add('       (bolc_padrao  = :bolc_padrao)               ');

    Query.ParamByName('bolc_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bolc_padrao').AsString    := 'S';
    Query.Open();
    result := Query.FieldByName('bolc_id').AsInteger;
  finally
    FreeAndNil(Query);
  end;

end;

end.
