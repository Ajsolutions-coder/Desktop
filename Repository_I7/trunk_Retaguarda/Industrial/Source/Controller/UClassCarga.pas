unit UClassCarga;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UDMCarga, Vcl.Dialogs, Vcl.Controls, System.StrUtils, Forms,
     frxClass, frxPrinter, UManBoletoEmitir, UClassFormaPagto;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure CalcFields();
  procedure CalcularValorCarga(Acao: string);
  procedure CalcularLitrosGastos();
  procedure FiltrarQueryListaCarga(pStatus, pCarga, pPedido, pAjudante, pTipoFrete, pPlaca, pTransportador: string; pEmissaoInicial, pEmissaoFinal, pFatInicial, pFatFinal, pSaidaInicial, pSaidaFinal: TDate);
  procedure AtualizaPedidosCarga(pAcao: string);
  function RetornarStatusCarga(pCarga: Integer; pTransacao: TFDTransaction): string;

  // Impressao
  procedure ImprimirCarga(pParametro: TParametro);
  procedure ImprimirCargaFast(pParametro: TParametro);
  //procedure ImprimirCarregamentoCarga(pParametro: TParametro);

  procedure ImprimirPedidosCarga(pPedido, pCarga: integer);
  procedure ImprimirRomaneioCarga(pPedido, pCarga: integer);
  procedure ImprimirCarregamentoCarga(pPedido, pCarga: integer);

  // Impressões da carga
  procedure AbrirQueryImpressaoPedidoMestreCargaFast(pPedido, pCarga: Integer; pAjuste: Currency = -1);
  procedure AbrirQueryPedidoVendaEtiquetasCarga(pPedido, pCarga: Integer);
  procedure AbrirQueryPedidoVendaEtiquetasCargaA4(pPedido, pCarga: Integer);
  procedure PreencherDadosTabelaCarga(pPedido, pCarga: integer; pAjuste: Currency = -1);
  // Pedidos
  procedure ImprimeCargaPedidoFast(pPedido, pCarga: integer; pAjuste: Currency = -1);
  // Carregamento
  procedure ImprimePedidoCarregamentoCarga(pPedido, pCarga: integer; pAjuste: Currency = -1);
  // Romaneio
  procedure ImprimePedidoRomaneioCarga(pPedido, pCarga: integer; pAjuste: Currency = -1);
  // Resumo Produtos Carga
  procedure ImprimirResumoProduto(pCarga: Integer; pSemGrade: Boolean);

  procedure AbrirQueryImpressao(pAbertura: TParametro);
  procedure AbrirQueryImpressaoRomaneio(pAbertura: TParametro);
  procedure AbrirQueryImpressaoItens(pAberturaItem: TParametro);
  procedure AbrirQueryImpressaoItensProd(pPedidoVenda: integer);
  procedure AbrirQueryImpressaoResumoProdutos(pAbertura: TParametro; pSemGrade: Boolean);
  procedure AbrirQueryImpressaoItemPedidoCarga(pAberturaItem: TParametro);
  procedure AbrirQueryImpressaoPedidos(pAberturaItem: TParametro);
  procedure AbrirQueryImpressaoPedidosPgto(pAberturaItem: TParametro);
  procedure AbrirQueryImpressaoPedidosResumo(pAberturaItem: TParametro);
  procedure AbrirQueryRelCarregamento(pCarga: Integer);
  procedure FecharQueryImpressao;
  procedure FecharQueryRelCarregamento;

  //Itens
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  function SequencialCargaPedido(pPedido: Integer): Integer;
  function VerificaExistenciaPedidoCarga(pCarga, pPedido: Integer): Boolean;
  procedure ExcluirCargaItem(pCarga: integer);
  procedure ExcluirPedidoCarga(pCarga, pPedido: integer; pTransacao: TFDTransaction);
  function AbrirQueryPesquisaPedidoVenda(): TFDQuery;
  procedure FecharQueryPesquisaPedidoVenda();

  //Produtos
  procedure AbrirQueryProduto(pAbertura: TParametro);
  procedure AbrirQueryListaProdutos(pAberturaItem: TParametro);
  procedure FecharQueryListaProdutos();
  procedure IniciarCadastroProduto(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroProduto(Botao, Acao: string);
  function SequencialCargaProduto(pPedido: Integer): Integer;
  function VerificaExistenciaProdutoCarga(pCarga, pProduto: Integer): Boolean;
  procedure ExcluirCargaProduto(pCarga: integer);
  procedure CalcularValorProduto();

  //Configuraçãoes padrão do pedido de venda
  procedure AbrirQueryConf();
  procedure FecharQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  // Montar Carga
  procedure AbrirQuerySelecionarPedidos(pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
  procedure FecharQuerySelecionarPedidos();
  procedure AbrirQuerySelecionarItensPedidos(pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
  procedure FecharQuerySelecionarItensPedidos();
  procedure AbrirItemPedido(Acao: String);

  // Reordenar Carga
  procedure ReordenarCarga(pCarga, pPedidoAlterado, pOrdemAnt, pOrdemNova: integer);
  procedure IncluirPedidosCarga(pCarga: integer);
  procedure AlterarSelecaoPedidos(pValor: string);

  // Faturamento
  procedure GerarFinanceiro();
  procedure IncluirNotaFiscal();
  procedure FaturarPedidoCarga(pPedido: integer);
  procedure FaturamentoCarga();
  procedure CancelarFaturamento(pPedido: integer);
  procedure AbrirListaBoletoConf(pCarga: Integer);
  procedure EmitirBoletosCarga(var mensagem: string);
  procedure EmitirBoleto(pImprimirBoleto: Boolean = True);

  // Financeiro
  procedure AbrirQueryRecebimentos(pCarga: integer);
  procedure FecharQueryRecebimentos();
  procedure AbrirQueryBorderosRec(pCarga: integer);
  procedure FecharQueryBorderosRec();
  procedure AbrirQueryChequeRec(pCarga: integer);
  procedure FecharQueryChequeRec();
  procedure AbrirQueryMovCaixa(pCarga: integer);
  procedure FecharQueryMovCaixa();
  procedure AbrirQueryPagamentos(pCarga: Integer);
  procedure FecharQueryPagamentos();

  // Notas Fiscais
  procedure AbrirQueryNotasFiscais(pCarga: integer);
  procedure FecharQueryNotasFiscais();
  procedure GerarNFe();
  procedure ValidarNFe();
  procedure AssinarNFe();
  procedure TransmitirNFe();
  procedure EnviarEmailNFe(pDestinatario: string);
  procedure TransmitirNotasFiscais(pEnviarEmail: Boolean);
  procedure EnviarEmailNfeSelecionadas();
  procedure ImprimirNfe();
  procedure VisualizarDANFE();
  procedure AlterarSelecaoNotasFiscais(pCarga: Integer; pSelecionar: string);

  // Acerto de Carga
  procedure AbrirQueryValoresReceber(pCarga: integer);
  procedure FecharQueryValoresReceber;

  // Abrir query Pedido
  procedure AbrirQueryPedido(pPedido: integer);
  procedure FecharQueryPedido();

  // Carga
  procedure AbrirQueryDevolucao(pCarga: integer);
  procedure FecharQueryDevolucao();

  // Mapa
//  procedure ExibirRota(GMDir: TGMDirection);

  //Boleto
  procedure ImprimirBoletosCarga();


  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    QryProdutoAnterior, QryProdutoNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens
    vAcaoConf: string;

implementation

uses UClassAuditoria, UClassPedidoVenda, UDMPedidoVenda, UClassRecebimento,
  UClassNotaFiscalEmitida, UClassBoleto, ULoadingNFe, UDMNotaFiscalEmitida,
  UDMBoleto, UManBoletoConf, UClassNaturezaOperacao, UCadBoletoConf,
  UManPedidoVendaItem;

procedure AbrirQueryConf();
begin
  DMCarga.fdqryCARGA_CONFIG.Close;
  DMCarga.fdqryCARGA_CONFIG.ParamByName('cargc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryCARGA_CONFIG.Open;
end;

procedure FecharQueryConf();
begin
  DMCarga.fdqryCARGA_CONFIG.Close;
end;

procedure IniciarCadastroConf();
begin
  DMCarga.fdtrnsCarga.StartTransaction;
  // Abrir Query Configuração
  UClassCarga.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMCarga.fdqryCARGA_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMCarga.fdqryCARGA_CONFIG.Insert;
    DMCarga.fdqryCARGA_CONFIGCARGC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMCarga.fdqryCARGA_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMCarga.fdtrnsCarga;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMCarga.fdqryCARGA_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('cargc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMCarga.fdqryCARGA_CONFIG;
    UClassAuditoria.AuditarQuery('TB_CARGA_CONFIG', 'CARGA CONFIG', DMCarga.fdqryCARGA_CONFIGCARGC_EMPRESA.AsString, 'CONFIGURACAO CARGA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMCarga.fdtrnsCarga, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMCarga.fdqryCARGA_CONFIG.State in [dsEdit, dsInsert]) then
      DMCarga.fdqryCARGA_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMCarga.fdqryCARGA_CONFIG.State in [dsEdit]) then
      DMCarga.fdqryCARGA_CONFIG.Cancel;
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.Rollback;
  end;
  DMCarga.fdqryCARGA_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryLista();
begin
  DMCarga.fdqryLISTA_CARGA.Close;
  DMCarga.fdqryLISTA_CARGA.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_CARGA.Open();
end;

procedure FecharQueryLista;
begin
  DMCarga.fdqryLISTA_CARGA.Close;
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCarga.fdtrnsCarga.StartTransaction;
  DMCarga.fdqryTB_CARGA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassCarga.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCarga.fdqryTB_CARGA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCarga.fdqryTB_CARGACARG_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCarga.fdqryTB_CARGACARG_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CARGA');
    pAbertura.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    // 4 - Preecher os campos chave
    DMCarga.fdqryTB_CARGACARG_STATUS.AsString := 'A';
    DMCarga.fdqryTB_CARGACARG_TIPO_FRETE.AsInteger := 0;
    DMCarga.fdqryTB_CARGACARG_DT_EMISSAO.AsDateTime := getDate;
    DMCarga.fdqryTB_CARGACARG_VALOR_TOTAL.AsCurrency := 0;
    DMCarga.fdqryTB_CARGACARG_METRAGEM.AsCurrency := 0;
    DMCarga.fdqryTB_CARGACARG_PESO_BRUTO.AsCurrency := 0;
    DMCarga.fdqryTB_CARGACARG_PESO_LIQUIDO.AsCurrency := 0;
    DMCarga.fdqryTB_CARGACARG_VOLUMES.AsCurrency := 0;
    if (DMCarga.fdqryCARGA_CONFIGCARGC_TIPO_CARGA.AsString <> EmptyStr) then
      DMCarga.fdqryTB_CARGACARG_TIPO.AsString := DMCarga.fdqryCARGA_CONFIGCARGC_TIPO_CARGA.AsString
    else
      DMCarga.fdqryTB_CARGACARG_TIPO.AsString := 'PEDIDOS';
    DMCarga.fdqryTB_CARGACARG_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    // 5 - Aplicar um commit não cíclico
    if (DMCarga.fdqryTB_CARGA.State in [dsEdit, dsInsert]) then
      DMCarga.fdqryTB_CARGA.Post;
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.CommitRetaining;

    UClassCarga.AbrirQuery(pAbertura);
    // 6 - Colocar o dataset em modo de edição
    DMCarga.fdqryTB_CARGA.Edit;

  end;
  if (Acao = 'A') or (Acao = 'F') or (Acao = 'R') then
  begin
    // 1 - Abrir o dataset
    UClassCarga.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCarga.fdqryTB_CARGA.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCarga.fdtrnsCarga;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCarga.fdqryTB_CARGA.SQL.Text;
    QryAnterior.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('carg_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    UClassCarga.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc, vAcaoAud: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMCarga.fdqryTB_CARGACARG_ID.AsString;
    vDesc := 'CARGA: ' + DMCarga.fdqryTB_CARGACARG_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Atualizar Dados dos pedidos
      UClassCarga.AtualizaPedidosCarga(Acao);
      if not(DMCarga.fdqryTB_CARGACARG_DT_CONFERENCIA.AsDateTime > 0) then
        DMCarga.fdqryTB_CARGACARG_STATUS.AsString := UClassCarga.RetornarStatusCarga(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, DMCarga.fdtrnsCarga)
      else
        DMCarga.fdqryTB_CARGACARG_STATUS.AsString := 'N';
      // Calcular totais
      UClassCarga.CalcularValorCarga(Acao);
    end
    else
    if (Acao = 'C') then
    begin
      // Atualizar Dados dos pedidos
      UClassCarga.AtualizaPedidosCarga(Acao);
      // Coloca Query em Edição e muda Status para CANCELADO
      DMCarga.fdqryTB_CARGA.Edit;
      DMCarga.fdqryTB_CARGACARG_STATUS.AsString := 'C';
    end
    else
    if (Acao = 'F') or (Acao = 'R') then
    begin
      // Coloca Query em Edição e muda Status para FATURADO
      DMCarga.fdqryTB_CARGA.Edit;
      DMCarga.fdqryTB_CARGACARG_STATUS.AsString := UClassCarga.RetornarStatusCarga(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, DMCarga.fdtrnsCarga);

      if ((not(DMCarga.fdqryTB_CARGACARG_DT_FATURAMENTO.AsDateTime > 0)) and (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'F')) then
        DMCarga.fdqryTB_CARGACARG_DT_FATURAMENTO.AsDateTime := getDate;

      if (DMCarga.fdqryTB_CARGACARG_DT_CHEGADA.AsDateTime > 0) and (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'F') then
        DMCarga.fdqryTB_CARGACARG_STATUS.AsString := 'E';

      if (DMCarga.fdqryTB_CARGACARG_DT_CONFERENCIA.AsDateTime > 0) then
        DMCarga.fdqryTB_CARGACARG_STATUS.AsString := 'N'
      else
      begin
        DMCarga.fdqryTB_CARGACARG_USUARIO_CONFERENCIA.Clear;
      end;
      // Desmarcar Notas Fiscais
      UClassCarga.AlterarSelecaoNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, 'N');
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'F') or (Acao = 'R')  then vAcaoAud := 'A' else vAcaoAud := Acao;
      QryNovo := DMCarga.fdqryTB_CARGA;
      UClassAuditoria.AuditarQuery('TB_CARGA', 'CARGA', vPedidoId, vDesc, vAcaoAud, getNow, QryAnterior, QryNovo, DMCarga.fdtrnsCarga, TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMCarga.fdqryTB_CARGA.State in [dsEdit, dsInsert]) then
      DMCarga.fdqryTB_CARGA.Post;
    // Comitar e fechar Transação
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMCarga.fdqryTB_CARGA.Active)) then
        Exit;
      // Atualizar Dados dos pedidos
      UClassCarga.AtualizaPedidosCarga('E');
      // Excluir Pedido de venda
      UClassCarga.ExcluirCargaItem(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
      DMCarga.fdqryTB_CARGA.Delete;
      if (DMCarga.fdtrnsCarga.Active) then
        DMCarga.fdtrnsCarga.Commit;

      TGlobal.GetInstance.DeletarID('TB_CARGA', vId);
    end
    else
    begin
      if (DMCarga.fdqryTB_CARGA.State in [dsEdit]) then
        DMCarga.fdqryTB_CARGA.Cancel;
      if (DMCarga.fdtrnsCarga.Active) then
        DMCarga.fdtrnsCarga.Rollback;
    end;
  end;
  // Fechar Query Manutenção
  DMCarga.fdqryTB_CARGA.Close;
  // Fechar Query Lista Itens
  UClassCarga.FecharQueryListaItens;
  // Fechar Query Lista Notas Fiscais
  UClassCarga.FecharQueryNotasFiscais;

  UClassCarga.FecharQueryRecebimentos();
  UClassCarga.FecharQueryBorderosRec();
  UClassCarga.FecharQueryChequeRec();
  UClassCarga.FecharQueryMovCaixa();
  UClassCarga.FecharQueryDevolucao();

  UClassCarga.FecharQueryConf;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassCarga.AbrirQueryListaItens(pAbertura);

  // Abrir Query Lista Produtos
  UClassCarga.AbrirQueryListaProdutos(pAbertura);

  // Abrir Query Lista Itens
  UClassCarga.AbrirQueryNotasFiscais(pAbertura.pInteger01);

  //Abrir configuração
  UClassCarga.AbrirQueryConf;

  // Abrir Query para manutenção da Nota Fiscal
  DMCarga.fdqryTB_CARGA.Close;
  DMCarga.fdqryTB_CARGA.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryTB_CARGA.ParamByName('carg_id').AsInteger := pAbertura.pInteger01;
  DMCarga.fdqryTB_CARGA.Open;
end;

// Itens
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMCarga.fdqryTB_CARGA_ITEM.Close;
  DMCarga.fdqryTB_CARGA_ITEM.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryTB_CARGA_ITEM.ParamByName('cargi_carga').AsInteger := pAbertura.pInteger01;
  DMCarga.fdqryTB_CARGA_ITEM.ParamByName('cargi_sequencia').AsInteger := pAbertura.pInteger02;
  DMCarga.fdqryTB_CARGA_ITEM.Open;
end;

procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMCarga.fdqryLISTA_CARGA_ITEM.Close;
  DMCarga.fdqryLISTA_CARGA_ITEM.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_CARGA_ITEM.ParamByName('cargi_carga').AsInteger := pAberturaItem.pInteger01;
  DMCarga.fdqryLISTA_CARGA_ITEM.Open();
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMCarga.fdqryTB_CARGA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMCarga.fdqryTB_CARGA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCarga.fdqryTB_CARGA_ITEMCARGI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCarga.fdqryTB_CARGA_ITEMCARGI_CARGA.AsInteger := pAbertura.pInteger01;
    DMCarga.fdqryTB_CARGA_ITEMCARGI_SEQUENCIA.AsInteger := SequencialCargaPedido(pAbertura.pInteger01);
    DMCarga.fdqryTB_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger := DMCarga.fdqryTB_CARGA_ITEMCARGI_SEQUENCIA.AsInteger;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCarga.fdqryTB_CARGA_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMCarga.fdtrnsCarga;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMCarga.fdqryTB_CARGA_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('cargi_carga').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('cargi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

// Itens
procedure FecharQueryListaItens();
begin
   DMCarga.fdqryLISTA_CARGA_ITEM.Close;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
  vAcaoAud: string;
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMCarga.fdqryTB_CARGACARG_ID.AsString;
    vDescPedido := 'Pedido: ' + DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsString;
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Passado pra fora da função pra agilizar inclusão de pedidos
      // if (Acao <> 'V') then
      //  UClassCarga.CalcularValorCarga(Acao);

      if (DMCarga.fdqryTB_CARGA_ITEM.State in [dsEdit, dsInsert]) then
        DMCarga.fdqryTB_CARGA_ITEM.Post;

      UClassPedidoVenda.AtualizarCargaPedido(DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger,
                                             DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger,
                                             DMCarga.fdqryTB_CARGACARG_TIPO_FRETE.AsInteger,
                                             DMCarga.fdqryTB_CARGACARG_ID.AsInteger,
                                             0,
                                             'G',
                                             DMCarga.fdqryTB_CARGACARG_PLACA.AsString,
                                             DMCarga.fdqryTB_CARGACARG_UF.AsString,
                                             DMCarga.fdqryTB_CARGACARG_RNTRC.AsString,
                                             DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime,
                                             DMCarga.fdtrnsCarga)
    end
    else
    if (Acao = 'E') then
    begin
      UClassPedidoVenda.AtualizarCargaPedido(DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger,
                                             DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger,
                                             DMCarga.fdqryTB_CARGACARG_TIPO_FRETE.AsInteger,
                                             0,
                                             0,
                                             'A',
                                             DMCarga.fdqryTB_CARGACARG_PLACA.AsString,
                                             DMCarga.fdqryTB_CARGACARG_UF.AsString,
                                             DMCarga.fdqryTB_CARGACARG_RNTRC.AsString,
                                             DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime,
                                             DMCarga.fdtrnsCarga);
      // Excluir Nota Fiscal
      DMCarga.fdqryTB_CARGA_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'F') or (Acao = 'FC')  then vAcaoAud := 'A' else vAcaoAud := Acao;
      QryItemNovo := DMCarga.fdqryTB_CARGA_ITEM;
      UClassAuditoria.AuditarQuery('TB_CARGA', 'CARGA PEDIDOS', vPedidoID, vDescPedido, vAcaoAud, getNow, QryItemAnterior, QryItemNovo, DMCarga.fdtrnsCarga, TGlobal.GetInstance.UsuId);
    end;
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCarga.fdqryTB_CARGA_ITEM.State in [dsEdit, dsInsert]) then
      DMCarga.fdqryTB_CARGA_ITEM.Cancel;
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.RollbackRetaining;
  end;
  DMCarga.fdqryTB_CARGA_ITEM.Close;
end;

function SequencialCargaPedido(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCarga.fdtrnsCarga;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_carga_item.cargi_sequencia), 0) + 1 sequencial       ');
    Query.SQL.Add('from tb_carga_item                                                          ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_carga_item.cargi_empresa = :cargi_empresa) and                        ');
    Query.SQL.Add('  (tb_carga_item.cargi_carga   = :cargi_carga)                              ');
    Query.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cargi_carga').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function VerificaExistenciaPedidoCarga(pCarga, pPedido: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCarga.fdtrnsCarga;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1 tb_carga_item.cargi_pedido                                     ');
    Query.SQL.Add('from tb_carga_item                                                            ');
    Query.SQL.Add('where                                                                         ');
    Query.SQL.Add('       (tb_carga_item.cargi_empresa =         :cargi_empresa)                 ');
    Query.SQL.Add('   and (tb_carga_item.cargi_carga   =         :cargi_carga)                   ');
    Query.SQL.Add('   and (tb_carga_item.cargi_pedido  =         :cargi_pedido)                  ');

    Query.ParamByName('cargi_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cargi_carga').AsInteger := pCarga;
    Query.ParamByName('cargi_pedido').AsInteger  := pPedido;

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

procedure ExcluirCargaItem(pCarga: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCarga.fdtrnsCarga;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_carga_item               ');
    Query.SQL.Add(' where (cargi_empresa = :cargi_empresa) and       ');
    Query.SQL.Add('      (cargi_carga = :cargi_carga)  ');

    Query.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cargi_carga').AsInteger := pCarga;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirPedidoCarga(pCarga, pPedido: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_carga_item               ');
    Query.SQL.Add(' where (cargi_empresa = :cargi_empresa) and       ');
    Query.SQL.Add('      (cargi_carga = :cargi_carga) and  ');
    Query.SQL.Add('      (cargi_pedido = :cargi_pedido)  ');

    Query.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cargi_carga').AsInteger := pCarga;
    Query.ParamByName('cargi_pedido').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function AbrirQueryPesquisaPedidoVenda(): TFDQuery;
begin
  DMCarga.fdqryPESQUISA_PEDIDO_VENDA.Close;
  DMCarga.fdqryPESQUISA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryPESQUISA_PEDIDO_VENDA.Open;
end;

procedure FecharQueryPesquisaPedidoVenda();
begin
  DMCarga.fdqryPESQUISA_PEDIDO_VENDA.Close;
end;

// Itens
procedure AbrirQueryProduto(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMCarga.fdqryTB_CARGA_PRODUTO.Close;
  DMCarga.fdqryTB_CARGA_PRODUTO.ParamByName('cargp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryTB_CARGA_PRODUTO.ParamByName('cargp_carga').AsInteger := pAbertura.pInteger01;
  DMCarga.fdqryTB_CARGA_PRODUTO.ParamByName('cargp_sequencia').AsInteger := pAbertura.pInteger02;
  DMCarga.fdqryTB_CARGA_PRODUTO.Open;
end;

procedure AbrirQueryListaProdutos(pAberturaItem: TParametro);
begin
  DMCarga.fdqryLISTA_CARGA_PRODUTO.Close;
  DMCarga.fdqryLISTA_CARGA_PRODUTO.ParamByName('cargp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_CARGA_PRODUTO.ParamByName('cargp_carga').AsInteger := pAberturaItem.pInteger01;
  DMCarga.fdqryLISTA_CARGA_PRODUTO.Open();
end;

procedure IniciarCadastroProduto(Acao: string; pAbertura: TParametro);
begin
  DMCarga.fdqryTB_CARGA_PRODUTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassCarga.AbrirQueryProduto(pAbertura);

    // 2 - Incluir o novo registro
    DMCarga.fdqryTB_CARGA_PRODUTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCarga.fdqryTB_CARGA_PRODUTOCARGP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCarga.fdqryTB_CARGA_PRODUTOCARGP_CARGA.AsInteger := pAbertura.pInteger01;
    DMCarga.fdqryTB_CARGA_PRODUTOCARGP_SEQUENCIA.AsInteger := SequencialCargaProduto(pAbertura.pInteger01);

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassCarga.AbrirQueryProduto(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCarga.fdqryTB_CARGA_PRODUTO.Edit;

    // Copiar Query para Auditar
    QryProdutoAnterior := TFDQuery.Create(nil);
    QryProdutoAnterior.Connection := DMBase.fdconBase;
    QryProdutoAnterior.Transaction := DMCarga.fdtrnsCarga;
    QryProdutoAnterior.Close;
    QryProdutoAnterior.SQL.Clear;
    QryProdutoAnterior.SQL.Text := DMCarga.fdqryTB_CARGA_PRODUTO.SQL.Text;
    QryProdutoAnterior.ParamByName('cargp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryProdutoAnterior.ParamByName('cargp_carga').AsInteger := pAbertura.pInteger01;
    QryProdutoAnterior.ParamByName('cargp_sequencia').AsInteger := pAbertura.pInteger02;
    QryProdutoAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    UClassCarga.AbrirQueryProduto(pAbertura);
  end;
end;

// Itens
procedure FecharQueryListaProdutos();
begin
   DMCarga.fdqryLISTA_CARGA_PRODUTO.Close;
end;

procedure FinalizarCadastroProduto(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
  vAcaoAud: string;
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMCarga.fdqryTB_CARGACARG_ID.AsString;
    vDescPedido := 'Produto: ' + DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PRODUTO.AsString;
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Calcular totais Bordero
      if (Acao <> 'V') then
        UClassCarga.CalcularValorCarga(Acao);

      if (DMCarga.fdqryTB_CARGA_PRODUTO.State in [dsEdit, dsInsert]) then
        DMCarga.fdqryTB_CARGA_PRODUTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMCarga.fdqryTB_CARGA_PRODUTO.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'F') or (Acao = 'FC')  then vAcaoAud := 'A' else vAcaoAud := Acao;
      QryProdutoNovo := DMCarga.fdqryTB_CARGA_PRODUTO;
      UClassAuditoria.AuditarQuery('TB_CARGA', 'CARGA PRODUTOS', vPedidoID, vDescPedido, vAcaoAud, getNow, QryProdutoAnterior, QryProdutoNovo, DMCarga.fdtrnsCarga, TGlobal.GetInstance.UsuId);
    end;
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCarga.fdqryTB_CARGA_PRODUTO.State in [dsEdit, dsInsert]) then
      DMCarga.fdqryTB_CARGA_PRODUTO.Cancel;
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.RollbackRetaining;
  end;
  DMCarga.fdqryTB_CARGA_PRODUTO.Close;
end;

function SequencialCargaProduto(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCarga.fdtrnsCarga;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_carga_produto.cargp_sequencia), 0) + 1 sequencial       ');
    Query.SQL.Add('from tb_carga_produto                                                          ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_carga_produto.cargp_empresa = :cargp_empresa) and                        ');
    Query.SQL.Add('  (tb_carga_produto.cargp_carga   = :cargp_carga)                              ');
    Query.ParamByName('cargp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cargp_carga').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function VerificaExistenciaProdutoCarga(pCarga, pProduto: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCarga.fdtrnsCarga;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1 tb_carga_produto.cargp_produto                      ');
    Query.SQL.Add('from tb_carga_produto                                              ');
    Query.SQL.Add('where                                                              ');
    Query.SQL.Add('       (tb_carga_produto.cargp_empresa =         :cargp_empresa)   ');
    Query.SQL.Add('   and (tb_carga_produto.cargp_carga   =         :cargp_carga)     ');
    Query.SQL.Add('   and (tb_carga_produto.cargp_produto  =        :cargp_produto)   ');

    Query.ParamByName('cargp_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cargp_carga').AsInteger := pCarga;
    Query.ParamByName('cargp_produto').AsInteger  := pProduto;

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

procedure ExcluirCargaProduto(pCarga: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCarga.fdtrnsCarga;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_carga_produto               ');
    Query.SQL.Add(' where (cargp_empresa = :cargp_empresa) and       ');
    Query.SQL.Add('      (cargp_carga = :cargp_carga)  ');

    Query.ParamByName('cargp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cargp_carga').AsInteger := pCarga;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorProduto();
begin
  DMCarga.fdqryTB_CARGA_PRODUTOCARGP_VALOR_TOTAL.AsCurrency := DMCarga.fdqryTB_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency * DMCarga.fdqryTB_CARGA_PRODUTOCARGP_VALOR_UNITARIO.AsCurrency;
end;

// Montar Carga
procedure AbrirQuerySelecionarPedidos(pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
begin
  DMCarga.fdqrySELECIONAR_PEDIDOS.Close;
//  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCarga.fdqrySELECIONAR_PEDIDOS);
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Clear;
//  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add(vSqlPadrao);
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add(' select                                                     ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_empresa,                           ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_id,                                ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_carga,                             ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_selecionado,                       ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_carga_ordem,                       ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_dt_emissao,                        ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_dt_entrega,                        ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_cliente,                           ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_ajuste,                            ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_rsocial_nome,                           ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_estado.est_sigla,                                   ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cidade.cid_nome,                                    ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_valor_total,                       ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_total_geral,                       ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_peso_bruto,                        ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_peso_liquido,                      ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_metragem_cubica,                   ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_volume,                            ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_endereco,                               ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_numero,                                 ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_bairro,                                 ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_complemento,                            ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_regiao,                                 ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_vendedor,                          ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                      ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_forma_pagto.fpg_descricao,                          ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_forma_pagamento,                   ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_natureza_operacao.nop_descricao,                    ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_regiao.reg_descricao,                               ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     (select first 1                                        ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('         coalesce(tb_pedido_venda_item.pevi_produto, 0)     ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('      from tb_pedido_venda_item                             ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('      left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('      where                                                                                                                                                  ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('      (                                                                                                                                                      ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('        (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa)                                                                                    ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('       and                                                                                                                                                   ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('        (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                                                                    ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('       and                                                                                                                                                   ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('        (tb_produto.prd_estoque < tb_pedido_venda_item.pevi_qtde_estoque )                                                                                   ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('      ) order by tb_pedido_venda_item.pevi_sequencia) as produto_negativo                                                                                          ');

  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add(' from tb_pedido_venda                                                                                                                                              ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                     ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                        ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                                         ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                        ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                 ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id) ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('where ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('  (                                           ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    (tb_pedido_venda.pev_empresa = :pev_empresa)                                           ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('  and                                         ');
  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('    (tb_pedido_venda.pev_status = ''A'')      ');
//  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('  and                                         ');
//  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('     (tb_pedido_venda.pev_carga is null)      ');


  if (pRegiao > 0)then
    DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add(' and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')');

  if (pCidade > 0)then
    DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add(' and (tb_cliente.cli_cidade = ' + IntToStr(pCidade) + ')');

  if (pVendedor > 0)then
    DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor) + ')');

  if (pDataFinal > 0)then
    DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMCarga.fdqrySELECIONAR_PEDIDOS.SQL.Add('  ) order by tb_pedido_venda.pev_id               ');

  DMCarga.fdqrySELECIONAR_PEDIDOS.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqrySELECIONAR_PEDIDOS.Open();

end;

procedure FecharQuerySelecionarPedidos();
begin
  DMCarga.fdqrySELECIONAR_PEDIDOS.close;
end;

procedure AbrirQuerySelecionarItensPedidos(pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
begin
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.Close;
  vSqlPadraoBol := TGlobal.GetInstance.RetornarCorpoSql(DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM);
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(vSqlPadraoBol);
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('where (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)');
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  and                                         ');
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  (                                           ');
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('    (tb_pedido_venda.pev_status = ''A'')      ');


  if (pRegiao > 0)then
    DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(' and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')');

  if (pCidade > 0)then
    DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(' and (tb_cliente.cli_cidade = ' + IntToStr(pCidade) + ')');

  if (pVendedor > 0)then
    DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor) + ')');

  if (pDataFinal > 0)then
    DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  ) order by tb_pedido_venda_item.pevi_pedido_venda, tb_pedido_venda_item.pevi_sequencia ');

  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.Open();

end;

procedure FecharQuerySelecionarItensPedidos();
begin
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.close;
end;

procedure AbrirItemPedido(Acao: String);
var
  vAberturaItem: TParametro;
  RegistroPedido, RegistroItem: TBookmark;
begin
  if (DMCarga.fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger <> DMCarga.fdqrySELECIONAR_PEDIDOSPEV_ID.AsInteger)
  or not(DMCarga.fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger > 0)
  or not(DMCarga.fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger > 0) then
    raise Exception.Create('Escolha o Item do Pedido que deseja ' + IfThen(Acao = 'A', 'alterar.', 'excluir.'));

  vAberturaItem.pInteger01 := DMCarga.fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
  vAberturaItem.pInteger02 := DMCarga.fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
  // Cabeçalho do Pedido Sempre Alteração
  UClassPedidoVenda.IniciarCadastro('A', vAberturaItem);
  DMCarga.fdqrySELECIONAR_PEDIDOS.DisableControls;
  DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.DisableControls;
  try
    FrmManPedidoVendaItem := TFrmManPedidoVendaItem.Create(nil, Acao, vAberturaItem);
    FrmManPedidoVendaItem.ShowModal;
  finally
    FrmManPedidoVendaItem.Release;

    // Cabeçalho do Pedido Sempre Alteração
    UClassPedidoVenda.FinalizarCadastro('CON', 'A');
    DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.Refresh;
    DMCarga.fdqrySELECIONAR_PEDIDOS.Refresh;
    DMCarga.fdqrySELECIONAR_PEDIDOS.EnableControls;
    DMCarga.fdqrySEL_PEDIDO_VENDA_ITEM.EnableControls;
  end;
end;

// Reordenar Carga
procedure ReordenarCarga(pCarga, pPedidoAlterado, pOrdemAnt, pOrdemNova: integer);
var
  vSql: string;
  Query: TFDQuery;
  function VerificarExistenciaOrdemNova(): Boolean;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCarga.fdtrnsCarga;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select count(tb_carga_item.cargi_pedido) as Qtde from tb_carga_item ');
      Query.SQL.Add(' where (tb_carga_item.cargi_empresa = :empresa) and                ');
      Query.SQL.Add('       (tb_carga_item.cargi_carga   = :carga ) and                 ');
      Query.SQL.Add('       (tb_carga_item.cargi_pedido  <> :pedido) and                    ');
      Query.SQL.Add('       (tb_carga_item.cargi_ordem_entrega  = :OrdemNova)             ');

      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('carga').AsInteger := pCarga;
      Query.ParamByName('pedido').AsInteger := pPedidoAlterado;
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
    vSql := 'update tb_carga_item set ' +
            '   tb_carga_item.cargi_ordem_entrega = (tb_carga_item.cargi_ordem_entrega + 1) ' +
            'where                                                                       ' +
            '   (tb_carga_item.cargi_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_pedido  <> :pedido)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_carga   = :carga )                                  ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_ordem_entrega >= :OrdemNova)                          ' ;
  end
  else
  // Se pedido existia na carga e foi removido todos maiores ou igual a sua ordem de entrega recebe - 1
  if (pOrdemAnt > 0) and (pOrdemNova = 0) then
  begin
    vSql := 'update tb_carga_item set ' +
            '   tb_carga_item.cargi_ordem_entrega = (tb_carga_item.cargi_ordem_entrega - 1) ' +
            'where                                                                       ' +
            '   (tb_carga_item.cargi_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_pedido  <> :pedido)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_carga   = :carga )                                  ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_ordem_entrega >= :OrdemAnt)                          ' ;
  end
  else
  // Ordem Anterior menor que nova ordem todos os pedidos maiores ou iguais a Nova Ordem de entrega recebe + 1
  if (pOrdemAnt > pOrdemNova) then
  begin
    vSql := 'update tb_carga_item set ' +
            '   tb_carga_item.cargi_ordem_entrega = (tb_carga_item.cargi_ordem_entrega + 1) ' +
            'where                                                                       ' +
            '   (tb_carga_item.cargi_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_pedido  <> :pedido)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_carga   = :carga )                                  ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_ordem_entrega >= :OrdemNova)                          ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_ordem_entrega < :OrdemAnt)                           ' ;
  end
  else
  // Ordem Anterior maior que nova ordem todos os pedidos maiores ou iguais a Nova Ordem de entrega recebe + 1
  if (pOrdemNova > pOrdemAnt) then
  begin
    vSql := 'update tb_carga_item set ' +
            '   tb_carga_item.cargi_ordem_entrega = (tb_carga_item.cargi_ordem_entrega - 1) ' +
            'where                                                                       ' +
            '   (tb_carga_item.cargi_empresa = :empresa)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_pedido  <> :pedido)                                 ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_carga   = :carga )                                  ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_ordem_entrega <= :OrdemNova)                          ' +
            '  and                                                                       ' +
            '   (tb_carga_item.cargi_ordem_entrega > :OrdemAnt)                            ' ;
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCarga.fdtrnsCarga;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Text := vSql;
    
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('carga').AsInteger := pCarga;
    Query.ParamByName('pedido').AsInteger := pPedidoAlterado;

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

procedure IncluirPedidosCarga(pCarga: integer);
var
  vAbertura: TParametro;
begin
  DMCarga.fdqrySELECIONAR_PEDIDOS.DisableControls;
  DMCarga.fdqrySELECIONAR_PEDIDOS.Filter := 'pev_selecionado = ''S''';
  DMCarga.fdqrySELECIONAR_PEDIDOS.Filtered := true;
  try
    DMCarga.fdqrySELECIONAR_PEDIDOS.First;
    while not(DMCarga.fdqrySELECIONAR_PEDIDOS.Eof) do
    begin
      vAbertura.pInteger01 := pCarga;
      UClassCarga.IniciarCadastroItem('I', vAbertura);
      DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger := DMCarga.fdqrySELECIONAR_PEDIDOSPEV_ID.AsInteger;
      UClassCarga.FinalizarCadastroItem('CON', 'I');
      DMCarga.fdqrySELECIONAR_PEDIDOS.Next;
    end;
  finally
    DMCarga.fdqrySELECIONAR_PEDIDOS.Filtered := False;
    DMCarga.fdqrySELECIONAR_PEDIDOS.EnableControls;
  end;
end;

procedure AlterarSelecaoPedidos(pValor: string);
var
  registro: TBookmark;
begin
  if not(DMCarga.fdqrySELECIONAR_PEDIDOS.Active) then
    Exit;
  registro := DMCarga.fdqrySELECIONAR_PEDIDOS.GetBookmark;
  DMCarga.fdqrySELECIONAR_PEDIDOS.DisableControls;
//  DMCarga.fdqrySELECIONAR_PEDIDOS.Filtered := False;
//  DMCarga.fdqrySELECIONAR_PEDIDOS.Filter := 'pev_selecionado <> ' + QuotedStr(pValor);
//  DMCarga.fdqrySELECIONAR_PEDIDOS.Filtered := True;
  try
    DMCarga.fdqrySELECIONAR_PEDIDOS.First;
    while not(DMCarga.fdqrySELECIONAR_PEDIDOS.Eof) do
    begin
      if (DMCarga.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString <> pValor) then
      begin
        DMCarga.fdqrySELECIONAR_PEDIDOS.Edit;
        DMCarga.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString := pValor;
        DMCarga.fdqrySELECIONAR_PEDIDOS.Post;
      end;
      DMCarga.fdqrySELECIONAR_PEDIDOS.Next;
    end;
  finally
//    DMCarga.fdqrySELECIONAR_PEDIDOS.Filtered := False;
    if (registro <> nil) and (DMCarga.fdqrySELECIONAR_PEDIDOS.RecordCount > 0) then
    begin
      DMCarga.fdqrySELECIONAR_PEDIDOS.GotoBookmark(registro);
      DMCarga.fdqrySELECIONAR_PEDIDOS.FreeBookmark(registro);
    end;
    DMCarga.fdqrySELECIONAR_PEDIDOS.Refresh;
    DMCarga.fdqrySELECIONAR_PEDIDOS.EnableControls;
  end;
end;

// Faturamento
procedure GerarFinanceiro();
  procedure VerificarCreditoCliente();
  var
    vCreditoCliente: Currency;
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency := 0;
    vCreditoCliente := UClassRecebimento.TotalRecebimentosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger, 'S', 'CR', DMPedidoVenda.fdtrnsPedidoVenda);
    if (vCreditoCliente > 0) then
    begin
      if (MessageDlg('Cliente possui Crédito. Deseja utilizá-lo nessa venda', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        if (vCreditoCliente > DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency) then
        begin
          vCreditoCliente := 0;
          raise Exception.Create('Não foi possível utilizar Valor de Crédito, não pode ser maior que Total da Venda');
        end;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency := vCreditoCliente;
        UClassPedidoVenda.CalcularValorRecebido;
      end;
    end;
  end;
begin
  // Verifica se cliente possui crédito
  if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency = 0)) then
    VerificarCreditoCliente;
  if not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
  begin
    raise Exception.Create('Forma de Pagamento não informada. VERIFIQUE!');
  end;

  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO FINANCEIRO...', 100);
  try
    UClassPedidoVenda.GerarFinanceiro();
  finally
    FreeAndNil(vHint);
  end;
  vHint := TGlobal.GetInstance.MensagemAviso('GRAVANDO FINANCEIRO...', 0);
  try
    UClassPedidoVenda.AtualizarQueryListaRecebimentos(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
    UClassPedidoVenda.CalcularValorRecebido();
  finally
    FreeAndNil(vHint);
  end;
end;

procedure IncluirNotaFiscal();
begin
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime < Date) then
    raise Exception.Create('Data de saída não pode ser menor que a data atual');

  vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO VALOR NOTA FISCAL...', 0);
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.State in [dsEdit]) then
    begin
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Post;
    end;
    // Excluir financeiro se houver algum gerado
    UClassPedidoVenda.ExcluiFinanceiro('E');
    UClassPedidoVenda.AtualizarQueryListaRecebimentos(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

    // Calcular
    // Se o pedido veio do Tablet não calcula desconto pois desconto já vem calculado
    UClassPedidoVenda.CalcularValorNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                              DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency,
                                              DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString);
  finally
    FreeAndNil(vHint);
  end;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency > 0) then
  begin
    vHint := TGlobal.GetInstance.MensagemAviso('GRAVANDO NOTA FISCAL...', 0);
    try
      UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
      UClassPedidoVenda.GerarNotaFiscal;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure FaturarPedidoCarga(pPedido: integer);
var
  AberturaPedido: TParametro;
  vNaturezaOperacao: TNaturezaOperacao;
begin
  // Abrir TB_PEDIDO_VENDA
  AberturaPedido.pInteger01 := pPedido;
  UClassPedidoVenda.IniciarCadastro('FC', AberturaPedido);
  try
    // Gerar Nota Fiscal
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency > 0) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('GRAVANDO NOTA FISCAL...', 0);
      try
        UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
        UClassPedidoVenda.GerarNotaFiscal;
      finally
        FreeAndNil(vHint);
      end;
    end;

    // Gerar Financeiro
    vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
    try
      if (vNaturezaOperacao.NopGeraFinanceiro = 'S') then
        UClassCarga.GerarFinanceiro;
    finally
      FreeAndNil(vNaturezaOperacao);
    end;
    // Gravar Pedido
    UClassPedidoVenda.FinalizarCadastro('CON', 'FC');
  except
    on E: Exception do
    begin
      UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);

      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Rollback;

      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure FaturamentoCarga();
begin
//  DMCarga.fdqryLISTA_CARGA_ITEM.DisableControls;
//  DMCarga.fdqryLISTA_CARGA_ITEM.First;
//  while not(DMCarga.fdqryLISTA_CARGA_ITEM.Eof) do
//  begin
    // Atualizar informações Pedido
    UClassPedidoVenda.AtualizarCargaPedido(DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger,
                                           DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger,
                                           DMCarga.fdqryTB_CARGACARG_TIPO_FRETE.AsInteger,
                                           DMCarga.fdqryTB_CARGACARG_ID.AsInteger,
                                           DMCarga.fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger,
                                           'G',
                                           DMCarga.fdqryTB_CARGACARG_PLACA.AsString,
                                           DMCarga.fdqryTB_CARGACARG_UF.AsString,
                                           DMCarga.fdqryTB_CARGACARG_RNTRC.AsString,
                                           DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime,
                                           DMCarga.fdtrnsCarga);
    // Comitar carga para garantir alteração nos pedidos
    if (DMCarga.fdtrnsCarga.Active) then
      DMCarga.fdtrnsCarga.CommitRetaining;
    // Faturar o Pedido
    UClassCarga.FaturarPedidoCarga(DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger);

//    DMCarga.fdqryLISTA_CARGA_ITEM.Next;
//  end;
//  DMCarga.fdqryLISTA_CARGA_ITEM.EnableControls;
end;

procedure CancelarFaturamento(pPedido: integer);
var
  AberturaPedido: TParametro;
  vStatusNF: string;
begin
  // Não pode se existir boleto não cancelado vinculado a essa venda
  if (UClassBoleto.VerificarExistenciaBoletos('VENDA', DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger, DMCarga.fdtrnsCarga)) then
    raise Exception.Create('Venda possui vinculo com Boletos, é necessário cancelar primeiramente os boletos.');

  if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.AsInteger > 0) then
  begin
    vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.AsInteger, DMCarga.fdtrnsCarga);
    if (vStatusNF <> 'D') and (vStatusNF <> 'G') then
    begin
      if (MessageDlg(TGlobal.GetInstance.TraduzirErro('Pedido possui vinculo com Nota Fiscal, tem certeza que deseja cancelar?', nil), mtInformation, mbYesNo, 0) = mrNo) then
        Exit;
    end
    else
    begin
      if (MessageDlg('Tem certeza que deseja cancelar o faturamento?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    end;
  end
  else
  begin
    if (MessageDlg('Tem certeza que deseja cancelar o faturamento?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;
  end;
  // Abrir TB_PEDIDO_VENDA
  AberturaPedido.pInteger01 := pPedido;
  UClassPedidoVenda.IniciarCadastro('C', AberturaPedido);
  // Gravar Pedido
  UClassPedidoVenda.FinalizarCadastro('CON', 'C');
end;

procedure AbrirListaBoletoConf(pCarga: Integer);
begin
  DMCarga.fdqryLISTA_BOLETO_CONF.Close;
  DMCarga.fdqryLISTA_BOLETO_CONF.ParamByName('bolc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_BOLETO_CONF.Open;
end;

procedure EmitirBoleto(pImprimirBoleto: Boolean = True);
var
  vStatusNF: string;
  vAberturaPedido, vAberturaConf: TParametro;
  vBoletoConf: integer;
  vTemBoleto: Boolean;
  vFormaPagto: TFormaPagto;
begin
  try
    // Boletos
    vBoletoConf := 0;

    if (pImprimirBoleto = True) then
    begin
      if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString <> 'F') then
        raise Exception.Create('Pedido não Faturado - VERIFIQUE.');

      if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.asInteger > 0) then
      begin
        vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.asInteger, DMCarga.fdtrnsCarga);
        if (vStatusNF <> 'T') and (vStatusNF <> 'E') then
          raise Exception.Create('Não é possível gerar Boleto de Venda vinculada a Nota fiscal que não foi Transmitida.');
      end;

      vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMCarga.fdqryLISTA_CARGA_ITEMPEV_FORMA_PAGAMENTO.AsInteger);
      try
        vBoletoConf := vFormaPagto.FpgBoletoConf;
        if (vFormaPagto.FpgEspecieMoeda <> 'BL') then
        begin
          if (MessageDlg('Forma de Pagamento do Pedido não esta configurado como Boleto. Tem certeza que deseja emitir boleto?', mtConfirmation, mbYesNo, 0) <> mrYes) then
            exit;
        end;
      finally
        FreeAndNil(vFormaPagto);
      end;

      Application.CreateForm(TFrmManBoletoEmitir, FrmManBoletoEmitir);
      try
        FrmManBoletoEmitir.vValidarConta := True;
        FrmManBoletoEmitir.vContaFormaPagto := vBoletoConf;
        if (FrmManBoletoEmitir.ShowModal = mrOk) then
          vBoletoConf := FrmManBoletoEmitir.vConta
        else
          Exit;
      finally
        FrmManBoletoEmitir.Release;
      end;

      try
        if (vBoletoConf > 0) then
        begin
          vTemBoleto := True;
          // abrir Query Pedido e Recebimntos
          vAberturaPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
          UClassPedidoVenda.AbrirQuery(vAberturaPedido);
          UClassPedidoVenda.GerarBoletos(vBoletoConf, pImprimirBoleto);
          //Alterado em 16/05/2016 por diego (Tentando resolver problema de boletos na carga)
          // Fechar Query Pedido e Recebimentos
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
          UClassPedidoVenda.FecharQueryListaRecebimentos();
          //UClassPedidoVenda.FinalizarCadastro('CON', 'V');
        end;
      except
        on E: Exception do
        begin
          // Fechar Query Pedido e Recebimentos
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
          UClassPedidoVenda.FecharQueryListaRecebimentos();
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
        end;
      end;
    end
    else
    begin
      try
        //Gerar Todas a boletas
        Application.CreateForm(TFrmManBoletoEmitir, FrmManBoletoEmitir);
        try
          FrmManBoletoEmitir.vValidarConta := False;
          if (FrmManBoletoEmitir.ShowModal = mrOk) then
          begin
            if (FrmManBoletoEmitir.vOpcaoConta = 2) then
              vBoletoConf := FrmManBoletoEmitir.vConta
            else
              vBoletoConf := 0;
          end
          else
            exit;
        finally
          FrmManBoletoEmitir.Release;
        end;

        if (vBoletoConf > 0) then
        begin
          vTemBoleto := False;
          DMCarga.fdqryLISTA_CARGA_ITEM.First;
          while not (DMCarga.fdqryLISTA_CARGA_ITEM.Eof) do
          begin
            if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString <> 'F') then
            begin
              DMCarga.fdqryLISTA_CARGA_ITEM.Next;
              Continue;
            end;

            if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.asInteger > 0) then
            begin
              vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.asInteger, DMCarga.fdtrnsCarga);
              if (vStatusNF <> 'T') and (vStatusNF <> 'E') then
              begin
                DMCarga.fdqryLISTA_CARGA_ITEM.Next;
                Continue;
              end;
            end;
            if (DMCarga.fdqryLISTA_CARGA_ITEMFPG_ESPECIE_MOEDA.AsString = 'BL') then
            begin
              try
                vTemBoleto := True;
                // abrir Query Pedido e Recebimntos
                vAberturaPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
                UClassPedidoVenda.AbrirQuery(vAberturaPedido);
                UClassPedidoVenda.GerarBoletos(vBoletoConf, pImprimirBoleto);

                //Alterado em 16/05/2016 por diego (Tentando resolver problema de boletos na carga)
                // Fechar Query Pedido e Recebimentos
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
                UClassPedidoVenda.FecharQueryListaRecebimentos();
                //UClassPedidoVenda.FinalizarCadastro('CON', 'V');
              except
                on E: Exception do
                begin
                  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
                  UClassPedidoVenda.FecharQueryListaRecebimentos();
                  MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
                end;
              end;
            end;
            DMCarga.fdqryLISTA_CARGA_ITEM.Next;
          end;

          //Imprimir Todas a boletas
          vAberturaConf.pInteger01 := vBoletoConf;
          UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
          UClassBoleto.ConfigurarComponenteACBrBoleto();
          try
            DMCarga.fdqryLISTA_CARGA_ITEM.First;
            while not (DMCarga.fdqryLISTA_CARGA_ITEM.Eof) do
            begin
              if (DMCarga.fdqryLISTA_CARGA_ITEMFPG_ESPECIE_MOEDA.AsString = 'BL') then
              begin

                try
                  // Abrir Query Boletos
                  UClassBoleto.FiltrarQueryListaBoletos(EmptyStr, EmptyStr, EmptyStr, 'VENDA', DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsString, EmptyStr, IntToStr(vBoletoConf), 0, 0);
                  if not(DMBoleto.fdqryLISTA_BOLETO.RecordCount > 0) then
                    raise Exception.Create('Carga não possui boletos a serem impressos para configuração padrão, verifique a configuração de boleto que está sendo utilizada!');
                  UClassCarga.ImprimirBoletosCarga;
                finally
                  UClassBoleto.FecharQueryListaBoletos;
                end;
              end;
              DMCarga.fdqryLISTA_CARGA_ITEM.Next;
            end;

            // Imprimir Boletos Selecionados
            if (vTemBoleto = True) then
            begin
              DMBoleto.ACBrBoleto.Imprimir;
              vTemBoleto := False;
            end
            else
              raise Exception.Create('Não foi possível gerar boleto - VERIFIQUE.');
          finally
            UClassBoleto.FecharQueryConf;
          end;
        end
        else
          raise Exception.Create('Opção não disponível - EM DESENVOLVIMENTO.');
      finally
        // Limpar Boletos
        DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
      end;
    end;
  except
    on E: Exception do
    begin
      // Limpar Boletos
      DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;

end;

procedure EmitirBoletosCarga(var mensagem: string);
var
  vFiltro: String;
  registro: Integer;
  vStatusNF: string;
  vAberturaPedido: TParametro;
begin
  // Abrir Query quebrando pedidos por conta bancaria que deve emitir os boletos
  UClassCarga.AbrirListaBoletoConf(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  try
    if not(DMCarga.fdqryLISTA_BOLETO_CONF.RecordCount > 0) then
      raise Exception.Create('Não existem boletos para serem emitidos.' + sLineBreak +
                             'Verifique se pedidos estão faturados e se possuem formas de pagamento que permita a emissão de boletos.');

    DMCarga.fdqryLISTA_BOLETO_CONF.First;
    while not(DMCarga.fdqryLISTA_BOLETO_CONF.Eof) do
    begin
      // Percorrer Pedidos para emitir os boletos da conta bancaria correta
      vFiltro := DMCarga.fdqryLISTA_CARGA_ITEM.Filter;
      registro :=  DMCarga.fdqryLISTA_CARGA_ITEMCARGI_SEQUENCIA.AsInteger;
      DMCarga.fdqryLISTA_CARGA_ITEM.DisableControls;
      try
        DMCarga.fdqryLISTA_CARGA_ITEM.Filtered := False;
        DMCarga.fdqryLISTA_CARGA_ITEM.Filter := 'pev_status = ''F'' and fpg_boleto_conf = ' + DMCarga.fdqryLISTA_BOLETO_CONFBOLC_ID.AsString ;
        DMCarga.fdqryLISTA_CARGA_ITEM.Filtered := True;
        DMCarga.fdqryLISTA_CARGA_ITEM.First;
        while not(DMCarga.fdqryLISTA_CARGA_ITEM.Eof) do
        begin
          if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.AsInteger > 0) then
          begin
            vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMCarga.fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL.AsInteger, DMCarga.fdtrnsCarga);
            if (vStatusNF <> 'T') then
            begin
              if (mensagem = EmptyStr) then
                mensagem := 'Não foi possível gerar Boletos dos Pedidos vinculados a Notas Fiscais não Transmitidas.' + sLineBreak +
                            'Pedidos: ' + DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsString
              else
                mensagem := mensagem + ', ' + DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsString;
              DMCarga.fdqryLISTA_CARGA_ITEM.Next;
              Continue;
            end;
          end;

          try
            // abrir Query Pedido e Recebimntos
            vAberturaPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
            UClassPedidoVenda.AbrirQuery(vAberturaPedido);
            UClassPedidoVenda.GerarBoletos(DMCarga.fdqryLISTA_BOLETO_CONFBOLC_ID.AsInteger, false);
            //Alterado em 16/05/2016 por diego (Tentando resolver problema de boletos na carga)
            // Fechar Query Pedido e Recebimentos
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
            UClassPedidoVenda.FecharQueryListaRecebimentos();
            //UClassPedidoVenda.FinalizarCadastro('CON', 'V');
          except
            on E: Exception do
            begin
              // Fechar Query Pedido e Recebimentos
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
              UClassPedidoVenda.FecharQueryListaRecebimentos();
              MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
            end;
          end;
          DMCarga.fdqryLISTA_CARGA_ITEM.Next;
        end;
      finally
        DMCarga.fdqryLISTA_CARGA_ITEM.Filtered := False;
        DMCarga.fdqryLISTA_CARGA_ITEM.Filter := vFiltro;
        DMCarga.fdqryLISTA_CARGA_ITEM.Filtered := True;
        DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
        DMCarga.fdqryLISTA_CARGA_ITEM.Locate('cargi_sequencia', registro);
        DMCarga.fdqryLISTA_CARGA_ITEM.EnableControls;
      end;
      UClassBoleto.ImprimirBoletos;
      DMCarga.fdqryLISTA_BOLETO_CONF.Next;
    end;
  finally
    DMCarga.fdqryLISTA_BOLETO_CONF.Close;
  end;
end;

procedure AbrirQueryRecebimentos(pCarga: integer);
begin
  DMCarga.fdqryLISTA_RECEBIMENTO.Close;
  DMCarga.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_RECEBIMENTO.ParamByName('pev_carga').AsInteger   := pCarga;
  DMCarga.fdqryLISTA_RECEBIMENTO.Open;
end;

procedure FecharQueryRecebimentos();
begin
  DMCarga.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure AbrirQueryBorderosRec(pCarga: integer);
begin
  DMCarga.fdqryLISTA_BORDERO_REC.Close;
  DMCarga.fdqryLISTA_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_BORDERO_REC.ParamByName('bdr_id_origem').Asinteger := pCarga;
  DMCarga.fdqryLISTA_BORDERO_REC.Open();
end;

procedure FecharQueryBorderosRec();
begin
  DMCarga.fdqryLISTA_BORDERO_REC.Close;
end;

procedure AbrirQueryChequeRec(pCarga: integer);
begin
  DMCarga.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMCarga.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('bdr_id_origem').Asinteger := pCarga;
  DMCarga.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQueryChequeRec();
begin
  DMCarga.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

procedure AbrirQueryMovCaixa(pCarga: integer);
begin
  DMCarga.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  DMCarga.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_id_origem').AsInteger := pCarga;
  DMCarga.fdqryLISTA_MOVIMENTO_CAIXA.Open();
end;

procedure FecharQueryMovCaixa();
begin
  DMCarga.fdqryLISTA_MOVIMENTO_CAIXA.Close;
end;

procedure AbrirQueryPagamentos(pCarga: Integer);
begin
  DMCarga.fdqryLISTA_PAGAMENTO.Close;
  DMCarga.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_PAGAMENTO.ParamByName('pag_id_origem').AsInteger := pCarga;
  DMCarga.fdqryLISTA_PAGAMENTO.Open();
end;

procedure FecharQueryPagamentos;
begin
  DMCarga.fdqryLISTA_PAGAMENTO.Close;
end;

procedure ImprimirBoletosCarga();
var
  registro: TBookmark;
  vHint: THintWindow;
  vBoleto: TBoleto;
  vAberturaConf: TParametro;
begin
  registro := DMBoleto.fdqryLISTA_BOLETO.GetBookmark;
  DMBoleto.fdqryLISTA_BOLETO.EnableControls;
  try
    DMBoleto.fdqryLISTA_BOLETO.First;
    // Percorrer Boleto e Adicionar os Selecionados
    while not(DMBoleto.fdqryLISTA_BOLETO.Eof) do
    begin
      if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString = 'C') then
      begin
        DMBoleto.fdqryLISTA_BOLETO.Next;
        continue;
      end;
      vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... IMPRIMINDO BOLETOS.', 100);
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
        FreeAndNil(vHint);
      end;
      DMBoleto.fdqryLISTA_BOLETO.Next;
    end;
  finally
    if (Registro <> nil) and (DMBoleto.fdqryLISTA_BOLETO.RecordCount > 0) then
    begin
      DMBoleto.fdqryLISTA_BOLETO.GotoBookmark(Registro);
      DMBoleto.fdqryLISTA_BOLETO.FreeBookmark(Registro);
    end;
  end;
end;

// Notas Fiscais
procedure AbrirQueryNotasFiscais(pCarga: integer);
begin
  DMCarga.fdqryLISTA_NOTA_FISCAL.Close;
  DMCarga.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_carga').AsInteger := pCarga;
  DMCarga.fdqryLISTA_NOTA_FISCAL.Open;
end;

procedure FecharQueryNotasFiscais();
begin
  DMCarga.fdqryLISTA_NOTA_FISCAL.Close;
end;

procedure GerarNFe();
begin
  //Tela de Aguarde
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'GERANDO NF-e', 'G');
  try
    // Preencher NF-e
    UClassNotaFiscalEmitida.PreencherDadosNFe();
    Sleep(1000);
    // Gerar NF-e
    UClassNotaFiscalEmitida.GerarNotaFiscal();
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure ValidarNFe();
begin
  //Tela de Aguarde
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'VALIDANDO NF-e', 'V');
  try
    // Validando NF-e
    UClassNotaFiscalEmitida.ValidarNotaFiscal();
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure AssinarNFe();
begin
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'ASSINANDO NF-e', 'A');
  try
    // Validando NF-e
    UClassNotaFiscalEmitida.AssinarNotaFiscal();
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure TransmitirNFe();
begin
  // Preencher NF-e
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'TRANSMITINDO NF-e', 'A');
  try
    // Transmitindo NF-e
    UClassNotaFiscalEmitida.TransmitirNotaFiscal();
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure EnviarEmailNFe(pDestinatario: string);
begin
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'ENVIANDO NF-e POR EMAIL', 'E');
  try
    // Validando NF-e
    UClassNotaFiscalEmitida.EnviarEmailNFe(pDestinatario);
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure TransmitirNotasFiscais(pEnviarEmail: Boolean);
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vQtdeNotasTransmitidas: Integer;
  vRegistro: TBookmark;
begin
  vQtdeNotasTransmitidas := 0;
  // Gravar e garantir que notas fiscais não estão em edição
  if (DMCarga.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_NOTA_FISCAL.Post;
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;

  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
  vMensagemErro := EmptyStr;
  DMCarga.fdqryLISTA_NOTA_FISCAL.First;
  while not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) do
  begin
    // se já estiver transmitida ou não estiver selecionada não transmite
    if (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'T')
     or (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E')
     or (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C')
     or (DMCarga.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString <> 'S') then
    begin
      DMCarga.fdqryLISTA_NOTA_FISCAL.Next;
      if not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) then
        DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
      Continue;
    end;
    // Abrir Query TB_NOTA_FISCAL
    AberturaNF.pInteger01 := DMCarga.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    UClassNotaFiscalEmitida.IniciarCadastro('NFE', AberturaNF);
    try
      // Gerar
      UClassCarga.GerarNFe();
//      // Assinar
      UClassCarga.AssinarNFe();
//      // Validar
      UClassCarga.ValidarNFe();
      // Transmitir
      UClassCarga.TransmitirNFe();
      vQtdeNotasTransmitidas := vQtdeNotasTransmitidas + 1;
      // Enviar Email
      if (pEnviarEmail) and (DMCarga.fdqryLISTA_NOTA_FISCALCLI_EMAIL.AsString <> EmptyStr) then
        UClassCarga.EnviarEmailNFe(DMCarga.fdqryLISTA_NOTA_FISCALCLI_EMAIL.AsString);
    except
      on E : Exception do
      begin
//        if (vMensagemErro = EmptyStr) then
//          vMensagemErro := 'Notas Fiscais não transmitidas: ' + sLineBreak;
        vMensagemErro := vMensagemErro + 'Nota: ' + DMCarga.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' - ' + E.Message + sLineBreak;
      end;
    end;
    // Fechar Query TB_NOTA_FISCAL
    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');

    DMCarga.fdqryLISTA_NOTA_FISCAL.Next;
    if not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) then
      DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  end;
  DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  if (vMensagemErro <> EmptyStr) then
    MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

  MessageDlg('Notas transmitidas: ' + ifthen((vQtdeNotasTransmitidas > 0), IntToStr(vQtdeNotasTransmitidas), 'Nenhuma'), mtInformation, [mbOk], 0);
end;

procedure EnviarEmailNfeSelecionadas();
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vQtdeNotasEnviadas: Integer;
  vRegistro: TBookmark;
begin
  vQtdeNotasEnviadas := 0;
  // Gravar e garantir que notas fiscais não estão em edição
  if (DMCarga.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_NOTA_FISCAL.Post;
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;

  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
  vMensagemErro := EmptyStr;
  DMCarga.fdqryLISTA_NOTA_FISCAL.First;
  while not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) do
  begin
    // se  não estiver selecionada não ENVIA EMAIL
    if (DMCarga.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString <> 'S')
     or (DMCarga.fdqryLISTA_NOTA_FISCALCLI_EMAIL.AsString = EmptyStr)
     or (
         (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'T') and
         (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'E') and
         (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C')
        )then
    begin
      DMCarga.fdqryLISTA_NOTA_FISCAL.Next;
      if not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) then
        DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
      Continue;
    end;
    // Abrir Query TB_NOTA_FISCAL
    AberturaNF.pInteger01 := DMCarga.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    UClassNotaFiscalEmitida.IniciarCadastro('NFE', AberturaNF);
    try
      // Enviar Email
      UClassCarga.EnviarEmailNFe(DMCarga.fdqryLISTA_NOTA_FISCALCLI_EMAIL.AsString);
      vQtdeNotasEnviadas := vQtdeNotasEnviadas + 1;
    except
      on E : Exception do
      begin
//        if (vMensagemErro = EmptyStr) then
//          vMensagemErro := 'Notas Fiscais não transmitidas: ' + sLineBreak;
        vMensagemErro := vMensagemErro + 'Nota: ' + DMCarga.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' - ' + E.Message + sLineBreak;
      end;
    end;
    // Fechar Query TB_NOTA_FISCAL
    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');

    DMCarga.fdqryLISTA_NOTA_FISCAL.Next;
    if not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) then
      DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  end;
  DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  if (vMensagemErro <> EmptyStr) then
    MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

  MessageDlg('Notas Enviadas: ' + ifthen((vQtdeNotasEnviadas > 0), IntToStr(vQtdeNotasEnviadas), 'Nenhuma'), mtInformation, [mbOk], 0);
end;

procedure ImprimirNfe();
begin
  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
  DMNotaFiscalEmitida.ACBrNFeDANFEFast.MostraPreview := False;
  //Inibido na atualização do acbr do dia 17/01/2019
  //DMNotaFiscalEmitida.ACBrNFeDANFEFast.ShowDialog := False;
  DMCarga.fdqryLISTA_NOTA_FISCAL.DisableControls;
  try
    DMCarga.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      // se já estiver transmitida ou não estiver selecionada não transmite
      if ((DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'T')
       or (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'E')
       or (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C'))
       AND (DMCarga.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString <> 'S') then
      begin
        DMCarga.fdqryLISTA_NOTA_FISCAL.Next;
        Continue;
      end;
      DMNotaFiscalEmitida.ACBrNFeDANFEFast.Cancelada := (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C');
      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
      if (DMCarga.fdqryLISTA_NOTA_FISCALNFE_XML.AsString <> EmptyStr) then
        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(DMCarga.fdqryLISTA_NOTA_FISCALNFE_XML.AsString)
      else
        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromFile(Trim(TGlobal.GetInstance.EmpnCaminhoLOG + DMCarga.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString));
      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Imprimir;

      DMCarga.fdqryLISTA_NOTA_FISCAL.Next;
    end;
  finally
    DMCarga.fdqryLISTA_NOTA_FISCAL.EnableControls;
  end;
  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
end;

procedure VisualizarDANFE();
begin
  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
  DMNotaFiscalEmitida.ACBrNFeDANFEFast.Cancelada := (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C');
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  if (DMCarga.fdqryLISTA_NOTA_FISCALNFE_XML.AsString <> EmptyStr) then
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(DMCarga.fdqryLISTA_NOTA_FISCALNFE_XML.AsString)
  else
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromFile(Trim(TGlobal.GetInstance.EmpnCaminhoLOG + DMCarga.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.asstring));
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Imprimir;
end;

procedure AlterarSelecaoNotasFiscais(pCarga: Integer; pSelecionar: string);
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := DMBase.fdconBase;
    QueryAlterarItens.Transaction := DMCarga.fdtrnsCarga;
    // Exclui todos os itens
    QueryAlterarItens.Close;
    QueryAlterarItens.SQL.Clear;
    QueryAlterarItens.SQL.Add('  update TB_NOTA_FISCAL                     ');
    QueryAlterarItens.SQL.Add('        set NF_SELECIONADO = :NF_SELECIONADO  ');
    QueryAlterarItens.SQL.Add('  where (NF_EMPRESA = :NF_EMPRESA) and        ');
    QueryAlterarItens.SQL.Add('        (NF_CARGA = :NF_CARGA)  ');
    QueryAlterarItens.ParamByName('NF_SELECIONADO').AsString := pSelecionar;
    QueryAlterarItens.ParamByName('NF_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    QueryAlterarItens.ParamByName('NF_CARGA').AsInteger   := pCarga;
    QueryAlterarItens.ExecSQL;
    QueryAlterarItens.Close;
  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

// Acerto de Carga
procedure AbrirQueryValoresReceber(pCarga: integer);
begin
  DMCarga.fdqryVALORES_RECEBER.Close;
  DMCarga.fdqryVALORES_RECEBER.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryVALORES_RECEBER.ParamByName('pev_carga').AsInteger := pCarga;
  DMCarga.fdqryVALORES_RECEBER.Open;
end;

procedure FecharQueryValoresReceber;
begin
  DMCarga.fdqryVALORES_RECEBER.Close;
end;

// Abrir query Pedido
procedure AbrirQueryPedido(pPedido: integer);
begin
  DMCarga.fdqryTB_PEDIDO_VENDA.Close;
  DMCarga.fdqryTB_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryTB_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pPedido;
  DMCarga.fdqryTB_PEDIDO_VENDA.Open;
end;

// Fechar query Pedido
procedure FecharQueryPedido();
begin
  DMCarga.fdqryTB_PEDIDO_VENDA.Close;
end;

procedure AbrirQueryDevolucao(pCarga: integer);
begin
  DMCarga.fdqryLISTA_DEVOLUCAO.Close;
  DMCarga.fdqryLISTA_DEVOLUCAO.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryLISTA_DEVOLUCAO.ParamByName('dev_carga').AsInteger := pCarga;
  DMCarga.fdqryLISTA_DEVOLUCAO.Open();
end;

procedure FecharQueryDevolucao();
begin
  DMCarga.fdqryLISTA_DEVOLUCAO.Close;
end;

procedure CalcFields();
var
  registro: TBookmark;
  registroNF: TBookmark;
begin

  DMCarga.fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency := 0;
  DMCarga.fdqryTB_CARGAFC_QTDE_PEDIDOS.AsCurrency := 0;
  DMCarga.fdqryTB_CARGAFC_VOLUMES.AsCurrency := 0;
  DMCarga.fdqryTB_CARGAFC_METRAGEM.AsCurrency := 0;
  DMCarga.fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency := 0;
  DMCarga.fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency := 0;
  if (DMCarga.fdqryTB_CARGACARG_TIPO.AsString = 'PRODUTOS') then
  begin
    registro := DMCarga.fdqryLISTA_CARGA_PRODUTO.GetBookmark;
    DMCarga.fdqryLISTA_CARGA_PRODUTO.DisableControls;
    try
      DMCarga.fdqryLISTA_CARGA_PRODUTO.First;
      while not(DMCarga.fdqryLISTA_CARGA_PRODUTO.Eof) do
      begin
        //Valor todal da carga
        DMCarga.fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency := (DMCarga.fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency
                                                  + DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_VALOR_TOTAL.AsCurrency);


        //Peso Bruto
        DMCarga.fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency := (DMCarga.fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency
                                                  + (DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_PESO_BRUTO.AsCurrency * DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency));

        //Peso Liquido
        DMCarga.fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency := (DMCarga.fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency
                                                  + (DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_PESO_LIQUIDO.AsCurrency * DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency));

        //Peso Liquido
        DMCarga.fdqryTB_CARGAFC_METRAGEM.AsCurrency := (DMCarga.fdqryTB_CARGAFC_METRAGEM.AsCurrency
                                                  + (DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_METRAGEM.AsCurrency * DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency));

        //Volumes
        DMCarga.fdqryTB_CARGAFC_VOLUMES.AsCurrency := (DMCarga.fdqryTB_CARGAFC_VOLUMES.AsCurrency
                                                  + DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_VOLUMES.AsCurrency);

        DMCarga.fdqryLISTA_CARGA_PRODUTO.Next;
      end;
    finally
      if (Registro <> nil) and (DMCarga.fdqryLISTA_CARGA_PRODUTO.RecordCount > 0) then
      begin
        DMCarga.fdqryLISTA_CARGA_PRODUTO.GotoBookmark(Registro);
        DMCarga.fdqryLISTA_CARGA_PRODUTO.FreeBookmark(Registro);
      end;
      DMCarga.fdqryLISTA_CARGA_PRODUTO.EnableControls;
    end;
  end
  else
  begin
    registro := DMCarga.fdqryLISTA_CARGA_ITEM.GetBookmark;
    DMCarga.fdqryLISTA_CARGA_ITEM.DisableControls;
    try
      DMCarga.fdqryLISTA_CARGA_ITEM.First;
      while not(DMCarga.fdqryLISTA_CARGA_ITEM.Eof) do
      begin
        //Valor todal da carga
        DMCarga.fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency := (DMCarga.fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency
                                                  + DMCarga.fdqryLISTA_CARGA_ITEMPEV_TOTAL_GERAL.AsCurrency);
        //Peso Bruto
        DMCarga.fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency := (DMCarga.fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency
                                                  + DMCarga.fdqryLISTA_CARGA_ITEMPEV_PESO_BRUTO.AsCurrency);

        //Peso Liquido
        DMCarga.fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency := (DMCarga.fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency
                                                  + DMCarga.fdqryLISTA_CARGA_ITEMPEV_PESO_LIQUIDO.AsCurrency);

        //Peso Liquido
        DMCarga.fdqryTB_CARGAFC_METRAGEM.AsCurrency := (DMCarga.fdqryTB_CARGAFC_METRAGEM.AsCurrency
                                                  + DMCarga.fdqryLISTA_CARGA_ITEMPEV_METRAGEM_CUBICA.AsCurrency);

        //Volumes
        DMCarga.fdqryTB_CARGAFC_VOLUMES.AsCurrency := (DMCarga.fdqryTB_CARGAFC_VOLUMES.AsCurrency
                                                  + DMCarga.fdqryLISTA_CARGA_ITEMPEV_VOLUME.AsCurrency);

        DMCarga.fdqryLISTA_CARGA_ITEM.Next;
      end;
    finally
      if (Registro <> nil) and (DMCarga.fdqryLISTA_CARGA_ITEM.RecordCount > 0) then
      begin
        DMCarga.fdqryLISTA_CARGA_ITEM.GotoBookmark(Registro);
        DMCarga.fdqryLISTA_CARGA_ITEM.FreeBookmark(Registro);
      end;
      DMCarga.fdqryLISTA_CARGA_ITEM.EnableControls;
    end;
  end;
  //Quantidade de Pedidos
  if (DMCarga.fdqryLISTA_CARGA_ITEM.Active) then
    DMCarga.fdqryTB_CARGAFC_QTDE_PEDIDOS.AsCurrency := (DMCarga.fdqryLISTA_CARGA_ITEM.RecordCount);

  DMCarga.fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS.AsCurrency := 0;
  DMCarga.fdqryTB_CARGAFC_NOTAS_PENDENTES.AsCurrency := 0;
  registroNF := DMCarga.fdqryLISTA_NOTA_FISCAL.GetBookmark;
  DMCarga.fdqryLISTA_NOTA_FISCAL.DisableControls;
  try
    DMCarga.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMCarga.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      if (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
        DMCarga.fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS.AsInteger := (DMCarga.fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS.AsInteger + 1)
      else
        DMCarga.fdqryTB_CARGAFC_NOTAS_PENDENTES.AsInteger := (DMCarga.fdqryTB_CARGAFC_NOTAS_PENDENTES.AsInteger + 1);

      DMCarga.fdqryLISTA_NOTA_FISCAL.Next;
    end;
  finally
    if (RegistroNF <> nil) and (DMCarga.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
    begin
      DMCarga.fdqryLISTA_NOTA_FISCAL.GotoBookmark(registroNF);
      DMCarga.fdqryLISTA_NOTA_FISCAL.FreeBookmark(registroNF);
    end;
    DMCarga.fdqryLISTA_NOTA_FISCAL.EnableControls;
  end;
end;

procedure CalcularValorCarga(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'F') or (Acao = 'R')) then
  begin
    // Calcular Valor nOTA fISCAL
    UClassCarga.CalcFields();
    // Total
    DMCarga.fdqryTB_CARGACARG_VALOR_TOTAL.AsCurrency       := TGlobal.GetInstance.Arredondar(DMCarga.fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency, 2);
    DMCarga.fdqryTB_CARGACARG_QTDE_PEDIDOS.AsCurrency      := DMCarga.fdqryTB_CARGAFC_QTDE_PEDIDOS.AsCurrency;
    DMCarga.fdqryTB_CARGACARG_VOLUMES.AsCurrency           := TGlobal.GetInstance.Arredondar(DMCarga.fdqryTB_CARGAFC_VOLUMES.AsCurrency, 2);
    DMCarga.fdqryTB_CARGACARG_METRAGEM.AsCurrency          := TGlobal.GetInstance.Arredondar(DMCarga.fdqryTB_CARGAFC_METRAGEM.AsCurrency, 2);
    DMCarga.fdqryTB_CARGACARG_PESO_BRUTO.AsCurrency        := TGlobal.GetInstance.Arredondar(DMCarga.fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency, 2);
    DMCarga.fdqryTB_CARGACARG_PESO_LIQUIDO.AsCurrency      := TGlobal.GetInstance.Arredondar(DMCarga.fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency, 2);
    DMCarga.fdqryTB_CARGACARG_KM_GASTO.AsCurrency          := TGlobal.GetInstance.Arredondar(DMCarga.fdqryTB_CARGACARG_KM_CHEGADA.AsCurrency - DMCarga.fdqryTB_CARGACARG_KM_SAIDA.AsCurrency, 2);

    if (DMCarga.fdqryTB_CARGACARG_KM_GASTO.AsCurrency < 0) then
      DMCarga.fdqryTB_CARGACARG_KM_GASTO.AsCurrency          := 0;

  end;
end;

procedure CalcularLitrosGastos();
begin
  if (DMCarga.fdqryTB_CARGACARG_KM_GASTO.AsCurrency > 0) and (DMCarga.fdqryTB_CARGACARG_LITROS_GASTO.AsCurrency > 0) then
    DMCarga.fdqryTB_CARGACARG_KM_LITRO.AsCurrency      := TGlobal.GetInstance.Arredondar(DMCarga.fdqryTB_CARGACARG_KM_GASTO.AsCurrency / DMCarga.fdqryTB_CARGACARG_LITROS_GASTO.AsCurrency, 2)
  else
    DMCarga.fdqryTB_CARGACARG_KM_LITRO.AsCurrency      := 0;
end;

procedure FiltrarQueryListaCarga(pStatus, pCarga, pPedido, pAjudante, pTipoFrete, pPlaca, pTransportador: string; pEmissaoInicial, pEmissaoFinal, pFatInicial, pFatFinal, pSaidaInicial, pSaidaFinal: TDate);
var
  vSqlPadrao: String;
begin
  // Salvar sql padrao e retorna-la qdo fechar query
  if (vSqlPadrao = EmptyStr) then
    vSqlPadrao := DMCarga.fdqryLISTA_CARGA.SQL.Text;

  DMCarga.fdqryLISTA_CARGA.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCarga.fdqryLISTA_CARGA);
  DMCarga.fdqryLISTA_CARGA.SQL.Clear;
  DMCarga.fdqryLISTA_CARGA.SQL.Add(vSqlPadrao);
  DMCarga.fdqryLISTA_CARGA.SQL.Add('where (tb_carga.carg_empresa = :carg_empresa)');

  if (pStatus <> EmptyStr)then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_status = ' + QuotedStr(pStatus) + ')');

  if (pCarga <> EmptyStr)then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_id = ' + QuotedStr(pCarga) + ')');

  if (pAjudante <> EmptyStr)then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_id = %' + QuotedStr(pAjudante) + '%)');

  if (pTipoFrete <> EmptyStr)then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_tipo_frete = ' + (pTipoFrete) + ')');

  if (pTransportador <> EmptyStr)then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_transportador = ' + (pTransportador) + ')');

  if (pPlaca <> EmptyStr)then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_placa = ' + QuotedStr(pPlaca) + ')');

  if (pEmissaoFinal >= pEmissaoInicial) and (pEmissaoFinal > 0) then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ' ) ');

  if (pFatFinal >= pFatInicial) and (pFatFinal > 0) then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pFatInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pFatFinal) + ' ) ');

  if (pSaidaFinal >= pSaidaInicial) and (pSaidaFinal > 0) then
    DMCarga.fdqryLISTA_CARGA.SQL.Add(' and (tb_carga.carg_dt_saida between ' + TGlobal.GetInstance.DataSQL(pSaidaInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pSaidaFinal) + ' ) ');

  DMCarga.fdqryLISTA_CARGA.SQL.Add('order by tb_carga.carg_id desc');

  DMCarga.fdqryLISTA_CARGA.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMCarga.fdqryLISTA_CARGA.Open();

end;

procedure AtualizaPedidosCarga(pAcao: string);
begin
  DMCarga.fdqryLISTA_CARGA_ITEM.DisableControls;
  try
    DMCarga.fdqryLISTA_CARGA_ITEM.First;
    while not(DMCarga.fdqryLISTA_CARGA_ITEM.Eof) do
    begin
      if ((pAcao = 'I') or (pAcao = 'A'))  then
        UClassPedidoVenda.AtualizarCargaPedido(DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger,
                                               DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger,
                                               DMCarga.fdqryTB_CARGACARG_TIPO_FRETE.AsInteger,
                                               DMCarga.fdqryTB_CARGACARG_ID.AsInteger,
                                               DMCarga.fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger,
                                               'G',
                                               DMCarga.fdqryTB_CARGACARG_PLACA.AsString,
                                               DMCarga.fdqryTB_CARGACARG_UF.AsString,
                                               DMCarga.fdqryTB_CARGACARG_RNTRC.AsString,
                                               DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime,
                                               DMCarga.fdtrnsCarga)
      else
      if ((pAcao = 'C') or (pAcao = 'E')) then
        UClassPedidoVenda.AtualizarCargaPedido(DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger,
                                               DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger,
                                               DMCarga.fdqryTB_CARGACARG_TIPO_FRETE.AsInteger,
                                               0,
                                               0,
                                               'A',
                                               DMCarga.fdqryTB_CARGACARG_PLACA.AsString,
                                               DMCarga.fdqryTB_CARGACARG_UF.AsString,
                                               DMCarga.fdqryTB_CARGACARG_RNTRC.AsString,
                                               DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime,
                                               DMCarga.fdtrnsCarga);


      DMCarga.fdqryLISTA_CARGA_ITEM.Next;
    end;
  finally
    DMCarga.fdqryLISTA_CARGA_ITEM.EnableControls;
  end;

end;

function RetornarStatusCarga(pCarga: Integer; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
  vStatus: string;
  function EncontrarStatusItem(pStatus: string): Integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                                                                         ');
      Query.SQL.Add('     tb_carga_item.cargi_sequencia                                              ');
      Query.SQL.Add(' from tb_carga_item                                                             ');
      Query.SQL.Add('    left outer join tb_pedido_venda on (tb_carga_item.cargi_empresa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedido = tb_pedido_venda.pev_id) ');
      Query.SQL.Add(' where                                                                          ');
      Query.SQL.Add('       (tb_carga_item.cargi_empresa = :cargi_empresa)                           ');
      Query.SQL.Add('    and                                                                         ');
      Query.SQL.Add('       (tb_carga_item.cargi_carga = :cargi_carga)                               ');
      Query.SQL.Add('    and                                                                         ');
      Query.SQL.Add('       (tb_pedido_venda.pev_status <> :Status)                                  ');

      Query.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('cargi_carga').AsInteger := pCarga;
      Query.ParamByName('Status').AsString := pStatus;
      Query.Open();
      Result := Query.RecordCount;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  vStatus := EmptyStr;

  if (EncontrarStatusItem('G') = 0) then
    vStatus := 'A'
  else
  if (EncontrarStatusItem('F') = 0) then
    vStatus := 'F'
  else
  if (vStatus = EmptyStr) then
  begin
    vStatus := 'P';
  end;

  Result := vStatus;
end;

procedure ImprimirCarga(pParametro: TParametro);
var
  vQtdePedidos: Integer;
  procedure IncrementaLinha();
  begin
    if (DMCarga.Linha = 62) then
    begin
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, ' ');
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 95, ' ');
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha + 1, 1, ' ');
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha + 1, 95, ' ');
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha + 2, 1, ' ');
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha + 2, 83, 'CONTINUA -> ');
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha + 2, 95, ' ');
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha + 3, 1, '+---------------------------------------------------------------------------------------------+');
//      DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//      DMCarga.rdprntCarga.Novapagina;
//      DMCarga.rdprntCarga.Imp(9, 02, ' PEDIDO  CLIENTE RAZAO SOCIAL            ENDERECO                FORMA PAGTO           TOTAL ');
//      DMCarga.rdprntCarga.LinhaH(10, 01, 96, 0, false); //Imprime linha separando
    end
    else
      DMCarga.Linha := DMCarga.Linha + 1;
  end;
begin
//  vQtdePedidos := 0;
////  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
//  try
//    UClassCarga.AbrirQueryImpressao(pParametro);
//    // Abrir Query Lista Itens
//    UClassCarga.AbrirQueryImpressaoItens(pParametro);
//    DMCarga.rdprntCarga.Abrir;
//    DMCarga.rdprntCarga.ImpF(3, 02, ' ROMANEIO DE CARGA', [negrito]);
//    DMCarga.rdprntCarga.ImpF(9, 02, 'ORD PEDIDO  NF    CLIENTE RAZAO SOCIAL          ENDERECO            FORMA PAGTO        TOTAL', [negrito]);
//    DMCarga.rdprntCarga.LinhaH(10, 01, 96, 0, false); //Imprime linha separando
//
//    while not (DMCarga.fdqryIMPRIMIR_CARGA_ITEM.Eof) do
//      begin
//        with DMCarga.rdprntCarga do
//        begin
//  //        Imp(DMCarga.Linha, 1, '|');
//          ImpVal(DMCarga.Linha, 02, '00', DMCarga.fdqryIMPRIMIR_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger, []);
//
//          ImpVal(DMCarga.Linha, 05, '######0', DMCarga.fdqryIMPRIMIR_CARGA_ITEMCARGI_PEDIDO.AsInteger, []);
//          ImpVal(DMCarga.Linha, 13, '######', DMCarga.fdqryIMPRIMIR_CARGA_ITEMNF_NUMERO.AsInteger, []);
//  //        Imp(DMPedidoVenda.Linha, 11, '|');
//          ImpVal(DMCarga.Linha, 20, '######0', DMCarga.fdqryIMPRIMIR_CARGA_ITEMPEV_CLIENTE.AsInteger, []);
//          Impf(DMCarga.Linha, 28, Copy(DMCarga.fdqryIMPRIMIR_CARGA_ITEMCLI_RSOCIAL_NOME.AsString, 01, 31), [comp20]);
//  //        Imp(DMPedidoVenda.Linha, 55, '|');
//  //        Imp(DMPedidoVenda.Linha, 68, '|');
//          Impf(DMCarga.Linha, 50, copy(DMCarga.fdqryIMPRIMIR_CARGA_ITEMCLI_ENDERECO.AsString, 1, 31), [comp20]); // Descrição da marca do produto.
//          Impf(DMCarga.Linha, 70, copy(DMCarga.fdqryIMPRIMIR_CARGA_ITEMFPG_DESCRICAO.AsString, 1, 28), [comp20]);
//  //        Imp(DMPedidoVenda.Linha, 75, '|');
//
//  //        Imp(DMPedidoVenda.Linha, 85, '|');
//          ImpVal(DMCarga.Linha, 86, '##,##0.00', DMCarga.fdqryIMPRIMIR_CARGA_ITEMPEV_VALOR_TOTAL.AsCurrency, []);
//  //        Imp(DMCarga.Linha, 95, '|');
//          IncrementaLinha();
//
//          if (pParametro.pString02 = 'S') then
//          begin
//            UClassCarga.AbrirQueryImpressaoItensProd(DMCarga.fdqryIMPRIMIR_CARGA_ITEMCARGI_PEDIDO.AsInteger);
//            try
//              DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//              IncrementaLinha();
//              Impf(DMCarga.Linha, 05, 'CODIGO  DESCRICAO MERCADORIA                                     UN      QTDE      PESO' , [negrito]);
////              IncrementaLinha();
////              DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 05, 90, 0, false); //Imprime linha separando
//              IncrementaLinha();
//              DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.First;
//              while not(DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.Eof) do
//              begin
//                DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 05, '#####0', DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PRODUTO.AsInteger, []);
//                DMCarga.rdprntCarga.ImpF(DMCarga.Linha, 13, DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_DESCRICAO.AsString, [comp20]);
//                DMCarga.rdprntCarga.ImpF(DMCarga.Linha, 70, DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_UN_VENDA.AsString, []);
//                DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 75, '##,##0.000', DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_QUANTIDADE.AsCurrency, []);
//                DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 87, '##0.000', DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PESO_BRUTO.AsCurrency, []);
//                IncrementaLinha;
//                DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.Next;
//              end;
//            finally
//              DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.Close;
//            end;
//            DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//            IncrementaLinha();
//          end;
//        end;
//        vQtdePedidos := vQtdePedidos + 1;
//        DMCarga.fdqryIMPRIMIR_CARGA_ITEM.Next;
//      end;
//      FecharQueryListaItens;
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|---------------------------------------------------------------------------------------------|');
//      DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//      IncrementaLinha();
//      //DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|');
//      //Carga.rdprntCarga.ImpVal(DMCarga.Linha, 14, '###,##0.00', (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_SUB_TOTAL.AsCurrency), []);
//
//      // Se imprimir Valor Total da carga
//      if (pParametro.pString01 = 'S') then
//        DMCarga.rdprntCarga.Imp(DMCarga.Linha, 03, 'QTDE PEDIDOS      VOLUMES     MT.CUBICOS     PESO BRUTO     PESO LIQUIDO     TOTAL DA CARGA  ')
//      else
//        DMCarga.rdprntCarga.Imp(DMCarga.Linha, 03, 'QTDE PEDIDOS      VOLUMES     MT.CUBICOS     PESO BRUTO     PESO LIQUIDO    ');
//      IncrementaLinha;
//      DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 04, '###,###,##0', vQtdePedidos, []);
//      DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 17, '###,###,##0', DMCarga.fdqryIMPRIMIR_CARGACARG_VOLUMES.AsCurrency, []);
//      DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 33, '###,##0.00', DMCarga.fdqryIMPRIMIR_CARGACARG_METRAGEM.AsCurrency, []);
//      DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 48, '###,##0.00', DMCarga.fdqryIMPRIMIR_CARGACARG_PESO_BRUTO.AsCurrency, []);
//      DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 65, '###,##0.00', DMCarga.fdqryIMPRIMIR_CARGACARG_PESO_LIQUIDO.AsCurrency, []);
//      if (pParametro.pString01 = 'S') then
//        DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 80, '###,###,##0.00', DMCarga.fdqryIMPRIMIR_CARGACARG_VALOR_TOTAL.AsCurrency, []);
//
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|---------------------------------------------------------------------------------------------|');
//      DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//      IncrementaLinha();
//
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|---------------------------------------------------------------------------------------------|');
////      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, 'OBSERVACAO: ');
//      //DMCarga.rdprntCarga.Imp(DMCarga.Linha, 95, '|');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_OBSERVACAO.AsString, 01, 90));
//      //DMCarga.rdprntCarga.Imp(DMCarga.Linha, 95, '|');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_OBSERVACAO.AsString, 91, 180));
//      //DMCarga.rdprntCarga.Imp(DMCarga.Linha, 95, '|');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_OBSERVACAO.AsString, 181, 271));
//      //DMCarga.rdprntCarga.Imp(DMCarga.Linha, 95, '|');
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '+---------------------------------------------------------------------------------------------+');
//      DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//      IncrementaLinha();
//      if (DMCarga.Linha > 52) then
//        DMCarga.rdprntCarga.Novapagina;
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Box(DMCarga.Linha, 01, DMCarga.Linha + 13, 36, false);
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '+----------------------------------+ ');
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|                                  | ');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '| BOLETO   :_____________________  | ');
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|                                  |  ');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '| MOEDA    :_____________________  | ');
//      IncrementaLinha;
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|                                  |  ');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '| CHEQUE   :_____________________  | ');
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|                                  |  ');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '| NOTINHA  :_____________________  | ');
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|                                  |  ');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '| CEDULAS  :_____________________  | ');
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '|                                  |  ');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '| TOTAL>>> :_____________________  | ');
//      IncrementaLinha();
////      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 1, '+----------------------------------+ ');
//  finally
////    FreeAndNil(vHint);
//    DMCarga.rdprntCarga.Fechar;
//  end;
end;

procedure ImprimirCargaFast(pParametro: TParametro);
begin
  try
    if FileExists(DMCarga.fdqryCARGA_CONFIGCARGC_ARQUIVO_IMPRESAO.AsString) then
    begin
      UClassCarga.AbrirQueryImpressaoRomaneio(pParametro);
      UClassCarga.AbrirQueryImpressaoPedidos(pParametro);
      UClassCarga.AbrirQueryImpressaoPedidosPgto(pParametro);
      UClassCarga.AbrirQueryImpressaoPedidosResumo(pParametro);

      with DMCarga.frxCarga do
      begin
        // Abro o arquivo para impressão
        Clear;
        LoadFromFile(DMCarga.fdqryCARGA_CONFIGCARGC_ARQUIVO_IMPRESAO.AsString);
        PrintOptions.PrintMode := pmDefault;
        variables['vNomeEmpresa']:= TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                    TGlobal.GetInstance.EmpEndereco + ', ' +
                                    TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                    TGlobal.GetInstance.CidNome     + ' - ' +
                                    TGlobal.GetInstance.EstSigla    + ' - ' +
                                    TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                    TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
        ShowReport();
      end;
    end
    else
    begin
      MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',  mtError, [mbOK], 0);
    end;
  finally
    UClassCarga.FecharQueryImpressao;
  end;
end;

//procedure ImprimirCarregamentoCarga(pParametro: TParametro);
//var
//  vQtdePedidos: Integer;
//  vGrupo: string;
//  procedure IncrementaLinha();
//  begin
//    if (DMCarga.Linha = 62) then
//    begin
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha + 2, 83, 'CONTINUA -> ');
//      DMCarga.rdprntCarga.LinhaH(DMCarga.Linha + 3, 01, 96, 0, false); //Imprime linha separando
//      DMCarga.rdprntCarga.Novapagina;
//      DMCarga.rdprntCarga.Imp(9, 02, ' QUANT      QT CONF   UN   DESCRICAO MERCADORIA                                        CODIGO  ');
//      DMCarga.rdprntCarga.LinhaH(10, 01, 96, 0, false); //Imprime linha separando
//    end
//    else
//      DMCarga.Linha := DMCarga.Linha + 1;
//  end;
//begin
//  vQtdePedidos := 0;
////  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
//  try
//    UClassCarga.AbrirQueryImpressao(pParametro);
//    // Abrir Query Lista Itens
//    UClassCarga.AbrirQueryImpressaoProdutos(pParametro);
//
//    DMCarga.rdprntCarga.Abrir;
//    DMCarga.rdprntCarga.Imp(3, 02, ' ROMANEIO DE CARREGAMENTO');
//    DMCarga.rdprntCarga.Imp(9, 02, ' QUANT      QT CONF   UN   DESCRICAO MERCADORIA                           CODIGO  LOCALIZACAO');
//
//    DMCarga.rdprntCarga.LinhaH(10, 01, 96, 0, false); //Imprime linha separando
//
//    while not (DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOS.Eof) do
//    begin
//      with DMCarga.rdprntCarga do
//      begin
//        if (vGrupo <> DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSPGRU_DESCRICAO.AsString) then
//        begin
//          if (vGrupo = EmptyStr) then
//          begin
//            vGrupo := DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSPGRU_DESCRICAO.AsString;
//            DMCarga.rdprntCarga.Impf(DMCarga.Linha, 3, 'GRUPO: ' + vGrupo, [negrito]);
//            IncrementaLinha();
//          end
//          else
//          begin
//            vGrupo := DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSPGRU_DESCRICAO.AsString;
//            if (DMCarga.Linha > 11) then
//            begin
//              DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//              IncrementaLinha();
//            end;
//            DMCarga.rdprntCarga.Impf(DMCarga.Linha, 3, 'GRUPO: ' + vGrupo, [negrito]);
//            IncrementaLinha();
//          end;
//        end;
//        ImpVal(DMCarga.Linha, 02, '##,###.###', DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSQUANTIDADE.AsCurrency, []);
//        Impf(DMCarga.Linha, 14, '________', []);
//        Impf(DMCarga.Linha, 24, copy(DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_UN_VENDA.AsString, 1, 3), []);
//        Impf(DMCarga.Linha, 29, copy(DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_DESCRICAO.AsString, 1, 40), []);
//        ImpVal(DMCarga.Linha, 74, '#######0', DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_PRODUTO.AsInteger, []);
//        Impf(DMCarga.Linha, 84, copy(DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOSPRD_LOCAL.AsString, 1, 15), []);
//        IncrementaLinha();
//      end;
//      vQtdePedidos := vQtdePedidos + 1;
//      DMCarga.fdqryIMPRIMIR_CARGA_PRODUTOS.Next;
//    end;
//
//    DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//    IncrementaLinha();
//    DMCarga.rdprntCarga.Imp(DMCarga.Linha, 03, 'QTDE PRODUTOS          VOLUMES         MT.CUBICOS         PESO BRUTO         PESO LIQUIDO    ');
//    IncrementaLinha;
//    DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 04, '###,###,##0', vQtdePedidos, []);
//    DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 22, '###,###,##0', DMCarga.fdqryIMPRIMIR_CARGACARG_VOLUMES.AsCurrency, []);
//    DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 42, '###,##0.00', DMCarga.fdqryIMPRIMIR_CARGACARG_METRAGEM.AsCurrency, []);
//    DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 61, '###,##0.00', DMCarga.fdqryIMPRIMIR_CARGACARG_PESO_BRUTO.AsCurrency, []);
//    DMCarga.rdprntCarga.ImpVal(DMCarga.Linha, 82, '###,##0.00', DMCarga.fdqryIMPRIMIR_CARGACARG_PESO_LIQUIDO.AsCurrency, []);
//    IncrementaLinha();
//    DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//    IncrementaLinha();
//
//    if (DMCarga.fdqryIMPRIMIR_CARGACARG_OBSERVACAO.AsString <> EmptyStr) then
//    begin
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, 'OBSERVACAO: ');
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_OBSERVACAO.AsString, 01, 90));
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_OBSERVACAO.AsString, 91, 180));
//      IncrementaLinha();
//      DMCarga.rdprntCarga.Imp(DMCarga.Linha, 2, Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_OBSERVACAO.AsString, 181, 271));
//      IncrementaLinha();
//      DMCarga.rdprntCarga.LinhaH(DMCarga.Linha, 01, 96, 0, false); //Imprime linha separando
//    end;
//    IncrementaLinha();
//    IncrementaLinha();
//    DMCarga.rdprntCarga.Impf(DMCarga.Linha, 2, ' ASS CONFERENTE :____________________________________________________ ', [negrito]);
//    IncrementaLinha();
//  finally
//    DMCarga.rdprntCarga.Fechar;
//  end;
//end;

procedure AbrirQueryImpressao(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMCarga.fdqryIMPRIMIR_CARGA.Close;
  DMCarga.fdqryIMPRIMIR_CARGA.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA.ParamByName('carg_id').AsInteger := pAbertura.pInteger01;
  DMCarga.fdqryIMPRIMIR_CARGA.Open;
end;

procedure AbrirQueryImpressaoRomaneio(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.ParamByName('carg_id').AsInteger := pAbertura.pInteger01;
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.Open;
end;

procedure AbrirQueryImpressaoItens(pAberturaItem: TParametro);
begin
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM.ParamByName('cargi_carga').AsInteger := pAberturaItem.pInteger01;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM.Open();
end;

procedure AbrirQueryImpressaoItensProd(pPedidoVenda: integer);
begin
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.ParamByName('pevi_pedido_venda').AsInteger := pPedidoVenda;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PROD.Open();
end;

procedure AbrirQueryImpressaoResumoProdutos(pAbertura: TParametro; pSemGrade: Boolean);
var
  sqlPadrao: string;
begin
  if (pSemGrade = False) then
  begin
    DMCarga.fdqryIMPRIMIR_RESUMO_PRODUTOS.Close;
    DMCarga.fdqryIMPRIMIR_RESUMO_PRODUTOS.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMCarga.fdqryIMPRIMIR_RESUMO_PRODUTOS.ParamByName('pev_carga').AsInteger    := pAbertura.pInteger01;
    DMCarga.fdqryIMPRIMIR_RESUMO_PRODUTOS.Open();
  end
  else
  begin
    DMCarga.fdqryImprimir_Resumo_SemGrade.Close;
    DMCarga.fdqryImprimir_Resumo_SemGrade.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMCarga.fdqryImprimir_Resumo_SemGrade.ParamByName('pev_carga').AsInteger    := pAbertura.pInteger01;
    DMCarga.fdqryImprimir_Resumo_SemGrade.Open();
  end;
end;

procedure AbrirQueryImpressaoItemPedidoCarga(pAberturaItem: TParametro);
begin
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PED.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PED.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PED.ParamByName('pev_carga').AsInteger    := pAberturaItem.pInteger01;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM_PED.Open();
end;
procedure AbrirQueryImpressaoPedidos(pAberturaItem: TParametro);
begin
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.ParamByName('cargi_carga').AsInteger := pAberturaItem.pInteger01;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.Open();
end;

procedure AbrirQueryImpressaoPedidosPgto(pAberturaItem: TParametro);
begin
  DMCarga.fdqryIMPRIMIR_CARGA_PGTO.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_PGTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_PGTO.ParamByName('cargi_carga').AsInteger := pAberturaItem.pInteger01;
  DMCarga.fdqryIMPRIMIR_CARGA_PGTO.Open();
end;

procedure AbrirQueryImpressaoPedidosResumo(pAberturaItem: TParametro);
begin
  DMCarga.fdqryIMPRIMIR_CARGA_RESUMO.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_RESUMO.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_RESUMO.ParamByName('cargi_carga').AsInteger := pAberturaItem.pInteger01;
  DMCarga.fdqryIMPRIMIR_CARGA_RESUMO.Open();
end;

procedure FecharQueryImpressao;
begin
  DMCarga.fdqryIMPRIMIR_CARGA.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_ITEM.Close;
  DMCarga.fdqryIMPRIMIR_RESUMO_PRODUTOS.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_RESUMO.Close;
end;

procedure FecharQueryRelCarregamento;
begin
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_PRODUTO.Close;
end;

// Mapa
//procedure ExibirRota(GMDir: TGMDirection);
//var
//  Tmp: string;
//  WP: TWaypoint;
//begin
//
////  Tmp := ExtractFilePath(ParamStr(0));
////  DMCarga.GMHeatmap.LoadFromCSV(0, 1, Tmp + 'maps\heapmap.csv', ';', True, True);
//  GMDir.DirectionsRequest.Origin.Address := 'tocantins mg';
//  GMDir.DirectionsRequest.Destination.Address := 'rio pomba mg';
//
////  DMCarga.fdqryLISTA_CARGA_ITEM.First;
////  DMCarga.GMDirection.DirectionsRequest.Origin.Address := DMCarga.fdqryLISTA_CARGA_ITEMCLI_ENDERECO.AsString + ',' + DMCarga.fdqryLISTA_CARGA_ITEMCID_NOME.AsString + ' ' + DMCarga.fdqryLISTA_CARGA_ITEMEST_SIGLA.AsString;
////  while not(DMCarga.fdqryLISTA_CARGA_ITEM.Eof) do
////  begin
////    WP := DMCarga.GMDirection.AddWaypoint;
////    WP.Location.Address := 'pirauba mg';//DMCarga.fdqryLISTA_CARGA_ITEMCLI_ENDERECO.AsString + ',' + DMCarga.fdqryLISTA_CARGA_ITEMCID_NOME.AsString + ' ' + DMCarga.fdqryLISTA_CARGA_ITEMEST_SIGLA.AsString;
////    WP.Location.LatLng.Lat := WP.Location.LatLng.StringToReal(WPF.eLat.Text);
////    WP.Location.LatLng.Lng := WP.Location.LatLng.StringToReal(WPF.eLng.Text);
////    WP.StopOver := True;
////    WP.Title := DMCarga.fdqryLISTA_CARGA_ITEMCLI_RSOCIAL_NOME.AsString;
//
////      lbWaypoints.ItemIndex := lbWaypoints.Items.Add(WP.Title);
////    DMCarga.fdqryLISTA_CARGA_ITEM.Next;
////  end;
////  DMCarga.GMDirection.DirectionsRequest.Destination.Address := DMCarga.fdqryLISTA_CARGA_ITEMCLI_ENDERECO.AsString + ',' + DMCarga.fdqryLISTA_CARGA_ITEMCID_NOME.AsString + ' ' + DMCarga.fdqryLISTA_CARGA_ITEMEST_SIGLA.AsString;
//
//  GMDir.Execute;
//end;

procedure AbrirQueryRelCarregamento(pCarga: Integer);
begin
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.ParamByName('carg_id').AsInteger := pCarga;
  DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.Open;

  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.ParamByName('cargi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.ParamByName('cargi_carga').AsInteger := pCarga;
  DMCarga.fdqryIMPRIMIR_CARGA_PEDIDOS.Open;

  DMCarga.fdqryIMPRIMIR_CARGA_PRODUTO.Close;
  DMCarga.fdqryIMPRIMIR_CARGA_PRODUTO.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCarga.fdqryIMPRIMIR_CARGA_PRODUTO.ParamByName('pev_carga').AsInteger := pCarga;
  DMCarga.fdqryIMPRIMIR_CARGA_PRODUTO.Open;
end;

// Impressoes da Carga
// Impressão Fast
procedure AbrirQueryImpressaoPedidoMestreCargaFast(pPedido, pCarga: Integer; pAjuste: Currency = -1);
var
  sqlPadrao: string;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
  vSqlPadraoBol := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryImprime_Pedido_Mestre);
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Clear;
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(vSqlPadraoBol);

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('where ((tb_pedido_venda.pev_empresa = :pev_empresa)');

  if (pCarga = 0)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_id = ' + IntToStr(pPedido) + ' ) ')
  else
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_carga = '+ IntToStr(pCarga) + ' ) ');

  if (pAjuste > -1)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_ajuste = '+ CurrToStr(pAjuste) + ' ) ');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('  )                                           ');

  if (pCarga = 0)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' order by tb_pedido_venda.pev_id              ')
  else
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' order by tb_pedido_venda.pev_carga_ordem     ');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Open;
end;

procedure ImprimeCargaPedidoFast(pPedido, pCarga: integer; pAjuste: Currency = -1);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  try
    //Abrir configuração dos pedidos
    UClassPedidoVenda.AbrirQueryConf;

    //Preencher os dados da tabela
    UClassCarga.PreencherDadosTabelaCarga(pPedido, pCarga, pAjuste);

    if (pCarga > 0) then
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
    else
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

    // Ordenar conforme configuração
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_GRUPO; PI_DESCRICAO'
    else
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_SEQUENCIA'
    else
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_DESCRICAO';

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
      begin
        // Abro o arquivo para impressão
        DMPedidoVenda.frxPedido.Clear;
        DMPedidoVenda.frxPedido.LoadFromFile(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString);
        DMPedidoVenda.frxPedido.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPedidoVenda.frxPedido.variables['vEndereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
        DMPedidoVenda.frxPedido.variables['vCidade'] := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
        DMPedidoVenda.frxPedido.variables['vCep'] := QuotedStr(TGlobal.GetInstance.EmpCep);
        DMPedidoVenda.frxPedido.variables['vBairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
        DMPedidoVenda.frxPedido.variables['vTelefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
        DMPedidoVenda.frxPedido.ShowReport();
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure PreencherDadosTabelaCarga(pPedido, pCarga: integer; pAjuste: Currency = -1);
begin
  // Memory Table Capa
  DMPedidoVenda.fdmPedidoCapa.Open;
  DMPedidoVenda.fdmPedidoCapa.EmptyDataSet;
  // Memory Table Itens
  DMPedidoVenda.fdmPedidoItens.Open;
  DMPedidoVenda.fdmPedidoItens.EmptyDataSet;
  // Memory Table Financeiro
  DMPedidoVenda.fdmPedidoFinanceiro.Open;
  DMPedidoVenda.fdmPedidoFinanceiro.EmptyDataSet;
  try
    UClassCarga.AbrirQueryImpressaoPedidoMestreCargaFast(pPedido, pCarga, pAjuste);

    if (DMPedidoVenda.fdqryImprime_Pedido_Mestre.RecordCount > 0) then
    begin

      while not(DMPedidoVenda.fdqryImprime_Pedido_Mestre.Eof) do
      begin

        if (pCarga > 0) then
          DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
        else
          DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

        DMPedidoVenda.fdmPedidoCapa.Insert;

        DMPedidoVenda.fdqryPedidoCapaPC_FILTRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsString;

        DMPedidoVenda.fdqryPedidoCapaPC_NUMERO.AsInteger            := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NUMERO_NOTA.AsInteger       := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_NOTA_FISCAL.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_DT_VENDA.AsDateTime         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_EMISSAO.AsDateTime;
        DMPedidoVenda.fdqryPedidoCapaPC_DT_FATURADO.AsDateTime      := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO.AsDateTime;
        DMPedidoVenda.fdqryPedidoCapaPC_DT_PEDIDO.AsDateTime        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_EMISSAO.AsDateTime;
        DMPedidoVenda.fdqryPedidoCapaPC_USUARIO.AsString            := DMPedidoVenda.fdqryImprime_Pedido_MestreUSU_NOME.AsString;

        DMPedidoVenda.fdqryPedidoCapaPC_CLIENTE.AsInteger           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CLIENTE.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NOME_CLIENTE.AsString       := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_FANTASIA.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_FANTASIA_APELIDO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_TELEFONE.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TELEFONE.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_ENDERECO.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_ENDERECO.AsString + ' ' +
                                                                 DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_NUMERO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_BAIRRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_BAIRRO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_CIDADE.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreCID_NOME.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_ESTADO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreEST_SIGLA.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_CEP.AsString                := TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CEP.AsString);

        DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CODIGO.AsInteger      :=  0;
        if (DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA.AsInteger > 0) then
        begin
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CODIGO.AsInteger  := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA.AsInteger;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_ENDERECO.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_ENDERECO.AsString + ' ' +
                                                               DMPedidoVenda.fdqryImprime_Pedido_MestreEND_NUMERO.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_BAIRRO.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_BAIRRO.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CIDADE.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CID_NOME.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_ESTADO.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_EST_SIGLA.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CEP.AsString      := TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CEP.AsString);
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CNPJ.AsString     := TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CNPJ.AsString);
        end;

        if (DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA.AsString = 'F') then
        DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CPF', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString)
        else
        DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString);

        DMPedidoVenda.fdqryPedidoCapaPC_IE_CI.AsString              := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_IE_RG.AsString;

        DMPedidoVenda.fdqryPedidoCapaPC_VENDEDOR.AsInteger          := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VENDEDOR.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NOME_VENDEDOR.AsString      := DMPedidoVenda.fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_NUMERO_PED_VEND.AsInteger   := DMPedidoVenda.fdqryImprime_Pedido_MestreRECP_ID.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_CARGA.AsInteger             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CARGA.AsInteger;
        DMPedidoVenda.fdmPedidoCapaPC_CARGA_ORDEM.AsInteger         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CARGA_ORDEM.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_TRANSPORTADOR.AsInteger     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NOME_TRANSPORTADOR.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME.AsString;

        case DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TIPO_FRETE.AsInteger of
          0 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'EMITENTE';
          1 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'DESTINATARIO';
          2 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'TERCEIROS';
          3 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'SEM FRETE';
        end;

        DMPedidoVenda.fdqryPedidoCapaPC_FORMA_PGTO.AsInteger        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_FORMA_PAGAMENTO.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_DESC_FORMA_PGTO.AsString    := DMPedidoVenda.fdqryImprime_Pedido_MestreFPG_DESCRICAO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_AJUSTE.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_AJUSTE.AsCurrency;
        DMPedidoVenda.fdmPedidoCapaPC_PARCELAS.AsString             := UClassPedidoVenda.RetornarDescricaoParcelas(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);

        DMPedidoVenda.fdqryPedidoCapaPC_PESO.AsCurrency             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_PESO_BRUTO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_PESO_LIQUIDO.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_PESO_LIQUIDO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_QTDE_ITENS.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_QTDE_ITENS.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VOLUME.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VOLUME.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_ACRESCIMO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_DESCONTO.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_DESCONTO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_PRODUTOS.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_SUB_TOTAL.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_TOTAL.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_TOTAL.AsCurrency;

        DMPedidoVenda.fdmPedidoCapaPC_VALOR_IPI.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_IPI.AsCurrency;
        DMPedidoVenda.fdmPedidoCapaPC_VALOR_ST.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_ST.AsCurrency;
        DMPedidoVenda.fdmPedidoCapaPC_TOTAL_GERAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TOTAL_GERAL.AsCurrency;

        DMPedidoVenda.fdqryPedidoCapaPC_OBSERVACAO.AsString         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_OBSERVACAO.AsString;
        DMPedidoVenda.fdmPedidoCapa.Post;

        UClassPedidoVenda.AbrirQueryImpressaoPedidoFinanceiroFast(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);

        DMPedidoVenda.fdqryImprime_Pedido_Financeiro.First;
        if (DMPedidoVenda.fdqryImprime_Pedido_Financeiro.RecordCount > 0) then
        begin
          while not(DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Eof) do
          begin

            DMPedidoVenda.fdmPedidoFinanceiro.Insert;

              DMPedidoVenda.fdqryPedidoFinanceiroPF_FILTRO.AsString          := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsString;
              DMPedidoVenda.fdqryPedidoFinanceiroPF_DOCUMENTO.AsString       := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroREC_DOCUMENTO.AsString;
              DMPedidoVenda.fdqryPedidoFinanceiroPF_VLR_DOCUMENTO.AsCurrency := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroVALOR_DOCUMENTO.AsCurrency;
              DMPedidoVenda.fdqryPedidoFinanceiroPF_DT_VENCIMENTO.AsDateTime := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroREC_DT_VENCIMENTO.AsDateTime;

            DMPedidoVenda.fdmPedidoFinanceiro.Post;

            DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Next;
          end;
        end;

        UClassPedidoVenda.AbrirQueryImpressaoPedidoDetalheFast(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);

        if (DMPedidoVenda.fdqryImprime_Pedido_Detalhe.RecordCount > 0) then
        begin
          while not(DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Eof) do
          begin

            DMPedidoVenda.fdmPedidoItens.Insert;
            DMPedidoVenda.fdqryPedidoItensPI_FILTRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsString;

            DMPedidoVenda.fdqryPedidoItensPI_SEQUENCIA.AsInteger       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsInteger;
            DMPedidoVenda.fdqryPedidoItensPI_PRODUTO.AsInteger         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsInteger;
            DMPedidoVenda.fdqryPedidoItensPI_DESCRICAO.AsString        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_DESCRICAO.AsString;
            DMPedidoVenda.fdqryPedidoItensPI_UNIDADE.AsString          := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_UN_VENDA.AsString;
            DMPedidoVenda.fdqryPedidoItensPI_DESC_UNIDADE.AsString     := DMPedidoVenda.fdqryImprime_Pedido_DetalheUN_DESCRICAO.AsString;
            DMPedidoVenda.fdqryPedidoItensPI_QTDE.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE.AsCurrency;
            DMPedidoVenda.fdqryPedidoItensPI_UNITARIO.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_UNITARIO.AsCurrency;
            DMPedidoVenda.fdqryPedidoItensPI_VLR_ITEM.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_TOTAL.AsCurrency;
            DMPedidoVenda.fdqryPedidoItensPI_SUB_TOTAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SUB_TOTAL.AsCurrency;
            DMPedidoVenda.fdqryPedidoItensPI_VLR_DESCONTO.AsCurrency   := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_DESCONTO.AsCurrency;
            DMPedidoVenda.fdqryPedidoItensPI_VLR_ACRESCIMO.AsCurrency  := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_ACRESCIMO.AsCurrency;
            DMPedidoVenda.fdqryPedidoItensPI_MARCA.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePMAR_DESCRICAO.AsString;
            DMPedidoVenda.fdqryPedidoItensPI_GRUPO.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePGRU_DESCRICAO.AsString;
            DMPedidoVenda.fdqryPedidoItensPI_VOLUME.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VOLUME_ITEM.AsCurrency;
            DMPedidoVenda.fdqryPedidoItensPI_VOLUME.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VOLUME_ITEM.AsCurrency;

            DMPedidoVenda.fdmPedidoItensPI_VALOR_IPI.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_IPI_VALOR.AsCurrency;
            DMPedidoVenda.fdmPedidoItensPI_ALIQ_IPI.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_IPI_ALIQ.AsCurrency;
            DMPedidoVenda.fdmPedidoItensPI_VALOR_ICMS.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_VALOR.AsCurrency;
            DMPedidoVenda.fdmPedidoItensPI_ALIQ_ICMS.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_ALIQ.AsCurrency;
            DMPedidoVenda.fdmPedidoItensPI_VALOR_ST.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_ST_VALOR.AsCurrency;
            DMPedidoVenda.fdmPedidoItensPI_TOTAL_GERAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_TOTAL_GERAL.AsCurrency;

            DMPedidoVenda.fdmPedidoItens.Post;

            DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Next;
          end;
        end;

        DMPedidoVenda.fdqryImprime_Pedido_Mestre.Next;
      end;
    end;

  finally
    FreeAndNil(vHint);
  end;
end;

procedure ImprimePedidoCarregamentoCarga(pPedido, pCarga: integer; pAjuste: Currency = -1);
begin
  try
    //Preencher os dados da tabela
    UClassCarga.PreencherDadosTabelaCarga(pPedido, pCarga, pAjuste);

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    if (pCarga > 0) then
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
    else
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

    if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
    begin
      // Abro o arquivo para impressão
      DMPedidoVenda.frxCarregamento.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxCarregamento.PrepareReport();
      DMPedidoVenda.frxCarregamento.ShowReport();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure ImprimePedidoRomaneioCarga(pPedido, pCarga: integer; pAjuste: Currency = -1);
begin
  try
    //Preencher os dados da tabela
    UClassCarga.PreencherDadosTabelaCarga(pPedido, pCarga, pAjuste);

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    if (pCarga > 0) then
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
    else
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

    if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
    begin
      // Abro o arquivo para impressão
      DMPedidoVenda.frxRomaneio.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxRomaneio.PrepareReport();
      DMPedidoVenda.frxRomaneio.ShowReport();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

// Resumo Produtos Carga
procedure ImprimirResumoProduto(pCarga: Integer; pSemGrade: Boolean);
var
  pAbertura: TParametro;
begin
  try
    //Acerto de carga
    pAbertura.pInteger01 := pCarga;
    UClassCarga.AbrirQueryImpressaoRomaneio(pAbertura);
    UClassCarga.AbrirQueryImpressaoResumoProdutos(pAbertura, pSemGrade);

    if (pSemGrade = false) then
    begin
      DMCarga.frxResumoProdutos.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      if FileExists(TGlobal.GetInstance.EmpnGeralLogo) then
        DMCarga.frxResumoProdutos.variables['vLogoMarca'] := QuotedStr(TGlobal.GetInstance.EmpnGeralLogo)
      else
        DMCarga.frxResumoProdutos.variables['vLogoMarca'] := QuotedStr('');
      DMCarga.frxResumoProdutos.PrepareReport();
      DMCarga.frxResumoProdutos.ShowReport();
    end
    else
    begin
      DMCarga.frxResumoSemGrade.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      if FileExists(TGlobal.GetInstance.EmpnGeralLogo) then
        DMCarga.frxResumoSemGrade.variables['vLogoMarca'] := QuotedStr(TGlobal.GetInstance.EmpnGeralLogo)
      else
        DMCarga.frxResumoSemGrade.variables['vLogoMarca'] := QuotedStr('');
      DMCarga.frxResumoSemGrade.PrepareReport();
      DMCarga.frxResumoSemGrade.ShowReport();
    end;
  finally
    DMCarga.fdqryIMPRIMIR_CARGA_ROMANEIO.Close;
    DMCarga.fdqryIMPRIMIR_RESUMO_PRODUTOS.Close;
  end;
end;

procedure AbrirQueryPedidoVendaEtiquetasCarga(pPedido, pCarga: Integer);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Close;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Clear;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add(' select                                                                                            ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_pedido_venda,                                                       ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     coalesce(tb_pedido_venda.pev_cod_ped_cliente, 0) as pev_cod_ped_cliente,                      ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     coalesce(tb_nota_fiscal.nf_numero, 0) as pev_nota_fiscal,                                     ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_quantidade,                                                         ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta,                                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta_cx,                                             ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_fator_conversao,                                                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_volume,                                                             ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_volume_item,                                                        ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                  ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_cidade.cid_nome,                                                                           ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_estado.est_sigla,                                                                          ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_descricao,                                                                     ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_qtde_caixa,                                                                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_volume,                                                                        ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_fator_volume,                                                                  ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda.pev_dt_emissao,                                                               ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     coalesce(tb_colaborador.col_apelido, ''NAO IDENTIFICADO'') as col_apelido,                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras              ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :pevi_empresa)                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_pedido_venda_item.pevi_produto)           ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('      ) as pevi_cod_barras                                                                         ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add(' from tb_pedido_venda_item                                                                         ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fiscal = tb_nota_fiscal.nf_id) and tb_nota_fiscal.nf_entrada_saida = ''S''   ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_ordem_producao on (tb_pedido_venda_item.pevi_empresa = tb_ordem_producao.op_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_ordem_producao.op_id_origem) and ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    (tb_pedido_venda_item.pevi_sequencia = tb_ordem_producao.op_seq_origem) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_cliente = tb_cliente.cli_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)         ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)          ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_colaborador on (tb_ordem_producao.op_colaborador = tb_colaborador.col_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add(' where                                                             ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  (                                                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)           ');

  if (pPedido > 0) then
  begin
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  and                                                              ');
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda) ');
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  end;

  if (pCarga > 0) then
  begin
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  and                                                              ');
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (tb_pedido_venda.pev_carga = :pev_carga) ');
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pev_carga').AsInteger := pCarga;
  end;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  )                                                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  order by tb_pedido_venda_item.pevi_sequencia                     ');

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Open();
end;

procedure AbrirQueryPedidoVendaEtiquetasCargaA4(pPedido, pCarga: Integer);
begin
  DMPedidoVenda.fdqryEtiquetasGrade.Close;
  DMPedidoVenda.fdqryEtiquetasGrade.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryEtiquetasGrade.ParamByName('pev_carga').AsInteger := pCarga;
  DMPedidoVenda.fdqryEtiquetasGrade.Open();
end;

procedure ImprimirPedidosCarga(pPedido, pCarga: integer);
begin
  try
    try
      //Abrir tabela de configuração dos pedidos
      UClassCarga.ImprimeCargaPedidoFast(pPedido, pCarga);
    finally
      //Fechar as tabelas
      DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
      DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Close;
      DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Close;
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure ImprimirRomaneioCarga(pPedido, pCarga: integer);
begin
  try
    try
      UClassCarga.ImprimePedidoRomaneioCarga(pPedido, pCarga);
    finally
      //Fechar as tabelas
      DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
      DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Close;
      DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure ImprimirCarregamentoCarga(pPedido, pCarga: integer);
begin
  try
    try
      UClassCarga.ImprimePedidoCarregamentoCarga(pPedido, pCarga);
    finally
      //Fechar as tabelas
      DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
      DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Close;
      DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

end.
