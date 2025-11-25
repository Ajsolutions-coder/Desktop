unit UClassConhecimentoTransp;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, pcnConversao,
  UClassSeguradora;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryCTe(pStatus, pTipoEmissao, pNumero, pNatOp, pTomador, pCliente, pVeiculo:string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AlterarUltimoNumeroCTe(pModelo: string; pIdCTe, pSerie, pNumero: Integer);
  function RetornaProximoNumeroCTe(pModelo: string; pSerie: Integer): Integer;
  procedure ExcluirNumeroCTe(pModelo : string; pAmbiente, pSerie : integer);
  procedure VoltarUltimoNumeroCTe(pModelo: string; pSerie, pAmbiente: Integer);
  procedure CalcularImpostosCte();
  procedure IncluirTomador(pCNPJCPF: string);
  procedure AlterarSelecaoCTes(pValor: string);
  procedure DesmarcarTodosCTes(pTransacao: TFDTransaction; pEmpresa: integer = 0);
  function RetornarPesoCte(pConhecTransp: Integer; pUnidade: string): Currency;
  procedure VerificarSelecao();


  // CTE
  procedure AbrirQueryCTe(pAbertura: TParametro);
  procedure AtualizarDadosCTe();

  // CTe Docs
  procedure AbrirQueryListaDocs(pAbertura: TParametro);
  procedure FecharQueryListaDocs();
  procedure AbrirQueryDocs(pAbertura: TParametro);
  function SequencialCTeDocs(pConhecimentoTransp: Integer): Integer;
  procedure ExcluirCTeDocumentos(pConhecimentoTransp: Integer);

  procedure IniciarCadastroCTeDoc(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroCTeDoc(Botao, Acao: string);

  // CTE Serviços
  procedure AbrirQueryListaServ(pAbertura: TParametro);
  procedure FecharQueryListaServ();
  function SequencialCteServicos(pConhecimentoTransp: Integer): Integer;
  procedure ExcluirCTeServ(pConhecimentoTransp: Integer);
  procedure IncluirCTeServico(pConhecimento: integer; pDescricao: string; pValor: Currency);

  // CTE Qtdes Carga
  procedure AbrirQueryListaQtdes(pAbertura: TParametro);
  procedure FecharQueryListaQtdes();
  function SequencialCteQtdes(pConhecimentoTransp: Integer): Integer;
  procedure ExcluirCTeQtde(pConhecimentoTransp: Integer);
  function RetornarQtdeCTE(pConhecimento: Integer): Currency;

  procedure IncluirCTeQtdes(pConhecimento: integer; pUN, pDescricao: string; pQtde: Currency);

  // Importar Notas Fiscais Gerando CTE
  procedure AlterarSelecaoNotasFiscais(pValor: string);
  procedure AbrirQuerySelNotas(pEmpresa, pCarga, pPedido, pNrNotaFiscal: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure ImportarNotasFiscais();

  // CTe Inutilizadas
  procedure AbrirQueryCTeInutilizados();
  procedure FecharQueryCTeInutilizados();
  procedure IncluirSequenciaCTeInutilizados(pAmbiente, pSerie, pNrInicial, pNrFinal, pAno, pCodRetorno: Integer; pModelo, pProtocolo, pMsgRetorno, pJustificativa, pXML: string; pDataHoraInut: TDateTime);
  procedure IncluirCTeInutilizado(pModelo: String; pSerie, pNumero, pAmbiente: Integer);

  // Transmitir Varias
  procedure ConsultarStatusCTe();
  procedure PreencherLote();
  procedure GerarCTe();
  procedure ValidarCTe();
  procedure AssinarCTe();
  procedure TransmitirCTe();
  procedure TransmitirCTeSelecionado(pEnviarEmail: Boolean);
  procedure ImprimirCTeSelecionado();

  procedure AdicionarCTeSelecionadas();
  procedure SalvarXmlCTeSelecionadas(pDiretorio: String);

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo, QryAnteriorDoc, QryNovoDoc: TFDQuery;
    vAcaoManutencao: string;
implementation

uses UDMConhecimentoTransporte, UClassAuditoria, UClassCidade, UDMCidade,
  UDMCTe, UClassCTE, UClassConhecimentoTranspPessoa,
  UDMConhecimentoTranspPessoa, UClassCliente, UDMCliente,
  UClassNaturezaOperacao, ULoadingNFe;

procedure AbrirQueryLista;
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Close;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('cte_dt_emissao').AsDate := getDate;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Open();
end;

procedure FecharQueryLista;
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Close;
  if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
    DMConhecimentoTransp.fdtrnsConhecimentoTransp.Commit;
end;

procedure FiltrarQueryCTe(pStatus, pTipoEmissao, pNumero, pNatOp, pTomador, pCliente, pVeiculo:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP);
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Clear;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(SqlPadrao);
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' where (tb_conhecimento_transp.cte_empresa = :cte_empresa )');

  if (pStatus <> EmptyStr) then
  begin
    if pStatus = 'T' then
    begin
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and ((tb_conhecimento_transp.cte_status = ''T'')' );
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' or (tb_conhecimento_transp.cte_status = ''E''))' );
    end
    else
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_status = ''' + pStatus + ''')' );
  end;

  if (pTipoEmissao <> EmptyStr) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp_cte.cte_forma_emissao = ' + pTipoEmissao + ')' );

  if (pNumero <> EmptyStr) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_numero = ' + pNumero + ')' );

  if (pNatOp <> EmptyStr) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_natureza_operacao = ' + pNatOp + ')' );

  if (pTomador <> EmptyStr) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_ind_tomador = ' + pTomador + ')' );

  if (pCliente <> EmptyStr) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_tomardor = ' + pCliente + ')' );

  if (pVeiculo <> EmptyStr) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_veiculo = ' + pVeiculo + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Add(' order by tb_conhecimento_transp.cte_id desc');
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Open();
end;

procedure AbrirQueryLookups();
begin
  DMCidade.fdqryPESQUISA_CIDADE.Open;
end;

procedure FecharQueryLookups();
begin
  DMCidade.fdqryPESQUISA_CIDADE.Close;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir todas Querys Lookups Necessárias
  UClassConhecimentoTransp.AbrirQueryLookups();

  // Abrir Query Lista Docs
  UClassConhecimentoTransp.AbrirQueryListaDocs(pAbertura);

  // Abrir Query Lista Qtdes
  UClassConhecimentoTransp.AbrirQueryListaQtdes(pAbertura);

  // Abrir Query Lista Servicos
  UClassConhecimentoTransp.AbrirQueryListaServ(pAbertura);

  // Abrir Query NFe
  UClassConhecimentoTransp.AbrirQueryCTe(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Close;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.ParamByName('cte_id').AsInteger := pAbertura.pInteger01;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Open;

end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaNumero: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsString;
    vNotaNumero := 'CT-e: ' + DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NUMERO.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais CT-e
//      UClassConhecimentoTransp.CalcularValorNotaFiscal(Acao);

      // Gravar Nota Fiscal
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.State in [dsEdit, dsInsert]) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Post;

      // Gravar NFE
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.State in [dsEdit, dsInsert]) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Post;
      // Comitar e fechar Transação

      if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
        DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;
    end
    else
    if ((Acao = 'V') or (Acao = 'CTE')) then
    begin
      // Gravar Nota Fiscal
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.State in [dsEdit, dsInsert]) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Post;

      // Gravar NFE
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.State in [dsEdit, dsInsert]) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Post;

      // Comitar e fechar Transação
      if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
        DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir Financeiro Gerado
//      UClassConhecimentoTransp.ExcluiFinanceiro();

       // Excluir Documento
      UClassConhecimentoTransp.ExcluirCTeDocumentos(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger);
       // Excluir Qtdes
      UClassConhecimentoTransp.ExcluirCTeQtde(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger);
       // Excluir Serviços
      UClassConhecimentoTransp.ExcluirCTeServ(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger);

      // Excluir NFE
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Delete;
      // Excluir Nota Fiscal
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Delete;

      // Comitar e fechar Transação
      if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
        DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'CTE' then Acao := 'A';
      QryNovo := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP;
      UClassAuditoria.AuditarQuery('TB_CONHECIMENTO_TRANSP', 'CONHECIMENTO TRANSPORTE', vNotaID, vNotaNumero, Acao, getNow, QryAnterior, QryNovo, DMConhecimentoTransp.fdtrnsConhecimentoTransp, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
      DMConhecimentoTransp.fdtrnsConhecimentoTransp.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
       // Excluir Documento
      UClassConhecimentoTransp.ExcluirCTeDocumentos(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger);
       // Excluir Qtdes
      UClassConhecimentoTransp.ExcluirCTeQtde(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger);
       // Excluir Serviços
      UClassConhecimentoTransp.ExcluirCTeServ(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger);

      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NUMERO.AsInteger > 0) then
        UClassConhecimentoTransp.VoltarUltimoNumeroCTe(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO.AsString,
                                                      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE.AsInteger,
                                                      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_AMBIENTE.AsInteger);

      // Excluir NFE
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Delete;
      // Excluir Nota Fiscal
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Delete;

      if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
        DMConhecimentoTransp.fdtrnsConhecimentoTransp.Commit;
    end
    else
    begin
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.State in [dsEdit]) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Cancel;
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.State in [dsEdit]) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Cancel;
      if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
        DMConhecimentoTransp.fdtrnsConhecimentoTransp.Rollback;
    end;
  end;
  // Fechar Query Lista Docs
  UClassConhecimentoTransp.FecharQueryListaDocs;
  // Fechar Query Lista Serv
  UClassConhecimentoTransp.FecharQueryListaServ;
  // Fechar Query Lista Qtde
  UClassConhecimentoTransp.FecharQueryListaQtdes;
  // Fechar Query NFE
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Close;
  // Fechar Query Manutenção CTe
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  objSeguradora: TSeguradora;
begin
  DMConhecimentoTransp.fdtrnsConhecimentoTransp.StartTransaction;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassConhecimentoTransp.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Insert;

    // 3 - Buscar o ultimo sequencial
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CONHECIMENTO_TRANSP');
    pAbertura.pInteger01 := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString := 'D';
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RNTRC.AsString  := Tglobal.GetInstance.EmpnRNTRCMDFe;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_EMITIR_RECEBER.AsString := 'E';
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODALIDADE.AsInteger := 1;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TIPO.AsInteger := 0;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RETIRA.AsInteger := 1;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TIPO_SERV.AsInteger := 0;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DT_LANCAMENTO.AsDateTime := getNow;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DT_EMISSAO.AsDateTime := getDate;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT.AsInteger := TGlobal.GetInstance.EmpCidade;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT.AsString := TGlobal.GetInstance.CidCodigoMunicipio;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT.AsString := TGlobal.GetInstance.CidNome;

    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger := 0;
    if (((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4))) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CST.AsString := 'SN'
    else
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CST.AsString := '40';

    objSeguradora := UClassSeguradora.RetornarSeguradoraPrincipal;
    try
      if (objSeguradora.SegId > 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.AsInteger := objSeguradora.SegId;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_NOME.AsString    := objSeguradora.SegNome;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_CNPJ.AsString    := objSeguradora.SegCNPJ;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_APOLICE.AsString := objSeguradora.SegApolice;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_AVERBACAO.AsString := objSeguradora.SegAverbacao;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_RESP.AsInteger := 4;
      end;
    finally
      FreeAndNil(objSeguradora);
    end;


    // 5 - Aplicar um commit não cíclico
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Post;
    if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
      DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição


    // Query NFE
    // 1 - Query NFE Abre junto com Query da Nota Fiscal

    // 2 - Incluir o novo registro
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CONHEC_TRANSP.AsInteger := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_AMBIENTE.AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissao;

    // 5 - Aplicar um commit não cíclico
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Post;

    if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
      DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;

    // 6 - Colocar o Query NFE em modo de edição
    UClassConhecimentoTransp.AbrirQuery(pAbertura);
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Edit;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Edit;


  end;
  if (Acao = 'A') or (Acao = 'CTE')then
  begin
    // 1 - Abrir o dataset
    UClassConhecimentoTransp.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Edit;
    // 3 - Colocar o Query NFE em modo de edição
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.SQL.Text;
    QryAnterior.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cte_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassConhecimentoTransp.AbrirQuery(pAbertura);
  end;
end;


procedure AlterarUltimoNumeroCTe(pModelo: string; pIdCTe, pSerie, pNumero: Integer);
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
    Query.SQL.Add(' update or insert into tb_conhec_transp_numero (ctn_empresa,         ');
    Query.SQL.Add('                                    ctn_nota_fiscal,     ');
    Query.SQL.Add('                                    ctn_modelo,          ');
    Query.SQL.Add('                                    ctn_serie,           ');
    Query.SQL.Add('                                    ctn_numero,          ');
    Query.SQL.Add('                                    ctn_ambiente)        ');
    Query.SQL.Add('                            values (:ctn_empresa,        ');
    Query.SQL.Add('                                    :ctn_nota_fiscal,    ');
    Query.SQL.Add('                                    :ctn_modelo,         ');
    Query.SQL.Add('                                    :ctn_serie,          ');
    Query.SQL.Add('                                    :ctn_numero,         ');
    Query.SQL.Add('                                    :ctn_ambiente)       ');
    Query.SQL.Add(' matching(ctn_empresa, ctn_modelo, ctn_serie, ctn_ambiente)       ');


    Query.ParamByName('ctn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctn_nota_fiscal').AsInteger := pIdCTe;
    Query.ParamByName('ctn_modelo').AsString := pModelo;
    Query.ParamByName('ctn_serie').AsInteger := pSerie;
    Query.ParamByName('ctn_numero').AsInteger := pNumero;
    Query.ParamByName('ctn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
    Query.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
     DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaProximoNumeroCTe(pModelo: string; pSerie: Integer): Integer;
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
    Query.SQL.Add('select coalesce(tb_conhec_transp_numero.ctn_numero, 0) as numero ');
    Query.SQL.Add('from tb_conhec_transp_numero                                           ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_conhec_transp_numero.ctn_empresa = :ctn_empresa)                 ');
    Query.SQL.Add('  and (tb_conhec_transp_numero.ctn_modelo = :ctn_modelo)               ');
    Query.SQL.Add('  and (tb_conhec_transp_numero.ctn_serie = :ctn_serie)                 ');
    Query.SQL.Add('  and (tb_conhec_transp_numero.ctn_ambiente = :ctn_ambiente)           ');
    Query.ParamByName('ctn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctn_modelo').AsString := pModelo;
    Query.ParamByName('ctn_serie').AsInteger := pSerie;
    Query.ParamByName('ctn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    vProximoNumero := Query.FieldByName('numero').AsInteger + 1;
    Query.Close;

    UClassConhecimentoTransp.AlterarUltimoNumeroCTe(pModelo, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger, pSerie, vProximoNumero);


  finally
    FreeAndNil(Query);
  end;
  Result := vProximoNumero;
end;



procedure ExcluirNumeroCTe(pModelo : string; pAmbiente, pSerie : integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_conhec_transp_numero               ');
    Query.SQL.Add(' where (ctn_empresa     = :ctn_empresa) and          ');
    Query.SQL.Add('       (ctn_nota_fiscal = :ctn_nota_fiscal) and  ');
    Query.SQL.Add('       (ctn_modelo      = :ctn_modelo) and            ');
    Query.SQL.Add('       (ctn_serie       = :ctn_serie) and              ');
    Query.SQL.Add('       (ctn_numero      = :ctn_numero) and            ');
    Query.SQL.Add('       (ctn_ambiente    = :ctn_ambiente)            ');
    Query.ParamByName('ctn_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctn_nota_fiscal').AsInteger := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
    Query.ParamByName('ctn_modelo').AsString       := pModelo;
    Query.ParamByName('ctn_serie').AsInteger       := pSerie;
    Query.ParamByName('ctn_numero').AsInteger      := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NUMERO.AsInteger;
    Query.ParamByName('ctn_ambiente').AsInteger    := pAmbiente;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure VoltarUltimoNumeroCTe(pModelo: string; pSerie, pAmbiente: Integer);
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
    Query.SQL.Add('select tb_conhec_transp_numero.ctn_nota_fiscal nota, ');
    Query.SQL.Add('coalesce(tb_conhec_transp_numero.ctn_numero, 0) - 1 numero ');
    Query.SQL.Add('from tb_conhec_transp_numero                                         ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_conhec_transp_numero.ctn_empresa =      :ctn_empresa)                 ');
    Query.SQL.Add('  and (tb_conhec_transp_numero.ctn_modelo =   :ctn_modelo)               ');
    Query.SQL.Add('  and (tb_conhec_transp_numero.ctn_serie =    :ctn_serie)                 ');
    Query.SQL.Add('  and (tb_conhec_transp_numero.ctn_ambiente = :ctn_ambiente)           ');
    Query.ParamByName('ctn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctn_modelo').AsString := pModelo;
    Query.ParamByName('ctn_serie').AsInteger := pSerie;
    Query.ParamByName('ctn_ambiente').AsInteger := pAmbiente;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    vUltimoNumero := Query.FieldByName('numero').AsInteger;
    vUltimaNota   := Query.FieldByName('nota').AsInteger;
    Query.Close;

    UClassConhecimentoTransp.AlterarUltimoNumeroCTe(pModelo, vUltimaNota, pSerie, vUltimoNumero);

  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularImpostosCte();
begin
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC.AsCurrency    := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsCurrency;

  // Calcular Redução da BC se existir
  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_RED_ALIQ.AsCurrency > 0) then
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC.AsCurrency := (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC.AsCurrency - (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC.AsCurrency * DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_RED_ALIQ.AsCurrency / 100));


  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR.AsCurrency := (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC.AsCurrency
                                                                             * DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ.AsCurrency / 100);

  // Calcular Partilha de ICMS em operações para consumidor Final não contrinbuinte
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_PARTILHA.AsCurrency > 0) then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC_DEST.AsCurrency := TGlobal.GetInstance.Arredondar(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsCurrency, 2);

      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_FCP_VALOR.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC_DEST.AsCurrency
                                                                                                              * (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ.AsCurrency / 100)), 2);

      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_DEST.AsCurrency > DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ.AsCurrency) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC_DEST.AsCurrency
                                                                                                              * ((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_DEST.AsCurrency - DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_INTER.AsCurrency) / 100)), 2)
      else
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL.AsCurrency :=  0;

      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL.AsCurrency > 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_ORIGEM.AsCurrency := TGlobal.GetInstance.Arredondar((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                              * ((100 - DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_PARTILHA.AsCurrency) / 100)), 2);
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                              * ((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_PARTILHA.AsCurrency) / 100)), 2)
      end;
    end
    else
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_DEST.AsCurrency    :=  0;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_FCP_ALIQ.AsCurrency          :=  0;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_FCP_VALOR.AsCurrency         :=  0;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL.AsCurrency  :=  0;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_ORIGEM.AsCurrency :=  0;
    end;
end;

procedure IncluirTomador(pCNPJCPF: string);
var
  vPessoa: TConhecimentoTranspPessoa;
  vCliente: TCliente;
begin
  vCliente := TCliente.Create;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, pCNPJCPF);
  try
    vCliente.CliRSocialNome     := vPessoa.CtpNome;
    vCliente.CliFantasiaApelido := vPessoa.CtpFantasia;
    vCliente.CliCnpjCpf         := vPessoa.CtpCnpjCpf;
    vCliente.CliIeRg            := vPessoa.CtpIe;
    vCliente.CliTelefone        := vPessoa.CtpTelefone;
    vCliente.CliEndereco        := vPessoa.CtpEndereco;
    vCliente.CliNumero          := vPessoa.CtpNumero;
    vCliente.CliComplemento     := vPessoa.CtpComplemento;
    vCliente.CliBairro          := vPessoa.CtpBairro;
    vCliente.CliCidade          := UClassCidade.RetornarDadosCidade(vPessoa.CtpCidade);
    vCliente.CliCep             := vPessoa.CtpCep;
    vCliente.CliTelefone        := vPessoa.CtpTelefone;
    vCliente.CliEmail           := vPessoa.CtpEmail;
    vCliente.CliDtCadastro      := getDate;
    vCliente.CliStatus := 'A';
    if (Length(vCliente.CliCnpjCpf) = 11) then
      vCliente.CliTipoPessoa := 'F'
    else
      vCliente.CliTipoPessoa := 'J';

    UClassCliente.IncluirCliente(vCliente);
  finally
    FreeAndNil(vPessoa);
    FreeAndNil(vCliente);
  end;
end;

procedure AlterarSelecaoCTes(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Active) then
    Exit;
  registro := DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.GetBookmark;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.DisableControls;
  try
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.First;
    while not(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Eof) do
    begin
      if (DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_SELECIONADO.AsString <> pValor) then
      begin
        DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Edit;
        DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_SELECIONADO.AsString := pValor;
      end;
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Next;
    end;
  finally
    if (registro <> nil) and (DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.RecordCount > 0) then
    begin
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.GotoBookmark(registro);
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.FreeBookmark(registro);
    end;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.EnableControls;
  end;
end;

procedure DesmarcarTodosCTes(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_CONHECIMENTO_TRANSP                  ');
    Query.SQL.Add(' set CTE_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (CTE_EMPRESA = :CTE_EMPRESA) and   ');
    Query.SQL.Add('       ((CTE_SELECIONADO = ''S'') or (CTE_SELECIONADO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('CTE_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('CTE_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarPesoCte(pConhecTransp: Integer; pUnidade: string): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                ');
    Query.SQL.Add('    coalesce(sum(coalesce(tb_conhecimento_transp_qtdes.ctq_quantidade, 0)), 0) as qtde ');
    Query.SQL.Add(' from tb_conhecimento_transp_qtdes                                                     ');
    Query.SQL.Add(' where                                                                                 ');
    Query.SQL.Add('    (                                                                                  ');
    Query.SQL.Add('       (tb_conhecimento_transp_qtdes.ctq_empresa = :ctq_empresa)                       ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_conhecimento_transp_qtdes.ctq_conhec_transp = :ctq_conhec_transp)           ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_conhecimento_transp_qtdes.ctq_unidade = :ctq_unidade)                       ');
    Query.SQL.Add('    )                                                                                  ');
    Query.ParamByName('ctq_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctq_conhec_transp').AsInteger := pConhecTransp;
    Query.ParamByName('ctq_unidade').AsString        := pUnidade;
    Query.Open;
    Result := Query.FieldByName('qtde').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure VerificarSelecao();
var
  registro, vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter;
  registro :=  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.DisableControls;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter := 'cte_selecionado = ''S''';
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := True;
  try
    if not(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.RecordCount > 0) then
      raise Exception.Create('Nenhum CT-e foi selecionado.');

  finally
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := False;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter := vFiltro;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := True;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Locate('cte_id', registro);
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.EnableControls;
  end;
end;

// CTE
procedure AbrirQueryCTe(pAbertura: TParametro);
begin
  // Abrir Query para manutenção
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Close;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.ParamByName('cte_conhec_transp').AsInteger := pAbertura.pInteger01;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Open;
end;

procedure AtualizarDadosCTe();
var
  vStatus: string;
  i: integer;
begin
  try
    // Gravar Dados Consulta
    if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Edit;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CHAVE_ACESSO.AsString := DMCTe.ACBrCTe.WebServices.Consulta.CTeChave;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_COD_RETORNO.AsInteger := DMCTe.ACBrCTe.WebServices.Consulta.cStat;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_MSG_RETORNO.AsString  := DMCTe.ACBrCTe.WebServices.Consulta.XMotivo;

    DMCTe.ACBrCTe.Conhecimentos.GravarXML();
    // Atualizar Status NF
    if (DMCTe.ACBrCTe.WebServices.Consulta.cStat = 100) then
    begin
      vStatus := 'T';
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_PROTOCOLO_AUT.AsString     := DMCTe.ACBrCTe.WebServices.Consulta.Protocolo;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_DATA_HORA_TRANS.AsDateTime := DMCTe.ACBrCTe.WebServices.Consulta.DhRecbto;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString               := DMCTe.ACBrCTe.Conhecimentos.Items[0].XML;
    end
    else
    if (DMCTe.ACBrCTe.WebServices.Consulta.cStat = 101) then
    begin
      vStatus := 'C';
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_PROTOCOLO_CANC.AsString   := DMCTe.ACBrCTe.WebServices.Consulta.Protocolo;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_DATA_HORA_CANC.AsDateTime := DMCTe.ACBrCTe.WebServices.Consulta.DhRecbto;
      for i := 0 to Pred(DMCTe.ACBrCTe.WebServices.Consulta.procEventoCTe.Count) do
      begin
        if (DMCTe.ACBrCTe.WebServices.Consulta.procEventoCTe[i].RetEventoCTe.InfEvento.tpEvento = teCancelamento) then
        begin
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML_CANC.AsString := DMCTe.ACBrCTe.WebServices.Consulta.procEventoCTe[i].RetEventoCTe.XML;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_MOTIVO_CANCELAMENTO.AsString := DMCTe.ACBrCTe.WebServices.Consulta.procEventoCTe[i].RetEventoCTe.InfEvento.detEvento.xJust;
        end;
      end;
    end;
    UClassCTe.AtualizarStatusCTe(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger, vStatus, DMConhecimentoTransp.fdtrnsConhecimentoTransp);
    // Salvar PDF
    DMCTe.ACBrCTe.Conhecimentos.LoadFromString(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString);
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_PDF.AsString := DMCTe.ACBrCTe.WebServices.Consulta.CTeChave + '.PDF';
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML.AsString := DMCTe.ACBrCTe.Conhecimentos.Items[0].NomeArq;
    DMCTe.ACBrCTe.Conhecimentos.ImprimirPDF;
  finally
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Post;
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Post;
    if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
      DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;
//    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

// CTe Docs
procedure AbrirQueryListaDocs(pAbertura: TParametro);
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Close;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_conhec_transp').AsInteger := pAbertura.pInteger01;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Open;
end;

procedure FecharQueryListaDocs();
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Close;
end;

procedure AbrirQueryDocs(pAbertura: TParametro);
begin
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Close;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_conhec_transp').AsInteger := pAbertura.pInteger01;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_sequencia').AsInteger := pAbertura.pInteger02;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Open;
end;

function SequencialCTeDocs(pConhecimentoTransp: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_conhecimento_transp_docs.ctd_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_conhecimento_transp_docs                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_conhecimento_transp_docs.ctd_empresa = :ctd_empresa) and                   ');
    Query.SQL.Add('  (tb_conhecimento_transp_docs.ctd_conhec_transp = :ctd_conhec_transp)             ');
    Query.ParamByName('ctd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctd_conhec_transp').AsInteger := pConhecimentoTransp;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirCTeDocumentos(pConhecimentoTransp: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_CONHECIMENTO_TRANSP_DOCS        ');
    Query.SQL.Add(' where (CTD_EMPRESA = :CTD_EMPRESA) and         ');
    Query.SQL.Add('       (CTD_CONHEC_TRANSP = :CTD_CONHEC_TRANSP) ');
    Query.ParamByName('CTD_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTD_CONHEC_TRANSP').AsInteger := pConhecimentoTransp;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IniciarCadastroCTeDoc(Acao: string; pAbertura: TParametro);
begin
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassConhecimentoTransp.AbrirQueryDocs(pAbertura);

    // 2 - Incluir o novo registro
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Insert;

    // 3 - Buscar o ultimo sequencial
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_CONHEC_TRANSP.AsInteger := pAbertura.pInteger01;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA.AsInteger := SequencialCTeDocs(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_TIPO.AsString := 'NFE';
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL.AsCurrency := 0;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_PESO.AsCurrency := 0;

  end;
  if (Acao = 'A') or (Acao = 'CTE')then
  begin
    // 1 - Abrir o dataset
    UClassConhecimentoTransp.AbrirQueryDocs(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Edit;

    // Copiar Query para Auditar
    QryAnteriorDoc := TFDQuery.Create(nil);
    QryAnteriorDoc.Connection := DMBase.fdconBase;
    QryAnteriorDoc.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    QryAnteriorDoc.Close;
    QryAnteriorDoc.SQL.Clear;
    QryAnteriorDoc.SQL.Text := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.SQL.Text;
    QryAnteriorDoc.ParamByName('ctd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorDoc.ParamByName('ctd_conhec_transp').AsInteger := pAbertura.pInteger01;
    QryAnteriorDoc.ParamByName('ctd_sequencia').AsInteger := pAbertura.pInteger02;
    QryAnteriorDoc.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassConhecimentoTransp.AbrirQueryDocs(pAbertura);
  end;
end;

procedure FinalizarCadastroCTeDoc(Botao, Acao: string);
var
  mensagem: string;
  vID, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vID   := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsString;
    vDesc := 'Seq: ' + DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin

      // Gravar Pedido
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.State in [dsEdit, dsInsert]) then
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryNovoDoc := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'DOCUMENTOS CTE', vID, vDesc, Acao, getNow, QryAnteriorDoc, QryNovoDoc, DMConhecimentoTransp.fdtrnsConhecimentoTransp, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Cancel;
  end;
  DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS.Close;
end;

// CTE Serviços
procedure AbrirQueryListaServ(pAbertura: TParametro);
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Close;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.ParamByName('cts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.ParamByName('cts_conhec_transp').AsInteger := pAbertura.pInteger01;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Open;
end;

procedure FecharQueryListaServ();
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Close;
end;

function SequencialCteServicos(pConhecimentoTransp: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_conhecimento_transp_serv.cts_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_conhecimento_transp_serv                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_conhecimento_transp_serv.cts_empresa = :cts_empresa) and                   ');
    Query.SQL.Add('  (tb_conhecimento_transp_serv.cts_conhec_transp = :cts_conhec_transp)             ');
    Query.ParamByName('cts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cts_conhec_transp').AsInteger := pConhecimentoTransp;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirCTeServ(pConhecimentoTransp: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_CONHECIMENTO_TRANSP_SERV        ');
    Query.SQL.Add(' where (CTS_EMPRESA = :CTS_EMPRESA) and         ');
    Query.SQL.Add('       (CTS_CONHEC_TRANSP = :CTS_CONHEC_TRANSP) ');
    Query.ParamByName('CTS_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTS_CONHEC_TRANSP').AsInteger := pConhecimentoTransp;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirCTeServico(pConhecimento: integer; pDescricao: string; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_CONHECIMENTO_TRANSP_SERV (CTS_EMPRESA,       ');
    Query.SQL.Add('                                          CTS_CONHEC_TRANSP, ');
    Query.SQL.Add('                                          CTS_SEQUENCIA,     ');
    Query.SQL.Add('                                          CTS_DESCRICAO,     ');
    Query.SQL.Add('                                          CTS_VALOR)         ');
    Query.SQL.Add('                                 values (:CTS_EMPRESA,       ');
    Query.SQL.Add('                                         :CTS_CONHEC_TRANSP, ');
    Query.SQL.Add('                                         :CTS_SEQUENCIA,     ');
    Query.SQL.Add('                                         :CTS_DESCRICAO,     ');
    Query.SQL.Add('                                         :CTS_VALOR)         ');

    Query.ParamByName('CTS_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTS_CONHEC_TRANSP').AsInteger := pConhecimento;
    Query.ParamByName('CTS_SEQUENCIA').AsInteger     := SequencialCteServicos(pConhecimento);
    Query.ParamByName('CTS_DESCRICAO').AsString      := pDescricao;
    Query.ParamByName('CTS_VALOR').AsCurrency        := pValor;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

// CTE Qtdes Carga
procedure AbrirQueryListaQtdes(pAbertura: TParametro);
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Close;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.ParamByName('ctq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.ParamByName('ctq_conhec_transp').AsInteger := pAbertura.pInteger01;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Open;
end;

procedure FecharQueryListaQtdes();
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Close;
end;

function SequencialCteQtdes(pConhecimentoTransp: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_conhecimento_transp_qtdes.ctq_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_conhecimento_transp_qtdes                                                  ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_conhecimento_transp_qtdes.ctq_empresa = :ctq_empresa) and                    ');
    Query.SQL.Add('  (tb_conhecimento_transp_qtdes.ctq_conhec_transp = :ctq_conhec_transp)            ');
    Query.ParamByName('ctq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctq_conhec_transp').AsInteger := pConhecimentoTransp;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirCTeQtde(pConhecimentoTransp: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_CONHECIMENTO_TRANSP_QTDES        ');
    Query.SQL.Add(' where (CTQ_EMPRESA       = :CTQ_EMPRESA) and   ');
    Query.SQL.Add('       (CTQ_CONHEC_TRANSP = :CTQ_CONHEC_TRANSP) ');
    Query.ParamByName('CTQ_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTQ_CONHEC_TRANSP').AsInteger := pConhecimentoTransp;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirCTeQtdes(pConhecimento: integer; pUN, pDescricao: string; pQtde: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_CONHECIMENTO_TRANSP_QTDES (CTQ_EMPRESA,        ');
    Query.SQL.Add('                                           CTQ_CONHEC_TRANSP,  ');
    Query.SQL.Add('                                           CTQ_SEQUENCIA,      ');
    Query.SQL.Add('                                           CTQ_UNIDADE,        ');
    Query.SQL.Add('                                           CTQ_DESC_MEDIDA,    ');
    Query.SQL.Add('                                           CTQ_QUANTIDADE)     ');
    Query.SQL.Add('                                  values (:CTQ_EMPRESA,        ');
    Query.SQL.Add('                                          :CTQ_CONHEC_TRANSP,  ');
    Query.SQL.Add('                                          :CTQ_SEQUENCIA,      ');
    Query.SQL.Add('                                          :CTQ_UNIDADE,        ');
    Query.SQL.Add('                                          :CTQ_DESC_MEDIDA,    ');
    Query.SQL.Add('                                          :CTQ_QUANTIDADE)     ');

    Query.ParamByName('CTQ_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTQ_CONHEC_TRANSP').AsInteger := pConhecimento;
    Query.ParamByName('CTQ_SEQUENCIA').AsInteger     := SequencialCteQtdes(pConhecimento);
    Query.ParamByName('CTQ_UNIDADE').AsString        := pUN;
    Query.ParamByName('CTQ_DESC_MEDIDA').AsString    := pDescricao;
    Query.ParamByName('CTQ_QUANTIDADE').AsCurrency   := pQtde;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarQtdeCTE(pConhecimento: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                       ');
    Query.SQL.Add('     sum(coalesce(tb_conhecimento_transp_qtdes.ctq_quantidade, 0)) as qtde    ');
    Query.SQL.Add(' from tb_conhecimento_transp_qtdes                                            ');
    Query.SQL.Add(' where                                                                        ');
    Query.SQL.Add('     (tb_conhecimento_transp_qtdes.ctq_empresa = :ctq_empresa)                ');
    Query.SQL.Add('  and                                                                         ');
    Query.SQL.Add('     (tb_conhecimento_transp_qtdes.ctq_conhec_transp = :ctq_conhec_transp)    ');

    Query.ParamByName('ctq_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctq_conhec_transp').AsInteger := pConhecimento;
    Query.Open;
    Result := Query.FieldByName('qtde').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarSelecaoNotasFiscais(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Active) then
    Exit;
  registro := DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.GetBookmark;
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.DisableControls;
  try
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.First;
    while not(DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Eof) do
    begin
      if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_SELECIONADO.AsString <> pValor) then
      begin
        DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Edit;
        DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_SELECIONADO.AsString := pValor;
      end;
      DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Next;
    end;
  finally
    if (registro <> nil) and (DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.RecordCount > 0) then
    begin
      DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.GotoBookmark(registro);
      DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.FreeBookmark(registro);
    end;
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.EnableControls;
  end;
end;

procedure AbrirQuerySelNotas(pEmpresa, pCarga, pPedido, pNrNotaFiscal: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL);
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Clear;
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Add(SqlPadrao);
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + pEmpresa + ' )');
  if (pCarga <> EmptyStr) then
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_carga = ' + pCarga + '  )');
  if (pPedido <> EmptyStr) then
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_pedido_venda = ' + pPedido + '  )');
  if (pNrNotaFiscal <> EmptyStr) then
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + QuotedStr(pNrNotaFiscal) + '  )');

  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + '   )');
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.SQL.Add(' order by nf_id');
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Open();
end;

procedure ImportarNotasFiscais();
var
  vAbertura: TParametro;
  vObjPessoa: TConhecimentoTranspPessoa;
  vObjCliente: TCliente;
  vCNPJTomador: string;
  vRegistro: TBookmark;
  vObjNatOp: TNaturezaOperacao;
  function RetornarProdutoPredominante(pEmpresa, pNotaFiscal: integer): string;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('select                                                          ');
      Query.SQL.Add('    first 1                                                     ');
      Query.SQL.Add('    tb_nota_fiscal_item.nfi_descricao,                          ');
      Query.SQL.Add('    sum(tb_nota_fiscal_item.nfi_valor_total) as valor           ');
      Query.SQL.Add('from tb_nota_fiscal_item                                        ');
      Query.SQL.Add('where                                                           ');
      Query.SQL.Add('   (                                                            ');
      Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)          ');
      Query.SQL.Add('   and                                                          ');
      Query.SQL.Add('      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)  ');
      Query.SQL.Add('   )                                                            ');
      Query.SQL.Add('group by tb_nota_fiscal_item.nfi_descricao                      ');
      Query.SQL.Add('order by valor desc                                             ');
      Query.ParamByName('nfi_empresa').AsInteger       := pEmpresa;
      Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
      Query.Open();
      Result := Query.FieldByName('nfi_descricao').AsString;
  finally
    FreeAndNil(Query);
  end;
  end;
begin
  if not(DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Active) then
    Exit;
  vRegistro := DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.GetBookmark;
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.DisableControls;
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Filtered := False;
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Filter := 'nf_selecionado = ''S''';
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Filtered := True;
  try
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.First;
    while not(DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Eof) do
    begin
      UClassConhecimentoTransp.IniciarCadastro('I', vAbertura);
      try
        vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP.AsInteger);
        try
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO.AsInteger := vObjNatOp.NopId;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_NAT_OP.AsString        := vObjNatOp.NopDescricaoNF;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_OBSERVACAO.AsString         := vObjNatOp.NopMensagem;

        finally
          FreeAndNil(vObjNatOp);
        end;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CFOP.AsString := DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_CFOP.AsString;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO.AsInteger := TGlobal.GetInstance.EmpnModeloCTe;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE.AsInteger  := TGlobal.GetInstance.EmpnSerieCTe;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NUMERO.AsInteger := UClassConhecimentoTransp.RetornaProximoNumeroCTE(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO.AsString,
                                                                                                                                 DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE.AsInteger);

        if (DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_IND_TOMADOR.AsInteger > -1) then
        begin
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger := DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_IND_TOMADOR.AsInteger;
        end
        else
        begin
          // Se nota fiscal for CIF tomador do serviço é Remetente se for FO é o destinatário
          if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_TIPO_FRETE.AsInteger = 0) then
            DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger := 0
          else
          if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_TIPO_FRETE.AsInteger = 1) then
            DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger := 3
          else
            DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger := 4;
        end;

        // Remetente
        vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_CNPJ.AsString);
        try
          if (vObjPessoa.CtpId > 0) then
            DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger := vObjPessoa.CtpId
          else
          begin
            UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_CNPJ.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString          := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_RAZAO_SOCIAL.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_FANTASIA.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString            := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_IE.AsString;
            // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_ENDERECO.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString        := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_NUMERO.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString   := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_COMPLEMENTO.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString        := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_BAIRRO.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALCID_CODIGO_MUNICIPIO.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString           := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_CEP.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString            := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEST_SIGLA.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_EMAIL.AsString         := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_EMAIL.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_TELEFONE.AsString;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger       := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_CIDADE.AsInteger;
            DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString   := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALCID_NOME.AsString;
            UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
            vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_CNPJ.AsString);
            DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger := vObjPessoa.CtpId
          end;
        finally
          FreeAndNil(vObjPessoa);
        end;
        // Destinatario
        if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CNPJ_CPF.AsString <> EmptyStr) then
        begin
          vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CNPJ_CPF.AsString);
          try
            if (vObjPessoa.CtpId > 0) then
              DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger := vObjPessoa.CtpId
            else
            begin
              UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CNPJ_CPF.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString          := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_NOME.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_FANTASIA.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString            := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_IE_RG.AsString;
              // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_ENDERECO.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString        := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_NUMERO.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString   := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_COMPLEMENTO.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString        := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_BAIRRO.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CID_COD_MUNICIPIO.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString           := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CEP.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString            := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_EST_SIGLA.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_EMAIL.AsString         := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_EMAIL.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString      := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_TELEFONE.AsString;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger       := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CIDADE.AsInteger;
              DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString   := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CID_NOME.AsString;
              UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
              vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CNPJ_CPF.AsString);
              DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger := vObjPessoa.CtpId
            end;
          finally
            FreeAndNil(vObjPessoa);
          end;
        end;

        // Tomador Servico
        vCNPJTomador := EmptyStr;
        if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger = 0) then
          vCNPJTomador := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_CNPJ.AsString
        else
        if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger = 3) then
          vCNPJTomador := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CNPJ_CPF.AsString;

        // Se possuir CNPJ do Tomador do Serviço
        if (vCNPJTomador <> EmptyStr) then
        begin
          vObjCliente := UClassCliente.RetornarDadosCliente(0, vCNPJTomador);
          try
            if (vObjCliente.CliId > 0) then
              DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger := vObjCliente.CliId
            else
            begin
              UClassConhecimentoTransp.IncluirTomador(vCNPJTomador);
              vObjCliente := UClassCliente.RetornarDadosCliente(0, vCNPJTomador);
              DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger := vObjCliente.CliId
            end;
          finally
            FreeAndNil(vObjCliente);
          end;
        end;

        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG.AsInteger     := TGlobal.GetInstance.EmpCidade;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG.AsString     := TGlobal.GetInstance.CidCodigoMunicipio;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG.AsString := TGlobal.GetInstance.CidNome;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_ORIG.AsString          := TGlobal.GetInstance.EstSigla;


        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT.AsInteger     := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEMP_CIDADE.AsInteger;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT.AsString     := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALCID_CODIGO_MUNICIPIO.AsString;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT.AsString := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALCID_NOME.AsString;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_EMIT.AsString          := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALEST_SIGLA.AsString;

        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_DEST.AsInteger     := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CIDADE.AsInteger;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST.AsString     := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CID_COD_MUNICIPIO.AsString;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST.AsString := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_CID_NOME.AsString;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_DEST.AsString          := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALDEST_EST_SIGLA.AsString;

        // Valor do Serviço
        if (DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VALOR_PERC.AsCurrency > 0) then
        begin
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsCurrency   := TGlobal.GetInstance.Arredondar((DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency * DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VALOR_PERC.AsCurrency / 100), 2);
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_RECEBER.AsCurrency := TGlobal.GetInstance.Arredondar((DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency * DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VALOR_PERC.AsCurrency / 100), 2);
        end;

        // Carga
        if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_CARGA.AsInteger > 0) then
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CARGA.AsInteger := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_CARGA.AsInteger;

          // Ordem Carga
        if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_CARGA_ORDEM.AsInteger > 0) then
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CARGA_ORDEM.AsInteger := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_CARGA_ORDEM.AsInteger;

        // Veiculo
        if (DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VEICULO.AsInteger > 0) then
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO.AsInteger := DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VEICULO.AsInteger;

        if (DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_RNTRC.AsString <> EmptyStr) then
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RNTRC.AsString := DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_RNTRC.AsString
        else
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RNTRC.AsString := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_RNTRC.AsString;

        // Produto predominante
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_PROD_PRED.AsString := RetornarProdutoPredominante(DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_EMPRESA.AsInteger, DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_ID.AsInteger);
        // Outras Caracteristicas
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_OUT_CAT.AsString := '';
        // Valor da Carga
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_CARGA.AsCurrency := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;

        // Incluir Peso em Qtdes Carga
        if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_PESO_BRUTO.AsCurrency > 0) then
          UClassConhecimentoTransp.IncluirCTeQtdes(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger, '01', 'PESO', DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_PESO_BRUTO.AsCurrency);
        // Incluir Volumes em Qtdes Carga
        if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_VOLUME.AsCurrency > 0) then
          UClassConhecimentoTransp.IncluirCTeQtdes(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger, '03', 'VOLUMES', DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_VOLUME.AsCurrency);
        // Incluir Cubagem/M3 Qtdes Carga
    //    if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_PESO_BRUTO.AsCurrency > 0) then
    //      UClassConhecimentoTransp.IncluirCTeQtdes(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID.AsInteger, '00', DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_PESO_BRUTO.AsCurrency);

        // Incluir Notas Fiscais no CTE
        vAbertura.pInteger01 := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
        UClassConhecimentoTransp.IniciarCadastroCTeDoc('I', vAbertura);
        try
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_TIPO.AsString := 'NFE';
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_NOTA_FISCAL.AsInteger := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_ID.AsInteger;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO.AsString := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNFE_CHAVE_ACESSO.AsString;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL.AsCurrency := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_PESO.AsCurrency := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_PESO_BRUTO.AsCurrency;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_NUMERO.AsInteger := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_NUMERO.AsInteger;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_MODELO.AsInteger := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_MODELO.AsInteger;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_SERIE.AsInteger  := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNF_SERIE.AsInteger;
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_XML.AsString := DMConhecimentoTransp.fdqrySEL_NOTA_FISCALNFE_XML.AsString;
          UClassConhecimentoTransp.FinalizarCadastroCTeDoc('CON', 'I');
        except
          on E : Exception do
          begin
            UClassConhecimentoTransp.FinalizarCadastroCTeDoc('CAN', 'I');
            raise Exception.Create(E.Message);
          end;
        end;


        UClassConhecimentoTransp.FinalizarCadastro('CON', 'I');
      except
        on E : Exception do
        begin
          UClassConhecimentoTransp.FinalizarCadastro('CAN', 'I');
          raise Exception.Create(E.Message);
        end;
      end;

      DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Next;
    end;

  finally
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.filtered := False;
    if (vRegistro <> nil) and (DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.RecordCount > 0) then
    begin
      DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.GotoBookmark(vRegistro);
      DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.FreeBookmark(vRegistro);
    end;
    DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.EnableControls;
  end;

end;

// CTe Inutilizadas
procedure AbrirQueryCTeInutilizados();
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.Close;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.ParamByName('ctin_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.ParamByName('ctin_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.Open;
end;

procedure FecharQueryCTeInutilizados();
begin
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.Close;
end;


procedure IncluirSequenciaCTeInutilizados(pAmbiente, pSerie, pNrInicial, pNrFinal, pAno, pCodRetorno: Integer; pModelo, pProtocolo, pMsgRetorno, pJustificativa, pXML: string; pDataHoraInut: TDateTime);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_CONHECIMENTO_TRANSP_INUT (CTIN_EMPRESA,         ');
    Query.SQL.Add('                                     CTIN_AMBIENTE,        ');
    Query.SQL.Add('                                     CTIN_MODELO,          ');
    Query.SQL.Add('                                     CTIN_SERIE,           ');
    Query.SQL.Add('                                     CTIN_STATUS,          ');
    Query.SQL.Add('                                     CTIN_COD_RETORNO,     ');
    Query.SQL.Add('                                     CTIN_MSG_RETORNO,     ');
    Query.SQL.Add('                                     CTIN_NR_INICIAL,      ');
    Query.SQL.Add('                                     CTIN_NR_FINAL,        ');
    Query.SQL.Add('                                     CTIN_DT_INUTILIZACAO, ');
    Query.SQL.Add('                                     CTIN_DT_LANCAMENTO,   ');
    Query.SQL.Add('                                     CTIN_PROTOCOLO,       ');
    Query.SQL.Add('                                     CTIN_DATA_HORA_INUT,  ');
    Query.SQL.Add('                                     CTIN_XML,             ');
    Query.SQL.Add('                                     CTIN_JUSTIFICATIVA,   ');
    Query.SQL.Add('                                     CTIN_USUARIO,         ');
    Query.SQL.Add('                                     CTIN_ANO)             ');
    Query.SQL.Add('                            values (:CTIN_EMPRESA,         ');
    Query.SQL.Add('                                    :CTIN_AMBIENTE,        ');
    Query.SQL.Add('                                    :CTIN_MODELO,          ');
    Query.SQL.Add('                                    :CTIN_SERIE,           ');
    Query.SQL.Add('                                    :CTIN_STATUS,          ');
    Query.SQL.Add('                                    :CTIN_COD_RETORNO,     ');
    Query.SQL.Add('                                    :CTIN_MSG_RETORNO,     ');
    Query.SQL.Add('                                    :CTIN_NR_INICIAL,      ');
    Query.SQL.Add('                                    :CTIN_NR_FINAL,        ');
    Query.SQL.Add('                                    :CTIN_DT_INUTILIZACAO, ');
    Query.SQL.Add('                                    :CTIN_DT_LANCAMENTO,   ');
    Query.SQL.Add('                                    :CTIN_PROTOCOLO,       ');
    Query.SQL.Add('                                    :CTIN_DATA_HORA_INUT,  ');
    Query.SQL.Add('                                    :CTIN_XML,             ');
    Query.SQL.Add('                                    :CTIN_JUSTIFICATIVA,   ');
    Query.SQL.Add('                                    :CTIN_USUARIO,         ');
    Query.SQL.Add('                                    :CTIN_ANO)             ');
    Query.ParamByName('CTIN_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTIN_AMBIENTE').AsInteger         := pAmbiente;
    Query.ParamByName('CTIN_MODELO').AsString            := pModelo;
    Query.ParamByName('CTIN_SERIE').AsInteger            := pSerie;
    Query.ParamByName('CTIN_STATUS').AsString            := TGlobal.GetInstance.iif(((pcodRetorno = 102) or (pcodRetorno = 563)), 'I', 'N');
    Query.ParamByName('CTIN_COD_RETORNO').AsInteger      := pCodRetorno;
    Query.ParamByName('CTIN_MSG_RETORNO').AsString       := pMsgRetorno;
    Query.ParamByName('CTIN_NR_INICIAL').AsInteger       := pNrInicial;
    Query.ParamByName('CTIN_NR_FINAL').AsInteger         := pNrFinal;
    Query.ParamByName('CTIN_DT_INUTILIZACAO').AsDate     := getDate;
    Query.ParamByName('CTIN_DT_LANCAMENTO').AsDateTime   := getNow;
    Query.ParamByName('CTIN_XML').AsString               := pXML;
    Query.ParamByName('CTIN_PROTOCOLO').AsString         := pProtocolo;
    Query.ParamByName('CTIN_DATA_HORA_INUT').AsDateTime  := pDataHoraInut;
    Query.ParamByName('CTIN_JUSTIFICATIVA').AsString     := pJustificativa;
    Query.ParamByName('CTIN_USUARIO').AsInteger          := TGlobal.GetInstance.UsuId;
    Query.ParamByName('CTIN_ANO').AsInteger              := pAno;
    Query.ExecSQL;

    if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
      DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;

end;

procedure IncluirCTeInutilizado(pModelo: String; pSerie, pNumero, pAmbiente: Integer);
var
  Query: TFDQuery;
  vIdNotaFiscal: Integer;
  vAberturaNF: TParametro;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTransp.fdtrnsConhecimentoTransp;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                        ');
    Query.SQL.Add('     coalesce(tb_conhecimento_transp.cte_id, 0) as numero               ');
    Query.SQL.Add(' from tb_conhecimento_transp                                           ');
    Query.SQL.Add('    left outer join tb_conhecimento_transp_cte on (tb_conhecimento_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) and (tb_conhecimento_transp.cte_id = tb_conhecimento_transp_cte.cte_conhec_transp) ');
    Query.SQL.Add(' where                                                         ');
    Query.SQL.Add('       (tb_conhecimento_transp.cte_empresa = :cte_empresa)               ');
    Query.SQL.Add('    and                                                        ');
    Query.SQL.Add('       (tb_conhecimento_transp.cte_modelo = :cte_modelo)                 ');
    Query.SQL.Add('    and                                                        ');
    Query.SQL.Add('       (tb_conhecimento_transp.cte_serie = :cte_serie)                   ');
    Query.SQL.Add('    and                                                        ');
    Query.SQL.Add('       (tb_conhecimento_transp.cte_numero = :cte_numero)                 ');
    Query.SQL.Add('    and                                                        ');
    Query.SQL.Add('       (tb_conhecimento_transp_cte.cte_ambiente = :cte_ambiente)    ');

    Query.ParamByName('cte_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cte_modelo').AsString            := pModelo;
    Query.ParamByName('cte_serie').AsInteger             := pSerie;
    Query.ParamByName('cte_numero').AsInteger           := pNumero;
    Query.ParamByName('cte_ambiente').AsInteger        := pAmbiente;
    Query.open;
    vIdNotaFiscal := Query.FieldByName('numero').AsInteger;
  finally
    FreeAndNil(Query);
  end;
  // Alterar NF encontrada
  if (vIdNotaFiscal > 0) then
  begin
    vAberturaNF.pInteger01 := vIdNotaFiscal;
    UClassConhecimentoTransp.IniciarCadastro('A', vAberturaNF);
    // Se estiver transmitida Não altera os dados
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'T') then
    begin
      UClassConhecimentoTransp.FinalizarCadastro('CAN', 'A');
    end
    else
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString  := 'I';
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_AMBIENTE.AsInteger := pAmbiente;
      UClassConhecimentoTransp.FinalizarCadastro('CON', 'A');
    end;
  end
  else
  begin
    // Incluir NF
    vAberturaNF.pInteger01 := 0;
    UClassConhecimentoTransp.IniciarCadastro('I', vAberturaNF);
    UClassConhecimentoTransp.AlterarUltimoNumeroCTe(pModelo, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger, pSerie, pNumero);
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString  := 'I';
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO.AsString  := pModelo;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE.AsInteger   := pSerie;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NUMERO.AsInteger := pNumero;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_AMBIENTE.AsInteger := pAmbiente;
    UClassConhecimentoTransp.FinalizarCadastro('CON', 'I');
  end;
end;

// Transmitir Varias
procedure ConsultarStatusCTe();
begin
  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Verificando disponibiliade do SEFAZ', '')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Verificando disponibilidade do SEFAZ');
  try
    UClassCTe.VerificarStatus();
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure PreencherLote();
begin
  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Montando lote NF-e', 'G')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Montando lote NF-e');

  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := False;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter   := 'cte_selecionado = ''S'' and ((cte_status = ''S'') or (cte_status = ''D''))';
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := True;
  try
    // Preencher NF-e
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.First;
    while not(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Eof) do
    begin
      UClassCTE.PreencherCTe(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID.AsInteger, DMConhecimentoTransp.fdtrnsConhecimentoTransp);
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Next;
    end;
  finally
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := False;
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure GerarCTe();
begin
  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Gerando lote CT-e', 'G')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Gerando lote CT-e');

  try
    // Preencher NF-e
    UClassCTe.GerarCTe(DMConhecimentoTransp.fdtrnsConhecimentoTransp);
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure ValidarCTe();
begin
  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Validando lote CT-e', 'V')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Validando lote CT-e');

  try
    // Validando NF-e
    UClassCTe.ValidarCTe();
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure AssinarCTe();
begin
  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Assinando lote CT-e', 'A')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Assinando lote CT-e');

  try
    // Validando NF-e
    UClassCTe.AssinarCTe();
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure TransmitirCTe();
begin
  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Transmitindo Lote CT-e', 'A')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo lote CT-e');

  try
    // Transmitindo NF-e
    UClassCTe.TransmitirCTe(DMConhecimentoTransp.fdtrnsConhecimentoTransp);
  finally
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure TransmitirCTeSelecionado(pEnviarEmail: Boolean);
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vQtdeNotasTransmitidas: Integer;
  vRegistro: TBookmark;
begin
  vQtdeNotasTransmitidas := 0;
  // Gravar e garantir que notas fiscais não estão em edição
  if (DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.State in [dsEdit, dsInsert]) then
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Post;

  // Verificar se Conponente esta Configurado
  UClassCTe.ConfigurarComponenteCTE;
  // Consultar Status CTe
  UClassConhecimentoTransp.ConsultarStatusCTe();
  vMensagemErro := EmptyStr;
  // Limpar componente acbr e mandar preencher
  DMCTe.ACBrCTe.Conhecimentos.Clear;
  // Adicionar Notas no Componente
  UClassConhecimentoTransp.PreencherLote;
  // Gerar Lote XML Notas Fiscais
  UClassConhecimentoTransp.GerarCTe;
  // Assinar Notas Fiscais
  UClassConhecimentoTransp.AssinarCTe;
  // Validar Notas Fiscais
  UClassConhecimentoTransp.ValidarCTe;
  // Transmitir lote de Notas fiscais
  UClassConhecimentoTransp.TransmitirCTe;
end;

procedure ImprimirCTeSelecionado();
begin

end;

procedure AdicionarCTeSelecionadas();
var
  registro: Integer;
  vXML: string;
  vFiltro: String;
begin
  vFiltro := DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter;
  registro :=  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.DisableControls;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter := 'cte_selecionado = ''S''';
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := True;
  try
    UClassCTe.ConfigurarComponenteCTE;
    DMCTe.ACBrCTe.Conhecimentos.Clear;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.First;
    while not(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.EOF) do
    begin
      vXML := UClassCTe.RetornarXMLCTe(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID.AsInteger);
      if (vXML <> EmptyStr) then
        UClassCTe.CarregarComponenteCTeComXML(vXML);
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Next;
    end;
  finally
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := False;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter := vFiltro;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := True;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Locate('cte_id', registro);
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.EnableControls;
  end;
end;

procedure SalvarXmlCTeSelecionadas(pDiretorio: String);
var
  registro: Integer;
  vFiltro: String;
begin
  vFiltro := DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter;
  registro :=  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.DisableControls;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter := 'cte_selecionado = ''S''';
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := True;
  try
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.First;
    while not(DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.EOF) do
    begin
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_XML.SaveToFile(pDiretorio + '/' + DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO.AsString + '-CTe.xml');
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Next;
    end;
  finally
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := False;
    if vFiltro <> EmptyStr then
    begin
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filter := vFiltro;
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Filtered := True;
    end;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Locate('cte_id', registro);
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.EnableControls;
  end;
end;
end.
