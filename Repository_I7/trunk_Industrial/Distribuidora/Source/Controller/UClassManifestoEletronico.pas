unit UClassManifestoEletronico;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB,
     System.Classes, ACBrMDFe, ACBrMDFeDAMDFeClass, ACBrMail, ACBrBase, ACBrDFe,
     pcnConversao, ShellApi, pmdfeConversaoMDFe, pcnAuxiliar, StrUtils,
     UClassSeguradora, UClassCliente, blcksock, ACBrDFeSSL;

  procedure AbrirQueryLista;
  procedure AbrirListaPercurso(pAbertura: TParametro);
  procedure AbrirListaDocumentos(pAbertura: TParametro);
  procedure AbrirQueryLookup(pAcao: string);
  procedure FecharQueryLookup();
  procedure AbrirQueryListaCidades(pUF: string);
  procedure FecharQueryLista();
  procedure FecharQueryListaCidades;
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FecharQuery();
  procedure AbrirQueryMDFe(pAbertura: TParametro);
  function RetornaProximoNumeroManifesto(pModelo: string; pSerie: Integer): Integer;
  procedure ExcluirNumeroManifesto(pModelo: string; pAmbiente, pSerie : integer);
  procedure ExcluirPercursoManifesto(pNumero: integer);
  procedure CalcularValorManifesto(Acao: string);
  procedure FiltrarQueryListaManifesto(pStatus, pFormaEmissao, pNumero, pCondutor, pVeiculo: string; pDataInicial, pDataFinal: TDate);
  function RetornaQueryPesquisaTransportador(): TFDQuery;

  // Cidades Carregamento
  procedure AbrirListaCidadesCarreg(pAbertura: TParametro);
  function SequencialCidadesCarregamento(pManifesto: Integer): Integer;
  procedure IncluirCidadeCarregamento(pManifesto, pOrdem, pCidade: Integer; pCodMunicipio, pNomeCidade, pUF:String);
  procedure ExcluirCidadeCarregamento(pManifesto: Integer; pSeq: Integer = 0);
  procedure ExcluirCidadeDescarregamento(pManifesto: Integer; pSeq: Integer = 0);
  function PegaUltimaOrdemCarregamento(pManifesto: Integer): Integer;
  function VerificarExistenciaCidadeCarregamento(pManifesto, pCidade: Integer): Integer;

  // Cidades Descarga
  procedure AbrirListaDescarga(pAbertura: TParametro);
  procedure AbrirListaDescargaDoc(pAbertura: TParametro);
  function SequencialCidadeDescarga(pManifesto: Integer): Integer;
  procedure AbrirQueryDescarga(pAbertura: TParametro);
  procedure IniciarDescarga(Acao: string; pAbertura: TParametro);
  procedure FinalizarDescarga(Botao, Acao: string);
  function SequencialDocumentos(pManifesto: Integer): Integer;
  function VerificarExistenciaCidadeDescarga(pManifesto, pCidade: Integer): Integer;
  procedure IncluirDocumentos(pManifesto, pDescarga, pNumero: Integer; pTipo, pChave: string; pValor, pPeso: Currency);
  procedure ExcluirDocumentos(pManifesto, pDescarga: Integer; pSeq: Integer = 0);
  function PegaUltimaOrdemDescarregamento(pManifesto: Integer): Integer;

  // Modal Rodoviario

  // Transportadores
  procedure AbrirListaTransportadores(pAbertura: TParametro);
  function SequencialManifestoTransportador(pManifesto: Integer): Integer;
  procedure IncluirManifestoTransportador(pManifesto, pTransp: integer; pNome, pCPF: string);
  procedure ExcluirTransportadores(pManifesto: Integer; pSeq: Integer = 0);

  procedure IncluirPercurso(pUF: string);
  procedure ExcluirPercurso(pNumero : integer; pUF: string);

  function VerificaSeExistePercurso(pNumero: Integer; pUF: string): Boolean;
  function VerificaSeExisteDocumento(pManifesto: Integer; pChave: string): Boolean;

  // Averbações de seguro
  procedure AbrirListaAverbacao(pAbertura: TParametro);
  function SequencialManifestoAverbacao(pManifesto: Integer): Integer;
  procedure IncluirManifestoAverbacao(pManifesto: integer; pAverb: string);
  procedure ExcluirAverbacao(pManifesto: Integer; pSeq: Integer = 0);

  // Contratantes de seguro
  procedure AbrirListaContratantes(pAbertura: TParametro);
  function SequencialManifestoContratantes(pManifesto: Integer): Integer;
  procedure IncluirManifestoContratantes(pManifesto, pCliente: integer; pCNPJCPF: string);
  procedure ExcluirContratantes(pManifesto: Integer; pSeq: Integer = 0);
  function VerificaSeExisteContratante(pManifesto: Integer; pCNPJCPF: string): Boolean;

  function PegaCodigoUF(pUF: string): Integer;
  procedure ReordenarCidadesCarregamento(pManifesto, pSequencia, pOrdemAnt, pOrdemNova: integer);
  procedure ReordenarCidadesDescarregamento(pManifesto, pSequencia, pOrdemAnt, pOrdemNova: integer);

  // Comandos
  function ConfigurarComponenteMDFe: Boolean;
  function VerificarStatus(): Boolean;
  procedure AtualizarStatusManifesto(pStatus: String);
  function PreencherDadosMDFe(): Boolean;
  procedure GerarManifesto();
  procedure ValidarManifesto();
  procedure AssinarManifesto();
  procedure TransmitirManifesto();
  procedure SalvarArquivosContigencia();
  procedure ImprimeDanfeManifesto(pCaminhoXML: string);
  procedure EncerrarManifesto();
  procedure ImprimiEvento(pCaminhoXMLMDFe, pCaminhoXMLEvento: string);
  procedure ConsultarSituacaoXMLSefaz(pCaminhoXML: String);
  procedure AtualizarDadosMDFe(pCaminhoXML: String);
  procedure CancelarMDFe(pCaminhoXML, pMotivo: String);

  // Importar Notas Fiscais
  procedure AlterarSelecaoNotasFiscais(pValor: string);
  procedure AbrirQuerySelNotas(pManifesto, pCarga, pNrNotaFiscal: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure FecharQuerySelNotas();
  procedure ImportarNotasFiscais();

  // Importar Ctes
  procedure AlterarSelecaoCTes(pValor: string);
  procedure AbrirQuerySelCte(pManifesto, pCarga, pNrNotaFiscal: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure FecharQuerySelCte();
  procedure ImportarCTes();

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    QryDescargaAnterior, QryDescargaNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UDMManifestoEletronico, UDMEmpresa, UClassAuditoria, UClassCidade, UDMCidade,
  UDMTransportador, UClassTransportador, UClassVeiculo, UDMVeiculo,
  UClassConhecimentoTransp, UClassCTE, UDMCTe;

procedure AbrirQueryLista;
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.ParamByName('man_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.ParamByName('man_dt_emissao').AsDate := getDate;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Open();
end;

procedure AbrirListaPercurso(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_PERCURSO.Close;
  DMManifestoEletronico.fdqryLISTA_PERCURSO.ParamByName('mep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_PERCURSO.ParamByName('mep_numero').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_PERCURSO.Open();
end;

procedure AbrirQueryLookup(pAcao: string);
begin
  DMCidade.fdqryPESQUISA_CIDADE.Open();
end;

procedure FecharQueryLookup();
begin
  DMCidade.fdqryPESQUISA_CIDADE.Close;
end;

procedure AbrirListaDocumentos(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DOC.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DOC.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DOC.ParamByName('med_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DOC.Open();
end;

procedure AbrirQueryListaCidades(pUF: string);
begin
  DMManifestoEletronico.fdqryLISTA_CIDADE.Close;
  DMManifestoEletronico.fdqryLISTA_CIDADE.ParamByName('est_sigla').AsString := pUF;
  DMManifestoEletronico.fdqryLISTA_CIDADE.Close;
  DMManifestoEletronico.fdqryLISTA_CIDADE.Open;
end;

procedure FecharQueryListaCidades;
begin
  DMManifestoEletronico.fdqryLISTA_CIDADE.Close;
end;

procedure FecharQueryLista;
begin
  // Fechar query Percurso
  DMManifestoEletronico.fdqryLISTA_PERCURSO.Close;
  // Fechar query Manifesto
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Close;
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  objSeguradora: TSeguradora;
begin
  DMManifestoEletronico.fdtrnsManifesto.StartTransaction;
  DMManifestoEletronico.fdqryTB_MANIFESTO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassManifestoEletronico.AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMManifestoEletronico.fdqryTB_MANIFESTO.Insert;
    // 3 - Buscar o ultimo sequencial
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_MANIFESTO_ELETRONICO');
    pAbertura.pInteger01 := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
    // 4 - Preecher os campos chave
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString          := 'D';
    //1 - PRESTADOR DE SERVIÇO DE TRANSPORTE; 2 - NÃO PRESTADOR DE SERVIÇO DE TRANSPORTE
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger  := Tglobal.GetInstance.EmpnTipoEmitenteMDFe;
    // 01-Granel sólido; 02-Granel líquido; 03-Frigorificada; 04-Conteinerizada; 05-Carga Geral; 06-Neogranel;
    // 07-Perigosa (granel sólido); 08-Perigosa (granel líquido); 09-Perigosa (carga frigorificada); 10-Perigosa (conteinerizada); 11-Perigosa (carga geral).
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_CARGA.AsInteger  := Tglobal.GetInstance.EmpnTipoCargaMDFe;
    // 1 - NORMAL
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_DT_LANCAMENTO.AsDateTime := getNow;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_DT_EMISSAO.AsDateTime    := getDate;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_DATA_SAIDA.AsDateTime    := getDate;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_HORA_SAIDA.AsDateTime    := Time;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_INICIO.AsString       := TGlobal.GetInstance.EstSigla;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PESO_BRUTO.AsFloat       := 0;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VALOR_CARGA.AsFloat      := 0;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_NFE.AsFloat         := 0;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_NF.AsFloat          := 0;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_CTE.AsFloat         := 0;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_CT.AsFloat          := 0;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsInteger         := TGlobal.GetInstance.EmpnModeloMDFe;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger          := TGlobal.GetInstance.EmpnSerieMDFe;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_NUMERO.AsInteger         := UClassManifestoEletronico.RetornaProximoNumeroManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsString, DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger);
    //1 - RODOVIARIO; 2 - AÉREO; 3 - AQUAVIÁRIO; 4 - FERROVIÁRIO
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODALIDADE.AsInteger     := 1;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_RNTRC.AsString  := Tglobal.GetInstance.EmpnRNTRCMDFe;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIOT.AsString  := Tglobal.GetInstance.EmpnCIOTMDFe;

    objSeguradora := UClassSeguradora.RetornarSeguradoraPrincipal;
    try
      if (objSeguradora.SegId > 0) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.AsInteger := objSeguradora.SegId;
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_NOME.AsString    := objSeguradora.SegNome;
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_CNPJ.AsString    := objSeguradora.SegCNPJ;
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_APOLICE.AsString := objSeguradora.SegApolice;
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_AVERBACAO.AsString := objSeguradora.SegAverbacao;
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_RESP.AsInteger := 1;
      end;

    finally
      FreeAndNil(objSeguradora);
    end;


    // 5 - Aplicar um commit não cíclico
    if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO.Post;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    // Query MDFe
    // 1 - Query MDFe Abre junto com Query do Manifesto
    // 2 - Incluir o novo registro
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Insert;
    // 3 - Buscar o ultimo sequencial
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MANIFESTO.AsInteger := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_AMBIENTE.AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe;
    // 5 - Aplicar um commit não cíclico
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    // 6 - Colocar o Query NFE em modo de edição

    //Abrir query auxiliares
    UClassManifestoEletronico.AbrirQuery(pAbertura);
    DMManifestoEletronico.fdqryTB_MANIFESTO.Edit;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
  end;
  if (Acao = 'A') or (Acao = 'MDFE')then
  begin
    // 1 - Abrir o dataset
    UClassManifestoEletronico.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMManifestoEletronico.fdqryTB_MANIFESTO.Edit;
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMManifestoEletronico.fdqryTB_MANIFESTO.SQL.Text;
    QryAnterior.ParamByName('man_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('man_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassManifestoEletronico.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vMDFeID, vMDFeNumero: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMDFeID     := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsString;
    vMDFeNumero := 'MDF-e: ' + DMManifestoEletronico.fdqryTB_MANIFESTOMAN_NUMERO.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais MDFe
      UClassManifestoEletronico.CalcularValorManifesto(Acao);

      DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Last;
      if (DMManifestoEletronico.fdqryTB_MANIFESTO.Active) then
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_UF.AsString;
      // Gravar Manifesto
      if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO.Post;
      // Gravar MDF-e
      if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
      // Comitar e fechar Transação
      if (DMManifestoEletronico.fdtrnsManifesto.Active) then
        DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    end
    else
    if ((Acao = 'V') or (Acao = 'MDFE')) then
    begin
      // Gravar Manifesto
      if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO.Post;
      // Gravar MDF-e
      if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
      // Comitar e fechar Transação
      if (DMManifestoEletronico.fdtrnsManifesto.Active) then
        DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Percurso Manifesto
      UClassManifestoEletronico.ExcluirPercursoManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);
      // Excluir Documento Manifesto
      UClassManifestoEletronico.ExcluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, 0);
      // Excluir Averbações
      UClassManifestoEletronico.ExcluirAverbacao(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, 0);
      // Exclui Numero MDF-e
      UClassManifestoEletronico.ExcluirNumeroManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsString,
                                                       DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_AMBIENTE.AsInteger,
                                                       DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger);
      // Excluir MDF-e
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Delete;
      // Excluir Manifesto
      DMManifestoEletronico.fdqryTB_MANIFESTO.Delete;
      // Comitar e fechar Transação
      if (DMManifestoEletronico.fdtrnsManifesto.Active) then
        DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'MDFE' then Acao := 'A';
      QryNovo := DMManifestoEletronico.fdqryTB_MANIFESTO;
      UClassAuditoria.AuditarQuery('TB_MANIFESTO_ELETRONICO', 'MDF-e EMITIDO', vMDFeID, vMDFeNumero, Acao, getNow, QryAnterior, QryNovo, DMManifestoEletronico.fdtrnsManifesto, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Percurso Manifesto
      UClassManifestoEletronico.ExcluirPercursoManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);
      // Excluir Documento Manifesto
      UClassManifestoEletronico.ExcluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, 0);
      // Exclui Numero MDF-e
       UClassManifestoEletronico.ExcluirNumeroManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsString,
                                                        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_AMBIENTE.AsInteger,
                                                        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger);
      // Excluir MDF-e
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Delete;
      // Excluir Manifesto
      DMManifestoEletronico.fdqryTB_MANIFESTO.Delete;
      if (DMManifestoEletronico.fdtrnsManifesto.Active) then
        DMManifestoEletronico.fdtrnsManifesto.Commit;
    end
    else
    begin
      if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Cancel;
      if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO.Cancel;
      if (DMManifestoEletronico.fdtrnsManifesto.Active) then
        DMManifestoEletronico.fdtrnsManifesto.Rollback;
    end;
  end;
  // Fechar Query Manutenção Manifesto
  UCLassManifestoEletronico.FecharQuery();
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  // Fechar query lista cidades
  DMManifestoEletronico.fdqryLISTA_CIDADE.Close;
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Cidades Carregamento
  UClassManifestoEletronico.AbrirListaCidadesCarreg(pAbertura);

  UClassManifestoEletronico.AbrirListaPercurso(pAbertura);
  UClassManifestoEletronico.AbrirListaDescarga(pAbertura);
  UClassManifestoEletronico.AbrirListaTransportadores(pAbertura);
  UClassManifestoEletronico.AbrirListaContratantes(pAbertura);
  UClassManifestoEletronico.AbrirListaDocumentos(pAbertura);
  UClassManifestoEletronico.AbrirListaAverbacao(pAbertura);
  // Abrir Query MDFe
  UClassManifestoEletronico.AbrirQueryMDFe(pAbertura);

  // Abrir Query para manutenção da MDF-e
  DMManifestoEletronico.fdqryTB_MANIFESTO.Close;
  DMManifestoEletronico.fdqryTB_MANIFESTO.ParamByName('man_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryTB_MANIFESTO.ParamByName('man_id').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryTB_MANIFESTO.Open;
end;

procedure FecharQuery();
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DOC.Close;
  DMManifestoEletronico.fdqryLISTA_PERCURSO.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Close;
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Close;
  DMManifestoEletronico.fdqryTB_MANIFESTO.Close;
end;

procedure AbrirQueryMDFe(pAbertura: TParametro);
begin
  // Abrir Query para manutenção dos MDF-e
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Close;
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.ParamByName('mem_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.ParamByName('mem_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Open;
end;

procedure ExcluirNumeroManifesto(pModelo : string; pAmbiente, pSerie : integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_manifesto_eletronico_num         ');
    Query.SQL.Add(' where (men_empresa = :men_empresa) and          ');
    Query.SQL.Add('       (men_manifesto = :men_manifesto) and      ');
    Query.SQL.Add('       (men_modelo = :men_modelo) and            ');
    Query.SQL.Add('       (men_serie = :men_serie) and              ');
    Query.SQL.Add('       (men_numero = :men_numero) and            ');
    Query.SQL.Add('       (men_ambiente = :men_ambiente)            ');
    Query.ParamByName('men_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('men_manifesto').AsInteger := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
    Query.ParamByName('men_modelo').AsString := pModelo;
    Query.ParamByName('men_serie').AsInteger := pSerie;
    Query.ParamByName('men_numero').AsInteger := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_NUMERO.AsInteger;
    Query.ParamByName('men_ambiente').AsInteger := pAmbiente;
    Query.ExecSQL;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
     DMManifestoEletronico.fdtrnsManifesto.Commit;
  finally
    FreeAndNil(Query);
  end;
end;


procedure ExcluirPercursoManifesto(pNumero: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_manifesto_eletronico_per         ');
    Query.SQL.Add(' where (tb_manifesto_eletronico_per.mep_empresa = :mep_empresa) and  ');
    Query.SQL.Add('       (tb_manifesto_eletronico_per.mep_numero = :mep_numero)         ');
    Query.ParamByName('mep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mep_numero').AsInteger := pNumero;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


procedure IncluirPercurso(pUF: string);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_MANIFESTO_ELETRONICO_PER (MEP_EMPRESA,           ');
    Query.SQL.Add('                                         MEP_NUMERO,            ');
    Query.SQL.Add('                                         MEP_UF)                ');
    Query.SQL.Add('                                 values (:MEP_EMPRESA,            ');
    Query.SQL.Add('                                         :MEP_NUMERO,             ');
    Query.SQL.Add('                                         :MEP_UF)                 ');
    // Prencher Parametros
    Query.ParamByName('MEP_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MEP_NUMERO').AsInteger  := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
    Query.ParamByName('MEP_UF').AsString       := pUF;
    Query.ExecSQL;
    Query.Close;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
     DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExistePercurso(pNumero: Integer; pUF: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                ');
    Query.SQL.Add('     tb_manifesto_eletronico_per.mep_numero                            ');
    Query.SQL.Add(' from tb_manifesto_eletronico_per                                      ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('       (tb_manifesto_eletronico_per.mep_empresa = :mep_empresa)        ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('       (tb_manifesto_eletronico_per.mep_numero = :mep_numero)          ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('       (tb_manifesto_eletronico_per.mep_uf = :mep_uf)                  ');
    Query.SQL.Add('     )                                                                 ');
    Query.ParamByName('mep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mep_numero').AsInteger  := pNumero;
    Query.ParamByName('mep_uf').AsString       := pUF;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True //Query.FieldByName('mep_numero').AsInteger
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExisteDocumento(pManifesto: Integer; pChave: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                ');
    Query.SQL.Add('     tb_manifesto_eletronico_doc.med_numero                            ');
    Query.SQL.Add(' from tb_manifesto_eletronico_doc                                      ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_empresa = :med_empresa)        ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_manifesto = :med_manifesto)          ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_chave_acesso = :med_chave_acesso)     ');
    Query.SQL.Add('     )                                                                 ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_manifesto').AsInteger  := pManifesto;
    Query.ParamByName('med_chave_acesso').AsString    := pChave;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Averbações de seguro
procedure AbrirListaAverbacao(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.ParamByName('mav_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.ParamByName('mav_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Open();
end;

function SequencialManifestoAverbacao(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_manifesto_eletronico_averb.mav_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_manifesto_eletronico_averb                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_manifesto_eletronico_averb.mav_empresa = :mav_empresa) and           ');
    Query.SQL.Add('  (tb_manifesto_eletronico_averb.mav_manifesto = :mav_manifesto)           ');
    Query.ParamByName('mav_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mav_manifesto').AsInteger := pManifesto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirManifestoAverbacao(pManifesto: integer; pAverb: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  insert into TB_MANIFESTO_ELETRONICO_AVERB(MAV_EMPRESA,     ');
    Query.SQL.Add('                                        MAV_MANIFESTO,       ');
    Query.SQL.Add('                                        MAV_SEQUENCIAL,      ');
    Query.SQL.Add('                                        MAV_AVERBACAO)       ');
    Query.SQL.Add('                               values (:MAV_EMPRESA,         ');
    Query.SQL.Add('                                       :MAV_MANIFESTO,       ');
    Query.SQL.Add('                                       :MAV_SEQUENCIAL,      ');
    Query.SQL.Add('                                       :MAV_AVERBACAO)       ');

    Query.ParamByName('MAV_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MAV_MANIFESTO').AsInteger     := pManifesto;
    Query.ParamByName('MAV_SEQUENCIAL').AsInteger     := UClassManifestoEletronico.SequencialManifestoAverbacao(pManifesto);
    Query.ParamByName('MAV_AVERBACAO').AsString      := pAverb;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirAverbacao(pManifesto: Integer; pSeq: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_manifesto_eletronico_averb         ');
    Query.SQL.Add(' where (tb_manifesto_eletronico_averb.mav_empresa      = :mav_empresa)   ');

    if (pSeq > 0) then
      Query.SQL.Add('      and (tb_manifesto_eletronico_averb.mav_sequencial = :mav_sequencial) ');

    Query.ParamByName('mav_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    if (pSeq > 0) then
      Query.ParamByName('mav_sequencial').AsInteger := pSeq;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Contratantes de seguro
procedure AbrirListaContratantes(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.ParamByName('mac_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.ParamByName('mac_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Open();
end;

function SequencialManifestoContratantes(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_manifesto_elet_contratantes.mac_sequencia), 0) + 1 sequencia ');
    Query.SQL.Add('from tb_manifesto_elet_contratantes                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_manifesto_elet_contratantes.mac_empresa = :mac_empresa) and           ');
    Query.SQL.Add('  (tb_manifesto_elet_contratantes.mac_manifesto = :mac_manifesto)           ');
    Query.ParamByName('mac_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mac_manifesto').AsInteger := pManifesto;
    Query.Open;
    sequencial := Query.FieldByName('sequencia').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirManifestoContratantes(pManifesto, pCliente: integer; pCNPJCPF: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  insert into TB_MANIFESTO_ELET_CONTRATANTES(MAC_EMPRESA,    ');
    Query.SQL.Add('                                        MAC_MANIFESTO,       ');
    Query.SQL.Add('                                        MAC_SEQUENCIA,       ');
    Query.SQL.Add('                                        MAC_CLIENTE,         ');
    Query.SQL.Add('                                        MAC_CPF_CNPJ)        ');
    Query.SQL.Add('                               values (:MAC_EMPRESA,         ');
    Query.SQL.Add('                                       :MAC_MANIFESTO,       ');
    Query.SQL.Add('                                       :MAC_SEQUENCIA,       ');
    Query.SQL.Add('                                       :MAC_CLIENTE,         ');
    Query.SQL.Add('                                       :MAC_CPF_CNPJ)        ');

    Query.ParamByName('MAC_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MAC_MANIFESTO').AsInteger     := pManifesto;
    Query.ParamByName('MAC_SEQUENCIA').AsInteger     := UClassManifestoEletronico.SequencialManifestoContratantes(pManifesto);
    if (pCliente > 0) then
      Query.ParamByName('MAC_CLIENTE').AsInteger      := pCliente
    else
      Query.ParamByName('MAC_CLIENTE').Clear;

    Query.ParamByName('MAC_CPF_CNPJ').AsString      := pCNPJCPF;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;


procedure ExcluirContratantes(pManifesto: Integer; pSeq: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_manifesto_elet_contratantes         ');
    Query.SQL.Add(' where (tb_manifesto_elet_contratantes.mac_empresa      = :mac_empresa)   ');

    if (pSeq > 0) then
      Query.SQL.Add('      and (tb_manifesto_elet_contratantes.mac_sequencia = :mac_sequencia) ');

    Query.ParamByName('mac_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    if (pSeq > 0) then
      Query.ParamByName('mac_sequencia').AsInteger := pSeq;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExisteContratante(pManifesto: Integer; pCNPJCPF: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                ');
    Query.SQL.Add('     tb_manifesto_elet_contratantes.mac_sequencia                      ');
    Query.SQL.Add(' from tb_manifesto_elet_contratantes                                   ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('       (tb_manifesto_elet_contratantes.mac_empresa = :mac_empresa)     ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('       (tb_manifesto_elet_contratantes.mac_manifesto = :mac_manifesto) ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('       (tb_manifesto_elet_contratantes.mac_cpf_cnpj = :mac_cpf_cnpj)   ');
    Query.SQL.Add('     )                                                                 ');
    Query.ParamByName('mac_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mac_manifesto').AsInteger  := pManifesto;
    Query.ParamByName('mac_cpf_cnpj').AsString    := pCNPJCPF;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True //Query.FieldByName('mep_numero').AsInteger
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirPercurso(pNumero : integer; pUF: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_manifesto_eletronico_per         ');
    Query.SQL.Add(' where (tb_manifesto_eletronico_per.mep_empresa = :mep_empresa) and  ');
    Query.SQL.Add('       (tb_manifesto_eletronico_per.mep_numero = :mep_numero) and     ');
    Query.SQL.Add('       (tb_manifesto_eletronico_per.mep_uf = :mep_uf)      ');
    Query.ParamByName('mep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mep_numero').AsInteger := pNumero;
    Query.ParamByName('mep_uf').AsString := pUF;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaProximoNumeroManifesto(pModelo: string; pSerie: Integer): Integer;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_manifesto_eletronico_num.men_numero), 0) + 1 numero ');
    Query.SQL.Add('from tb_manifesto_eletronico_num                                           ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_manifesto_eletronico_num.men_empresa = :men_empresa)                 ');
    Query.SQL.Add('  and (tb_manifesto_eletronico_num.men_modelo = :men_modelo)               ');
    Query.SQL.Add('  and (tb_manifesto_eletronico_num.men_serie = :men_serie)                 ');
    Query.SQL.Add('  and (tb_manifesto_eletronico_num.men_ambiente = :men_ambiente)           ');
    Query.ParamByName('men_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('men_modelo').AsString := pModelo;
    Query.ParamByName('men_serie').AsInteger := pSerie;
    Query.ParamByName('men_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    vProximoNumero := Query.FieldByName('numero').AsInteger;
    Query.Close;

   // Atualizar TB_MANIFESTO_ELETRONICO_NUM
   Query.SQL.Clear;
   Query.SQL.Add(' insert into tb_manifesto_eletronico_num (men_empresa,         ');
   Query.SQL.Add('                                          men_manifesto,       ');
   Query.SQL.Add('                                          men_modelo,          ');
   Query.SQL.Add('                                          men_serie,           ');
   Query.SQL.Add('                                          men_numero,          ');
   Query.SQL.Add('                                          men_ambiente)        ');
   Query.SQL.Add('                                 values (:men_empresa,        ');
   Query.SQL.Add('                                         :men_manifesto,      ');
   Query.SQL.Add('                                         :men_modelo,         ');
   Query.SQL.Add('                                         :men_serie,          ');
   Query.SQL.Add('                                         :men_numero,         ');
   Query.SQL.Add('                                         :men_ambiente)       ');
   Query.ParamByName('men_empresa').AsInteger := TGlobal.GetInstance.EmpId;
   Query.ParamByName('men_manifesto').AsInteger := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
   Query.ParamByName('men_modelo').AsString := pModelo;
   Query.ParamByName('men_serie').AsInteger := pSerie;
   Query.ParamByName('men_numero').AsInteger := vProximoNumero;
   Query.ParamByName('men_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
   Query.ExecSQL;
   if (DMManifestoEletronico.fdtrnsManifesto.Active) then
     DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
  Result := vProximoNumero;
end;

procedure CalcularValorManifesto(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Manifesto
    DMManifestoEletronico.fdqryTB_MANIFESTO.OnCalcFields(DMManifestoEletronico.fdqryTB_MANIFESTO);
    // Total
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_NFE.AsInteger  := DMManifestoEletronico.fdqryTB_MANIFESTOFC_QTDE_NFE.AsInteger;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_NF.AsInteger   := DMManifestoEletronico.fdqryTB_MANIFESTOFC_QTDE_NF.AsInteger;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_CTE.AsInteger  := DMManifestoEletronico.fdqryTB_MANIFESTOFC_QTDE_CTE.AsInteger;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_CT.AsInteger   := DMManifestoEletronico.fdqryTB_MANIFESTOFC_QTDE_CT.AsInteger;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VALOR_CARGA.AsCurrency := TGlobal.GetInstance.Arredondar(DMManifestoEletronico.fdqryTB_MANIFESTOFC_TOTAL_MDF.AsCurrency, 2);
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PESO_BRUTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMManifestoEletronico.fdqryTB_MANIFESTOFC_TOTAL_PESO.AsCurrency, 4);
  end;
end;

procedure FiltrarQueryListaManifesto(pStatus, pFormaEmissao, pNumero, pCondutor, pVeiculo: string; pDataInicial, pDataFinal: TDate);
var
  vSqlPadrao: String;
begin
  // Salvar sql padrao e retorna-la qdo fechar query
  if (vSqlPadrao = EmptyStr) then
    vSqlPadrao := DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Text;

  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMManifestoEletronico.fdqryLISTA_MANIFESTO);
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Clear;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add(vSqlPadrao);
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add('where (tb_manifesto_eletronico.man_empresa = :man_empresa)');

  if (pStatus <> EmptyStr) then
    DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add(' and (tb_manifesto_eletronico.man_status = ''' + pStatus + ''')' );

  if (pFormaEmissao <> EmptyStr) then
    DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add(' and (tb_manifesto_eletronico_mdf.mem_forma_emissao = ' + pFormaEmissao + ')' );

  if (pNumero <> EmptyStr) then
    DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add(' and (tb_manifesto_eletronico.man_numero = ' + pNumero + ')' );

  if (pCondutor <> EmptyStr) then
    DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add(' and (tb_manifesto_eletronico.man_transportador = ' + pCondutor + ')' );

  if (pVeiculo <> EmptyStr) then
    DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add(' and (tb_manifesto_eletronico.man_veiculo = ' + pVeiculo + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add(' and (tb_manifesto_eletronico.man_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Add('order by tb_manifesto_eletronico.man_id desc');
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.ParamByName('man_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Open();
end;

function RetornaQueryPesquisaTransportador(): TFDQuery;
begin
  DMTransportador.fdqryPESQUISA_TRANSPORTADOR.ParamByName('transp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMTransportador.fdqryPESQUISA_TRANSPORTADOR;
end;

// Cidades Carregamento
procedure AbrirListaCidadesCarreg(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.ParamByName('mec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.ParamByName('mec_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Open();
end;

function SequencialCidadesCarregamento(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_manifesto_elet_carregamento.mec_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_manifesto_elet_carregamento                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_manifesto_elet_carregamento.mec_empresa = :mec_empresa) and           ');
    Query.SQL.Add('  (tb_manifesto_elet_carregamento.mec_manifesto = :mec_manifesto)           ');
    Query.ParamByName('mec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mec_manifesto').AsInteger := pManifesto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirCidadeCarregamento(pManifesto, pOrdem, pCidade: Integer; pCodMunicipio, pNomeCidade, pUF:String);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_MANIFESTO_ELET_CARREGAMENTO (MEC_EMPRESA,         ');
    Query.SQL.Add('                                            MEC_MANIFESTO,       ');
    Query.SQL.Add('                                            MEC_SEQUENCIA,       ');
    Query.SQL.Add('                                            MEC_ORDEM,           ');
    Query.SQL.Add('                                            MEC_CIDADE,          ');
    Query.SQL.Add('                                            MEC_COD_MUNICIPIO,   ');
    Query.SQL.Add('                                            MEC_CIDADE_NOME,     ');
    Query.SQL.Add('                                            MEC_UF)              ');
    Query.SQL.Add('                                   values (:MEC_EMPRESA,         ');
    Query.SQL.Add('                                           :MEC_MANIFESTO,       ');
    Query.SQL.Add('                                           :MEC_SEQUENCIA,       ');
    Query.SQL.Add('                                           :MEC_ORDEM,           ');
    Query.SQL.Add('                                           :MEC_CIDADE,          ');
    Query.SQL.Add('                                           :MEC_COD_MUNICIPIO,   ');
    Query.SQL.Add('                                           :MEC_CIDADE_NOME,     ');
    Query.SQL.Add('                                           :MEC_UF)              ');
    Query.ParamByName('MEC_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MEC_MANIFESTO').AsInteger     := pManifesto;
    Query.ParamByName('MEC_SEQUENCIA').AsInteger     := SequencialCidadesCarregamento(pManifesto);
    Query.ParamByName('MEC_ORDEM').AsInteger         := pOrdem;
    Query.ParamByName('MEC_CIDADE').AsInteger        := pCidade;
    Query.ParamByName('MEC_COD_MUNICIPIO').AsString  := pCodMunicipio;
    Query.ParamByName('MEC_CIDADE_NOME').AsString    := pNomeCidade;
    Query.ParamByName('MEC_UF').AsString             := pUF;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirCidadeCarregamento(pManifesto: Integer; pSeq: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_MANIFESTO_ELET_CARREGAMENTO  ');
    Query.SQL.Add(' where (MEC_EMPRESA = :MEC_EMPRESA) and      ');
    Query.SQL.Add('       (MEC_MANIFESTO = :MEC_MANIFESTO)   ');
    if (pSeq > 0) then
      Query.SQL.Add('      and (MEC_SEQUENCIA = :MEC_SEQUENCIA)      ');

    Query.ParamByName('mec_empresa').AsInteger   := Tglobal.GetInstance.EmpId;
    Query.ParamByName('mec_manifesto').AsInteger := pManifesto;
    Query.ParamByName('mec_sequencia').AsInteger := pSeq;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirCidadeDescarregamento(pManifesto: Integer; pSeq: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_MANIFESTO_ELET_DESCARGA  ');
    Query.SQL.Add(' where (MED_EMPRESA = :MED_EMPRESA) and      ');
    Query.SQL.Add('       (MED_MANIFESTO = :MED_MANIFESTO)   ');
    if (pSeq > 0) then
      Query.SQL.Add('      and (MED_SEQUENCIA = :MED_SEQUENCIA)      ');

    Query.ParamByName('med_empresa').AsInteger   := Tglobal.GetInstance.EmpId;
    Query.ParamByName('med_manifesto').AsInteger := pManifesto;
    if (pSeq > 0) then
      Query.ParamByName('med_sequencia').AsInteger := pSeq;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function PegaUltimaOrdemCarregamento(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                        ');
    Query.SQL.Add('     tb_manifesto_elet_carregamento.mec_ordem                             ');
    Query.SQL.Add(' from tb_manifesto_elet_carregamento                                      ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('        (tb_manifesto_elet_carregamento.mec_empresa = :mec_empresa)       ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('        (tb_manifesto_elet_carregamento.mec_manifesto = :mec_manifesto)         ');
    Query.SQL.Add('    )                                                                  ');
    Query.SQL.Add(' order by tb_manifesto_elet_carregamento.mec_ordem desc                   ');
    Query.ParamByName('mec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mec_manifesto').AsInteger  := pManifesto;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := (Query.FieldByName('mec_ordem').AsInteger + 1)
    else
      Result := 1;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarExistenciaCidadeCarregamento(pManifesto, pCidade: Integer): Integer;
var
  Query: TFDQuery;
  sequencia: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                 ');
    Query.SQL.Add('    coalesce(tb_manifesto_elet_carregamento.mec_sequencia, 0) as sequencia ');
    Query.SQL.Add('from tb_manifesto_elet_carregamento                                        ');
    Query.SQL.Add('where                                                                  ');
    Query.SQL.Add('   (                                                                   ');
    Query.SQL.Add('      (tb_manifesto_elet_carregamento.mec_empresa = :mec_empresa)          ');
    Query.SQL.Add('   and                                                                 ');
    Query.SQL.Add('      (tb_manifesto_elet_carregamento.mec_manifesto = :mec_manifesto)      ');
    Query.SQL.Add('   and                                                                 ');
    Query.SQL.Add('      (tb_manifesto_elet_carregamento.mec_cidade= :mec_cidade)             ');
    Query.SQL.Add('   )                                                                   ');

    Query.ParamByName('mec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mec_manifesto').AsInteger := pManifesto;
    Query.ParamByName('mec_cidade').AsInteger := pCidade;
    Query.Open;
    sequencia := Query.FieldByName('sequencia').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencia;
end;

// Cidades Descarga
procedure AbrirListaDescarga(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.ParamByName('med_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Open();
end;

procedure AbrirListaDescargaDoc(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.ParamByName('med_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.ParamByName('med_descarga').AsInteger := pAbertura.pInteger02;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.Open();
end;

function SequencialCidadeDescarga(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_manifesto_elet_descarga.med_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_manifesto_elet_descarga                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_manifesto_elet_descarga.med_empresa = :med_empresa) and           ');
    Query.SQL.Add('  (tb_manifesto_elet_descarga.med_manifesto = :med_manifesto)           ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_manifesto').AsInteger := pManifesto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure AbrirQueryDescarga(pAbertura: TParametro);
begin
  UClassManifestoEletronico.AbrirListaDescargaDoc(pAbertura);

  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Close;
  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.ParamByName('med_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.ParamByName('med_sequencia').AsInteger := pAbertura.pInteger02;
  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Open();
end;

procedure IniciarDescarga(Acao: string; pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassManifestoEletronico.AbrirQueryDescarga(pAbertura);

    // 2 - Incluir o novo registro
    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_MANIFESTO.AsInteger := pAbertura.pInteger01;
    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger := SequencialCidadeDescarga(pAbertura.pInteger01);
    pAbertura.pInteger02 := DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger;
    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_ORDEM.AsInteger := UClassManifestoEletronico.PegaUltimaOrdemDescarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);

    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Post;

    UClassManifestoEletronico.AbrirQueryDescarga(pAbertura);
    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Edit;
  end;
  if (Acao = 'A')then
  begin
    // 1 - Abrir o dataset
    UClassManifestoEletronico.AbrirQueryDescarga(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Edit;

    // Copiar Query para Auditar
    QryDescargaAnterior := TFDQuery.Create(nil);
    QryDescargaAnterior.Connection := DMBase.fdconBase;
    QryDescargaAnterior.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    QryDescargaAnterior.Close;
    QryDescargaAnterior.SQL.Clear;
    QryDescargaAnterior.SQL.Text := DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.SQL.Text;
    QryDescargaAnterior.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryDescargaAnterior.ParamByName('med_manifesto').AsInteger := pAbertura.pInteger01;
    QryDescargaAnterior.ParamByName('med_sequencia').AsInteger := pAbertura.pInteger02;
    QryDescargaAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassManifestoEletronico.AbrirQueryDescarga(pAbertura);
  end;
end;

procedure FinalizarDescarga(Botao, Acao: string);
var
  mensagem: string;
  vID, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vID   := DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_MANIFESTO.AsString;
    vDesc := 'Cidade: ' + DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE_NOME.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      // Gravar Pedido
      if (DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Post;

    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryDescargaNovo := DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA;
      UClassAuditoria.AuditarQuery('TB_MANIFESTO_ELETRONICO', 'CIDADE DESCARGA', vID, vDesc, Acao, getNow, QryDescargaAnterior, QryDescargaNovo, DMManifestoEletronico.fdtrnsManifesto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      UClassManifestoEletronico.ExcluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_MANIFESTO.AsInteger,
                                                  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger);
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Delete;
    end
    else
    begin
      if (DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Cancel;
    end;
  end;
  DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA.Close;
end;

function SequencialDocumentos(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_manifesto_eletronico_doc.med_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_manifesto_eletronico_doc                                                  ');
    Query.SQL.Add('where                                                                             ');
    Query.SQL.Add('  (tb_manifesto_eletronico_doc.med_empresa = :med_empresa) and                    ');
    Query.SQL.Add('  (tb_manifesto_eletronico_doc.med_manifesto = :med_manifesto)                    ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_manifesto').AsInteger := pManifesto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function VerificarExistenciaCidadeDescarga(pManifesto, pCidade: Integer): Integer;
var
  Query: TFDQuery;
  sequencia: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                 ');
    Query.SQL.Add('    coalesce(tb_manifesto_elet_descarga.med_sequencia, 0) as sequencia ');
    Query.SQL.Add('from tb_manifesto_elet_descarga                                        ');
    Query.SQL.Add('where                                                                  ');
    Query.SQL.Add('   (                                                                   ');
    Query.SQL.Add('      (tb_manifesto_elet_descarga.med_empresa = :med_empresa)          ');
    Query.SQL.Add('   and                                                                 ');
    Query.SQL.Add('      (tb_manifesto_elet_descarga.med_manifesto = :med_manifesto)      ');
    Query.SQL.Add('   and                                                                 ');
    Query.SQL.Add('      (tb_manifesto_elet_descarga.med_cidade= :med_cidade)             ');
    Query.SQL.Add('   )                                                                   ');

    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_manifesto').AsInteger := pManifesto;
    Query.ParamByName('med_cidade').AsInteger := pCidade;
    Query.Open;
    sequencia := Query.FieldByName('sequencia').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencia;
end;

procedure IncluirDocumentos(pManifesto, pDescarga, pNumero: Integer; pTipo, pChave: string; pValor, pPeso: Currency);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_MANIFESTO_ELETRONICO_DOC (MED_EMPRESA,             ');
    Query.SQL.Add('                                         MED_MANIFESTO,           ');
    Query.SQL.Add('                                         MED_DESCARGA,            ');
    Query.SQL.Add('                                         MED_SEQUENCIA,           ');
    Query.SQL.Add('                                         MED_NUMERO,              ');
    Query.SQL.Add('                                         MED_TIPO_DOC,            ');
    Query.SQL.Add('                                         MED_CHAVE_ACESSO,        ');
    Query.SQL.Add('                                         MED_VALOR,               ');
    Query.SQL.Add('                                         MED_PESO_BRUTO)          ');
    Query.SQL.Add('                                 values (:MED_EMPRESA,            ');
    Query.SQL.Add('                                         :MED_MANIFESTO,          ');
    Query.SQL.Add('                                         :MED_DESCARGA,           ');
    Query.SQL.Add('                                         :MED_SEQUENCIA,          ');
    Query.SQL.Add('                                         :MED_NUMERO,             ');
    Query.SQL.Add('                                         :MED_TIPO_DOC,           ');
    Query.SQL.Add('                                         :MED_CHAVE_ACESSO,       ');
    Query.SQL.Add('                                         :MED_VALOR,              ');
    Query.SQL.Add('                                         :MED_PESO)               ');
    // Prencher Parametros
    Query.ParamByName('MED_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MED_MANIFESTO').AsInteger   := pManifesto;
    Query.ParamByName('MED_DESCARGA').AsInteger    := pDescarga;
    Query.ParamByName('MED_SEQUENCIA').AsInteger   := SequencialDocumentos(pManifesto);
    Query.ParamByName('MED_TIPO_DOC').AsString     := pTipo;
    Query.ParamByName('MED_NUMERO').AsInteger      := pNumero;
    Query.ParamByName('MED_CHAVE_ACESSO').AsString := pChave;
    Query.ParamByName('MED_VALOR').AsCurrency      := pValor;
    Query.ParamByName('MED_PESO').AsCurrency       := pPeso;
    Query.ExecSQL;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure ExcluirDocumentos(pManifesto, pDescarga: Integer; pSeq: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_manifesto_eletronico_doc         ');
    Query.SQL.Add(' where (tb_manifesto_eletronico_doc.med_empresa      = :med_empresa)   ');
    Query.SQL.Add('      and (tb_manifesto_eletronico_doc.med_manifesto       = :med_manifesto) ');
    if (pDescarga > 0) then
      Query.SQL.Add('      and (tb_manifesto_eletronico_doc.med_descarga       = :med_descarga) ');

    if (pSeq > 0) then
      Query.SQL.Add('      and (tb_manifesto_eletronico_doc.med_sequencia = :med_sequencia) ');

    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_manifesto').AsInteger := pManifesto;

    if (pDescarga > 0) then
      Query.ParamByName('med_descarga').AsInteger := pDescarga;

    if (pSeq > 0) then
      Query.ParamByName('med_sequencia').AsInteger := pSeq;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function PegaUltimaOrdemDescarregamento(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                        ');
    Query.SQL.Add('     tb_manifesto_elet_descarga.med_ordem                             ');
    Query.SQL.Add(' from tb_manifesto_elet_descarga                                      ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('        (tb_manifesto_elet_descarga.med_empresa = :med_empresa)       ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('        (tb_manifesto_elet_descarga.med_manifesto = :med_manifesto)         ');
    Query.SQL.Add('    )                                                                  ');
    Query.SQL.Add(' order by tb_manifesto_elet_descarga.med_ordem desc                   ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_manifesto').AsInteger  := pManifesto;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := (Query.FieldByName('med_ordem').AsInteger + 1)
    else
      Result := 1;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Modal Rodovia

// Transportadores
procedure AbrirListaTransportadores(pAbertura: TParametro);
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.ParamByName('met_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.ParamByName('met_manifesto').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.Open();
end;

function SequencialManifestoTransportador(pManifesto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_manifesto_transportador.met_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_manifesto_transportador                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_manifesto_transportador.met_empresa = :met_empresa) and           ');
    Query.SQL.Add('  (tb_manifesto_transportador.met_manifesto = :met_manifesto)           ');
    Query.ParamByName('met_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('met_manifesto').AsInteger := pManifesto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirManifestoTransportador(pManifesto, pTransp: integer; pNome, pCPF: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  insert into TB_MANIFESTO_TRANSPORTADOR(MET_EMPRESA,       ');
    Query.SQL.Add('                                        MET_MANIFESTO,       ');
    Query.SQL.Add('                                        MET_SEQUENCIA,       ');
    Query.SQL.Add('                                        MET_TRANSPORTADOR,   ');
    Query.SQL.Add('                                        MET_NOME_TRANSP,     ');
    Query.SQL.Add('                                        MET_CPF)             ');
    Query.SQL.Add('                               values (:MET_EMPRESA,         ');
    Query.SQL.Add('                                       :MET_MANIFESTO,       ');
    Query.SQL.Add('                                       :MET_SEQUENCIA,       ');
    Query.SQL.Add('                                       :MET_TRANSPORTADOR,   ');
    Query.SQL.Add('                                       :MET_NOME_TRANSP,     ');
    Query.SQL.Add('                                       :MET_CPF)             ');

    Query.ParamByName('MET_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MET_MANIFESTO').AsInteger     := pManifesto;
    Query.ParamByName('MET_SEQUENCIA').AsInteger     := SequencialManifestoTransportador(pManifesto);
    Query.ParamByName('MET_TRANSPORTADOR').AsInteger := pTransp;
    Query.ParamByName('MET_NOME_TRANSP').AsString    := pNome;
    Query.ParamByName('MET_CPF').AsString            := pCPF;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirTransportadores(pManifesto: Integer; pSeq: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_manifesto_transportador         ');
    Query.SQL.Add(' where (tb_manifesto_transportador.met_empresa      = :met_empresa)   ');

    if (pSeq > 0) then
      Query.SQL.Add('      and (tb_manifesto_transportador.met_sequencia = :met_sequencia) ');

    Query.ParamByName('met_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    if (pSeq > 0) then
      Query.ParamByName('met_sequencia').AsInteger := pSeq;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Comandos MDF-e
function ConfigurarComponenteMDFe: Boolean;
var
  ok: Boolean;
begin
  Result := False;
  try
    // Configurações -> Certificados
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Certificados.ArquivoPFX  := TGlobal.GetInstance.EmpnCertificadoCaminho;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Certificados.VerificarValidade := True;

    // Configurações -> Geral
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.FormaEmissao := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe));
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.Salvar       := (TGlobal.GetInstance.EmpnGeralSalvarRespostaMDFe = 'S');
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.VersaoDF     := ve300;
    // Configurações -> WebServices
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.AguardarConsultaRet      := 0;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.AguardarConsultaRet      := 4000;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.Ambiente                 := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.IntervaloTentativas      := 0;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.Tentativas               := 5;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.UF                       := TGlobal.GetInstance.EmpnWsUf;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.Visualizar               := False;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.ProxyHost                := TGlobal.GetInstance.EmpnWsProxyHost;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.ProxyPort                := TGlobal.GetInstance.EmpnWsProxyPorta;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.ProxyUser                := TGlobal.GetInstance.EmpnWsProxyUsuario;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.ProxyPass                := TGlobal.GetInstance.EmpnWsProxySenha;
    DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.Salvar                   := True;

    // Versão Nota Fiscal
    if (TGlobal.GetInstance.EmpnCertificadoSSLLib > -1) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLLib := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib)
    else
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLLib := libCustom;

    if (TGlobal.GetInstance.EmpnCertificadoSSLCryptLib > -1) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLCryptLib := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib)
    else
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLCryptLib := cryWinCrypt;

    if (TGlobal.GetInstance.EmpnCertificadoSSLHttpLib > -1) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLHttpLib := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib)
    else
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLHttpLib := httpWinHttp;

    if (TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib > -1) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib)
    else
      DMManifestoEletronico.ACBrMDFe.Configuracoes.Geral.SSLXmlSignLib := xsMsXml;


    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
      DMManifestoEletronico.ACBrMDFe.Configuracoes.WebServices.SSLType := LT_TLSv1_2;

    with DMManifestoEletronico.ACBrMDFe.Configuracoes.Arquivos do
    begin
      SalvarApenasMDFeProcessados := True;
      Salvar             := True;
      SepararPorMes      := True;
      AdicionarLiteral   := True;
      EmissaoPathMDFe    := True;
      SepararPorCNPJ     := False;
      SepararPorModelo   := True;
      PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosRespostaMDFe + '\XML\LOG';
      PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\MDFE';
      PathMDFe           := TGlobal.GetInstance.EmpnCaminhoMDFe;
      PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTOMDFe;
    end;

    // DAMDFe
    if DMManifestoEletronico.ACBrMDFe.DAMDFe <> nil then
    begin
      DMManifestoEletronico.ACBrMDFe.DAMDFe.PathPDF           := TGlobal.GetInstance.EmpnGeralArquivosRespostaMDFe + '\PDF';
      DMManifestoEletronico.ACBrMDFe.DAMDFe.ExpandeLogoMarca := False;
      DMManifestoEletronico.ACBrMDFe.DAMDFe.Logo              := TGlobal.GetInstance.EmpnGeralLogo;
      DMManifestoEletronico.ACBrMDFe.DAMDFe.MostraPreview    := True;
      DMManifestoEletronico.ACBrMDFe.DAMDFe.TipoDAMDFe        := StrToTpImp(ok, '1');
    end;

    // DAMDFe
    if (DMManifestoEletronico.ACBrMDFe.DAMDFe <> nil) then
    begin
      // Danfe Retrato
      DMManifestoEletronico.ACBrMDFe.DAMDFe.TipoDAMDFe := StrToTpImp(ok, '1');
      // Mostrar Preview ao transmitir a MDFe
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.MostraPreview := True;
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.VersaoDAMDFe   := '3.0';
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.Sistema        := 'Parmasoft Ltda - O Software na Medida Certa para a Sua Empresa';
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.Logo           := TGlobal.GetInstance.EmpnGeralLogo;
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.PathPDF        := TGlobal.GetInstance.EmpnCaminhoPDFMDFe;
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.FastFile       := TGlobal.GetInstance.EmpnGeralArquivosRespostaMDFe + '\Report\DAMDFe_Retrato.fr3';
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosRespostaMDFe + '\Report\EVENTOS_MDFE.fr3';

      DMManifestoEletronico.ACBrMDFeDAMDFEFast.MargemInferior := 0;
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.MargemSuperior := 0;
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.MargemEsquerda := 0;
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.MargemDireita := 0;

      if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDFMDFe))) then
        CreateDir(TGlobal.GetInstance.EmpnCaminhoPDFMDFe);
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
begin
  Result := DMManifestoEletronico.ACBrMDFe.WebServices.StatusServico.Executar;
end;

procedure AtualizarStatusManifesto(pStatus: String);
begin
  if not(DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
    DMManifestoEletronico.fdqryTB_MANIFESTO.Edit;
  DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString := pStatus;
end;

function PreencherDadosMDFe(): Boolean;
var
  ok: Boolean;
  vAberturaDoc, vAberturaTrasp: TParametro;
begin
  Result := False;
  try
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
    with DMManifestoEletronico.ACBrMDFe.Manifestos.Add.MDFe do
    begin
      // Dados de Identificação do MDF-e
      Ide.cMDF    := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
      Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUf);
      // TpcnTipoAmbiente = (taProducao, taHomologacao);
      Ide.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));
      // TMDFeTpEmitente = ( teTransportadora, teTranspCargaPropria );
      Ide.tpEmit  := StrToTpEmitente(ok, IntToStr(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger));
      Ide.modelo  := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsString;
      Ide.serie   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger;
      Ide.nMDF    := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_NUMERO.AsInteger;

      // TMDFeModal = ( moRodoviario, moAereo, moAquaviario, moFerroviario );
      Ide.modal   := StrToModal(ok, DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODALIDADE.AsString);
      Ide.dhEmi   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_DT_EMISSAO.AsDateTime;
      // Garantir que a Nota vai receber a Forma de emissão configurada na empresa
      // Gravar o caminho do XML
      if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
       DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe;
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;

      // TpcnTipoEmissao = (teNormal, teContingencia, teSCAN, teDPEC, teFSDA);
      Ide.tpEmis  := StrToTpEmis(ok, InttoStr(TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe));
      // TpcnProcessoEmissao = (peAplicativoContribuinte, peAvulsaFisco, peAvulsaContribuinte, peContribuinteAplicativoFisco);
      Ide.procEmi := peAplicativoContribuinte;
      Ide.verProc := '1.0';
      Ide.UFIni   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_INICIO.AsString;
      Ide.UFFim   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString;

      // Dados do Emitente
      Emit.CNPJCPF  := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj);
      Emit.IE    := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpIe);
      Emit.xNome := TGlobal.GetInstance.EmpRazao_social;
      Emit.xFant := TGlobal.GetInstance.EmpFantasia;

      Emit.EnderEmit.xLgr    := TGlobal.GetInstance.EmpEndereco;
      Emit.EnderEmit.nro     := TGlobal.GetInstance.EmpNumero;
      Emit.EnderEmit.xCpl    := TGlobal.GetInstance.EmpComplemento;
      Emit.EnderEmit.xBairro := TGlobal.GetInstance.EmpBairro;
      Emit.EnderEmit.cMun    := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);
      Emit.EnderEmit.xMun    := TGlobal.GetInstance.CidNome;
      Emit.EnderEmit.CEP     := StrToInt(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCep));
      Emit.EnderEmit.UF      := TGlobal.GetInstance.EstSigla;
      Emit.EnderEmit.fone    := TGlobal.GetInstance.EmpTelefone;
      //Emit.enderEmit.email   := 'endereco@provedor.com.br';

      rodo.infANTT.RNTRC := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_RNTRC.AsString;

      if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIOT.AsString <> EmptyStr) then
      begin
        with rodo.infANTT.infCIOT.Add do
        begin
          CIOT := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIOT.AsString;
          //Adriano ****************************************************
          CNPJCPF := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj);
          //************************************************************
        end;
      end;

      DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.FetchAll;
      DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.First;
      while not(DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Eof) do
      begin
        with rodo.infANTT.infContratante.Add do
        begin
          CNPJCPF := TGlobal.GetInstance.RemoveMascara(DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTESMAC_CPF_CNPJ.AsString);
        end;
        DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Next;
      end;

      // Veiculo - Dados Veiculo
      if (StrToModal(ok, IntToStr(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODALIDADE.AsInteger)) = moRodoviario) then
      begin
        rodo.veicTracao.cInt    := '001';
        rodo.veicTracao.placa   := TGlobal.GetInstance.RemoveMascara(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PLACA.AsString);
        rodo.veicTracao.RENAVAM := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_RENAVAM.AsString;
        rodo.veicTracao.tara    := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TARA.AsInteger;
        rodo.veicTracao.capKG   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CAPACIDADE_KG.AsInteger;
        rodo.veicTracao.capM3   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CAPACIDADE_M3.AsInteger;
        // TpcteTipoRodado = (trNaoAplicavel, trTruck, trToco, trCavaloMecanico, trVAN, trUtilitario, trOutros);
        rodo.veicTracao.tpRod := StrToTpRodado(ok, FormatFloat('00', DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_VEICULO.AsInteger));
        // TpcteTipoCarroceria = (tcNaoAplicavel, tcAberta, tcFechada, tcGraneleira, tcPortaContainer, tcSider);
        rodo.veicTracao.tpCar := StrToTpCarroceria(ok, FormatFloat('00', DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_CARROCERIA.AsInteger));
        rodo.veicTracao.UF := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PLACA_UF.AsString;

        DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.FetchAll;
        DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.First;
        while not(DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.Eof) do
        begin
          with rodo.veicTracao.condutor.Add do
          begin
            xNome := DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADORMET_NOME_TRANSP.AsString;
            CPF   := DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADORMET_CPF.AsString;
          end;
          DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.Next;
        end;
      end;

      with Ide.infMunCarrega.Add do
      begin
        DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.FetchAll;
        DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.First;
        while not(DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Eof) do
        begin
          cMunCarrega := StrToInt(DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_COD_MUNICIPIO.AsString);
          xMunCarrega := DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_CIDADE_NOME.AsString;
          DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Next;
        end;
      end;

      DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.FetchAll;
      DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.First;
      while not(DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Eof) do
      begin
        with infDoc.infMunDescarga.Add do
        begin
          cMunDescarga := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_COD_MUNICIPIO.AsInteger;
          xMunDescarga := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_CIDADE_NOME.AsString;
          vAberturaDoc.pInteger01 := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_MANIFESTO.AsInteger;
          vAberturaDoc.pInteger02 := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_SEQUENCIA.AsInteger;
          UClassManifestoEletronico.AbrirListaDescargaDoc(vAberturaDoc);
          try
            DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.FetchAll;
            DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.First;
            while not(DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.Eof) do
            begin
              // Se for NFe
              if (DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOCMED_TIPO_DOC.AsString = 'NFE') then
              begin
                with (infNFe.Add) do
                begin
                  chNFe := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOCMED_CHAVE_ACESSO.AsString;
                end;
              end
              else
              // Se for CTe
              if (DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOCMED_TIPO_DOC.AsString = 'CTE') then
              begin
                with (infCTe.Add) do
                begin
                  chCTe := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOCMED_CHAVE_ACESSO.AsString;
                end;
              end;
              DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.Next;
            end;
          finally
            DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.Close;
          end;
        end;
        DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Next;
      end;

      DMManifestoEletronico.fdqryLISTA_PERCURSO.FetchAll;
      if (DMManifestoEletronico.fdqryLISTA_PERCURSO.RecordCount > 0) then
      begin
        DMManifestoEletronico.fdqryLISTA_PERCURSO.First;
        while not(DMManifestoEletronico.fdqryLISTA_PERCURSO.Eof) do
        begin
          with Ide.infPercurso.Add do
          begin
            UFPer := DMManifestoEletronico.fdqryLISTA_PERCURSOMEP_UF.AsString;
          end;
          DMManifestoEletronico.fdqryLISTA_PERCURSO.Next;
        end;
      end;

      //Adriano ****************************************************
      if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.AsInteger > 0) then
      begin
        with seg.Add do
        begin
          case DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_RESP.AsInteger of
            1: respSeg:= rsEmitente;
            2: respSeg:= rsTomadorServico;
          end;

          xSeg    := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_NOME.AsString;
          nApol   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_APOLICE.AsString;
          CNPJ    := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_CNPJ.AsString;
          CNPJCPF := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_RESP_CNPJ_CPF.AsString;

          DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.FetchAll;
          DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.First;
          while not(DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Eof) do
          begin
            with aver.Add do
            begin
              nAver := DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERBMAV_AVERBACAO.AsString;
            end;
            DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Next;
          end;
        end;
      end;
      //************************************************************
      // NT 2020
      // Produto predominante
      // 01-Granel sólido; 02-Granel líquido; 03-Frigorificada; 04-Conteinerizada; 05-Carga Geral; 06-Neogranel;
      // 07-Perigosa (granel sólido); 08-Perigosa (granel líquido); 09-Perigosa (carga frigorificada); 10-Perigosa (conteinerizada); 11-Perigosa (carga geral).
      prodPred.tpCarga := StrToTCarga(ok, FormatFloat('00', DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_CARGA.AsInteger));
      prodPred.xProd := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROD_PREDOMINANTE.AsString;
      prodPred.cEAN := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROD_EAN.AsString;
      prodPred.NCM := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROD_NCM.AsString;
      // ..................................................................
      // Carga Lotação
      prodPred.infLocalCarrega.CEP :=  StrToIntDef(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CEP_CARREGA.AsString, 0);
      prodPred.infLocalCarrega.latitude := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_LATITUDE_CARREGA.AsFloat;
      prodPred.infLocalCarrega.longitude := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_LONG_CARREGA.AsFloat;

      prodPred.infLocalDescarrega.CEP := StrToIntDef(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CEP_DESCARREGA.AsString, 0);
      prodPred.infLocalDescarrega.latitude := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_LATITUDE_DESCARREGA.AsFloat;
      prodPred.infLocalDescarrega.longitude := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_LONG_DESCARREGA.AsFloat;
      //...................................................................

      tot.qCTe := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_CTE.AsInteger;
      tot.qNFe := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_NFE.AsInteger;
      tot.vCarga := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VALOR_CARGA.AsCurrency;
      // UnidMed = (uM3,uKG, uTON, uUNIDADE, uLITROS);
      tot.cUnid  :=  uKG;
      tot.qCarga := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PESO_BRUTO.AsCurrency;
      //       with lacres.Add do
      //       begin
      //         nLacre := '123';
      //       end;
      if (TGlobal.GetInstance.EmpCrt = 1) then
        infAdic.infCpl     := 'Empresa optante pelo Simples Nacional.' + sLineBreak + DMManifestoEletronico.fdqryTB_MANIFESTOMAN_OBSERVACAO.AsString
      else
        infAdic.infCpl     := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_OBSERVACAO.AsString;

      infAdic.infAdFisco := '';
    end;
    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Preencher Dados do Manifesto Eletrônico: '+E.Message);
    end;
  end;
end;

procedure GerarManifesto();
var
  pArq: string;
begin
  DMManifestoEletronico.ACBrMDFe.Manifestos.GerarMDFe;
  // Salvar o XML no caminho especificado
  DMManifestoEletronico.ACBrMDFe.Manifestos.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOGMDFe);
  // Gravar o caminho do XML
  if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
  // Salvar apenas Arquivo sem caminho
  pArq := DMManifestoEletronico.ACBrMDFe.Manifestos.Items[0].NomeArq;
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_XML.AsString := DMManifestoEletronico.ACBrMDFe.Manifestos.Items[0].XML;
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString := TGlobal.GetInstance.RemovePalavra(pArq, TGlobal.GetInstance.EmpnCaminhoLOGMDFe);
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO.AsString := TGlobal.GetInstance.RemovePalavra(UpperCase(DMManifestoEletronico.ACBrMDFe.Manifestos.Items[0].MDFe.infMDFe.ID), 'MDFE');
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
  // Atualizar Status MDFe
  UClassManifestoEletronico.AtualizarStatusManifesto('G');
  // Comitar para subir alteração para o bd
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
end;

procedure ValidarManifesto();
begin
  DMManifestoEletronico.ACBrMDFe.Manifestos.Validar;
  // Atualizar Status MDF-e
  UClassManifestoEletronico.AtualizarStatusManifesto('V');
  // Comitar para subir alteração para o bd
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
end;

procedure AssinarManifesto();
begin
  DMManifestoEletronico.ACBrMDFe.Manifestos.Assinar;
  // Atualizar Status MDFe
  UClassManifestoEletronico.AtualizarStatusManifesto('A');
  // Comitar para subir alteração para o bd
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
end;

procedure TransmitirManifesto();
var
  vChaveMDFe, vRecibo, vProcolo, vCaminhoXML, vMsgRetorno : String;
  vCodigoRetorno: Integer;
  vDataHora: TDateTime;
begin
 if (not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.IsNull)) then
  begin
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
    DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromString(DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_XML.AsString);
    try
      try
        DMManifestoEletronico.ACBrMDFe.Enviar(DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MANIFESTO.AsString, false, true);
        // Grava Chave NFe
        vCodigoRetorno := DMManifestoEletronico.ACBrMDFe.WebServices.Enviar.cStat;
        vMsgRetorno    := DMManifestoEletronico.ACBrMDFe.WebServices.Enviar.xMotivo;
        vChaveMDFe     := DMManifestoEletronico.ACBrMDFe.Manifestos[0].MDFe.procMDFe.chDFe;
        vProcolo       := DMManifestoEletronico.ACBrMDFe.Manifestos[0].MDFe.procMDFe.nProt;
        vRecibo        := DMManifestoEletronico.ACBrMDFe.WebServices.Enviar.Recibo;
        vCaminhoXML    := DMManifestoEletronico.ACBrMDFe.Manifestos[0].NomeArq;
        vDataHora      := DMManifestoEletronico.ACBrMDFe.WebServices.Enviar.dhRecbto;

        if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO.AsInteger      := vCodigoRetorno;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO.AsString       := vMsgRetorno;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO.AsString      := vChaveMDFe;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_AUT.AsString     := vProcolo;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_RECIBO.AsString            := vRecibo;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString   := (FormatDateTime('yyyymm',getNow) + '\' + ExtractFileName(vCaminhoXML));
        //DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString := DMManifestoEletronico.ACBrMDFe.Manifestos[0].XML;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_TRANS.AsDateTime := vDataHora;

        // Salvar XML
        if not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoMDFe + FormatDateTime('yyyymm',getNow))) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoMDFe + FormatDateTime('yyyymm',getNow));

        DMManifestoEletronico.ACBrMDFe.Manifestos.GravarXML(TGlobal.GetInstance.EmpnCaminhoMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString);
        // Atualizar Status MDFe
        UClassManifestoEletronico.AtualizarStatusManifesto('T');
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString := vChaveMDFe + '.PDF';
         // Salvar PDF
        DMManifestoEletronico.ACBrMDFe.Manifestos.ImprimirPDF;
      except
        on E: Exception do
        begin
          // Gravar Codigo erro
          if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
            DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO.AsInteger := DMManifestoEletronico.ACBrMDFe.WebServices.Enviar.cStat;
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO.AsString  := DMManifestoEletronico.ACBrMDFe.WebServices.Enviar.xMotivo;
           raise Exception.Create(E.Message);
        end;
      end;
    finally // em caso de erro garante que grave no banco os dados que já foram obtidos
      if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
      if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
        DMManifestoEletronico.fdqryTB_MANIFESTO.Post;
      if (DMManifestoEletronico.fdtrnsManifesto.Active) then
        DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
      DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
    end;
  end;
end;

procedure SalvarArquivosContigencia();
begin
  try
    if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
    // Atualizar Status MDFe
    UclassManifestoEletronico.AtualizarStatusManifesto('P');
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString := Copy(DMManifestoEletronico.ACBrMDFe.Manifestos.Items[0].MDFe.infMDFe.ID, 4, 44) + '.PDF';
    // Salvar PDF
    DMManifestoEletronico.ACBrMDFe.Manifestos.ImprimirPDF;
  finally // em caso de erro garante que grave no banco os dados que já foram obtidos
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  end;
end;

procedure ImprimeDanfeManifesto(pCaminhoXML: string);
var
  vArquivoXml: string;
begin
  if (DMManifestoEletronico.fdqryTB_MANIFESTO.Active) then
    DMManifestoEletronico.ACBrMDFeDAMDFEFast.Cancelada := (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'C');
  DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(Trim(pCaminhoXML));
  DMManifestoEletronico.ACBrMDFe.Manifestos.Imprimir;
end;

procedure EncerrarManifesto();
var
  ObjCidade: TCidade;
begin
  DMManifestoEletronico.ACBrMDFeDAMDFEFast.MostraPreview := True;
  DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Clear;
  // Carregar XML Manifesto
//  DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(Trim(TGlobal.GetInstance.EmpnCaminhoMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString));
  ObjCidade := UClassCidade.RetornarDadosCidade(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO.AsInteger, '');
  try
    with DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.New do
     begin
       infEvento.chMDFe := DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO.AsString;
       infEvento.CNPJCPF  := TGlobal.GetInstance.EmpCnpj;
       infEvento.dhEvento := getNow;
       infEvento.tpEvento   := teEncerramento;
       infEvento.nSeqEvento := 1;
       infEvento.detEvento.nProt := DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_AUT.AsString;
       infEvento.detEvento.dtEnc := getDate;
       infEvento.detEvento.cUF   := UClassManifestoEletronico.PegaCodigoUF(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString);
       infEvento.detEvento.cMun  := StrToInt(ObjCidade.CidCodMunicipio);
     end;
    if (DMManifestoEletronico.ACBrMDFe.EnviarEvento(1)) then
    begin
      with DMManifestoEletronico.ACBrMDFe.WebServices.EnvEvento do
      begin
        if not(EventoRetorno.retEvento.Items[0].RetInfEvento.cStat in [135, 136]) then
        begin
          raise EDatabaseError.CreateFmt(
            'Ocorreu o seguinte erro ao enviar o Encerramento do MDF-e:'  + sLineBreak +
            'Código:%d' + sLineBreak +
            'Motivo: %s', [
              EventoRetorno.retEvento.Items[0].RetInfEvento.cStat,
              EventoRetorno.retEvento.Items[0].RetInfEvento.xMotivo
          ]);
        end;

        // Salvar XML
        if not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoMDFe + FormatDateTime('yyyymm',getNow) + '\Evento\Encerramento\' + '110112')) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoMDFe + FormatDateTime('yyyymm',getNow) + '\Evento\Encerramento\' + '110112');

        if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;

       // Salvar Retornos
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC.AsString := FormatDateTime('yyyymm',getNow) + '\Evento\Encerramento\' + '110112'
                                                                                   + EventoRetorno.retEvento.Items[0].RetInfEvento.chMDFe + '01' + '-procEventoMDFe.XML';

        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_ENC.AsDateTime := EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_ENC.AsString   := EventoRetorno.retEvento.Items[0].RetInfEvento.nProt;

        // Gravar retornos
        if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
        // Atualizar Status MDF-e
        UClassManifestoEletronico.AtualizarStatusManifesto('E');
        // Comitar para subir alteração para o bd
        if (DMManifestoEletronico.fdtrnsManifesto.Active) then
          DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
        // Salvar PDF
        DMManifestoEletronico.ACBrMDFe.ImprimirEventoPDF;
      end;
    end;
  finally
    FreeAndNil(ObjCidade);
  end;
end;

procedure ImprimiEvento(pCaminhoXMLMDFe, pCaminhoXMLEvento: string);
begin
  DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(Trim(pCaminhoXMLMDFe));
  DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Clear;
  DMManifestoEletronico.ACBrMDFe.EventoMDFe.LerXML(pCaminhoXMLEvento);
  DMManifestoEletronico.ACBrMDFe.ImprimirEvento;
end;

procedure ConsultarSituacaoXMLSefaz(pCaminhoXML: String);
begin
  if (pCaminhoXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');

  DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(Trim(pCaminhoXML));
  DMManifestoEletronico.ACBrMDFe.Consultar;
end;

procedure AtualizarDadosMDFe(pCaminhoXML: String);
var
  vNotoStatus: string;
begin
  // Consultar Situação na SEFAZ MDF-e
  UClassManifestoEletronico.ConsultarSituacaoXMLSefaz(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
  try
    // Gravar Dados Consulta
    if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO.AsInteger := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.cStat;
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.XMotivo;

    // Atualizar Status MDF-e
    if (DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.cStat = 100) then
    begin
      vNotoStatus := 'T';
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_AUT.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.Protocolo;
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_TRANS.AsDateTime := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.DhRecbto;
      // Salvar PDF
      DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave +
                                                                             '-mdfe.PDF';
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.DhRecbto) +
                                                                                 '\'+
                                                                                 DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave + '.XML';

    end
    else
    if (DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.cStat = 101) then
    begin
      vNotoStatus := 'C';
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_CANC.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.Protocolo;
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_CANC.AsDateTime := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.DhRecbto;
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm', DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.DhRecbto)+'\'
                                                                              + DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave + 'procEventoMDFe.XML';
    end;
    UClassManifestoEletronico.AtualizarStatusManifesto(vNotoStatus);
    // Salvar PDF
    DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave + '-mdfe.PDF';
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.DhRecbto)+'\'+ DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave + '.XML';
    DMManifestoEletronico.ACBrMDFe.Manifestos.ImprimirPDF;

  finally
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
    if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO.Post;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  end;
end;

procedure CancelarMDFe(pCaminhoXML, pMotivo: String);
begin
  if (pCaminhoXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');

  DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(Trim(pCaminhoXML));
  DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Clear;
  DMManifestoEletronico.ACBrMDFe.EventoMDFe.idLote := 1;
  with DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.New do
  begin
    infEvento.dhEvento := getNow;
    infEvento.tpEvento := teCancelamento;
    infEvento.detEvento.xJust := pMotivo;
  end;
  try
    try
      if (DMManifestoEletronico.ACBrMDFe.EnviarEvento(1)) then
      begin
        // Consulta situação e grava os dados de retorno
        UClassManifestoEletronico.ConsultarSituacaoXMLSefaz(pCaminhoXML);
        if (DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.cStat <> 101) then
          raise Exception.Create('MDF-e não foi Cancelada: ' + LineBreak + DMManifestoEletronico.ACBrMDFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XMotivo);
        // Gravar Dados Cancelamento
        if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
            DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_USUARIO_CANCEL.AsInteger := TGlobal.GetInstance.UsuId;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_CANC.AsDateTime  := DMManifestoEletronico.ACBrMDFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_CANC.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm',getNow)+ '\Evento\Cancelamento\' + '110111'
                                                                                    +DMManifestoEletronico.ACBrMDFe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.chMDFe + '01' + '-procEventoMDFe.XML';
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MOTIVO_CANCELAMENTO.AsString := pMotivo;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO.AsInteger := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.cStat;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.XMotivo;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
        // Atualiza Status
        UClassManifestoEletronico.AtualizarStatusManifesto('C');
        // Salvar PDF
          DMManifestoEletronico.ACBrMDFe.ImprimirEventoPDF;
      end;
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Post;
    if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO.Post;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  end;
end;

//procedure EnviarEmailNFe(pCaminho: String);
//var
// CC: TStringList;
// vAnexos: TStringList;
// vMensagem: TStringList;

// vAssunto: string;
// vDestinatario: string;
// objCliente: TCliente;
// objFornecedor: TFornecedor;
// ACBrMail1: TACBrMail;
//begin
//  DMManifestoEletronico.ACBrMDFe.NotasFiscais.Clear;
//  DMManifestoEletronico.ACBrMDFe.NotasFiscais.LoadFromFile(pCaminho);
//  CC := TstringList.Create;
//  vAnexos := TstringList.Create;
//  vMensagem := TstringList.Create;
//  objCliente := nil;
//  objFornecedor := nil;
//  try
//    try
//      // Se NatOp da NFe for destinada à cliente
//      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMManifestoEletronico.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
//      begin
//        objCliente := UClassCliente.RetornarDadosCliente(DMManifestoEletronico.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
//        if (objCliente.CliEmail = EmptyStr) then
//          raise Exception.Create('Cliente não possui email para envio da Nota Fiscal');
//        vDestinatario := objCliente.CliEmail;
//      end
//      else
//      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMManifestoEletronico.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
//      begin
//        objFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMManifestoEletronico.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
//        if (objFornecedor.ForEmail = EmptyStr) then
//          raise Exception.Create('Fornecedor não possui email para envio da Nota Fiscal');
//        vDestinatario := objFornecedor.ForEmail;
//      end;
//
//     // CC.Add(vDestinatario);    //especifique um email válido
//     // vAnexos.Add(TGlobal.GetInstance.EmpnCaminhoPDF + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString);
//      vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
//      vMensagem.Add('Série: ' + DMManifestoEletronico.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
//      vMensagem.Add('Número: ' + DMManifestoEletronico.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);
//
//      DMManifestoEletronico.ACBrMail.Host := 'smtp.gmail.com';
//      DMManifestoEletronico.ACBrMail.Port := '465';
//      DMManifestoEletronico.ACBrMail.Username := 'controlenfeparmasoft@gmail.com';
//      DMManifestoEletronico.ACBrMail.Password := 'PARMA123';
//      DMManifestoEletronico.ACBrMail.From := 'controlenfeparmasoft@gmail.com';
//      DMManifestoEletronico.ACBrMail.SetSSL := True; // SSL - ConexÃ£o Segura
//      DMManifestoEletronico.ACBrMail.SetTLS := True; // Auto TLS
//      DMManifestoEletronico.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
//      DMManifestoEletronico.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
//      DMManifestoEletronico.ACBrMail.FromName := 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
//
//      DMManifestoEletronico.ACBrMDFe.NotasFiscais.Items[0].EnviarEmail(vDestinatario
//                                               , 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
//                                               , vMensagem
//                                               , True //Enviar PDF junto
//                                               , CC //Lista com emails que serão enviado cópias - TStrings
//                                               , nil ); // Auto TLS
//      // Atualizar Status NF
//      UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal('E');
//    except
//      on E: Exception do
//      begin
//        raise Exception.Create(E.Message);
//      end;
//    end;
//  finally
//    CC.Free;
//    vMensagem.Free;
//    vAnexos.Free;
//    if (objCliente <> nil) then
//      FreeAndNil(objCliente);
//    if (objFornecedor <> nil) then
//      FreeAndNil(objFornecedor);
//  end;
//end;

function PegaCodigoUF(pUF: string): Integer;
begin
  case AnsiIndexStr(UpperCase(pUF), ['AC', 'AL', 'AM', 'AP', 'BA', 'CE', 'DF', 'ES', 'GO', 'MA', 'MG', 'MS', 'MT', 'PA', 'PB', 'PE', 'PI', 'PR', 'RJ', 'RN', 'RO', 'RR', 'RS', 'SC', 'SE', 'SP', 'TO']) of
     0: Result := 12; //  Acre
     1: Result := 27; //  Alagoas
     2: Result := 13; //  Amazonas
     3: Result := 16; //  Amapá
     4: Result := 29; //	Bahia
     5: Result := 23; //	Ceará
     6: Result := 53; //	Distrito Federal
     7: Result := 32; //	Espírito Santo
     8: Result := 52; //	Goiás
     9: Result := 21; //	Maranhão
    10: Result := 31; //	Minas Gerais
    11: Result := 50; //	Mato Grosso do Sul
    12: Result := 51; //	Mato Grosso
    13: Result := 15; //	Pará
    14: Result := 25; //	Paraíba
    15: Result := 26; //	Pernambuco
    16: Result := 22; //	Piauí
    17: Result := 41; //	Paraná
    18: Result := 33; //	Rio de Janeiro
    19: Result := 24; //	Rio Grande do Norte
    20: Result := 11; //  Rondônia
    21: Result := 14; //	Roraima
    22: Result := 43; //	Rio Grande do Sul
    23: Result := 42; //	Santa Catarina
    24: Result := 28; //	Sergipe
    25: Result := 35; //	São Paulo
    26: Result := 17; //  Tocantis
  end;
end;

// Reordenar Cidades Carregamento
procedure ReordenarCidadesCarregamento(pManifesto, pSequencia, pOrdemAnt, pOrdemNova: integer);
var
  vSql: string;
  Query: TFDQuery;
  function VerificarExistenciaOrdemNova(): Boolean;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select count(tb_manifesto_elet_carregamento.mec_sequencia) as Qtde from tb_manifesto_elet_carregamento ');
      Query.SQL.Add(' where (tb_manifesto_elet_carregamento.mec_empresa = :empresa) and                ');
      Query.SQL.Add('       (tb_manifesto_elet_carregamento.mec_manifesto   = :manifesto ) and                 ');
      Query.SQL.Add('       (tb_manifesto_elet_carregamento.mec_sequencia  <> :sequencia) and                    ');
      Query.SQL.Add('       (tb_manifesto_elet_carregamento.mec_ordem  = :OrdemNova)             ');

      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('manifesto').AsInteger := pManifesto;
      Query.ParamByName('sequencia').AsInteger := pSequencia;
      Query.ParamByName('OrdemNova').AsInteger := pOrdemNova;
      Query.Open;
      if (Query.FieldByName('Qtde').AsInteger > 0) then
        Result := True
      else
        Result := False;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  if (pOrdemNova > 0) and not(VerificarExistenciaOrdemNova()) then
    Exit;

  vSql := '';
  // Se pedido não existia na carga todos os pedidos maiores ou igual a sua ordem de entrega recebe + 1
  if (pOrdemAnt = 0) and (pOrdemNova > 0) then
  begin
    vSql := 'update tb_manifesto_elet_carregamento set ' +
            '   tb_manifesto_elet_carregamento.mec_ordem = (tb_manifesto_elet_carregamento.mec_ordem + 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_sequencia  <> :sequencia)                           ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_manifesto   = :manifesto )                          ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_ordem >= :OrdemNova)                                ' ;
  end
  else
  // Se pedido existia na carga e foi removido todos maiores ou igual a sua ordem de entrega recebe - 1
  if (pOrdemAnt > 0) and (pOrdemNova = 0) then
  begin
    vSql := 'update tb_manifesto_elet_carregamento set ' +
            '   tb_manifesto_elet_carregamento.mec_ordem = (tb_manifesto_elet_carregamento.mec_ordem - 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_sequencia  <> :sequencia)                                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_manifesto   = :manifesto)                                  ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_ordem >= :OrdemAnt)                          ' ;
  end
  else
  // Ordem Anterior menor que nova ordem todos os pedidos maiores ou iguais a Nova Ordem de entrega recebe + 1
  if (pOrdemAnt > pOrdemNova) then
  begin
    vSql := 'update tb_manifesto_elet_carregamento set ' +
            '   tb_manifesto_elet_carregamento.mec_ordem = (tb_manifesto_elet_carregamento.mec_ordem + 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_empresa = :empresa)                  ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_sequencia  <> :sequencia)            ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_manifesto   = :manifesto )           ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_ordem >= :OrdemNova)                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_ordem < :OrdemAnt)                           ' ;
  end
  else
  // Ordem Anterior maior que nova ordem todos os pedidos maiores ou iguais a Nova Ordem de entrega recebe + 1
  if (pOrdemNova > pOrdemAnt) then
  begin
    vSql := 'update tb_manifesto_elet_carregamento set ' +
            '   tb_manifesto_elet_carregamento.mec_ordem = (tb_manifesto_elet_carregamento.mec_ordem - 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_empresa = :empresa)                  ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_sequencia <> :sequencia)             ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_manifesto = :manifesto )             ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_ordem <= :OrdemNova)                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_carregamento.mec_ordem > :OrdemAnt)                   ' ;
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Text := vSql;

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('manifesto').AsInteger := pManifesto;
    Query.ParamByName('sequencia').AsInteger := pSequencia;

    if (pOrdemAnt > 0) and (pOrdemNova = 0) then
      Query.ParamByName('OrdemAnt').AsInteger := pOrdemAnt
    else
    if (pOrdemAnt = 0) and (pOrdemNova > 0) then
      Query.ParamByName('OrdemNova').AsInteger := pOrdemNova
    else
    begin
      Query.ParamByName('OrdemAnt').AsInteger := pOrdemAnt;
      Query.ParamByName('OrdemNova').AsInteger := pOrdemNova
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Reordenar Cidades Descarregamento
procedure ReordenarCidadesDescarregamento(pManifesto, pSequencia, pOrdemAnt, pOrdemNova: integer);
var
  vSql: string;
  Query: TFDQuery;
  function VerificarExistenciaOrdemNova(): Boolean;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select count(tb_manifesto_elet_descarga.med_sequencia) as Qtde from tb_manifesto_elet_descarga ');
      Query.SQL.Add(' where (tb_manifesto_elet_descarga.med_empresa = :empresa) and                ');
      Query.SQL.Add('       (tb_manifesto_elet_descarga.med_manifesto   = :manifesto ) and                 ');
      Query.SQL.Add('       (tb_manifesto_elet_descarga.med_sequencia  <> :sequencia) and                    ');
      Query.SQL.Add('       (tb_manifesto_elet_descarga.med_ordem  = :OrdemNova)             ');

      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('manifesto').AsInteger := pManifesto;
      Query.ParamByName('sequencia').AsInteger := pSequencia;
      Query.ParamByName('OrdemNova').AsInteger := pOrdemNova;
      Query.Open;
      if (Query.FieldByName('Qtde').AsInteger > 0) then
        Result := True
      else
        Result := False;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  if (pOrdemNova > 0) and not(VerificarExistenciaOrdemNova()) then
    Exit;

  vSql := '';
  // Se pedido não existia na carga todos os pedidos maiores ou igual a sua ordem de entrega recebe + 1
  if (pOrdemAnt = 0) and (pOrdemNova > 0) then
  begin
    vSql := 'update tb_manifesto_elet_descarga set ' +
            '   tb_manifesto_elet_descarga.med_ordem = (tb_manifesto_elet_descarga.med_ordem + 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_sequencia  <> :sequencia)                           ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_manifesto   = :manifesto )                          ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_ordem >= :OrdemNova)                                ' ;
  end
  else
  // Se pedido existia na carga e foi removido todos maiores ou igual a sua ordem de entrega recebe - 1
  if (pOrdemAnt > 0) and (pOrdemNova = 0) then
  begin
    vSql := 'update tb_manifesto_elet_descarga set ' +
            '   tb_manifesto_elet_descarga.med_ordem = (tb_manifesto_elet_descarga.med_ordem - 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_sequencia  <> :sequencia)                                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_manifesto   = :manifesto)                                  ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_ordem >= :OrdemAnt)                          ' ;
  end
  else
  // Ordem Anterior menor que nova ordem todos os pedidos maiores ou iguais a Nova Ordem de entrega recebe + 1
  if (pOrdemAnt > pOrdemNova) then
  begin
    vSql := 'update tb_manifesto_elet_descarga set ' +
            '   tb_manifesto_elet_descarga.med_ordem = (tb_manifesto_elet_descarga.med_ordem + 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_empresa = :empresa)                  ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_sequencia  <> :sequencia)            ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_manifesto   = :manifesto )           ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_ordem >= :OrdemNova)                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_ordem < :OrdemAnt)                           ' ;
  end
  else
  // Ordem Anterior maior que nova ordem todos os pedidos maiores ou iguais a Nova Ordem de entrega recebe + 1
  if (pOrdemNova > pOrdemAnt) then
  begin
    vSql := 'update tb_manifesto_elet_descarga set ' +
            '   tb_manifesto_elet_descarga.med_ordem = (tb_manifesto_elet_descarga.med_ordem - 1) ' +
            'where                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_empresa = :empresa)                  ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_sequencia <> :sequencia)             ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_manifesto = :manifesto )             ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_ordem <= :OrdemNova)                 ' +
            '  and                                                                       ' +
            '   (tb_manifesto_elet_descarga.med_ordem > :OrdemAnt)                   ' ;
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Text := vSql;

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('manifesto').AsInteger := pManifesto;
    Query.ParamByName('sequencia').AsInteger := pSequencia;

    if (pOrdemAnt > 0) and (pOrdemNova = 0) then
      Query.ParamByName('OrdemAnt').AsInteger := pOrdemAnt
    else
    if (pOrdemAnt = 0) and (pOrdemNova > 0) then
      Query.ParamByName('OrdemNova').AsInteger := pOrdemNova
    else
    begin
      Query.ParamByName('OrdemAnt').AsInteger := pOrdemAnt;
      Query.ParamByName('OrdemNova').AsInteger := pOrdemNova
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Importar Documentos
procedure AlterarSelecaoNotasFiscais(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Active) then
    Exit;
  registro := DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.GetBookmark;
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.DisableControls;
  try
    DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.First;
    while not(DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Eof) do
    begin
      if (DMManifestoEletronico.fdqrySEL_NOTA_FISCALNF_SELECIONADO.AsString <> pValor) then
      begin
        DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Edit;
        DMManifestoEletronico.fdqrySEL_NOTA_FISCALNF_SELECIONADO.AsString := pValor;
      end;
      DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Next;
    end;
  finally
    if (registro <> nil) and (DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.RecordCount > 0) then
    begin
      DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.GotoBookmark(registro);
      DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.FreeBookmark(registro);
    end;
    DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.EnableControls;
  end;
end;

procedure AbrirQuerySelNotas(pManifesto, pCarga, pNrNotaFiscal: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMManifestoEletronico.fdqrySEL_NOTA_FISCAL);
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Clear;
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add(SqlPadrao);
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGLobal.GetInstance.EmpId) + ')        ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('       (tb_nota_fiscal.nf_status in (''T'', ''E''))                                     ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('       (                                                                                ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('          (tb_natureza_operacao.nop_emitir_receber = ''E'')                             ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('       or                                                                               ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('          (tb_natureza_operacao.nop_emitir_receber is null )                            ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('       )                                                                                ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('       not(coalesce(tb_nota_fiscal_nfe.nfe_chave_acesso, '''') = '''')                  ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('     (tb_nota_fiscal_nfe.nfe_chave_acesso not in                                        ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('       (select                                                                          ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('             tb_manifesto_eletronico_doc.med_chave_acesso                               ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('         from tb_manifesto_eletronico_doc                                               ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('         where                                                                          ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('                                                                                        ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('               (tb_manifesto_eletronico_doc.med_empresa = tb_nota_fiscal.nf_empresa)    ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('            and                                                                         ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('               (tb_manifesto_eletronico_doc.med_manifesto = ' + pManifesto + ')         ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('        )                                                                               ');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add('     )                                                                                  ');
  if (pCarga <> EmptyStr) then
    DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_carga = ' + pCarga + '  )');
  if (pNrNotaFiscal <> EmptyStr) then
    DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + QuotedStr(pNrNotaFiscal) + '  )');

  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + '   )');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_carga desc, tb_nota_fiscal.nf_carga_ordem');
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Open();
end;

procedure FecharQuerySelNotas();
begin
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Close;
end;

procedure ImportarNotasFiscais();
var
  vAbertura: TParametro;
  vRegistro: TBookmark;
  vSeqDescarga: Integer;
  vAcaoDescarga: String;
  vCliente: TCliente;
begin
    if not(DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Active) then
    Exit;
  vRegistro := DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.GetBookmark;
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.DisableControls;
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Filtered := False;
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Filter := 'nf_selecionado = ''S''';
  DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Filtered := True;
  try
    DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.First;
    while not(DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Eof) do
    begin
      // Verifica se Existe a Cidade
      vSeqDescarga := UclassManifestoEletronico.VerificarExistenciaCidadeDescarga(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqrySEL_NOTA_FISCALDEST_CIDADE.AsInteger);
      vAbertura.pInteger01 := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
      vAbertura.pInteger02 := vSeqDescarga;
      // Não Existe AcaoDescarga é Inclui a Cidade Descarregamento se Existe Acao é de Alterar
      if not(vSeqDescarga  > 0) then
        vAcaoDescarga := 'I'
      else
        vAcaoDescarga := 'A';

      UClassManifestoEletronico.IniciarDescarga(vAcaoDescarga, vAbertura);
      try
        // Se for Incluir
        if (vAcaoDescarga = 'I') then
        begin
          vAbertura.pInteger02 := DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE.AsInteger := DMManifestoEletronico.fdqrySEL_NOTA_FISCALDEST_CIDADE.AsInteger;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_COD_MUNICIPIO.AsString := DMManifestoEletronico.fdqrySEL_NOTA_FISCALDEST_CID_COD_MUNICIPIO.AsString;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE_NOME.AsString := DMManifestoEletronico.fdqrySEL_NOTA_FISCALDEST_CID_NOME.AsString;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_UF.AsString := DMManifestoEletronico.fdqrySEL_NOTA_FISCALDEST_EST_SIGLA.AsString;
        end;

        // Verifica de Documento existe, se não existir inclui
        if not(UClassManifestoEletronico.VerificaSeExisteDocumento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqrySEL_NOTA_FISCALNFE_CHAVE_ACESSO.AsString)) then
        begin
          UClassManifestoEletronico.IncluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger,
                                                      DMManifestoEletronico.fdqrySEL_NOTA_FISCALNF_NUMERO.AsInteger, 'NFE',
                                                      DMManifestoEletronico.fdqrySEL_NOTA_FISCALNFE_CHAVE_ACESSO.AsString,
                                                      DMManifestoEletronico.fdqrySEL_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency,
                                                      DMManifestoEletronico.fdqrySEL_NOTA_FISCALNF_PESO_BRUTO.AsCurrency);
        end;
      finally
        UClassManifestoEletronico.FinalizarDescarga('CON', vAcaoDescarga);
      end;
      DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Next;
    end;
  finally
    DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.filtered := False;
    if (vRegistro <> nil) and (DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.RecordCount > 0) then
    begin
      DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.GotoBookmark(vRegistro);
      DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.FreeBookmark(vRegistro);
    end;
    DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.EnableControls;
  end;
end;


// Importar Documentos
procedure AlterarSelecaoCTes(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Active) then
    Exit;
  registro := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.GetBookmark;
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.DisableControls;
  try
    DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.First;
    while not(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Eof) do
    begin
      if (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_SELECIONADO.AsString <> pValor) then
      begin
        DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Edit;
        DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_SELECIONADO.AsString := pValor;
      end;
      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Next;
    end;
  finally
    if (registro <> nil) and (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.RecordCount > 0) then
    begin
      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.GotoBookmark(registro);
      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.FreeBookmark(registro);
    end;
    DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.EnableControls;
  end;
end;

procedure AbrirQuerySelCTe(pManifesto, pCarga, pNrNotaFiscal: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP);
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Clear;
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(SqlPadrao);
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' where (tb_conhecimento_transp.cte_empresa = ' + IntToStr(TGLobal.GetInstance.EmpId) + ')        ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('       (tb_conhecimento_transp.cte_status in (''T'', ''E''))                                     ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('       (                                                                                ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('          (tb_conhecimento_transp.cte_emitir_receber = ''E'')                             ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('       or                                                                               ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('          (tb_conhecimento_transp.cte_emitir_receber is null )                            ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('       )                                                                                ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('       not(coalesce(tb_conhecimento_transp_cte.cte_chave_acesso, '''') = '''')                  ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('    and                                                                                 ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('     (tb_conhecimento_transp_cte.cte_chave_acesso not in                                        ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('       (select                                                                          ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('             tb_manifesto_eletronico_doc.med_chave_acesso                               ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('         from tb_manifesto_eletronico_doc                                               ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('         where                                                                          ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                                                                                        ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('               (tb_manifesto_eletronico_doc.med_empresa = tb_conhecimento_transp.cte_empresa)    ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('            and                                                                         ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('               (tb_manifesto_eletronico_doc.med_manifesto = ' + pManifesto + ')         ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('        )                                                                               ');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('     )                                                                                  ');
  if (pCarga <> EmptyStr) then
    DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_carga = ' + pCarga + '  )');
  if (pNrNotaFiscal <> EmptyStr) then
    DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_numero = ' + QuotedStr(pNrNotaFiscal) + '  )');

  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + '   )');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' order by tb_conhecimento_transp.cte_carga desc, tb_conhecimento_transp.cte_carga_ordem');
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Open();
end;

procedure FecharQuerySelCTe();
begin
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Close;
end;

procedure ImportarCTes();
var
  vAbertura: TParametro;
  vRegistro: TBookmark;
  vSeqDescarga: Integer;
  vAcaoDescarga: String;
  vSeqCarregamento: Integer;
  vVeiculo: TVeiculo;
  vCliente: TCliente;
  vQtdeMaior, vQtdeCte: Currency;
begin
  vQtdeMaior := 0;
  vQtdeCte := 0;
  if not(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Active) then
    Exit;
  vRegistro := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.GetBookmark;
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.DisableControls;
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Filtered := False;
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Filter := 'cte_selecionado = ''S''';
  DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Filtered := True;
  try
    DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.First;
    while not(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Eof) do
    begin
      // Incluir Contratante do Serviço
      if (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger > 0) then
      begin
        vCliente := UClassCliente.RetornarDadosCliente(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger);
        try
          if (vCliente.CliCnpjCpf <> EmptyStr) and
             not(UclassManifestoEletronico.VerificaSeExisteContratante(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                                    TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf))) then
          begin
            UClassManifestoEletronico.IncluirManifestoContratantes(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                                   DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger,
                                                                   TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf));
          end;
        finally
          FreeAndNil(vCliente);
        end;
      end;

      // Incluir Veiculo se ainda não tiver sido informado
      if not(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger > 0) and (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_VEICULO.AsInteger > 0) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_VEICULO.AsInteger;
        vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger);
        try
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PLACA.AsString            := vVeiculo.VeiPlaca;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PLACA_UF.AsString         := vVeiculo.VeiPlacaUf;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_RENAVAM.AsString          := vVeiculo.VeiRenavam;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TARA.AsInteger            := vVeiculo.VeiTara;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CAPACIDADE_KG.AsCurrency  := vVeiculo.VeiPesoCarga;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CAPACIDADE_M3.AsCurrency  := vVeiculo.VeiMetragemCubica;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_VEICULO.AsInteger    := vVeiculo.VeiTipoVeiculo;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_CARROCERIA.AsInteger := vVeiculo.VeiTipoCarroceria;
          DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROPRIETARIO.AsString     := vVeiculo.VeiTipo;
        finally
          FreeAndNil(vVeiculo);
        end;
      end;

      if (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.RecordCount = 1) then
      begin
        if (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger > 0) then
        begin
          UClassCTE.AbrirQueryPessoa(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger);
          try
            if (StrToIntDef(DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsString, 0) > 0) then
              DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CEP_CARREGA.AsInteger := DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsInteger;
          finally
            DMCTe.fdqryTB_CTE_PESSOA.Close;
          end;
        end;
         //  Dados do Destinatario
        if (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger > 0) then
        begin
          UClassCTE.AbrirQueryPessoa(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger);
          try
            if (StrToIntDef(DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsString, 0) > 0) then
              DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CEP_DESCARREGA.AsInteger := DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsInteger;
          finally
            DMCTe.fdqryTB_CTE_PESSOA.Close;
          end;
        end;
      end;

      // Verificar qtde produto predominante
      vQtdeCte := UClassConhecimentoTransp.RetornarQtdeCTE(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_ID.AsInteger);
      if (vQtdeCTe > vQtdeMaior) then
      begin
        vQtdeMaior := vQtdeCTe;
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROD_PREDOMINANTE.AsString := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_PROD_PRED.AsString;
      end;


      // Verifica se Existe a Cidade
      vSeqCarregamento := UclassManifestoEletronico.VerificarExistenciaCidadeCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG.AsInteger);
      // Se não existir Cidade Carregamento Inclui
      if not(vSeqCarregamento  > 0) then
      begin
        // Incluir Cidade Carregamento
        UClassManifestoEletronico.IncluirCidadeCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                            UClassManifestoEletronico.PegaUltimaOrdemCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger),
                                                            DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG.AsInteger,
                                                            DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG.AsString,
                                                            DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG.AsString,
                                                            DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_ORIG.AsString);
      end;

      // Verifica se Existe a Cidade
      vSeqDescarga := UclassManifestoEletronico.VerificarExistenciaCidadeDescarga(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_DEST.AsInteger);
      vAbertura.pInteger01 := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
      vAbertura.pInteger02 := vSeqDescarga;
      // Não Existe AcaoDescarga é Inclui a Cidade Descarregamento se Existe Acao é de Alterar
      if not(vSeqDescarga  > 0) then
        vAcaoDescarga := 'I'
      else
        vAcaoDescarga := 'A';

      UClassManifestoEletronico.IniciarDescarga(vAcaoDescarga, vAbertura);
      try
        // Se for Incluir
        if (vAcaoDescarga = 'I') then
        begin
          vAbertura.pInteger02 := DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE.AsInteger := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_DEST.AsInteger;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_COD_MUNICIPIO.AsString := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST.AsString;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE_NOME.AsString := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST.AsString;
          DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_UF.AsString := DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_DEST.AsString;
        end;

        // Verifica de Documento existe, se não existir inclui
        if not(UClassManifestoEletronico.VerificaSeExisteDocumento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO.AsString)) then
        begin
          UClassManifestoEletronico.IncluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger,
                                                      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_NUMERO.AsInteger, 'CTE',
                                                      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO.AsString,
                                                      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsCurrency,
                                                      UClassConhecimentoTransp.RetornarPesoCte(DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSPCTE_ID.AsInteger, '01'));
        end;
      finally
        UClassManifestoEletronico.FinalizarDescarga('CON', vAcaoDescarga);
      end;
      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Next;
    end;
  finally
    DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.filtered := False;
    if (vRegistro <> nil) and (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.RecordCount > 0) then
    begin
      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.GotoBookmark(vRegistro);
      DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.FreeBookmark(vRegistro);
    end;
    DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.EnableControls;
  end;
end;

end.
