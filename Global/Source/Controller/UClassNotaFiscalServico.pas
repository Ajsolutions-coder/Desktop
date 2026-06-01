unit UClassNotaFiscalServico;

interface

uses UClassGlobal, UDMNotaFiscalServico, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, ACBrNFSe, System.Variants,
     XMLIntf, XMLDoc, UClassCliente, StrUtils, Vcl.Dialogs, Vcl.Controls, UClassNaturezaOperacao, System.Classes, UClassGrupoTributacao,
     pcnConversao, ULoadingNFe, DateUtils, UClassCidade, ACBrNFSeXConversao, pnfsConversao, cxGridDBTableView, UClassProdutoServico,
     Wpp.Manager, Wpp.Types;

Type
  TNotaFiscalServico = Class
  Protected
    FNsId               : Integer;
    FNsNatOp            : TNaturezaOperacao;
    FNsNaturezaOperacao : Integer;
    FNsStatus           : string;
    FNsSerie            : Integer;
    FNsNumero           : Integer;
    FNsDtEmissao        : TDate;
    FNsPessoa           : Integer;
    FNsValorTotal       : Currency;
    FNsDtInicial        : TDate;
    FNsDtFinal          : TDate;
  Published
    property NfId               : Integer  read FNsId              write FNsId           ;
    property NfNatOp            : TNaturezaOperacao  read FNsNatOp write FNsNatOp           ;
    property NfStatus           : string   read FNsStatus          write FNsStatus       ;
    property NfSerie            : Integer  read FNsSerie           write FNsSerie        ;
    property NfNumero           : Integer  read FNsNumero          write FNsNumero       ;
    property NfPessoa           : Integer  read FNsPessoa          write FNsPessoa       ;
    property NfDtEmissao        : TDate    read FNsDtEmissao       write FNsDtEmissao    ;
    property NfValorTotal       : Currency read FNsValorTotal      write FNsValorTotal   ;
    property NfNaturezaOperacao : Integer  read FNsNaturezaOperacao write FNsNaturezaOperacao       ;
    property NFDtInicial        : TDate    read FNsDtInicial       write FNsDtInicial    ;
    property NFDtFinal          : TDate    read FNsDtFinal         write FNsDtFinal    ;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa(pEmitirReceber: String);
  procedure FecharQueryPesquisa;
  procedure FiltrarQueryNotaFiscal(pObjNotaFiscal: TNotaFiscalServico; pFiltro: String = ''; pOrder: String = '');
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FecharQuery();
  procedure AbrirQueryLookups(pAcao: string);
  procedure FecharQueryLookups();
  function RetornarDescricao: string;
  procedure CalcularValorServico;
  procedure CalcularBaseCalculo;
  procedure CalcularValorTotal;
  procedure CalcularISS(pTipo: string);
  procedure CalcularPIS(pTipo: string);
  procedure CalcularCOFINS(pTipo: string);
  procedure CalcularIR(pTipo: string);
  procedure CalcularINSS(pTipo: string);
  procedure CalcularCSLL(pTipo: string);
  procedure CalcularValorNotaFiscal(Acao: string);
  procedure MontarDescricao();

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
  procedure ExcluirNotaFiscalItem(pNotaFiscal: integer);
  procedure CalcularValorNotaServicoItem(pAcao: string);
  function RetornaProximoNumeroNFSe(pIdNota, pSerie: Integer): Integer;
  procedure AlterarUltimoNumeroNFSe(pIdNota, pSerie, pNumero: Integer);
  procedure ExcluirNumeroNotaFiscal(pIdNota, pAmbiente, pSerie, pNumero  : integer);
  function ValidarTributacaoDiferente(pProdServico: TProdutoServico): Boolean;
  procedure CarregarProdutoServicoNFSe();

  procedure VoltarUltimoNumeroNFSe(pSerie, pAmbiente: Integer);

    // NFe
  procedure AbrirQueryNFSE(pAbertura: TParametro);
  procedure AtualizarDadosNFSe();
  function AbrirTelaNotaFiscal(pNotaFiscal: integer; pAcao: string): Boolean;
  procedure GerarNotaFiscal;
  procedure AssinarNotaFiscal;
  procedure ValidarSchemaNotaFiscal;
  procedure ValidarRegrasNotaFiscal;
  procedure TransmitirNotaFiscal;
  procedure EnviarEmailNotaFiscal(pEmail: string);
  function GerarTransmitirNotaFiscal(pNotaFiscal: Integer; pEmail: string = ''; pDispararErro: Boolean = True; pDispararRaise: Boolean = False): Boolean;
  function ImportarServicoNFCe(pRegistros: TCxGridDBTableView; pNatOper: integer): Boolean;
  Procedure AbrirQueryImportarNFCe(pSql: string);
  Function MontarObservacao(pSql: string; pPessoa: integer): string;

  function RetornarCelularDestinatario(pNota: integer): string;
  procedure EnviarWhatsAppNFSe();
  function RetornarStatusNF(pNota: integer): string;
  var
    usarNFSeX: Boolean;
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens


implementation

uses UClassAuditoria, UDMNFSe, UClassNFSe, UManNotaFiscalServico, UClassNFSeX, UClassProduto,
  ClientClassesUnit1, UClassNotaFiscalServicoTrib;

procedure AbrirQueryLista;
begin
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Close;
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Open();
end;

procedure FecharQueryLista;
begin
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Close;
  if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
    DMNotaFiscalServico.fdtrnsNotaFiscalServico.Commit;
end;

procedure AbrirQueryPesquisa(pEmitirReceber: String);
var
  SqlPadrao: String;
begin
//  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.Close;
//  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL);
//  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Clear;
//  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(SqlPadrao);
//  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
//  if (pEmitirReceber <> EmptyStr) then
//    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pEmitirReceber) + ') ');
//
//  // Se a Query de manutenção estiver ativa não mostrar o registro que está sendo utilizado na tela de pesquisa
//  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
//    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_nota_fiscal.nf_id <> ' + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString + ') ');
//
//  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_id desc ');
//  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.Open;
end;

procedure FecharQueryPesquisa;
begin
//  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.Close;
end;

procedure FiltrarQueryNotaFiscal(pObjNotaFiscal: TNotaFiscalServico; pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSqlNovo(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO);

  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Close;
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Clear;
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Text := SqlPadrao;

  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(' where (tb_nota_servico.ns_empresa = :ns_empresa)');

  if (pObjNotaFiscal.NfStatus <> EmptyStr) then
    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(' and (tb_nota_servico.ns_status_nfse = ''' + pObjNotaFiscal.NfStatus + ''')' );

  if (pObjNotaFiscal.NfNaturezaOperacao > 0) then
    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(' and (tb_nota_servico.ns_natureza_operacao = ' + IntToStr(pObjNotaFiscal.NfNaturezaOperacao) + ')' );

  if (pObjNotaFiscal.NfPessoa > 0) then
    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(' and (tb_nota_servico.ns_pessoa = ' + IntToStr(pObjNotaFiscal.NfPessoa) + ')' );

  if ((pObjNotaFiscal.NFDtFinal  > 0) and (pObjNotaFiscal.NFDtFinal >= pObjNotaFiscal.NFDtInicial)) then
  begin
    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(' and (cast(tb_nota_servico.ns_dt_emissao as Date) between ' + TGlobal.GetInstance.DataSQL(pObjNotaFiscal.NFDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjNotaFiscal.NFDtFinal) + ')' )
  end;

  if (pFiltro <> EmptyStr) then
    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(pOrder)
  else
    DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.SQL.Add(' order by tb_nota_servico.ns_id desc');
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassNotaFiscalServico.AbrirQueryListaItens(pAbertura);
  // Abrir Query Lista Documentos Referenciados
//  UClassNotaFiscalServico.AbrirQueryListaNotasRef(pAbertura);
  // Abrir Query Lista Cheques Recebidos
//  UClassNotaFiscalServico.AbrirQueryListaCheques(pAbertura);
  // Abrir Query Lista Mov. Conta Bancaria
//  UClassNotaFiscalServico.AbrirQueryMovContaBancaria(pAbertura);
  // Abrir Query Lista Mov. Conta Caixa
//  UClassNotaFiscalServico.AbrirQueryMovContaCaixa(pAbertura);
  // Abrir Query NFe
  UClassNotaFiscalServico.AbrirQueryNFSe(pAbertura);
  // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Close;
  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.ParamByName('ns_id').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Open;

end;

procedure FecharQuery;
begin
  // Fechar Query Manutenção Nota Fiscal
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Close;
  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Close;
  // Fechar Query Lookup
  UClassNotaFiscalServico.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryLookups(pAcao: string);
begin
  // Abrir Query para Lookup com Cliente
//  UClassCliente.AbrirQueryPesquisa(pAcao);
  UClassCidade.AbrirQueryPesquisa();
//  UClassNaturezaOperacao.AbrirQueryPesquisa(pAcao, 'E');
end;

procedure FecharQueryLookups();
begin
  UClassCliente.FecharQueryPesquisa;
  UClassCidade.FecharQueryPesquisa;
  UClassNaturezaOperacao.FecharQueryPesquisa;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaNumero: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
    vNotaNumero := 'RPS: ' + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Edit;
      // Calcular totais NFe
//      UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);

      // Se natureza operação da Nota permitir Baixar Estoque
//      UClassNotaFiscalServico.MovimentarEstoque(Acao);
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T') then
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString := 'A';

      // Gravar Nota Fiscal
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Post;
    end
    else
    if ((Acao = 'V') or (Acao = 'NFE')) then
    begin
      // Gravar Nota Fiscal
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Post;
    end
    else
    if (Acao = 'E') then
    begin
//       // Excluir Financeiro Gerado
//      UClassNotaFiscalServico.ExcluiFinanceiro();
//
//      // Excluir Movimentação de Estoque feita pela Nota Fiscal
//      UClassNotaFiscalServico.MovimentarEstoque(Acao);
//
//       // Excluir Nota Fiscal Itens
      UClassNotaFiscalServico.ExcluirNotaFiscalItem(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger);
//
//      // Excluir Docs Referenciados
//      UClassNotaFiscalServico.ExcluirNotaRef(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger);
//
//       // Excluir Nota Fiscal Cupom
//      UClassNotaFiscalServico.ExcluirNotaFiscalCupom(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger);
//
//      // Exclui Numero Nota Fiscal
////       UClassNotaFiscalServico.ExcluirNumeroNotaFiscal(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_MODELO.AsString,
////                                                       DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO_NFENFE_AMBIENTE.AsInteger,
////                                                       DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsInteger);
//
//      UClassNotaFiscalServico.VoltarUltimoNumeroNF(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_MODELO.AsString,
//                                                   DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsInteger,
//                                                   DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO_NFENFE_AMBIENTE.AsInteger);

      // Excluir Nota Fiscal
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Delete;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Delete;

    end;
    // Auditar se for diferente de Visualizar
    if ((Acao <> 'V') and (Acao <> 'DP')) then
    begin
      if Acao = 'NFE' then Acao := 'A';
      QryNovo := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO;
      UClassAuditoria.AuditarQuery('TB_NOTA_SERVICO', 'NOTA FISCAL SERVICO', vNotaID, vNotaNumero, Acao, getNow, QryAnterior, QryNovo, DMNotaFiscalServico.fdtrnsNotaFiscalServico, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
      DMNotaFiscalServico.fdtrnsNotaFiscalServico.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'DP') then
    begin
      if (not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active)) then
        Exit;
      // Excluir Bordero Recebimento Itens
      UClassNotaFiscalServico.ExcluirNotaFiscalItem(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger);
//      // Excluir Docs Referenciados
//      UClassNotaFiscalServico.ExcluirNotaRef(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger);
//      // Excluir Financeiro que já foram gerados
//      UClassNotaFiscalServico.ExcluiFinanceiro();
//      // Voltar numero da nota fiscal
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsInteger > 0) then
        UClassNotaFiscalServico.VoltarUltimoNumeroNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsInteger,
                                                     DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_AMBIENTE.AsInteger);

      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Delete;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Delete;
      if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
        DMNotaFiscalServico.fdtrnsNotaFiscalServico.Commit;
      if (Acao = 'I') then
        TGlobal.GetInstance.DeletarID('TB_NOTA_FISCAL', vId);
    end
    else
    begin
      if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.State in [dsEdit]) then
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Cancel;
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit]) then
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Cancel;
      if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
        DMNotaFiscalServico.fdtrnsNotaFiscalServico.Rollback;
    end;
  end;
  TNotaFiscalServicoTrib.FinalizarCadastroTrib(Botao, Acao);
  UClassNotaFiscalServico.FecharQuery;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vNatOpPadrao: TNaturezaOperacao;
begin
  if not(Assigned(pAbertura.pTransacao)) then
    DMNotaFiscalServico.fdtrnsNotaFiscalServico.StartTransaction;
  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassNotaFiscalServico.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NOTA_SERVICO');
    pAbertura.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString := 'A';
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DT_LANCAMENTO.AsDateTime := getNow;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime := getNow;

    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsFloat := 0;

    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_OUT_RETENCOES.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsFloat := 0; // Frete Padrao FOB - Por conta do Destinatário
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsFloat := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger := Tglobal.GetInstance.EmpCidade;


    // 2 - Incluir o novo registro
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_NOTAFISCAL.AsInteger := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_AMBIENTE.AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Post;
    if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Post;
    if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
      DMNotaFiscalServico.fdtrnsNotaFiscalServico.CommitRetaining;

    // Abrir Querys noavamente
    UClassNotaFiscalServico.AbrirQuery(pAbertura);
    // 6 - Colocar o Query NFE em modo de edição
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Edit;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Edit;
  end;
  if (Acao = 'A') or (Acao = 'NFE') or (Acao = 'DP') then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalServico.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Edit;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.SQL.Text;
    QryAnterior.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ns_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalServico.AbrirQuery(pAbertura);
  end;

  TNotaFiscalServicoTrib.IniciarCadastroTrib(Acao, pAbertura);
end;

function RetornarDescricao: string;
begin
 Result := DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_QUANTIDADE.AsString + ' x ' + DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_DESCRICAO.AsString
         + ' (BC ISS: ' + FormatFloat('R$,0.00', DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.AsCurrency)
         + iif(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO.AsCurrency > 0,
              ', Dedução: ' + FormatFloat('R$,0.00', DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO.AsCurrency), '')
         + ', Alíquota ISS: ' + FormatFloat(',0.00##', DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_ALIQ_ISS.AsCurrency)
         + ', Valor ISS: ' + FormatFloat(',0.00##', DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_ISS.AsCurrency) + ')';
end;

procedure CalcularValorServico;
var
  registro: TBookmark;
  vProduto: TProduto;
  vDescricao: String;
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit]) then
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Edit;

  if (DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.RecordCount > 0) then
  begin
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICOFC_VALOR_TOTAL.asCurrency := 0;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_MONTAR_DESCRICAO.AsString = 'S') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.Clear;

    DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Refresh;
    registro := DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.GetBookmark;
    DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.DisableControls;
    try
      DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.First;

      while not(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Eof) do
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICOFC_VALOR_TOTAL.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICOFC_VALOR_TOTAL.AsCurrency +
                                                                                    DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL.AsCurrency;

        // escrever outras informacoes
        // caso esteja preenchido la no servico
        // lucas 17/05/2023
        try
          vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_PRODUTO.AsINteger);
          if (vProduto.PrdInfAdProd <> '') and
             not(AnsiContainsStr(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.AsString,vProduto.PrdInfAdProd))
          then
          begin
               if DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.AsString = '' then
                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.AsString := vProduto.PrdInfAdProd
               else
                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.AsString := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.AsString + #13 + vProduto.PrdInfAdProd;
          end;
        finally
          FreeAndNil(vProduto);
        end;

        if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_MONTAR_DESCRICAO.AsString = 'S') then
        begin
          if (Trim(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString) = EmptyStr) then
             DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString := RetornarDescricao
          else
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString +'; '
                                                                                            + sLineBreak + RetornarDescricao;
        end;

        DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Next;
      end;

      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.asCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICOFC_VALOR_TOTAL.asCurrency;
    finally
      DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.EnableControls;
      if (Registro <> nil) and (DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.RecordCount > 0) then
      begin
        DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.GotoBookmark(Registro);
        DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.FreeBookmark(Registro);
      end;
    end;
  end;
end;

procedure CalcularBaseCalculo;
begin
  // Calcular Valor NOTA FISCAL
  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CALCULAR_MANUAL.AsString <> 'S') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO.AsCurrency > 0) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency :=
        TGlobal.getInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency *
                                        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO.AsCurrency / 100), 2);
    end;

    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency
                                                                             - DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency
                                                                             - DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency;
  end;

end;

procedure CalcularValorTotal;
begin
  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CALCULAR_MANUAL.AsString <> 'S') then
  begin
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency := 0;

    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency
                                                                                    + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString = 'S') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency
                                                                                    + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString = 'S') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency
                                                                                    + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString = 'S') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency
                                                                                    + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString = 'S') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency
                                                                                    + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString = 'S') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency
                                                                                    + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency;

    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency
                                                                             - DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO.AsCurrency
                                                                             - DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_OUT_RETENCOES.AsCurrency
                                                                             - DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency
                                                                             - DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsCurrency, 2);
    TNotaFiscalServicoTrib.CalcularValorRegraTributaria();
  end;
end;

procedure CalcularISS(pTipo: string);
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
    Exit;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
    Exit;

  if (pTipo = '%') then
  begin
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency := 0;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency *
                                                                                                                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency / 100), 2);
  end
  else
  if (pTipo = 'V') then  // Valor
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency > 0) then
      begin
        if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor in [AcbrNFseXConversao.TNFseProvedor.proFiorilli]) or (DMNFSe.ACBrNFSe.Configuracoes.Geral.Provedor in [proFiorilli])  then
          DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency * 100 /
                                                                                                                  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency), 4)
        else
          DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency * 100 /
                                                                                                                  DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency), 2);
      end;
  end;

  UClassNotaFiscalServico.CalcularValorTotal();
end;

procedure CalcularPIS(pTipo: string);
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
    Exit;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
    Exit;

  if (pTipo = '%') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency *
                                                                                                                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency / 100), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency := 0;
  end
  else
  if (pTipo = 'V') then  // Valor
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency * 100 /
                                                                                                                DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency := 0;
  end;

  UClassNotaFiscalServico.CalcularValorTotal();
end;

procedure CalcularCOFINS(pTipo: string);
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
    Exit;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
    Exit;

  if (pTipo = '%') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency *
                                                                                                                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency / 100), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency := 0;
  end
  else
  if (pTipo = 'V') then  // Valor
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency * 100 /
                                                                                                                DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency := 0;
  end;
  UClassNotaFiscalServico.CalcularValorTotal();
end;

procedure CalcularIR(pTipo: string);
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
    Exit;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
    Exit;

  if (pTipo = '%') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency *
                                                                                                                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency / 100), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency := 0;
  end
  else
  if (pTipo = 'V') then  // Valor
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency * 100 /
                                                                                                                DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency := 0;
  end;
  UClassNotaFiscalServico.CalcularValorTotal();
end;

procedure CalcularINSS(pTipo: string);
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
    Exit;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
    Exit;

  if (pTipo = '%') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency *
                                                                                                                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency / 100), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency := 0;
  end
  else
  if (pTipo = 'V') then  // Valor
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency * 100 /
                                                                                                                DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency := 0;
  end;
  UClassNotaFiscalServico.CalcularValorTotal();
end;

procedure CalcularCSLL(pTipo: string);
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
    Exit;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
    Exit;

  if (pTipo = '%') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency *
                                                                                                                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency / 100), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency := 0;
  end
  else
  if (pTipo = 'V') then  // Valor
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency > 0) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency * 100 /
                                                                                                                DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency), 2)
    else
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency := 0;
  end;
  UClassNotaFiscalServico.CalcularValorTotal();
end;

procedure CalcularValorNotaFiscal(Acao: string);
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit]) then
    Exit;
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    UClassNotaFiscalServico.CalcularValorServico;
    UClassNotaFiscalServico.CalcularBaseCalculo;
    UClassNotaFiscalServico.CalcularISS('%');
    UClassNotaFiscalServico.CalcularPIS('%');
    UClassNotaFiscalServico.CalcularCOFINS('%');
    UClassNotaFiscalServico.CalcularIR('%');
    UClassNotaFiscalServico.CalcularINSS('%');
    UClassNotaFiscalServico.CalcularCSLL('%');
    UClassNotaFiscalServico.CalcularValorTotal();

//    Servico.Valores.ValorLiquidoNfse := Servico.Valores.ValorServicos -
//        Servico.Valores.ValorPis - Servico.Valores.ValorCofins -
//        Servico.Valores.ValorInss - Servico.Valores.ValorIr -
//        Servico.Valores.ValorCsll - Servico.Valores.OutrasRetencoes -
//        Servico.Valores.ValorIssRetido - Servico.Valores.DescontoIncondicionado
//        - Servico.Valores.DescontoCondicionado;
  end;
end;

procedure MontarDescricao();
begin

end;

// Nota Fiscal Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Close;
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.ParamByName('nsi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.ParamByName('nsi_nota_servico').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Close;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
    vNotaItem := 'Item: ' + DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsString + ' - ' + DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A') then
    begin
      // Calcular totais Bordero
      if (Acao <> 'V') then
      begin
        UClassNotaFiscalServico.CalcularValorNotaServicoItem(Acao);
        // Se for serviço alimenta os dados NFSe da capa
        UClassNotaFiscalServico.CarregarProdutoServicoNFSe;
      end;

      // Gravar Nota Item
      if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.State in [dsEdit, dsInsert]) then
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM;
      UClassAuditoria.AuditarQuery('TB_NOTA_SERVICO', 'NOTA FISCAL SERVICO ITEM', vNotaID, vNotaItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMNotaFiscalServico.fdtrnsNotaFiscalServico, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Cancel;
  end;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NOTA_SERVICO.AsInteger := pAbertura.pInteger01;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_SEQUENCIA.AsInteger := UClassNotaFiscalServico.SequencialNotaFiscalItem(pAbertura.pInteger01);
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO.AsCurrency := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL.AsCurrency := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_DESCONTO.AsCurrency := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_QUANTIDADE.AsCurrency := 0;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_SUB_TOTAL.AsCurrency := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('nsi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('nsi_nota_servico').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('nsi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;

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
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Close;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.ParamByName('nsi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.ParamByName('nsi_nota_servico').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.ParamByName('nsi_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Open;
end;

function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nota_servico_item.nsi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_nota_servico_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_nota_servico_item.nsi_empresa = :nsi_empresa) and                     ');
    Query.SQL.Add('  (tb_nota_servico_item.nsi_nota_servico = :nsi_nota_servico) ');
    Query.ParamByName('nsi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nsi_nota_servico').AsInteger := pNotaFiscal;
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
    Query.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_servico_item             ');
    Query.SQL.Add(' where (nsi_empresa = :nsi_empresa) and       ');
    Query.SQL.Add('      (nsi_nota_servico = :nsi_nota_servico)  ');
    Query.ParamByName('nsi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nsi_nota_servico').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorNotaServicoItem(pAcao: string);
begin
  // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_QUANTIDADE.AsFloat *
                                                                                                           DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO.AsFloat), 2);

  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL.AsCurrency := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_SUB_TOTAL.AsCurrency -
                                                                             DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_DESCONTO.AsCurrency;

  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_BC_VALOR.AsFloat    :=  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL.AsCurrency
                                                                         - DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO.AsCurrency;

  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_ISS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_BC_VALOR.AsFloat *
                                                                                                           DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_ALIQ_ISS.AsFloat / 100), 2);


end;

function RetornaProximoNumeroNFSe(pIdNota, pSerie: Integer): Integer;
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
    Query.SQL.Add('select coalesce(tb_nota_servico_num.nsn_numero, 0) as numero ');
    Query.SQL.Add('from tb_nota_servico_num                                           ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_nota_servico_num.nsn_empresa = :nsn_empresa)                 ');
    Query.SQL.Add('  and (tb_nota_servico_num.nsn_serie = :nsn_serie)                 ');
    Query.SQL.Add('  and (tb_nota_servico_num.nsn_ambiente = :nsn_ambiente)           ');
    Query.ParamByName('nsn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nsn_serie').AsInteger := pSerie;
    Query.ParamByName('nsn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    vProximoNumero := Query.FieldByName('numero').AsInteger + 1;
    Query.Close;

    UClassNotaFiscalServico.AlterarUltimoNumeroNFSe(pIdNota, pSerie, vProximoNumero);


  finally
    FreeAndNil(Query);
  end;
  Result := vProximoNumero;
end;

procedure AlterarUltimoNumeroNFSe(pIdNota, pSerie, pNumero: Integer);
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;

    // Atualizar TB_NOTA_FISCAL_NUMERO
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into tb_nota_servico_num (nsn_empresa,         ');
    Query.SQL.Add('                                    nsn_nota_servico,     ');
    Query.SQL.Add('                                    nsn_serie,           ');
    Query.SQL.Add('                                    nsn_numero,          ');
    Query.SQL.Add('                                    nsn_ambiente)        ');
    Query.SQL.Add('                            values (:nsn_empresa,        ');
    Query.SQL.Add('                                    :nsn_nota_servico,    ');
    Query.SQL.Add('                                    :nsn_serie,          ');
    Query.SQL.Add('                                    :nsn_numero,         ');
    Query.SQL.Add('                                    :nsn_ambiente)       ');
    Query.SQL.Add(' matching(nsn_empresa, nsn_serie, nsn_ambiente)       ');


    Query.ParamByName('nsn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nsn_nota_servico').AsInteger := pIdNota;
    Query.ParamByName('nsn_serie').AsInteger := pSerie;
    Query.ParamByName('nsn_numero').AsInteger := pNumero;
    Query.ParamByName('nsn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
    Query.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
     DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirNumeroNotaFiscal(pIdNota, pAmbiente, pSerie, pNumero : integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_servico_num               ');
    Query.SQL.Add(' where (nsn_empresa = :nsn_empresa) and          ');
    Query.SQL.Add('       (nsn_nota_servico = :nsn_nota_servico) and  ');
    Query.SQL.Add('       (nsn_serie = :nsn_serie) and              ');
    Query.SQL.Add('       (nsn_numero = :nsn_numero) and            ');
    Query.SQL.Add('       (nsn_ambiente = :nsn_ambiente)            ');
    Query.ParamByName('nsn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nsn_nota_servico').AsInteger := pIdNota;
    Query.ParamByName('nsn_serie').AsInteger := pSerie;
    Query.ParamByName('nsn_numero').AsInteger := pNumero;
    Query.ParamByName('nsn_ambiente').AsInteger := pAmbiente;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function ValidarTributacaoDiferente(pProdServico: TProdutoServico): Boolean;
var
  vMensagem: String;
begin
  vMensagem:= EmptyStr;

  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString <> EmptyStr) and (pProdServico.PrdsCodNacional <> EmptyStr)
   and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString <> pProdServico.PrdsCodNacional)  then
    vMensagem := vMensagem + sLineBreak + 'LC116';

  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString <> EmptyStr) and (pProdServico.PrdsNbs <> EmptyStr)
    and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString <> pProdServico.PrdsNbs)  then
    vMensagem := vMensagem + sLineBreak + 'NBS';

  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString <> EmptyStr) and (pProdServico.PrdsCodMunicipal <> EmptyStr)
    and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString <> pProdServico.PrdsCodMunicipal)  then
    vMensagem := vMensagem + sLineBreak + 'Código Municipal';

  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString <> EmptyStr) and (pProdServico.PrdsCnae <> EmptyStr)
    and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString <> pProdServico.PrdsCnae)  then
    vMensagem := vMensagem + sLineBreak + 'CNAE';

  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_LOCAL_TRIB_NFSE.AsString = 'P') then
  begin
   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger > 0) and (pProdServico.PrdsRespRetencao > 0) and
    (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger <> pProdServico.PrdsRespRetencao)  then
     vMensagem := vMensagem + sLineBreak + 'Responsável retenção';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsInteger > 0) and (pProdServico.PrdsExigenciaISS > 0) and
    (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsInteger <> pProdServico.PrdsExigenciaISS)  then
     vMensagem := vMensagem + sLineBreak + 'Exigência ISS';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString <> EmptyStr) and (pProdServico.PrdsNrProcesso <> EmptyStr) and
    (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString <> pProdServico.PrdsNrProcesso)  then
     vMensagem := vMensagem + sLineBreak + 'Número Processo';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency <> pProdServico.PrdsAliqISS)  then
     vMensagem := vMensagem + sLineBreak + 'Alíquota ISS';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency <> pProdServico.PrdsAliqPIS)  then
     vMensagem := vMensagem + sLineBreak + 'Alíquota PIS';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString <> pProdServico.PrdsPisRetido)  then
     vMensagem := vMensagem + sLineBreak + 'PIS retido';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency <> pProdServico.PrdsAliqCofins)  then
     vMensagem := vMensagem + sLineBreak + 'Alíquota COFINS';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString <> pProdServico.PrdsCOFINSRetido)  then
     vMensagem := vMensagem + sLineBreak + 'COFINS retido';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency <> pProdServico.PrdsAliqCSLL)  then
     vMensagem := vMensagem + sLineBreak + 'Alíquota CSLL';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString <> pProdServico.PrdsCsllRetido)  then
     vMensagem := vMensagem + sLineBreak + 'CSLL retido';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency <> pProdServico.PrdsAliqIR)  then
     vMensagem := vMensagem + sLineBreak + 'Alíquota IR';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString <> pProdServico.PrdsIRRetido)  then
     vMensagem := vMensagem + sLineBreak + 'IR retido';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency <> pProdServico.PrdsAliqINSS)  then
     vMensagem := vMensagem + sLineBreak + 'Alíquota INSS';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString <> pProdServico.PrdsINSSRetido)  then
     vMensagem := vMensagem + sLineBreak + 'INSS retido';

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL.AsString <> pProdServico.PrdsIncentivadorCultural)  then
     vMensagem := vMensagem + sLineBreak + 'Incentivador Cultural';
  end;

  if (vMensagem <> EmptyStr) then
  begin
    Result := (MessageDlg('As tributações abaixo diferentes dos demais serviços:' + vMensagem + sLineBreak + 'Tem certeza que deseja incluir o serviço?', mtInformation, mbYesNo, 0) = mrYes);
    if not(Result) then
      raise Exception.Create('As tributações abaixo diferentes dos demais serviços:' + vMensagem + sLineBreak + 'Não é possível incluir o serviço');
  end
  else
    Result := True;
end;

procedure CarregarProdutoServicoNFSe();
var
  vProdServico: TProdutoServico;
begin
  vProdServico := TProdutoServico.RetonarProdutoServico(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsInteger);
  try
    if not(UClassNotaFiscalServico.ValidarTributacaoDiferente(vProdServico)) then
    begin
      exit;
    end;

    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString = EmptyStr) and (vProdServico.PrdsCodNacional <> EmptyStr)  then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString := vProdServico.PrdsCodNacional;

    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString = EmptyStr) and (vProdServico.PrdsNbs <> EmptyStr)  then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString := vProdServico.PrdsNbs;

    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString = EmptyStr) and (vProdServico.PrdsCodMunicipal <> EmptyStr)  then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString := vProdServico.PrdsCodMunicipal;

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString = EmptyStr) and (vProdServico.PrdsCnae <> EmptyStr)  then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString := vProdServico.PrdsCnae;

   if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_LOCAL_TRIB_NFSE.AsString = '')  then
   begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger := vProdServico.PrdsRespRetencao;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsInteger := vProdServico.PrdsExigenciaISS;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString    := vProdServico.PrdsNrProcesso;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency     := vProdServico.PrdsAliqISS;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString     := vProdServico.PrdsIssRetido;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency     := vProdServico.PrdsAliqPis;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString     := vProdServico.PrdsPisRetido;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency  := vProdServico.PrdsAliqCofins;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString  := vProdServico.PrdsCofinsRetido;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency    := vProdServico.PrdsAliqCsll;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString    := vProdServico.PrdsCsllRetido;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency      := vProdServico.PrdsAliqIr;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString      := vProdServico.PrdsIrRetido;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency    := vProdServico.PrdsAliqInss;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO.AsCurrency    := vProdServico.PrdsAliqDeducao;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString    := vProdServico.PrdsInssRetido;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL.AsString    := vProdServico.PrdsIncentivadorCultural;

      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_LOCAL_TRIB_NFSE.AsString := 'P';
   end;

  finally
    FreeAndNil(vProdServico);
  end;
end;

procedure VoltarUltimoNumeroNFSe(pSerie, pAmbiente: Integer);
var
  Query: TFDQuery;
  vUltimoNumero, vUltimaNota: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_nota_servico_num.nsn_nota_servico nota, ');
    Query.SQL.Add('coalesce(tb_nota_servico_num.nsn_numero, 0) - 1 numero ');
    Query.SQL.Add('from tb_nota_servico_num                                           ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_nota_servico_num.nsn_empresa = :nsn_empresa)                 ');
    Query.SQL.Add('  and (tb_nota_servico_num.nsn_serie = :nsn_serie)                 ');
    Query.SQL.Add('  and (tb_nota_servico_num.nsn_ambiente = :nsn_ambiente)           ');
    Query.ParamByName('nsn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nsn_serie').AsInteger := pSerie;
    Query.ParamByName('nsn_ambiente').AsInteger := pAmbiente;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    vUltimoNumero := Query.FieldByName('numero').AsInteger;
    vUltimaNota   := Query.FieldByName('nota').AsInteger;
    Query.Close;

    UClassNotaFiscalServico.AlterarUltimoNumeroNFSe(vUltimaNota, pSerie, vUltimoNumero);


  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryNFSE(pAbertura: TParametro);
begin
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Close;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.ParamByName('nfse_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.ParamByName('nfse_notafiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Open;
end;

procedure AtualizarDadosNFSe();
var
  vStatus, vChaveCorreta, vXML: string;
  wsAmbinete, wsProtocolo, wsMotivo :String;
  wsDataRecebimento: TDateTime;
  i, wsStat: integer;
  vStatusTemp: TStatusNFSe;
begin
  try
    // Gravar Dados Consulta
    if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Edit;
    if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Edit;

    if (usarNFSeX) then
    begin
      if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = ACBrNFSeXConversao.TnfseProvedor.proIPM) and
         (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Versao = ACBrNFSeXConversao.TVersaoNFSe.ve100) then
      begin
        if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Sucesso) then
        begin
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Situacao = '1') then
            vStatusTemp := TStatusNFSe.snNormal
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Situacao = '2') then
             vStatusTemp := TStatusNFSe.snCancelado;
          vXML := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.XmlRetorno;
          DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.NumeroNota;
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_PROTOCOLO_AUT.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Protocolo;
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Protocolo;
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Link <> EmptyStr) then
            DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Link
          else
            DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString := UClassNFSeX.GerarLink(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString,
                                                                                              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString);
        end
        else
        if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Sucesso) then
        begin
          vStatusTemp := TStatusNFSe.snNormal;
          vXML := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.XmlRetorno;
          DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.NumeroNota;
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_PROTOCOLO_AUT.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Protocolo;
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Link <> EmptyStr) then
            DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Link
          else
            DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString := UClassNFSeX.GerarLink(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString,
                                                                                              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString)
        end;


        // Atualizar Status NF
        if ((vStatusTemp = TStatusNFSe.snNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
        begin
          vStatus := 'T';
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString := vXML;
        end
        else
        // Atualizar Status NF
        if ((vStatusTemp = TStatusNFSe.snCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
        begin
          vStatus := 'C';
          if Assigned(DMNFSe.ACBrNFSeX.WebService.CancelaNFSe) then
          begin
            DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_DATA_HORA_CANC.AsDateTime := DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.Data;
            if Assigned(DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.InfCancelamento) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO.AsString  := DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.InfCancelamento.CodCancelamento;
              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_MOTIVO_CANCELAMENTO.AsString := DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.InfCancelamento.MotCancelamento;
            end;
          end;
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString := vXML;
        end;
        UClassNFSeX.AtualizarStatusNotaFiscal(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                                DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString,
                                              vStatus, DMNotaFiscalServico.fdtrnsNotaFiscalServico);

      end
      else
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.CodigoVerificacao;
        if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Link <> EmptyStr) then
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Link;
        try
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_ID.AsString := UClassNFSeX.RetornarIDXML(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe);
        except
        end;
        // Atualizar Status NF
        if ((DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse = TStatusNFSe.snNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
        begin
          vStatus := 'T';
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe;
        end
        else
        // Atualizar Status NF
        if ((DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse = TStatusNFSe.snCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
        begin
          vStatus := 'C';
          if Assigned(DMNFSe.ACBrNFSeX.WebService.CancelaNFSe) then
          begin
            DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_DATA_HORA_CANC.AsDateTime := DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.Data;
            if Assigned(DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.InfCancelamento) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO.AsString  := DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.InfCancelamento.CodCancelamento;
              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_MOTIVO_CANCELAMENTO.AsString := DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.InfCancelamento.MotCancelamento;
            end;
          end;
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe;
        end;
        UClassNFSeX.AtualizarStatusNotaFiscal(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                                DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString,
                                              vStatus, DMNotaFiscalServico.fdtrnsNotaFiscalServico);
      end;
    end
    else
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString := DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Numero;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString := DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.CodigoVerificacao;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_ID.AsString := DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.InfID.ID;
      // Atualizar Status NF
      if ((DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
      begin
        vStatus := 'T';
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString := DMNFSe.ACBrNFSe.NotasFiscais.Items[0].XMLNFSe;
      end
      else
      // Atualizar Status NF
      if ((DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
      begin
        vStatus := 'C';
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_DATA_HORA_CANC.AsDateTime := DMNFSe.ACBrNFSe.WebServices.CancNfse.DataHora;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO.AsString  := DMNFSe.ACBrNFSe.WebServices.CancNfse.CodigoCancelamento;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_MOTIVO_CANCELAMENTO.AsString := DMNFSe.ACBrNFSe.WebServices.CancNfse.MotivoCancelamento;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString := DMNFSe.ACBrNFSe.NotasFiscais.Items[0].XMLNFSe;
      end;
      UClassNFSe.AtualizarStatusNotaFiscal(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsInteger, vStatus, DMNotaFiscalServico.fdtrnsNotaFiscalServico);
    end;
  finally
    if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Post;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Post;
    if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
      DMNotaFiscalServico.fdtrnsNotaFiscalServico.CommitRetaining;
  end;
end;

function AbrirTelaNotaFiscal(pNotaFiscal: integer; pAcao: string): Boolean;
var
  ParametroAberturaNFe: TParametro;
begin
  Result := False;
  try
    ParametroAberturaNFe.pInteger01 := pNotaFiscal;
    FrmManNotaFiscalServico := TFrmManNotaFiscalServico.Create(nil, pAcao, ParametroAberturaNFe);
    Result := FrmManNotaFiscalServico.ShowModal = mrOk;
  finally
    FrmManNotaFiscalServico.Release;
  end;
 end;

procedure GerarNotaFiscal;
begin
  // Gerando
  try
    // validar se o tomador é de muriaé e esta sem a inscricao municipal cadastrada.
    usarNFSeX := (TGlobal.GetInstance.EmpnTipoNFSe = 'NFSeX');

    if ((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.asString = 'MURIAE') or
       (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.asString = 'MURIAÉ')) and
       (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.asString = '') and
       (Length(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.AsString) = 14) and
       ((TGlobal.GetInstance.CidNome = 'MURIAE') or (TGlobal.GetInstance.CidNome = 'MURIAÉ')) then
    begin
      raise Exception.Create('Tomador sem Inscrição Municipal.');
    end;
    // Preencher NF-e
    if (usarNFSeX) then
    begin
      DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
      UClassNFSeX.PreencherDadosNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger, DMNotaFiscalServico.fdtrnsNotaFiscalServico);
      UClassNFSeX.GerarNotaFiscal(DMNotaFiscalServico.fdtrnsNotaFiscalServico);
    end
    else
    begin
      // Limpar componente acbr e mandar preencher
      DMNFSe.ACBrNFSe.NotasFiscais.Clear;
      // Preencher NF-e
      UClassNFSe.PreencherDadosNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger, DMNotaFiscalServico.fdtrnsNotaFiscalServico);
      UClassNFSe.GerarNotaFiscal(DMNotaFiscalServico.fdtrnsNotaFiscalServico);
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao gerar: ' + sLineBreak + E.Message);
    end;
  end;
end;

procedure AssinarNotaFiscal;
begin
 // Assinando
  try
    if (usarNFSeX) then
    begin
      UClassNFSeX.AssinarNotaFiscal();
    end
    else
    begin
      UClassNFSe.AssinarNotaFiscal();
    end;
  except
    on E: Exception do
    begin
      // Alterar status pra erro validação
//      UclassNFe.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 'E', DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
      raise Exception.Create('Erro ao assinar: ' + sLineBreak + E.Message);
    end;
  end;
end;

procedure ValidarSchemaNotaFiscal;
begin
 // Validando NF-e
  try
    if (usarNFSeX) then
    begin
      UClassNFSeX.ValidarNotaFiscal();
    end
    else
    begin
      UClassNFSe.ValidarNotaFiscal();
    end;
  except
    on E: Exception do
    begin
      // Alterar status pra erro validação
//      UclassNFe.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 'E', DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
      raise Exception.Create('Erro ao validar schema: ' + sLineBreak + E.Message);
    end;
  end;
end;

procedure ValidarRegrasNotaFiscal;
var
  vMensagem: String;
begin
  vMensagem := EmptyStr;
  if (usarNFSeX) then
  begin

  end
  else
  begin
    if not(DMNFSe.ACBrNFSe.NotasFiscais.ValidarRegrasdeNegocios(vMensagem)) then
    begin
      // Alterar status pra erro validação
      raise Exception.Create('Erro Validar Regras: ' + sLineBreak + vMensagem);
    end;
  end;
end;

procedure TransmitirNotaFiscal;
begin
  // Transmitindo NF-e
  try
    if (usarNFSeX) then
    begin
      UClassNFSeX.TransmitirNotaFiscal(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger, DMNotaFiscalServico.fdtrnsNotaFiscalServico, False);
    end
    else
    begin
      UClassNFSe.TransmitirNotaFiscal(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger, DMNotaFiscalServico.fdtrnsNotaFiscalServico, False);
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Nota código: ' + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString + sLineBreak + E.Message);
    end;
  end;
end;

procedure EnviarEmailNotaFiscal(pEmail: string);
begin
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'ENVIANDO NFS-e POR EMAIL', 'E');
  try
    if (usarNFSeX) then
    begin
      DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
      UClassNFSeX.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
    end
    else
    begin
      DMNFSe.ACBrNFSe.NotasFiscais.Clear;
      UClassNFSe.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
      UClassNFSe.EnviarEmailNFe(DMNotaFiscalServico.fdtrnsNotaFiscalServico, pEmail);
    end;
  finally
    FreeAndNil(FrmLoadingNFe);
  end;
end;

function GerarTransmitirNotaFiscal(pNotaFiscal: Integer; pEmail: string = ''; pDispararErro: Boolean = True; pDispararRaise: Boolean = False): Boolean;
var
  ParametroAberturaNFe: TParametro;
begin
  Result := False;
  ParametroAberturaNFe.pInteger01 := pNotaFiscal;
  try
    UClassNotaFiscalServico.IniciarCadastro('NFE', ParametroAberturaNFe);
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T') or (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C') then
    begin
      Result := True;
      Exit;
    end;
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Transmitindo NFS-e', 'G');
    try
      if (usarNFSeX) then
      begin
        UClassNFSeX.ConfigurarComponente();
      end
      else
      begin
        UClassNFSe.ConfigurarComponenteNFSE();
      end;

      // Gerar
      FrmLoadingNFe.mmoResposta.Lines.Add('Gerando XML');
      try
        UClassNotaFiscalServico.GerarNotaFiscal;
      finally
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
      end;
      // Assinar
      FrmLoadingNFe.mmoResposta.Lines.Add('Assinando XML');
      UClassNotaFiscalServico.AssinarNotaFiscal;
//      //Validar Schema
//      FrmLoadingNFe.mmoResposta.Lines.Add('Validando Schemas');
//      UClassNotaFiscalServico.ValidarSchemaNotaFiscal;
//      // Validar Regras
//      FrmLoadingNFe.mmoResposta.Lines.Add('Validando Regras de Negócio');
//      UClassNotaFiscalServico.ValidarRegrasNotaFiscal;

      // Transmitir
      FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo XML');
      try
        UClassNotaFiscalServico.TransmitirNotaFiscal;
      finally
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
      end;
      Result := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T';
      FreeAndNil(FrmLoadingNFe);
      if (pEmail <> EmptyStr) then
      begin
        // Enviar Email
        UClassNotaFiscalServico.EnviarEmailNotaFiscal(pEmail);
      end;

      if (usarNFSeX) then
      begin
        DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
        UClassNFSeX.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
        UClassNFSeX.ConfigurarEnvioEmailRelatorios(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);
        UClassNFSeX.ImprimeDanfeNotaFiscal;
      end
      else
      begin
        DMNFSe.ACBrNFSe.NotasFiscais.Clear;
        UClassNFSe.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
        UClassNFSe.ConfigurarEnvioEmailRelatorios(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);
        UClassNFSe.ImprimeDanfeNotaFiscal;
      end

    finally
      if (Assigned(FrmLoadingNFe)) then
        FreeAndNil(FrmLoadingNFe);
      UClassNotaFiscalServico.FinalizarCadastro('CON', 'NFE');
    end;
  except
    on E: Exception do
    begin
      if (pDispararErro) then
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0)
      else
      if (pDispararRaise) then
        raise Exception.Create(E.Message);
    end;
  end;
end;

function ImportarServicoNFCe(pRegistros: TCxGridDBTableView; pNatOper: integer): Boolean;
var
  I, vNota: Integer;
  vNumero, vSql: String;
  vHint: THintWindow;
  pParametro: TParametro;
  vServico: TProdutoServico;
  vNaturezaOperacao: TNaturezaOperacao;
begin
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... IMPORTANDO A(S) NFC-e!', 1000);

  Result := False;
  
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(pNatOper);

  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      if (i = 0) then
        vSql := '(';

      vNota := StrToIntDef(VarToStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('NF_ID').Index]), 0);
      vNumero := VarToStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('NF_NUMERO').Index]);

      vSql := vSql + '(tb_nota_fiscal.nf_id = ' + QuotedStr(IntToStr(vNota)) + ')';

      if not(I = (pRegistros.Controller.SelectedRecordCount - 1)) then
        vSql := vSql + ' or ';
    end;

    if not(vSql = EmptyStr) then
      vSql := vSql + ')';

    UClassNotaFiscalServico.AbrirQueryImportarNFCe(vSql);

    if (DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.RecordCount > 0) then
    begin
      DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.First;

      while not(DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.Eof) do
      begin
        vServico := TProdutoServico.RetonarProdutoServico(DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONFI_PRODUTO.AsInteger);
        try
          pParametro.pInteger01 := 0;
          UClassNotaFiscalServico.IniciarCadastro('I', pParametro);
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger := vNaturezaOperacao.NopId;
            //DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsInteger := vNaturezaOperacao.NopSerie;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsInteger := UClassNotaFiscalServico.RetornaProximoNumeroNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                                                                                                                      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsInteger);
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONF_PESSOA.AsInteger;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.AsString := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICOPES_RSOCIAL_NOME.AsString;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString := vServico.PrdsCodNacional;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString := vServico.PrdsCodMunicipal;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString := vServico.PrdsCnae;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString := vServico.PrdsNbs;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONFI_VALOR_TOTAL.AsCurrency;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONFI_CIDADE_FG.AsInteger;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.AsInteger := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONFI_CIDADE_INCIDENCIA.AsInteger;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONFI_DESCRICAO.AsString;
            //DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO.AsInteger := vNaturezaOperacao.NopNFSeTributacao;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger := vServico.PrdsRespRetencao;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsInteger := vServico.PrdsExigenciaISS;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString := vServico.PrdsNrProcesso;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL.AsString := vServico.PrdsIncentivadorCultural;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString := UClassNotaFiscalServico.MontarObservacao(vSql,
                                                                                                                                     DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONF_PESSOA.AsInteger);

            if (vNaturezaOperacao.NopRegraTributaria > 0) then
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger := vNaturezaOperacao.NopRegraTributaria
            else
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.Clear;

            if (vServico.PrdsAliqISS > 0) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString := vServico.PrdsIssRetido;
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency := vServico.PrdsAliqISS;

            end;

            if (vServico.PrdsAliqPIS > 0) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString := vServico.PrdsPisRetido;
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency := vServico.PrdsAliqPIS;
            end;

            if (vServico.PrdsAliqCofins > 0) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString := vServico.PrdsCofinsRetido;
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency := vServico.PrdsAliqCofins;
            end;

            if (vServico.PrdsAliqIR > 0) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString := vServico.PrdsIRRetido;
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency := vServico.PrdsAliqIR;
            end;

            if (vServico.PrdsAliqINSS > 0) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString := vServico.PrdsInssRetido;
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency := vServico.PrdsAliqINSS;
            end;

            if (vServico.PrdsAliqCSLL > 0) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString := vServico.PrdsCSLLRetido;
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency := vServico.PrdsAliqCSLL;
            end;

            if (vServico.PrdsAliqDeducao > 0) then
            begin
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO.AsCurrency := vServico.PrdsAliqDeducao;
              DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency *
                                                                                                                        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO.AsCurrency / 100), 2);
            end;

            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONFI_ISS_VALOR_DESC_INCOND.AsCurrency; // ??
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsCurrency := DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICONFI_ISS_VALOR_DESC_CONDIC.AsCurrency;  // ??

            UClassNotaFiscalServico.CalcularValorNotaFiscal('I');

          UClassNotaFiscalServico.FinalizarCadastro('CON', 'I')
        finally
          FreeAndNil(vServico);
        end;

        DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.Next;
      end;
    end;
  finally
    FreeAndNil(vNaturezaOperacao);
    FreeAndNil(vHint);
  end;

  Result := True;
end;

Procedure AbrirQueryImportarNFCe(pSql: string);
var
  SqlPadrao: String;
begin
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO);
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Clear;
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add(SqlPadrao);
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add(' where                                                                             ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('    (                                                                              ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                            ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('    and                                                                            ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add(pSql);
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('    and                                                                            ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('       (tb_nota_fiscal_item.nfi_tipo_produto = ''S'')                              ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('                                                                                   ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('    )                                                                              ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add(' group by                                                                          ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                                              ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_descricao,                                            ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_cod_municipio,                                    ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_cod_serv_nacional,                                ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_cod_serv_municipal,                               ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_cod_mun_fg,                                       ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_cod_sit_trib,                                     ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_cod_pais,                                         ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_ind_exigibilidade,                                ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_nr_processo,                                      ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_ind_incentivo,                                    ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_iss_retido,                                           ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_cidade_incidencia,                                    ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_nota_fiscal_item.nfi_cidade_fg,                                            ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_produto.prd_descricao,                                                     ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     tb_produto.prd_codigo,                                                        ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     case when tb_cliente.cli_regime = ''C'' then null                             ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('                                             else tb_nota_fiscal.nf_pessoa         ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     end,                                                                          ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     case when tb_cliente.cli_regime = ''C'' then null                             ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('                                             else tb_pessoa.pes_rsocial_nome       ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.SQL.Add('     end                                                                           ');
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryLISTA_NFCe_SERVICO.Open();

end;

Function MontarObservacao(pSql: string; pPessoa: integer): string;
var
  SqlPadrao, vObservacao: String;
begin
  vObservacao := EmptyStr;
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO);
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Clear;
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add(SqlPadrao);
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add(' where                                                                             ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('    (                                                                              ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                            ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('    and                                                                            ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add(pSql);
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('    and                                                                            ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('       (tb_nota_fiscal_item.nfi_tipo_produto = ''S'')                              ');

  if Not(pPessoa > 0) then
    DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add(' and  (tb_cliente.cli_regime = ''C'')                                            ')
  else
  begin
    DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add(' and  (tb_nota_fiscal.nf_pessoa = :nf_pessoa)                                    ');
    DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.ParamByName('nf_pessoa').AsInteger := pPessoa;
  end;

  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('    )                                                                              ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add(' group by                                                                          ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('    case when tb_cliente.cli_regime = ''C'' then null                              ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('                                            else tb_pessoa.pes_rsocial_nome        ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('    end,                                                                           ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.SQL.Add('    tb_nota_fiscal.nf_numero                                                       ');
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.Open();

  if (DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.RecordCount > 0) then
  begin
    DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.First;
    vObservacao := 'NFC-e vinculado(s): ';
    while not(DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.Eof) do
    begin
      vObservacao := vObservacao + DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICONF_NUMERO.AsString;

      DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.Next;

      if not(DMNotaFiscalServico.fdqryMONTAR_OBS_SERVICO.Eof) then
        vObservacao := vObservacao + ', ';
    end;

    vObservacao := vObservacao + '.';
  end;

  Result := vObservacao;
end;

procedure EnviarWhatsAppNFSe();
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vReplayTo: TStringList;
 vAssunto, vDestinatario, vMsg: string;
 i: Integer;
 Funcoes: TFuncoesClient;
 vRetorno, Arquivo, ArquivoXML: String;
 vHint: THintWindow;
begin
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vReplayTo := TstringList.Create;
  vMensagem := TstringList.Create;

  try
    if TGlobal.GetInstance.EmpcWhatsUPTipo = 'A' then
    begin
      DMBase.conWhatsUp.Host := TGlobal.GetInstance.EmpcWhatsUpIp;
      DMBase.conWhatsUp.Port := StrToIntDef(TGlobal.GetInstance.EmpcWhatsUpPorta, 0);
      Funcoes := TFuncoesClient.Create(DMBase.conWhatsUp, false);
    end;

    try
      vDestinatario := UClassNotaFiscalServico.RetornarCelularDestinatario(DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsInteger);

//      if (vDestinatario = EmptyStr) then
//      begin
//        vDestinatario := UClassMapaMesa.RetornarValorTecladoTouch('Whatsapp para NFS-E ' + DMNotaFiscalServico.fdqryLISTA_NOTA_FISCAL_SERVICONS_ID.AsString, false);
//      end;

      if (vAssunto <> EmptyStr) then
        vAssunto := vAssunto
      else
        vAssunto := DMNFSe.ACBrMail.Subject;

      if (vMsg <> EmptyStr) then
        vMensagem.Text := vMsg
      else
      begin
        vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal de Serviço emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
        vMensagem.Add('Número: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero);
      end;

      Arquivo := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta) + '\' + TGlobal.GetInstance.RemovePalavra
        (ExtractFileName(UpperCase(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NomeArq)), '-NFSE.XML') + '-NFSE.PDF';

      ArquivoXml := DMNFSe.ACBrNFSeX.Configuracoes.Arquivos.GetPathGer(0) + '\' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NomeArq;

      try
        try
          if TGlobal.GetInstance.EmpcWhatsUPTipo = 'N' then
          begin
            TWppManager.Request(hmPost, wrPDF, wpAceito, vDestinatario, ' ', Arquivo);
            TWppManager.Request(hmPost, wrImagem, wpAceito, vDestinatario, ' ', ArquivoXml);
            vRetorno := '0';
          end
          else
          begin
            vRetorno := Funcoes.waArquivo('', vDestinatario, TGlobal.GetInstance.EmpId, Arquivo, '');
            vRetorno := Funcoes.waArquivo('', vDestinatario, TGlobal.GetInstance.EmpId, ArquivoXml, '');
          end;

          if (vRetorno <> '0') then
            MessageDlg(vRetorno , mtWarning, [mbOK], 0)
          else
          begin
            if TGlobal.GetInstance.EmpcWhatsUPTipo = 'N' then
              TWppManager.Request(hmPost, wrMensagem, wpEnviando, vDestinatario, vMensagem.Text, '')
            else
              Funcoes.waMensagem(vMensagem.Text, vDestinatario, TGlobal.GetInstance.EmpId);

            vHint := TGlobal.GetInstance.MensagemAviso('WhatsApp com NFS-e enviada com sucesso!', 1000);
            try
            finally
              FreeAndNil(vHint);
            end;
          end;
        except
          on E : Exception do
          begin
            MessageDlg('Erro ao enviar mensagem Whatsapp. ' + sLineBreak +
                       'Verifique se WhatsUP foi iniciado.' + sLineBreak +
                       'Verifique se o celular ' + Tglobal.GetInstance.FormataTelefone(vDestinatario) + ' está correto,' , mtWarning, [mbOK], 0);
          end;
        end
      finally
        if TGlobal.GetInstance.EmpcWhatsUPTipo = 'A' then
        FreeAndNil(Funcoes);
      end;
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
    vReplayTo.Free;
  end;
end;

function RetornarCelularDestinatario(pNota: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                      ');
    Query.SQL.Add('   tb_pessoa.pes_celular                                                     ');
    Query.SQL.Add('from tb_nota_servico                                                         ');
    Query.SQL.Add('  inner join tb_pessoa on (tb_nota_servico.ns_pessoa = tb_pessoa.pes_id)     ');
    Query.SQL.Add('where                                                                        ');
    Query.SQL.Add('  (                                                                          ');
    Query.SQL.Add('     (tb_nota_servico.ns_empresa = :ns_empresa)                              ');
    Query.SQL.Add('  and                                                                        ');
    Query.SQL.Add('     (tb_nota_servico.ns_id = :ns_id)                                        ');
    Query.SQL.Add('  )                                                                          ');
    Query.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ns_id').AsInteger := pNota;
    Query.Open();
    Result := Query.FieldByName('pes_celular').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarStatusNF(pNota: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                      ');
    Query.SQL.Add('   NS_STATUS_NFSE                                                      ');
    Query.SQL.Add('from tb_nota_servico                                                         ');
    Query.SQL.Add('where                                                                        ');
    Query.SQL.Add('  (                                                                          ');
    Query.SQL.Add('     (tb_nota_servico.ns_empresa = :ns_empresa)                              ');
    Query.SQL.Add('  and                                                                        ');
    Query.SQL.Add('     (tb_nota_servico.ns_id = :ns_id)                                        ');
    Query.SQL.Add('  )                                                                          ');
    Query.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ns_id').AsInteger := pNota;
    Query.Open();
    Result := Query.FieldByName('NS_STATUS_NFSE').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

end.
