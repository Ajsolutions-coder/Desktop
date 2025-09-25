unit UClassNFce;

interface

uses UClassGlobal, UDMNFCe, UClassCliente, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, ACBrNFe,
     ACBrNFeDANFEClass, ACBrNFeConfiguracoes, pcnAuxiliar, ACBrValidador, System.StrUtils,
     XMLIntf, XMLDoc, pcnNFe, pcnConversao, pcnConversaoNFe,
     UClassNaturezaOperacao, System.Classes, ACBrMail, UClassNCMGrupo,
     UClassProduto, UClassFormaPagto, ACBrUtil, Vcl.Dialogs, Forms, SHDocVw,
     UAvisoCertificado, blcksock, ULoadingNFe, System.IniFiles;

  Type
  TNFCe = Class
  Protected
    FNfId               : Integer;
    FNfNatOp            : TNaturezaOperacao;
    FNfModelo           : string;
    FNfSerie            : Integer;
    FNfNumero           : Integer;
    FNfDtEmissao        : TDate;
    FNfValorTotal       : Currency;
    FNfeChaveAcesso     : String;
  Published
    property NfId               : Integer  read FNfId            write FNfId           ;
    property NfNatOp            : TNaturezaOperacao  read FNfNatOp            write FNfNatOp ;
    property NfModelo           : string   read FNfModelo        write FNfModelo       ;
    property NfSerie            : Integer  read FNfSerie         write FNfSerie        ;
    property NfNumero           : Integer  read FNfNumero        write FNfNumero       ;
    property NfDtEmissao        : TDate    read FNfDtEmissao     write FNfDtEmissao       ;
    property NfValorTotal       : Currency read FNfValorTotal    write FNfValorTotal   ;
    property NfeChaveAcesso     : String   read FNfeChaveAcesso  write FNfeChaveAcesso ;
  End;

  TValorTributos = record
    vTribNacionais: Currency;
    vTribEstaduais: Currency;
    vTribMunicipal: Currency;
  end;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(pEmitirReceber: String): TFDQuery;
  procedure FecharQueryPesquisa;
  procedure FiltrarQueryNotaFiscal(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi :string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure CalcularValorNotaFiscal(Acao: string);
  function RetornaProximoNumeroNF(pSerie: Integer): Integer;

  procedure AtualizarStatusNotaFiscal(pStatus: String);
  procedure MovimentarEstoque(pAcao : string);

  function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pGrupoCFOP: Integer; pValorTotal, pAliqCredIcms, pValorCreditoIcms: Currency; pTipoDest, pUF: string): string;
  function RetornarDadosNotaFiscal(pNotaId: integer): TNFCe;
  function VerificarAcertoEstoque(var msg: string; pNotaFiscal: integer): Boolean;
  function RetornarStatuNotaFiscal(pNota: integer; pTransacao: TFDTransaction): string;
  procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);

  Function VerificaSeProdutoFracionado(pUnidade: string): Integer;

  //Pesquisa Produto
  procedure AbrirQueryPesquisaProduto();
  procedure FecharQueryPesquisaProduto();
  procedure PesquisarProduto(pValor: String);

  // Pesquisa Conv Unidade
  procedure AbrirQueryPesquisaConvUN();
  procedure FecharQueryPesquisaConvUN();


  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IncluirNotaFiscalItem(pObjProduto: TProduto; pQtde: Currency; pProdutoDigitado: string);
  function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
  procedure ExcluirNotaFiscalItem(pNotaFiscal: integer);
  procedure ExcluirNotaFiscalCupom(pNotaFiscal: integer);
  procedure CalcularICMSItem();
  procedure CalcularSTItem();
  procedure CalcularPIS;
  procedure CalcularCOFINS;
  procedure CalcularPartilhaICMS;
  procedure CalcularQtdeMovEstoque();
  procedure CalcularValorNotaFiscalItem(Acao: string);
  procedure TributosComercio(pNatOp: TNaturezaOperacao; pProduto: TProduto; pUFDest, pRegime: String);
  procedure CarregarTributacao(pAcao: string; pProduto: TProduto);

  // Financeiro
  procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure AtualizarQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
  procedure AtualizarQueryListaCheques(pAberturaItem: TParametro);
  procedure FecharQueryListaCheques();
  procedure GerarFinanceiro();
  procedure ExcluiFinanceiro();

  // NFe
  procedure AbrirQueryNFE(pAbertura: TParametro);
  function ConfigurarComponenteNFE: Boolean;
  function VerificarStatus(): Boolean;
  function PreencherDadosNFe(): Boolean;
  function CalcularTributosAprox(pNotaId: Integer): TValorTributos;
  procedure GerarNotaFiscal();
  procedure ValidarNotaFiscal();
  procedure AssinarNotaFiscal();
  procedure TransmitirNotaFiscal();
  procedure SalvarArquivosContigencia();
  procedure ImprimeDanfeNotaFiscal();
  procedure ConfigurarEnvioEmail();
  procedure EnviarEmailNFe(pDestinatario: String);
  procedure EnviarEmailEvento(pTipoEvento, pXMLEvento: String);
  procedure CarregarComponenteNFe();
  procedure ConsultarSituacaoXMLSefaz();
  procedure AtualizarDadosNFe();
  procedure CancelarNFe(pMotivo: String);
  procedure ImprimiEvento(pXMLEvento: string);
  procedure TratarNFeDenegada();

  // Notas Fiscais Inutilizadas
  procedure AbrirQueryNotasInutilizadas();
  procedure FecharQueryNotasInutilizadas();
  procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
  procedure IncluirNotasInutilizadas(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);

  procedure AlterarSelecaoNotasFiscais(pValor: string);
  procedure DesmarcarTodosNotasFiscais();
  procedure EnviarEmailNfeSelecionadas(pDestinatario: String);
  procedure ImprimirNfeSelecionadas();

  // Configuração
  procedure AbrirQueryListaConf;
  procedure FecharQueryListaConf;
  procedure FinalizarCadastroConf(Botao, Acao: string);
  procedure FiltrarQueryConf(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryConf(pAbertura: TParametro);
  function SequencialNFCeSerie(): Integer;
  procedure GravarConfigNFCe;
  procedure CarregarConfigNFCe();

var
  VisualizarXML: String;
  // Querys para Lançar a Auditoria
  QryAnterior, QryNovo: TFDQuery;
  QryItemAnterior, QryItemNovo: TFDQuery;
  vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                           // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassAuditoria, UClassCidade, UClassCFOP, UClassRecebimento, UClassChequeRecebido;

procedure AbrirQueryLista;
begin
  DMNFCe.fdqryLISTA_NFCe.Close;
  DMNFCe.fdqryLISTA_NFCe.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_NFCe.ParamByName('nf_dt_emissao').AsDate := getDate;
  DMNFCe.fdqryLISTA_NFCe.ParamByName('nf_serie').AsInteger := DMNFCe.fdqryTB_NFCE_CONFEMPN_SERIE.AsInteger;
  DMNFCe.fdqryLISTA_NFCe.Open();
end;

procedure FecharQueryLista;
begin
  DMNFCe.fdqryLISTA_NFCe.Close;
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.Commit;
end;

function RetornarQueryPesquisa(pEmitirReceber: String): TFDQuery;
var
  SqlPadrao: String;
begin
  DMNFCe.fdqryPESQUISA_NFCe.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNFCe.fdqryPESQUISA_NFCe);
  DMNFCe.fdqryPESQUISA_NFCe.SQL.Clear;
  DMNFCe.fdqryPESQUISA_NFCe.SQL.Add(SqlPadrao);
  DMNFCe.fdqryPESQUISA_NFCe.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  if (pEmitirReceber <> EmptyStr) then
    DMNFCe.fdqryPESQUISA_NFCe.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pEmitirReceber) + ') ');

  // Se a Query de manutenção estiver ativa não mostrar o registro que está sendo utilizado na tela de pesquisa
  if (DMNFCe.fdqryPESQUISA_NFCe.Active) then
    DMNFCe.fdqryPESQUISA_NFCe.SQL.Add(' and  (tb_nota_fiscal.nf_id <> ' + DMNFCe.fdqryPESQUISA_NFCeNF_ID.AsString + ') ');

  DMNFCe.fdqryPESQUISA_NFCe.SQL.Add(' order by tb_nota_fiscal.nf_id desc ');
  Result := DMNFCe.fdqryPESQUISA_NFCe;
end;

procedure FecharQueryPesquisa;
begin
  DMNFCe.fdqryPESQUISA_NFCe.Close;
end;

procedure FiltrarQueryNotaFiscal(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNFCe.fdqryLISTA_NFCe.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNFCe.fdqryLISTA_NFCe);
  DMNFCe.fdqryLISTA_NFCe.SQL.Clear;
  DMNFCe.fdqryLISTA_NFCe.SQL.Add(SqlPadrao);
  DMNFCe.fdqryLISTA_NFCe.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and  ((tb_natureza_operacao.nop_emitir_receber <> ''R'') ');
  // Mostrar tb as notas sem natureza de operação (causadas por eero inesperado fechando sistma antes da escolha da nat op)
  DMNFCe.fdqryLISTA_NFCe.SQL.Add(' or  (tb_natureza_operacao.nop_emitir_receber is null))');

  if (pStatus <> EmptyStr) then
  begin
    if pStatus = 'T' then
    begin
      DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'')' );
      DMNFCe.fdqryLISTA_NFCe.SQL.Add(' or (tb_nota_fiscal.nf_status = ''E''))' );
    end
    else
      DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_status = ''' + pStatus + ''')' );
  end;

  if (pTipoEmissao <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal_nfe.nfe_forma_emissao = ' + pTipoEmissao + ')' );

  if (pNumero <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumero + ')' );

  if (pNumeroPDV <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_pdv = ' + pNumeroPDV + ')' );

  if (pNatOp <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestinatario <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ''' + pDestinatario + ''')' );

  if (pCliente <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pTipoProd <> EmptyStr) then
  begin
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_id in( select  tb_nota_fiscal_item.nfi_nota_fiscal                              ');
    DMNFCe.fdqryLISTA_NFCe.SQL.Add('                               from tb_nota_fiscal_item                                                 ');
    DMNFCe.fdqryLISTA_NFCe.SQL.Add('                                 left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa)                                                   ');
    DMNFCe.fdqryLISTA_NFCe.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia) ');
    DMNFCe.fdqryLISTA_NFCe.SQL.Add('                               where  (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa)                      ');
    DMNFCe.fdqryLISTA_NFCe.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_tipo_produto = '+QuotedStr(pTipoProd)+')      ');
    if (pChassi <> EmptyStr ) then
      DMNFCe.fdqryLISTA_NFCe.SQL.Add('   and (tb_nota_fiscal_item_veic.nfiv_chassi = '+QuotedStr(pChassi)+')            ');
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' ))');
  end;

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNFCe.fdqryLISTA_NFCe.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMNFCe.fdqryLISTA_NFCe.SQL.Add(' order by tb_nota_fiscal.nf_id desc');
  DMNFCe.fdqryLISTA_NFCe.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassNFCe.AbrirQueryListaItens(pAbertura);

  // Abrir Query Lista Cheques Recebidos
  UClassNFCe.AbrirQueryListaCheques(pAbertura);
  // Abrir Query NFe
  UClassNFCe.AbrirQueryNFe(pAbertura);
  // Abrir Query para manutenção da NFC-e
  DMNFCe.fdqryTB_NFCE.Close;
  DMNFCe.fdqryTB_NFCE.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryTB_NFCE.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
  DMNFCe.fdqryTB_NFCE.Open;

  pAbertura.pString01 := 'NFCE';
  UClassNFCe.AbrirQueryListaRecebimentos(pAbertura);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaNumero: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNFCe.fdqryTB_NFCENF_ID.AsString;
    vNotaNumero := 'NF: ' + DMNFCe.fdqryTB_NFCENF_NUMERO.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais NFe
      UClassNFCe.CalcularValorNotaFiscal(Acao);

      // Se natureza operação da Nota permitir Baixar Estoque
      // Se os produtos não tiveremq acerto de estoque com data maior que a emissao da nota
      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNFCe.fdqryTB_NFCENF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
        UClassNFCe.MovimentarEstoque(Acao);

      if (DMNFCe.fdqryTB_NFCENF_MODELO.AsString = '01') then
        DMNFCe.fdqryTB_NFCENF_STATUS.AsString := 'T';

      // Gravar Nota NFC-e
      if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE.Post;

      // Gravar NFC-e
      if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE_NFE.Post;
      // Comitar e fechar Transação
      if (DMNFCe.fdtrnsNFCe.Active) then
        DMNFCe.fdtrnsNFCe.CommitRetaining;
    end
    else
    if ((Acao = 'V') or (Acao = 'NFCE')) then
    begin
      // Gravar NFC-e
      if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE.Post;

      // Gravar NFE
      if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE_NFE.Post;

      // Comitar e fechar Transação
      if (DMNFCe.fdtrnsNFCe.Active) then
        DMNFCe.fdtrnsNFCe.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir Financeiro Gerado
      UClassNFCe.ExcluiFinanceiro();

      // Excluir Movimentação de Estoque feita pela NFC-e
      UClassNFCe.MovimentarEstoque(Acao);

       // Excluir NFC-e Itens
      UClassNFCe.ExcluirNotaFiscalItem(DMNFCe.fdqryTB_NFCENF_ID.AsInteger);

      // Excluir NFC-e
      DMNFCe.fdqryTB_NFCE_NFE.Delete;

      // Excluir NFC-e
      DMNFCe.fdqryTB_NFCE.Delete;

      // Comitar e fechar Transação
      if (DMNFCe.fdtrnsNFCe.Active) then
        DMNFCe.fdtrnsNFCe.CommitRetaining;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'NFE' then Acao := 'A';
      QryNovo := DMNFCe.fdqryTB_NFCE;
      UClassAuditoria.AuditarQuery('TB_NFCE', 'NFC-e', vNotaID, vNotaNumero, Acao, getNow, QryAnterior, QryNovo, DMNFCe.fdtrnsNFCe, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Bordero Recebimento Itens
      UClassNFCe.ExcluirNotaFiscalItem(DMNFCe.fdqryTB_NFCENF_ID.AsInteger);
      // Excluir Financeiro que já foram gerados
      UClassNFCe.ExcluiFinanceiro();
      // Excluir NFC-e
      DMNFCe.fdqryTB_NFCE_NFE.Delete;
      // Excluir NFC-e
      DMNFCe.fdqryTB_NFCE.Delete;
      if (DMNFCe.fdtrnsNFCe.Active) then
        DMNFCe.fdtrnsNFCe.Commit;
    end
    else
    begin
      if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit]) then
        DMNFCe.fdqryTB_NFCE_NFE.Cancel;
      if (DMNFCe.fdqryTB_NFCE.State in [dsEdit]) then
        DMNFCe.fdqryTB_NFCE.Cancel;
      if (DMNFCe.fdtrnsNFCe.Active) then
        DMNFCe.fdtrnsNFCe.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassNFCe.FecharQueryListaItens;
  // Fechar Query Lista Cheques
  UClassNFCe.FecharQueryListaCheques;
  // Fechar Query Lista Recebimentos
  UClassNFCe.FecharQueryListaRecebimentos;
  // Fechar Query NFE
  DMNFCe.fdqryTB_NFCE_NFE.Close;
  // Fechar Query Manutenção NFC-e
  DMNFCe.fdqryTB_NFCE.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;

  DMNFCe.fdmtbMSG_FISCAIS.Close;
  DMNFCe.ACBrNFe.NotasFiscais.Clear;

  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNFCe.fdtrnsNFCe.StartTransaction;
  DMNFCe.fdqryTB_NFCE.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassNFCe.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNFCe.fdqryTB_NFCE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNFCe.fdqryTB_NFCENF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNFCe.fdqryTB_NFCENF_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NFCE');
    DMNFCe.fdqryTB_NFCENF_NUMERO.AsInteger := RetornaProximoNumeroNF(DMNFCe.fdqryTB_NFCE_CONFEMPN_SERIE.AsInteger);

    // 4 - Preecher os campos chave
    DMNFCe.fdqryTB_NFCENF_CLIENTE.AsInteger := DMNFCe.fdqryTB_NFCE_CONFEMPN_CODIGO_CONSUMIDOR.AsInteger;
    DMNFCe.fdqryTB_NFCENF_STATUS.AsString := 'D';
    DMNFCe.fdqryTB_NFCENF_AMBIENTE.AsInteger := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_AMBIENTE.AsInteger;
    DMNFCe.fdqryTB_NFCENF_ENTRADA_SAIDA.AsString := 'S';
    DMNFCe.fdqryTB_NFCENF_MODELO.AsString := '65';
    DMNFCe.fdqryTB_NFCENF_SERIE.AsString := DMNFCe.fdqryTB_NFCE_CONFEMPN_SERIE.AsString;
    DMNFCe.fdqryTB_NFCENF_FINALIDADE.AsInteger := 1;
    DMNFCe.fdqryTB_NFCENF_DT_LANCAMENTO.AsDateTime := getNow;
    DMNFCe.fdqryTB_NFCENF_DT_EMISSAO.AsDateTime := getDate;
    DMNFCe.fdqryTB_NFCENF_DATA_SAIDA.AsDateTime := getDate;
    DMNFCe.fdqryTB_NFCENF_HORA_SAIDA.AsDateTime := Time;
    DMNFCe.fdqryTB_NFCENF_VOLUME.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_PESO_LIQUIDO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_PESO_BRUTO.AsFloat := 0;

    DMNFCe.fdqryTB_NFCENF_VALOR_BC_ICMS_FRETE.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_ICMS_FRETE.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_PRODUTOS.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_BC_ICMS.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_ICMS.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_BC_ST.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_ST.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_BC_IPI.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_IPI.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_DESPESAS.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_DESCONTO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_TIPO_FRETE.AsInteger := 1; // Frete Padrao FOB - Por conta do Destinatário
    DMNFCe.fdqryTB_NFCENF_VALOR_FRETE.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_SEGURO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;
    // Preencher Financeiro
    DMNFCe.fdqryTB_NFCENF_VALOR_RECEBER_AVISTA.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_RECEBER_APRAZO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE.Post;

    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMNFCe.fdqryTB_NFCE.Edit;

    // 2 - Incluir o novo registro
    DMNFCe.fdqryTB_NFCE_NFE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNFCe.fdqryTB_NFCE_NFENFE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNFCe.fdqryTB_NFCE_NFENFE_NOTAFISCAL.AsInteger := DMNFCe.fdqryTB_NFCENF_ID.AsInteger;
    DMNFCe.fdqryTB_NFCE_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMNFCe.fdqryTB_NFCE_NFENFE_AMBIENTE.AsInteger := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_AMBIENTE.AsInteger;
    DMNFCe.fdqryTB_NFCE_NFENFE_FORMA_EMISSAO.AsInteger := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_FORMA_EMISSAO.AsInteger;

    // 5 - Aplicar um commit não cíclico
    if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_NFE.Post;

    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;

    // 6 - Colocar o Query NFE em modo de edição
    DMNFCe.fdqryTB_NFCE_NFE.Edit;

  end;
  if (Acao = 'A') or (Acao = 'NFE')then
  begin
    // 1 - Abrir o dataset
    UClassNFCe.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNFCe.fdqryTB_NFCE.Edit;
    // 3 - Colocar o Query NFE em modo de edição
    DMNFCe.fdqryTB_NFCE_NFE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNFCe.fdtrnsNFCe;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNFCe.fdqryTB_NFCE.SQL.Text;
    QryAnterior.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassNFCe.AbrirQuery(pAbertura);
  end;
end;

procedure CalcularValorNotaFiscal(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor NFC-e
    DMNFCe.fdqryTB_NFCE.OnCalcFields(DMNFCe.fdqryTB_NFCE);
    // ICMS
    DMNFCe.fdqryTB_NFCENF_VALOR_BC_ICMS.AsCurrency := DMNFCe.fdqryTB_NFCEFC_BC_ICMS.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_ICMS.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_ICMS.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_CRED_ICMS.AsCurrency := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_VALOR_CRED_ICMS.AsCurrency, 2);
    // FCP
    DMNFCe.fdqryTB_NFCENF_VALOR_FCP_ICMS.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_FCP_ICMS.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_FCP_ST.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_FCP_ST.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_FCP_ST_RET.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_FCP_ST_RET.AsCurrency;

    // ICMS Partilha entre UFs
    DMNFCe.fdqryTB_NFCENF_VALOR_FCP.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_FCP.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_ICMS_UF_ORIGEM.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_ICMS_UF_ORIGEM.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_ICMS_UF_DEST.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_ICMS_UF_DEST.AsCurrency;
    // ST
    DMNFCe.fdqryTB_NFCENF_VALOR_BC_ST.AsCurrency := DMNFCe.fdqryTB_NFCEFC_BC_ST.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_ST.AsCurrency := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_VALOR_ST.AsCurrency, 2);
    // IPI
    DMNFCe.fdqryTB_NFCENF_VALOR_BC_IPI.AsCurrency     := DMNFCe.fdqryTB_NFCEFC_TOTAL_PRODUTOS.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_IPI.AsCurrency        := DMNFCe.fdqryTB_NFCEFC_VALOR_IPI.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_IPI_DEVOLV.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_IPI_DEV.AsCurrency;
    // PIS
    DMNFCe.fdqryTB_NFCENF_VALOR_PIS.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_PIS.AsCurrency;
    // COFINS
    DMNFCe.fdqryTB_NFCENF_VALOR_COFINS.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_COFINS.AsCurrency;
    // Total
    DMNFCe.fdqryTB_NFCENF_VALOR_PRODUTOS.AsCurrency := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_TOTAL_PRODUTOS.AsCurrency, 2);
    DMNFCe.fdqryTB_NFCENF_VALOR_DESPESAS.AsCurrency := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_TOTAL_ACREC.AsCurrency, 2);
    DMNFCe.fdqryTB_NFCENF_VALOR_FRETE.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_VALOR_FRETE.AsCurrency, 2);
    DMNFCe.fdqryTB_NFCENF_VALOR_SEGURO.AsCurrency   := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_VALOR_SEGURO.AsCurrency, 2);
    DMNFCe.fdqryTB_NFCENF_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_TOTAL_DESC.AsCurrency, 2);
    DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_TOTAL_NOTA.AsCurrency, 2);

    // Peso
    if (DMNFCe.fdqryTB_NFCENF_ALTERAR_DADOS_VOLUME.AsString <> 'S') then
    begin
      DMNFCe.fdqryTB_NFCENF_PESO_BRUTO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_PESO_BRUTO.AsCurrency, 3);
      DMNFCe.fdqryTB_NFCENF_PESO_LIQUIDO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryTB_NFCEFC_PESO_LIQUIDO.AsCurrency, 3);
    end;

    // Calcular Valor Financeiro NFC-e
    DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL_RECEBER.AsCurrency := DMNFCe.fdqryTB_NFCEFC_TOTAL_RECEBER.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CHEQUE.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL_RECEBIDO.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_TOTAL_RECEBIDO.AsCurrency;
    DMNFCe.fdqryTB_NFCENF_VALOR_RECEBER_APRAZO.AsCurrency := DMNFCe.fdqryTB_NFCEFC_VALOR_RECEBER_APRAZO.AsCurrency;
  end;
end;

function RetornaProximoNumeroNF(pSerie: Integer): Integer;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nfce.nf_numero), 0) + 1 numero ');
    Query.SQL.Add('from tb_nfce                                          ');
    Query.SQL.Add('where                                                 ');
    Query.SQL.Add('  (tb_nfce.nf_empresa = :nf_empresa)                  ');
    Query.SQL.Add('  and (tb_nfce.nf_serie = :nf_serie)                  ');
    Query.SQL.Add('  and (tb_nfce.nf_ambiente = :nf_ambiente)            ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_serie').AsInteger := pSerie;
    Query.ParamByName('nf_ambiente').AsInteger := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_AMBIENTE.AsInteger;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                                         // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO

    vProximoNumero := Query.FieldByName('numero').AsInteger;

   if (DMBase.fdtrnsBase.Active) then
     DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
  Result := vProximoNumero;
end;

procedure AtualizarStatusNotaFiscal(pStatus: String);
begin
  if not(DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
    DMNFCe.fdqryTB_NFCE.Edit;
  DMNFCe.fdqryTB_NFCENF_STATUS.AsString := pStatus;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vUltimaNotaSada: TNFCe;
  vNatOp: TNaturezaOperacao;
begin
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa NFC-e
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
    UClassProduto.ExcluirMovimentacaoEstoqueNF('NFC-e', DMNFCe.fdqryTB_NFCENF_ID.AsInteger, DMNFCe.fdtrnsNFCe);

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMNFCe.fdqryLISTA_NFCE_ITEM.DisableConstraints;
    DMNFCe.fdqryLISTA_NFCE_ITEM.First;
    while not(DMNFCe.fdqryLISTA_NFCE_ITEM.Eof) do
    begin
      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'NFC-e';
        objProdutoMov.PrdmOrigemNumero     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_NOTA_FISCAL.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_QTDE_ESTOQUE.AsFloat;
        objProdutoMov.PrdmDtLancamento     := getNow();
        if (pAcao = 'I') or (pAcao = 'A') then
        begin
          objProdutoMov.PrdmDtMovimento      := DMNFCe.fdqryTB_NFCENF_DT_EMISSAO.AsDateTime;
            objProdutoMov.PrdmTipo             := 'SAI';
            objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A NFC-e: '+ DMNFCe.fdqryTB_NFCENF_NUMERO.AsString +
                                                  ' SERIE: ' + DMNFCe.fdqryTB_NFCENF_SERIE.AsString;

        end;
        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
          // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
            objProdutoMov.PrdmTipo           := 'ENT';
            objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DA NFC-e: '+ DMNFCe.fdqryTB_NFCENF_NUMERO.AsString +
                                                ' SERIE: ' + DMNFCe.fdqryTB_NFCENF_SERIE.AsString
        end;
        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNFCe.fdtrnsNFCe);
      finally
        FreeAndNil(objProdutoMov);
      end;
      DMNFCe.fdqryLISTA_NFCE_ITEM.Next;
    end;
    DMNFCe.fdqryLISTA_NFCE_ITEM.EnableControls;
  end;
end;

function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pGrupoCFOP: Integer; pValorTotal, pAliqCredIcms, pValorCreditoIcms: Currency; pTipoDest, pUF: string): string;
var
  Query: TFDQuery;
  vValorTributos : TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
  vObjNCMTributacao: TNCMTributo;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal);
  if (TGlobal.GetInstance.EmpCrt = 1) then
    vDadosAdicionais := 'DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

  if (TGlobal.GetInstance.EmpCrt = 1) and (pValorCreditoIcms > 0) then
    vDadosAdicionais := vDadosAdicionais + #13 + 'PERMITE O APROVEITAMENTO DO CRÉDITO DE ICMS NO VALOR DE R$' + FormatCurr(',0.00', pValorCreditoIcms) + ' CORRESPONDENTE À ALÍQUOTA DE ' + FormatCurr(',0.00', pAliqCredIcms) + '%, NOS TERMOS DO ART. 23 DA LEI COMPLEMENTAR 123.';




  vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                               ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                               ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' ;

  // Mensagens de acordo com Tabela de Tributos
  DMNFCe.fdmtbMSG_FISCAIS.Open;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select distinct                            ');
    Query.SQL.Add('     tb_nfce_item.nfi_cfop,          ');
    Query.SQL.Add('     tb_nfce_item.nfi_ncm,           ');
    Query.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,  ');
    Query.SQL.Add('     tb_produto_tributo.prdt_grupo_trib     ');
    Query.SQL.Add(' from tb_nfce_item                   ');
    Query.SQL.Add('    left outer join tb_produto_tributo on (tb_nfce_item.nfi_empresa = tb_produto_tributo.prdt_empresa) and (tb_nfce_item.nfi_produto = tb_produto_tributo.prdt_produto) ');
    Query.SQL.Add(' where                                                             ');
    Query.SQL.Add('       (tb_nfce_item.nfi_empresa = :nfi_empresa)            ');
    Query.SQL.Add('    and                                                            ');
    Query.SQL.Add('       (tb_nfce_item.nfi_nota_fiscal = :nfi_nota_fiscal)    ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    Query.First;

    while not(Query.Eof) do
    begin
       // Buscar por tipo de destinatario
       vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(Query.FieldByName('prdt_grupo_trib').AsInteger,
                                                                pGrupoCFOP,
                                                                Query.FieldByName('nfi_ncm').AsString,
                                                                pUF,
                                                                pTipoDest,
                                                                ifthen(Query.FieldByName('prdt_tipo_produto').AsString = '04', 'I', 'C'),
                                                                Query.FieldByName('nfi_cfop').AsString);
       // Nao encontrou bustar todos os destinatarios
       if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
         vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(Query.FieldByName('prdt_grupo_trib').AsInteger,
                                                                pGrupoCFOP,
                                                                Query.FieldByName('nfi_ncm').AsString,
                                                                pUF,
                                                                'T',
                                                                ifthen(Query.FieldByName('prdt_tipo_produto').AsString = '04', 'I', 'C'),
                                                                Query.FieldByName('nfi_cfop').AsString);
      try
        if (vObjNCMTributacao.NcmtNcm <> EmptyStr) and (vObjNCMTributacao.NcmtMsg.NMsgId > 0) and not(DMNFCe.fdmtbMSG_FISCAIS.Locate('MSG_ID', vObjNCMTributacao.NcmtMsg.NMsgId, [])) then
        begin
          DMNFCe.fdmtbMSG_FISCAIS.Insert;
          DMNFCe.fdmtbMSG_FISCAISMSG_ID.AsInteger      := vObjNCMTributacao.NcmtMsg.NMsgId;
          DMNFCe.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString := vObjNCMTributacao.NcmtMsg.NMsgMensagem;
          DMNFCe.fdmtbMSG_FISCAIS.Post;
        end;
      finally
        FreeAndNil(vObjNCMTributacao);
      end;
      Query.Next;
    end;
    Query.Close;

    DMNFCe.fdmtbMSG_FISCAIS.First;
    while not(DMNFCe.fdmtbMSG_FISCAIS.Eof) do
    begin
      vDadosAdicionais := vDadosAdicionais + #13 + DMNFCe.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString;
      DMNFCe.fdmtbMSG_FISCAIS.Next;
    end;
  finally
    FreeAndNil(Query);
    DMNFCe.fdmtbMSG_FISCAIS.Close;
  end;

  // Valores Agrupados por CFOP
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_nfce_item.nfi_cfop,                            ');
    Query.SQL.Add('       sum (tb_nfce_item.nfi_valor_total) as Total_Cfop  ');
    Query.SQL.Add('from tb_nfce_item                                        ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add(' ( tb_nfce_item.nfi_empresa = :nfi_empresa )             ');
    Query.SQL.Add(' and ( tb_nfce_item.nfi_nota_fiscal = :nfi_nota_fiscal ) ');
    Query.SQL.Add('  group by tb_nfce_item.nfi_cfop                         ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL CFOP ' + Query.FieldByName('nfi_cfop').AsString +': '
                         +FormatCurr(',0.00', Query.FieldByName('Total_Cfop').AsCurrency) + '.';

      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vDadosAdicionais;
end;

function RetornarDadosNotaFiscal(pNotaId: integer): TNFCe;
var
  Query: TFDQuery;
  vNotaFiscal: TNFCe;
begin
  vNotaFiscal := TNFCe.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                             ');
    Query.SQL.Add('    tb_nfce.nf_id,                                 ');
    Query.SQL.Add('    tb_nfce.nf_natureza_operacao,                  ');
    Query.SQL.Add('    tb_nfce.nf_modelo,                             ');
    Query.SQL.Add('    tb_nfce.nf_serie,                              ');
    Query.SQL.Add('    tb_nfce.nf_numero,                             ');
    Query.SQL.Add('    tb_nfce.nf_dt_emissao,                         ');
    Query.SQL.Add('    tb_nfce.nf_valor_total,                        ');
    Query.SQL.Add('    tb_nfce_nfe.nfe_chave_acesso                   ');
    Query.SQL.Add('from tb_nfce                                       ');
    Query.SQL.Add('   left outer join tb_natureza_operacao on (tb_nfce.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nfce.nf_natureza_operacao = tb_natureza_operacao.nop_id)');
    Query.SQL.Add('   left outer join tb_nfce_nfe on (tb_nfce.nf_empresa = tb_nfce_nfe.nfe_empresa) and (tb_nfce.nf_id = tb_nfce_nfe.nfe_notafiscal)  ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_nfce.nf_empresa = :nf_empresa)           ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nfce.nf_id = :nf_id)                     ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNotaId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vNotaFiscal.NfId           := Query.FieldByName('nf_id').AsInteger;
      vNotaFiscal.NfNatOp        := UClassNaturezaOperacao.RetornarDadosNatOp(Query.FieldByName('nf_natureza_operacao').AsInteger);
      vNotaFiscal.NfModelo       := Query.FieldByName('nf_modelo').AsString;
      vNotaFiscal.NfSerie        := Query.FieldByName('nf_serie').AsInteger;
      vNotaFiscal.NfNumero       := Query.FieldByName('nf_numero').AsInteger;
      vNotaFiscal.NfDtEmissao    := Query.FieldByName('nf_dt_emissao').AsDateTime;
      vNotaFiscal.NfValorTotal   := Query.FieldByName('nf_valor_total').AsCurrency;
      vNotaFiscal.NfeChaveAcesso := Query.FieldByName('nfe_chave_acesso').AsString;
    end
    else
      vNotaFiscal.FNfId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vNotaFiscal;
end;

function VerificarAcertoEstoque(var msg: string; pNotaFiscal: integer): Boolean;
// Função que verifica se a Nota Recebida Tem algum produto que teve acerto de estoque com data maior que a data de emissão da nota
// Função importante para testar se durante edição da NFC-e pode incluir alterar qtde ou excluir itens
var
  Query: TFDQuery;
begin
  msg := EmptyStr;
  Result := True;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                       ');
    Query.SQL.Add('     tb_nfce_item.nfi_produto,                                                                                                ');
    Query.SQL.Add('     tb_nfce_item.nfi_descricao,                                                                                              ');
    Query.SQL.Add('     tb_nfce.nf_dt_emissao                                                                                                    ');
    Query.SQL.Add(' from tb_nfce                                                                                                                 ');
    Query.SQL.Add('    left outer join tb_nfce on (tb_nfce_item.nfi_empresa = tb_nfce.nf_empresa) and (tb_nfce_item.nfi_nota_fiscal = tb_nfce.nf_id) ');
    Query.SQL.Add(' where                                                                                                                         ');
    Query.SQL.Add('    (                                                                                                                          ');
    Query.SQL.Add('       (tb_nfce_item.nfi_empresa = :nfi_empresa)                                                                               ');
    Query.SQL.Add('    and                                                                                                                        ');
    Query.SQL.Add('       (tb_nfce_item.nfi_nota_fiscal = :nfi_nota_fiscal)                                                                       ');
    Query.SQL.Add('    and                                                                                                                        ');
    Query.SQL.Add('       (tb_nfce_item.nfi_produto in (select first 1                                                                            ');
    Query.SQL.Add('                                                 tb_produto_movimento_nf.pmnf_produto                                          ');
    Query.SQL.Add('                                             from tb_produto_movimento_nf                                                      ');
    Query.SQL.Add('                                             where                                                                             ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_empresa = :nfi_empresa)                       ');
    Query.SQL.Add('                                                and                                                                            ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_produto = tb_nfce_item.nfi_produto)           ');
    Query.SQL.Add('                                                and                                                                            ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_tipo = ''ACE'')                               ');
    Query.SQL.Add('                                                and                                                                            ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_dt_movimento >= tb_nota_fiscal.nf_dt_emissao) ');
    Query.SQL.Add('                                                  order by tb_produto_movimento_nf.pmnf_sequencia desc                         ');
    Query.SQL.Add('                                            )                                                                                  ');
    Query.SQL.Add('        )                                                                                                                      ');
    Query.SQL.Add('    )                                                                                                                          ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    if (Query.RecordCount > 0) then
      msg := 'NFC-e Emitida não pode movimentar estoque. ' + sLineBreak + 'Os produtos abaixo possuem Acerto de estoque com data superior a Data de Emissão da NFC-e:';
    while not(Query.Eof) do
    begin
      msg := msg + sLineBreak + Query.FieldByName('nfi_produto').AsString + ' - ' + Query.FieldByName('nfi_descricao').AsString;
      Result := False;
      Query.Next;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RetornarStatuNotaFiscal(pNota: integer; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                             ');
    Query.SQL.Add('      tb_nfce.nf_status                             ');
    Query.SQL.Add(' from tb_nfce                                       ');
    Query.SQL.Add(' where                                              ');
    Query.SQL.Add('       (tb_nfce.nf_empresa = :nf_empresa)           ');
    Query.SQL.Add('    and                                             ');
    Query.SQL.Add('       (tb_nfce.nf_id = :nf_id)                     ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId ;
    Query.ParamByName('nf_id').AsInteger      := pNota;
    Query.Open();
    Result := Query.FieldByName('nf_status').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
begin
  ACBrUtil.WriteToTXT( PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml',
                        ACBrUtil.ConverteXMLtoUTF8( RetWS ), False, False);
  MyWebBrowser.Navigate(PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml');
end;

// NFC-e Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMNFCe.fdqryLISTA_NFCE_ITEM.Close;
  DMNFCe.fdqryLISTA_NFCE_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_NFCE_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNFCe.fdqryLISTA_NFCE_ITEM.Open();
end;

// NFC-e Itens
procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
begin
  DMNFCe.fdqryLISTA_NFCE_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_NFCE_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNFCe.fdqryLISTA_NFCE_ITEM.Refresh();
end;

procedure FecharQueryListaItens();
begin
  DMNFCe.fdqryLISTA_NFCE_ITEM.Close;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNFCe.fdqryTB_NFCENF_ID.AsString;
    vNotaItem := 'Item: ' + DMNFCe.fdqryTB_NFCE_ITEMNFI_PRODUTO.AsString + ' - ' + DMNFCe.fdqryTB_NFCE_ITEMNFI_DESCRICAO.AsString;
    if (Acao = 'I') then
    begin
      // Calcular totais Bordero
      UClassNFCe.CalcularValorNotaFiscalItem(Acao);

      // Gravar Nota Item
      if (DMNFCe.fdqryTB_NFCE_ITEM.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE_ITEM.Post;
    end
    else
    if (Acao = 'V') or (Acao = 'A') then
    begin
      if (DMNFCe.fdqryTB_NFCE_ITEM.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir NFC-e
      DMNFCe.fdqryTB_NFCE_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMNFCe.fdqryTB_NFCE_ITEM;
      UClassAuditoria.AuditarQuery('TB_NFCE', 'NFC-E ITEM', vNotaID, vNotaItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMNFCe.fdtrnsNFCe, TGlobal.GetInstance.UsuId);
    end;
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNFCe.fdqryTB_NFCE_ITEM.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_ITEM.Cancel;
  end;
  DMNFCe.fdqryTB_NFCE_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMNFCe.fdqryTB_NFCE_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMNFCe.fdqryTB_NFCE_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNFCe.fdqryTB_NFCE_ITEMNFI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_SEQUENCIA.AsInteger := UClassNFCE.SequencialNotaFiscalItem(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CFOP.AsString := pAbertura.pString01;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_STATUS.AsString := pAbertura.pString02;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_COD_DIGITADO.AsString := pAbertura.pString03;

    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsString := '00';
    DMNFCe.fdqryTB_NFCE_ITEMNFI_QUANTIDADE.AsInteger := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_UNITARIO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_TOTAL.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_VALOR.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_ALIQ.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_BC.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_ALIQ.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_VALOR.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_BC.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_ALIQ.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_VALOR.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_IMPOSTOS.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO.AsString := 'S';

    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_INTER.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_PARTILHA.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat := 0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := 0;

    // Abrir Memory Table de Observacoes fiscais
    DMNFCe.fdmtbMSG_FISCAIS.Open;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNFCe.fdqryTB_NFCE_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMNFCe.fdtrnsNFCe;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMNFCe.fdqryTB_NFCE_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;

    // Abrir Memory Table de Observacoes fiscais
    DMNFCe.fdmtbMSG_FISCAIS.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNFCe.fdqryTB_NFCE_ITEM.Close;
  DMNFCe.fdqryTB_NFCE_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryTB_NFCE_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNFCe.fdqryTB_NFCE_ITEM.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
  DMNFCe.fdqryTB_NFCE_ITEM.Open;
end;

procedure IncluirNotaFiscalItem(pObjProduto: TProduto; pQtde: Currency;
  pProdutoDigitado: string);
var
  Query: TFDQuery;
  vProduto: TProduto;
  vParametroAbertura: TParametro;
begin
  // Testando NCM
  if (pObjProduto.PrdProdTributo.PrdtIcmsCsosn = EmptyStr) and (tglobal.GetInstance.EmpCrt = 1) then
    raise Exception.Create('Produto: ' + IntToStr(pObjProduto.PrdID) + ' - ' + pObjProduto.PrdDescricao + sLineBreak +
                           'não possui CSOSN cadastrada.');

  // Inserir Nota Fiscal Item
  vParametroAbertura.pInteger01 := DMNFCe.fdqryTB_NFCENF_ID.AsInteger;

  UClassNFCe.IniciarCadastroItem('I', vParametroAbertura);
  DMNFCe.fdqryTB_NFCE_ITEMNFI_PRODUTO.AsInteger         := pObjProduto.PrdID;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_DESCRICAO.AsString        := pObjProduto.PrdDescricao;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_QUANTIDADE.AsFloat        := pQtde;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_UNITARIO.AsFloat    := pObjProduto.PrdPrecoVenda;

  //  DMNFCe.fdqryTB_NFCE_ITEMNFI_FATOR_CONVERSAO.AsString  := Query.FieldByName('pevi_fator_conversao').AsString;
//  DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_CONVERSAO.AsFloat    := Query.FieldByName('pevi_qtde_conversao').AsFloat;

  if (pObjProduto.PrdUnVenda <> EmptyStr) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_UNIDADE.AsString        := pObjProduto.PrdUNVenda;

  DMNFCe.fdqryTB_NFCE_ITEMNFI_PESO_BRUTO.AsFloat        := pObjProduto.PrdPesoBruto;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_PESO_LIQUIDO.AsFloat      := pObjProduto.PrdPesoLiquido;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_METRAGEM_CUBICA.AsFloat   := pObjProduto.PrdMetragemCubica;

  DMNFCe.fdqryTB_NFCE_ITEMNFI_TIPO_PRODUTO.AsString     := pObjProduto.PrdTipoProduto;

  if (pObjProduto.PrdNCM <> EmptyStr) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_NCM.AsString            := pObjProduto.PrdNCM;

  vProduto := UClassProduto.RetornarDadosProduto(DMNFCe.fdqryTB_NFCE_ITEMNFI_PRODUTO.AsInteger);

  try
    // Tributação Produto
    UClassNFCe.CarregarTributacao('I', vProduto);
  finally
    FreeAndNil(vProduto);
  end;

  UClassNFCe.CalcularValorNotaFiscalItem('I');
  UClassNFCe.FinalizarCadastroItem('CON', 'I');
end;

function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nfce_item.nfi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_nfce_item                                                  ');
    Query.SQL.Add('where                                                              ');
    Query.SQL.Add('  (tb_nfce_item.nfi_empresa = :nfi_empresa) and                    ');
    Query.SQL.Add('  (tb_nfce_item.nfi_nota_fiscal = :nfi_nota_fiscal) ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirNotaFiscalItem(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nfce_item            ');
    Query.SQL.Add(' where (nfi_empresa = :nfi_empresa) and     ');
    Query.SQL.Add('      (nfi_nota_fiscal = :nfi_nota_fiscal)  ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirNotaFiscalCupom(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    // Exclui Cupom
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nfce_cupom           ');
    Query.SQL.Add(' where (nfc_empresa = :nfc_empresa) and     ');
    Query.SQL.Add('      (nfc_nota_fiscal = :nfc_nota_fiscal)  ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularICMSItem();
var
  vBaseICMS: Currency;
begin
  vBaseICMS := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                       - DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
  // Se não calcula impostos não calcula BC
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency := vBaseICMS;
  // Calcular Redução da BC se existir
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC.AsCurrency > 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency := (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency - (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency * DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC.AsCurrency / 100));


  DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency
                                                                                                      * (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);

  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR.AsCurrency < 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR.AsCurrency := 0;

 // Calcular FCP
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency = 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_BC.AsCurrency := 0
  else
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_BC.AsCurrency := DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency;
  end;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_BC.AsCurrency
                                                                                                       * (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency / 100)), 2);
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_VALOR.AsCurrency < 0) then
   DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_VALOR.AsCurrency := 0;
end;

procedure CalcularSTItem();
var
  vBaseICMSST: Currency;
  vValorICMS, vBaseICMS: Currency;
begin
  // Se não for simples nacional valor icms já foi calculado
  // Se for Simples Nacional calcula valor de ICMS para chegar ao valor de ST
  if (TGlobal.GetInstance.EmpCrt <>1) then
    vValorICMS := DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR.AsCurrency
  else
  begin
    vBaseICMS := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                       - DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

    vValorICMS := TGlobal.GetInstance.Arredondar((vBaseICMS * (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsCurrency / 100)), 2);


  end;
  vBaseICMSST := 0;
  // IPI Compõem base de calculo de ST
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsCurrency > 0) then
    vBaseICMSST := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                 - DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                 + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                 + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                 + DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_VALOR.AsCurrency
                                                 + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency), 2);


  // Se não calcula impostos não calcula BC
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsCurrency := vBaseICMSST + (vBaseICMSST * DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_MVA.AsCurrency / 100);

  // Calcular Redução da BC se existir
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC.AsCurrency > 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsCurrency := (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsCurrency - (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsCurrency * DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC.AsCurrency / 100));


  // Calcular ST ((SubTotal * Aliquota ICMS ST / 100)-
  DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsFloat := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsFloat
                                                                        * (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsFloat / 100))
                                                                        - vValorICMS, 2);

  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsCurrency < 0) then
   DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;

  // Calcular FCP ST
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsCurrency = 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_BC.AsCurrency := 0
  else
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_BC.AsCurrency := DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsCurrency;
  end;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_BC.AsCurrency
                                                                                                       * (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsCurrency / 100))
                                                                                                       - DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_VALOR.AsCurrency, 2);
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_VALOR.AsCurrency < 0) then
   DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_VALOR.AsCurrency := 0;

  // Alíquota suportada pelo Consumidor Final (Aliquota ST * Aliq FCP ST)
  DMNFCe.fdqryTB_NFCE_ITEMNFI_PERC_ST.AsCurrency :=DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsCurrency
                                                                          +DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsCurrency;

end;

procedure CalcularPIS;
begin
  // Calcular PIS ((SubTotal + Outras Despezas) * (Aliquota PIS / 100))
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_ALIQ.AsCurrency = 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_BC.AsCurrency := 0
  else
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_BC.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                        - DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                        + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                        + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                        + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
  end;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_BC.AsCurrency
                                                                                                       * (DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_ALIQ.AsCurrency / 100)), 2);

end;

procedure CalcularCOFINS;
begin
  // Calcular COFINS ((SubTotal + Outras Despezas) * (Aliquota COFINS / 100))
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_ALIQ.AsCurrency = 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_BC.AsCurrency := 0
  else
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_BC.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                       - DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                       + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
  end;
  DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_BC.AsCurrency
                                                                                                           * (DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_ALIQ.AsCurrency / 100)), 2);
end;

procedure CalcularPartilhaICMS;
begin
  // Calcular Partilha de ICMS em operações para consumidor Final não contrinbuinte
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_PARTILHA.AsCurrency > 0) then
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                - DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_BC.AsCurrency := DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_VALOR.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ALIQ.AsCurrency / 100)), 2);

    if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency > DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsCurrency) then
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * ((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency - DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency) / 100)), 2)
    else
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  0;

    if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency > 0) then
    begin
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((100 - DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_PARTILHA.AsCurrency) / 100)), 2);
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_PARTILHA.AsCurrency) / 100)), 2)
    end;
  end
  else
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency :=  0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ALIQ.AsCurrency  :=  0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_VALOR.AsCurrency :=  0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  0;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency :=  0;
  end;
end;

procedure CalcularQtdeMovEstoque();
begin
  // Se fator de conversão for Multiplicar
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_FATOR_CONVERSAO.AsString = 'M') then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNFCe.fdqryTB_NFCE_ITEMNFI_QUANTIDADE.AsFloat
                                                                                * DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_CONVERSAO.AsFloat)
  else // Se for Dividir
  if (DMNFCe.fdqryTB_NFCE_ITEMNFI_FATOR_CONVERSAO.AsString = 'D') then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNFCe.fdqryTB_NFCE_ITEMNFI_QUANTIDADE.AsFloat
                                                                                / DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_CONVERSAO.AsFloat)
  else
    DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNFCe.fdqryTB_NFCE_ITEMNFI_QUANTIDADE.AsFloat);

  // Garantir quantidade a baixar no estoque
  if not (DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_ESTOQUE.AsFloat > 0) then
    DMNFCe.fdqryTB_NFCE_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNFCe.fdqryTB_NFCE_ITEMNFI_QUANTIDADE.AsFloat);

end;

procedure CalcularValorNotaFiscalItem(Acao: string);
var
  vBaseICMS: Currency; // Variavel para armazenar BC ICMS Sem redução para Calculo de ST
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_QUANTIDADE.AsFloat * DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_UNITARIO.AsFloat), 2);

    if (DMNFCe.fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    begin
      // Calcular Valores de impostos apenas se não for nota de Complemento
      if not(DMNFCe.fdqryTB_NFCENF_FINALIDADE.AsInteger in [2, 3]) then
      begin
        // Calcular IPI  (SubTotal * AliquotaIPI / 100)
        DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                             * (DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_ALIQ.AsCurrency / 100)), 2);

        // Se Empresa Não for Simples Nacional
        if (TGlobal.GetInstance.EmpCrt <> 1) then
        begin
          if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 70, 90]) then
          begin
            // Calcular ICMS
            UClassNFCe.CalcularICMSItem();
            // Calcula ST
            if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [10, 70, 90]) then
              UClassNFCe.CalcularSTItem();
          end
          else
          if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger = 30) then
          begin
            // Calcula ST
            UClassNFCe.CalcularSTItem();
          end
          else
          begin
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := 0;
          end;
        end
        else
          // Se Empresa for CRT = 1 - Simples Nacional
        if (TGlobal.GetInstance.EmpCrt = 1) then
        begin
          // Se CSOCN 900 calcula ICMS
          if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsString = '900') then
          begin
            // Calcular ICMS
            UClassNFCe.CalcularICMSItem();
            // Calcula ST
            UClassNFCe.CalcularSTItem();
          end
          else
          if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsInteger in [201, 202, 203]) then
            UClassNFCe.CalcularSTItem()
          else
          begin
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_BC.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := 0;
          end;
        end;
        // Partilha ICMS
        UClassNFCe.CalcularPartilhaICMS;
        // PIS
        UClassNFCe.CalcularPIS;
        // COFINS
        UClassNFCe.CalcularCOFINS;
      end;
    end;

    // Soma dos Impostos do Item (ICMS + ST + IPI)
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_IMPOSTOS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                               + DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_VALOR.AsCurrency
                                                                                                               + DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_VALOR.AsCurrency
                                                                                                               + DMNFCe.fdqryTB_NFCE_ITEMNFI_DEV_VALOR_IPI.AsCurrency), 2);
    // Total Item (SubItem + IPI + ST - Desconto + Outras Despezas)
    // vBaseICMS
    DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                              + DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_VALOR.AsCurrency
                                                                                                              + DMNFCe.fdqryTB_NFCE_ITEMNFI_DEV_VALOR_IPI.AsCurrency
                                                                                                              + DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                              + DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_VALOR.AsCurrency
                                                                                                              - DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                              + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                              + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                              + DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

    // Calcular Valor de Crédito de ICMS SN
    if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency > 0) then
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_TOTAL.AsCurrency *
                                                                                    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency / 100;


    // Calcular Qtde que irá movimentar o estoque
    UClassNFCe.CalcularQtdeMovEstoque;

    // Calcular Devolucao
    if (DMNFCe.fdqryTB_NFCE_ITEMNFI_DEV_TOTAL.AsCurrency > 0) then
    begin
      DMNFCe.fdqryTB_NFCE_ITEMNFI_DEV_PERC.AsCurrency := TGlobal.GetInstance.Arredondar((DMNFCe.fdqryTB_NFCE_ITEMNFI_VALOR_TOTAL.AsCurrency * 100 /
                                                                                                             DMNFCe.fdqryTB_NFCE_ITEMNFI_DEV_TOTAL.AsCurrency), 2) ;

      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_DEV_PERC.AsCurrency > 100) then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_DEV_PERC.AsCurrency := 100;
    end;
  end;
end;

procedure TributosComercio(pNatOp: TNaturezaOperacao; pProduto: TProduto; pUFDest, pRegime: String);
var
  vObjEstado: TEstado;
begin
  // Tributação
  if (tglobal.GetInstance.EmpCrt = 1) then
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsString := pProduto.PrdProdTributo.PrdtIcmsCsosn;
    // Buscar CFOP
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CFOP.AsString := UClassCFOP.RetornarCFOP(pNatOp, pProduto, pUFDest);

    if (StrToIntDef(pProduto.PrdProdTributo.PrdtIcmsCsosn, 0) in [201, 202, 203]) then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
      try
        if (vObjEstado.EstICMSAliq > 0) then
          DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
        else
          DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsStAliq;

        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsFloat := pProduto.PrdProdTributo.PrdtIcmsStAliq;
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_MVA.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsMVA;

        if (pRegime = 'C') then
          DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pProduto.PrdProdTributo.PrdtFCPSTAliq
        else
          DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat  := 0;
      finally
        FreeAndNil(vObjEstado);
      end;
    end;
  end
  else
  begin
    // Tributação
    if (pProduto.PrdNCM <> EmptyStr) then
      DMNFCe.fdqryTB_NFCE_ITEMNFI_NCM.AsString            := pProduto.PrdNCM;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CFOP.AsString             := UClassCFOP.RetornarCFOP(pNatOp, pProduto, pUFDest);
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsString         := pProduto.PrdProdTributo.PrdtIcmsCst;

    // Erro se não houver CST
    if (pProduto.PrdProdTributo.PrdtIcmsCst = EmptyStr) and (tglobal.GetInstance.EmpCrt <> 1) then
      raise Exception.Create('Produto: ' + IntToStr(pProduto.PrdID) + ' - ' + pProduto.PrdDescricao + sLineBreak +
                             'não possui CST cadastrada.');

    // ICMS
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ORIGEM.AsString      := pProduto.PrdProdTributo.PrdtIcmsOrigem;

    // Tributados
    if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 70, 90]) then
    begin
      if (pUFDest <> TGlobal.GetInstance.EstSigla) then
      begin
        vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
        try
          // Se calcula FCI
          if (StrToIntDef(pProduto.PrdProdTributo.PrdtIcmsOrigem, 0) in [1, 2, 3, 8])  then
          begin
            DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := 4;
          end
          else
          begin
            if (vObjEstado.EstICMSAliq > 0) then
              DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
            else
              DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;
          end;
          if (pRegime = 'C') and (DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat > 0) then
          begin
            DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := vObjEstado.EstFCPAliq;
            // Importante pasa aliquota FCP ST ser a do cadastro de ESTADO
            pProduto.PrdProdTributo.PrdtFCPSTAliq := vObjEstado.EstFCPAliq;
          end;
        finally
          FreeAndNil(vObjEstado);
        end;
      end
      else
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;

      // FCP
      if (pRegime = 'C') then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := pProduto.PrdProdTributo.PrdtFCPAliq
      else
        DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := 0;

      // Só tem Reducao de BC se for cst 20 ou 70
      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [20, 70]) then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsRedBC;

      // Só tem aliquota de ST se for cst 10 ou 70
      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 70, 90]) then
      begin
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsStAliq;
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_MVA.AsFloat         := pProduto.PrdProdTributo.PrdtIcmsMVA;
        if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [70]) then
          DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC.AsFloat := pProduto.PrdProdTributo.PrdtIcmsStRedBC;
        if (pRegime = 'C') then
          DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pProduto.PrdProdTributo.PrdtFCPSTAliq
        else
          DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat  := 0;
      end;
    end;
  end;
end;

procedure TributosIndustria(pObjNCMTributacao: TNCMTributo; pProduto: TProduto; pRegime: String);
begin
  // Se CRT 1 - SIMPLES NACIONAL
  if (tglobal.GetInstance.EmpCrt = 1) then
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsString  := pObjNCMTributacao.NcmtIcmsCsosn;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;

    if (StrToIntDef(pObjNCMTributacao.NcmtIcmsCsosn, 0) in [201, 202, 203]) or (StrToIntDef(pObjNCMTributacao.NcmtIcmsCsosn, 0) = 900) then
    begin
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := pObjNCMTributacao.NcmtIcmsStAliq;
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsFloat   := pObjNCMTributacao.NcmtIcmsStAliq;
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_MVA.AsFloat       := pObjNCMTributacao.NcmtIcmsSTMVA;
      if (pRegime = 'C') then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq
      else
        DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat  := 0;
    end;
  end
  else
  begin
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsString    := pObjNCMTributacao.NcmtIcmsCst;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;
    // Tributados
    if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsString <> EmptyStr) and (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 70, 90]) then
    begin
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat    := pObjNCMTributacao.NcmtIcmsAliq;

      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [20, 70, 90]) then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsRedBc;
      // dentro do estado Só tem aliquota de ST se for cst 10 ou 70
      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 70, 90]) then
      begin
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsFloat := pObjNCMTributacao.NcmtIcmsStAliq;
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_MVA.AsFloat     := pObjNCMTributacao.NcmtIcmsStMva;
        if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [70, 90]) then
          DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsStRedBc;

        if (pRegime = 'C') then
          DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq
        else
          DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := 0;

      end;
      // Recebe Aliq FCP
      if (pRegime = 'C') then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := pObjNCMTributacao.NcmtFCPAliq
      else
        DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := 0;
    end;
    if not(DMNFCe.fdmtbMSG_FISCAIS.Active) then
      DMNFCe.fdmtbMSG_FISCAIS.Open;
    // Adicionar Mensagens Fiscais
    if not(DMNFCe.fdmtbMSG_FISCAIS.Locate('MSG_ID', pObjNCMTributacao.NcmtMsg.NMsgId, [])) then
    begin
      //o q acontece se existir
      DMNFCe.fdmtbMSG_FISCAIS.Insert;
      DMNFCe.fdmtbMSG_FISCAISMSG_ID.AsInteger      := pObjNCMTributacao.NcmtMsg.NMsgId;
      DMNFCe.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString := pObjNCMTributacao.NcmtMsg.NMsgMensagem;
      DMNFCe.fdmtbMSG_FISCAIS.Post;
    end;
  end;
end;

procedure CarregarTributacao(pAcao: string; pProduto: TProduto);
var
  vObjNCMTributacao: TNCMTributo;
  vObjCliente: TCliente;
  vObjNatOp: TNaturezaOperacao;
  vUFDestinatario, vTipoProd, vRegime: string;
  vGrupoTrib, vEstadoID: Integer;
  vObjEstado: TEstado;
begin
  vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNFCe.fdqryTB_NFCENF_NATUREZA_OPERACAO.AsInteger);
  try
    if (vObjNatOp.NopDestinatarioRemetente = 'C') then
    begin
      try
        vObjCliente := UClassCliente.RetornarDadosCliente(DMNFCe.fdqryTB_NFCENF_CLIENTE.AsInteger);
        vUFDestinatario := vObjCliente.CliCidade.CidUF;
        vEstadoID := vObjCliente.CliCidade.CidEstado;
        vRegime := vObjCliente.CliRegime;
      finally
        FreeAndNil(vObjCliente);
      end;
    end;

    // Impostos do produto
    // ICMS
    DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ORIGEM.AsString := pProduto.PrdProdTributo.PrdtIcmsOrigem;

    if (pProduto.PrdProdTributo.PrdtTipoProduto = '00') then
      vTipoProd := 'C'
    else
    if (pProduto.PrdProdTributo.PrdtTipoProduto = '04') then
      vTipoProd := 'I'
    else
      vTipoProd := 'T';

    vGrupoTrib := pProduto.PrdProdTributo.PrdtGrupoTrib;
     // Buscar tributação do ncm
    // Tributação por Regime Dest e tipo Produto Especifico
    if (vGrupoTrib > 0) then
    begin
      vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNFCe.fdqryTB_NFCE_ITEMNFI_NCM.AsString, vUFDestinatario, vRegime, vTipoProd);
      // Tributação por Regime Dest especico e todos tipo Produto
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNFCe.fdqryTB_NFCE_ITEMNFI_NCM.AsString, vUFDestinatario, vRegime, 'T');
      // Tributação por todos Regime Dest e tipo Produto especico
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNFCe.fdqryTB_NFCE_ITEMNFI_NCM.AsString, vUFDestinatario, 'T', vTipoProd);
      // Tributação por todos Regime Dest e todos Produto especico
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNFCe.fdqryTB_NFCE_ITEMNFI_NCM.AsString, vUFDestinatario);
    end;
    try
      // Tributação de Industria (Busca das Transações Fiscais)
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'I') then
      begin
        // Não existe Tributação cadastrada
        if not(Assigned(vObjNCMTributacao)) or (vObjNCMTributacao.NcmtNcm = EmptyStr) then
          raise Exception.Create('Não existe tributação cadastrada para esta Operação ' + sLineBreak +
                                 'PRODUTO: ' + DMNFCe.fdqryTB_NFCE_ITEMNFI_PRODUTO.AsString + ' - ' + DMNFCe.fdqryTB_NFCE_ITEMNFI_DESCRICAO.AsString + sLineBreak +
                                 'NCM: ' + DMNFCe.fdqryTB_NFCE_ITEMNFI_NCM.AsString + sLineBreak +
                                 'UF: ' + vUFDestinatario);
        UClassNFCe.TributosIndustria(vObjNCMTributacao, pProduto, vRegime);
      end
      else
      begin
        // Se for Comercio e Não Tiver Tributação cadastrada preenche com dados do cadastro do Produto e converte CFOP
        if Assigned(vObjNCMTributacao) and (vObjNCMTributacao.NcmtNcm <> EmptyStr) then
          UClassNFCe.TributosIndustria(vObjNCMTributacao, pProduto, vRegime)
        else
          UClassNFCe.TributosComercio(vObjNatOp, pProduto, vUFDestinatario, vRegime);
      end;
    finally
      if Assigned(vObjNCMTributacao) then
        FreeAndNil(vObjNCMTributacao);
    end;

    // Se CRT 1 - SIMPLES NACIONAL
    if (tglobal.GetInstance.EmpCrt = 1) then
    begin
      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsInteger in [201, 202, 203])
          or (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsInteger = 500)
          or (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsInteger = 900)
      then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_CEST.AsString := pProduto.PrdProdTributo.PrdtCest;


      // Aliquota de Crédito ICMS SN
      if ((DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsInteger in [101, 201]) or
         (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsInteger = 900)) and
         ((DMNFCe.fdqryTB_NFCE_ITEMNFI_CFOP.AsString <> '5902') and (DMNFCe.fdqryTB_NFCE_ITEMNFI_CFOP.AsString <> '6902'))
      then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := vObjNatOp.NopAliqCreditoIcms
      else
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := 0;
    end
    else
    begin
      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 60, 70, 90]) then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_CEST.AsString := pProduto.PrdProdTributo.PrdtCest;
    end;
  finally
    FreeAndNil(vObjNatOp);
  end;

    // IPI
  if (DMNFCe.fdqryTB_NFCENF_ENTRADA_SAIDA.AsString = 'S') then
  begin
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '0') then
      DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_CST.AsString :=  '5' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '4') then
      DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_CST.AsString :=  '9' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
      DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_CST.AsString :=  pProduto.PrdProdTributo.PrdtIpiCst;

    DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtIpiAliq;
    // PIS
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_CST.AsString := pProduto.PrdProdTributo.PrdtPisCstSai;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtPisAliqSai;
    // CONFINS
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_CST.AsString := pProduto.PrdProdTributo.PrdtConfinsCstSai;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtConfinsAliqSai;
  end
  else
  begin
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '5') then
      DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_CST.AsString :=  '0' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '9') then
      DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_CST.AsString :=  '4' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
      DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_CST.AsString :=  pProduto.PrdProdTributo.PrdtIpiCst;

    DMNFCe.fdqryTB_NFCE_ITEMNFI_IPI_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtIpiAliq;
    // PIS
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_CST.AsString := pProduto.PrdProdTributo.PrdtPisCstEnt;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_PIS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtPisAliqEnt;
    // CONFINS
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_CST.AsString := pProduto.PrdProdTributo.PrdtConfinsCstEnt;
    DMNFCe.fdqryTB_NFCE_ITEMNFI_CONFINS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtConfinsAliqEnt;
  end;

  // Se For operação Inter Estadual
  if (vUFDestinatario <> TGlobal.GetInstance.EstSigla) and (vRegime = 'C') and (DMNFCe.fdqryTB_NFCENF_ENTRADA_SAIDA.AsString = 'S')
    and (((tglobal.GetInstance.EmpCrt = 1) and (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CST.AsString <> '41')) or
         ((tglobal.GetInstance.EmpCrt <> 1) and (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN.AsString <> '300'))) then
  begin
    vObjEstado := UClassCidade.RetornaDadosEstado(vEstadoID);
    try
      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_PARTILHA.AsCurrency      := TGlobal.GetInstance.EmpnICMSPartilhaUfDest;
      // Se tiver Aliquota de ICMS usa ela na Aliquota InterEstadual, se não pega a do cadastro de Estado
      if (DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsCurrency > 0) then
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency  := DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ.AsCurrency
      else
        DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency  := vObjEstado.EstICMSAliq;

      DMNFCe.fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency  := vObjEstado.EstICMSAliqConsFinal;

      // FCP informado no campo da UF destino
      DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ALIQ.AsCurrency  := DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency;
      DMNFCe.fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency := 0;

    finally
      FreeAndNil(vObjEstado);
    end;
  end;

  UClassNFCe.CalcularValorNotaFiscalItem(pAcao);
end;

// Financeiro
// Cheques
procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure AtualizarQueryListaCheques(pAberturaItem: TParametro);
begin
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.Refresh();
end;

procedure FecharQueryListaCheques();
begin
  DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

// Recebimentos
procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMNFCe.fdqryLISTA_RECEBIMENTO.Close();
  DMNFCe.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_RECEBIMENTO.ParamByName('origem').AsString       := pAberturaItem.pString01;
  DMNFCe.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger   := pAberturaItem.pInteger01;
  DMNFCe.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure AtualizarQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMNFCe.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_RECEBIMENTO.ParamByName('origem').AsString       := pAberturaItem.pString01;
  DMNFCe.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger   := pAberturaItem.pInteger01;
  DMNFCe.fdqryLISTA_RECEBIMENTO.Refresh();
end;

procedure FecharQueryListaRecebimentos();
begin
   DMNFCe.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure GerarFinanceiro();
var
  vObjTipoMoedaSistemaS: Array of TEspecieMoeda;
  i : Integer;
begin
  // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema N
  i := 0;
  if (DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda := 'DN';
    vObjTipoMoedaSistemaS[i].EspValor := DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
    i := i + 1;
  end;
  if (DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CC';
    vObjTipoMoedaSistemaS[i].EspValor := DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CARTAO.AsCurrency;
    i := i + 1;
  end;
  if (DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CHEQUE.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CH';
    vObjTipoMoedaSistemaS[i].EspValor := DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    i := i + 1;
  end;

  // Gerar Recebimentos
  UClassRecebimento.GerarRecebimentos(DMNFCe.fdqryTB_NFCENF_FORMA_PAGTO.AsInteger,
                                      DMNFCe.fdqryTB_NFCENF_ID.AsInteger,
                                      DMNFCe.fdqryTB_NFCENF_CLIENTE.AsInteger,
                                      0,
                                      'NFC-e',
                                      DMNFCe.fdqryTB_NFCENF_NUMERO.AsString,
                                      'INCLUSÃO DO RECEBIMENTO PELA NFC-e NUMERO:' + DMNFCe.fdqryTB_NFCENF_NUMERO.AsString,
                                      'S',
                                      vObjTipoMoedaSistemaS,
                                      DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL.AsFloat,
                                      DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL_RECEBIDO.AsFloat,
                                      0,
                                      DMNFCe.fdtrnsNFCe);
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMNFCe.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      UClassRecebimento.ExcluirRecebimentosGerados('NFC-e',
                                                   DMNFCe.fdqryTB_NFCENF_ID.AsInteger,
                                                   DMNFCe.fdtrnsNFCe);

    // Excluir Cheques
    if (DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        UClassChequeRecebido.ExcluirChequeRecebidoItem(DMNFCe.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMNFCe.fdtrnsNFCe);
        DMNFCe.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
      end;
    end;
    // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
    if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
    begin
      DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
      DMNFCe.fdqryTB_NFCENF_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    end;
  except
    on E: Exception do
    begin
      DMNFCe.fdtrnsNFCe.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

// NFC-e
procedure AbrirQueryNFE(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da NFC-e
  DMNFCe.fdqryTB_NFCE_NFE.Close;
  DMNFCe.fdqryTB_NFCE_NFE.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryTB_NFCE_NFE.ParamByName('nfe_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNFCe.fdqryTB_NFCE_NFE.Open;
end;

function ConfigurarComponenteNFE: Boolean;
var
  ok: Boolean;
begin
   Result := False;
  try
    if not(DirectoryExists(DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString)) then
      raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

    DMNFCe.ACBrNFe.Configuracoes.Certificados.VerificarValidade := True;

    // Repassa Dados para componente AcBrNFe
    DMNFCe.ACBrNFe.Configuracoes.Certificados.ArquivoPFX := TGlobal.GetInstance.EmpnCertificadoCaminho;
    DMNFCe.ACBrNFe.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    DMNFCe.ACBrNFe.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;
    // Geral
    DMNFCe.ACBrNFe.Configuracoes.Geral.ModeloDF             := moNFCe;
    DMNFCe.ACBrNFe.Configuracoes.Geral.VersaoDF             := ve400;
    DMNFCe.ACBrNFe.Configuracoes.Geral.VersaoQRCode         := veqr200;

    DMNFCe.ACBrNFe.Configuracoes.Geral.IdCSC                := DMNFCe.fdqryTB_NFCE_CONFEMPN_ID_CSC.AsString;;
    DMNFCe.ACBrNFe.Configuracoes.Geral.CSC                  := DMNFCe.fdqryTB_NFCE_CONFEMPN_CSC.AsString;

    DMNFCe.ACBrNFe.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_FORMA_EMISSAO.AsString);
    DMNFCe.ACBrNFe.Configuracoes.Geral.Salvar                := (DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_SALVAR_RESPOSTA.AsString = 'S');

    DMNFCe.ACBrNFe.Configuracoes.Geral.AtualizarXMLCancelado := True;
    DMNFCe.ACBrNFe.Configuracoes.Geral.ExibirErroSchema      := True;
    DMNFCe.ACBrNFe.Configuracoes.Geral.CamposFatObrigatorios := (DMNFCe.fdqryTB_NFCE_CONFEMPN_CAMPOS_FAT_OBRIG.AsString = 'S');

    // WebServices
    DMNFCe.ACBrNFe.Configuracoes.WebServices.UF             := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_UF.AsString;
    DMNFCe.ACBrNFe.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_AMBIENTE.AsString);

    DMNFCe.ACBrNFe.Configuracoes.WebServices.Visualizar     := False;
    DMNFCe.ACBrNFe.Configuracoes.WebServices.ProxyHost      := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_PROXY_HOST.AsString;
    DMNFCe.ACBrNFe.Configuracoes.WebServices.ProxyPort      := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_PROXY_PORTA.AsString;
    DMNFCe.ACBrNFe.Configuracoes.WebServices.ProxyUser      := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_PROXY_USUARIO.AsString;
    DMNFCe.ACBrNFe.Configuracoes.WebServices.ProxyPass      := DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_PROXY_SENHA.AsString;
    DMNFCe.ACBrNFe.Configuracoes.WebServices.Salvar         := True;

    if (UpperCase(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE.AsString) = UpperCase('LT_all')) then
      DMNFCe.ACBrNFe.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE.AsString) = UpperCase('LT_SSHv2')) then
      DMNFCe.ACBrNFe.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE.AsString) = UpperCase('LT_SSLv2')) then
      DMNFCe.ACBrNFe.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE.AsString) = UpperCase('LT_SSLv3')) then
      DMNFCe.ACBrNFe.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE.AsString) = UpperCase('LT_TLSv1')) then
      DMNFCe.ACBrNFe.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE.AsString) = UpperCase('LT_TLSv1_1')) then
      DMNFCe.ACBrNFe.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE.AsString) = UpperCase('LT_TLSv1_2')) then
      DMNFCe.ACBrNFe.Configuracoes.WebServices.SSLType := LT_TLSv1_2;

    with DMNFCe.ACBrNFe.Configuracoes.Arquivos do
    begin
      SalvarApenasNFeProcessadas := True;
      Salvar             := True;
      SepararPorMes      := True;
      AdicionarLiteral   := True;
      EmissaoPathNFe     := True;
      SalvarEvento       := True;
      SepararPorCNPJ     := False;
      SepararPorModelo   := False;
      PathSalvar         := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\XML\LOG';
      PathSchemas        := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_SCHEMA.AsString;
      PathNFe            := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\XML\NFCE\';
      PathInu            := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\XML\NFCE\';
      PathEvento         := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\XML\NFCE\';
    end;

    // tempo de retorno
    DMNFCe.ACBrNFe.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
    DMNFCe.ACBrNFe.Configuracoes.WebServices.AguardarConsultaRet := 4000;

    // Danfe
    if (DMNFCe.ACBrNFe.DANFE <> nil) then
    begin
      // Danfe Retrato
      DMNFCe.ACBrNFe.DANFE.TipoDANFE := StrToTpImp(ok, '4');

      // Mostrar Preview ao transmitir a NFe
      DMNFCe.ACBrNFeDANFEFast.MostraPreview := (DMNFCe.fdqryTB_NFCE_CONFEMPN_NFE_PREVIEW.AsString <> 'N');

      if (DMNFCe.fdqryTB_NFCE_CONFEMPN_NFE_NR_VIAS.AsInteger > 0) then
        DMNFCe.ACBrNFeDANFEFast.NumCopias := DMNFCe.fdqryTB_NFCE_CONFEMPN_NFE_NR_VIAS.AsInteger
      else
        DMNFCe.ACBrNFeDANFEFast.NumCopias := 1;

      DMNFCe.ACBrNFeDANFEFast.ExibeResumoCanhoto := True;

      // Logo
      DMNFCe.ACBrNFeDANFEFast.Logo    := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_LOGO.AsString;
      DMNFCe.ACBrNFeDANFEFast.PathPDF := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\PDF\';
      DMNFCe.ACBrNFeDANFEFast.FastFile := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\Report\DANFeNFCe.fr3';
      DMNFCe.ACBrNFeDANFEFast.FastFileEvento := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\Report\EVENTOS.fr3';

      if (not (DirectoryExists(DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\PDF\'))) then
        CreateDir(DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\PDF\');
    end;

    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function VerificarStatus(): Boolean;
var
  vDestinatario: TStringList;
  vMensagem: String;
begin
  if ((TDate(DMNFCe.ACBrNFe.SSL.CertDataVenc) - getDate) < 45) then
  begin
    Application.CreateForm(TFrmAvisoCertificado, FrmAvisoCertificado);
    try
      FrmAvisoCertificado.ShowModal;
      // Enviar E-mail
      vMensagem := 'Certificado Vencendo dia: ' + FormatDateTime('dd/mm/yyyy', DMNFCe.ACBrNFe.SSL.CertDataVenc) + #13 +
                   'Razão Social: ' + Tglobal.GetInstance.EmpRazao_social + #13 +
                   'Fantasia: ' + TGlobal.GetInstance.EmpFantasia + #13 +
                   'Telefone: ' + TGlobal.GetInstance.EmpTelefone + ' Email: ' + TGlobal.GetInstance.EmpEmail;
      vDestinatario := TStringList.Create;
      try
        vDestinatario.Add('parmasoft@parmasoft.com.br');

        TGlobal.GetInstance.EnviarEmail('smtp.gmail.com', 'controlenfeparmasoft@gmail.com', 'PARMA123', 'VENCIMENTO CERTIFICADO DE CLIENTE',
                                        vMensagem, 465, 10000, nil, vDestinatario);

      finally
        FreeAndNil(vDestinatario);
      end;

    finally
      FreeAndNil(FrmAvisoCertificado);
    end;
  end;
  Result := DMNFCe.ACBrNFe.WebServices.StatusServico.Executar;
end;

function PreencherDadosNFe(): Boolean;
var
  ok, vOpInterEstadual: Boolean;
  ObjCliente: TCliente;
  ObjNaturezaOperacao: TNaturezaOperacao;
  ObjFormaPagto: TFormaPagto;
  vSeqItens: Integer;
  vQtdeItens, vSeqParcela: Integer;
  vAberturaVeiculo: TParametro;
  vDadosAdicionais, vCodigoEAN: string;
  vDesconto: Currency;
  vTipoDest, vUFDest, vGrupoCFOP: string;
begin
  vDesconto := 0;
  vSeqParcela := 0;
  Result := False;
  try
    DMNFCe.ACBrNFe.NotasFiscais.Clear;

    // Garantir que a Nota vai receber a Forma de emissão configurada na empresa
    // Gravar o caminho do XML
    if not(DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_NFE.Edit;
        DMNFCe.fdqryTB_NFCE_NFENFE_FORMA_EMISSAO.AsInteger := DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_FORMA_EMISSAO.AsInteger;
      DMNFCe.fdqryTB_NFCE_NFE.Post;

    with DMNFCe.ACBrNFe.NotasFiscais.Add.NFe do
    begin
      Ide.verProc   := '1.0';
      Ide.cNF       := DMNFCe.fdqryTB_NFCENF_NUMERO.AsInteger;
      Ide.natOp     := 'VENDA';
      Ide.indPag    := ipVista;
      Ide.modelo    := 65;
      Ide.serie     := DMNFCe.fdqryTB_NFCENF_SERIE.AsInteger;
      Ide.nNF       := DMNFCe.fdqryTB_NFCENF_NUMERO.AsInteger;
      Ide.dEmi      := now;
      Ide.dSaiEnt   := now;
      Ide.hSaiEnt   := now;
      Ide.tpNF      := tnSaida;
      Ide.tpEmis    := TpcnTipoEmissao(DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_FORMA_EMISSAO.AsInteger);
      Ide.tpAmb     := StrToTpAmb(ok, DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_AMBIENTE.AsString);
      Ide.cUF       := UFtoCUF(DMNFCe.fdqryTB_NFCE_CONFEMPN_WS_UF.AsString);

      if ((TGlobal.GetInstance.CidCodigoMunicipio = EmptyStr) or (Length(TGlobal.GetInstance.CidCodigoMunicipio) <> 7)) then
        raise Exception.Create('Código Município do Emitente inválido. VERIFIQUE!');
      Ide.cMunFG := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);

      Ide.finNFe    := StrToFinNFe(ok, DMNFCe.fdqryTB_NFCENF_FINALIDADE.AsString);
      Ide.tpImp     := tiNFCe;
      Ide.indFinal  := cfConsumidorFinal;
      Ide.indPres   := pcPresencial;

      // Dados do Emitente
      // -----------------------------------------------------------------------------------------------------------------
      Emit.CRT               := StrToCRT(ok, IntToStr(TGlobal.GetInstance.EmpCrt));
      Emit.CNPJCPF           := TGlobal.GetInstance.EmpCnpj;
      Emit.IE                := TGlobal.GetInstance.EmpIe;
      Emit.xNome             := TGlobal.GetInstance.EmpRazao_social;
      Emit.xFant             := TGlobal.GetInstance.EmpFantasia;
      Emit.EnderEmit.xLgr    := TGlobal.GetInstance.EmpEndereco;
      Emit.EnderEmit.nro     := TGlobal.GetInstance.EmpNumero;
      Emit.EnderEmit.xCpl    := TGlobal.GetInstance.EmpComplemento;
      Emit.EnderEmit.xBairro := TGlobal.GetInstance.EmpBairro;
      Emit.EnderEmit.cMun    := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);
      Emit.EnderEmit.xMun    := TGlobal.GetInstance.CidNome;
      Emit.EnderEmit.UF      := TGlobal.GetInstance.EstSigla;
      Emit.EnderEmit.CEP     := StrToInt(TGlobal.GetInstance.EmpCep);
      Emit.EnderEmit.fone    := TGlobal.GetInstance.EmpTelefone;
      Emit.EnderEmit.cPais   := 1058;
      Emit.EnderEmit.xPais   := 'BRASIL';

      Dest.CNPJCPF           := '04757349637';
      Dest.ISUF              := '';
      Dest.xNome             := 'ADRIANO RUFINO DURIGUETTO';
      Dest.EnderDest.Fone    := '3235327797';
      Dest.EnderDest.CEP     := 36506222;
      Dest.EnderDest.xLgr    := 'RUA D';
      Dest.EnderDest.nro     := '109';
      Dest.EnderDest.xCpl    := '';
      Dest.EnderDest.xBairro := 'COHAB';
      Dest.EnderDest.cMun    := 3169901;
      Dest.EnderDest.xMun    := 'UBA';
      Dest.EnderDest.UF      := 'MG';
      Dest.EnderDest.cPais   := 1058;
      Dest.EnderDest.xPais   := 'BRASIL';

      // 4 - Ítens da NFe
      // ---------------------------------------------------------------------------
      vSeqItens := 0;
      DMNFCe.fdqryLISTA_NFCE_ITEM.FetchAll;
      vQtdeItens := DMNFCe.fdqryLISTA_NFCE_ITEM.RecordCount;

      DMNFCe.fdqryLISTA_NFCE_ITEM.First;
      while not(DMNFCe.fdqryLISTA_NFCE_ITEM.Eof) do
      begin
        Inc(vSeqItens);

        with Det.Add do
        begin
          Prod.nItem    := vSeqItens;
          // Validar e informar cod barras
          if (ValidarGTIN(DMNFCe.fdqryLISTA_NFCE_ITEMPRD_COD_BARRAS.AsString) = EmptyStr) then
          begin
            Prod.cEAN := DMNFCe.fdqryLISTA_NFCE_ITEMPRD_COD_BARRAS.AsString;
            Prod.cEANTrib := DMNFCe.fdqryLISTA_NFCE_ITEMPRD_COD_BARRAS.AsString;
          end
          else
          begin
            if (DMNFCe.fdqryLISTA_NFCE_ITEMPRD_COD_BARRAS.AsString <> EmptyStr) then
            begin
              vCodigoEAN := TGlobal.GetInstance.PreencherEspacoEsquerda(DMNFCe.fdqryLISTA_NFCE_ITEMPRD_COD_BARRAS.AsString, '0', 13);
              vCodigoEAN := vCodigoEAN + EAN13_DV(vCodigoEAN);
              if (ValidarGTIN(vCodigoEAN) = EmptyStr) then
              begin
                Prod.cEAN := vCodigoEAN;
                Prod.cEANTrib := vCodigoEAN;
              end
              else
                Prod.cEAN     := 'SEM GTIN';
            end
            else
            begin
              Prod.cEAN     := 'SEM GTIN';
              Prod.cEANTrib := 'SEM GTIN';
            end;
          end;
          Prod.cEANTrib := Prod.cEAN;

          Prod.cProd    := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PRODUTO.AsString;
          Prod.xProd    := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_DESCRICAO.AsString;
          if (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_NCM.AsString <> EmptyStr) then
            Prod.NCM      := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_NCM.AsString;
          Prod.CFOP     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CFOP.AsString;
          Prod.uCom     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_UNIDADE.AsString;
          Prod.qCom     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_QUANTIDADE.AsFloat;
          Prod.vUnCom   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_UNITARIO.AsFloat;
          Prod.vProd    := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;
          Prod.uTrib    := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_UNIDADE.AsString;
          Prod.qTrib    := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_QUANTIDADE.AsFloat;
          Prod.vUnTrib  := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_UNITARIO.AsFloat;
          Prod.vDesc    := TGlobal.GetInstance.Arredondar(DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_DESCONTO.AsFloat, 2);
          // Outras Despezas Item +  o Valor de outras despezas / Qtde Itens
          Prod.vOutro   := (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_DESPESAS.AsFloat);
          // Dividindo o Valor de frete entre os itens
          Prod.vFrete   := (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_FRETE.AsFloat);
          // Dividindo o Valor de seguro entre os itens
          Prod.vSeg     := (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_SEGURO.AsFloat);
          // Cest
          if (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CEST.AsString <> EmptyStr) then
            Prod.CEST := (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CEST.AsString);

          // Número pedido
          if (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PEDIDO.AsString <> EmptyStr) then
          begin
            Prod.xPed := (Trim(DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PEDIDO.AsString));
            Prod.nItemPed := (Trim(DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PEDIDO_ITEM.AsString));
          end;

          vDesconto := vDesconto + Prod.vDesc;

          with Imposto do
          begin

            // ICMS
            ICMS.orig        := StrToOrig(ok, DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ORIGEM.AsString);
            // Se CRT = 1 - SIMPLES NACIONAL
            if (TGlobal.GetInstance.EmpCrt = 1) then
            begin
              ICMS.CSOSN       := StrToCSOSNIcms(ok, DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_CSOSN.AsString);
              ICMS.pCredSN     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_CRED_ALIQ.AsFloat;
              ICMS.vCredICMSSN := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_CRED_VALOR.AsFloat;
            end
            // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL
            else
            begin
              ICMS.CST         := StrToCSTICMS(ok, DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_CST.AsString);
              ICMS.pCredSN       := 0;
              ICMS.vCredICMSSN   := 0;
            end;

            ICMS.modBC       := dbiValorOperacao;
            ICMS.vBC         := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_BC.AsFloat;
            ICMS.pICMS       := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ.AsFloat;
            ICMS.vICMS       := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR.AsFloat;
            ICMS.pRedBC      := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_RED_BC.AsFloat;

            // ICMS ST
            ICMS.modBCST       := dbisMargemValorAgregado;
            ICMS.vBCST         := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_BC.AsFloat;
            ICMS.pICMSST       := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_ALIQ.AsFloat;
            ICMS.vICMSST       := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_VALOR.AsFloat;
            ICMS.pMVAST        := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_MVA.AsFloat;
            ICMS.pRedBCST      := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_RED_BC.AsFloat;

            // FCP
            ICMS.vBCFCP := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_BC.AsFloat;
            ICMS.pFCP   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_ALIQ.AsFloat;
            ICMS.vFCP   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

            ICMS.vBCFCPST := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ST_BC.AsFloat;
            ICMS.pFCPST   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ST_ALIQ.AsFloat;
            ICMS.vFCPST   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ST_VALOR.AsFloat;

            ICMS.vBCFCPSTRet := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_BC.AsFloat;
            ICMS.pFCPSTRet   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_ALIQ.AsFloat;
            ICMS.vFCPSTRet   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

            // Partilha ICMS
            if (vUFDest <> TGlobal.GetInstance.EstSigla) and (vTipoDest = 'C') then
            begin
              ICMSUFDest.vBCUFDest      := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_BC_UF_DEST.AsFloat;
              ICMSUFDest.pICMSUFDest    := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat;
              ICMSUFDest.pICMSInter     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ_INTER.AsFloat;
              ICMSUFDest.vICMSUFDest    := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;
              ICMSUFDest.vICMSUFRemet   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;
              ICMSUFDest.pICMSInterPart := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_ICMS_PARTILHA.AsFloat;
              ICMSUFDest.pFCPUFDest     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_ALIQ.AsFloat;
              ICMSUFDest.vFCPUFDest     := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_FCP_VALOR.AsFloat;
            end;

            // IPI
            if (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_IPI_CST.AsString <> EmptyStr) then
            begin
              IPI.CST          := StrToCSTIPI(ok, DMNFCe.fdqryLISTA_NFCE_ITEMNFI_IPI_CST.AsString);
              IPI.vBC          := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;
              IPI.pIPI         := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_IPI_ALIQ.AsFloat;
              IPI.vIPI         := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_IPI_VALOR.AsFloat;
            end;
            // PIS CONFINS
            if (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PIS_CST.AsString <> EmptyStr) then
            begin
              PIS.CST          := StrToCSTPIS(ok, DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PIS_CST.AsString);
              PIS.vBC          := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PIS_BC.AsFloat;
              PIS.pPIS         := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PIS_ALIQ.AsFloat;
              PIS.vPIS         := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_PIS_VALOR.AsFloat;
            end;
            if (DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CONFINS_CST.AsString <> EmptyStr) then
            begin
              COFINS.CST       := StrToCSTCOFINS(ok, DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CONFINS_CST.AsString);
              COFINS.vBC       := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CONFINS_BC.AsFloat;
              COFINS.pCOFINS   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CONFINS_ALIQ.AsFloat;
              COFINS.vCOFINS   := DMNFCe.fdqryLISTA_NFCE_ITEMNFI_CONFINS_VALOR.AsFloat;
            end;
          end;
        end;

        DMNFCe.fdqryLISTA_NFCE_ITEM.Next;
      end;

      // 7 - Informações finais da NFe
      // ---------------------------------------------------------------------------
      // ICMS
      Total.ICMSTot.vBC     := DMNFCe.fdqryTB_NFCENF_VALOR_BC_ICMS.AsFloat;
      Total.ICMSTot.vICMS   := DMNFCe.fdqryTB_NFCENF_VALOR_ICMS.AsFloat;
      // FCP
      Total.ICMSTot.vFCP      := DMNFCe.fdqryTB_NFCENF_VALOR_FCP_ICMS.AsFloat;
      Total.ICMSTot.vFCPST    := DMNFCe.fdqryTB_NFCENF_VALOR_FCP_ST.AsFloat;
      Total.ICMSTot.vFCPSTRet := DMNFCe.fdqryTB_NFCENF_VALOR_FCP_ST_RET.AsFloat;
      // Partilha ICMS e FCP
      Total.ICMSTot.vFCPUFDest   := DMNFCe.fdqryTB_NFCENF_VALOR_FCP.AsFloat;
      Total.ICMSTot.vICMSUFRemet := DMNFCe.fdqryTB_NFCENF_VALOR_ICMS_UF_ORIGEM.AsFloat;
      Total.ICMSTot.vICMSUFDest  := DMNFCe.fdqryTB_NFCENF_VALOR_ICMS_UF_DEST.AsFloat;
      // ST
      Total.ICMSTot.vBCST   := DMNFCe.fdqryTB_NFCENF_VALOR_BC_ST.AsFloat;
      Total.ICMSTot.vST     := DMNFCe.fdqryTB_NFCENF_VALOR_ST.AsFloat;
      // Produtos
      Total.ICMSTot.vProd   := DMNFCe.fdqryTB_NFCENF_VALOR_PRODUTOS.AsFloat;
      Total.ICMSTot.vFrete  := DMNFCe.fdqryTB_NFCENF_VALOR_FRETE.AsFloat;
      Total.ICMSTot.vSeg    := DMNFCe.fdqryTB_NFCENF_VALOR_SEGURO.AsFloat;
      Total.ICMSTot.vDesc   := vDesconto;
      Total.ICMSTot.vOutro  := DMNFCe.fdqryTB_NFCENF_VALOR_DESPESAS.AsFloat;
      // IPI PIS COFINS
      Total.ICMSTot.vIPI    := DMNFCe.fdqryTB_NFCENF_VALOR_IPI.AsFloat;
      Total.ICMSTot.vPIS    := DMNFCe.fdqryTB_NFCENF_VALOR_PIS.AsFloat;
      Total.ICMSTot.vCOFINS := DMNFCe.fdqryTB_NFCENF_VALOR_COFINS.AsFloat;

      Total.ICMSTot.vIPIDevol := DMNFCe.fdqryTB_NFCENF_VALOR_IPI_DEVOLV.AsFloat;
      // TOTAL
      Total.ICMSTot.vNF     := DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL.AsFloat;

      Transp.modFrete := mfSemFrete; // NFC-e não pode ter FRETE

      // Se não gerou financeiro informa 90 - Sem Pagto
      with pag.Add do
      begin
        tPag  := fpOutro;
        vPag  := DMNFCe.fdqryTB_NFCENF_VALOR_TOTAL.AsFloat;
      end;

      InfAdic.infCpl     :=  '';
      InfAdic.infAdFisco :=  '';
    end;

    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Preencher Dados NFC-e: '+E.Message);
    end;
  end;
end;

function CalcularTributosAprox(pNotaId: Integer): TValorTributos;
var
  vValorTributos: TValorTributos;
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                             ');
    Query.SQL.Add('    SUM(tb_nfce_item.nfi_valor_total * tb_ncm.ncm_aliq_nac / 100) as TributosNac,  ');
    Query.SQL.Add('    SUM(tb_nfce_item.nfi_valor_total * tb_ncm.ncm_aliq_est / 100) as TributosEst,  ');
    Query.SQL.Add('    SUM(tb_nfce_item.nfi_valor_total * tb_ncm.ncm_aliq_Mun / 100) as TributosMun   ');
    Query.SQL.Add('from tb_nfce_item                                                                  ');
    Query.SQL.Add('   left outer join tb_ncm on (tb_nfce_item.nfi_ncm = tb_ncm.ncm_codigo)            ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('   (tb_nfce_item.nfi_empresa = :nfi_empresa)                                       ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('   (tb_nfce_item.nfi_nota_fiscal = :nfi_nota_fiscal)                               ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vValorTributos.vTribNacionais := Query.FieldByName('TributosNac').AsCurrency;
      vValorTributos.vTribEstaduais := Query.FieldByName('TributosEst').AsCurrency;
      vValorTributos.vTribMunicipal := Query.FieldByName('TributosMun').AsCurrency;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vValorTributos;
end;

procedure GerarNotaFiscal();
var
  pArq: string;
begin
  DMNFCe.ACBrNFe.NotasFiscais.GerarNFe;
  // Salvar o XML no caminho especificado
  DMNFCe.ACBrNFe.NotasFiscais.Items[0].GravarXML('', DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\XML\LOG\');
  // Gravar o caminho do XML
  if not(DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
    DMNFCe.fdqryTB_NFCE_NFE.Edit;
  // Salvar apenas Arquivo sem caminho
  pArq := DMNFCe.ACBrNFe.NotasFiscais.Items[0].NomeArq;
  DMNFCe.fdqryTB_NFCE_NFENFE_XML.AsString := DMNFCe.ACBrNFe.NotasFiscais.Items[0].XML;
  DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML.AsString := TGlobal.GetInstance.RemovePalavra(pArq, DMNFCe.fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString + '\XML\LOG\');
  DMNFCe.fdqryTB_NFCE_NFENFE_CHAVE_ACESSO.AsString := TGlobal.GetInstance.RemovePalavra(UpperCase(DMNFCe.ACBrNFe.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE');
  DMNFCe.fdqryTB_NFCE_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
  DMNFCe.fdqryTB_NFCE_NFE.Post;
  // Atualizar Status NF
  UClassNFCe.AtualizarStatusNotaFiscal('G');
  // Comitar para subir alteração para o bd
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.CommitRetaining;
end;

procedure ValidarNotaFiscal();
begin
  DMNFCe.ACBrNFe.NotasFiscais.Validar;
  // Atualizar Status NF
  UClassNFCe.AtualizarStatusNotaFiscal('V');
  // Comitar para subir alteração para o bd
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.CommitRetaining;
end;

procedure AssinarNotaFiscal();
begin
  DMNFCe.ACBrNFe.NotasFiscais.Assinar;
  // Atualizar Status NF
  UClassNFCe.AtualizarStatusNotaFiscal('A');
  // Comitar para subir alteração para o bd
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.CommitRetaining;
end;

procedure TransmitirNotaFiscal();
var
  vChaveNfe, vRecibo, vProcolo, vCaminhoXML, vMsgRetorno : String;
  vCodigoRetorno: Integer;
  vDataHora: TDateTime;
begin
  if (not(DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML.IsNull)) then
  begin
    DMNFCe.ACBrNFe.NotasFiscais.Clear;
    CarregarComponenteNFe();
    try
      try
        DMNFCe.ACBrNFe.Enviar(DMNFCe.fdqryTB_NFCE_NFENFE_NOTAFISCAL.AsString, False, False);
        // Grava Chave NFe
        vCodigoRetorno := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
        vMsgRetorno := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
        vChaveNfe := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].chDFe;
        vProcolo  := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt;
        vRecibo   := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.nRec;
        vCaminhoXML := DMNFCe.ACBrNFe.NotasFiscais.Items[0].NomeArq;
        vDataHora  := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].dhRecbto;

        if not(DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
          DMNFCe.fdqryTB_NFCE_NFE.Edit;
        DMNFCe.fdqryTB_NFCE_NFENFE_COD_RETORNO.AsInteger := vCodigoRetorno;
        DMNFCe.fdqryTB_NFCE_NFENFE_MSG_RETORNO.AsString := vMsgRetorno;
        DMNFCe.fdqryTB_NFCE_NFENFE_CHAVE_ACESSO.AsString := vChaveNfe;
        DMNFCe.fdqryTB_NFCE_NFENFE_PROTOCOLO_AUT.AsString := vProcolo;
        DMNFCe.fdqryTB_NFCE_NFENFE_RECIBO.AsString := vRecibo;
        DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML_AUT.AsString := (FormatDateTime('yyyymm',getNow) + '\NFe\' + ExtractFileName(vCaminhoXML));
        DMNFCe.fdqryTB_NFCE_NFENFE_DATA_HORA_TRANS.AsDateTime := vDataHora;
        DMNFCe.fdqryTB_NFCE_NFENFE_XML.AsString := DMNFCe.ACBrNFe.NotasFiscais.Items[0].XML;
        // Salvar XML
        if not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\')) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\');
        DMNFCe.ACBrNFe.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);
        // Atualizar Status NF
        UClassNFCe.AtualizarStatusNotaFiscal('T');

        DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_PDF.AsString := vChaveNfe + '.PDF';
         // Salvar PDF
        DMNFCe.ACBrNFe.NotasFiscais.ImprimirPDF;

      except
        on E: Exception do
        begin
          // Gravar Codigo erro
          if (DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Count > 0) then
          begin
            if not(DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
              DMNFCe.fdqryTB_NFCE_NFE.Edit;
            DMNFCe.fdqryTB_NFCE_NFENFE_COD_RETORNO.AsInteger := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
            DMNFCe.fdqryTB_NFCE_NFENFE_MSG_RETORNO.AsString := DMNFCe.ACBrNFe.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
          end;
          raise Exception.Create(E.Message);
        end;
      end;
    finally // em caso de erro garante que grave no banco os dados que já foram obtidos
      if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE_NFE.Post;
      if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
        DMNFCe.fdqryTB_NFCE.Post;
      if (DMNFCe.fdtrnsNFCe.Active) then
        DMNFCe.fdtrnsNFCe.CommitRetaining;
      DMNFCe.ACBrNFe.NotasFiscais.Clear;
    end;
  end;
end;

procedure SalvarArquivosContigencia();
begin
  try
    if not(DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_NFE.Edit;

    // Se for DPEC Envia Resumo da NFC-e
    if (TGlobal.GetInstance.EmpnGeralFormaEmissao = 4) then
    begin
      with DMNFCe.ACBrNFe.EventoNFe.Evento.Add do
      begin
        infEvento.dhEvento := getNow;
        infEvento.tpEvento := teEPECNFe;
        infEvento.chNFe    := DMNFCe.fdqryTB_NFCE_NFENFE_CHAVE_ACESSO.AsString;
      end;
      try
        try
          if (DMNFCe.ACBrNFe.EnviarEvento(1)) then
          begin
           // Atualizar Status NF
            UClassNFCe.AtualizarStatusNotaFiscal('P');
            DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_PDF.AsString := Copy(DMNFCe.ACBrNFe.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 44) + '.PDF';
            // Salvar PDF
            DMNFCe.ACBrNFe.NotasFiscais.ImprimirPDF;
          end;
        except
          on E: Exception do
          begin
            raise Exception.Create(E.Message);
          end;
        end;
      finally
        if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
          DMNFCe.fdqryTB_NFCE_NFE.Post;
        if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
          DMNFCe.fdqryTB_NFCE.Post;
        if (DMNFCe.fdtrnsNFCe.Active) then
          DMNFCe.fdtrnsNFCe.CommitRetaining;
        DMNFCe.ACBrNFe.NotasFiscais.Clear;
      end;
    end;
  finally // em caso de erro garante que grave no banco os dados que já foram obtidos
    if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
    DMNFCe.fdqryTB_NFCE_NFE.Post;
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
    DMNFCe.ACBrNFe.NotasFiscais.Clear;
  end;
end;

procedure ImprimeDanfeNotaFiscal();
var
  vArquivoXml: string;
  ObjNaturezaOperacao: TNaturezaOperacao;
begin
  if (DMNFCe.fdqryTB_NFCE.Active) then
    DMNFCe.ACBrNFeDANFEFast.Cancelada := (DMNFCe.fdqryTB_NFCENF_STATUS.AsString = 'C');

  DMNFCe.ACBrNFeDANFEFast.ExibeCampoFatura := (DMNFCe.fdqryTB_NFCENF_FINALIDADE.AsInteger = 1);

  DMNFCe.ACBrNFe.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNFCe.ACBrNFe.NotasFiscais.Imprimir;
end;

procedure ConfigurarEnvioEmail();
begin
  if (TGlobal.GetInstance.EmpnEmailUsuario <> EmptyStr) then
  begin
    DMNFCe.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
    DMNFCe.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
    DMNFCe.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNFCe.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
    DMNFCe.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNFCe.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMNFCe.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
    DMNFCe.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNFCe.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNFCe.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
    DMNFCe.ACBrMail.Subject  := TGlobal.GetInstance.EmpnEmailAssunto;                     //'NFC-e emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end
  else
  begin
    DMNFCe.ACBrMail.Host := 'smtp.gmail.com';
    DMNFCe.ACBrMail.Port := '465';
    DMNFCe.ACBrMail.Username := 'controlenfeparmasoft@gmail.com';
    DMNFCe.ACBrMail.Password := 'PARMA123';
    DMNFCe.ACBrMail.From := 'controlenfeparmasoft@gmail.com';
    DMNFCe.ACBrMail.SetSSL := True; // SSL - ConexÃ£o Segura
    DMNFCe.ACBrMail.SetTLS := False; // Auto TLS
    DMNFCe.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNFCe.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNFCe.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
    DMNFCe.ACBrMail.Subject  := 'NFC-e emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end;
end;

procedure EnviarEmailNFe(pDestinatario: String);
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vAssunto: string;
 ACBrMail1: TACBrMail;
begin
  DMNFCe.ACBrNFe.NotasFiscais.Clear;
  CarregarComponenteNFe();
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;
  try
    try
      vMensagem.Add('Segue em anexo XML e PDF da NFC-e emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNFCe.fdqryTB_NFCENF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNFCe.fdqryTB_NFCENF_NUMERO.AsString);

      ConfigurarEnvioEmail();

      DMNFCe.ACBrNFe.NotasFiscais.Items[0].EnviarEmail(pDestinatario
                                               , 'NFC-e emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Auto TLS
      // Atualizar Status NF
      UClassNFCe.AtualizarStatusNotaFiscal('E');
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    CC.Free;
    vMensagem.Free;
    vAnexos.Free;
  end;
end;

procedure EnviarEmailEvento(pTipoEvento, pXMLEvento: String);
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vAssunto: string;

 ACBrMail1: TACBrMail;
var
  vDestinatario: string;
  objCliente: TCliente;
begin
  // Se NatOp da NFe for destinada à cliente
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNFCe.fdqryTB_NFCENF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
  begin
    objCliente := UClassCliente.RetornarDadosCliente(DMNFCe.fdqryTB_NFCENF_CLIENTE.AsInteger);
    try
      vDestinatario := objCliente.CliEmail;
    finally
      FreeAndNil(objCliente);
    end;
  end;

  if (vDestinatario = EmptyStr) then
    exit;

  DMNFCe.ACBrNFe.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNFCe.ACBrNFe.EventoNFe.Evento.Clear;
  DMNFCe.ACBrNFe.EventoNFe.LerXMLFromString(pXMLEvento);
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;
  // Preencher NFC-e
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'ENVIANDO ' + pTipoEvento + ' POR EMAIL', 'E');
  try
    try

      vMensagem.Add('Segue em anexo ' + pTipoEvento + ' da NFC-e emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNFCe.fdqryTB_NFCENF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNFCe.fdqryTB_NFCENF_NUMERO.AsString);

      ConfigurarEnvioEmail;

      DMNFCe.ACBrNFe.EnviarEmailEvento(vDestinatario
                                               , pTipoEvento + ' de NFC-e emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Auto TLS
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    FreeAndNil(FrmLoadingNFe);
    CC.Free;
    vMensagem.Free;
    vAnexos.Free;
  end;
end;

procedure CarregarComponenteNFe();
var
  vArqXML: string;
begin
  vArqXML := TGlobal.GetInstance.EmpnCaminhoNFe + DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML_AUT.AsString;
  if (DMNFCe.fdqryTB_NFCE_NFENFE_XML.AsString = EmptyStr) and FilesExists(vArqXML) then
    DMNFCe.fdqryTB_NFCE_NFENFE_XML.LoadFromFile(vArqXML);

  if (DMNFCe.fdqryTB_NFCE_NFENFE_XML.AsString = EmptyStr)  then
    raise Exception.Create('XML está vazio');

  DMNFCe.ACBrNFe.NotasFiscais.LoadFromString(Trim(DMNFCe.fdqryTB_NFCE_NFENFE_XML.AsString));
end;

procedure ConsultarSituacaoXMLSefaz();
begin
  DMNFCe.ACBrNFe.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNFCe.ACBrNFe.Consultar;
end;

procedure AtualizarDadosNFe();
var
  vNotoStatus: string;
begin
  // Consultar Situação na SEFAZ NFC-e
  UClassNFCe.ConsultarSituacaoXMLSefaz();
  try
    // Gravar Dados Consulta
    if not(DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_NFE.Edit;
    DMNFCe.fdqryTB_NFCE_NFENFE_CHAVE_ACESSO.AsString := DMNFCe.ACBrNFe.WebServices.Consulta.NFeChave;
    DMNFCe.fdqryTB_NFCE_NFENFE_COD_RETORNO.AsInteger := DMNFCe.ACBrNFe.WebServices.Consulta.cStat;
    DMNFCe.fdqryTB_NFCE_NFENFE_MSG_RETORNO.AsString := DMNFCe.ACBrNFe.WebServices.Consulta.XMotivo;

    // Atualizar Status NF
    if (DMNFCe.ACBrNFe.WebServices.Consulta.cStat = 100) then
    begin
      vNotoStatus := 'T';
      DMNFCe.fdqryTB_NFCE_NFENFE_PROTOCOLO_AUT.AsString := DMNFCe.ACBrNFe.WebServices.Consulta.Protocolo;
      DMNFCe.fdqryTB_NFCE_NFENFE_DATA_HORA_TRANS.AsDateTime := DMNFCe.ACBrNFe.WebServices.Consulta.DhRecbto;
      // Salvar PDF
      CarregarComponenteNFe();
      DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_PDF.AsString := DMNFCe.ACBrNFe.WebServices.Consulta.NFeChave + '.PDF';
      DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNFCe.ACBrNFe.WebServices.Consulta.DhRecbto)+'\'+ DMNFCe.ACBrNFe.WebServices.Consulta.NFeChave + '.XML';

    end
    else
    if (DMNFCe.ACBrNFe.WebServices.Consulta.cStat = 101) then
    begin
      vNotoStatus := 'C';
      DMNFCe.fdqryTB_NFCE_NFENFE_PROTOCOLO_CANC.AsString := DMNFCe.ACBrNFe.WebServices.Consulta.Protocolo;
      DMNFCe.fdqryTB_NFCE_NFENFE_DATA_HORA_CANC.AsDateTime := DMNFCe.ACBrNFe.WebServices.Consulta.DhRecbto;
      DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm', DMNFCe.ACBrNFe.WebServices.Consulta.DhRecbto)+'\'
                                                                              + DMNFCe.ACBrNFe.WebServices.Consulta.NFeChave + '1101111-procEventoNFe.XML';
      // Se natureza operação da Nota permitir Movimentar Estoque
      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNFCe.fdqryTB_NFCENF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
        UClassNFCe.MovimentarEstoque('C');
    end;
    UClassNFCe.AtualizarStatusNotaFiscal(vNotoStatus);
    // Salvar PDF
    CarregarComponenteNFe();
    DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_PDF.AsString := DMNFCe.ACBrNFe.WebServices.Consulta.NFeChave + '.PDF';
    DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNFCe.ACBrNFe.WebServices.Consulta.DhRecbto)+'\'+ DMNFCe.ACBrNFe.WebServices.Consulta.NFeChave + '.XML';
    DMNFCe.fdqryTB_NFCE_NFENFE_XML.AsString := DMNFCe.ACBrNFe.NotasFiscais.Items[0].XML;
    DMNFCe.ACBrNFe.NotasFiscais.ImprimirPDF;

  finally
    if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_NFE.Post;
    if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE.Post;
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
    DMNFCe.ACBrNFe.NotasFiscais.Clear;
  end;

end;

procedure CancelarNFe(pMotivo: String);
begin
  DMNFCe.ACBrNFe.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNFCe.ACBrNFe.EventoNFe.Evento.Clear;
  DMNFCe.ACBrNFe.EventoNFe.idLote := 1;
  with DMNFCe.ACBrNFe.EventoNFe.Evento.Add do
  begin
    infEvento.dhEvento := getNow;
    infEvento.tpEvento := teCancelamento;
    infEvento.detEvento.xJust := pMotivo;
  end;
  try
    try
      if (DMNFCe.ACBrNFe.EnviarEvento(1)) then
      begin
        // Consulta situação e grava os dados de retorno
        UClassNFCe.ConsultarSituacaoXMLSefaz();
        if (DMNFCe.ACBrNFe.WebServices.Consulta.cStat <> 101) then
          raise Exception.Create('NFC-e não foi Cancelada: ' + LineBreak + DMNFCe.ACBrNFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XMotivo);

        // Gravar Dados Cancelamento
        if not(DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
            DMNFCe.fdqryTB_NFCE_NFE.Edit;
        DMNFCe.fdqryTB_NFCE_NFENFE_USUARIO_CANCEL.AsInteger := TGlobal.GetInstance.UsuId;
        DMNFCe.fdqryTB_NFCE_NFENFE_DATA_HORA_CANC.AsDateTime  := DMNFCe.ACBrNFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento;
        DMNFCe.fdqryTB_NFCE_NFENFE_PROTOCOLO_CANC.AsString := DMNFCe.ACBrNFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt;
        DMNFCe.fdqryTB_NFCE_NFENFE_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm',getNow)+ '\Evento\Cancelamento\' + '110111'
                                                                                    +DMNFCe.ACBrNFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.chNFe+'01-procEventoNFe.XML';
        DMNFCe.fdqryTB_NFCE_NFENFE_XML_CANC.AsString := DMNFCe.ACBrNFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML;
        DMNFCe.fdqryTB_NFCE_NFENFE_MOTIVO_CANCELAMENTO.AsString := pMotivo;

        DMNFCe.fdqryTB_NFCE_NFENFE_COD_RETORNO.AsInteger := DMNFCe.ACBrNFe.WebServices.Consulta.cStat;
        DMNFCe.fdqryTB_NFCE_NFENFE_MSG_RETORNO.AsString := DMNFCe.ACBrNFe.WebServices.Consulta.XMotivo;
        DMNFCe.fdqryTB_NFCE_NFENFE_XML.AsString := DMNFCe.ACBrNFe.NotasFiscais.Items[0].XML;
        DMNFCe.fdqryTB_NFCE_NFE.Post;
        // Atualiza Status
        UClassNFCe.AtualizarStatusNotaFiscal('C');
        // Se natureza operação da Nota permitir Movimentar Estoque
        if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNFCe.fdqryTB_NFCENF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
          UClassNFCe.MovimentarEstoque('C');
        // Salvar PDF
          DMNFCe.ACBrNFe.ImprimirEventoPDF;
      end;
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_NFE.Post;
    if (DMNFCe.fdqryTB_NFCE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE.Post;
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
    DMNFCe.ACBrNFe.NotasFiscais.Clear;
  end;
end;

procedure ImprimiEvento(pXMLEvento: string);
begin
  DMNFCe.ACBrNFe.NotasFiscais.Clear;
  CarregarComponenteNFe();

  DMNFCe.ACBrNFe.EventoNFe.Evento.Clear;
  DMNFCe.ACBrNFe.EventoNFe.LerXMLFromString(pXMLEvento);

  DMNFCe.ACBrNFe.ImprimirEvento;
end;

// Notas Fiscais Inutilizadas
procedure AbrirQueryNotasInutilizadas();
begin
  DMNFCe.fdqryLISTA_NFCE_INUT.Close;
  DMNFCe.fdqryLISTA_NFCE_INUT.ParamByName('nfein_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_NFCE_INUT.Open;
end;

procedure FecharQueryNotasInutilizadas();
begin
  DMNFCe.fdqryLISTA_NFCE_INUT.Close;
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.Commit;
end;

procedure IncluirNotasInutilizadas(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_NFCE_INUT (NFEIN_EMPRESA,         ');
    Query.SQL.Add('                          NFEIN_MODELO,          ');
    Query.SQL.Add('                          NFEIN_SERIE,           ');
    Query.SQL.Add('                          NFEIN_NR_INICIAL,      ');
    Query.SQL.Add('                          NFEIN_NR_FINAL,        ');
    Query.SQL.Add('                          NFEIN_DT_INUTILIZACAO, ');
    Query.SQL.Add('                          NFEIN_DT_LANCAMENTO,   ');
    Query.SQL.Add('                          NFEIN_JUSTIFICATIVA,   ');
    Query.SQL.Add('                          NFEIN_USUARIO,         ');
    Query.SQL.Add('                          NFEIN_ANO)             ');
    Query.SQL.Add('                  values (:NFEIN_EMPRESA,         ');
    Query.SQL.Add('                          :NFEIN_MODELO,          ');
    Query.SQL.Add('                          :NFEIN_SERIE,           ');
    Query.SQL.Add('                          :NFEIN_NR_INICIAL,      ');
    Query.SQL.Add('                          :NFEIN_NR_FINAL,        ');
    Query.SQL.Add('                          :NFEIN_DT_INUTILIZACAO, ');
    Query.SQL.Add('                          :NFEIN_DT_LANCAMENTO,   ');
    Query.SQL.Add('                          :NFEIN_JUSTIFICATIVA,   ');
    Query.SQL.Add('                          :NFEIN_USUARIO,         ');
    Query.SQL.Add('                          :NFEIN_ANO)             ');
    Query.ParamByName('NFEIN_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFEIN_MODELO').AsString            := pModelo;
    Query.ParamByName('NFEIN_SERIE').AsInteger            := pSerie;
    Query.ParamByName('NFEIN_NR_INICIAL').AsInteger       := pNrInicial;
    Query.ParamByName('NFEIN_NR_FINAL').AsInteger         := pNrFinal;
    Query.ParamByName('NFEIN_DT_INUTILIZACAO').AsDate     := getDate;
    Query.ParamByName('NFEIN_DT_LANCAMENTO').AsDateTime   := getNow;
    Query.ParamByName('NFEIN_JUSTIFICATIVA').AsString     := pJustificativa;
    Query.ParamByName('NFEIN_USUARIO').AsInteger          := pUsuario;
    Query.ParamByName('NFEIN_ANO').AsInteger              := pAno;
    Query.ExecSQL;

    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
begin
  // inutiliza na Sefaz
  DMNFCe.ACBrNFe.WebServices.Inutiliza(TGlobal.GetInstance.EmpCnpj,
                                                        pJustificativa,
                                                        pAno,
                                                        StrToInt(pModelo),
                                                        pSerie,
                                                        pNrInicial,
                                                        pNrFinal);
  // Grava notas inutilizadas no bd
  UClassNFCe.IncluirNotasInutilizadas(pSerie,
                                                   pNrInicial,
                                                   pNrFinal,
                                                   pAno,
                                                   TGlobal.GetInstance.UsuId,
                                                   pModelo,
                                                   pJustificativa);
end;

procedure TratarNFeDenegada();
begin
  if ((DMNFCe.fdqryTB_NFCE_NFENFE_COD_RETORNO.AsInteger = 302) and (DMNFCe.fdqryTB_NFCENF_STATUS.AsString <> 'N')) then
  begin
    MessageDlg('NFC-e DENEGADA. Cancelando movimentação dos produtos.', mtWarning, [mbOK], 0);
    // Atualiza Status
    UClassNFCe.AtualizarStatusNotaFiscal('N');
    // Gravar NFE
    if (DMNFCe.fdqryTB_NFCE_NFE.State in [dsEdit, dsInsert]) then
      DMNFCe.fdqryTB_NFCE_NFE.Post;
    // Comitar e fechar Transação
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;
    // Se natureza operação da Nota permitir Movimentar Estoque
    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNFCe.fdqryTB_NFCENF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
      UClassNFCe.MovimentarEstoque('C');
  end;
end;

procedure AlterarSelecaoNotasFiscais(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMNFCe.fdqryLISTA_NFCE.Active) then
    Exit;
  registro := DMNFCe.fdqryLISTA_NFCE.GetBookmark;
  DMNFCe.fdqryLISTA_NFCE.DisableControls;
  try
    DMNFCe.fdqryLISTA_NFCE.First;
    while not(DMNFCe.fdqryLISTA_NFCE.Eof) do
    begin
      if (DMNFCe.fdqryLISTA_NFCENF_SELECIONADO.AsString <> pValor) then
      begin
        DMNFCe.fdqryLISTA_NFCE.Edit;
        DMNFCe.fdqryLISTA_NFCENF_SELECIONADO.AsString := pValor;
      end;
      DMNFCe.fdqryLISTA_NFCE.Next;
    end;
  finally
    if (registro <> nil) and (DMNFCe.fdqryLISTA_NFCE.RecordCount > 0) then
    begin
      DMNFCe.fdqryLISTA_NFCE.GotoBookmark(registro);
      DMNFCe.fdqryLISTA_NFCE.FreeBookmark(registro);
    end;
    DMNFCe.fdqryLISTA_NFCE.EnableControls;
  end;
end;

procedure DesmarcarTodosNotasFiscais();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NFCE                         ');
    Query.SQL.Add(' set NF_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (NF_EMPRESA = :NF_EMPRESA) and   ');
    Query.SQL.Add('       ((NF_SELECIONADO = ''S'') or (NF_SELECIONADO IS NULL)) ');

    Query.ParamByName('NF_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure EnviarEmailNfeSelecionadas(pDestinatario: String);
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vQtdeNotasEnviadas: Integer;
  vRegistro: Integer;
  vDestinatario: string;
begin
  vQtdeNotasEnviadas := 0;
  vRegistro := 0;

  // Verificar se Conponente esta Configurado
  UClassNFCe.ConfigurarComponenteNFE;
  vMensagemErro := EmptyStr;
  vRegistro := DMNFCe.fdqryLISTA_NFCENF_ID.AsInteger;
  DMNFCe.fdqryLISTA_NFCE.DisableControls;
  // Preencher NFC-e
  try
    DMNFCe.fdqryLISTA_NFCE.First;
    while not(DMNFCe.fdqryLISTA_NFCE.Eof) do
    begin
      // Se Destinatario veio por parametro manda pra ele, se não mando pro do cadastro do Cliente/Fornecedor
      if (pDestinatario <> EmptyStr) then
        vDestinatario := pDestinatario
      else
        vDestinatario := DMNFCe.fdqryLISTA_NFCECLI_EMAIL.AsString;

      // se  não estiver selecionada ou não foi transmitida ou não possui destinatário não ENVIA EMAIL
      if (DMNFCe.fdqryLISTA_NFCENF_SELECIONADO.AsString <> 'S')
       or (vDestinatario = EmptyStr)
       or (
           (DMNFCe.fdqryLISTA_NFCENF_STATUS.AsString <> 'T') and
           (DMNFCe.fdqryLISTA_NFCENF_STATUS.AsString <> 'E') and
           (DMNFCe.fdqryLISTA_NFCENF_STATUS.AsString <> 'C')
          )
      then
      begin
        DMNFCe.fdqryLISTA_NFCE.Next;
        Continue;
      end;
      // Abrir Query TB_NOTA_FISCAL
      AberturaNF.pInteger01 := DMNFCe.fdqryLISTA_NFCENF_ID.AsInteger;
      UClassNFCe.IniciarCadastro('NFCE', AberturaNF);
      try
        // Enviar Email
        UClassNFCe.EnviarEmailNFe(vDestinatario);
        vQtdeNotasEnviadas := vQtdeNotasEnviadas + 1;
      except
        on E : Exception do
        begin
          if (vMensagemErro = EmptyStr) then
            vMensagemErro := 'NFC-e não enviadas: ' + sLineBreak;
          vMensagemErro := vMensagemErro + 'Número: ' + DMNFCe.fdqryLISTA_NFCENF_NUMERO.AsString + ' - ' + E.Message + sLineBreak;
        end;
      end;
      // Fechar Query TB_NOTA_FISCAL
      UClassNFCe.FinalizarCadastro('CON', 'NFCE');

      DMNFCe.fdqryLISTA_NFCE.Next;
    end;
    DMNFCe.fdqryLISTA_NFCE.Refresh;
    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    MessageDlg('NFC-e Enviadas: ' + ifthen((vQtdeNotasEnviadas > 0), IntToStr(vQtdeNotasEnviadas), 'Nenhuma'), mtInformation, [mbOk], 0);
  finally
    if (vRegistro > 0) then
      DMNFCe.fdqryLISTA_NFCE.Locate('NF_ID', vRegistro);
    DMNFCe.fdqryLISTA_NFCE.EnableControls;
  end;
end;

procedure ImprimirNfeSelecionadas();
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vRegistro, vQtdeSel: Integer;
  vDestinatario: string;
begin
  vRegistro := 0;
  vQtdeSel := 0;

  // Verificar se Conponente esta Configurado
  UClassNFCe.ConfigurarComponenteNFE;
  vMensagemErro := EmptyStr;
  vRegistro := DMNFCe.fdqryLISTA_NFCENF_ID.AsInteger;
  DMNFCe.fdqryLISTA_NFCE.DisableControls;
  // Preencher NFC-e
  try
    DMNFCe.fdqryLISTA_NFCE.First;
    while not(DMNFCe.fdqryLISTA_NFCE.Eof) do
    begin

      if (DMNFCe.fdqryLISTA_NFCENF_SELECIONADO.AsString = 'S') then
      begin
        vQtdeSel := vQtdeSel + 1;
        if (DMNFCe.fdqryLISTA_NFCENFE_CAMINHO_XML.AsString = EmptyStr) then
          vMensagemErro := 'NFC-e: ' + DMNFCe.fdqryLISTA_NFCENF_NUMERO.AsString + ' não possui XML para Impressão';

        DMNFCe.ACBrNFeDANFEFast.Cancelada := (DMNFCe.fdqryLISTA_NFCENF_STATUS.AsString = 'C');


        DMNFCe.ACBrNFeDANFEFast.ExibeCampoFatura := True;

        try
           DMNFCe.ACBrNFe.NotasFiscais.LoadFromFile(Trim(TGlobal.GetInstance.EmpnCaminhoLOG + DMNFCe.fdqryLISTA_NFCENFE_CAMINHO_XML.AsString));
        except
          on E: Exception do
          begin
            vMensagemErro := 'NFC-e: ' + DMNFCe.fdqryLISTA_NFCENF_NUMERO.AsString + ' erro: ' + E.Message;
          end;
        end;
      end;

      DMNFCe.fdqryLISTA_NFCE.Next;
    end;

    if (vQtdeSel = 0) then
      vMensagemErro := 'Nenhuma NFC-e foi selecionado para imprimir - VERIFIQUE!';

    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    DMNFCe.ACBrNFe.NotasFiscais.Imprimir;
  finally
    if (vRegistro > 0) then
      DMNFCe.fdqryLISTA_NFCE.Locate('NF_ID', vRegistro);
    DMNFCe.fdqryLISTA_NFCE.EnableControls;
    DMNFCe.ACBrNFe.NotasFiscais.Clear;
  end;
end;

procedure AbrirQueryPesquisaProduto();
begin
  DMNFCe.fdqryPESQUISA_PRODUTO.Close;
  DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  if (DMNFCe.fdqryTB_nfcenf_TABELA_PRECO.AsInteger > 0) then
//  begin
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString;
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency;
//  end
//  else
//  begin
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
//  end;
  DMNFCe.fdqryPESQUISA_PRODUTO.Open();
end;

procedure FecharQueryPesquisaProduto();
begin
  DMNFCe.fdqryPESQUISA_PRODUTO.Close;
end;

procedure PesquisarProduto(pValor: String);
var
  SqlPadrao: String;
begin
  DMNFCe.fdqryPESQUISA_PRODUTO.Close;
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Clear;

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('select                                                                                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_grupo,                                                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_utilizar_grade,                                                                                                                            ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (case :Tabela_preco when ''A'' then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                        when ''D'' then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                        else Cast(tb_produto.prd_preco_venda as Numeric(15,2))                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                        ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                                            else tb_produto.prd_estoque                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('        end as estoque_produto,                                                                                                                               ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' and ((tb_produto.prd_descricao like ' + QuotedStr('%' + pValor + '%') + ')                                                                                         ');

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  or (tb_produto.prd_id like ' + QuotedStr('%' + pValor + '%') + ')                                                                                            ' );

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' or ((select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      from tb_prod_codigo_barras                                                                                                                                ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      where                                                                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr('%' + pValor + '%') + '))                                                              ');

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  if (DMNFCe.fdqryTB_nfceORC_TABELA_PRECO.AsInteger > 0) then
//  begin
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := DMNFCe.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString;
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := DMNFCe.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency;
//  end
//  else
//  begin
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
//    DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
//  end;
  DMNFCe.fdqryPESQUISA_PRODUTO.Open();
end;

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUN();
begin
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.Close;
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_produto').AsInteger := DMNFCe.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.Open();
end;

procedure FecharQueryPesquisaConvUN();
begin
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.Close;
end;

//Configuração
procedure AbrirQueryListaConf;
begin
  DMNFCe.fdqryLISTA_NFCE_CONF.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_NFCE_CONF.Open();
end;

procedure FecharQueryListaConf;
begin
  DMNFCe.fdqryLISTA_NFCE_CONF.Close;
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.Commit;
end;

procedure FiltrarQueryConf(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMNFCe.fdqryLISTA_NFCE_CONF.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNFCe.fdqryLISTA_NFCE_CONF);
  DMNFCe.fdqryLISTA_NFCE_CONF.SQL.Clear;
  DMNFCe.fdqryLISTA_NFCE_CONF.SQL.Add(SqlPadrao);
  DMNFCe.fdqryLISTA_NFCE_CONF.SQL.Add(' where (tb_nfce_conf.empn_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMNFCe.fdqryLISTA_NFCE_CONF.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMNFCe.fdqryLISTA_NFCE_CONF.SQL.Add(' order by tb_nfce_conf.empn_descricao ');
  DMNFCe.fdqryLISTA_NFCE_CONF.Open();
end;

procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
begin
  DMNFCe.fdtrnsNFCe.StartTransaction;
  DMNFCe.fdqryTB_NFCE_CONF.Close;
  DMNFCe.fdqryTB_NFCE_CONF.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryConf(pAbertura);

    // 2 - Incluir o novo registro
    DMNFCe.fdqryTB_NFCE_CONF.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMNFCe.fdqryTB_NFCE_CONFEMPN_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNFCe.fdqryTB_NFCE_CONFEMPN_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NFCE_CONF');;
    DMNFCe.fdqryTB_NFCE_CONFEMPN_SERIE.AsInteger := SequencialNFCeSerie;

    // 4 - Preecher os campos chave
    DMNFCe.fdqryTB_NFCE_CONFEMPN_DATA_CADASTRO.AsDateTime := Date;
    DMNFCe.fdqryTB_NFCE_CONFEMPN_STATUS.AsString := 'A';


    // Gravo no banco de dados
    DMNFCe.fdqryTB_NFCE_CONF.Post;
    if (DMNFCe.fdtrnsNFCe.Active) then
       DMNFCe.fdtrnsNFCe.CommitRetaining;

    // 2 - Colocar o dataset em modo de edição
    DMNFCe.fdqryTB_NFCE_CONF.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConf(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNFCe.fdtrnsNFCe;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNFCe.fdqryTB_NFCE_CONF.SQL.Text;
    QryAnterior.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('empn_serie').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMNFCe.fdqryTB_NFCE_CONF.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConf(pAbertura);
  end;
end;

procedure FinalizarCadastroConf(Botao, Acao: string);
var
  vNFCeSerie, vNFCeDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNFCeSerie := DMNFCe.fdqryTB_NFCE_CONFEMPN_SERIE.AsString;
    vNFCeDescricao := DMNFCe.fdqryTB_NFCE_CONFEMPN_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNFCe.fdqryTB_NFCE_CONF.State in [dsEdit, dsInsert]) then
      begin
        UClassNFCe.GravarConfigNFCe;
        DMNFCe.fdqryTB_NFCE_CONF.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      //UClassOrcamentoConfig.DeletaRegistrosAuxiliares(DMNFCeConfig.fdqryTB_ECFECF_ID.AsInteger);
      DMNFCe.fdqryTB_NFCE_CONF.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMNFCe.fdqryTB_NFCE_CONF;
      UClassAuditoria.AuditarQuery('TB_NFCE_CONF', 'NFCE CONF', vNFCeSerie, vNFCeDescricao, Acao, Now, QryAnterior, QryNovo, DMNFCe.fdtrnsNFCe, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      //UClassOrcamentoConfig.ExcluirUnidadesFracionadaECF(DMNFCeConfig.fdqryTB_ECFECF_ID.AsInteger);
      DMNFCe.fdqryTB_NFCE_CONF.Delete;
      if (DMNFCe.fdtrnsNFCe.Active) then
        DMNFCe.fdtrnsNFCe.Commit;
    end
    else
    begin
      if (DMNFCe.fdqryTB_NFCE_CONF.State in [dsEdit]) then
        DMNFCe.fdqryTB_NFCE_CONF.Cancel;
    end;
  end;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryConf(pAbertura: TParametro);
begin
  DMNFCe.fdqryTB_NFCE_CONF.Close;
  DMNFCe.fdqryTB_NFCE_CONF.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryTB_NFCE_CONF.ParamByName('empn_serie').AsInteger := pAbertura.pInteger01;
  DMNFCe.fdqryTB_NFCE_CONF.Open;
end;

function SequencialNFCeSerie(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(max(tb_nfce_conf.empn_serie), 0) + 1 sequencial ');
    Query.SQL.Add(' from tb_nfce_conf                                               ');
    Query.SQL.Add(' where                                                           ');
    Query.SQL.Add('  (tb_nfce_conf.empn_empresa = :empn_empresa)                    ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure GravarConfigNFCe;
Var ArqINI : String ;
    INI : TIniFile ;
begin
  ArqINI := (ExtractFilePath(Application.ExeName) + 'ECF\ConfiguraNFCE.ini');

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('NFCE','SERIE', DMNFCe.fdqryTB_NFCE_CONFEMPN_SERIE.AsInteger);
  finally
     INI.Free ;
  end ;
end;

procedure CarregarConfigNFCe();
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vECF: Integer;
  vAberturaNFCe: TParametro;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\ConfiguraNFCE.Ini';

  if not FileExists(vCaminhoINI) then
    Exit;

  vArquivoINI := TIniFile.Create(vCaminhoINI);

  try
    vAberturaNFCe.pInteger01 := vArquivoINI.ReadInteger ('NFCE', 'SERIE', vECF);;

    UClassNFCe.AbrirQueryConf(vAberturaNFCe);

    if not(DMNFCe.fdqryTB_NFCE_CONFEMPN_SERIE.AsInteger > 0) then
    begin
      DMNFCe.fdqryTB_NFCE_CONF.Close;
      Exit;
    end;

    //UClassOrcamento.CarregarConfiguracaoBalanca();
  finally
    FreeAndNil(vArquivoINI);
  end;
end;

Function VerificaSeProdutoFracionado(pUnidade: string): Integer;
var
  Query: TFDQuery;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNFCe.fdtrnsNFCe;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_nfce_un_fracao.unf_empresa                         ');
    Query.SQL.Add('from tb_nfce_un_fracao                                    ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_nfce_un_fracao.unf_empresa = :unf_empresa)      ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nfce_un_fracao.unf_unidade = :unf_unidade)      ');
    Query.SQL.Add('   )                                                      ');
    Query.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('unf_unidade').AsString  := pUnidade;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('unf_empresa').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


end.
