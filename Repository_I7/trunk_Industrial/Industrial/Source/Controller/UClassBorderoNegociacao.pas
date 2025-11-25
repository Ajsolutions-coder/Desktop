unit UClassBorderoNegociacao;

interface

uses UClassGlobal, System.SysUtils, UClassCliente, DB, FireDAC.Comp.Client, UDMBase,
  UClassMovContaRealizado;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQueryBorderoNegociacao(pBordero, pCliente, pStatus: string; pDataInicial, pDataFinal: TDateTime);

  // Itens
  procedure AbrirQueryItens(pAberturaItem: TParametro);
  procedure FecharQueryItens();
  procedure IncluirBorderoRecebimentoItem();
  function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
  procedure ExcluirBorderoRecebimentoItem(pBorderoRecebimento: integer);

  // Selecionar Recebimentos
  procedure AbrirQuerySelecionarRecebimentos(pAbertura: TParametro);
  procedure FecharQuerySelecionarRecebimentos;
  procedure MarcarRecebimentos(str: string);
  procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento, pCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
  procedure CalcularValorBordero(Acao: string);

  //Recebimentos
  procedure AbrirQueryListaRecebimentos(pNegociacao: integer);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryListaCessaoTitulo(pNegociacao: integer);
  procedure FecharQueryListaCessaoTitulo();

  procedure CancelarFinanceiroPrazo();
  procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency; pSistema: String);
  procedure BaixarRecebimentos();
  procedure AlterarStatusRecebimento(pRecebimento: Integer; pStatus, pAberto: string);
  procedure ExcluiBaixaRecebimentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
  procedure RefazerStatusRecebimentos();
  function PodeCancelarBordero(var msg: string): Boolean;
  procedure CancelarBordero();
  procedure CancelarRecebimentosNegociados();
  procedure CancelarRecebimentosCessaoTitulo();

  function ValidarValores(pValor : Currency) : Boolean;

implementation

uses UDMBorderoNegociacao, UClassAuditoria, UClassRecebimento;

function ValidarValores(pValor : Currency) : Boolean;
var
  vValor : Currency;
begin
   vValor := 0;
   DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.DisableControls;           // DMBorderoNegociacao.Validar

   ///DMBorderoNegociacao.fdqryTB_RECEBIMENTO.Edit;
   DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.First;
   while not (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Eof) do
   begin
      vValor := vValor + DMBorderoNegociacao.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency;
      DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Next;
   end;
   DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.EnableControls;
   //DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Post;

   if (pValor > vValor) then
   begin
      Result := False;
   end
   else
   begin
     Result := True;
   end;
end;

procedure AbrirQueryLista;
begin
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.Close;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.ParamByName('bdn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.Close;
  if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
    DMBorderoNegociacao.fdtrnsBorderoNegociacao.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoNegociacao.AbrirQueryItens(pAbertura);
  // Abrir Query Recebimentos
  UClassBorderoNegociacao.AbrirQueryListaRecebimentos(pAbertura.pInteger01);
  // Abrir Query Cessao Titulo
  UClassBorderoNegociacao.AbrirQueryListaCessaoTitulo(pAbertura.pInteger01);

  // Abrir Query para manutenção do Recebimento
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Close;
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.ParamByName('bdn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.ParamByName('bdn_id').AsInteger := pAbertura.pInteger01;
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Open;
end;

procedure FiltrarQueryBorderoNegociacao(pBordero, pCliente, pStatus: string; pDataInicial, pDataFinal: TDateTime);
var
  SqlPadrao: String;
begin
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG);
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Clear;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Add(SqlPadrao);
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Add(' where ( tb_bordero_negociacao.bdn_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Add(' and ( tb_bordero_negociacao.bdn_id = ' + pBordero + ')' );

  if (pCliente <> EmptyStr) then
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Add(' and ( tb_bordero_negociacao.bdn_cliente = ' + pCliente + ')' );

  if (pStatus <> EmptyStr) then
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Add(' and ( tb_bordero_negociacao.bdn_status = ''' + pStatus + ''')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Add(' and ( tb_bordero_negociacao.bdn_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Add(' order by tb_bordero_negociacao.bdn_id desc');
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.Open();
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBorderoID   := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsString;
    vBorderoDesc := 'NEGOCIAÇÃO: ' + UClassCliente.RetornarDadosCliente(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.AsInteger).CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
        DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Post;
      // Calcular totais Bordero
      UClassBorderoNegociacao.CalcularValorBordero(Acao);
      // Baixar Recebimentos
      if (DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_STATUS.AsString = 'A') then
        UClassBorderoNegociacao.BaixarRecebimentos();
      // Gravar Bordero Recebimento
      if (DMBorderoNegociacao.fdqryTB_BORDERO_NEG.State in [dsEdit, dsInsert]) then
        DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoNegociacao.fdqryTB_BORDERO_NEG.State in [dsEdit, dsInsert]) then
        DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Post;
    end
    else
    if (Acao = 'C') then
    begin
     {
      ( 1°) - Verificar se o borderô pode ser cancelado
         ( ) - O Borderô foi lançado dentro do mês corrente
         ( ) - O Borderô tem cheques, os cheques foram utilizados em outro processamento
         ( ) - O Borderô criou um Recebimento [CR - JR], o Recebimento criado foi utilizado?
         ( ) - Algum dos Recebimentos selecionados tiveram movimentação posterior ao borderô?
      }
      if not(PodeCancelarBordero(mensagem)) then
        raise Exception.Create(mensagem);
      {
       ( 2°) - Excutar os seguintes passos para cancelar o Borderô
         ( ) - Se foram lançados cheques no Borderô, primeiro cancelar os cheques lançados.
         ( ) - Cancelar a baixa de todos Recebimentos selecionados
         ( ) - Cancelar os documentos de Juros ou Crédito criados no borderô
         ( ) - Cancelar o Boderô
      }
      CancelarBordero();
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_NEGOCIACAO', 'BODERÔ DE NEGOCIACAO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoNegociacao.fdtrnsBorderoNegociacao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
      DMBorderoNegociacao.fdtrnsBorderoNegociacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Active)) then
        Exit;
      // Excluir Bordero Recebimento Itens
      UClassBorderoNegociacao.ExcluirBorderoRecebimentoItem(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger);
      // Excluir recebimento gerados
      UClassBorderoNegociacao.CancelarFinanceiroPrazo;
      DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Delete;
      if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
        DMBorderoNegociacao.fdtrnsBorderoNegociacao.Commit;
    end
    else
    begin
      if (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.State in [dsEdit]) then
        DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.Cancel;
      if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
        DMBorderoNegociacao.fdtrnsBorderoNegociacao.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassBorderoNegociacao.FecharQueryItens;
  UClassBorderoNegociacao.FecharQueryListaRecebimentos;
  UClassBorderoNegociacao.FecharQueryListaCessaoTitulo;
  // Fechar Query Manutenção
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Close;
  // Fechar Query Lookup Cliente
  UClassCliente.FecharQueryPesquisa;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBorderoNegociacao.fdtrnsBorderoNegociacao.StartTransaction;
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_NEGOCIACAO');
    pAbertura.pInteger01 := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
    // 4 - Preecher os campos chave
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_STATUS.AsString          := 'A';
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_DT_EMISSAO.AsDateTime    := getDate;
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_VALOR.AsFloat            := 0;
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_PARCELAS.AsInteger       := 1;
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_INTERVALO.AsInteger      := 30;
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;

    // 5 - Aplicar um commit não cíclico
    DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Post;
    if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
      DMBorderoNegociacao.fdtrnsBorderoNegociacao.CommitRetaining;
    AbrirQuery(pAbertura);

    // 6 - Colocar o dataset em modo de edição
    DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

// Bordero Recebimento Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
begin
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Close;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.ParamByName('bni_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.ParamByName('bni_bordero_negociacao').AsInteger := pAberturaItem.pInteger01;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Open();
end;

procedure FecharQueryItens();
begin
   DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Close;
end;

procedure IncluirBorderoRecebimentoItem();
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoNegociacao.fdtrnsBorderoNegociacao;

    DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.First;
    while (not(DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_negociacao_item (bni_empresa, bni_bordero_negociacao, bni_sequencial, bni_recebimento, ');
        Query.SQL.Add('                                         bni_valor_aberto, bni_valor_recebido, bni_valor_juros)                                  ');
        Query.SQL.Add('values (:bni_empresa, :bni_bordero_recebimento, :bni_sequencial, :bni_recebimento, :bni_valor_aberto,           ');
        Query.SQL.Add('        :bni_valor_recebido, :bni_valor_juros)                                                                                    ');
        Query.ParamByName('bni_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bni_bordero_recebimento').AsInteger := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
        Query.ParamByName('bni_sequencial').AsInteger := SequencialBorderoRecebimentoItem(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger);
        Query.ParamByName('bni_recebimento').AsInteger := DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger;
        Query.ParamByName('bni_valor_aberto').AsFloat := DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSFC_VALOR_RECEBER.AsFloat;
        if (DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
          Query.ParamByName('bni_valor_juros').AsFloat := DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat
        else
          Query.ParamByName('bni_valor_juros').AsFloat :=  0;
        Query.ParamByName('bni_valor_recebido').AsFloat := 0;
        Query.ExecSQL;
        if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
          DMBorderoNegociacao.fdtrnsBorderoNegociacao.CommitRetaining;
      end;
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoNegociacao.fdtrnsBorderoNegociacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_negociacao_item.bni_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_negociacao_item                                                   ');
    Query.SQL.Add('where                                                                             ');
    Query.SQL.Add('  (tb_bordero_negociacao_item.bni_empresa = :bni_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_negociacao_item.bni_bordero_negociacao = :bni_bordero_negociacao)   ');
    Query.ParamByName('bni_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bni_bordero_negociacao').AsInteger := borderoRecebimento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirBorderoRecebimentoItem(pBorderoRecebimento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoNegociacao.fdtrnsBorderoNegociacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_BORDERO_NEGOCIACAO_ITEM            ');
    Query.SQL.Add(' where (BNI_EMPRESA = :BNI_EMPRESA) and     ');
    Query.SQL.Add('      (BNI_BORDERO_NEGOCIACAO = :BNI_BORDERO_NEGOCIACAO)  ');
    Query.ParamByName('BNI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BNI_BORDERO_NEGOCIACAO').AsInteger := pBorderoRecebimento;
    Query.ExecSQL;
    if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
      DMBorderoNegociacao.fdtrnsBorderoNegociacao.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Selecionar Recebimentos

procedure AbrirQuerySelecionarRecebimentos(pAbertura: TParametro);
begin
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.ParamByName('bri_bordero_recebimento').AsInteger := pAbertura.pInteger01;
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.ParamByName('rec_cliente').AsInteger := pAbertura.pInteger02;
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Open();
end;

procedure FecharQuerySelecionarRecebimentos;
begin
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Close;
end;

procedure MarcarRecebimentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
  registro := DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.GetBookmark;
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.DisableControls;
  try
    DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.First;
    while not(DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Eof) do
    begin
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Edit;
        DMBorderoNegociacao.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString := str;
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Post;
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Next;
    end;
  finally
    if (Registro <> nil) and (DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.GotoBookmark(Registro);
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.FreeBookmark(Registro);
    end;
    DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento, pCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS);
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Clear;
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add(SqlPadrao);
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add(' where  (tb_recebimento.rec_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_cliente = ' + IntToStr(pCliente) + ') ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_aberto = ''S'')                                        ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_status <> ''PC'') and (tb_recebimento.rec_status <> ''BL'') ');
  if (pDataVenctoFinal  >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add(' and ( tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('    and(                                                                           ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('         not exists                                                                ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('            (select '''' from tb_bordero_negociacao_item                            ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('             where (tb_bordero_negociacao_item.bni_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_negociacao_item.bni_bordero_negociacao = ' + IntToStr(pBorderoRecebimento) + ') and      ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_negociacao_item.bni_recebimento = tb_recebimento.rec_id))                    ');
  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('         )                                                                                                    ');

  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.Add('   order by tb_recebimento.rec_dt_vencimento  ');

//  raise Exception.Create(DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.SQL.text);

  DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Open();
end;

procedure CalcularValorBordero(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor total do pedido.
    DMBorderoNegociacao.fdqryTB_BORDERO_NEG.OnCalcFields(DMBorderoNegociacao.fdqryTB_BORDERO_NEG);
    // Crédito
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_VALOR_CREDITO.AsFloat := DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_VALOR_CREDITO.AsFloat;
    // Juros
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_VALOR_JUROS.AsFloat := DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_VALOR_JUROS.AsFloat;
    // Total à receber
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_VALOR.AsFloat :=  DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_RECEBER.AsFloat;
    // Diferenca
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_VALOR_RECEBER.AsFloat :=  DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA.AsFloat;
    // Total Recebimento Criado
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_VALOR_NEGOCIADO.AsFloat :=  DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_NEGOCIADO.AsFloat;
    // Total CEssao de Titulos
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_VALOR_CESSAO_TITULO.AsFloat :=  DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_CESSAO.AsFloat;
  end;
end;

procedure AbrirQueryListaRecebimentos(pNegociacao: integer);
begin
  DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Close;
  DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.ParamByName('rec_id_origem').AsInteger := pNegociacao;
  DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure FecharQueryListaRecebimentos();
begin
  DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure AbrirQueryListaCessaoTitulo(pNegociacao: integer);
begin
  DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.Close;
  DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.ParamByName('rec_id_origem').AsInteger := pNegociacao;
  DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.Open();
end;

procedure FecharQueryListaCessaoTitulo();
begin
  DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.Close;
end;

procedure CancelarFinanceiroPrazo();
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  UClassRecebimento.ExcluirRecebimentosGerados('NEGOCIACAO', DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger, DMBorderoNegociacao.fdtrnsBorderoNegociacao);
  if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Active) then
    DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Refresh;
end;

procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency; pSistema: String);
var
  vValorTotalParcelado, vValorParcela, vValorComissao : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
begin
  vValorTotalParcelado := 0;
  vValorComissao := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((Abs(pValor) / pNrParcelas), 2);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((Abs(vValorParcela) * pPercComissao) / 100), 2);
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := Abs(pValor) - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      if (pValor > 0) then
        objRecebimento.RecTipo := 'DP'
      else
        objRecebimento.RecTipo := 'CR';

      objRecebimento.RecStatus        := 'AB';
      objRecebimento.RecCliente       := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;
      objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento  := getNow();

      if (pValor > 0) then
        objRecebimento.RecDocumento := 'N' + DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsString+ '-' + IntToStr(vParcela)
      else
        objRecebimento.RecDocumento := 'CR' + DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsString + '-' + IntToStr(vParcela);

      objRecebimento.RecValor         :=  Abs(vValorParcela);
      objRecebimento.RecPercComissao  :=  Abs(pPercComissao);
      objRecebimento.RecValorComissao :=  Abs(vValorComissao);
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'NEGOCIACAO';
      objRecebimento.RecIdOrigem      := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA NEGOCIACAO: ' + DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsString;
      objRecebimento.RecSistema       := pSistema;
      objRecebimento.RecPagoCartao    := 'N';

      UClassRecebimento.IncluirRecebimento(objRecebimento, DMBorderoNegociacao.fdtrnsBorderoNegociacao);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
end;

procedure BaixarRecebimentos();
var
  registro: TBookmark;
  ClassRecebimentoItem: TRecebimentoItem;
begin
  registro := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.GetBookmark;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.DisableControls;
  try
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.First;
    while not(DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Eof) do
    begin
      // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
      ClassRecebimentoItem := TRecebimentoItem.Create;
      try
        ClassRecebimentoItem.RitRecebimento     := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMREC_ID.AsInteger;
        ClassRecebimentoItem.RitAcao            := 'NG';
        ClassRecebimentoItem.RitDtAcao          := getDate;
        ClassRecebimentoItem.RitValor           := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_ABERTO.AsCurrency;
        ClassRecebimentoItem.RitHistorico       := 'INCLUSÃO BORDERO DE NEGOCIACAO: ' + DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMBNI_BORDERO_NEGOCIACAO.AsString;
        ClassRecebimentoItem.RitDtLancamento    := getNow();
        ClassRecebimentoItem.RitOrigemMovimento := 'NEGOCIACAO';
        ClassRecebimentoItem.RitOrigemNumero    := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMBNI_BORDERO_NEGOCIACAO.AsInteger;
        ClassRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Recebimento
        UClassRecebimento.IncluirMovimentacaoRecebimento(ClassRecebimentoItem, DMBorderoNegociacao.fdtrnsBorderoNegociacao);
        UClassBorderoNegociacao.AlterarStatusRecebimento(ClassRecebimentoItem.RitRecebimento, 'NG', 'N');

        UClassMovContaRealizado.LancarMovContaRealizado('BD.NEG', 'REC',
                                                          DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMBNI_BORDERO_NEGOCIACAO.AsInteger,
                                                          DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMBNI_RECEBIMENTO.AsInteger,
                                                          DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_ABERTO.AsFloat,
                                                          DMBorderoNegociacao.fdtrnsBorderoNegociacao);
      finally
        FreeAndNil(ClassRecebimentoItem);
      end;
      DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0) then
    begin
      DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.GotoBookmark(Registro);
      DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.FreeBookmark(Registro);
    end;
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.EnableControls;
  end;

  // Altera Status do bordero
  DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_STATUS.AsString := 'F';
end;

procedure AlterarStatusRecebimento(pRecebimento: Integer; pStatus, pAberto: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoNegociacao.fdtrnsBorderoNegociacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_recebimento                            ');
    Query.SQL.Add('set tb_recebimento.rec_status = :rec_status,    ');
    Query.SQL.Add('    tb_recebimento.rec_aberto = :rec_aberto      ');
    Query.SQL.Add('where                                            ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)    ');
    Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)          ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('rec_status').AsString := pStatus;
    Query.ParamByName('rec_aberto').AsString := pAberto;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluiBaixaRecebimentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
var
  Query: TFDQuery;
  vSituacao: string;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoNegociacao.fdtrnsBorderoNegociacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from tb_recebimento_item                                                  ');
    Query.SQL.Add(' where (tb_recebimento_item.rit_empresa = :rit_empresa) and                       ');
    Query.SQL.Add('       (tb_recebimento_item.rit_origem_movimento = :rit_origem_movimento) and     ');
    Query.SQL.Add('       (tb_recebimento_item.rit_origem_numero = :rit_origem_numero)               ');

    Query.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rit_origem_movimento').AsString := pOrigem;
    Query.ParamByName('rit_origem_numero').AsInteger := pOrigemNumero;
    Query.ExecSQL;

    RefazerStatusRecebimentos;
    Query.Close;

    if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
      DMBorderoNegociacao.fdtrnsBorderoNegociacao.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RefazerStatusRecebimentos();
var
  Query: TFDQuery;
  vSituacao: string;
begin
  // Cancelar primeiro Creditos
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.First;
  while not(DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Eof) do
  begin
    // Passar Recebimento para aberto pra testar o STATUS corretamente
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoNegociacao.fdtrnsBorderoNegociacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update tb_recebimento set                    ');
      Query.SQL.Add('    tb_recebimento.rec_aberto = ''S''         ');
      Query.SQL.Add(' where                                        ');
      Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) ');
      Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)       ');

      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMREC_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;

    vSituacao := UClassRecebimento.RetornaStatusRecebimento(DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMBNI_RECEBIMENTO.AsInteger, getDate, DMBorderoNegociacao.fdtrnsBorderoNegociacao);

    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoNegociacao.fdtrnsBorderoNegociacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_recebimento                            ');
      Query.SQL.Add('set tb_recebimento.rec_status = :rec_status, ');
      Query.SQL.Add('    tb_recebimento.rec_aberto = :rec_aberto      ');
      Query.SQL.Add('where                                            ');
      Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)    ');
      Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)          ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMREC_ID.AsInteger;
      Query.ParamByName('rec_status').AsString := vSituacao;

      if (vSituacao = 'BX') then
        Query.ParamByName('rec_aberto').AsString := 'N'
      else
        Query.ParamByName('rec_aberto').AsString := 'S';
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Next;
  end;

  if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
    DMBorderoNegociacao.fdtrnsBorderoNegociacao.CommitRetaining;
end;

function PodeCancelarBordero(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
  registro: TBookmark;
begin
  PodeCancelar := True;
  {
  ( 1°) - Verificar se o borderô pode ser cancelado
    (x) - O Borderô criou um Recebimento [CR - JR], o Recebimento criado foi utilizado?
    (x) - Algum dos Recebimentos selecionados tiveram movimentação posterior ao borderô?
  }
  if (PodeCancelar) then
  begin
    registro := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.GetBookmark;
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.DisableControls;
    try
      DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.First;
      while not(DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Eof) do
      begin
        if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BX') or
           (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PB') or
           (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BN')
        then
        begin
          msg := 'Não podemos cancelar o Borderô, existe movimentação do documento gerado.';
          PodeCancelar := False;
        end;
        DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Next
      end;
    finally
      if (Registro <> nil) and (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0) then
      begin
        DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.GotoBookmark(Registro);
        DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.FreeBookmark(Registro);
      end;
      DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.EnableControls;
    end;    
  end;
  Result := PodeCancelar;
end;

// Cancelar Bordero Recebimento
procedure CancelarBordero();
begin
{
  ( 2°) - Excutar os seguintes passos para cancelar o Borderô
   (x) - Cancelar a baixa de todos Recebimentos selecionados
   (x) - Cancelar os documentos de Juros ou Crédito criados no borderô
   (x) - Cancelar o Boderô
}
  UClassMovContaRealizado.ExcluirMovContaRealizado('NEGOCIACAO', DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger, DMBorderoNegociacao.fdtrnsBorderoNegociacao);
  // Cancela recebimentos selecionados
  UClassBorderoNegociacao.ExcluiBaixaRecebimentosSelecionado('NEGOCIACAO', DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger);
  // Atualiza Status recebimentos selecionados
  UClassBorderoNegociacao.RefazerStatusRecebimentos();
  // Cancelar recebimentos negociação gerados
  UClassBorderoNegociacao.CancelarRecebimentosNegociados();
  UClassBorderoNegociacao.CancelarRecebimentosCessaoTitulo();

  // Coloca Query em Edição e muda Status para CANCELADO
  if not(DMBorderoNegociacao.fdqryTB_BORDERO_NEG.State in [dsInsert, dsEdit]) then
    DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Edit;

  DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_STATUS.AsString := 'C';
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.Post;
end;

procedure CancelarRecebimentosNegociados();
var
  registro: TBookmark;
  ClassRecebimentoItem: TRecebimentoItem;
begin
  registro := DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.GetBookmark;
  try
    DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.First;
    while not(DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString) <> 'CN' then
      begin
         // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        ClassRecebimentoItem := TRecebimentoItem.Create;
        try
          ClassRecebimentoItem.RitRecebimento     := DMBorderoNegociacao.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
          ClassRecebimentoItem.RitAcao            := 'CN';
          ClassRecebimentoItem.RitDtAcao          := getDate;
          ClassRecebimentoItem.RitValor           := 0;
          ClassRecebimentoItem.RitHistorico       := 'CANCELAMENTO MANUAL NEGOCIAÇÃO';
          ClassRecebimentoItem.RitDtLancamento    := getNow();
          ClassRecebimentoItem.RitOrigemMovimento := 'MANUAL';
          ClassRecebimentoItem.RitOrigemNumero    := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
          ClassRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassRecebimento.IncluirMovimentacaoRecebimento(ClassRecebimentoItem, DMBorderoNegociacao.fdtrnsBorderoNegociacao);
          // Alterar Status
          UClassBorderoNegociacao.AlterarStatusRecebimento(ClassRecebimentoItem.RitRecebimento, 'CN', 'N');
        finally
          FreeAndNil(ClassRecebimentoItem);
        end;
      end;
      DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;
    DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

procedure CancelarRecebimentosCessaoTitulo();
var
  registro: TBookmark;
  ClassRecebimentoItem: TRecebimentoItem;
begin
  registro := DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.GetBookmark;
  try
    DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.First;
    while not(DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.Eof) do
    begin
      if (DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULOREC_STATUS.AsString) <> 'CN' then
      begin
         // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        ClassRecebimentoItem := TRecebimentoItem.Create;
        try
          ClassRecebimentoItem.RitRecebimento     := DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULOREC_ID.AsInteger;
          ClassRecebimentoItem.RitAcao            := 'CN';
          ClassRecebimentoItem.RitDtAcao          := getDate;
          ClassRecebimentoItem.RitValor           := 0;
          ClassRecebimentoItem.RitHistorico       := 'CANCELAMENTO MANUAL NEGOCIAÇÃO';
          ClassRecebimentoItem.RitDtLancamento    := getNow();
          ClassRecebimentoItem.RitOrigemMovimento := 'MANUAL';
          ClassRecebimentoItem.RitOrigemNumero    := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
          ClassRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassRecebimento.IncluirMovimentacaoRecebimento(ClassRecebimentoItem, DMBorderoNegociacao.fdtrnsBorderoNegociacao);
          // Alterar Status
          UClassBorderoNegociacao.AlterarStatusRecebimento(ClassRecebimentoItem.RitRecebimento, 'CN', 'N');
        finally
          FreeAndNil(ClassRecebimentoItem);
        end;
      end;
      DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.RecordCount > 0) then
    begin
      DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.GotoBookmark(Registro);
      DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.FreeBookmark(Registro);
    end;
    DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.EnableControls;
  end;
end;

end.
