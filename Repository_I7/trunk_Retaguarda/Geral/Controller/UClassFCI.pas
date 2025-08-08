unit UClassFCI;

interface

uses UDmFCI, SysUtils, Forms, ACBrSintegra, UClassGlobal, System.DateUtils, db, FireDAC.Comp.Client,
  UDMBase, StrUtils, Classes, Dialogs, UClassProduto;

type
  TFCIProduto = class
    FFcipFci: Integer;
    FFcipProduto: Integer;
    FFcipNomeProduto: string;
    FFcipNcm: string;
    FFcipGtin: string;
    FFcipUnidade: string;
    FFcipValorSaidaInterestadual: Currency;
    FFcipValorParcelaImportacao: Currency;
    FFcipConteudoImportacao: Currency;
    FFcipCIAtual: Currency;
    FFcipCodigoFci: string;
    FFcipIndicadorValidacao: string;
    FFcipValorTotalSaida: Currency;
    FFcipQtdeSaida: Currency;
    FFcipValorIcmsSaida: Currency;
    FFcipValorIpiSaida: Currency;
    FFcipValorTotalImportacao: Currency;
    FFcipQtdeImportacao: Currency;
    FFcipValorICMSImportacao: Currency;
    FFcipValorIPIImportacao: Currency;

    Published
      property FcipFci             : Integer         read FFcipFci                     write FFcipFci;
      property FcipProduto         : Integer         read FFcipProduto                 write FFcipProduto;
      property FcipNomeProduto     : string          read FFcipNomeProduto             write FFcipNomeProduto;
      property FcipNcm             : string          read FFcipNcm                     write FFcipNcm;
      property FcipGtin            : string          read FFcipGtin                    write FFcipGtin;
      property FcipUnidade         : string          read FFcipUnidade                 write FFcipUnidade;
      property FcipValorSaidaInterestadual: Currency read FFcipValorSaidaInterestadual write FFcipValorSaidaInterestadual;
      property FcipValorParcelaImportacao: Currency  read FFcipValorParcelaImportacao  write FFcipValorParcelaImportacao;
      property FcipCIAtual         : Currency        read FFcipCIAtual                 write FFcipCIAtual;
      property FcipConteudoImportacao: Currency      read FFcipConteudoImportacao      write FFcipConteudoImportacao;
      property FcipValorTotalSaida: Currency         read FFcipValorTotalSaida         write FFcipValorTotalSaida;
      property FcipQtdeSaida: Currency               read FFcipQtdeSaida               write FFcipQtdeSaida;
      property FcipValorIcmsSaida: Currency          read FFcipValorIcmsSaida          write FFcipValorIcmsSaida;
      property FcipValorIpiSaida: Currency           read FFcipValorIpiSaida           write FFcipValorIpiSaida;
      property FcipValorTotalImportacao: Currency    read FFcipValorTotalImportacao    write FFcipValorTotalImportacao;
      property FcipValorICMSImportacao: Currency     read FFcipValorICMSImportacao     write FFcipValorICMSImportacao;
      property FcipQtdeImportacao: Currency          read FFcipQtdeImportacao          write FFcipQtdeImportacao;
      property FcipValorIPIImportacao: Currency      read FFcipValorIPIImportacao      write FFcipValorIPIImportacao;
      property FcipCodigoFci: string                 read FFcipCodigoFci               write FFcipCodigoFci;
      property FcipIndicadorValidacao: string        read FFcipIndicadorValidacao      write FFcipIndicadorValidacao;
  end;

  TFCIInsumos = class
    FFciiFci             : Integer;
    FFciiProduto         : Integer;
    FFciiInsumo          : Integer;
    FFciiQuantidade      : Currency;
    FFciiIcmsOrigem      : string;
    FFciiValorCompra     : Currency;
    FFciiQtdeCompra      : Currency;
    FFciiValorMedio      : Currency;
    FFciiValorImportado  : Currency;
    FFciiImportacao      : Currency;
    FFciiUnidade         : string;

    Published
      property FciiFci             : Integer  read FFciiFci             write FFciiFci           ;
      property FciiProduto         : Integer  read FFciiProduto         write FFciiProduto       ;
      property FciiInsumo          : Integer  read FFciiInsumo          write FFciiInsumo        ;
      property FciiQuantidade      : Currency read FFciiQuantidade      write FFciiQuantidade    ;
      property FciiIcmsOrigem      : string   read FFciiIcmsOrigem      write FFciiIcmsOrigem    ;
      property FciiValorCompra     : Currency read FFciiValorCompra     write FFciiValorCompra   ;
      property FciiQtdeCompra      : Currency read FFciiQtdeCompra      write FFciiQtdeCompra    ;
      property FciiValorMedio      : Currency read FFciiValorMedio      write FFciiValorMedio    ;
      property FciiValorImportado  : Currency read FFciiValorImportado  write FFciiValorImportado;
      property FciiImportacao      : Currency read FFciiImportacao      write FFciiImportacao    ;
      property FciiUnidade         : string   read FFciiUnidade         write FFciiUnidade       ;
  end;


procedure AbrirQueryLista;
procedure FecharQueryLista;
procedure AbrirQuery(pAbertura: TParametro);
procedure FecharQuery;
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);

// Produtos
procedure IncluirFCIProduto(pFCIProduto: TFCIProduto);
procedure CarregarProdutosFCI();
procedure AbrirQueryListaProdutos(pAbertura: TParametro);
procedure FecharQueryListaProdutos();
procedure ExcluirFCIProduto(pFCI: integer);
procedure CalcularValorSaidaFCI(pDataInicial, pDataFinal: TDate; var pFCIProduto: TFCIProduto);

// Insumos
procedure AbrirQueryListaInsumos(pAbertura: TParametro);
procedure FecharQueryListaInsumos();
procedure FiltrarQueryInsumos(pProduto: Integer);
procedure IncluirFCIInsumo(pFCIInsumo: TFCIInsumos);
procedure ExcluirFCIInsumos(pFCI: integer);
procedure CarregarInsumosFCI(pFCI, pProduto: Integer);
function CalcularParcelaImportacao(pProduto: Integer): Currency;
procedure CalcularValorCompraInsumo(pDataInicial, pDataFinal: TDate; var pFCIInsumo: TFCIInsumos);
procedure TXTCriarArquivo(pNomeArquivo: string);
procedure TXTEscreverLinhaArquivo(pLinha: string);
procedure TXTFecharArquivo();
function Parsing(Char, Str: string; Count: Integer): string;

procedure GerarArquivo();
procedure LerArquivoRetorno(pArquivo: string);


var
  ArqTxt: TextFile;
  vNomeArquivo: string;

implementation

procedure AbrirQueryLista;
begin
  DMFCI.fdqryLISTA_FCI.Close;
  DMFCI.fdqryLISTA_FCI.ParamByName('fci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFCI.fdqryLISTA_FCI.Open();
end;

procedure FecharQueryLista;
begin
  DMFCI.fdqryLISTA_FCI.Close;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassFCI.AbrirQueryListaProdutos(pAbertura);

  UClassFCI.AbrirQueryListaInsumos(pAbertura);
  //Abrir Query
  DMFCI.fdqryTB_FCI.Close;
  DMFCI.fdqryTB_FCI.ParamByName('fci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFCI.fdqryTB_FCI.ParamByName('fci_id').AsInteger := pAbertura.pInteger01;
  DMFCI.fdqryTB_FCI.Open;
end;

procedure FecharQuery;
begin
  DMFCI.fdqryLISTA_FCI_PRODUTO.Close;
  DMFCI.fdqryLISTA_FCI_INSUMOS.Close;
  DMFCI.fdqryTB_FCI.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFCI.fdtrnsFCI.StartTransaction;
  DMFCI.fdqryTB_FCI.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFCI.fdqryTB_FCI.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFCI.fdqryTB_FCIFCI_EMPRESA.AsInteger     := TGlobal.GetInstance.EmpId;
    DMFCI.fdqryTB_FCIFCI_ID.AsInteger          := TGlobal.GetInstance.proximoID('TB_FCI');
    pAbertura.pInteger01 := DMFCI.fdqryTB_FCIFCI_ID.AsInteger;
    DMFCI.fdqryTB_FCIFCI_DT_EMISSAO.AsDateTime := getDate;
    DMFCI.fdqryTB_FCIFCI_DT_LANCAMENTO.AsDateTime := getNow;
    DMFCI.fdqryTB_FCIFCI_USUARIO.AsInteger     := TGlobal.GetInstance.UsuId;
    DMFCI.fdqryTB_FCIFCI_STATUS.AsString       := 'A';

    DMFCI.fdqryTB_FCI.Post;
    AbrirQuery(pAbertura);
    DMFCI.fdqryTB_FCI.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMFCI.fdqryTB_FCI.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFCI.fdqryTB_FCI.State in [dsEdit, dsInsert]) then
        DMFCI.fdqryTB_FCI.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFCI.fdqryTB_FCI.Delete;
    end;
    if (DMFCI.fdtrnsFCI.Active) then
      DMFCI.fdtrnsFCI.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFCI.fdqryTB_FCI.State in [dsEdit]) then
      DMFCI.fdqryTB_FCI.Cancel;
    if (DMFCI.fdtrnsFCI.Active) then
      DMFCI.fdtrnsFCI.Rollback;
  end;
  UClassFCI.FecharQuery;
end;

procedure IncluirFCIProduto(pFCIProduto: TFCIProduto);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' insert into TB_FCI_PRODUTO (FCIP_EMPRESA,                  ');
    Query.SQL.Add('                            FCIP_FCI,                       ');
    Query.SQL.Add('                            FCIP_PRODUTO,                   ');
    Query.SQL.Add('                            FCIP_NOME_PRODUTO,              ');
    Query.SQL.Add('                            FCIP_CI_ATUAL,                  ');
    Query.SQL.Add('                            FCIP_NCM,                       ');
    Query.SQL.Add('                            FCIP_GTIN,                      ');
    Query.SQL.Add('                            FCIP_UNIDADE,                   ');
    Query.SQL.Add('                            FCIP_VALOR_SAIDA_INTERESTADUAL, ');
    Query.SQL.Add('                            FCIP_VALOR_PARCELA_IMPORTACAO,  ');
    Query.SQL.Add('                            FCIP_CONTEUDO_IMPORTACAO,       ');
    Query.SQL.Add('                            FCIP_CODIGO_FCI,                ');
    Query.SQL.Add('                            FCIP_INDICADOR_VALIDACAO)       ');
    Query.SQL.Add('                   values (:FCIP_EMPRESA,                   ');
    Query.SQL.Add('                           :FCIP_FCI,                       ');
    Query.SQL.Add('                           :FCIP_PRODUTO,                   ');
    Query.SQL.Add('                           :FCIP_NOME_PRODUTO,              ');
    Query.SQL.Add('                           :FCIP_CI_ATUAL,                  ');
    Query.SQL.Add('                           :FCIP_NCM,                       ');
    Query.SQL.Add('                           :FCIP_GTIN,                      ');
    Query.SQL.Add('                           :FCIP_UNIDADE,                   ');
    Query.SQL.Add('                           :FCIP_VALOR_SAIDA_INTERESTADUAL, ');
    Query.SQL.Add('                           :FCIP_VALOR_PARCELA_IMPORTACAO,  ');
    Query.SQL.Add('                           :FCIP_CONTEUDO_IMPORTACAO,       ');
    Query.SQL.Add('                           :FCIP_CODIGO_FCI,                ');
    Query.SQL.Add('                           :FCIP_INDICADOR_VALIDACAO)       ');

    Query.ParamByName('FCIP_EMPRESA').AsInteger                     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCIP_FCI').AsInteger                         := pFCIProduto.FcipFci;
    Query.ParamByName('FCIP_PRODUTO').AsInteger                     := pFCIProduto.FcipProduto;
    Query.ParamByName('FCIP_NOME_PRODUTO').AsString                 := pFCIProduto.FcipNomeProduto;
    Query.ParamByName('FCIP_NCM').AsString                          := pFCIProduto.FcipNcm;
    Query.ParamByName('FCIP_GTIN').AsString                         := pFCIProduto.FcipGtin;
    Query.ParamByName('FCIP_UNIDADE').AsString                      := pFCIProduto.FcipUnidade;
    Query.ParamByName('FCIP_VALOR_SAIDA_INTERESTADUAL').AsCurrency  := pFCIProduto.FcipValorSaidaInterestadual;
    Query.ParamByName('FCIP_VALOR_PARCELA_IMPORTACAO').AsCurrency   := pFCIProduto.FcipValorParcelaImportacao;
    Query.ParamByName('FCIP_CONTEUDO_IMPORTACAO').AsCurrency        := pFCIProduto.FcipConteudoImportacao;
    Query.ParamByName('FCIP_CI_ATUAL').AsCurrency                   := pFCIProduto.FcipCIAtual;
    Query.ParamByName('FCIP_CODIGO_FCI').AsString                   := pFCIProduto.FcipCodigoFci;
    Query.ParamByName('FCIP_INDICADOR_VALIDACAO').AsString          := pFCIProduto.FcipIndicadorValidacao;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CarregarProdutosFCI();
var
  Query: TFDQuery;
  vFCIProduto: TFCIProduto;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_produto,                      ');
    Query.SQL.Add('    tb_produto_tributo.prdt_conteudo_importacao,          ');
    Query.SQL.Add('    tb_produto.prd_descricao,                             ');
    Query.SQL.Add('    tb_produto.prd_ncm,                                   ');
    Query.SQL.Add('    tb_produto.prd_un_venda                               ');
    Query.SQL.Add('from tb_produto_tributo                                   ');
    Query.SQL.Add('   inner join tb_produto on (tb_produto_tributo.prdt_empresa = tb_produto.prd_empresa) and (tb_produto_tributo.prdt_produto = tb_produto.prd_id) ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto_tributo.prdt_empresa = :prdt_empresa)   ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_produto.prd_status <> ''I'')                    ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_produto_tributo.prdt_calcula_fci = ''S'')       ');

    Query.ParamByName('prdt_empresa').AsInteger := TGLobal.GetInstance.EmpId;
    Query.Open();
    Query.First;
    while not(query.Eof) do
    begin
      // Incluir Produto FCI
      vFCIProduto := TFCIProduto.Create;
      try
       vFCIProduto.FcipFci         := DMFCI.fdqryTB_FCIFCI_ID.AsInteger;
       vFCIProduto.FcipProduto     := Query.FieldByName('prdt_produto').AsInteger;
       vFCIProduto.FcipNomeProduto := Query.FieldByName('prd_descricao').AsString;
       vFCIProduto.FcipCIAtual     := Query.FieldByName('prdt_conteudo_importacao').AsCurrency;
       vFCIProduto.FcipNcm         := Query.FieldByName('prd_ncm').AsString;
       vFCIProduto.FcipGtin        := Query.FieldByName('prdt_produto').AsString;
       vFCIProduto.FcipUnidade     := Query.FieldByName('prd_un_venda').AsString;
       vFCIProduto.FcipValorSaidaInterestadual := 0;
       vFCIProduto.FcipValorParcelaImportacao := 0;
       vFCIProduto.FcipValorTotalSaida := 0;
       vFCIProduto.FcipValorIcmsSaida := 0;
       vFCIProduto.FcipValorIpiSaida := 0;
       vFCIProduto.FcipQtdeSaida := 0;
       vFCIProduto.FcipValorTotalImportacao := 0;
       vFCIProduto.FcipValorICMSImportacao := 0;
       vFCIProduto.FcipValorIPIImportacao := 0;
       vFCIProduto.FcipQtdeImportacao := 0;

       // Calcular Saídas
       UClassFCI.CalcularValorSaidaFCI(DMFCI.fdqryTB_FCIFCI_DT_INICIAL.AsDateTime, DMFCI.fdqryTB_FCIFCI_DT_FINAL.AsDateTime, vFCIProduto);
       // Calcular Valor dos Isumos
       UClassFCI.CarregarInsumosFCI(DMFCI.fdqryTB_FCIFCI_ID.AsInteger, vFCIProduto.FcipProduto);
       // Calcular Parcela de Importação
       vFCIProduto.FcipValorParcelaImportacao := UClassFCI.CalcularParcelaImportacao(vFCIProduto.FcipProduto);
       // Calcular CI - Conteudo de Importação (%)
       if (vFCIProduto.FcipValorSaidaInterestadual > 0) then
         vFCIProduto.FcipConteudoImportacao := TGlobal.GetInstance.Arredondar((vFCIProduto.FcipValorParcelaImportacao * 100 / vFCIProduto.FcipValorSaidaInterestadual), 2)
       else
         vFCIProduto.FcipConteudoImportacao := 0;

       UClassFCI.IncluirFCIProduto(vFCIProduto);

      finally
       FreeAndNil(vFCIProduto);
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
    DMFCI.fdqryLISTA_FCI_PRODUTO.Refresh;
  end;

end;

procedure AbrirQueryListaProdutos(pAbertura: TParametro);
begin
  DMFCI.fdqryLISTA_FCI_PRODUTO.Close;
  DMFCI.fdqryLISTA_FCI_PRODUTO.ParamByName('fcip_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMFCI.fdqryLISTA_FCI_PRODUTO.ParamByName('fcip_fci').AsInteger     := pAbertura.pInteger01;
  DMFCI.fdqryLISTA_FCI_PRODUTO.Open;
end;

procedure FecharQueryListaProdutos();
begin
  DMFCI.fdqryLISTA_FCI_PRODUTO.Close;
end;

procedure ExcluirFCIProduto(pFCI: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_fci_produto               ');
    Query.SQL.Add(' where (fcip_empresa = :fcip_empresa) and       ');
    Query.SQL.Add('      (fcip_fci = :fcip_fci)  ');
    Query.ParamByName('fcip_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fcip_fci').AsInteger := pFCI;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorSaidaFCI(pDataInicial, pDataFinal: TDate; var pFCIProduto: TFCIProduto);
var
  Query: TFDQuery;
  procedure MontarQuerySaidasInterEstadual(pInterEstadual: Boolean);
  begin
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                        ');
    Query.SQL.Add('   tb_nota_fiscal_item.nfi_produto,                                           ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_quantidade),0) as nfi_quantidade,     ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_valor_total),0) as nfi_valor_total,   ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_icms_valor),0) as nfi_icms_valor,     ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_ipi_valor),0) as nfi_ipi_valor        ');
    Query.SQL.Add('from tb_nota_fiscal_item                                                      ');
    Query.SQL.Add('   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)               ');
    Query.SQL.Add('   left outer join tb_cliente on (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)                                         ');
    Query.SQL.Add('   left outer join tb_fornecedor on (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id)                             ');
    Query.SQL.Add('   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
    Query.SQL.Add('   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)              ');
    Query.SQL.Add('   left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_cidade = tb_cidade_for.cid_id)                                                                                      ');
    Query.SQL.Add('   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid_estado = tb_estado_for.est_id)                                                                                   ');
    Query.SQL.Add('   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_cidade = tb_cidade_cli.cid_id)                                                                                      ');
    Query.SQL.Add('   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid_estado = tb_estado_cli.est_id)                                                                                   ');
    Query.SQL.Add('where                                                                                                  ');
    Query.SQL.Add('   (                                                                                                   ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                  ');
    Query.SQL.Add('   and                                                                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_produto = :nfi_produto)                                                 ');
    Query.SQL.Add('   and                                                                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_entrada_saida = ''S'')                                                        ');
    Query.SQL.Add('   and                                                                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status in (''T'', ''E''))                                                     ');
    Query.SQL.Add('   and                                                                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                             ');
    if (pInterEstadual) then
    begin
      Query.SQL.Add('   and                                                                                                 ');
      Query.SQL.Add('      (case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_estado_cli.est_sigla    ');
      Query.SQL.Add('                                                         when ''F'' then tb_estado_for.est_sigla       ');
      Query.SQL.Add('                                                         end <> :uf)                                   ');
    end;
    Query.SQL.Add('   )                                                                                                   ');
    Query.SQL.Add('  group by tb_nota_fiscal_item.nfi_produto                                                             ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_produto').AsInteger := pFCIProduto.FcipProduto;
    Query.ParamByName('data_inicial').AsDate := pDataInicial;
    Query.ParamByName('data_final').AsDate := pDataFinal;
    if (pInterEstadual) then
      Query.ParamByName('uf').AsString := TGlobal.GetInstance.EstSigla;
    Query.Open();
  end;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    // 1º - Verificar Saídas InterEstaduais
    MontarQuerySaidasInterEstadual(True);
    if (Query.FieldByName('nfi_valor_total').AsCurrency > 0) then
    begin
      pFCIProduto.FcipQtdeSaida       := Query.FieldByName('nfi_quantidade').AsCurrency;
      pFCIProduto.FcipValorTotalSaida := Query.FieldByName('nfi_valor_total').AsCurrency;
      pFCIProduto.FcipValorIcmsSaida  := Query.FieldByName('nfi_icms_valor').AsCurrency;
      pFCIProduto.FcipValorIpiSaida   := Query.FieldByName('nfi_ipi_valor').AsCurrency;
      pFCIProduto.FcipValorSaidaInterestadual := Tglobal.GetInstance.Arredondar((pFCIProduto.FcipValorTotalSaida - pFCIProduto.FcipValorIcmsSaida - pFCIProduto.FcipValorIpiSaida) / pFCIProduto.FcipQtdeSaida, 2);
      exit;
    end;

    // 2º - Verificar Saídas internas
    MontarQuerySaidasInterEstadual(False);
    if (Query.FieldByName('nfi_valor_total').AsCurrency > 0) then
    begin
      pFCIProduto.FcipQtdeSaida       := Query.FieldByName('nfi_quantidade').AsCurrency;
      pFCIProduto.FcipValorTotalSaida := Query.FieldByName('nfi_valor_total').AsCurrency;
      pFCIProduto.FcipValorIcmsSaida  := Query.FieldByName('nfi_icms_valor').AsCurrency;
      pFCIProduto.FcipValorIpiSaida   := Query.FieldByName('nfi_ipi_valor').AsCurrency;
      pFCIProduto.FcipValorSaidaInterestadual := Tglobal.GetInstance.Arredondar((pFCIProduto.FcipValorTotalSaida - pFCIProduto.FcipValorIcmsSaida - pFCIProduto.FcipValorIpiSaida) / pFCIProduto.FcipQtdeSaida, 2);
      exit;
    end;

  finally
    FreeAndNil(Query);
  end;
end;

// Insumos
procedure AbrirQueryListaInsumos(pAbertura: TParametro);
begin
  DMFCI.fdqryLISTA_FCI_INSUMOS.Close;
  DMFCI.fdqryLISTA_FCI_INSUMOS.ParamByName('fcii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFCI.fdqryLISTA_FCI_INSUMOS.ParamByName('fcii_fci').AsInteger := pAbertura.pInteger01;
  DMFCI.fdqryLISTA_FCI_INSUMOS.Open();

  // Filtrar Query Insumos
  if (DMFCI.fdqryLISTA_FCI_PRODUTO.Active) then
    UClassFCI.FiltrarQueryInsumos(DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_PRODUTO.AsInteger);
end;

procedure FecharQueryListaInsumos();
begin
  DMFCI.fdqryLISTA_FCI_INSUMOS.Close;
end;

procedure FiltrarQueryInsumos(pProduto: Integer);
begin
  if not(DMFCI.fdqryLISTA_FCI_INSUMOS.Active) then
    exit;

  DMFCI.fdqryLISTA_FCI_INSUMOS.Filtered := False;
  DMFCI.fdqryLISTA_FCI_INSUMOS.Filter := 'fcii_produto = ' + IntToStr(pProduto);
  DMFCI.fdqryLISTA_FCI_INSUMOS.Filtered := True;
end;

procedure IncluirFCIInsumo(pFCIInsumo: TFCIInsumos);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' insert into TB_FCI_INSUMOS (FCII_EMPRESA,         ');
    Query.SQL.Add('                             FCII_FCI,             ');
    Query.SQL.Add('                             FCII_PRODUTO,         ');
    Query.SQL.Add('                             FCII_INSUMO,          ');
    Query.SQL.Add('                             FCII_QUANTIDADE,      ');
    Query.SQL.Add('                             FCII_ICMS_ORIGEM,     ');
    Query.SQL.Add('                             FCII_VALOR_COMPRA,    ');
    Query.SQL.Add('                             FCII_QTDE_COMPRA,     ');
    Query.SQL.Add('                             FCII_VALOR_MEDIO,     ');
    Query.SQL.Add('                             FCII_VALOR_IMPORTADO, ');
    Query.SQL.Add('                             FCII_IMPORTACAO,      ');
    Query.SQL.Add('                             FCII_UNIDADE)         ');
    Query.SQL.Add('                    values (:FCII_EMPRESA,         ');
    Query.SQL.Add('                            :FCII_FCI,             ');
    Query.SQL.Add('                            :FCII_PRODUTO,         ');
    Query.SQL.Add('                            :FCII_INSUMO,          ');
    Query.SQL.Add('                            :FCII_QUANTIDADE,      ');
    Query.SQL.Add('                            :FCII_ICMS_ORIGEM,     ');
    Query.SQL.Add('                            :FCII_VALOR_COMPRA,    ');
    Query.SQL.Add('                            :FCII_QTDE_COMPRA,     ');
    Query.SQL.Add('                            :FCII_VALOR_MEDIO,     ');
    Query.SQL.Add('                            :FCII_VALOR_IMPORTADO, ');
    Query.SQL.Add('                            :FCII_IMPORTACAO,      ');
    Query.SQL.Add('                            :FCII_UNIDADE)         ');

    Query.ParamByName('FCII_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCII_FCI').AsInteger              := pFCIInsumo.FciiFci;
    Query.ParamByName('FCII_PRODUTO').AsInteger          := pFCIInsumo.FciiProduto;
    Query.ParamByName('FCII_INSUMO').AsInteger           := pFCIInsumo.FciiInsumo;
    Query.ParamByName('FCII_QUANTIDADE').AsCurrency      := pFCIInsumo.FciiQuantidade;
    Query.ParamByName('FCII_ICMS_ORIGEM').AsString       := pFCIInsumo.FciiIcmsOrigem;
    Query.ParamByName('FCII_VALOR_COMPRA').AsCurrency    := pFCIInsumo.FciiValorCompra;
    Query.ParamByName('FCII_QTDE_COMPRA').AsCurrency     := pFCIInsumo.FciiQtdeCompra;
    Query.ParamByName('FCII_VALOR_MEDIO').AsCurrency     := pFCIInsumo.FciiValorMedio;
    Query.ParamByName('FCII_VALOR_IMPORTADO').AsCurrency := pFCIInsumo.FciiValorImportado;
    Query.ParamByName('FCII_IMPORTACAO').AsCurrency      := pFCIInsumo.FciiImportacao;
    Query.ParamByName('FCII_UNIDADE').AsString           := pFCIInsumo.FciiUnidade;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirFCIInsumos(pFCI: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_fci_insumos               ');
    Query.SQL.Add(' where (fcii_empresa = :fcii_empresa) and       ');
    Query.SQL.Add('      (fcii_fci = :fcii_fci)  ');
    Query.ParamByName('fcii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fcii_fci').AsInteger := pFCI;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CarregarInsumosFCI(pFCI, pProduto: Integer);
var
  Query: TFDQuery;
  vFCIInsumos: TFCIInsumos;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                     ');
    Query.SQL.Add('    tb_produto_composicao.prdc_empresa,                    ');
    Query.SQL.Add('    tb_produto_composicao.prdc_produto,                    ');
    Query.SQL.Add('    tb_produto_composicao.prdc_materia_prima,              ');
    Query.SQL.Add('    tb_produto_composicao.prdc_quantidade,                 ');
    Query.SQL.Add('    tb_produto_composicao.prdc_unidade,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_origem                    ');
    Query.SQL.Add('    from tb_produto_composicao                             ');
    Query.SQL.Add('       inner join tb_produto_tributo on (tb_produto_composicao.prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto_composicao.prdc_materia_prima = tb_produto_tributo.prdt_produto) ');
    Query.SQL.Add('    where                                                  ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_produto_composicao.prdc_empresa = :prdc_empresa) ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_produto_composicao.prdc_produto = :prdc_produto) ');
    Query.SQL.Add('   )                                                       ');

    Query.ParamByName('prdc_empresa').AsInteger := TGLobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open();
    Query.First;
    while not(query.Eof) do
    begin
      // Incluir Produto FCI
      vFCIInsumos := TFCIInsumos.Create;
      try
        vFCIInsumos.FciiFci        := pFci;
        vFCIInsumos.FciiProduto    := pProduto;
        vFCIInsumos.FciiInsumo     := Query.FieldByName('prdc_materia_prima').AsInteger;
        vFCIInsumos.FciiQuantidade := Query.FieldByName('prdc_quantidade').AsCurrency;
        vFCIInsumos.FciiIcmsOrigem := Query.FieldByName('prdt_icms_origem').AsString;
        vFCIInsumos.FciiUnidade    := Query.FieldByName('prdc_unidade').AsString;
        vFCIInsumos.FciiValorCompra := 0;
        vFCIInsumos.FciiQtdeCompra  := 0;
        vFCIInsumos.FciiValorMedio  := 0;
        vFCIInsumos.FciiValorImportado := 0;

        case IndexStr(vFCIInsumos.FciiIcmsOrigem, ['0', '1', '2', '3', '4', '5', '6', '7', '8']) of
          0: vFCIInsumos.FciiImportacao  := 0;
          1: vFCIInsumos.FciiImportacao  := 100;
          2: vFCIInsumos.FciiImportacao  := 100;
          3: vFCIInsumos.FciiImportacao  := 50;
          4: vFCIInsumos.FciiImportacao  := 0;
          5: vFCIInsumos.FciiImportacao  := 0;
          6: vFCIInsumos.FciiImportacao  := 0;
          7: vFCIInsumos.FciiImportacao  := 0;
          8: vFCIInsumos.FciiImportacao  := 100;
        end;

        UClassFCI.CalcularValorCompraInsumo(DMFCI.fdqryTB_FCIFCI_DT_INICIAL.AsDateTime, DMFCI.fdqryTB_FCIFCI_DT_FINAL.AsDateTime, vFCIInsumos);
        UClassFCI.IncluirFCIInsumo(vFCIInsumos);
      finally
       FreeAndNil(vFCIInsumos);
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
    DMFCI.fdqryLISTA_FCI_INSUMOS.Refresh;
  end;
end;

function CalcularParcelaImportacao(pProduto: Integer): Currency;
var
  vValorParcelaImportacao: Currency;
begin
  vValorParcelaImportacao := 0;
  UClassFCI.FiltrarQueryInsumos(pProduto);
  DMFCI.fdqryLISTA_FCI_INSUMOS.DisableControls;
  try
    DMFCI.fdqryLISTA_FCI_INSUMOS.First;
    while not(DMFCI.fdqryLISTA_FCI_INSUMOS.Eof) do
    begin
      vValorParcelaImportacao := vValorParcelaImportacao + DMFCI.fdqryLISTA_FCI_INSUMOSFCII_VALOR_IMPORTADO.AsCurrency;
      DMFCI.fdqryLISTA_FCI_INSUMOS.Next;
    end;
  finally
    DMFCI.fdqryLISTA_FCI_INSUMOS.EnableControls;
  end;

  Result := TGlobal.GetInstance.Arredondar(vValorParcelaImportacao, 2);
end;

procedure CalcularValorCompraInsumo(pDataInicial, pDataFinal: TDate; var pFCIInsumo: TFCIInsumos);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFCI.fdtrnsFCI;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                             ');
    Query.SQL.Add('   tb_nota_fiscal_item.nfi_produto,                                 ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_quantidade), 0) as nfi_quantidade,       ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_valor_total), 0) as nfi_valor_total,     ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_icms_valor), 0) as nfi_icms_valor,       ');
    Query.SQL.Add('   coalesce(sum(tb_nota_fiscal_item.nfi_ipi_valor), 0) as nfi_ipi_valor          ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                            ');
    Query.SQL.Add('   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                ');
    Query.SQL.Add('   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)  ');
    Query.SQL.Add('   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)               ');
    Query.SQL.Add(' where                                                                      ');
    Query.SQL.Add('   (                                                                       ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                      ');
    Query.SQL.Add('   and                                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_produto = :nfi_produto)                     ');
    Query.SQL.Add('   and                                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_entrada_saida = ''E'')                            ');
    Query.SQL.Add('   and                                                                     ');
    Query.SQL.Add('      (                                                                    ');
    Query.SQL.Add('         (                                                                 ');
    Query.SQL.Add('            (tb_natureza_operacao.nop_emitir_receber = ''E'')              ');
    Query.SQL.Add('           and                                                             ');
    Query.SQL.Add('            (tb_nota_fiscal.nf_importacao = ''S'')                         ');
    Query.SQL.Add('           and                                                             ');
    Query.SQL.Add('            (                                                              ');
    Query.SQL.Add('               (tb_nota_fiscal.nf_status = ''T'')                          ');
    Query.SQL.Add('            or                                                             ');
    Query.SQL.Add('               (tb_nota_fiscal.nf_status = ''E'')                          ');
    Query.SQL.Add('            )                                                              ');
    Query.SQL.Add('         )                                                                 ');
    Query.SQL.Add('      or                                                                   ');
    Query.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber = ''R'')                 ');
    Query.SQL.Add('      )                                                                    ');
    Query.SQL.Add('   and                                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final) ');
    Query.SQL.Add('   )                                                                       ');
    Query.SQL.Add('  group by tb_nota_fiscal_item.nfi_produto                                 ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_produto').AsInteger := pFCIInsumo.FciiInsumo;
    Query.ParamByName('data_inicial').AsDate := pDataInicial;
    Query.ParamByName('data_final').AsDate := pDataFinal;

    Query.Open;

    if (Query.FieldByName('nfi_valor_total').AsCurrency > 0) then
    begin
      pFCIInsumo.FciiQtdeCompra     := Query.FieldByName('nfi_quantidade').AsCurrency;
      pFCIInsumo.FciiValorCompra    := Query.FieldByName('nfi_valor_total').AsCurrency - Query.FieldByName('nfi_icms_valor').AsCurrency - Query.FieldByName('nfi_ipi_valor').AsCurrency;
      pFCIInsumo.FciiValorMedio     := TGlobal.GetInstance.Arredondar((pFCIInsumo.FciiValorCompra / pFCIInsumo.FciiQtdeCompra), 2);
      pFCIInsumo.FciiValorImportado := TGlobal.GetInstance.Arredondar((pFCIInsumo.FciiValorMedio * pFCIInsumo.FciiImportacao / 100) * pFCIInsumo.FciiQuantidade , 2);
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TXTCriarArquivo(pNomeArquivo: string);
begin
  AssignFile(ArqTxt, pNomeArquivo, TEncoding.UTF8.CodePage);
  Rewrite(ArqTxt);
  Append(ArqTxt); //Cria o arquivo
//  Write(ArqTxt, #239+#187+#191);
end;

procedure TXTEscreverLinhaArquivo(pLinha: string);
begin
  Writeln(ArqTxt, pLinha);
end;

procedure TXTFecharArquivo();
begin
  Closefile(ArqTxt); //fecha o handle de arquivo
end;

function Parsing(Char, Str: string; Count: Integer): string;
var
  i: Integer;
  strResult: string;
begin
  if Str[Length(Str)] <> Char then
    Str := Str + Char;
  for i := 1 to Count do
  begin
    strResult := Copy(Str, 0, Pos(Char, Str) - 1);
    Str := Copy(Str, Pos(Char, Str) + 1, Length(Str));
  end;
  Result := strResult;
end;

procedure GerarArquivo();
var
  vLinha: string;
  vQtdeRegistros: Integer;
  vRegistro: TBookmark;
begin
  vQtdeRegistros := 0;
  vRegistro := DMFCI.fdqryLISTA_FCI_PRODUTO.GetBookmark;
  try
    if (not (DirectoryExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'FCI\'))) then
      CreateDir(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'FCI\');
    vNomeArquivo := TGlobal.GetInstance.EmpCaminhoDocFiscais + 'FCI\FCI' + '-' + TGlobal.GetInstance.EmpCnpj + '-' + FormatDateTime('yyyymmdd', DMFCI.fdqryTB_FCIFCI_DT_EMISSAO.AsDateTime) + '.txt';

    UClassFCI.TXTCriarArquivo(vNomeArquivo);
    vLinha := '0000|' + TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj) + '|' + TGlobal.GetInstance.EmpRazao_social + '|' + DMFCI.fdqryTB_FCIFCI_VERSAO.AsString;
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '0001|Texto em caracteres UTF-8: (dígrafo BR)''ção'',(dígrafo espanhol-enhe)''ñ'',(trema)''Ü'',(ordinais)''ªº'',(ligamento s+z alemão)''ß''.';
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '0010|' + TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj) + '|' + TGlobal.GetInstance.EmpRazao_social + '|'
                      + TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpIe) + '|' + TGlobal.GetInstance.EmpEndereco + '|'
                      + TGlobal.GetInstance.EmpCep + '|' + TGlobal.GetInstance.CidNome + '|' + TGlobal.GetInstance.EstSigla;
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '0990|4';
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '5001';
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    DMFCI.fdqryLISTA_FCI_PRODUTO.First;
    while not(DMFCI.fdqryLISTA_FCI_PRODUTO.Eof) do
    begin
      if (DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_SAIDA_INTERESTADUAL.AsCurrency > 0) and
         (DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_PARCELA_IMPORTACAO.AsCurrency > 0) and
         (DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_CONTEUDO_IMPORTACAO.AsCurrency > 0) then
      begin
        vLinha := '5020|' + DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_NOME_PRODUTO.AsString + '|'
                          + DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_NCM.AsString + '|'
                          + DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_PRODUTO.AsString + '|'
                          + DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_GTIN.AsString + '|'
                          + 'kg|'
                          + FormatCurr('0.00', DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_SAIDA_INTERESTADUAL.AsCurrency) + '|'
                          + FormatCurr('0.00', DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_PARCELA_IMPORTACAO.AsCurrency) + '|'
                          + FormatCurr('0.00', DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_CONTEUDO_IMPORTACAO.AsCurrency);

        UClassFCI.TXTEscreverLinhaArquivo(vLinha);
        vQtdeRegistros := vQtdeRegistros + 1;
      end;
      DMFCI.fdqryLISTA_FCI_PRODUTO.Next;
    end;
    vLinha := '5990|' +  IntToStr(vQtdeRegistros + 2);
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);

    vLinha := '9001';
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);

    vLinha := '9900|0000|1';
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '9900|0010|1';
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '9900|5020|' +  IntToStr(vQtdeRegistros);
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '9990|5';
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);
    vLinha := '9999|' +  IntToStr(vQtdeRegistros + 12);
    UClassFCI.TXTEscreverLinhaArquivo(vLinha);

    UClassFCI.TXTFecharArquivo();

    DMFCI.fdqryTB_FCIFCI_ARQUIVO.LoadFromFile(vNomeArquivo);
    DMFCI.fdqryTB_FCIFCI_CAMINHO_ARQUIVO.AsString := vNomeArquivo;

    if (DMFCI.fdqryTB_FCIFCI_STATUS.AsString = 'A') then
      DMFCI.fdqryTB_FCIFCI_STATUS.AsString := 'R';
  finally
    if (vRegistro <> nil) and (DMFCI.fdqryLISTA_FCI_PRODUTO.RecordCount > 0) then
    begin
      DMFCI.fdqryLISTA_FCI_PRODUTO.GotoBookmark(vRegistro);
      DMFCI.fdqryLISTA_FCI_PRODUTO.FreeBookmark(vRegistro);
    end;
    DMFCI.fdqryLISTA_FCI_PRODUTO.EnableControls;
  end;
end;


procedure LerArquivoRetorno(pArquivo: string);
var
  vRetorno: TStringList;
  i: Integer;
  vRegistro: TBookmark;
begin
  vRegistro := DMFCI.fdqryLISTA_FCI_PRODUTO.GetBookmark;
  vRetorno:= TStringList.Create;
  try
    vRetorno.LoadFromFile(pArquivo);

    DMFCI.fdqryTB_FCIFCI_HASH_CODE.AsString           := UClassFCI.Parsing('|', vRetorno[0], 5);
    DMFCI.fdqryTB_FCIFCI_DT_RECEPCAO.AsString         := UClassFCI.Parsing('|', vRetorno[0], 6);
    DMFCI.fdqryTB_FCIFCI_COD_RECEPCAO.AsString        := UClassFCI.Parsing('|', vRetorno[0], 7);
    DMFCI.fdqryTB_FCIFCI_DT_VALIDACAO.AsString        := UClassFCI.Parsing('|', vRetorno[0], 8);
    DMFCI.fdqryTB_FCIFCI_DT_RECEPCAO.AsString         := UClassFCI.Parsing('|', vRetorno[0], 9);
    DMFCI.fdqryTB_FCIFCI_INDICADOR_VALIDACAO.AsString := UClassFCI.Parsing('|', vRetorno[0], 10);

    for I := 0 to Pred(vRetorno.Count) do
    begin
      // Verificar se é o registro 5020
      if (UClassFCI.Parsing('|', vRetorno[i], 1) = '5020') then
      begin
        if (DMFCI.fdqryLISTA_FCI_PRODUTO.Locate('FCIP_PRODUTO', UClassFCI.Parsing('|', vRetorno[i], 4), [])) then
        begin
          DMFCI.fdqryLISTA_FCI_PRODUTO.Edit;
          DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_CODIGO_FCI.AsString := UClassFCI.Parsing('|', vRetorno[i], 10);
          DMFCI.fdqryLISTA_FCI_PRODUTO.Post;
        end;
        UClassProduto.AtualizarFCI(DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_PRODUTO.AsInteger,
                                   DMFCI.fdqryTB_FCIFCI_ID.AsInteger,
                                   DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_CODIGO_FCI.AsString,
                                   DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_CONTEUDO_IMPORTACAO.AsCurrency,
                                   DMFCI.fdtrnsFCI);
      end;
    end;
    DMFCI.fdqryTB_FCIFCI_STATUS.AsString := 'P';
    DMFCI.fdqryTB_FCIFCI_ARQ_RETORNO.LoadFromFile(pArquivo);
    DMFCI.fdqryTB_FCIFCI_CAMINHO_ARQ_RETORNO.AsString := pArquivo;
  finally
    FreeAndNil(vRetorno);
    DMFCI.fdqryLISTA_FCI_PRODUTO.Refresh;
    if (vRegistro <> nil) and (DMFCI.fdqryLISTA_FCI_PRODUTO.RecordCount > 0) then
    begin
      DMFCI.fdqryLISTA_FCI_PRODUTO.GotoBookmark(vRegistro);
      DMFCI.fdqryLISTA_FCI_PRODUTO.FreeBookmark(vRegistro);
    end;
    DMFCI.fdqryLISTA_FCI_PRODUTO.EnableControls;
  end;
end;

end.
