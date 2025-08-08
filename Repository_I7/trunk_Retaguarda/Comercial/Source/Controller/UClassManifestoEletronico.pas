unit UClassManifestoEletronico;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB,
     System.Classes, ACBrMDFe, ACBrMDFeDAMDFeClass, ACBrMail, ACBrBase, ACBrDFe,
     pcnConversao, ShellApi, pmdfeConversaoMDFe, pcnAuxiliar, StrUtils, blcksock;

  procedure AbrirQueryLista;
  procedure AbrirQueryAuxiliares(pNumero: Integer);
  procedure AbrirQueryListaPercurso(pNumero: integer);
  procedure AbrirQueryListaDocumentos(pNumero: integer);
  procedure AbrirQueryListaCidades(pUF: string);
  procedure FecharQueryLista();
  procedure FecharQueryListaCidades;
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryMDFe(pAbertura: TParametro);
  procedure AbrirQueryPercurso(pAbertura: TParametro);
  procedure AbrirQueryDocumentos(pAbertura: TParametro);
  function RetornaProximoNumeroManifesto(pModelo: string; pSerie: Integer): Integer;
  procedure ExcluirNumeroManifesto(pModelo: string; pAmbiente, pSerie : integer);
  procedure ExcluirPercursoManifesto(pNumero: integer);
  procedure ExcluirDocumentosManifesto(pNumero: integer);
  procedure CalcularValorManifesto(Acao: string);
  procedure FiltrarQueryListaManifesto(pStatus, pFormaEmissao, pNumero, pCondutor, pVeiculo: string; pDataInicial, pDataFinal: TDate);
  function RetornaQueryPesquisaTransportador(): TFDQuery;

  procedure IncluirPercurso(pUF: string);
  procedure IncluirDocumentos(pTipo, pChave: string; pValor, pPeso: Double; pCidade: Integer);
  procedure ExcluirPercurso(pNumero : integer; pUF: string);
  procedure ExcluirDocumentos(pNumero : integer; pChave: string);

  function VerificaSeExistePercurso(pNumero: Integer; pUF: string): Boolean;
  function VerificaSeExisteDocumento(pNumero: Integer; pChave: string): Boolean;
  function PegaUltimaOrdemDocumento(pNumero: Integer): Integer;
  function PegaCodigoUF(pUF: string): Integer;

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

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UDMManifestoEletronico, UDMEmpresa, UClassAuditoria, UClassCidade, UDMCidade,
  UDMTransportador, UClassTransportador, UClassVeiculo, UDMVeiculo;

procedure AbrirQueryLista;
begin
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Close;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.ParamByName('man_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.ParamByName('man_dt_emissao').AsDate := getDate;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Open();
end;

procedure AbrirQueryAuxiliares(pNumero: Integer);
begin
  // Abrir Query Lista Percurso
  UClassManifestoEletronico.AbrirQueryListaPercurso(pNumero);
  // Abrir Query lista Documentos
  UClassManifestoEletronico.AbrirQueryListaDocumentos(pNumero);
end;

procedure AbrirQueryListaPercurso(pNumero: integer);
begin
  DMManifestoEletronico.fdqryLISTA_PERCURSO.Close;
  DMManifestoEletronico.fdqryLISTA_PERCURSO.ParamByName('mep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_PERCURSO.ParamByName('mep_numero').AsInteger := pNumero;
  DMManifestoEletronico.fdqryLISTA_PERCURSO.Open();
end;

procedure AbrirQueryListaDocumentos(pNumero: integer);
begin
  DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Close;
  DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.ParamByName('med_numero').AsInteger := pNumero;
  DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Open();
end;

procedure AbrirQueryListaCidades(pUF: string);
begin
  DMManifestoEletronico.fdqryLISTA_CIDADE.Close;
  DMManifestoEletronico.fdqryLISTA_CIDADE.ParamByName('est_sigla').AsString := pUF;
  DMManifestoEletronico.fdqryLISTA_CIDADE.Open();
end;

procedure FecharQueryListaCidades;
begin
  // Fechar query Cidade
  DMManifestoEletronico.fdqryLISTA_CIDADE.Close;
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.Commit;
end;

procedure FecharQueryLista;
begin
  // Fechar query Percurso
  DMManifestoEletronico.fdqryLISTA_PERCURSO.Close;
  // Fechar query Documentos
  DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Close;
  // Fechar query Manifesto
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Close;
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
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
    // 4 - Preecher os campos chave
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString          := 'D';
    //1 - PRESTADOR DE SERVIÇO DE TRANSPORTE; 2 - NÃO PRESTADOR DE SERVIÇO DE TRANSPORTE
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger  := 2;
    // 1 - NORMAL
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_FINALIDADE.AsInteger     := 1;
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

    // 5 - Aplicar um commit não cíclico
    if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO.Post;

    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMManifestoEletronico.fdqryTB_MANIFESTO.Edit;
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
    DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;

    //Abrir query auxiliares
    UClassManifestoEletronico.AbrirQueryAuxiliares(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);

    //Já incluo percurso local
    if not(UClassManifestoEletronico.VerificaSeExistePercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_INICIO.AsString)) then
    begin
      UClassManifestoEletronico.IncluirPercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_INICIO.AsString);
      DMManifestoEletronico.fdqryLISTA_PERCURSO.Refresh;
    end;
  end;
  if (Acao = 'A') or (Acao = 'MDFe')then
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
    //Abrir query auxiliares
    UClassManifestoEletronico.AbrirQueryAuxiliares(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassManifestoEletronico.AbrirQuery(pAbertura);
    //Abrir query auxiliares
    UClassManifestoEletronico.AbrirQueryAuxiliares(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);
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
    if ((Acao = 'V') or (Acao = 'MDFe')) then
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
      UClassManifestoEletronico.ExcluirDocumentosManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);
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
      if Acao = 'MDFe' then Acao := 'A';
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
      UClassManifestoEletronico.ExcluirDocumentosManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);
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
  DMManifestoEletronico.fdqryTB_MANIFESTO.Close;
  // Fechar Query Manutenção Documento
  DMManifestoEletronico.fdqryTB_DOCUMENTOS.Close;
  // Fechar Query Manutenção Percurso
  DMManifestoEletronico.fdqryTB_PERCURSO.Close;
  // Fechar Query Manutenção MDFe
  DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  // Fechar query lista cidades
  DMManifestoEletronico.fdqryLISTA_CIDADE.Close;
  // Refresh na lista
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.First;
  if (DMManifestoEletronico.fdtrnsManifesto.Active) then
    DMManifestoEletronico.fdtrnsManifesto.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  //Abrir query auxiliares
  UClassManifestoEletronico.AbrirQueryAuxiliares(pAbertura.pInteger01);
  // Abrir Query Percurso
  UClassManifestoEletronico.AbrirQueryPercurso(pAbertura);
  // Abrir Query Documentos
  UClassManifestoEletronico.AbrirQueryDocumentos(pAbertura);
  // Abrir Query MDFe
  UClassManifestoEletronico.AbrirQueryMDFe(pAbertura);
  // Abrir Query para manutenção da MDF-e
  DMManifestoEletronico.fdqryTB_MANIFESTO.Close;
  DMManifestoEletronico.fdqryTB_MANIFESTO.ParamByName('man_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryTB_MANIFESTO.ParamByName('man_id').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryTB_MANIFESTO.Open;
end;

procedure AbrirQueryPercurso(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Percurso
  DMManifestoEletronico.fdqryTB_PERCURSO.Close;
  DMManifestoEletronico.fdqryTB_PERCURSO.ParamByName('mep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryTB_PERCURSO.ParamByName('mep_numero').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryTB_PERCURSO.Open;
end;

procedure AbrirQueryDocumentos(pAbertura: TParametro);
begin
  // Abrir Query para manutenção dos Documentos fiscais
  DMManifestoEletronico.fdqryTB_DOCUMENTOS.Close;
  DMManifestoEletronico.fdqryTB_DOCUMENTOS.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestoEletronico.fdqryTB_DOCUMENTOS.ParamByName('med_numero').AsInteger := pAbertura.pInteger01;
  DMManifestoEletronico.fdqryTB_DOCUMENTOS.Open;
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

procedure ExcluirDocumentosManifesto(pNumero: integer);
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
    Query.SQL.Add(' where (tb_manifesto_eletronico_doc.med_empresa      = :med_empresa) and  ');
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_numero       = :med_numero)       ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_numero').AsInteger := pNumero;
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
    Query.SQL.Add('insert into TB_MANIFESTO_ELETRONICO_PER (  MEP_EMPRESA,           ');
    Query.SQL.Add('                                           MEP_NUMERO,            ');
    Query.SQL.Add('                                           MEP_UF)                ');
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

procedure IncluirDocumentos(pTipo, pChave: string; pValor, pPeso: Double; pCidade: Integer);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestoEletronico.fdtrnsManifesto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_MANIFESTO_ELETRONICO_DOC (  MED_EMPRESA,           ');
    Query.SQL.Add('                                           MED_NUMERO,            ');
    Query.SQL.Add('                                           MED_TIPO_DOC,          ');
    Query.SQL.Add('                                           MED_CHAVE_ACESSO,      ');
    Query.SQL.Add('                                           MED_VALOR_NOTA,        ');
    Query.SQL.Add('                                           MED_PESO_BRUTO,        ');
//    Query.SQL.Add('                                           MED_CIDADE,            ');
    Query.SQL.Add('                                           MED_ORDEM)             ');
    Query.SQL.Add('                                 values (:MED_EMPRESA,            ');
    Query.SQL.Add('                                         :MED_NUMERO,             ');
    Query.SQL.Add('                                         :MED_TIPO_DOC,           ');
    Query.SQL.Add('                                         :MED_CHAVE,              ');
    Query.SQL.Add('                                         :MED_VALOR,              ');
    Query.SQL.Add('                                         :MED_PESO,               ');
//    Query.SQL.Add('                                         :MED_CIDADE,             ');
    Query.SQL.Add('                                         :MED_ORDEM)              ');
    // Prencher Parametros
    Query.ParamByName('MED_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MED_NUMERO').AsInteger  := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
    Query.ParamByName('MED_TIPO_DOC').AsString := pTipo;
    Query.ParamByName('MED_CHAVE').AsString    := pChave;
    Query.ParamByName('MED_VALOR').AsFloat     := pValor;
    Query.ParamByName('MED_PESO').AsFloat      := pPeso;
//    Query.ParamByName('MED_CIDADE').AsInteger  := pCidade;
    Query.ParamByName('MED_ORDEM').AsInteger   := PegaUltimaOrdemDocumento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger);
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

function VerificaSeExisteDocumento(pNumero: Integer; pChave: string): Boolean;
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
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_numero = :med_numero)          ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_chave_acesso = :med_chave)     ');
    Query.SQL.Add('     )                                                                 ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_numero').AsInteger  := pNumero;
    Query.ParamByName('med_chave').AsString    := pChave;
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

procedure ExcluirDocumentos(pNumero: integer; pChave: string);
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
    Query.SQL.Add(' where (tb_manifesto_eletronico_doc.med_empresa      = :med_empresa) and  ');
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_numero       = :med_numero) and   ');
    Query.SQL.Add('       (tb_manifesto_eletronico_doc.med_chave_acesso = :med_chave)        ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_numero').AsInteger := pNumero;
    Query.ParamByName('med_chave').AsString := pChave;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function PegaUltimaOrdemDocumento(pNumero: Integer): Integer;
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
    Query.SQL.Add('     tb_manifesto_eletronico_doc.med_ordem                             ');
    Query.SQL.Add(' from tb_manifesto_eletronico_doc                                      ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('        (tb_manifesto_eletronico_doc.med_empresa = :med_empresa)       ');
    Query.SQL.Add('     and                                                               ');
    Query.SQL.Add('        (tb_manifesto_eletronico_doc.med_numero = :med_numero)         ');
    Query.SQL.Add('    )                                                                  ');
    Query.SQL.Add(' order by tb_manifesto_eletronico_doc.med_ordem desc                   ');
    Query.ParamByName('med_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('med_numero').AsInteger  := pNumero;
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

// Comandos MDF-e
function ConfigurarComponenteMDFe: Boolean;
var
  ok: Boolean;
begin
  Result := False;
  try
    // Configurações -> Certificados
    DMManifestoEletronico.ACBrMDFe.Configuracoes.Certificados.ArquivoPFX := TGlobal.GetInstance.EmpnCertificadoCaminho;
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
      DMManifestoEletronico.ACBrMDFeDAMDFEFast.VersaoDAMDFe   := '1.0';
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
  ObjTransportador: TTransportador;
  ObjVeiculo: TVeiculo;
  ObjCidade: TCidade;
begin
  Result := False;
  try
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
    with DMManifestoEletronico.ACBrMDFe.Manifestos.Add.MDFe do
    begin
       // Dados de Identificação do MDF-e
       Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUf);
       // TpcnTipoAmbiente = (taProducao, taHomologacao);
       Ide.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));
       // TMDFeTpEmitente = ( teTransportadora, teTranspCargaPropria );
       Ide.tpEmit  := StrToTpEmitente(ok, IntToStr(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger));
       Ide.modelo  := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsString;
       Ide.serie   := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger;
       Ide.nMDF    := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_NUMERO.AsInteger;
       Ide.cMDF    := 1;  // Código Aleatório
       // TMDFeModal = ( moRodoviario, moAereo, moAquaviario, moFerroviario );
       Ide.modal   := StrToModal(ok, IntToStr(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODALIDADE.AsInteger));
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
       with Ide.infMunCarrega.Add do
       begin
         cMunCarrega := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);
         xMunCarrega := TGlobal.GetInstance.CidNome;
       end;
       // Dados do Emitente
       Emit.CNPJCPF  := TGlobal.GetInstance.EmpCnpj;
       Emit.IE    := TGlobal.GetInstance.EmpIe;
       Emit.xNome := TGlobal.GetInstance.EmpRazao_social;
       Emit.xFant := TGlobal.GetInstance.EmpFantasia;

       Emit.EnderEmit.xLgr    := TGlobal.GetInstance.EmpEndereco;
       Emit.EnderEmit.nro     := TGlobal.GetInstance.EmpNumero;
       Emit.EnderEmit.xCpl    := TGlobal.GetInstance.EmpComplemento;
       Emit.EnderEmit.xBairro := TGlobal.GetInstance.EmpBairro;
       Emit.EnderEmit.cMun    := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);
       Emit.EnderEmit.xMun    := TGlobal.GetInstance.CidNome;
       Emit.EnderEmit.CEP     := StrToInt(TGlobal.GetInstance.EmpCep);
       Emit.EnderEmit.UF      := TGlobal.GetInstance.EstSigla;
       Emit.EnderEmit.fone    := TGlobal.GetInstance.EmpTelefone;
       //Emit.enderEmit.email   := 'endereco@provedor.com.br';

       rodo.RNTRC := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_RNTRC.AsString;
       rodo.CIOT  := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIOT.AsString;

       // Veiculo - Dados Veiculo
       ObjVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger);

       try
         rodo.veicTracao.cInt    := '001';
         rodo.veicTracao.placa   := ObjVeiculo.VeiPlaca;
         rodo.veicTracao.RENAVAM := ObjVeiculo.VeiRenavam;
         rodo.veicTracao.tara    := ObjVeiculo.VeiTara;
         rodo.veicTracao.capKG   := Trunc(ObjVeiculo.VeiPesoCarga);
         rodo.veicTracao.capM3   := Trunc(ObjVeiculo.VeiMetragemCubica);

         // TpcteTipoRodado = (trNaoAplicavel, trTruck, trToco, trCavaloMecanico, trVAN, trUtilitario, trOutros);
         // Para o MDF-e não utilizar o trNaoAplicavel.
         rodo.veicTracao.tpRod := StrToTpRodado(ok, FormatFloat('00', ObjVeiculo.VeiTipoVeiculo));

         // TpcteTipoCarroceria = (tcNaoAplicavel, tcAberta, tcFechada, tcGraneleira, tcPortaContainer, tcSider);
         rodo.veicTracao.tpCar := StrToTpCarroceria(ok, IntToStr(ObjVeiculo.VeiTipoCarroceria));
         rodo.veicTracao.UF := ObjVeiculo.VeiPlacaUf;
       finally
         FreeAndNil(ObjVeiculo);
       end;

       // Transportadora - Dados Transportador
       ObjTransportador := UClassTransportador.RetornarDadosTransportador(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TRANSPORTADOR.AsInteger);

       try
         if (ObjTransportador.TranspId <> 0) then
         begin
           with rodo.veicTracao.condutor.Add do
           begin
             xNome := ObjTransportador.TranspRSocialNome;
             CPF   := ObjTransportador.TranspCnpjCpf;
           end;
         end;
       finally
         FreeAndNil(ObjTransportador);
       end;
       try
         ObjCidade := UClassCidade.RetornarDadosCidade(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO.AsInteger, EmptyStr);
         DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.First;
           with infDoc.infMunDescarga.Add do
           begin

             cMunDescarga := StrToInt(ObjCidade.CidCodMunicipio);
             xMunDescarga := ObjCidade.CidNome;

             while not(DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Eof) do
             begin
               if (DMManifestoEletronico.fdqryLISTA_DOCUMENTOSMED_TIPO_DOC.AsString = 'NF-E') then
               begin
                 with infNFe.Add do
                 begin
                   chNFe := DMManifestoEletronico.fdqryLISTA_DOCUMENTOSMED_CHAVE_ACESSO.AsString;
                 end; // fim do with
               end;
               if (DMManifestoEletronico.fdqryLISTA_DOCUMENTOSMED_TIPO_DOC.AsString = 'CT-E') then
               begin
                 with infCTe.Add do
                 begin
                   chCTe := DMManifestoEletronico.fdqryLISTA_DOCUMENTOSMED_CHAVE_ACESSO.AsString;
                 end; // fim do with
               end;
               DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Next;
             end;

           end;
       finally
         FreeAndNil(ObjCidade);
       end;

       tot.qCTe := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_CTE.AsInteger;
       tot.qNFe := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_QTDE_NFE.AsInteger;
       tot.vCarga := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VALOR_CARGA.AsCurrency;
       // UnidMed = (uM3,uKG, uTON, uUNIDADE, uLITROS);
       tot.cUnid  :=  uTon;
       tot.qCarga := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PESO_BRUTO.AsCurrency;
//       with lacres.Add do
//       begin
//         nLacre := '123';
//       end;
       infAdic.infCpl     := 'Empresa optante pelo Simples Nacional.';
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
    DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(Trim(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString));
    try
      try
        DMManifestoEletronico.ACBrMDFe.Enviar(DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MANIFESTO.AsString, False);
        // Grava Chave NFe
        vCodigoRetorno := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.ProtDFe.Items[0].cStat;
        vMsgRetorno    := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.ProtDFe.Items[0].xMotivo;
        vChaveMDFe     := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.ProtDFe.Items[0].chDFe;
        vProcolo       := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.ProtDFe.Items[0].nProt;
        vRecibo        := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.nRec;
        vCaminhoXML    := DMManifestoEletronico.ACBrMDFe.Manifestos.Items[0].NomeArq;
        vDataHora      := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.ProtDFe.Items[0].dhRecbto;

        if not(DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.State in [dsEdit, dsInsert]) then
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDF.Edit;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO.AsInteger      := vCodigoRetorno;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO.AsString       := vMsgRetorno;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO.AsString      := vChaveMDFe;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_AUT.AsString     := vProcolo;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_RECIBO.AsString            := vRecibo;
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString   := (FormatDateTime('yyyymm',getNow) + '\MDFe\' + ExtractFileName(vCaminhoXML));
        DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_TRANS.AsDateTime := vDataHora;
        // Salvar XML
        if not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoMDFe + FormatDateTime('yyyymm',getNow) + '\MDFe\')) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoMDFe + FormatDateTime('yyyymm',getNow) + '\MDFe\');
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
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO.AsInteger := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.ProtDFe.Items[0].cStat;
          DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO.AsString  := DMManifestoEletronico.ACBrMDFe.WebServices.Retorno.MDFeRetorno.ProtDFe.Items[0].xMotivo;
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
  DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(Trim(TGlobal.GetInstance.EmpnCaminhoMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString));
  ObjCidade := UClassCidade.RetornarDadosCidade(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO.AsInteger, '');
  try
    with DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Add do
     begin
       infEvento.chMDFe := DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO.AsString;
       infEvento.CNPJCPF   := TGlobal.GetInstance.EmpCnpj;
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
        UClassManifestoEletronico.AtualizarStatusManifesto('R');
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
      DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave + '-mdfe.PDF';
      DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.DhRecbto)+'\'+ DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave + '.XML';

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
    DMManifestoEletronico.ACBrMDFe.Manifestos.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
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
  with DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Add do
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


end.
