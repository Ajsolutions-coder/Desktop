unit UClassDemonstrativo;

interface

uses UClassGlobal, UDMDemonstrativo, UClassCliente, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB;

Type
  TDemonstrativo = Class
  Protected
    FDemEmpresa               : Integer;
    FDemId                    : Integer;
    FDemCliente               : Integer;
    FDemDtLancamento          : TDateTime;
    FDemDtEmissao             : TDate;
    FDemStatus                : string;
    FDemTotalVenda            : Currency;
    FDemSubTotal              : Currency;
    FDemVolume                : Currency;
    FDemTotalNota             : Currency;
    FDemFormaPagamento        : Integer;
    FDemVendedor              : Integer;
    FDemUsuario               : Integer;
    FDemPedidoVenda           : Integer;
    FDemNotaFiscal            : Integer;
    FDemAjuste                : Currency;
    FDemValorDesconto         : Currency;
    FDemValorAcrescimo        : Currency;
    FDemValorReceberAvista    : Currency;
    FDemValorReceberAprazo    : Currency;
    FDemValorRecebidoDinheiro : Currency;
    FDemValorRecebidoCartao   : Currency;
    FDemValorRecebidoCheque   : Currency;
    FDemValorTotalRecebido    : Currency;
  Published
    property DemEmpresa               : Integer   read FDemEmpresa               write FDemEmpresa              ;
    property DemId                    : Integer   read FDemId                    write FDemId                   ;
    property DemCliente               : Integer   read FDemCliente               write FDemCliente              ;
    property DemDtLancamento          : TDateTime read FDemDtLancamento          write FDemDtLancamento         ;
    property DemDtEmissao             : TDate     read FDemDtEmissao             write FDemDtEmissao            ;
    property DemStatus                : string    read FDemStatus                write FDemStatus               ;
    property DemTotalVenda            : Currency  read FDemTotalVenda            write FDemTotalVenda           ;
    property DemSubTotal              : Currency  read FDemSubTotal              write FDemSubTotal             ;
    property DemVolume                : Currency  read FDemVolume                write FDemVolume               ;
    property DemTotalNota             : Currency  read FDemTotalNota             write FDemTotalNota            ;
    property DemFormaPagamento        : Integer   read FDemFormaPagamento        write FDemFormaPagamento       ;
    property DemVendedor              : Integer   read FDemVendedor              write FDemVendedor             ;
    property DemUsuario               : Integer   read FDemUsuario               write FDemUsuario              ;
    property DemPedidoVenda           : Integer   read FDemPedidoVenda           write FDemPedidoVenda          ;
    property DemNotaFiscal            : Integer   read FDemNotaFiscal            write FDemNotaFiscal           ;
    property DemAjuste                : Currency  read FDemAjuste                write FDemAjuste               ;
    property DemValorDesconto         : Currency  read FDemValorDesconto         write FDemValorDesconto        ;
    property DemValorAcrescimo        : Currency  read FDemValorAcrescimo        write FDemValorAcrescimo       ;
    property DemValorReceberAvista    : Currency  read FDemValorReceberAvista    write FDemValorReceberAvista   ;
    property DemValorReceberAprazo    : Currency  read FDemValorReceberAprazo    write FDemValorReceberAprazo   ;
    property DemValorRecebidoDinheiro : Currency  read FDemValorRecebidoDinheiro write FDemValorRecebidoDinheiro;
    property DemValorRecebidoCartao   : Currency  read FDemValorRecebidoCartao   write FDemValorRecebidoCartao  ;
    property DemValorRecebidoCheque   : Currency  read FDemValorRecebidoCheque   write FDemValorRecebidoCheque  ;
    property DemValorTotalRecebido    : Currency  read FDemValorTotalRecebido    write FDemValorTotalRecebido   ;
  End;

  TDemonstrativoItem = Class
  Protected
    FDemiEmpresa          : Integer;
    FDemiDemonstrativo    : Integer;
    FDemiSequencia        : Integer;
    FDemiProduto          : Integer;
    FDemiUnidade          : string;
    FDemiQuantidade       : Currency;
    FDemiValorUnitario    : Currency;
    FDemiValorDesconto    : Currency;
    FDemiValorAcrescimo   : Currency;
    FDemiValorTotal       : Currency;
    FDemiSubTotal         : Currency;
    FDemiValorUnitarioNf  : Currency;
    FDemiValorTotalNf     : Currency;

  Published
    property DemiEmpresa           : Integer   read FDemiEmpresa          write FDemiEmpresa         ;
    property DemiDemonstrativo     : Integer   read FDemiDemonstrativo    write FDemiDemonstrativo   ;
    property DemiSequencia         : Integer   read FDemiSequencia        write FDemiSequencia       ;
    property DemiProduto           : Integer   read FDemiProduto          write FDemiProduto         ;
    property DemiUnidade           : string    read FDemiUnidade          write FDemiUnidade         ;
    property DemiQuantidade        : Currency  read FDemiQuantidade       write FDemiQuantidade      ;
    property DemiValorUnitario     : Currency  read FDemiValorUnitario    write FDemiValorUnitario   ;
    property DemiValorDesconto     : Currency  read FDemiValorDesconto    write FDemiValorDesconto   ;
    property DemiValorAcrescimo    : Currency  read FDemiValorAcrescimo   write FDemiValorAcrescimo  ;
    property DemiValorTotal        : Currency  read FDemiValorTotal       write FDemiValorTotal      ;
    property DemiSubTotal          : Currency  read FDemiSubTotal         write FDemiSubTotal        ;
    property DemiValorUnitarioNf   : Currency  read FDemiValorUnitarioNf  write FDemiValorUnitarioNf ;
    property DemiValorTotalNf      : Currency  read FDemiValorTotalNf     write FDemiValorTotalNf    ;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryDemonstrativo(pStatus, pDemonstrativo, pNumeroPDV, pNumeroNF, pCliente, pVendedor, pFormaPagto, pAjuste :string; pDataInicial, pDataFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure CalcularValorDemonstrativo(Acao: string);
  procedure IncluirDemonstrativo(pDemonstrativo: TDemonstrativo; pTransacao: TFDTransaction);

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  function SequencialDemonstrativoItem(pDemonstrativo: Integer): Integer;
  procedure ExcluirDemonstrativoItem(pDemonstrativo: integer);
  procedure IncluirItemDemonstrativo(pDemonstrativoItem: TDemonstrativoItem; pTransacao: TFDTransaction);

  // Não Usados -- Implementados caso futuramente precise incluir editar Excluir Itens do demonstrativo
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure AbrirQueryItem(pAbertura: TParametro);

  // Importar Pedido Venda
  procedure ImportarPDV();
  procedure ImportarPDVItem();

  // Financeiro
  procedure AbrirQueryListaRecebimentos(pAbertura: TParametro);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryListaCheques(pAbertura: TParametro);
  procedure FecharQueryListaCheques();
  procedure GerarFinanceiro();
  procedure ExcluiFinanceiro();


var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassPDV, UClassAuditoria, UClassProduto, UDMPDV, UClassRecebimento,
  UClassChequeRecebido;

procedure AbrirQueryLista;
begin
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.ParamByName('dem_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.ParamByName('dem_dt_emissao').AsDate := Date;
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.Open();
end;

procedure FecharQueryLista();
begin
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.Close;
  if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
    DMDemonstrativo.fdtrnsDemonstrativo.Commit;
end;

procedure FiltrarQueryDemonstrativo(pStatus, pDemonstrativo, pNumeroPDV, pNumeroNF, pCliente, pVendedor, pFormaPagto, pAjuste :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO);
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Clear;
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(SqlPadrao);
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' where (tb_demonstrativo.dem_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_status = ''' + pStatus + ''')' );

  if (pDemonstrativo <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_id = ' + pDemonstrativo + ')' );

  if (pNumeroPDV <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_pedido_venda = ' + pNumeroPDV + ')' );

  if (pNumeroNF <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pFormaPagto <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_forma_pagamento = ' + pFormaPagto + ')' );

  if (pCliente <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_cliente = ' + pCliente + ')' );

  if (pVendedor <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_vendedor = ' + pVendedor + ')' );

  if (pAjuste <> EmptyStr) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_ajuste = ' + pAjuste + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' and (tb_demonstrativo.dem_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.SQL.Add(' order by tb_demonstrativo.dem_id desc');
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMDemonstrativo.fdtrnsDemonstrativo.StartTransaction;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassDemonstrativo.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_DEMONSTRATIVO');

    // 4 - Preecher os campos chave
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_STATUS.AsString := 'A';
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_DT_LANCAMENTO.AsDateTime := Now;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_DT_EMISSAO.AsDateTime := Date;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VOLUME.AsFloat := 0;

    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_SUB_TOTAL.AsCurrency := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_ACRESCIMO.AsCurrency := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_DESCONTO.AsCurrency := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_VENDA.AsCurrency := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_NOTA.AsCurrency := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;
    // Preencher Financeiro
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBER_AVISTA.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBER_APRAZO.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMDemonstrativo.fdqryTB_DEMONSTRATIVO.State in [dsEdit, dsInsert]) then
      DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Post;
    if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
      DMDemonstrativo.fdtrnsDemonstrativo.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassDemonstrativo.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Edit;

    // Mudar Status PDV
    if (Acao = 'A') and (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger > 0) then
    begin
      UClassPDV.AlterarStatusVenda(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger, 'A', DMDemonstrativo.fdtrnsDemonstrativo);
      // Comitar para Mudar status do pedido para ABERTO no BD
      if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
        DMDemonstrativo.fdtrnsDemonstrativo.CommitRetaining;
    end;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDemonstrativo.fdtrnsDemonstrativo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDemonstrativo.fdqryTB_DEMONSTRATIVO.SQL.Text;
    QryAnterior.ParamByName('dem_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('dem_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassDemonstrativo.AbrirQuery(pAbertura);
  end;

end;
procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaNumero: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsString;
    vNotaNumero := 'DEM: ' + DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais NFe
      UClassDemonstrativo.CalcularValorDemonstrativo(Acao);

      // Mudar Status PDV
      if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger > 0) then
        UClassPDV.AlterarStatusVenda(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger, 'F', DMDemonstrativo.fdtrnsDemonstrativo);
    end
    else
    if (Acao = 'E') then
    begin
       // Cancelar Financeiro Gerado
      UClassDemonstrativo.ExcluiFinanceiro();

       // Excluir Nota Fiscal Itens
      UClassDemonstrativo.ExcluirDemonstrativoItem(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger);

       // Mudar Status PDV
      if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger > 0) then
        UClassPDV.AlterarStatusVenda(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger, 'A', DMDemonstrativo.fdtrnsDemonstrativo);

      // Excluir Nota Fiscal
      DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'NFE' then Acao := 'A';
      QryNovo := DMDemonstrativo.fdqryTB_DEMONSTRATIVO;
      UClassAuditoria.AuditarQuery('TB_DEMONSTRATIVO', 'DEMONSTRATIVO', vNotaID, vNotaNumero, Acao, Now, QryAnterior, QryNovo, DMDemonstrativo.fdtrnsDemonstrativo);
    end;
    // Gravar Demonstrativo
    if (DMDemonstrativo.fdqryTB_DEMONSTRATIVO.State in [dsEdit, dsInsert]) then
      DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Post;
    // Comitar e fechar Transação
    if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
      DMDemonstrativo.fdtrnsDemonstrativo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Active)) then
        Exit;
      // Excluir Itens
      UClassDemonstrativo.ExcluirDemonstrativoItem(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger);
      // Excluir Financeiro que já foram gerados
//      UClassNotaFiscalEmitida.ExcluiFinanceiro();

      // Excluir Demonstrativo
      DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Delete;
      if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
        DMDemonstrativo.fdtrnsDemonstrativo.Commit;
    end
    else
    begin
      if (DMDemonstrativo.fdqryTB_DEMONSTRATIVO.State in [dsEdit]) then
        DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Cancel;
      if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
        DMDemonstrativo.fdtrnsDemonstrativo.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassDemonstrativo.FecharQueryListaItens;
  // Fechar Query Lista Cheques
  UClassDemonstrativo.FecharQueryListaCheques;
  // Fechar Query Lista Recebimentos
  UClassDemonstrativo.FecharQueryListaRecebimentos;
  // Fechar Query Manutenção Nota Fiscal
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Close;
  // Fechar Query Lookup
  UClassDemonstrativo.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir todas Querys Lookups Necessárias
  UClassDemonstrativo.AbrirQueryLookups();

  // Abrir Query Lista Itens
  UClassDemonstrativo.AbrirQueryListaItens(pAbertura);

  // Abrir Query Lista Recebimentos
  UClassDemonstrativo.AbrirQueryListaRecebimentos(pAbertura);

  // Abrir Query Lista Cheques Recebidos
  UClassDemonstrativo.AbrirQueryListaCheques(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Close;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.ParamByName('dem_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.ParamByName('dem_id').AsInteger := pAbertura.pInteger01;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Open;

end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup com Cliente
  UClassCliente.AbrirQueryPesquisa;
end;

procedure FecharQueryLookups();
begin
  UClassCliente.FecharQueryPesquisa;
end;

procedure CalcularValorDemonstrativo(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor nOTA fISCAL
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO.OnCalcFields(DMDemonstrativo.fdqryTB_DEMONSTRATIVO);
    // Calcular Valor Financeiro Nota Fiscal
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE.AsCurrency := DMDemonstrativo.fdqryTB_DEMONSTRATIVOFC_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO.AsCurrency := (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO.AsCurrency
                                                                                +DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CARTAO.AsCurrency
                                                                                +DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE.AsCurrency);

    DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBER_APRAZO.AsCurrency := (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_VENDA.AsCurrency - DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO.AsCurrency);
  end;
end;

procedure IncluirDemonstrativo(pDemonstrativo: TDemonstrativo; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDemonstrativo.fdtrnsDemonstrativo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_DEMONSTRATIVO (DEM_EMPRESA,                   ');
    Query.SQL.Add('                               DEM_ID,                        ');
    Query.SQL.Add('                               DEM_CLIENTE,                   ');
    Query.SQL.Add('                               DEM_DT_LANCAMENTO,             ');
    Query.SQL.Add('                               DEM_DT_EMISSAO,                ');
    Query.SQL.Add('                               DEM_STATUS,                    ');
    Query.SQL.Add('                               DEM_TOTAL_VENDA,               ');
    Query.SQL.Add('                               DEM_SUB_TOTAL,                 ');
    Query.SQL.Add('                               DEM_VOLUME,                    ');
    Query.SQL.Add('                               DEM_TOTAL_NOTA,                ');
    Query.SQL.Add('                               DEM_FORMA_PAGAMENTO,           ');
    Query.SQL.Add('                               DEM_VENDEDOR,                  ');
    Query.SQL.Add('                               DEM_USUARIO,                   ');
    Query.SQL.Add('                               DEM_PEDIDO_VENDA,              ');
    Query.SQL.Add('                               DEM_NOTA_FISCAL,               ');
    Query.SQL.Add('                               DEM_AJUSTE,                    ');
    Query.SQL.Add('                               DEM_VALOR_DESCONTO,            ');
    Query.SQL.Add('                               DEM_VALOR_ACRESCIMO,           ');
    Query.SQL.Add('                               DEM_VALOR_RECEBER_AVISTA,      ');
    Query.SQL.Add('                               DEM_VALOR_RECEBER_APRAZO,      ');
    Query.SQL.Add('                               DEM_VALOR_RECEBIDO_DINHEIRO,   ');
    Query.SQL.Add('                               DEM_VALOR_RECEBIDO_CARTAO,     ');
    Query.SQL.Add('                               DEM_VALOR_RECEBIDO_CHEQUE,     ');
    Query.SQL.Add('                               DEM_VALOR_TOTAL_RECEBIDO)      ');
    Query.SQL.Add('                      values (:DEM_EMPRESA,                   ');
    Query.SQL.Add('                              :DEM_ID,                        ');
    Query.SQL.Add('                              :DEM_CLIENTE,                   ');
    Query.SQL.Add('                              :DEM_DT_LANCAMENTO,             ');
    Query.SQL.Add('                              :DEM_DT_EMISSAO,                ');
    Query.SQL.Add('                              :DEM_STATUS,                    ');
    Query.SQL.Add('                              :DEM_TOTAL_VENDA,               ');
    Query.SQL.Add('                              :DEM_SUB_TOTAL,                 ');
    Query.SQL.Add('                              :DEM_VOLUME,                    ');
    Query.SQL.Add('                              :DEM_TOTAL_NOTA,                ');
    Query.SQL.Add('                              :DEM_FORMA_PAGAMENTO,           ');
    Query.SQL.Add('                              :DEM_VENDEDOR,                  ');
    Query.SQL.Add('                              :DEM_USUARIO,                   ');
    Query.SQL.Add('                              :DEM_PEDIDO_VENDA,              ');
    Query.SQL.Add('                              :DEM_NOTA_FISCAL,               ');
    Query.SQL.Add('                              :DEM_AJUSTE,                    ');
    Query.SQL.Add('                              :DEM_VALOR_DESCONTO,            ');
    Query.SQL.Add('                              :DEM_VALOR_ACRESCIMO,           ');
    Query.SQL.Add('                              :DEM_VALOR_RECEBER_AVISTA,      ');
    Query.SQL.Add('                              :DEM_VALOR_RECEBER_APRAZO,      ');
    Query.SQL.Add('                              :DEM_VALOR_RECEBIDO_DINHEIRO,   ');
    Query.SQL.Add('                              :DEM_VALOR_RECEBIDO_CARTAO,     ');
    Query.SQL.Add('                              :DEM_VALOR_RECEBIDO_CHEQUE,     ');
    Query.SQL.Add('                              :DEM_VALOR_TOTAL_RECEBIDO)      ');
    Query.ParamByName('dem_empresa').AsInteger                 := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dem_id').AsInteger                       := pDemonstrativo.DemId;
    Query.ParamByName('dem_cliente').AsInteger                  := pDemonstrativo.DemCliente;
    Query.ParamByName('dem_dt_lancamento').AsDateTime           := pDemonstrativo.DemDtLancamento;
    Query.ParamByName('dem_dt_emissao').AsDate                  := pDemonstrativo.DemDtEmissao;
    Query.ParamByName('dem_status').AsString                    := pDemonstrativo.DemStatus;
    Query.ParamByName('dem_total_venda').AsCurrency             := pDemonstrativo.DemTotalVenda;
    Query.ParamByName('dem_sub_total').AsCurrency               := pDemonstrativo.DemSubTotal;
    Query.ParamByName('dem_volume').AsCurrency                  := pDemonstrativo.DemVolume;
    Query.ParamByName('dem_total_nota').AsCurrency              := pDemonstrativo.DemTotalNota;
    Query.ParamByName('dem_forma_pagamento').AsInteger          := pDemonstrativo.DemFormaPagamento;
    Query.ParamByName('dem_vendedor').AsInteger                 := pDemonstrativo.DemVendedor;
    Query.ParamByName('dem_usuario').AsInteger                  := pDemonstrativo.DemUsuario;
    Query.ParamByName('dem_pedido_venda').AsInteger             := pDemonstrativo.DemPedidoVenda;
    Query.ParamByName('dem_nota_fiscal').AsInteger              := pDemonstrativo.DemNotaFiscal;
    Query.ParamByName('dem_ajuste').AsCurrency                  := pDemonstrativo.DemAjuste;
    Query.ParamByName('dem_valor_desconto').AsCurrency          := pDemonstrativo.DemValorDesconto;
    Query.ParamByName('dem_valor_acrescimo').AsCurrency         := pDemonstrativo.DemValorAcrescimo;
    Query.ParamByName('dem_valor_receber_avista').AsCurrency    := pDemonstrativo.DemValorReceberAvista;
    Query.ParamByName('dem_valor_receber_aprazo').AsCurrency    := pDemonstrativo.DemValorReceberAprazo;
    Query.ParamByName('dem_valor_recebido_dinheiro').AsCurrency := pDemonstrativo.DemValorRecebidoDinheiro;
    Query.ParamByName('dem_valor_recebido_cartao').AsCurrency   := pDemonstrativo.DemValorRecebidoCartao;
    Query.ParamByName('dem_valor_recebido_cheque').AsCurrency   := pDemonstrativo.DemValorRecebidoCheque;
    Query.ParamByName('dem_valor_total_recebido').AsCurrency    := pDemonstrativo.DemValorTotalRecebido;
    Query.ExecSQL;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO_ITEM.ParamByName('demi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO_ITEM.ParamByName('demi_demonstrativo').AsInteger := pAberturaItem.pInteger01;
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
  DMDemonstrativo.fdqryLISTA_DEMONSTRATIVO_ITEM.Close;
end;

function SequencialDemonstrativoItem(pDemonstrativo: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDemonstrativo.fdtrnsDemonstrativo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_demonstrativo_item.demi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_demonstrativo_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_demonstrativo_item.demi_empresa = :demi_empresa) and                     ');
    Query.SQL.Add('  (tb_demonstrativo_item.demi_demonstrativo = :demi_demonstrativo) ');
    Query.ParamByName('demi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('demi_demonstrativo').AsInteger := pDemonstrativo;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirDemonstrativoItem(pDemonstrativo: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDemonstrativo.fdtrnsDemonstrativo;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_demonstrativo_item            ');
    Query.SQL.Add(' where (demi_empresa = :demi_empresa) and     ');
    Query.SQL.Add('      (demi_demonstrativo = :demi_demonstrativo)  ');
    Query.ParamByName('demi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('demi_demonstrativo').AsInteger := pDemonstrativo;
    Query.ExecSQL;
    if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
      DMDemonstrativo.fdtrnsDemonstrativo.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirItemDemonstrativo(pDemonstrativoItem: TDemonstrativoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDemonstrativo.fdtrnsDemonstrativo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  insert into TB_DEMONSTRATIVO_ITEM (DEMI_EMPRESA,            ');
    Query.SQL.Add('                                     DEMI_DEMONSTRATIVO,      ');
    Query.SQL.Add('                                     DEMI_SEQUENCIA,          ');
    Query.SQL.Add('                                     DEMI_PRODUTO,            ');
    Query.SQL.Add('                                     DEMI_UNIDADE,            ');
    Query.SQL.Add('                                     DEMI_QUANTIDADE,         ');
    Query.SQL.Add('                                     DEMI_VALOR_UNITARIO,     ');
    Query.SQL.Add('                                     DEMI_VALOR_DESCONTO,     ');
    Query.SQL.Add('                                     DEMI_VALOR_ACRESCIMO,    ');
    Query.SQL.Add('                                     DEMI_VALOR_TOTAL,        ');
    Query.SQL.Add('                                     DEMI_SUB_TOTAL,          ');
    Query.SQL.Add('                                     DEMI_VALOR_UNITARIO_NF,  ');
    Query.SQL.Add('                                     DEMI_VALOR_TOTAL_NF)     ');
    Query.SQL.Add('                            values (:DEMI_EMPRESA,            ');
    Query.SQL.Add('                                    :DEMI_DEMONSTRATIVO,      ');
    Query.SQL.Add('                                    :DEMI_SEQUENCIA,          ');
    Query.SQL.Add('                                    :DEMI_PRODUTO,            ');
    Query.SQL.Add('                                    :DEMI_UNIDADE,            ');
    Query.SQL.Add('                                    :DEMI_QUANTIDADE,         ');
    Query.SQL.Add('                                    :DEMI_VALOR_UNITARIO,     ');
    Query.SQL.Add('                                    :DEMI_VALOR_DESCONTO,     ');
    Query.SQL.Add('                                    :DEMI_VALOR_ACRESCIMO,    ');
    Query.SQL.Add('                                    :DEMI_VALOR_TOTAL,        ');
    Query.SQL.Add('                                    :DEMI_SUB_TOTAL,          ');
    Query.SQL.Add('                                    :DEMI_VALOR_UNITARIO_NF,  ');
    Query.SQL.Add('                                    :DEMI_VALOR_TOTAL_NF)     ');

    Query.ParamByName('demi_empresa').AsInteger             := TGlobal.GetInstance.EmpId;
    Query.ParamByName('demi_demonstrativo').AsInteger       := pDemonstrativoItem.DemiDemonstrativo;
    Query.ParamByName('demi_sequencia').AsInteger           := UClassDemonstrativo.SequencialDemonstrativoItem(pDemonstrativoItem.DemiDemonstrativo);
    Query.ParamByName('demi_produto').AsInteger             := pDemonstrativoItem.DemiProduto;
    Query.ParamByName('demi_unidade').AsString              := pDemonstrativoItem.DemiUnidade;
    Query.ParamByName('demi_quantidade').AsFloat            := pDemonstrativoItem.DemiQuantidade;
    Query.ParamByName('demi_valor_unitario').AsCurrency     := pDemonstrativoItem.DemiValorUnitario;
    Query.ParamByName('demi_valor_desconto').AsCurrency     := pDemonstrativoItem.DemiValorDesconto;
    Query.ParamByName('demi_valor_acrescimo').AsCurrency    := pDemonstrativoItem.DemiValorAcrescimo;
    Query.ParamByName('demi_valor_total').AsCurrency        := pDemonstrativoItem.DemiValorTotal;
    Query.ParamByName('demi_sub_total').AsCurrency          := pDemonstrativoItem.DemiSubTotal;
    Query.ParamByName('demi_valor_unitario_nf').AsCurrency  := pDemonstrativoItem.DemiValorUnitarioNf;
    Query.ParamByName('demi_valor_total_nf').AsCurrency     := pDemonstrativoItem.DemiValorTotalNf;
    Query.ExecSQL;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Não Usados -- Implementados caso futuramente precise incluir editar Excluir Itens do demonstrativo --------------------------------------------
procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassDemonstrativo.AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_DEMONSTRATIVO.AsInteger := pAbertura.pInteger01;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_SEQUENCIA.AsInteger := UClassDemonstrativo.SequencialDemonstrativoItem(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_QUANTIDADE.AsInteger := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_UNITARIO.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_DESCONTO.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_ACRESCIMO.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_TOTAL.AsFloat := 0;
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_SUB_TOTAL.AsFloat := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassDemonstrativo.AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMDemonstrativo.fdtrnsDemonstrativo;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('demi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('demi_demonstrativo').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('demi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    UClassDemonstrativo.AbrirQueryItem(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsString;
    vNotaItem := 'Item: ' + DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEMDEMI_PRODUTO.AsInteger, EmptyStr).PrdDescricao;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A') then
    begin
      // Calcular totais
//      if (Acao = 'I') then
//      UClassDemonstrativo.CalcularValorNotaFiscalItem(Acao);

      // Gravar Nota Item
      if (DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.State in [dsEdit, dsInsert]) then
        DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM;
      UClassAuditoria.AuditarQuery('TB_DEMONSTRATIVO', 'DEMONSTRATIVO ITEM', vNotaID, vNotaItem, Acao, Now, QryItemAnterior, QryItemNovo, DMDemonstrativo.fdtrnsDemonstrativo);
    end;
    if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
      DMDemonstrativo.fdtrnsDemonstrativo.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.State in [dsEdit, dsInsert]) then
      DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Cancel;
    if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
      DMDemonstrativo.fdtrnsDemonstrativo.Rollback;
  end;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Close;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Close;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.ParamByName('demi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.ParamByName('demi_demonstrativo').AsInteger := pAbertura.pInteger01;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.ParamByName('demi_sequencia').AsInteger := pAbertura.pInteger02;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO_ITEM.Open;
end;

//--------------------------------------------------------------------------------------------------------------------------------------

// Importar Pedido Venda

procedure ImportarPDV();
var
  registro: TBookmark;
begin
  // Importar dados Cabeçalho
  DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_CLIENTE.AsInteger         := DMPDV.fdqryIMPORTAR_PDVPDV_CLIENTE.AsInteger;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger    := DMPDV.fdqryIMPORTAR_PDVPDV_ID.AsInteger;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.AsInteger := DMPDV.fdqryIMPORTAR_PDVPDV_FORMA_PAGAMENTO.AsInteger;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VENDEDOR.AsInteger        := DMPDV.fdqryIMPORTAR_PDVPDV_VENDEDOR.AsInteger;
  // Jogar valor da venda no total a receber para gerar financeiro
  DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_VENDA.AsCurrency := DMPDV.fdqryIMPORTAR_PDVPDV_TOTAL_VENDA.AsCurrency;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_NOTA.AsCurrency  := 0;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_AJUSTE.AsCurrency  := 0;
  // Importar dados itens
  // Limpar itens já lançados
  UClassDemonstrativo.ExcluirDemonstrativoItem(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger);

  registro := DMPDV.fdqryIMPORTAR_PDV_ITEM.GetBookmark;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.DisableControls;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.First;
  while not(DMPDV.fdqryIMPORTAR_PDV_ITEM.Eof) do
  begin
    UClassDemonstrativo.ImportarPDVItem();;
    DMPDV.fdqryIMPORTAR_PDV_ITEM.Next;
  end;
  // Gravar Comitar para o banco e voltar para edição
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Post;
  if (DMDemonstrativo.fdtrnsDemonstrativo.Active) then
    DMDemonstrativo.fdtrnsDemonstrativo.CommitRetaining;
  DMDemonstrativo.fdqryTB_DEMONSTRATIVO.Edit;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.EnableControls;
  if (Registro <> nil) and (DMPDV.fdqryIMPORTAR_PDV_ITEM.RecordCount > 0) then
  begin
    DMPDV.fdqryIMPORTAR_PDV_ITEM.GotoBookmark(Registro);
    DMPDV.fdqryIMPORTAR_PDV_ITEM.FreeBookmark(Registro);
  end;
end;

procedure ImportarPDVItem();
var
  vObjProduto: TProduto;
  vObjDemonstrativoItem: TDemonstrativoItem;
begin
  vObjDemonstrativoItem := TDemonstrativoItem.Create;
  // Buscar Produto que está sendo vendido
  vObjProduto := UClassProduto.RetornarDadosProduto(DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRODUTO.AsInteger, '');
  try
    vObjDemonstrativoItem.DemiDemonstrativo   := DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger;
    vObjDemonstrativoItem.DemiProduto         := DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRODUTO.AsInteger;
    if (vObjProduto.PrdUNVenda <> EmptyStr) then
      vObjDemonstrativoItem.DemiUnidade       :=  vObjProduto.PrdUNVenda;
    vObjDemonstrativoItem.DemiQuantidade      := DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PROD_QTD.AsFloat;
    vObjDemonstrativoItem.DemiValorUnitario   := DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRECO.AsCurrency;
    vObjDemonstrativoItem.DemiValorDesconto   := DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_DESCONTO.AsCurrency;
    vObjDemonstrativoItem.DemiValorAcrescimo  := 0;
    vObjDemonstrativoItem.DemiValorTotal      := DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_TOTAL.AsCurrency;
    vObjDemonstrativoItem.DemiSubTotal        := TGlobal.GetInstance.Arredondar(DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PROD_QTD.AsFloat * DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRECO.AsCurrency, 2);
    vObjDemonstrativoItem.DemiValorUnitarioNf := 0;
    vObjDemonstrativoItem.DemiValorTotalNf    := 0;

    UClassDemonstrativo.IncluirItemDemonstrativo(vObjDemonstrativoItem, DMDemonstrativo.fdtrnsDemonstrativo);
  finally
    FreeAndNil(vObjDemonstrativoItem);
    FreeAndNil(vObjProduto);
  end;
end;

// Financeiro
procedure AbrirQueryListaRecebimentos(pAbertura: TParametro);
var
  vOrigem: string;
  vOrigemId: Integer;
begin
  // Abrir Recebimentos Sistema 'S'
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO.ParamByName('nota_fiscal').AsInteger := pAbertura.pInteger02;
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO.Open();

  // Abrir Recebimentos Sistema 'N'
  if (pAbertura.pInteger02 > 0) then
  begin
    vOrigem := 'NF.EMIT';
    vOrigemId := pAbertura.pInteger02;
  end
  else
  begin
    vOrigem := 'DEM';
    vOrigemId := pAbertura.pInteger01;
  end;

  DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.ParamByName('origem').AsString := vOrigem;
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.ParamByName('origem_id').AsInteger := vOrigemId;
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.Open();
end;

procedure FecharQueryListaRecebimentos();
begin
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO.Close;
  DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.Close;
end;

// Cheques
procedure AbrirQueryListaCheques(pAbertura: TParametro);
var
  vOrigem: string;
  vOrigemId: Integer;
begin
  // Abrir Recebimentos Sistema 'N'
  if (pAbertura.pInteger02 > 0) then
  begin
    vOrigem := 'NF.EMIT';
    vOrigemId := pAbertura.pInteger02;
  end
  else
  begin
    vOrigem := 'DEM';
    vOrigemId := pAbertura.pInteger01;
  end;
  DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('origem').AsString := vOrigem;
  DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('origem_id').AsInteger := vOrigemId;
  DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQueryListaCheques();
begin
   DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

procedure GerarFinanceiro();
var
  vMoedaEntrada: string;
begin
  vMoedaEntrada := EmptyStr;
  if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO.AsFloat > 0)
  and (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE.AsFloat > 0) then
    vMoedaEntrada := 'DC'
  else
  if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO.AsFloat > 0)
  and (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE.AsFloat = 0) then
    vMoedaEntrada := 'DN'
  else
  if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO.AsFloat = 0)
  and (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE.AsFloat > 0) then
    vMoedaEntrada := 'CH';

  UClassRecebimento.GerarRecebimentos(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.AsInteger,
                                      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger,
                                      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_CLIENTE.AsInteger,
                                      'DEM',
                                      'P' + DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsString,
                                      'INCLUSÃO DO RECEBIMENTO PELO DEMONSTRATIVO NÙMERO:' + DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsString,
                                      'N',
                                      vMoedaEntrada,
                                      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_VENDA.AsCurrency,
                                      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO.AsCurrency,
                                      DMDemonstrativo.fdtrnsDemonstrativo);
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.RecordCount > 0) then
      UClassRecebimento.ExcluirRecebimentosGerados('DEM',
                                                   DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger,
                                                   DMDemonstrativo.fdtrnsDemonstrativo);

    // Excluir Cheques
    if (DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      registro := DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
      DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        UClassChequeRecebido.ExcluirChequeRecebidoItem(DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMDemonstrativo.fdtrnsDemonstrativo);
        DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
      end;
      DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
      if (Registro <> nil) and (DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
      begin
        DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
        DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
      end;
    end;
    // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
    if (DMDemonstrativo.fdqryTB_DEMONSTRATIVO.State in [dsEdit, dsInsert]) then
    begin
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    end;
  except
    on E: Exception do
    begin
      DMDemonstrativo.fdtrnsDemonstrativo.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

end.
