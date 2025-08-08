unit UClassOrcamento;

interface

uses UClassGlobal, UDMBase, db, FireDAC.Comp.Client, System.SysUtils, UClassProduto, Vcl.Forms, System.IniFiles, ACBrECF, ACBrDevice, ACBrBal,
     Controls, System.StrUtils, ACBrPosPrinter, Vcl.Dialogs, frxClass, frxPrinter;

Type
  TRecComissao = record
  vPercComissao, vValorComissao : Currency;
End;

procedure AbrirQueryLista(pECF: Integer);
procedure FecharQueryLista();
procedure AbrirQuery(pAbertura: TParametro);
procedure FiltrarQueryOrcamento(pStatus, pCodigo, pCliente, pProduto: string; pDataInicial, pDataFinal: TDate);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
procedure CalcularOrcamento();
procedure CarregarConfiguracaoECF();
procedure CarregarConfiguracaoBalanca();
procedure AbrirQueryECF(pECF: Integer);
procedure FecharQueryECF();
procedure AtualizarQuery(pOrcamento : Integer);
procedure MudarStatusOrcamento(pStatus: String);
procedure AcrescimoDescontoOrcamento(pAcresDesc, pIndicador: string; pValor: Currency);
procedure IncluirSuprimentoSagria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
Function VerificaSeProdutoFracionado(pECF: Integer; pUnidade: string): Integer;

//Pesquisa Produto
procedure AbrirQueryPesquisaProduto();
procedure FecharQueryPesquisaProduto();
procedure PesquisarProduto(pValor: String);

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUN();
procedure FecharQueryPesquisaConvUN();

//Pesquisa Cliente
procedure AbrirQueryPesquisaCliente();
procedure FecharQueryPesquisaCliente();
procedure PesquisarCliente(pValor: String);

// ITEM
procedure AbrirQueryListaItem(pAbertura: TParametro);
procedure FecharQueryListaItem();
function SequencialOrcamentoItem(pOrcamento: Integer): Integer;
procedure IncluirOrcamentoItem(pObjProduto: TProduto; pQtde: Currency; pProdutoDigitado: string);
function CalculaComissao(pOrcamento : Integer) : TRecComissao;
procedure ExcluirOrcamentoItem(pOrcamento, pSequencia: integer);
procedure CancelarItem();
procedure AcrescimoDescontoOrcamentoItem(pAcresDesc, pIndicador: string; pValor: Currency);
procedure AlteraValorProdutoOrcamentoItem(pValor : Currency);
procedure MovimentarEstoqueItem(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);
procedure CancelarMovimentacaoEstoque(pAcao : string);
procedure FiltrarQueryItens(pValor: string);
procedure LimparQueryItens();
procedure CalcularDescontoTotalOrcamento(pTipo: string; pValor: Currency);
procedure CalcularAcrescimoTotalOrcamento(pTipo: string; pValor: Currency);
procedure RateiaDescontoItem(pOrcamento: Integer; pValor : Currency);
procedure RateiaAcrescimoItem(pOrcamento: Integer; pValor : Currency);
function RetornarValorAplicarDesc(pOrcamento: Integer): Currency;

// Finalizar
procedure AbrirFormasPagto();
function ProximaParcela(pOrcamento: Integer): Integer;
procedure IncluirOrcamentoParcela(pEspecie: string; pValor: Currency);
procedure GerarFinanceiro(pPercComissao: Currency);
procedure AbrirQueryListaParcelas(pOrcamento: integer);
procedure FecharQueryListaParcelas();
procedure ExcluirOrcamentoParcelas(pOrcamento: Integer);
procedure CancelarFinalizacao();
procedure AbrirQueryListaRecebimentos(pOrcamento: integer);
procedure FecharQueryListaRecebimentos();
procedure AbrirQueryListaCheques(pOrcamento: integer);
procedure FecharQueryListaCheques();
procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency);
procedure GerarFinanceiroCartaoCredito(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency);
procedure CancelarFinanceiroPrazo();
procedure BaixaEstoqueOrcamento(pOrcamento : Integer);

// Permissoes ECF
procedure AbrirQueryPermissoes(pSenha: String);
procedure FecharQueryPermissoes();

// Impressao
procedure AbrirQueryImpressao(pOrcamento: Integer);
procedure AbrirQueryImpressaoItens(pOrcamento: Integer);
procedure AbrirQueryImpressaoItensFast(pOrcamento: Integer; pOrdem: string);
procedure AbrirQueryImpressaoPromissoriasFast(pRecebimento, pIdOrigem: Integer);
procedure AbrirQueryImpressaoPromissoriasA4(pOrcamento: Integer);
procedure ImprimirOrcamento(pOrcamento: integer);
procedure ImprimirOrcamentoPosPrinter(pOrcamento: integer);
procedure ImprimirPromissoriasRazao(pOrcamento: Integer);

procedure ImprimirPromissorias(pOrcamento: integer);
procedure ImprimirPromissoriasPosPrinter(pOrcamento: integer);
procedure ImprimeOrcamentoA4(pOrcamento : integer);
procedure ImprimirPromissoriasA4(pOrcamento: integer);
procedure ImprimirSuprimentoSangria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
function ImprimirLegendaProduto(pStatus: string): string;
function CarregarConfiguracaoPosPrinter : Boolean;

procedure AbrirQueryImpPromissoria(pOrcamento: integer);
procedure FecharQueryImpPromissoria();
procedure AbrirQueryValorAbertoCliente(pIdCliente : Integer);
procedure FecharQueryValorAbertoCliente;

procedure LeConfiguracaoOrcamento;
procedure ImprimirTicketOrcamento(pOrcamento: Integer; pPerguntar: Boolean);
procedure GerarTicket(pOrcamento: Integer; pPerguntar: Boolean);

procedure AbrirGaveta;
function VerificarPermissao(pPermissao: string): Boolean;

// Exportar Orcamento
procedure IniciarExportar(pAbertura: TParametro);
procedure AbrirQueryExportarItens(pOrcamento: integer);
procedure FecharQueryExportarItens();
procedure FinalizarExportar(pBotao: string);
procedure AlterarSelecaoItens(pImportar: string);
procedure CalcularValorExportado();

//Mostrar mensagem
procedure MostrarMensagem(pMensagem: string);

var
  // Querys para Lançar a Auditoria
  QryAnterior, QryNovo: TFDQuery;
  vLinha: Integer;
  vImpOrdem, vImpPreview, vImpImpressora, vImpArquivo, vImpPromissoria, vImpTipo, vImpAoGravar, vImpSanSup, vImpNomeEmpresa: string;
  vModImpressao: string;

implementation

uses UDMOrcamento, UClassAuditoria, UClassRecebimento, UClassRegistroUtilizado,
  UFrmOrcamentoLiberaAcao, UClassChequeRecebido, UFrmProdutoNaoCadastrado,
  UClassNaturezaOperacao;

procedure AbrirQueryLista(pECF: Integer);
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_ORCAMENTO.ParamByName('orc_dt_emissao').AsDate := getDate;
  DMOrcamento.fdqryLISTA_ORCAMENTO.ParamByName('orc_ecf').AsInteger := pECF;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Open;
end;

procedure FecharQueryLista();
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO.Close;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.Commit;
end;

procedure AtualizarQuery(pOrcamento : Integer);
begin
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_id').AsInteger := pOrcamento;
  DMOrcamento.fdqryTB_ORCAMENTO.Open;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // AbrirQuery Itens
  UClassOrcamento.AbrirQueryListaItem(pAbertura);
  // Abrir query Parcelas
  UClassOrcamento.AbrirQueryListaParcelas(pAbertura.pInteger01);

  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryTB_ORCAMENTO.Open;
end;

procedure FiltrarQueryOrcamento(pStatus, pCodigo, pCliente, pProduto: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_ORCAMENTO);
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Clear;
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' where (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  //Status venda
  if (pStatus <> EmptyStr) then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(pStatus) + ')' );

  if (pCodigo <> EmptyStr) then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_id = ' + (pCodigo) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial))  then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Cliente
  if (pCliente <> EmptyStr) then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_cliente = ' + QuotedStr(pCliente) + ')' );

  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_id in (select tb_orcamento_item.orci_orcamento                                               ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                   from tb_orcamento_item                                                                 ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                   where                                                                                     ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                     (tb_orcamento_item.orci_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                     and                                                                                     ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                     (tb_orcamento_item.orci_produto = ' + pProduto + ')                                  ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                )                                                                                            ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('     )                                                                                                                       ');
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' order by tb_orcamento.orc_id desc');
  DMOrcamento.fdqryLISTA_ORCAMENTO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMOrcamento.fdtrnsOrcamento.StartTransaction;
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassOrcamento.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOrcamento.fdqryTB_ORCAMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrcamento.fdqryTB_ORCAMENTOORC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ORCAMENTO');

    // 4 - Preecher os campos chave
    DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString    := pAbertura.pString01; // Se Orçamento ou Venda.
    DMOrcamento.fdqryTB_ORCAMENTOORC_ECF.AsInteger              := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger          := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DT_EMISSAO.AsDateTime      := getDate;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime   := getNow;
    DMOrcamento.fdqryTB_ORCAMENTOORC_USUARIO.AsInteger          := TGlobal.GetInstance.UsuId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString            := 'D';
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency     := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency  := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency       := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency     := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency      := 0;
    // Preencher Financeiro
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELA.AsCurrency   := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Post;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    UClassRegistroUtilizado.IncluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString, Acao);
    // 6 - Colocar o dataset em modo de edição
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassOrcamento.AbrirQuery(pAbertura);
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrcamento.fdtrnsOrcamento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrcamento.fdqryTB_ORCAMENTO.SQL.Text;
    QryAnterior.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrcamento.AbrirQuery(pAbertura);
  end
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGrupoID := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
    vGrupoNome := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      // Mudar Orçamento para caixa que está fechando
      if (Acao = 'A') and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'F') then
      begin
        if not(DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
          DMOrcamento.fdqryTB_ORCAMENTO.Edit;
        DMOrcamento.fdqryTB_ORCAMENTOORC_ECF.AsInteger := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
      end;

      if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_ORCAMENTO.Post;

      if (DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_NOTA_SERIE_D.Post;

      //Calcular Comissão
      UClassOrcamento.CalculaComissao(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

      if (Acao <> 'V') then
      begin
        if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'D') then
          UClassOrcamento.ImprimirTicketOrcamento(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, False);
      end;
    end
    else
    if (Acao = 'C') then
    begin
      // Excluir Pedido de venda
      // Excluir Recebimentos Gerados para Gerar novamente
      UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
      UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
      UClassNotaSerieD.ExcluirNotaSerieD(DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsInteger, DMOrcamento.fdtrnsOrcamento);
      UClassOrcamento.CancelarMovimentacaoEstoque(Acao);
      DMOrcamento.fdqryTB_ORCAMENTO.Edit;
        DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := 'C';
        DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsString := EmptyStr;
        DMOrcamento.fdqryTB_ORCAMENTOORC_NF_DATA.AsString := EmptyStr;
      DMOrcamento.fdqryTB_ORCAMENTO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMOrcamento.fdqryTB_ORCAMENTO;
      UClassAuditoria.AuditarQuery('TB_ORCAMENTO', 'ORCAMENTO', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMOrcamento.fdtrnsOrcamento, TGlobal.GetInstance.UsuId);
    end;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMOrcamento.fdqryTB_ORCAMENTO.Active)) then
        Exit;
      // Excluir Recebimentos Gerados para Gerar novamente
      UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
      UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
      // Excluir Estoque
      UClassProduto.ExcluirMovimentacaoEstoque('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0, DMOrcamento.fdtrnsOrcamento);
      // Excluir Pedido de venda
      UClassOrcamento.ExcluirorcamentoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0);
      DMOrcamento.fdqryTB_ORCAMENTO.Delete;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.Commit;
    end
    else
    begin
      if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_ORCAMENTO.Cancel;
      if (DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_NOTA_SERIE_D.Cancel;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.Rollback;
    end;
  end;
  // Excluir Resgistro da tabela dos utilizados
  UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString);
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.Close;
  UClassOrcamento.FecharQueryListaItem;
  UClassOrcamento.FecharQueryListaParcelas;
  UClassOrcamento.FecharQueryListaREcebimentos();
  UClassOrcamento.FecharQueryListaCheques();
//  if (DMOrcamento.fdtrnsOrcamento.Active) then
//    DMOrcamento.fdtrnsOrcamento.Commit;
end;

procedure CalcularOrcamento();
begin
  // Calcular Valor total do orcamento.
  DMOrcamento.fdqryTB_ORCAMENTO.OnCalcFields(DMOrcamento.fdqryTB_ORCAMENTO);
  // Total
  DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency  := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency  := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency       := DMOrcamento.fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_ITENS.AsInteger         := DMOrcamento.fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency     := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency      := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency, 2);
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency     := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency, 2);
end;

procedure CarregarConfiguracaoECF();
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vECF: Integer;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\ConfiguraORC.Ini';
  if not FileExists(vCaminhoINI) then
    Exit;
  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    vECF := vArquivoINI.ReadInteger ('ECF', 'Ecf_ID', vECF);
    UClassOrcamento.AbrirQueryECF(vECF);
    if not(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger > 0) then
    begin
      UClassOrcamento.FecharQueryECF;
      Exit;
    end;
    UClassOrcamento.CarregarConfiguracaoBalanca();
  finally
    FreeAndNil(vArquivoINI);
  end;
end;

procedure CarregarConfiguracaoBalanca();
begin
  {Se houver conexão aberta, Fecha a conexão}
  if (DMOrcamento.ECFBuscaPeso.Ativo) then
    DMOrcamento.ECFBuscaPeso.Desativar;
  {Configura porta de comunicação}
  if (DMOrcamento.fdqryTB_ECFECF_BAL_MODELO.AsInteger > 0) then
  begin
    DMOrcamento.ECFBuscaPeso.Modelo           := TACBrBALModelo(DMOrcamento.fdqryTB_ECFECF_BAL_MODELO.AsInteger);
    DMOrcamento.ECFBuscaPeso.Device.HandShake := TACBrHandShake(DMOrcamento.fdqryTB_ECFECF_BAL_HANDSHAKE.AsInteger);
    DMOrcamento.ECFBuscaPeso.Device.Parity    := TACBrSerialParity(DMOrcamento.fdqryTB_ECFECF_BAL_PARITY.AsInteger);
    DMOrcamento.ECFBuscaPeso.Device.Stop      := TACBrSerialStop(DMOrcamento.fdqryTB_ECFECF_BAL_STOP.AsInteger);
    DMOrcamento.ECFBuscaPeso.Device.Data      := DMOrcamento.fdqryTB_ECFECF_BAL_DATA.AsInteger;
    DMOrcamento.ECFBuscaPeso.Device.Baud      := DMOrcamento.fdqryTB_ECFECF_BAL_VELOCIDADE.AsInteger;
    DMOrcamento.ECFBuscaPeso.Device.Porta     := DMOrcamento.fdqryTB_ECFECF_BAL_PORTA.AsString;
    DMOrcamento.ECFBuscaPeso.MonitorarBalanca := (DMOrcamento.fdqryTB_ECFECF_BAL_MONITORAR.AsString = 'S');
  end;
end;

procedure AbrirQueryECF(pECF: Integer);
begin
  DMOrcamento.fdqryTB_ECF.Close;
  DMOrcamento.fdqryTB_ECF.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ECF.ParamByName('ecf_id').AsInteger := pECF;
  DMOrcamento.fdqryTB_ECF.Open();
end;

procedure FecharQueryECF();
begin
  DMOrcamento.fdqryTB_ECF.Close;
end;

procedure MudarStatusOrcamento(pStatus: String);
begin
  if not(DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;

  DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := pStatus;
  // 5 - Aplicar um commit não cíclico
  DMOrcamento.fdqryTB_ORCAMENTO.Post;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  // Voltar query para Edição
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;
end;

function RetornarValorAplicarDesc(pOrcamento: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(sum(tb_orcamento_item.orci_valor_total), 0) as valor_total                 ');
    Query.SQL.Add(' from tb_orcamento_item                                                                     ');
    Query.SQL.Add('    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) ');
    Query.SQL.Add('                              and (tb_orcamento_item.orci_produto = tb_produto.prd_id)      ');
    Query.SQL.Add(' where                                                                                      ');
    Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                                     ');
    Query.SQL.Add('    and                                                                                     ');
    Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                 ');
    Query.SQL.Add('    and                                                                                     ');
    Query.SQL.Add('    (                                                                                       ');
    Query.SQL.Add('       (tb_orcamento_item.orci_status = ''A'')                                              ');
    // PREÇO ALTERADO TB APLICA DESCONTO
    Query.SQL.Add('      or (tb_orcamento_item.orci_status = ''L'')                                            ');

    Query.SQL.Add('    )                                                                                       ');
    Query.ParamByName('orci_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    Result :=  TGlobal.GetInstance.Arredondar(Query.FieldByName('valor_total').AsCurrency, 2);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AcrescimoDescontoOrcamento(pAcresDesc, pIndicador: string; pValor: Currency);
begin
  // Toda vez antes de Calcular Desconto e acrescimodeve calcular primeiro com ZERO para zerar os descontos
  UClassorcamento.RateiaDescontoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0);
  UClassorcamento.RateiaAcrescimoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;

  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := 0;
  DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := 0;
  UClassOrcamento.CalcularOrcamento;

  if (pAcresDesc = 'A') then
  begin
    DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO.AsString := pIndicador;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar(pValor, 2);
    UclassOrcamento.CalcularAcrescimoTotalOrcamento(pIndicador, pValor);
  end
  else
  if (pAcresDesc = 'D') then
  begin
    DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO.AsString := pIndicador;
    if (pIndicador = '%') then
      DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger) * pValor / 100), 2)
    else
      DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar(pValor, 2);

    UclassOrcamento.CalcularDescontoTotalOrcamento(pIndicador, pValor);
  end;

  UClassOrcamento.CalcularOrcamento;
end;

procedure CalcularDescontoTotalOrcamento(pTipo: string; pValor: Currency);
var
  vPorcentagem: Currency; // guarda desconto em porcentagem para aplicar nos itens
  vValorDesconto: Currency; // Armazenar Valor total de desconto que deve ser aplicado;
  vValorDiferencaDesconto: Currency; //Vai receber a diferença entre o desconto digitado e o que o sistema calculou

  procedure AplicarDiferencaDesconto(pValorDesc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrcamento.fdtrnsOrcamento;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update tb_orcamento_item set                                                                                                 ');
      Query.SQL.Add('    tb_orcamento_item.orci_desconto_rateado = (coalesce(tb_orcamento_item.orci_desconto_rateado,0) + :Valor),                  ');
      Query.SQL.Add('    tb_orcamento_item.orci_valor_total = (tb_orcamento_item.orci_valor_total - :Valor)                                         ');
      Query.SQL.Add('  where                                                                                                                        ');
      Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa) and                                                                    ');
      Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento) and                                                                ');
      Query.SQL.Add('       (tb_orcamento_item.orci_sequencial in (select first 1 MAIOR_ITEM.orci_sequencial FROM tb_orcamento_item as MAIOR_ITEM      ');
      Query.SQL.Add('                                                where                                                                          ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_EMPRESA = :ORCI_EMPRESA) and                                ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and                            ');
      Query.SQL.Add('                                                  (                                                                            ');
      Query.SQL.Add('                                                   (MAIOR_ITEM.ORCI_STATUS = ''A'')                                            ');
      // PREÇO ALTERADO TB APLICA DESCONTO
      Query.SQL.Add('                                                   OR (MAIOR_ITEM.ORCI_STATUS = ''L'')                                      ');

      Query.SQL.Add('                                                  )                                                                            ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.orci_sub_total desc ))    ');

      Query.ParamByName('Valor').AsCurrency         := pValorDesc;
      Query.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('ORCI_ORCAMENTO').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  if (pTipo = '$') then
  begin
     // Encontrar porcentagem equivalente ao valor de desconto informado
     // pValor esta para PorcentagemDescnonto assim como TotalOrcamento  esta para  100%
     vPorcentagem := ((pValor * 100) / (RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)));
     vValorDesconto := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := TGlobal.GetInstance.Arredondar(((RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)) * pValor) / 100, 2);
  end
  else
  if (pTipo = 'T') then
  begin
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency  - pValor;
    // Encontrar porcentagem equivalente ao valor de desconto informado
    // pValor       esta para  PorcentagemDescnonto  assim como
    // TotalOrçamento  esta para  100%
     vPorcentagem := ((vValorDesconto * 100) / (RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)));
  end;

  // Calcular Total Orçamento
  UClassOrcamento.RateiaDescontoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, vPorcentagem);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  UClassOrcamento.CalcularOrcamento;

  vValorDiferencaDesconto := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferencaDesconto := (vValorDesconto - DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaDesconto <> 0) then
  begin
    AplicarDiferencaDesconto(vValorDiferencaDesconto);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    UClassOrcamento.CalcularOrcamento;
  end;
end;

procedure CalcularAcrescimoTotalOrcamento(pTipo: string; pValor: Currency);
var
  vPorcentagem: Currency;
  vValorAcrescimo: Currency;
  vValorDiferenca: Currency;
  procedure AplicarDiferencaAcrescimo(pValorAcresc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrcamento.fdtrnsOrcamento;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update tb_orcamento_item set                                                                                                 ');
      Query.SQL.Add('    tb_orcamento_item.orci_acrescimo_rateado = (coalesce(tb_orcamento_item.orci_acrescimo_rateado,0) + :Valor),                  ');
      Query.SQL.Add('    tb_orcamento_item.orci_valor_total = (tb_orcamento_item.orci_valor_total + :Valor)                                         ');
      Query.SQL.Add('  where                                                                                                                        ');
      Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa) and                                                                    ');
      Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento) and                                                                ');
      Query.SQL.Add('       (tb_orcamento_item.orci_sequencial in (select first 1 MAIOR_ITEM.orci_sequencial FROM tb_orcamento_item as MAIOR_ITEM      ');
      Query.SQL.Add('                                                where                                                                          ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_EMPRESA = :ORCI_EMPRESA) and                                ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and                            ');
      Query.SQL.Add('                                                  (                                                                            ');
      Query.SQL.Add('                                                   (MAIOR_ITEM.ORCI_STATUS = ''A'')                                            ');
      // PREÇO ALTERADO TB APLICA DESCONTO
      Query.SQL.Add('                                                   OR (MAIOR_ITEM.ORCI_STATUS = ''L'')                                      ');

      Query.SQL.Add('                                                  )                                                                            ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.orci_sub_total  ))    ');

      Query.ParamByName('Valor').AsCurrency         := pValorAcresc;
      Query.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('ORCI_ORCAMENTO').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  if (pTipo = '$') then
  begin
    // Encontrar porcentagem equivalente ao valor de Acrescimo informado
     vPorcentagem := ((pValor * 100) / (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency));
     vValorAcrescimo := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    vValorAcrescimo := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency * vPorcentagem / 100);
  end
  else
  if (pTipo = 'T') then
  begin
    vValorAcrescimo := pValor - DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency;
    vPorcentagem := ((vValorAcrescimo * 100) / DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency);
  end;
  // Calcular Total Orçamento
  UClassOrcamento.RateiaAcrescimoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, vPorcentagem);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  UClassOrcamento.CalcularOrcamento;

  vValorDiferenca := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferenca := (vValorAcrescimo - DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferenca <> 0) then
  begin
    AplicarDiferencaAcrescimo(vValorDiferenca);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    UClassOrcamento.CalcularOrcamento;
  end;
end;

procedure RateiaDescontoItem(pOrcamento: Integer; pValor : Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio := TFDQuery.Create(nil);
  try
    QueryRateio.Connection := DMBase.fdconBase;
    QueryRateio.Transaction := DMOrcamento.fdtrnsOrcamento;
    QueryRateio.Close;
    QueryRateio.SQL.Clear;
    QueryRateio.SQL.Add('  update tb_orcamento_item set                                                                                                                                                                               ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_desconto_rateado = round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) * cast(:Desc as numeric(15, 4))), 2), ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_valor_total = ((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) -                                                ');
    QueryRateio.SQL.Add('                                          round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) *  cast(:Desc as numeric(15, 4))), 2))  ');
    QueryRateio.SQL.Add('  where                                                                                                                                                                                                      ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                                                                                         ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                                                                                     ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
    QueryRateio.SQL.Add('  (                                                                                                                                                                                                          ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_status = ''A'')                                                                                                                                                                  ');
    // PREÇO ALTERADO TB APLICA DESCONTO
    QueryRateio.SQL.Add('   or (tb_orcamento_item.orci_status = ''L'')                                                                                                                                                              ');

    QueryRateio.SQL.Add('  )                                                                                                                                                                                                          ');
    QueryRateio.ParamByName('Desc').AsCurrency          := (pValor / 100);
    QueryRateio.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    QueryRateio.ParamByName('ORCI_ORCAMENTO').AsInteger := pOrcamento;
    QueryRateio.ExecSQL;
  finally
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    QueryRateio.Close;
    FreeAndNil(QueryRateio);
  end;
end;

procedure RateiaAcrescimoItem(pOrcamento: Integer; pValor : Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio := TFDQuery.Create(nil);
  try
    QueryRateio.Connection := DMBase.fdconBase;
    QueryRateio.Transaction := DMOrcamento.fdtrnsOrcamento;
    QueryRateio.Close;
    QueryRateio.SQL.Clear;
    QueryRateio.SQL.Add('  update tb_orcamento_item set                                                                                                                                                                               ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_acrescimo_rateado = round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) * cast(:Acres as numeric(15, 4))), 2), ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_valor_total = ((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) +                                                ');
    QueryRateio.SQL.Add('                                          round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) *  cast(:Acres as numeric(15, 4))), 2))  ');
    QueryRateio.SQL.Add('  where                                                                                                                                                                                                      ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                                                                                         ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                                                                                     ');
//    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
//    QueryRateio.SQL.Add('  (                                                                                                                                                                                                          ');
//    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_status = ''A'')                                                                                                                                                                  ');
//    // PREÇO ALTERADO TB APLICA DESCONTO
//    QueryRateio.SQL.Add('   or (tb_orcamento_item.orci_status = ''L'')                                                                                                                                                              ');
//
//    QueryRateio.SQL.Add('  )                                                                                                                                                                                                          ');
    QueryRateio.ParamByName('Acres').AsCurrency          := (pValor / 100);
    QueryRateio.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    QueryRateio.ParamByName('ORCI_ORCAMENTO').AsInteger := pOrcamento;
    QueryRateio.ExecSQL;
  finally
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    QueryRateio.Close;
    FreeAndNil(QueryRateio);
  end;
end;

procedure IncluirSuprimentoSagria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_ORCAMENTO_SAN_SUP (ORCS_EMPRESA,           ');
    Query.SQL.Add('                                    ORCS_ECF,              ');
    Query.SQL.Add('                                    ORCS_ID,               ');
    Query.SQL.Add('                                    ORCS_TIPO,             ');
    Query.SQL.Add('                                    ORCS_DT_EMISSAO,       ');
    Query.SQL.Add('                                    ORCS_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                    ORCS_ESPECIE_MOEDA,    ');
    Query.SQL.Add('                                    ORCS_VALOR,            ');
    Query.SQL.Add('                                    ORCS_USUARIO,          ');
    Query.SQL.Add('                                    ORCS_OBS,              ');
    Query.SQL.Add('                                    ORCS_STATUS)           ');
    Query.SQL.Add('                           values (:ORCS_EMPRESA,          ');
    Query.SQL.Add('                                   :ORCS_ECF,              ');
    Query.SQL.Add('                                   :ORCS_ID,               ');
    Query.SQL.Add('                                   :ORCS_TIPO,             ');
    Query.SQL.Add('                                   :ORCS_DT_EMISSAO,       ');
    Query.SQL.Add('                                   :ORCS_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                   :ORCS_ESPECIE_MOEDA,    ');
    Query.SQL.Add('                                   :ORCS_VALOR,            ');
    Query.SQL.Add('                                   :ORCS_USUARIO,          ');
    Query.SQL.Add('                                   :ORCS_OBS,              ');
    Query.SQL.Add('                                   :ORCS_STATUS)           ');
    Query.ParamByName('ORCS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCS_ECF').AsInteger              := pECF;
    Query.ParamByName('ORCS_ID').AsInteger               := TGlobal.GetInstance.proximoID('TB_ORCAMENTO_SAN_SUP');
    Query.ParamByName('ORCS_TIPO').AsString              := pTipo;
    Query.ParamByName('ORCS_DT_EMISSAO').AsDate          := getDate;
    Query.ParamByName('ORCS_DT_LANCAMENTO').AsDateTime   := getNow;
    Query.ParamByName('ORCS_ESPECIE_MOEDA').AsString     := pEspecieMoeda;
    Query.ParamByName('ORCS_VALOR').AsCurrency           := pValor;
    Query.ParamByName('ORCS_USUARIO').AsInteger          := TGlobal.GetInstance.UsuId;
    Query.ParamByName('ORCS_OBS').AsString               := pObservacao;
    Query.ParamByName('ORCS_STATUS').AsString            := 'A';
    Query.ExecSQL;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisaProduto();
begin
  DMOrcamento.fdqryPESQUISA_PRODUTO.Close;
  DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString;
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency;
  end
  else
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
  end;
  DMOrcamento.fdqryPESQUISA_PRODUTO.Open();
end;

procedure FecharQueryPesquisaProduto();
begin
  DMOrcamento.fdqryPESQUISA_PRODUTO.Close;
end;

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUN();
begin
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.Close;
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_produto').AsInteger := DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.Open();
end;

procedure FecharQueryPesquisaConvUN();
begin
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.Close;
end;

procedure PesquisarProduto(pValor: String);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryPESQUISA_PRODUTO.Close;
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Clear;

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('select                                                                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (case :Tabela_preco when ''A'' then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('                        when ''D'' then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('                        else Cast(tb_produto.prd_preco_venda as Numeric(15,2))                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto,             ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq                                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and ((tb_produto.prd_descricao like ' + QuotedStr('%' + pValor + '%') + ')                                                                                         ');

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  or (tb_produto.prd_id like ' + QuotedStr('%' + pValor + '%') + ')                                                                                            ' );

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' or ((select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      from tb_prod_codigo_barras                                                                                                                                ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      where                                                                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr('%' + pValor + '%') + '))                                                              ');

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString;
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency;
  end
  else
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
  end;
  DMOrcamento.fdqryPESQUISA_PRODUTO.Open();
end;

procedure AbrirQueryPesquisaCliente();
begin
  DMOrcamento.fdqryPESQUISA_CLIENTE.Close;
  DMOrcamento.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryPESQUISA_CLIENTE.Open();
end;

procedure FecharQueryPesquisaCliente();
begin
  DMOrcamento.fdqryPESQUISA_CLIENTE.Close;
end;

procedure PesquisarCliente(pValor: String);
begin
  DMOrcamento.fdqryPESQUISA_CLIENTE.Filtered := False;
  if pValor <> EmptyStr then
  begin
    DMOrcamento.fdqryPESQUISA_CLIENTE.Filter :=  ' cli_rsocial_nome like ' + QuotedStr('%' + pValor + '%') +
                                                   ' or cli_fantasia_apelido like ' + QuotedStr('%' + pValor + '%') +
                                                   ' or cli_cnpj_cpf like ' + QuotedStr('%' + pValor + '%') +
                                                   ' or cli_id like ' + QuotedStr('%' + pValor + '%');
    DMOrcamento.fdqryPESQUISA_CLIENTE.Filtered := True;
  end;
end;

// Item
procedure AbrirQueryListaItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := False;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Open;
end;

procedure FecharQueryListaItem();
begin
  // Abrir Query para manutenção de Orcamento
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Close;
end;

function SequencialOrcamentoItem(pOrcamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_orcamento_item.orci_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_orcamento_item                                                    ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_orcamento_item.orci_empresa = :orci_empresa) and                    ');
    Query.SQL.Add('  (tb_orcamento_item.orci_orcamento = :orci_orcamento) ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirOrcamentoItem(pObjProduto: TProduto; pQtde: Currency; pProdutoDigitado: string);
var
  Query: TFDQuery;
  vSeqItem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_ORCAMENTO_ITEM (ORCI_EMPRESA,                ');
    Query.SQL.Add('                               ORCI_ORCAMENTO,              ');
    Query.SQL.Add('                               ORCI_SEQUENCIAL,             ');
    Query.SQL.Add('                               ORCI_PRODUTO,                ');
    Query.SQL.Add('                               ORCI_OBS_ITEM,               ');
    Query.SQL.Add('                               ORCI_UNIDADE,                ');
    Query.SQL.Add('                               ORCI_QUANTIDADE,             ');
    Query.SQL.Add('                               ORCI_VOLUMES,                ');
    Query.SQL.Add('                               ORCI_VALOR_UNITARIO,         ');
    Query.SQL.Add('                               ORCI_VALOR_UNITARIO_PRODUTO, ');
    Query.SQL.Add('                               ORCI_STATUS,                 ');
    Query.SQL.Add('                               ORCI_SUB_TOTAL,              ');
    Query.SQL.Add('                               ORCI_VALOR_TOTAL,            ');
    Query.SQL.Add('                               ORCI_VALOR_DESCONTO,         ');
    Query.SQL.Add('                               ORCI_VALOR_ACRESCIMO,        ');
    Query.SQL.Add('                               ORCI_TRIBUTACAO,             ');
    Query.SQL.Add('                               ORCI_ALIQUOTA,               ');
    Query.SQL.Add('                               ORCI_FATOR_CONVERSAO,        ');
    Query.SQL.Add('                               ORCI_QTDE_CONVERSAO,         ');
    Query.SQL.Add('                               ORCI_QTDE_ESTOQUE,           ');
    Query.SQL.Add('                               ORCI_PRODUTO_DIGITADO,       ');
    Query.SQL.Add('                               ORCI_COMISSAO)               ');
    Query.SQL.Add('                      values (:ORCI_EMPRESA,                ');
    Query.SQL.Add('                              :ORCI_ORCAMENTO,              ');
    Query.SQL.Add('                              :ORCI_SEQUENCIAL,             ');
    Query.SQL.Add('                              :ORCI_PRODUTO,                ');
    Query.SQL.Add('                              :ORCI_OBS_ITEM,               ');
    Query.SQL.Add('                              :ORCI_UNIDADE,                ');
    Query.SQL.Add('                              :ORCI_QUANTIDADE,             ');
    Query.SQL.Add('                              :ORCI_VOLUMES,                ');
    Query.SQL.Add('                              :ORCI_VALOR_UNITARIO,         ');
    Query.SQL.Add('                              :ORCI_VALOR_UNITARIO_PRODUTO, ');
    Query.SQL.Add('                              :ORCI_STATUS,                 ');
    Query.SQL.Add('                              :ORCI_SUB_TOTAL,              ');
    Query.SQL.Add('                              :ORCI_VALOR_TOTAL,            ');
    Query.SQL.Add('                              :ORCI_VALOR_DESCONTO,         ');
    Query.SQL.Add('                              :ORCI_VALOR_ACRESCIMO,        ');
    Query.SQL.Add('                              :ORCI_TRIBUTACAO,             ');
    Query.SQL.Add('                              :ORCI_ALIQUOTA,               ');
    Query.SQL.Add('                              :ORCI_FATOR_CONVERSAO,        ');
    Query.SQL.Add('                              :ORCI_QTDE_CONVERSAO,         ');
    Query.SQL.Add('                              :ORCI_QTDE_ESTOQUE,           ');
    Query.SQL.Add('                              :ORCI_PRODUTO_DIGITADO,       ');
    Query.SQL.Add('                              :ORCI_COMISSAO)               ');

    //Sequencial do item
    vSeqItem     := UClassOrcamento.SequencialOrcamentoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

    Query.ParamByName('ORCI_EMPRESA').AsInteger                     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCI_ORCAMENTO').AsInteger                   := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('ORCI_SEQUENCIAL').AsInteger                  := vSeqItem;
    Query.ParamByName('ORCI_PRODUTO').AsInteger                     := pObjProduto.PrdID;
    Query.ParamByName('ORCI_OBS_ITEM').AsString                     := pObjProduto.PrdObsItem;
    Query.ParamByName('ORCI_UNIDADE').AsString                      := pObjProduto.PrdUNVenda;
    Query.ParamByName('ORCI_QUANTIDADE').AsCurrency                 := pQtde;
    Query.ParamByName('ORCI_VOLUMES').AsInteger                     := Trunc(pQtde);
    Query.ParamByName('ORCI_VALOR_UNITARIO').AsCurrency             := TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2);
    Query.ParamByName('ORCI_VALOR_UNITARIO_PRODUTO').AsCurrency     := TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2);
    Query.ParamByName('ORCI_STATUS').AsString                       := pObjProduto.PrdStatus;
    Query.ParamByName('ORCI_SUB_TOTAL').AsCurrency                  := TGlobal.GetInstance.Arredondar(pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2), 2);
    Query.ParamByName('ORCI_VALOR_TOTAL').AsCurrency                := TGlobal.GetInstance.Arredondar(pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2), 2);
    Query.ParamByName('ORCI_VALOR_DESCONTO').AsInteger              := 0;
    Query.ParamByName('ORCI_VALOR_ACRESCIMO').AsInteger             := 0;
    Query.ParamByName('ORCI_PRODUTO_DIGITADO').AsString             := pProdutoDigitado;
    Query.ParamByName('ORCI_COMISSAO').AsCurrency                   := 0;
    Query.ParamByName('ORCI_FATOR_CONVERSAO').AsString              := pObjProduto.PrdFatorConv;
    Query.ParamByName('ORCI_QTDE_CONVERSAO').AsCurrency             := pObjProduto.PrdQtdeConversao;
    Query.ParamByName('ORCI_QTDE_ESTOQUE').AsCurrency               := pObjProduto.PrdQtdeEstoque;
    //Query.ParamByName('ORCI_GRADE').AsInteger               := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;

    // Movimentar Estoque: Movimenta no item se for venda, movimenta no momento do faturamento se for orçamento.
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString = 'V') then
    begin
      UClassOrcamento.MovimentarEstoqueItem('I',
                                          DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                          Query.ParamByName('ORCI_SEQUENCIAL').AsInteger,
                                          pObjProduto.PrdID,
                                          0,
                                          pObjProduto.PrdQtdeEstoque);
    end;

    //Incluir itens no nota de venda a consumidor
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsInteger > 0) then
    begin
      DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEM.Insert;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_EMPRESA.AsInteger            := TGlobal.GetInstance.EmpId;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_NUMERO_NOTA.AsInteger        := DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsInteger;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_SEQUENCIA.AsInteger          := vSeqItem;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_PRODUTO.AsInteger            := pObjProduto.PrdID;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_UNIDADE.AsString             := pObjProduto.PrdUNVenda;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_QUANTIDADE.AsFloat           := pQtde;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_UNITARIO.AsCurrency    := TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2);
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO.AsString            := 'A';
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_SUB_TOTAL.AsCurrency         := TGlobal.GetInstance.Arredondar((((pQtde * pObjProduto.PrdPrecoVenda)) - 0.005), 2);
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_TOTAL.AsCurrency       := TGlobal.GetInstance.Arredondar((((pQtde * pObjProduto.PrdPrecoVenda)) - 0.005), 2);
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_TRIBUTACAO.AsString          := pObjProduto.PrdProdTributo.PrdtTributacaoECF;
        DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_ALIQUOTA.AsCurrency          := pObjProduto.PrdProdTributo.PrdtIcmsAliq;
        if (pObjProduto.PrdProdTributo.PrdtIcmsAliq > 0) then
          DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency        := TGlobal.GetInstance.Arredondar(((pQtde * pObjProduto.PrdPrecoVenda) * pObjProduto.PrdProdTributo.PrdtIcmsAliq) / 100, 2)
        else
          DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency        := 0;
      DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEM.Post;
      DMOrcamento.fdqryTB_NOTA_SERIE_D.Post;
      DMOrcamento.fdqryTB_NOTA_SERIE_D.Edit;
      UClassNotaSerieD.CalcularSerieD;
    end;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure BaixaEstoqueOrcamento(pOrcamento : Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                     ');
    Query.SQL.Add('    tb_orcamento_item.orci_sequencial,                     ');
    Query.SQL.Add('    tb_orcamento_item.orci_produto,                        ');
    Query.SQL.Add('    tb_orcamento_item.orci_quantidade                      ');
    Query.SQL.Add('from tb_orcamento_item                                     ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_orcamento_item.orci_empresa = :orci_empresa)     ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orci_orcamento) ');
    Query.SQL.Add('   )                                                       ');
    Query.SQL.Add('order by tb_orcamento_item.orci_sequencial desc            ');
    Query.ParamByName('orci_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      // Movimentar Estoque: Movimenta no item se for venda, movimenta no momento do faturamento se for orçamento.
      Query.First;
      while not(Query.Eof) do
      begin
        UClassOrcamento.MovimentarEstoqueItem('I',
                                            pOrcamento,
                                            Query.FieldByName('orci_sequencial').AsInteger,
                                            Query.FieldByName('orci_produto').AsInteger,
                                            0,
                                            Query.FieldByName('orci_quantidade').AsCurrency);
        Query.Next;
      end;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.CommitRetaining;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function CalculaComissao(pOrcamento : Integer) : TRecComissao;
var
  Query, QueryUpdate : TFDQuery;
begin
  result.vPercComissao := 0;
  result.vValorComissao := 0;

  if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
    DMOrcamento.fdqryTB_ORCAMENTO.Post;

  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  // Voltar query para Edição
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;

  Query := TFDQuery.Create(nil);
  QueryUpdate := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;

    QueryUpdate.Connection := DMBase.fdconBase;
    QueryUpdate.Transaction := DMOrcamento.fdtrnsOrcamento;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                          ');
    Query.SQL.Add('    tb_produto.prd_comissao_perc,                                                                                                                               ');
    Query.SQL.Add('    tb_produto.prd_calcula_comissao,                                                                                                                            ');
    Query.SQL.Add('    tb_orcamento_item.orci_sequencial,                                                                                                                          ');
    Query.SQL.Add('    tb_orcamento_item.orci_valor_total,                                                                                                                         ');
    Query.SQL.Add('    tb_orcamento.orc_vendedor,                                                                                                                                  ');
    Query.SQL.Add('    tb_vendedor.vdr_comissao                                                                                                                                    ');
    Query.SQL.Add('from tb_orcamento_item                                                                                                                                          ');
    Query.SQL.Add('   left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)             ');
    Query.SQL.Add('   left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id)     ');
    Query.SQL.Add('   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.vdr_empresa)                     ');
    Query.SQL.Add('where                                                                                      ');
    Query.SQL.Add('   (                                                                                       ');
    Query.SQL.Add('      (tb_orcamento_item.orci_empresa = :orci_empresa)                                     ');
    Query.SQL.Add('   and                                                                                     ');
    Query.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                 ');
    Query.SQL.Add('   )                                                                                       ');
    Query.SQL.Add('order by tb_orcamento_item.orci_sequencial                                                 ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;

    QueryUpdate.Close;
    QueryUpdate.SQL.Clear;
    QueryUpdate.SQL.Add('    update TB_ORCAMENTO_ITEM set ORCI_COMISSAO = :ORCI_COMISSAO   ');
    QueryUpdate.SQL.Add('where (ORCI_EMPRESA = :ORCI_EMPRESA) and                          ');
    QueryUpdate.SQL.Add('      (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and                      ');
    QueryUpdate.SQL.Add('      (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)                        ');
    QueryUpdate.ParamByName('ORCI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryUpdate.ParamByName('ORCI_ORCAMENTO').AsInteger := pOrcamento;

    //Verifico se há comissão no produto e se há incidência de comissão sobre ele, caso haja mas comissão seja 0, busco o percentual do vendedor.
    Query.First;
    while not(Query.Eof) do
    begin
      QueryUpdate.ParamByName('ORCI_SEQUENCIAL').AsInteger := Query.FieldByName('orci_sequencial').AsInteger;

      if (Query.FieldByName('prd_calcula_comissao').AsString <> 'N') then
      begin
        if (Query.FieldByName('prd_comissao_perc').AsCurrency > 0) then
          QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := ((Query.FieldByName('orci_valor_total').AsCurrency * Query.FieldByName('prd_comissao_perc').AsCurrency) / 100)
        else
          QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := ((Query.FieldByName('orci_valor_total').AsCurrency * Query.FieldByName('vdr_comissao').AsCurrency) / 100);
      end
      else
        QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := 0;

      QueryUpdate.ExecSQL;

      Query.Next;
    end;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    //CalculaComissaoOrcamento(pOrcamento);
    {APÓS CALCULAR A COMISSÃO DOS ITENS, CALCULAR A COMISSÃO NA CAPA DO ORÇAMENTO}
    try
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                                                             ');
      Query.SQL.Add('sum (tb_orcamento_item.orci_comissao) as TOTAL_COMISSAO_ORCAMENTO,                                 ');
      Query.SQL.Add('     tb_orcamento.orc_valor_total                                                                  ');
      Query.SQL.Add('from tb_orcamento_item                                                                             ');
      Query.SQL.Add('   left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa)     ');
      Query.SQL.Add('                                and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id)       ');
      Query.SQL.Add('where                                                                                              ');
      Query.SQL.Add('   (                                                                                               ');
      Query.SQL.Add('      (tb_orcamento.orc_empresa = :orc_empresa)                                                    ');
      Query.SQL.Add('   and                                                                                             ');
      Query.SQL.Add('      (tb_orcamento.orc_id = :orc_id)                                                              ');
      Query.SQL.Add('   )                                                                                               ');
      Query.SQL.Add('group by tb_orcamento.orc_valor_total                                                              ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('orc_id').AsInteger := pOrcamento;
      Query.Open();

      QueryUpdate.Close;
      QueryUpdate.SQL.Clear;
      QueryUpdate.SQL.Add('update TB_ORCAMENTO                                                                     ');
      QueryUpdate.SQL.Add('set ORC_VALOR_COMISSAO = :ORC_VALOR_COMISSAO, ORC_PERC_COMISSAO = :ORC_PERC_COMISSAO    ');
      QueryUpdate.SQL.Add('where (ORC_EMPRESA = :ORC_EMPRESA) and                                                  ');
      QueryUpdate.SQL.Add('      (ORC_ID = :ORC_ID)                                                                ');
      QueryUpdate.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QueryUpdate.ParamByName('orc_id').AsInteger := pOrcamento;

      QueryUpdate.ParamByName('ORC_VALOR_COMISSAO').AsCurrency := Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency;
      {PercComissao = (ValorComissao * 100) / ValorTotalOrcamento}
      if (Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency > 0) then
        QueryUpdate.ParamByName('ORC_PERC_COMISSAO').AsCurrency := ((Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency * 100)
                                                                  / Query.FieldByName('orc_valor_total').AsCurrency)
      else
        QueryUpdate.ParamByName('ORC_PERC_COMISSAO').AsCurrency := 0;
      QueryUpdate.ExecSQL();
    finally
    end;

  finally
    Result.vValorComissao := Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency;
    Result.vPercComissao  := ((Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency * 100) / Query.FieldByName('orc_valor_total').AsCurrency);
    FreeAndNil(Query);
    FreeAndNil(QueryUpdate);
  end;
end;

procedure ExcluirOrcamentoItem(pOrcamento, pSequencia: integer);
var
  Query: TFDQuery;
begin
  Query  := TFDQuery.Create(nil);
  try
    //Itens
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_orcamento_item             ');
    Query.SQL.Add(' where (orci_empresa = :orci_empresa) and  ');
    Query.SQL.Add('      (orci_orcamento = :orci_orcamento)   ');
    if (pSequencia > 0) then
      Query.SQL.Add('  and (orci_sequencial = :orci_sequencial)   ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    if (pSequencia > 0) then
      Query.ParamByName('orci_sequencial').AsInteger := pSequencia;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  UClassProduto.ExcluirMovimentacaoEstoque('ORCAMENTO', pOrcamento, pSequencia, DMOrcamento.fdtrnsOrcamento);
end;

procedure CancelarItem();
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger > 0) then
  begin
    // Excluir Pedido de venda
    UClassOrcamento.ExcluirorcamentoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsInteger > 0) then
      UClassNotaSerieD.CancelarSerieDItem(DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsInteger, DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  end;
end;

procedure AcrescimoDescontoOrcamentoItem(pAcresDesc, pIndicador: string; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                   ');
    if (pAcresDesc = 'D') then
    begin
      Query.SQL.Add('   ORCI_INDICADOR_DESCONTO = :indicador,        ');
      Query.SQL.Add('   ORCI_STATUS = :Status,                       ');
      Query.SQL.Add('   ORCI_VALOR_DESCONTO = :Valor,                ');
      Query.SQL.Add('   ORCI_INDICADOR_ACRESCIMO = null,             ');
      Query.SQL.Add('   ORCI_VALOR_ACRESCIMO = 0,                    ');
      Query.SQL.Add('   ORCI_VALOR_TOTAL = (ORCI_SUB_TOTAL - :Valor) ');
    end
    else
    if (pAcresDesc = 'A') then
    begin
      Query.SQL.Add('   ORCI_INDICADOR_ACRESCIMO = :indicador,        ');
      Query.SQL.Add('   ORCI_STATUS = ''A'',                          ');
      Query.SQL.Add('   ORCI_VALOR_ACRESCIMO = :Valor,                ');
      Query.SQL.Add('   ORCI_INDICADOR_DESCONTO = null,               ');
      Query.SQL.Add('   ORCI_VALOR_DESCONTO = 0,                      ');
      Query.SQL.Add('   ORCI_VALOR_TOTAL = (ORCI_SUB_TOTAL + :Valor)  ');
    end;
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and       ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and   ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)     ');

    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('orci_sequencial').AsInteger := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
    Query.ParamByName('indicador').AsString := pIndicador;

    if (pIndicador = '%') then
      Query.ParamByName('valor').AsCurrency := ((DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency * pValor) / 100)
    else
      Query.ParamByName('valor').AsCurrency := pValor;

    if (pAcresDesc = 'D') then
    begin
      if (pValor > 0) then
        Query.ParamByName('Status').AsString := 'D'
      else
        Query.ParamByName('Status').AsString := 'A';
    end;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure AlteraValorProdutoOrcamentoItem(pValor: Currency);
var
  Query: TFDQuery;
  vObjProdutoDes: TProduto;
begin
  Query := TFDQuery.Create(nil);
  try
    vObjProdutoDes := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger);

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                   ');
    Query.SQL.Add('   ORCI_VALOR_UNITARIO = :pValor,               ');
    Query.SQL.Add('   ORCI_SUB_TOTAL     = :pValorSubTotal,        ');
    Query.SQL.Add('   ORCI_STATUS        = :pStatus,               ');
    Query.SQL.Add('   ORCI_VALOR_TOTAL = :pValorTotalItem          ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and       ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and   ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)     ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('orci_sequencial').AsInteger := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
    Query.ParamByName('pValor').AsCurrency := pValor;
    Query.ParamByName('pValorTotalItem').AsCurrency := ((pValor * DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency)
                                                         - DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency
                                                         + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency);

    Query.ParamByName('pValorSubTotal').AsCurrency  := (pValor * DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency);
    if (vObjProdutoDes.PrdAplicaDesconto = 'N') then
      Query.ParamByName('pStatus').AsString           := 'X'
    else
      Query.ParamByName('pStatus').AsString           := 'L';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
    FreeAndNil(vObjProdutoDes);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure MovimentarEstoqueItem(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);
var
  objProdutoMov: TProdutoItem;
begin
  // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := pProduto;
    objProdutoMov.PrdmOrigemMovimento  := 'ORCAMENTO';
    objProdutoMov.PrdmOrigemNumero     := pOrcamento;
    objProdutoMov.PrdmOrigemItem       := pSegItem;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmQuantidade       := pQtde;
//    objProdutoMov.PrdmGrade            := pGrade;
    objProdutoMov.PrdmDtLancamento     := getNow();
    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';
      objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A ORCAMENTO: '+ IntToStr(pOrcamento);
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';
      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO ORCAMENTO: '+ IntToStr(pOrcamento);
    end;
    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMOrcamento.fdtrnsOrcamento);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

procedure CancelarMovimentacaoEstoque(pAcao : string);
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.DisableConstraints;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.First;
  while not(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Eof) do
  begin
    UClassOrcamento.MovimentarEstoqueItem('C',
                                          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_ORCAMENTO.AsInteger,
                                          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_GRADE.AsInteger,
                                          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_ESTOQUE.AsInteger);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Next;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.EnableControls;
end;

procedure FiltrarQueryItens(pValor: string);
var
  vObjProduto: TProduto;
  vobjProdCodBarras: TProdutoCodBarras;
  vQtde: Real;
  vProdutoId: Integer;
begin
  try
    // Buscar Id do produto pelo Codigo de barras
    vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(pValor);
    try
      vProdutoId := vobjProdCodBarras.PrdcProduto;
    finally
      FreeAndNil(vobjProdCodBarras);
    end;

    // Se não encontrar pelo cod barras busca pelo ID
    if (vProdutoId = 0) then
      vProdutoId := StrToIntDef(pValor, 0);

    //vObjProduto := UClassProduto.RetornarDadosProdutoCompraVenda(vProdutoId);
    vObjProduto := UClassProduto.RetornarDadosProduto(vProdutoId);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := False;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filter := 'ORCI_PRODUTO = ' + IntToStr(vObjProduto.PrdID);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := True;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

procedure LimparQueryItens();
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := False;
end;

// Finalizar
procedure AbrirFormasPagto();
begin
  DMOrcamento.fdmtbFormasPagto.Close;
  DMOrcamento.fdmtbFormasPagto.Open;
  DMOrcamento.fdmtbFormasPagto.EmptyDataSet;
  DMOrcamento.fdmtbFormasPagto.Insert;
  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'PRAZO';
  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'PZ';
  DMOrcamento.fdmtbFormasPagto.Post;
  DMOrcamento.fdmtbFormasPagto.Insert;
  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'CHEQUE';
  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CH';
  DMOrcamento.fdmtbFormasPagto.Post;
  DMOrcamento.fdmtbFormasPagto.Insert;
  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'CARTAO CREDITO';
  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CC';
  DMOrcamento.fdmtbFormasPagto.Post;
  DMOrcamento.fdmtbFormasPagto.Insert;
  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'CARTAO DEBITO';
  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CD';
  DMOrcamento.fdmtbFormasPagto.Post;
  DMOrcamento.fdmtbFormasPagto.Insert;
  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'DINHEIRO';
  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'DN';
  DMOrcamento.fdmtbFormasPagto.Post;
end;

function ProximaParcela(pOrcamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_orcamento_parcela.orcp_parcela), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_orcamento_parcela                                                 ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_orcamento_parcela.orcp_empresa   = :orcp_empresa) and              ');
    Query.SQL.Add('  (tb_orcamento_parcela.orcp_orcamento = :orcp_orcamento)        ');
    Query.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirOrcamentoParcela(pEspecie: string; pValor: Currency);
begin
  UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

  if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Locate('orcp_especie_moeda', pEspecie)) then
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Edit;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency := DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency  + TGlobal.GetInstance.Arredondar(pValor, 2);
  end
  else
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Insert;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_EMPRESA.AsInteger       := TGlobal.GetInstance.EmpId;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ORCAMENTO.AsInteger     := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_PARCELA.AsInteger       := UClassOrcamento.ProximaParcela(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
  //  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_FORMA_PAGTO.AsInteger := DMCupomFiscal.fdqryTB_PDV_FORMA_PAGTOPFPG_ID.AsInteger;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString  := pEspecie;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency        := TGlobal.GetInstance.Arredondar(pValor, 2);
  //  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_STATUS.AsString       := TGlobal.GetInstance.iif(DMCupomFiscal.fdqryTB_PDV_FORMA_PAGTOPFPG_PRAZO.AsString = 'S', 'AB', 'BX');

  end;
   // 5 - Aplicar um commit não cíclico
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Post;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;


procedure GerarFinanceiro(pPercComissao: Currency);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  Query: TFDQuery;
  vValorTotal, vValorRecebimento, vValorComissao : Currency;
  vEspecieMoeda: String;
  Registro: TBookmark;
begin
  // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
  vValorTotal := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorTotal * pPercComissao) / 100), 2);
  if not(vValorTotal > 0) then
    Exit;
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo          := 'DP';
    objRecebimento.RecStatus        := 'AB';
    objRecebimento.RecCliente       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
    objRecebimento.RecDtEmissao     := getDate;
    objRecebimento.RecDtVencimento  := getDate; // Verificar Vencimento
    objRecebimento.RecDtLancamento  := getNow();
    objRecebimento.RecDocumento     := 'O' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString + '-E';
    objRecebimento.RecValor         :=  vValorTotal;
    objRecebimento.RecPercComissao  :=  pPercComissao;
    objRecebimento.RecValorComissao :=  vValorComissao;
    objRecebimento.RecVendedor      :=  DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
    objRecebimento.RecAberto        := 'S';
    objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem        := 'ORCAMENTO';
    objRecebimento.RecIdOrigem      := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELO ORCAMENTO: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
    objRecebimento.RecSistema       := 'N';
    objRecebimento.RecPagoCartao    := 'N';
    objRecebimento.RecVendedor      := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
    UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrcamento.fdtrnsOrcamento);
  finally
    FreeAndNil(objRecebimento);
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.DisableControls;
  Query := TFDQuery.Create(nil);
  try
    // Buscar ID do Recebimento que será baixado
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.SQL.Add(' select first 1 tb_recebimento.rec_id from tb_recebimento ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)        ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)          ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem)    ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_recebimento.rec_sistema = :rec_sistema)        ');
    Query.SQL.Add(' order by tb_recebimento.rec_id desc                      ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_origem').AsString := 'ORCAMENTO';
    Query.ParamByName('rec_id_origem').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('rec_sistema').AsString := 'N';
    Query.Open();
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.First;
    while not(DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Eof) do
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString = 'PZ') or (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString = 'CC')  then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Next;
        Continue;
      end;
//      else
//      if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString = 'DN') then
//        vValorRecebimento := (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency - DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency)
//      else

      vValorRecebimento := (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency);

      if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString = 'CD') then
        vEspecieMoeda := 'CC'
      else
        vEspecieMoeda := DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString;
      // Incluir Baixar Recebimento com Entrada
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        if (Query.RecordCount > 0) then
        begin
          objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
          objRecebimentoItem.RitAcao            := 'RC';
          objRecebimentoItem.RitDtAcao          := getDate;
          objRecebimentoItem.RitValor           := vValorRecebimento;
          objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO À VISTA';
          objRecebimentoItem.RitDtLancamento    := getNow;
          objRecebimentoItem.RitOrigemMovimento := 'ORCAMENTO';
          objRecebimentoItem.RitOrigemNumero    := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
          objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          objRecebimentoItem.RitEspecieMoeda    := vEspecieMoeda;
          UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrcamento.fdtrnsOrcamento);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
      finally
        FreeAndNil(objRecebimentoItem);
      end;
      DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Next;
    end;

    //Se existir valor de troco lnça negativo como Dinheiro
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency > 0) then
    begin
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
        objRecebimentoItem.RitAcao            := 'RC';
        objRecebimentoItem.RitDtAcao          := getDate;
        objRecebimentoItem.RitValor           := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency * -1);
        objRecebimentoItem.RitHistorico       := 'LANCAMENTO DE TROCO EM DINHEIRO';
        objRecebimentoItem.RitDtLancamento    := getNow;
        objRecebimentoItem.RitOrigemMovimento := 'ORCAMENTO';
        objRecebimentoItem.RitOrigemNumero    := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
        objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
        objRecebimentoItem.RitEspecieMoeda    := 'DN';
        UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrcamento.fdtrnsOrcamento);
      finally
        FreeAndNil(objRecebimentoItem);
      end;
    end;
  finally
    FreeAndNil(Query);
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.EnableControls;
  end;
end;

// Financeiro
procedure AbrirQueryListaParcelas(pOrcamento: integer);
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Open();
end;

procedure FecharQueryListaParcelas();
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Close;
end;

procedure ExcluirOrcamentoParcelas(pOrcamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_orcamento_parcela             ');
    Query.SQL.Add(' where (orcp_empresa = :orcp_empresa) and  ');
    Query.SQL.Add('      (orcp_orcamento = :orcp_orcamento)   ');
    Query.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarFinalizacao();
begin
  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := 0;
  DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := 0;
  UClassOrcamento.CalcularOrcamento;
  UClassOrcamento.ExcluirOrcamentoParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
  UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Refresh;
  UclassOrcamento.MudarStatusOrcamento('D');
  UClassOrcamento.CalcularOrcamento;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure AbrirQueryListaRecebimentos(pOrcamento: integer);
begin
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Close;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure FecharQueryListaRecebimentos();
begin
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure AbrirQueryListaCheques(pOrcamento: integer);
begin
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQueryListaCheques();
begin
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency);
var
  vValorTotalParcelado, vValorParcela, vValorComissao : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
begin
  vValorTotalParcelado := 0;
  vValorComissao := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissao) / 100), 2);
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := pValor - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo          := 'DP';
      objRecebimento.RecStatus        := 'AB';
      objRecebimento.RecCliente       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;
      objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := 'O' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecVendedor      :=  DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'ORCAMENTO';
      objRecebimento.RecIdOrigem      := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELO ORCAMENTO: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
      objRecebimento.RecSistema       := 'N';
      objRecebimento.RecPagoCartao    := 'N';
      objRecebimento.RecVendedor      := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrcamento.fdtrnsOrcamento);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency := vValorTotalParcelado;
end;

procedure GerarFinanceiroCartaoCredito(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency);
var
  vValorTotalParcelado, vValorParcela, vValorcomissao : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
begin
  vValorTotalParcelado := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissao) / 100), 2);
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := pValor - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo          := 'DP';
      objRecebimento.RecStatus        := 'PC';
      objRecebimento.RecCliente       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;
      objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := 'O' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecVendedor      :=  DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'ORCAMENTO';
      objRecebimento.RecIdOrigem      := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELO ORCAMENTO: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
      objRecebimento.RecSistema       := 'N';
      objRecebimento.RecPagoCartao    := 'S';
      objRecebimento.RecVendedor      := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrcamento.fdtrnsOrcamento);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency := vValorTotalParcelado;
end;

procedure CancelarFinanceiroPrazo();
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);

  if (DMOrcamento.fdqryLISTA_RECEBIMENTO.Active) then
    DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;

  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.Clear;
end;

// Permissoes ECF
procedure AbrirQueryPermissoes(pSenha: String);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryTB_PERMISSOES_ECF.Close;
  DMOrcamento.fdqryTB_PERMISSOES_ECF.ParamByName('per_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_PERMISSOES_ECF.ParamByName('per_senha').AsString    := pSenha;
  DMOrcamento.fdqryTB_PERMISSOES_ECF.Open;
end;

procedure FecharQueryPermissoes();
begin
  DMOrcamento.fdqryTB_PERMISSOES_ECF.Close;
end;

// Impressao
procedure AbrirQueryImpressao(pOrcamento: Integer);
begin
  // AbrirQuery Itens
  UClassOrcamento.AbrirQueryImpressaoItens(pOrcamento);

  // Abrir Query forma pgto do orcamento
  DMOrcamento.fdqryIMP_FORMA_PGTO.Close;
  DMOrcamento.fdqryIMP_FORMA_PGTO.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_FORMA_PGTO.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_FORMA_PGTO.Open;

  // Abrir Query parcelas do orcamento
  DMOrcamento.fdqryIMP_PARCELAS.Close;
  DMOrcamento.fdqryIMP_PARCELAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_PARCELAS.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_PARCELAS.Open();

  // Abrir Query promissorias do orcamento
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_PROMISSORIAS.Open();

  // Abrir Query impressão orçamento
  DMOrcamento.fdqryIMP_ORCAMENTO.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORCAMENTO.ParamByName('orc_id').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_ORCAMENTO.Open;
end;

procedure AbrirQueryImpressaoItens(pOrcamento: Integer);
var
  SqlPadrao: string;
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Clear;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' select                                                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_empresa,                                                                                                                   ');

  if (DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString = 'D') then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_sequencial,                                                                                                              ')
  else
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     coalesce(0, 0) as orci_sequencial,                                                                                                              ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_status,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_orcamento,                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_produto,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_obs_item,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_unidade,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_valor_unitario,                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_valor_acrescimo,                                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_acrescimo_rateado,                                                                                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_valor_desconto,                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_desconto_rateado,                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     sum(tb_orcamento_item.orci_quantidade) as orci_quantidade,                                                                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     sum(tb_orcamento_item.orci_sub_total) as orci_sub_total,                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     sum(tb_orcamento_item.orci_valor_total) as orci_valor_total,                                                                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_produto.prd_descricao                                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' from tb_orcamento_item                                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' where                                                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    (                                                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    and                                                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    )                                                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' group by                                                                                                                                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_empresa,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_status,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_orcamento,                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_sequencial,                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_produto,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_obs_item,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_unidade,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_valor_unitario,                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_valor_acrescimo,                                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_valor_desconto,                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_acrescimo_rateado,                                                                                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_desconto_rateado,                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_produto.prd_descricao                                                                                                                        ');

  if (DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString = 'D') then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('order by tb_orcamento_item.orci_sequencial                ')
  else
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' order by tb_produto.prd_descricao                                                                                                                     ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Open;
end;

procedure AbrirQueryImpressaoItensFast(pOrcamento: Integer; pOrdem: string);
var
  SqlPadrao: string;
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Clear;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' select                                                                                                                                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_empresa,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_status,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_orcamento,                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    lpad(tb_orcamento_item.orci_sequencial, 3, ''0'') as orci_sequencial,                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_produto,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_produto_digitado,                                                                                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_obs_item,                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_unidade,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_unitario,                                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_acrescimo,                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_acrescimo_rateado,                                                                                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_desconto,                                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_desconto_rateado,                                                                                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_quantidade,                                                                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_sub_total,                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_total,                                                                                                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_produto.prd_descricao                                                                                                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' from tb_orcamento_item                                                                                                                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' where                                                                                                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   (                                                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('      (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   and                                                                                                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   )                                                                                                                                                 ');

  if (pOrdem = 'A') then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' order by tb_produto.prd_descricao                                                                                                                 ')
  else
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' order by tb_orcamento_item.orci_sequencial                                                                                                        ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Open;
end;

procedure AbrirQueryImpressaoPromissoriasFast(pRecebimento, pIdOrigem: Integer);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryIMP_PROMISSORIAS_FAST);
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Clear;
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' where (tb_recebimento.rec_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and (tb_recebimento.rec_sistema = ''N'')');
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and (tb_recebimento.rec_status = ''AB'')');

  if (pRecebimento > 0) then
    DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and (tb_recebimento.rec_id = ' + IntToStr(pRecebimento) + ' )');

  if (pIdOrigem > 0) then
    DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and (tb_recebimento.rec_id_origem = ' + IntToStr(pIdOrigem) + ' )');

  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' order by tb_recebimento.rec_id ');

  //raise Exception.Create(DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Text);
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Open();
end;

procedure ImprimirOrcamento(pOrcamento: integer);
var
  vLinha: Integer;
begin
  if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString = 'S') then
    DMOrcamento.rdprtTICKET.OpcoesPreview.Preview := True
  else
    DMOrcamento.rdprtTICKET.OpcoesPreview.Preview := False;

  UClassOrcamento.AbrirQueryImpressao(pOrcamento);
  DMOrcamento.rdprtTICKET.Abrir;
  try
    vLinha := 1;
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 22, 'TICKET ORCAMENTO');
    Inc(vLinha);

    if (DMOrcamento.fdqryIMP_ORCAMENTOORC_STATUS.AsString = 'C') then
    begin
      DMOrcamento.rdprtTICKET.Imp(vLinha, 24, '(CANCELADO)');
      Inc(vLinha);
    end;
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
    begin
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Vendedor: ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString, 01, 30));
      Inc(vLinha);
    end;
    if not(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger = DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger) then
    begin
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy('Cliente: ' + DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsString + ' - ' + DMOrcamento.fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString, 1, 54));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_NUMERO.AsString, 1, 8));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOCID_NOME.AsString, 1, 30));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_ORCAMENTOCLI_CEP.AsString),1 ,9));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 23, 'UF: ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOEST_SIGLA.AsString, 1, 2));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 38, 'TEL: ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_TELEFONE.AsString, 1, 13));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
    end;
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Nr. Orcamento: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_ORCAMENTOORC_ID.AsInteger));
    DMOrcamento.rdprtTICKET.Imp(vLinha, 31, FormatDateTime('DD/MM/YYYY', DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_EMISSAO.AsDateTime));
    DMOrcamento.rdprtTICKET.Imp(vLinha, 47, FormatDateTime('HH:MM:SS', DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime));
    Inc(vLinha);
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'CODIGO  DESCRICAO        QTD      UNIT    DESC    TOTAL ');
    Inc(vLinha);
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);

    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.First;
    while not(DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Eof) do
    begin
      if (Length(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString) <= 15) then
      begin
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 01, '0000000', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger, []);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 09, copy(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 15)); // aqui será a reduzida.
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 24, '##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 31, '#,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency / DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), []);
  //      DMOrcamento.rdprtTICKET.ImpVal(vLinha, 35, '#,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency * DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 37, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 46, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency, []);
        DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Next;
        Inc(vLinha);

      end
      else
      if (Length(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString) >= 16) then
      begin
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 01, '0000000', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger, []);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 09, copy(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 45));
        inc(vLinha);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 24, '##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 31, '#,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency / DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), []);
  //      DMOrcamento.rdprtTICKET.ImpVal(vLinha, 35, '#,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency * DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 37, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 46, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency, []);
        DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Next;
        Inc(vLinha);
      end
    end;

    //DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Sub-Total (+)..............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency), []);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Desconto  (-)..............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency, []);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Acrescimo (+)..............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency, []);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.ImpF(vLinha, 1, 'TOTAL     (R$).............................: ', [negrito]);
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency, [negrito]);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'TROCO     (R$).............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TROCO.AsCurrency, []);
    Inc(vLinha);
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');

    if ((DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') and
       (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger))
    then
    begin
      UclassOrcamento.AbrirQueryValorAbertoCliente(DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Restante na Conta .........................: ');
      DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency, []);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    end;

    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 17, 'OBRIGADO PELA PREFERENCIA');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 23, 'VOLTE SEMPRE!');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 18, '*** SEM VALOR FISCAL ***');
    Inc(vLinha);
    Inc(vLinha);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 01, '........................................................');
    Inc(vLinha);
    Inc(vLinha);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.TamanhoQteLinhas := vLinha;
  finally
    DMOrcamento.rdprtTICKET.Fechar;
    DMOrcamento.fdqryIMP_ORCAMENTO.Close;
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
    UclassOrcamento.FecharQueryVAlorAbertoCliente;
  end;
end;

function CarregarConfiguracaoPosPrinter : Boolean;
begin
  Result := False;

  try
    with DMOrcamento.PosPrinter do
    begin
      DMOrcamento.PosPrinter.Device.Ativo := False;

      {TACBrPosPrinterModelo = (ppTexto(0), ppEscPosEpson(1), ppEscBematech(2), ppEscDaruma(3), ppEscElgin(4), ppEscDiebold(5));}
      case (AnsiIndexStr((DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MODELO.AsString), ['ppTexto', 'ppEscPosEpson','ppEscBematech', 'ppEscDaruma', 'ppEscElgin', 'ppEscDiebold'])) of
        0: DMOrcamento.PosPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(0);
        1: DMOrcamento.PosPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(1);
        2: DMOrcamento.PosPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(2);
        3: DMOrcamento.PosPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(3);
        4: DMOrcamento.PosPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(4);
        5: DMOrcamento.PosPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(5);
      end;

      if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_IMP_REDE.AsString = 'N') then
        DMOrcamento.PosPrinter.Device.Porta := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA.AsString
      else
      if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_IMP_REDE.AsString = 'S') then
        DMOrcamento.PosPrinter.Device.Porta := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE.AsString;

      DMOrcamento.PosPrinter.Device.Baud := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_BAUD.AsInteger;
      DMOrcamento.posprinter.Ativar;
      Result := True;
    end;
  except
    Result := False;
  end;
end;

procedure ImprimirOrcamentoPosPrinter(pOrcamento: integer);
begin
  UClassOrcamento.AbrirQueryImpressao(pOrcamento);

  with DMOrcamento do
  begin
    with PosPrinter do
    begin
      try
        ImprimirLinha('</linha_simples>');
        ImprimirLinha('<e></ce>TICKET ORCAMENTO</e>');

        if (fdqryIMP_ORCAMENTOORC_STATUS.AsString = 'C') then
        begin
          ImprimirLinha('(CANCELADO)');
        end;
        ImprimirLinha('</linha_simples>');

        if not(fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger = fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger) then
        begin
          ImprimirLinha(copy('Cliente: ' + fdqryIMP_ORCAMENTOORC_CLIENTE.AsString + ' - ' + fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString, 1, 54));
          ImprimirLinha(copy(fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(fdqryIMP_ORCAMENTOCLI_NUMERO.AsString, 1, 8));
          ImprimirLinha(copy(fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(fdqryIMP_ORCAMENTOCID_NOME.AsString, 1, 30) + ' - ' +
                        copy(TGlobal.GetInstance.FormatarCampo('CEP', fdqryIMP_ORCAMENTOCLI_CEP.AsString),1 ,9));
          ImprimirLinha('UF: ' + copy(fdqryIMP_ORCAMENTOEST_SIGLA.AsString, 1, 2) + ' - ' +
                        'TEL: ' + copy(fdqryIMP_ORCAMENTOCLI_TELEFONE.AsString, 1, 13));
          ImprimirLinha('</linha_simples>');
        end;
        ImprimirLinha('Nr. Orcamento: ' + FormatFloat('00000000', fdqryIMP_ORCAMENTOORC_ID.AsInteger));
        ImprimirLinha(FormatDateTime('DD/MM/YYYY', fdqryIMP_ORCAMENTOORC_DT_EMISSAO.AsDateTime));
        ImprimirLinha(FormatDateTime('HH:MM:SS', fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime));

        if (fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
        begin
          ImprimirLinha('Vendedor: ' + Copy(fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString, 01, 30));
        end;

        ImprimirLinha('</linha_simples>');
        ImprimirLinha('CODIGO  DESCRICAO           QTD   UNIT    TOTAL');
        ImprimirLinha('</linha_simples>');

        fdqryIMP_ORCAMENTO_ITEM.First;
        while not(fdqryIMP_ORCAMENTO_ITEM.Eof) do
        begin
          if (Length(fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString) <= 20) then
          begin
            ImprimirLinha(UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda(fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsString + '  ', ' ', 8) +
                          UClassGlobal.TGlobal.GetInstance.PreencherEspacoDireita(copy(fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 19), ' ', 20) +
                          UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda('  ' + fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsString, ' ', 3) +
                          ' ' + UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr(',0.00', fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency / fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), ' ',  6) +
                          ' ' + UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr(',0.00', fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency), ' ', 8));
          end
          else
          if (Length(fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString) >= 21) then
          begin
            ImprimirLinha(UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda(fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsString + '  ', ' ', 8) +
                          UClassGlobal.TGlobal.GetInstance.PreencherEspacoDireita(fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, ' ', 40));
            ImprimirLinha(UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda('                               ' + fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsString, ' ', 3) +
                          ' ' + UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr(',0.00', fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency / fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), ' ',  6) +
                          ' ' + UClassGlobal.TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr(',0.00', fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency), ' ', 8));

          end;
          fdqryIMP_ORCAMENTO_ITEM.Next;
        end;
        ImprimirLinha('</ce></linha_simples>');
        ImprimirLinha('</ae>    Sub-Total(+)....................: ' + FormatCurr('###,##0.00', fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency));
        ImprimirLinha('    Desconto (-)....................: ' + FormatCurr('###,##0.00', fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency));
        ImprimirLinha('    Acrescimo(+)....................: ' + FormatCurr('###,##0.00', fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency));
        ImprimirLinha('<n>    TOTAL    (R$)...................: ' + FormatCurr('###,##0.00', fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) + '</n>');
        ImprimirLinha('    TROCO    (R$)...................: ' + FormatCurr('###,##0.00', fdqryIMP_ORCAMENTOORC_VALOR_TROCO.AsCurrency));
        ImprimirLinha('</ce></linha_simples>');

        if (fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') then
        begin
          UclassOrcamento.AbrirQueryValorAbertoCliente(fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
          ImprimirLinha('Restante na Conta...............: ' + FormatCurr(',0.00', fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency));
          ImprimirLinha('</linha_simples>');
        end;

        ImprimirLinha('</ce>OBRIGADO PELA PREFERENCIA');
        ImprimirLinha('VOLTE SEMPRE!');
        ImprimirLinha('*** SEM VALOR FISCAL ***');
        ImprimirLinha('</linha_simples>');
        PularLinhas(2);
        ImprimirLinha('</corte_parcial>');
      finally
        fdqryIMP_ORCAMENTO.Close;
        fdqryIMP_ORCAMENTO_ITEM.Close;
        UclassOrcamento.FecharQueryVAlorAbertoCliente;
      end;
    end;
  end;
end;

procedure ImprimirOrcamentoFast(pOrcamento: integer);
begin
  try
    UClassOrcamento.AbrirQueryImpressao(pOrcamento);

    if (DMOrcamento.fdqryIMP_ORCAMENTO.RecordCount > 0) then
    begin
      with (DMOrcamento.frxCupom) do
      begin
        ShowReport();
        //PrepareReport(True);
        //Print;
      end;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure AbrirQueryImpPromissoria(pOrcamento: integer);
begin
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_PROMISSORIAS.Open;
end;

procedure FecharQueryImpPromissoria();
begin
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
end;

procedure FecharQueryImpressao();
begin
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryIMP_FORMA_PGTO.Close;
  DMOrcamento.fdqryIMP_PARCELAS.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
end;

procedure ImprimirPromissorias(pOrcamento: integer);
var
  vLinha: Integer;
begin
  DMOrcamento.rdprtTICKET.OpcoesPreview.Preview := False;

  if not(DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    Exit;

  DMOrcamento.fdqryIMP_PROMISSORIAS.First;
  while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
  begin
    DMOrcamento.rdprtTICKET.Abrir;
    try
      vLinha := 1;
//      DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 02, TGlobal.GetInstance.EmpFantasia);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 02, 'ORCAMENTO: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 02, FormatDateTime('dd/mm/yyyy', getDate));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 21, FormatDateTime('hh:mm:ss', getNow));
      Inc(vLinha);
//      DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 22, 'PROMISSORIA');
      Inc(vLinha);
//      DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 2, copy('Cliente: ' + DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsString + ' - ' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME.AsString, 1, 54));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 2, copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_NUMERO.AsString, 1, 8));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 2, copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCID_NOME.AsString, 1, 30));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 2, copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_PROMISSORIASCLI_CEP.AsString),1 ,9));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 23, 'UF: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASEST_SIGLA.AsString, 1, 2));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 38, 'TEL: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_TELEFONE.AsString, 1, 13));
      Inc(vLinha);
//      DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, ' DOCUMENTO             VENCIMENTO               VALOR');
      Inc(vLinha);
//      DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 02, copy(DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString, 1, 23));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 24, FormatDateTime('dd/mm/yyyy', DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime));
      DMOrcamento.rdprtTICKET.ImpVal(vLinha, 50, '#,##0.00 ', DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency, []);
      Inc(vLinha);
//      DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 14, 'POR ESTAR CIENTE DOS VALOR ACIMA');
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 15, 'RECONHECO O PRESENTE DOCUMENTO');
      Inc(vLinha);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 02, 'ASS: ___________________________________________________');
      Inc(vLinha);
      Inc(vLinha);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 01, '........................................................');
      Inc(vLinha);
      Inc(vLinha);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.TamanhoQteLinhas := vLinha;
    finally
      DMOrcamento.rdprtTICKET.Fechar;
    end;
    DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
  end;
end;

procedure ImprimirPromissoriasPosPrinter(pOrcamento: integer);
begin
  if not(DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    Exit;

  DMOrcamento.fdqryIMP_PROMISSORIAS.First;
  while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
  begin
    with DMOrcamento.PosPrinter do
    begin
      ImprimirLinha('</linha_simples>');
      ImprimirLinha('</ce>' + TGlobal.GetInstance.EmpFantasia + '</e>');

      ImprimirLinha('ORCAMENTO: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger) + '  ' +
                    FormatDateTime('dd/mm/yyyy', getDate) + '  ' +
                    FormatDateTime('hh:mm:ss', getNow));

      ImprimirLinha('</linha_simples>');
      ImprimirLinha('</ce>PROMISSORIA</e>');
      ImprimirLinha('</linha_simples>');

      ImprimirLinha(copy('<ae>Cliente: ' + DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsString + ' - ' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME.AsString, 1, 54));
      ImprimirLinha(copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_NUMERO.AsString, 1, 8));
      ImprimirLinha(copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCID_NOME.AsString, 1, 30) + ' - ' +
                    copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_PROMISSORIASCLI_CEP.AsString),1 ,9));
      ImprimirLinha('UF: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASEST_SIGLA.AsString, 1, 2) + ' - ' +
                    'TEL: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_TELEFONE.AsString, 1, 13));

      ImprimirLinha('</linha_simples>');
      ImprimirLinha('DOCUMENTO       VENCIMENTO       VALOR');
      ImprimirLinha('</linha_simples>');
      ImprimirLinha('</ae>' + '     ' + UClassGlobal.TGlobal.GetInstance.PreencherEspacoDireita(copy(DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString, 1, 23), ' ', 15) + ' ' +
                    UClassGlobal.TGlobal.GetInstance.PreencherEspacoDireita(FormatDateTime('dd/mm/yyyy', DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime), ' ', 16) + ' ' +
                    FormatCurr('#,##0.00 ', DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency));
      ImprimirLinha('</linha_simples>');
      ImprimirLinha('</ce>POR ESTAR CIENTE DOS VALOR ACIMA');
      ImprimirLinha('RECONHECO O PRESENTE DOCUMENTO');
      PularLinhas(3);
      ImprimirLinha('ASS: _______________________________________');
      PularLinhas(3);
      ImprimirLinha('</linha_simples>');
      PularLinhas(2);
      ImprimirLinha('</corte_parcial>');
    end;
    DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
  end;
end;

procedure AbrirQueryImpressaoPromissoriasA4(pOrcamento: Integer);
var
  vOrdem: Integer;
begin
  // Memory Table Capa
  DMOrcamento.fdmPromissorias.Close;
  DMOrcamento.fdmPromissorias.Open;
  DMOrcamento.fdmPromissorias.EmptyDataSet;

  UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);

  try
    if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    begin
      DMOrcamento.fdqryIMP_PROMISSORIAS.First;
      while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        vOrdem := vOrdem + 1;
        DMOrcamento.fdmPromissorias.Insert;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA.AsString         := TGlobal.GetInstance.EmpFantasia;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_DADOS.AsString   := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                       TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                       TGlobal.GetInstance.CidNome     + ' - ' +
                                                                       TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                       TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                       TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_CNPJ.AsString    := TGlobal.GetInstance.EmpCnpj;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_RAZAO.AsString   := TGlobal.GetInstance.EmpRazao_social;
          DMOrcamento.fdqryPromissoriasPRO_ORDEM.AsInteger          := vOrdem;
          DMOrcamento.fdqryPromissoriasPRO_DOCUMENTO.AsString       := DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_NUMERO_VENDA.AsString    := DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsString;
          DMOrcamento.fdqryPromissoriasPRO_DT_EMISSAO.AsDateTime    := DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_EMISSAO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_DT_VENCIMENTO.AsDateTime := DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_VALOR.AsCurrency         := DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency;
          DMOrcamento.fdqryPromissoriasPRO_EXTENSO.AsString         := TGlobal.GetInstance.valorPorExtenso(DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency);
          DMOrcamento.fdqryPromissoriasPRO_CNPJ_CPF_SACADO.AsString := DMOrcamento.fdqryIMP_ORCAMENTOCLI_CNPJ_CPF.AsString;
          DMOrcamento.fdqryPromissoriasPRO_SACADO.AsString          := DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsString + ' - ' +
                                                                       DMOrcamento.fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_END_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString + ', ' +
                                                                       DMOrcamento.fdqryIMP_ORCAMENTOCLI_NUMERO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_BAI_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CID_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCID_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_EST_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOEST_SIGLA.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CEP_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_CEP.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TEL_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_TELEFONE.AsString;
          DMOrcamento.fdqryPromissoriasPRO_VENDEDOR.AsString        := DMOrcamento.fdqryIMP_ORCAMENTOORC_VENDEDOR.AsString + ' - ' +
                                                                       DMOrcamento.fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString;
        DMOrcamento.fdmPromissorias.Post;
        DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
      end;

      DMOrcamento.fdmPromissorias.Refresh;
    end;
  finally
    //
  end;
end;

procedure ImprimirPromissoriasRazao(pOrcamento: Integer);
var
  vOrdem: Integer;
begin
  // Memory Table Capa
  DMOrcamento.fdmPromissorias.Close;
  DMOrcamento.fdmPromissorias.Open;
  DMOrcamento.fdmPromissorias.EmptyDataSet;
  UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);
  try
    if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    begin
      DMOrcamento.fdqryIMP_PROMISSORIAS.First;
      while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        vOrdem := vOrdem + 1;
        DMOrcamento.fdmPromissorias.Insert;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA.AsString         := TGlobal.GetInstance.EmpFantasia;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_DADOS.AsString   := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                       TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                       TGlobal.GetInstance.CidNome     + ' - ' +
                                                                       TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                       TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                       TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_CNPJ.AsString    := TGlobal.GetInstance.EmpCnpj;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_RAZAO.AsString   := TGlobal.GetInstance.EmpRazao_social;
          DMOrcamento.fdqryPromissoriasPRO_ORDEM.AsInteger          := vOrdem;
          DMOrcamento.fdqryPromissoriasPRO_DOCUMENTO.AsString       := DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_NUMERO_VENDA.AsString    := DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsString;
          DMOrcamento.fdqryPromissoriasPRO_DT_EMISSAO.AsDateTime    := DMOrcamento.fdqryLISTA_ORCAMENTOORC_DT_EMISSAO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_DT_VENCIMENTO.AsDateTime := DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_VALOR.AsCurrency         := DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency;
          DMOrcamento.fdqryPromissoriasPRO_EXTENSO.AsString         := TGlobal.GetInstance.valorPorExtenso(DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency);
          DMOrcamento.fdqryPromissoriasPRO_CNPJ_CPF_SACADO.AsString := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_CNPJ_CPF.AsString;
          DMOrcamento.fdqryPromissoriasPRO_SACADO.AsString          := DMOrcamento.fdqryLISTA_ORCAMENTOORC_CLIENTE.AsString + ' - ' +
                                                                       DMOrcamento.fdqryLISTA_ORCAMENTOCLI_RSOCIAL_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_END_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_ENDERECO.AsString + ', ' +
                                                                       DMOrcamento.fdqryLISTA_ORCAMENTOCLI_NUMERO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_BAI_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_BAIRRO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CID_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCID_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_EST_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOEST_SIGLA.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CEP_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_CEP.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TEL_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TELEFONE.AsString;
          DMOrcamento.fdqryPromissoriasPRO_VENDEDOR.AsString        := DMOrcamento.fdqryLISTA_ORCAMENTOORC_VENDEDOR.AsString + ' - ' +
                                                                       DMOrcamento.fdqryLISTA_ORCAMENTOVDR_FANTASIA_APELIDO.AsString;
        DMOrcamento.fdmPromissorias.Post;
        DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
      end;

      DMOrcamento.fdmPromissorias.Refresh;
      DMOrcamento.frxImprimir_Promissoria.ShowReport();
    end;
  finally
    UClassOrcamento.FecharQueryImpPromissoria();
  end;
end;

procedure ImprimeOrcamentoA4(pOrcamento : integer);
var
  vValorTotalVenda, vContLinhasParcelas: Currency;
  Linha: integer;
  vLinhaPgto, vLinhaParcelas: string;
  vDescTotal, vAcrescTotal: Currency;
  vImpCliente, vImpEndereco, vImpCep, vImpBairro, vImpCidade, vImpTel, vImpDoc1, vImpDoc2: string;

  procedure IncrementaLinha;
  begin
    if (Linha = DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA.AsInteger) then
    begin
      Linha := 1;
      DMOrcamento.rdprtA4.Novapagina;
    end
    else
      Linha := Linha + 1;
  end;

begin
  vDescTotal := 0;
  vAcrescTotal := 0;
  try
    DMOrcamento.rdprtA4.OpcoesPreview.Preview := True;
    UclassOrcamento.AbrirQueryImpressao(pOrcamento);
    DMOrcamento.rdprtA4.Abrir;

    Linha := 1;
    DMOrcamento.rdprtA4.Imp(Linha, 1, '+---------------------------------------------------------------------------------------------+');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Impf(Linha, Round(48 - (Length(TGlobal.GetInstance.EmpFantasia)/2)), TGlobal.GetInstance.EmpFantasia, [negrito]);
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|');
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Impf(Linha, Round(48 - (Length(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero + ' - ' + TGlobal.GetInstance.EmpBairro)/2)),
                             TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero + ' - ' + TGlobal.GetInstance.EmpBairro, [negrito]);
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|');
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Impf(Linha, Round(48 - (Length(TGlobal.GetInstance.CidNome + ' ' + TGlobal.GetInstance.EstSigla)/2)), TGlobal.GetInstance.CidNome + ' ' + TGlobal.GetInstance.EstSigla, [negrito]);
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|');
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Impf(Linha, Round(48 - (Length('FONE: ' + TGlobal.GetInstance.EmpTelefone)/2)), 'FONE: ' + TGlobal.GetInstance.EmpTelefone, [negrito]);
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|');
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|                         ORCAMENTO NAO E VALIDO COMO DOCUMENTO FISCAL                        |');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|---------------------------------------------------------------------------------------------|');
    IncrementaLinha;

    DMOrcamento.rdprtA4.Imp(Linha, 1, '|ORCAMENTO.: ' + FormatFloat('000000', DMOrcamento.fdqryIMP_ORCAMENTOORC_ID.AsInteger));

    if (DMOrcamento.fdqryIMP_ORCAMENTOORC_VENDEDOR.AsInteger > 0) then
      DMOrcamento.rdprtA4.Imp(Linha, 27, 'VENDEDOR: ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString, 01, 17) );

    DMOrcamento.rdprtA4.Imp(Linha, 67, 'EMISSAO: ' + FormatDateTime('DD/MM/YYYY HH:MM:SS', DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime));
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;

    //Formas de pagamento
    if (DMOrcamento.fdqryIMP_FORMA_PGTO.RecordCount > 0) then
    begin
      vLinhaPgto := '|FORMA PGTO: ';
      DMOrcamento.fdqryIMP_FORMA_PGTO.First;
      while not (DMOrcamento.fdqryIMP_FORMA_PGTO.Eof) do
      begin
        with DMOrcamento.rdprtA4 do
        begin
           vLinhaPgto := vLinhaPgto + DMOrcamento.fdqryIMP_FORMA_PGTOORCP_FORMA_PAGTO.AsString + ': ' + FormatCurr('#,##0.00', DMOrcamento.fdqryIMP_FORMA_PGTOORCP_VALOR.AsCurrency);
        end;
        DMOrcamento.fdqryIMP_FORMA_PGTO.Next;
        if not(DMOrcamento.fdqryIMP_FORMA_PGTO.Eof) then
          vLinhaPgto := vLinhaPgto + '; ';
      end;
      DMOrcamento.rdprtA4.Imp(Linha, 1, vLinhaPgto);
      DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
      IncrementaLinha;
    end;

    //Parcelas
    if (DMOrcamento.fdqryIMP_PARCELAS.RecordCount > 0) then
    begin
      vContLinhasParcelas := 0;
      vLinhaParcelas := '|PARCELAS..: ';
      DMOrcamento.fdqryIMP_PARCELAS.First;
      while not (DMOrcamento.fdqryIMP_PARCELAS.Eof) do
      begin
        with DMOrcamento.rdprtA4 do
        begin
           vContLinhasParcelas := vContLinhasParcelas + 1;
           vLinhaParcelas := vLinhaParcelas + TGlobal.GetInstance.PreencherEspacoDireita(DMOrcamento.fdqryIMP_PARCELASREC_DOCUMENTO.AsString, ' ', 9) + ' ' + DMOrcamento.fdqryIMP_PARCELASREC_DT_VENCIMENTO.AsString + ' ' + TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('##,##0.00', DMOrcamento.fdqryIMP_PARCELASREC_VALOR.AsCurrency), ' ', 10) + TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 19);
           if (vContLinhasParcelas = 2) then
           begin
             DMOrcamento.rdprtA4.Imp(Linha, 1, vLinhaParcelas);
             DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
             IncrementaLinha;
             vContLinhasParcelas := 0;
             vLinhaParcelas := '|            ';
           end;
        end;
        DMOrcamento.fdqryIMP_PARCELAS.Next;
      end;
      if (Trim(TGlobal.GetInstance.RemovePalavra(vLinhaParcelas, '|')) <> EmptyStr) then
      begin
        DMOrcamento.rdprtA4.Imp(Linha, 1, vLinhaParcelas);
        DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
        IncrementaLinha;
      end;
    end;

    vImpCliente  := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', FormatFloat('00000', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) + ' - ' + DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_NOME.AsString, FormatFloat('00000', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) + ' - ' + DMOrcamento.fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString);
    vImpEndereco := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_ENDERECO.AsString, 1 , 78), Copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString, 1 ,69) + ', ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_NUMERO.AsString, 1, 8));
    vImpCep      := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_CEP.AsString), 1, 9), Copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_ORCAMENTOCLI_CEP.AsString), 1, 9));
    vImpBairro   := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_BAIRRO.AsString, 1, 28), Copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString, 1, 28));
    vImpCidade   := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_CIDADE.AsString, 1, 24) + ' - ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_ESTADO.AsString, 1, 2), Copy(DMOrcamento.fdqryIMP_ORCAMENTOCID_NOME.AsString, 1, 24) + ' - ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOEST_SIGLA.AsString, 1, 2));
    vImpTel      := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_TEL.AsString, 1, 13), Copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_TELEFONE.AsString, 1, 13));
    vImpDoc1     := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString, '');
    vImpDoc2     := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_IE_CI.AsString, '');

    DMOrcamento.rdprtA4.Imp(Linha, 1, '|---------------------------------------------------------------------------------------------|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.ImpF(Linha, 1, Copy('|CLIENTE: ' + vImpCliente, 1, 58), [negrito]);
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 01, '|ENDERECO: ' + vImpEndereco);
    DMOrcamento.rdprtA4.Imp(Linha, 79, ' CEP: ' + vImpCep);
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|BAIRRO: ' + vImpBairro);
    DMOrcamento.rdprtA4.Imp(Linha, 39, 'CIDADE: ' + vImpCidade);
    DMOrcamento.rdprtA4.Imp(Linha, 76, 'TEL: ' + vImpTel);
    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    IncrementaLinha;

    if ((Trim(vImpDoc1) <> EmptyStr) or (Trim(vImpDoc2) <> EmptyStr)) then
    begin
      DMOrcamento.rdprtA4.Imp(Linha, 1, '|CNPJ/CPF: ' + vImpDoc1 + '          ' + 'I.E/C.I: ' + vImpDoc2);
      DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
      IncrementaLinha;
    end;

    DMOrcamento.rdprtA4.Imp(Linha, 1, '|---------------------------------------------------------------------------------------------|');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|  CODIGO | DESCRICAO MERCADORIA            |UN |   QTDE |  UNITARIO |  DESCONTO | TOTAL ITEM |');
    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|---------------------------------------------------------------------------------------------|');
    IncrementaLinha;

    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.First;
    while not (DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Eof) do
    begin
      with DMOrcamento.rdprtA4 do
      begin
        Imp(Linha, 1, '|');
        ImpVal(Linha, 3, '0000000', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger, []);
        Imp(Linha, 11, '|');
        ImpF(Linha, 13, copy(ImprimirLegendaProduto(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_STATUS.AsString) + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 40), [comp20]);
//        ImpF(Linha, 40, copy(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 1, 14), [comp20]);
        Imp(Linha, 45, '|');
        ImpF(Linha, 46, copy(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_UNIDADE.AsString, 1, 3), [comp20]);
        Imp(Linha, 49, '|');
        ImpVal(Linha, 50, '###0.###', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency, []);
        Imp(Linha, 58, '|');
        ImpVal(Linha, 60, '##,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency, []);
        Imp(Linha, 70, '|');
        ImpVal(Linha, 72, '##,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency), []);
        Imp(Linha, 82, '|');
        ImpVal(Linha, 85, '##,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency, []);
        Imp(Linha, 95, '|');
        IncrementaLinha;
        vDescTotal := (vDescTotal + (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency));
        vAcrescTotal := (vAcrescTotal + (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsCurrency));
      end;
      DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Next;
    end;

    DMOrcamento.rdprtA4.Imp(Linha, 1, '|---------------------------------------------------------------------------------------------|');
    IncrementaLinha;

    DMOrcamento.rdprtA4.Imp(Linha, 1, '| SUB TOTAL: ');
    DMOrcamento.rdprtA4.Imp(Linha, 14, FormatCurr('###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_SUB_TOTAL.AsCurrency));

    DMOrcamento.rdprtA4.Imp(Linha, 27, 'ACRESCIMO: ');
    DMOrcamento.rdprtA4.Imp(Linha, 38, FormatCurr('###,##0.00', vAcrescTotal));

    DMOrcamento.rdprtA4.Imp(Linha, 50, 'DESCONTO: ');
    DMOrcamento.rdprtA4.Imp(Linha, 60, FormatCurr('###,##0.00', vDescTotal));

    DMOrcamento.rdprtA4.Imp(Linha, 74, 'LIQUIDO: ');
    DMOrcamento.rdprtA4.Imp(Linha, 83, FormatCurr('###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency));

    DMOrcamento.rdprtA4.Imp(Linha, 95, '|');

    if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') then
    begin
      UclassOrcamento.AbrirQueryValorAbertoCliente(DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
      IncrementaLinha;
      DMOrcamento.rdprtA4.Imp(Linha, 1, '|---------------------------------------------------------------------------------------------|');
      IncrementaLinha;
      DMOrcamento.rdprtA4.Imp(Linha, 1, '| Restante na Conta .........................: ');
      DMOrcamento.rdprtA4.ImpVal(Linha, 50, '###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency, []);
      DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
    end;

    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 1, '|---------------------------------------------------------------------------------------------|');
    if (DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString <> EmptyStr) then
    begin
      IncrementaLinha;
      DMOrcamento.rdprtA4.Imp(Linha, 1, '| OBSERVACAO: ');
      DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
      IncrementaLinha;
      DMOrcamento.rdprtA4.Imp(Linha, 1, '| ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 01, 90));
      DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
      IncrementaLinha;
      DMOrcamento.rdprtA4.Imp(Linha, 1, '| ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 91, 180));
      DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
      IncrementaLinha;
      DMOrcamento.rdprtA4.Imp(Linha, 1, '| ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 181, 271));
      DMOrcamento.rdprtA4.Imp(Linha, 95, '|');
      IncrementaLinha;
      DMOrcamento.rdprtA4.Imp(Linha, 1, '+---------------------------------------------------------------------------------------------+');
    end;
    IncrementaLinha;
    IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(Linha, 2, 'ASSINATURA:________________________________________');
  finally
//    FreeAndNil(vHint);
    DMOrcamento.rdprtA4.Fechar;
    DMOrcamento.fdqryIMP_PARCELAS.Close;
    DMOrcamento.fdqryIMP_FORMA_PGTO.Close;
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
    DMOrcamento.fdqryIMP_ORCAMENTO.Close;
  end;
end;

procedure ImprimirPromissoriasA4(pOrcamento: integer);
var
  vLinha: Integer;
begin
  //DMOrcamento.rdprtA4.OpcoesPreview.Preview := False;

  if not(DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    Exit;

  DMOrcamento.fdqryIMP_PROMISSORIAS.First;
  while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
  begin
    DMOrcamento.rdprtA4.Abrir;
    try
      vLinha := 1;
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|' + TGlobal.GetInstance.EmpFantasia);
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|ORCAMENTO: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|' + FormatDateTime('dd/mm/yyyy', getDate));
      DMOrcamento.rdprtA4.Imp(vLinha, 13, FormatDateTime('hh:mm:ss', getNow));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Impf(vLinha, Round(48 - (Length('PROMISSORIA') / 2)), 'PROMISSORIA', []);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|Cliente: ' + DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsString + ' - ' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME.AsString, 1, 54));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_NUMERO.AsString, 1, 8));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCID_NOME.AsString, 1, 30));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_PROMISSORIASCLI_CEP.AsString),1 ,9));
      DMOrcamento.rdprtA4.Imp(vLinha, 23, 'UF: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASEST_SIGLA.AsString, 1, 2));
      DMOrcamento.rdprtA4.Imp(vLinha, 38, 'TEL: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_TELEFONE.AsString, 1, 13));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '| DOCUMENTO             VENCIMENTO               VALOR');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString, 1, 23));
      DMOrcamento.rdprtA4.Imp(vLinha, 24, FormatDateTime('dd/mm/yyyy', DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime));
      DMOrcamento.rdprtA4.ImpVal(vLinha, 50, '#,##0.00 ', DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency, []);
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 14, 'POR ESTAR CIENTE DOS VALOR ACIMA, RECONHECO O PRESENTE DOCUMENTO.');
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 20, 'ASS: ___________________________________________________');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
//      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
//      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
//      Inc(vLinha);
//      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
//      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
//      Inc(vLinha);
      DMOrcamento.rdprtA4.TamanhoQteLinhas := vLinha;
    finally
      DMOrcamento.rdprtA4.Fechar;
    end;
    DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
  end;
end;

procedure AbrirGaveta;
var
  vBuffer: ansiString;
  vTexto : TextFile;
begin
  TGlobal.GetInstance.EnviarComandoImpressora('G');
end;

function VerificarPermissao(pPermissao: string): Boolean;
begin
  if (DMOrcamento.fdqryTB_ECFECF_PEDIR_LIBERACAO.AsString = 'N') then
  begin
    Result := True;
    exit;
  end;
  Application.CreateForm(TFrmOrcamentoLiberaAcao, FrmOrcamentoLiberaAcao);
  try
    vTipoAcao.pString01 := pPermissao;
    if (FrmOrcamentoLiberaAcao.ShowModal = mrOk) then
      Result := True
    else
      Result := False;
  finally
    FreeAndNil(FrmOrcamentoLiberaAcao);
  end;
end;

// Exportar Orcamento
procedure IniciarExportar(pAbertura: TParametro);
begin
  UClassOrcamento.AbrirQueryExportarItens(pAbertura.pInteger01);
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryTB_ORCAMENTO.Open;
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;
  UClassOrcamento.AlterarSelecaoItens('N');
  UClassOrcamento.AlterarSelecaoItens('-');
end;

procedure AbrirQueryExportarItens(pOrcamento: integer);
begin
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Open;
end;

procedure FecharQueryExportarItens();
begin
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;
end;

procedure FinalizarExportar(pBotao: string);
begin
  if (pBotao = 'CON') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Post;
    if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Post;

    DMOrcamento.fdqryTB_ORCAMENTO.Close;
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.Commit;
  end
  else
  if (pBotao = 'CAN') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Cancel;
    if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Cancel;

    DMOrcamento.fdqryTB_ORCAMENTO.Close;
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.Rollback;
  end
end;

procedure AlterarSelecaoItens(pImportar: string);
var
  vRegistro: TBookmark;
begin
  // '-' -> Marcar apenas os que possui estoque sufuciente
  // '=' -> Marcar apenas os que o estoque loja é maior ou igual ao depósito
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.DisableControls;
  vRegistro := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Bookmark;
  try
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.First;
    while not(DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Eof) do
    begin
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Edit;
      //
      if (pImportar = '-') and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF.AsCurrency > DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency)then
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.asstring := 'S'
      else
      if (pImportar = '=') and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF.AsCurrency > DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency)
      and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF.AsCurrency >= DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_PRODUTO.AsCurrency)then
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.asstring := 'S'
      else
      if not(pImportar = '-') and not(pImportar = '=') then
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.asstring := pImportar;
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Post;
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.RecordCount > 0) then
    begin
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.GotoBookmark(vRegistro);
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.FreeBookmark(vRegistro);
    end;
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.EnableControls;
  end;
end;

procedure CalcularValorExportado();
begin
  DMOrcamento.fdqryTB_ORCAMENTOCalcFields(DMOrcamento.fdqryTB_ORCAMENTO);
end;

procedure AbrirQueryValorAbertoCliente(pIdCliente : Integer);
begin
  with DMOrcamento do
  begin
    fdqryValorAbertoCliente.Close;
    fdqryValorAbertoCliente.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryValorAbertoCliente.ParamByName('rec_cliente').AsInteger := pIdCliente;
    fdqryValorAbertoCliente.Open;
  end;
end;

procedure FecharQueryValorAbertoCliente;
begin
  dmorcamento.fdqryValorAbertoCliente.Close;
end;

procedure ImprimirSuprimentoSangria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
begin
  try
    UClassOrcamento.LeConfiguracaoOrcamento;

    if (vImpTipo = 'F') then
    begin

      if FileExists(vImpSanSup) then
      begin
        // Abro o arquivo para impressão
        DMOrcamento.frxSangriaSuprimento.Clear;
        DMOrcamento.frxSangriaSuprimento.LoadFromFile(vImpSanSup);

        if (pTipo = 'S') then
          DMOrcamento.frxSangriaSuprimento.variables['vTitulo'] := QuotedStr('COMPROVANTE SUPRIMENTO')
        else
          DMOrcamento.frxSangriaSuprimento.variables['vTitulo'] := QuotedStr('COMPROVANTE SANGRIA');

        DMOrcamento.frxSangriaSuprimento.variables['vCaixa'] := QuotedStr(Copy(FormatFloat('000', DMOrcamento.fdqryTB_ECFECF_ID.AsInteger) + ' - ' + DMOrcamento.fdqryTB_ECFECF_DESCRICAO.AsString , 1, 48));
        DMOrcamento.frxSangriaSuprimento.variables['vUsuario'] := QuotedStr(Copy(FormatFloat('000', TGlobal.GetInstance.UsuId) + ' - ' + TGlobal.GetInstance.UsuNome , 1, 48));
        DMOrcamento.frxSangriaSuprimento.variables['vEspecie'] := QuotedStr(pEspecieMoeda);
        DMOrcamento.frxSangriaSuprimento.variables['vValor'] := QuotedStr(FormatCurr('####,0.00', pValor));
        DMOrcamento.frxSangriaSuprimento.variables['vDestino'] := QuotedStr(pObservacao);

        // Mostrar opção para escolher a impressora
        if (vImpImpressora = 'N') then
          DMOrcamento.frxSangriaSuprimento.PrintOptions.ShowDialog := False
        else
          DMOrcamento.frxSangriaSuprimento.PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (vImpPreview = 'N') then
        begin
          DMOrcamento.frxSangriaSuprimento.PrepareReport();
          DMOrcamento.frxSangriaSuprimento.Print;
        end
        else
          DMOrcamento.frxSangriaSuprimento.ShowReport();
      end
      else
      begin
        MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',  mtError, [mbOK], 0);
      end;
    end
    else
    begin
      try
        vLinha := 1;
        DMOrcamento.rdprtTICKET.OpcoesPreview.Preview := False;
        DMOrcamento.rdprtTICKET.Abrir;
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1,  '--------------------------------------------------------');
        Inc(vLinha);
        if (pTipo = 'S') then
          DMOrcamento.rdprtTICKET.ImpF(vLinha, 1, '** COMPROVANTE SUPRIMENTO **', [expandido])
        else
          DMOrcamento.rdprtTICKET.ImpF(vLinha, 1, '** COMPROVANTE    SANGRIA **', [expandido]);
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1,  '--------------------------------------------------------');
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'DATA EMISSAO: ' + FormatDateTime('DD/MM/YYYY', getNow));
        DMOrcamento.rdprtTICKET.Imp(vLinha, 45, 'HORA: ' + FormatDateTime('HH:MM', getNow));
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy('CAIXA:   ' + FormatFloat('000', DMOrcamento.fdqryTB_ECFECF_ID.AsInteger) + ' - ' + DMOrcamento.fdqryTB_ECFECF_DESCRICAO.AsString , 1, 48));
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy('USUARIO: ' + FormatFloat('000', TGlobal.GetInstance.UsuId) + ' - ' + TGlobal.GetInstance.UsuNome , 1, 48));
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, Copy(pEspecieMoeda, 1, 45));
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 46, '###,##0.00', pValor, []);
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, Copy(pObservacao, 1, 56));
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
        Inc(vLinha);
        Inc(vLinha);
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 02, 'ASS: ___________________________________________________');
        Inc(vLinha);
        Inc(vLinha);
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
        Inc(vLinha);
        Inc(vLinha);
        Inc(vLinha);
        DMOrcamento.rdprtTICKET.TamanhoQteLinhas := vLinha;
      finally
        DMOrcamento.rdprtTICKET.Fechar;
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

function ImprimirLegendaProduto(pStatus: string): string;
begin
  Result := EmptyStr;
  if (pStatus = 'N') then
    Result := '*'
  else
  if (pStatus = 'P') then
    Result := '**'
  else
  if (pStatus = 'Q') then
    Result := '***'
  else
  if (pStatus = 'D') then
    Result := '****';
end;

procedure MostrarMensagem(pMensagem: string);
begin
  Application.CreateForm(TFrmProdutoNaoCadastrado, FrmProdutoNaoCadastrado);
  try
    FrmProdutoNaoCadastrado.Width := 900;
    FrmProdutoNaoCadastrado.vDescricao := pMensagem;
    FrmProdutoNaoCadastrado.ShowModal;
  finally
    FreeAndNil(FrmProdutoNaoCadastrado);
  end;
end;

Function VerificaSeProdutoFracionado(pECF: Integer; pUnidade: string): Integer;
var
  Query: TFDQuery;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                       ');
    Query.SQL.Add('    tb_ecf_un_fracionado.unf_empresa                         ');
    Query.SQL.Add('from tb_ecf_un_fracionado                                    ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_ecf_un_fracionado.unf_empresa = :unf_empresa)      ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_ecf_un_fracionado.unf_ecf = :unf_ecf)              ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_ecf_un_fracionado.unf_unidade = :unf_unidade)      ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('unf_ecf').AsInteger     := pECF;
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

procedure LeConfiguracaoOrcamento;
begin
  vImpPreview     := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString;
  vImpImpressora  := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP.AsString;
  vImpArquivo     := DMOrcamento.fdqryTB_ECFECF_ARQUIVO_IMPRESSAO.AsString;
  vImpPromissoria := DMOrcamento.fdqryTB_ECFECF_ARQUIVO_PROMISSORIA.AsString;
  vImpSanSup      := DMOrcamento.fdqryTB_ECFECF_ARQUIVO_SAN_SUP.AsString;
  vImpTipo        := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA.AsString;
  vImpOrdem       := DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString;
  vImpAoGravar    := DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR.AsString;
  vImpNomeEmpresa := DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA.AsString;
  vModImpressao   := DMOrcamento.fdqryTB_ECFECF_MODELO_IMPRESSAO.AsString;
end;

procedure ImprimirTicketOrcamento(pOrcamento: Integer; pPerguntar: Boolean);
begin
  try
    UClassOrcamento.LeConfiguracaoOrcamento;

    if (pPerguntar = False) then
    begin
      if (vImpAoGravar <> 'S') then
        Exit;
    end;

    if vModImpressao = 'B' then
    begin
      if (vImpTipo = 'F') then
      begin
        UClassOrcamento.GerarTicket(pOrcamento, pPerguntar);
        exit;
      end
      else
      begin
        if (pOrcamento > 0) then
        begin
          if (vImpTipo = 'B') then
          begin
            if (vImpTipo = 'R') then
              UClassOrcamento.ImprimirOrcamento(pOrcamento)
            else
            if (vImpTipo = 'P') then
            begin
              if (UClassOrcamento.CarregarConfiguracaoPosPrinter) then
                UClassOrcamento.ImprimirOrcamentoPosPrinter(pOrcamento)
              else
                MessageDlg('FALHA NA IMPRESSORA! VERIFIQUE!',  mtError, [mbOK], 0);
            end;
          end
        end
      end;
    end
    else
    begin
      DMOrcamento.rdprtA4.TamanhoQteLinhas := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA.AsInteger;
      UClassOrcamento.ImprimeOrcamentoA4(pOrcamento);
    end;

    UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);
    try
      if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
      begin
        if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
        begin
          if (DMOrcamento.fdqryTB_ECFECF_MODELO_IMPRESSAO.AsString = 'B') then
          begin
            if (vImpTipo = 'R') then
              UClassOrcamento.ImprimirPromissorias(pOrcamento)
            else
            if (vImpTipo = 'P') then
            begin
              if (UClassOrcamento.CarregarConfiguracaoPosPrinter) then
                UClassOrcamento.ImprimirPromissoriasPosPrinter(pOrcamento)
              else
                MessageDlg('FALHA NA IMPRESSORA! VERIFIQUE!',  mtError, [mbOK], 0);
            end;
          end
          else
            UClassOrcamento.ImprimirPromissoriasA4(pOrcamento);
        end;
      end;
    finally
      UClassOrcamento.FecharQueryImpPromissoria();
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure GerarTicket(pOrcamento: Integer; pPerguntar: Boolean);
begin
  try
    if FileExists(vImpArquivo) then
    begin
      UClassOrcamento.AbrirQueryImpressao(pOrcamento);
      UClassOrcamento.AbrirQueryImpressaoItensFast(pOrcamento, vImpOrdem);
      UClassOrcamento.AbrirQueryImpressaoPromissoriasA4(pOrcamento);

      with DMOrcamento.frxCupom do
      begin
        // Abro o arquivo para impressão
        Clear;
        LoadFromFile(vImpArquivo);
        PrintOptions.PrintMode := pmDefault;

        if (vImpNomeEmpresa = 'S') then
        begin
          variables['vMostraDados']:= QuotedStr('S');
          variables['vEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
          variables['vDadosEmpresa']:= TGlobal.GetInstance.EmpEndereco + ', ' +
                                                            TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                            TGlobal.GetInstance.CidNome     + ' - ' +
                                                            TGlobal.GetInstance.EstSigla    + ' - ' +
                                                            TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                            TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
        end
        else
        begin
          variables['vMostraDados']:= QuotedStr('N');
          variables['vEmpresa']:= QuotedStr('TICKET ORCAMENTO');
        end;

        //Imprimir restante na conta do cliente
        if ((DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') and
           (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger))
        then
        begin
          UclassOrcamento.AbrirQueryValorAbertoCliente(DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
          //variables['vValorRestante']:= QuotedStr(FormatCurr('##,##0.00', (DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency - DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency)));
          variables['vValorRestante']:= QuotedStr(FormatCurr('##,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency));
          dmorcamento.fdqryValorAbertoCliente.Close;
        end
        else
          variables['vMostraRestante']:= QuotedStr('N');

        //Imprimir vendedor
        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
          variables['vMostraVendedor']:= QuotedStr('S')
        else
          variables['vMostraVendedor']:= QuotedStr('N');

        // Mostrar opção para escolher a impressora
        if (vImpImpressora = 'N') then
          PrintOptions.ShowDialog := False
        else
          PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (vImpPreview = 'N') then
        begin
          PrepareReport();
          Print;
        end
        else
          ShowReport();
      end;

      if ((DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) and FileExists(vImpPromissoria)) then
      begin
        if (pPerguntar = True) then
        begin
          if (MessageDlg('Deseja Imprimir as Promissórias do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
          begin
            UClassOrcamento.FecharQueryImpressao;
            Exit;
          end;
        end;

        if (DMOrcamento.fdqryTB_ECFECF_TIPO_PROMISSORIA.AsString <> 'S') then
        begin
          DMOrcamento.fdqryIMP_PROMISSORIAS.First;
          while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
          begin
            // Abrir Query de promissórias
            UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(DMOrcamento.fdqryIMP_PROMISSORIASREC_ID.AsInteger, 0);
            // Abrir o arquivo para impressão
            DMOrcamento.frxPromissorias.Clear;
            DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);
            DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);

            // Mostrar opção para escolher a impressora
            if (vImpImpressora = 'N') then
              DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
            else
              DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

            // Mostrar Preview
            if (vImpPreview = 'N') then
            begin
              DMOrcamento.frxPromissorias.PrepareReport();
              DMOrcamento.frxPromissorias.Print;
            end
            else
              DMOrcamento.frxPromissorias.ShowReport();

            DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
            DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
          end;
        end
        else
        begin
          // Abrir Query de promissórias
          UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(0, DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger);
          // Abrir o arquivo para impressão
          DMOrcamento.frxPromissorias.Clear;
          DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);
          DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);

          // Mostrar opção para escolher a impressora
          if (vImpImpressora = 'N') then
            DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
          else
            DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

          // Mostrar Preview
          if (vImpPreview = 'N') then
          begin
            DMOrcamento.frxPromissorias.PrepareReport();
            DMOrcamento.frxPromissorias.Print;
          end
          else
            DMOrcamento.frxPromissorias.ShowReport();
        end;
      end;
    end
    else
    begin
      MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',  mtError, [mbOK], 0);
    end;
  finally
    UClassOrcamento.FecharQueryImpressao;
    UClassOrcamento.FecharQueryImpPromissoria();
  end;
end;

procedure PreencerDadosCancelamento(pUsuariocan, pMotivo: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_orcamento                                             ');
    Query.SQL.Add('   set orc_usu_cancelou = :orc_usu_cancelou,                    ');
    Query.SQL.Add('       orc_usu_dt_cancelado = :orc_usu_dt_cancelado,            ');
    Query.SQL.Add('       orc_motivo_cancelou = :orc_motivo_cancelou               ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_orcamento.orc_empresa = :orc_empresa)                 ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_orcamento.orc_id = :orc_id)                           ');
    Query.SQL.Add('   )                                                            ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;

    if (pUsuariocan <> EmptyStr) then
    begin
      Query.ParamByName('orc_usu_cancelou').AsString := pUsuariocan;
      Query.ParamByName('orc_usu_dt_cancelado').AsDateTime := getNow;
      Query.ParamByName('orc_motivo_cancelou').AsString := pMotivo;
    end
    else
    begin
      Query.ParamByName('orc_usu_cancelou').AsString := EmptyStr;
      Query.ParamByName('orc_usu_dt_cancelado').AsDateTime := 0;
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;
end.
