unit UClassBorderoCobranca;

interface

uses UClassGlobal, System.SysUtils, UClassCliente, DB, FireDAC.Comp.Client, UDMBase,
     Forms, Vcl.Controls, System.StrUtils, Vcl.Dialogs, System.Classes, system.DateUtils,
     UClassRecebimento;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();

  procedure AbrirQueryListaCobEmpresa;
  procedure FecharQueryListaCobEmpresa();

  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure CalcularBordero(Acao: string);
  procedure FiltrarQueryBorderoCobranca(pBordero, pStatus, pMes, pAno:string);

  //Itens
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure AbrirQueryListaItem(pAbertura: TParametro);
  procedure AbrirQueryListaCobrancaCliente(pAbertura: TParametro);
  function SequencialBorderoCobrancaItem(pBorderoCobranca: Integer): Integer;
  procedure AtualizaCodigoRecebimento(pBorderoCobranca, pSequencial: Integer);
  function SequencialRecebimento(): Integer;
  procedure AlterarSelecaoItens(pBordero: Integer; pSelecionar: string);

  //Selecionar clientes
  procedure AbrirQueryListaCliente(pTipo: integer);
  procedure FecharQueryListaCliente();
  procedure IncluirBorderoCobrancaItem();
  procedure ExcluirBorderoCobrancaItem(pBorderoCobranca: integer);

  procedure AbrirQueryListaEmpresa(pAbertura: TParametro);
  procedure FecharQueryListaEmpresa();

  procedure IncluirBorderoCobrancaCliente();
  procedure ExcluirBorderoCobrancaCliente(pBorderoCobranca: integer);

  procedure IncluirBorderoCobrancaEmpresa();
  procedure ExcluirBorderoCobrancaEmpresa(pBorderoCobranca: integer);

  //Financeiro
  procedure GerarFinanceiro(pAcao: string);
  procedure CancelarRecebimento(pRecebimento: integer);

  //Boletos
  procedure EmitirBoleto(pImprimirBoleto: Boolean = True);
  procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);
  procedure ImprimirBoletosCobranca();
  procedure AtualizaStatusBorderoItem(pBorderoCobranca, pSequencial: Integer; pStatus: string);
  procedure ConfigurarComponenteEmail(pPadrao: Integer);
  procedure EnviarEmailBoleto();

  //Cobrança
  procedure ExcluirRecebimentosGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
  function VerificarSeRecebimentoExiste(pIdOrigem: Integer): Integer;

  procedure EnviarEmailCobranca(pMensagem, pEmail: string);
  procedure AbrirQueryListaCarne(pCliente: integer);
  procedure ExcluirCarne(pCarne: integer);

  procedure GerarFinanceiroCarneCliente();
  function CalcularDataVencimento(DataInicial: TDateTime; DiaVencimento: Word; pInicioAno: Boolean = False): TDateTime;
  procedure GerarBoletosCarne(Acao: string);
  procedure ImprimirBoletosCarne(pTipoBoleto: string = '');
  procedure FiltrarQueryListaBoletos(pCobranca, pCidade: Integer);
  procedure AlterarSelecaoClientes(pBordero: Integer; pSelecionar: string);

var
  vAcaoManutencao: string;
  QryAnterior, QryNovo: TFDQuery;
  vNotaFiscal: Integer;
  QryItemAnterior, QryItemNovo: TFDQuery;
  vHint: THintWindow;
  objRecebimento: TRecebimento;

implementation

uses UDMBorderoCobranca, UClassAuditoria, UClassBoleto, UCadBoletoConf,
  UDMBoleto, USplash, UClassFormaPagto, UDMFormaPagto;

procedure AbrirQueryLista;
begin
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Close;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Close;
  if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
    DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
end;

procedure AbrirQueryListaCobEmpresa;
begin
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.Close;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.Open();
end;

procedure FecharQueryListaCobEmpresa;
begin
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.Close;
  if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
    DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoCobranca.AbrirQueryListaItem(pAbertura);
  // Abrir Query Lista cliente
  UClassBorderoCobranca.AbrirQueryListaCobrancaCliente(pAbertura);
  // Abrir Query Recebimentos
  UClassFormaPagto.AbrirQueryPesquisa;

  // Abrir Query para manutenção do Recebimento
  DMBorderoCobranca.fdqryTB_BORDERO_COB.Close;
  DMBorderoCobranca.fdqryTB_BORDERO_COB.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryTB_BORDERO_COB.ParamByName('bdc_id').AsInteger := pAbertura.pInteger01;
  DMBorderoCobranca.fdqryTB_BORDERO_COB.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  registro: TBookmark;
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsString;
    vAudDescricao := 'REFERENTE: ' + DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DATA_REF.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      UClassBorderoCobranca.CalcularBordero(Acao);
      // Gravar Nota Fiscal
      if (DMBorderoCobranca.fdqryTB_BORDERO_COB.State in [dsEdit, dsInsert]) then
        DMBorderoCobranca.fdqryTB_BORDERO_COB.Post;
    end
    else
    if (Acao = 'C') then
    begin
      // Cancelando o pedido
      DMBorderoCobranca.fdqryTB_BORDERO_COB.Edit;
      DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString := 'C';
      DMBorderoCobranca.fdqryTB_BORDERO_COB.Post;
      try
        registro := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.GetBookmark;
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.DisableControls;
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.First;
        while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Eof) do
        begin
          //Cancelar recebimento
          if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger > 0) then
            UClassBorderoCobranca.CancelarRecebimento(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger);

          DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Next;
        end;
      finally
        if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.RecordCount > 0) then
        begin
          DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.GotoBookmark(Registro);
          DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.FreeBookmark(Registro);
        end;
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.EnableControls;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
      DMBorderoCobranca.fdqryTB_BORDERO_COB.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMBorderoCobranca.fdqryTB_BORDERO_COB;
      UClassAuditoria.AuditarQuery('TB_BORDERO_COBRANCA',
                                   'BORDERÔ COBRANÇA PLANO',
                                   vAudID,
                                   vAudDescricao,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMBorderoCobranca.fdtrnsBorderoCobranca,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
      DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoCobranca.fdqryTB_BORDERO_COB.Active)) then
        Exit;
      UClassBorderoCobranca.ExcluirBorderoCobrancaItem(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger);
      DMBorderoCobranca.fdqryTB_BORDERO_COB.Delete;
      if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
        DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
    end
    else
    begin
      if (DMBorderoCobranca.fdqryTB_BORDERO_COB.State in [dsEdit]) then
        DMBorderoCobranca.fdqryTB_BORDERO_COB.Cancel;
      if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
        DMBorderoCobranca.fdtrnsBorderoCobranca.Rollback;
    end;
  end;
  // Fechar Query Manutenção Bordero
  DMBorderoCobranca.fdqryTB_BORDERO_COB.Close;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Close;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Close;

  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;

  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBorderoCobranca.fdtrnsBorderoCobranca.StartTransaction;
  DMBorderoCobranca.fdqryTB_BORDERO_COB.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassBorderoCobranca.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoCobranca.fdqryTB_BORDERO_COB.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_COBRANCA');

    // 4 - Preecher os campos chave
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DT_LANCAMENTO.AsDateTime   := getNow;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DT_EMISSAO.AsDateTime      := getNow;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString            := 'D';
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_VALOR.AsCurrency           := 0;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_NR_PARCELAS.AsInteger      := 12;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_USUARIO.AsInteger          := TGlobal.GetInstance.UsuId;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DATA_REF.AsDateTime        := TGlobal.GetInstance.RetornaPrimeiroDiaAno;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_CLI_GRUPO.AsInteger        := 23888;
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString              := pAbertura.pString01;

    if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString = 'E') then
      DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_NR_PARCELAS.AsInteger := 1;

    // 5 - Aplicar um commit não cíclico
    if (DMBorderoCobranca.fdqryTB_BORDERO_COB.State in [dsEdit, dsInsert]) then
      DMBorderoCobranca.fdqryTB_BORDERO_COB.Post;

    if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
      DMBorderoCobranca.fdtrnsBorderoCobranca.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoCobranca.fdqryTB_BORDERO_COB.Edit;
  end;

  if (Acao = 'A') or (Acao = 'F')then
  begin
    // 1 - Abrir o dataset
    UClassBorderoCobranca.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoCobranca.fdqryTB_BORDERO_COB.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMBorderoCobranca.fdqryTB_BORDERO_COB.SQL.Text;
    QryAnterior.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('bdc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassBorderoCobranca.AbrirQuery(pAbertura);
  end;
end;

procedure CalcularBordero(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor total do bordero.
    DMBorderoCobranca.fdqryTB_BORDERO_COB.OnCalcFields(DMBorderoCobranca.fdqryTB_BORDERO_COB);
  end;
end;

procedure FiltrarQueryBorderoCobranca(pBordero, pStatus, pMes, pAno:string);
var
  SqlPadrao: String;
begin
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoCobranca.fdqryLISTA_BORDERO_COB);
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Clear;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Add(SqlPadrao);
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Add(' where ( tb_bordero_cobranca.bdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Add(' and ( tb_bordero_cobranca.bdc_id = ' + pBordero + ')' );

  if (pStatus <> EmptyStr) then
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Add(' and ( tb_bordero_cobranca.bdc_status = ' + QuotedStr(pStatus) + ')' );

  if (pMes <> EmptyStr) then
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Add(' and ( tb_bordero_cobranca.bdc_mes = ' + pMes + ')' );

  if (pAno <> EmptyStr) then
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Add(' and ( tb_bordero_cobranca.bdc_ano = ' + pAno + ')' );

  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Add(' order by tb_bordero_cobranca.bdc_id desc');
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Open();
end;

procedure AbrirQueryListaItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção dos Itens do bordero
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Close;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.ParamByName('bci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.ParamByName('bci_cobranca_origem').AsInteger := pAbertura.pInteger01;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Open;
end;

procedure AbrirQueryListaCobrancaCliente(pAbertura: TParametro);
begin
  // Abrir Query para manutenção dos Itens do bordero
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Close;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.ParamByName('bcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.ParamByName('bcc_bordero_cobranca').AsInteger := pAbertura.pInteger01;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Open;
end;

function SequencialBorderoCobrancaItem(pBorderoCobranca: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_cobranca_item.bci_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_cobranca_item                                                   ');
    Query.SQL.Add('where                                                                           ');
    Query.SQL.Add('  (tb_bordero_cobranca_item.bci_empresa = :bci_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_cobranca_item.bci_bordero_cobranca = :bci_bordero_cobranca)       ');
    Query.ParamByName('bci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bci_bordero_cobranca').AsInteger := pBorderoCobranca;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure AtualizaCodigoRecebimento(pBorderoCobranca, pSequencial: Integer);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_bordero_cobranca_item                                                   ');
    Query.SQL.Add(' SET tb_bordero_cobranca_item.bci_recebimento = :pRecebimento,                     ');
    Query.SQL.Add('     tb_bordero_cobranca_item.bci_status = ''F''                                   ');
    Query.SQL.Add(' where                                                                             ');
    Query.SQL.Add('     ((tb_bordero_cobranca_item.bci_empresa = :bci_empresa)                        ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_bordero_cobranca_item.bci_bordero_cobranca = :bci_bordero)                ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_bordero_cobranca_item.bci_sequencial = :bci_sequencial))                  ');
    Query.ParamByName('bci_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bci_bordero').AsInteger    := pBorderoCobranca;
    Query.ParamByName('bci_sequencial').AsInteger := pSequencial;
    Query.ParamByName('pRecebimento').AsInteger   := UClassBorderoCobranca.SequencialRecebimento();
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
      DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialRecebimento(): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_sequencial.seq_sequencial ');
    Query.SQL.Add('from tb_sequencial                  ');
    Query.SQL.Add('where (tb_sequencial.seq_tabela = :seq_tabela)');
    Query.SQL.Add('and  (tb_sequencial.seq_empresa = :seq_empresa) ');
    Query.SQL.Add(' order by tb_sequencial.seq_sequencial desc ');
    Query.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('seq_tabela').AsString := 'TB_RECEBIMENTO';
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('seq_sequencial').AsInteger
    else
      Result := 1;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;

procedure AbrirQueryListaCliente(pTipo: integer);
var
  SqlPadrao: String;
begin
  DMBorderoCobranca.fdqryLISTA_CLIENTES.Close;
  DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Clear;

  if (pTipo = 0) then
  begin
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add(' select                                                            ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    tb_cliente.cli_id,                                             ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    tb_cliente.cli_fantasia_apelido,                               ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    tb_cliente.cli_vendedor,                                       ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    tb_cliente.cli_gerar_boletos,                                  ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    coalesce(tb_cliente.cli_vcto_boleto, 10) as cli_vcto_boleto,   ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    tb_cliente.cli_valor_mensalidade,                              ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    tb_cliente.cli_dt_inicio                                       ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add(' from tb_cliente                                                   ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add(' where                                                             ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('      (tb_cliente.cli_empresa = :cli_empresa)                      ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    and                                                            ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('      (tb_cliente.cli_status <> ''I'')                             ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    and                                                            ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('      (tb_cliente.cli_bloqueado <> ''S'')                          ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    and                                                            ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('      (tb_cliente.cli_grupo = ''23888'')                           ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add(' order by tb_cliente.cli_rsocial_nome                              ');
  end
  else
  begin
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('SELECT                                                             ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    DISTINCT c.cli_id,                                             ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    C.cli_rsocial_nome as cli_fantasia_apelido,                    ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    c.cli_vendedor,                                                ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    c.cli_gerar_boletos,                                           ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    coalesce(c.cli_vcto_boleto, 10) as cli_vcto_boleto,            ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    c.cli_valor_mensalidade,                                       ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    c.cli_dt_inicio                                                ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('FROM tb_cliente c                                                  ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('INNER JOIN tb_recebimento r                                        ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    ON r.rec_empresa = c.cli_empresa                               ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    AND r.rec_cliente = c.cli_id                                   ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('INNER JOIN tb_recebimento_item ri                                  ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    ON r.rec_empresa = ri.rit_empresa                              ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    AND r.rec_id = ri.rit_recebimento                              ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('    AND ri.rit_acao = ''RC''                                       ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('WHERE c.cli_empresa = :cli_empresa                                 ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('  AND r.rec_status IN (''BX'', ''PB'') -- pago                     ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('  AND ri.rit_dt_acao BETWEEN :data_inicial AND :data_final         ');

    //DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('  AND ((c.cli_grupo = 23888) OR (c.cli_grupo IS NULL))             ');

    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('  AND (c.cli_grupo = 23888)                                        ');

    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('  AND (c.cli_status <> ''I'')                                      ');
    DMBorderoCobranca.fdqryLISTA_CLIENTES.SQL.Add('  AND (c.cli_bloqueado <> ''S'')                                   ');

    DMBorderoCobranca.fdqryLISTA_CLIENTES.ParamByName('data_inicial').AsDate := EncodeDate(YearOf(Date), 1, 1);
    DMBorderoCobranca.fdqryLISTA_CLIENTES.ParamByName('data_final').AsDate := EncodeDate(YearOf(Date), 12, 31);
  end;

  DMBorderoCobranca.fdqryLISTA_CLIENTES.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_CLIENTES.Open();
end;

procedure FecharQueryListaCliente;
begin
  DMBorderoCobranca.fdqryLISTA_CLIENTES.Close;
  if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
    DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
end;

procedure AbrirQueryListaEmpresa(pAbertura: TParametro);
var
  SqlPadrao: String;
begin
  DMBorderoCobranca.fdqryLISTA_EMPRESA.Close;
  DMBorderoCobranca.fdqryLISTA_EMPRESA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_EMPRESA.ParamByName('data1').AsDate := pAbertura.pData01;
  DMBorderoCobranca.fdqryLISTA_EMPRESA.ParamByName('data2').AsDate := pAbertura.pData02;
  DMBorderoCobranca.fdqryLISTA_EMPRESA.Open();
end;

procedure FecharQueryListaEmpresa;
begin
  DMBorderoCobranca.fdqryLISTA_EMPRESA.Close;
  if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
    DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
end;

// Incluir Recebimento no Borderô
procedure IncluirBorderoCobrancaItem();
var
  Query: TFDQuery;
  vDtVcto, vDia: string;
  i, vParcelas, vMeses: Integer;
  vParcelaPorporcional, vVlrParcela: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    DMBorderoCobranca.fdqryLISTA_CLIENTES.First;
    while (not(DMBorderoCobranca.fdqryLISTA_CLIENTES.Eof)) do
    begin
      if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsInteger <= 12) then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_cobranca_item (bci_empresa,                ');
        Query.SQL.Add('                                      bci_bordero_cobranca,       ');
        Query.SQL.Add('                                      bci_sequencial,             ');
        Query.SQL.Add('                                      bci_cliente,                ');
        Query.SQL.Add('                                      bci_vendedor,               ');
        Query.SQL.Add('                                      bci_valor,                  ');
        Query.SQL.Add('                                      bci_gerar,                  ');
        Query.SQL.Add('                                      bci_status,                 ');
        Query.SQL.Add('                                      bci_dt_emissao,             ');
        Query.SQL.Add('                                      bci_dt_vcto)                ');
        Query.SQL.Add('values                               (:bci_empresa,               ');
        Query.SQL.Add('                                      :bci_bordero_cobranca,      ');
        Query.SQL.Add('                                      :bci_sequecial,             ');
        Query.SQL.Add('                                      :bci_cliente,               ');
        Query.SQL.Add('                                      :bci_vendedor,              ');
        Query.SQL.Add('                                      :bci_valor,                 ');
        Query.SQL.Add('                                      :bci_gerar,                 ');
        Query.SQL.Add('                                      :bci_status,                ');
        Query.SQL.Add('                                      :bci_dt_emissao,            ');
        Query.SQL.Add('                                      :bci_dt_vcto)               ');

        if (DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VCTO_BOLETO.AsInteger = 0) then
        begin
          MessageDlg('DIA VCTO da cobrança do cliente ' +
                     DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_FANTASIA_APELIDO.AsString +
                     ' não foi informado.', mtWarning, [mbOK], 0);
          Exit;
        end;

        vDtVcto := FormatFloat('00', DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VCTO_BOLETO.AsInteger) + '/' + FormatFloat('00', DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsInteger) + '/' + FormatFloat('0000', DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ANO.AsInteger);

        Query.ParamByName('bci_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bci_bordero_cobranca').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
        Query.ParamByName('bci_sequecial').AsInteger        := SequencialBorderoCobrancaItem(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger);
        Query.ParamByName('bci_cliente').AsInteger          := DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_ID.AsInteger;
        Query.ParamByName('bci_vendedor').AsInteger         := DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VENDEDOR.AsInteger;
        Query.ParamByName('bci_valor').AsCurrency           := DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VALOR_MENSALIDADE.AsCurrency;
        Query.ParamByName('bci_gerar').AsString             := 'S';
        Query.ParamByName('bci_status').AsString            := 'A';
        Query.ParamByName('bci_dt_emissao').AsDate          := getNow;
        Query.ParamByName('bci_dt_vcto').AsDate             := StrToDate(vDtVcto);
        Query.ExecSQL;
      end
      else
      begin
        //Pego o dia de inicio
        vDia   := Copy(DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_DT_INICIO.AsString, 1, 2);

        if (vDia = EmptyStr) then
          vDia := '01';

        vMeses := MonthsBetween(DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_DT_INICIO.AsDateTime,
                                StrToDate(vDia + '/12/' + DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ANO.AsString));

        if ((DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_VCTO_PRI_PARCELA.AsDateTime > 0) and
           (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_VCTO_SEG_PARCELA.AsDateTime > 0))
        then
          vParcelas := 2
        else
          vParcelas := 1;

        if (vMeses < 12) then
        begin
          vParcelas   := 1;
          vParcelaPorporcional := TGlobal.GetInstance.Arredondar((DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VALOR_MENSALIDADE.AsCurrency * (vMeses / 12)), 2);

          //Se o valor da mensalidade do proporcional for maior que 100,00 pode dividir de 2 vezes
          if (DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VALOR_MENSALIDADE.AsCurrency > 100) then
          begin
            vParcelas   := 2;
            vVlrParcela := TGlobal.GetInstance.Arredondar(vParcelaPorporcional / 2, 2);
          end;
        end
        else
        begin
          vVlrParcela := TGlobal.GetInstance.Arredondar(DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VALOR_MENSALIDADE.AsCurrency / 2, 2);
        end;

        if (vMeses > 3) then
        begin
          for i := 1 to vParcelas do
          begin
            Query.Close;
            Query.SQL.Clear;
            Query.SQL.Add('insert into tb_bordero_cobranca_item (bci_empresa,                ');
            Query.SQL.Add('                                      bci_bordero_cobranca,       ');
            Query.SQL.Add('                                      bci_sequencial,             ');
            Query.SQL.Add('                                      bci_cliente,                ');
            Query.SQL.Add('                                      bci_vendedor,               ');
            Query.SQL.Add('                                      bci_valor,                  ');
            Query.SQL.Add('                                      bci_gerar,                  ');
            Query.SQL.Add('                                      bci_status,                 ');
            Query.SQL.Add('                                      bci_dt_emissao,             ');
            Query.SQL.Add('                                      bci_parcela,                ');
            Query.SQL.Add('                                      bci_dt_vcto)                ');
            Query.SQL.Add('values                               (:bci_empresa,               ');
            Query.SQL.Add('                                      :bci_bordero_cobranca,      ');
            Query.SQL.Add('                                      :bci_sequecial,             ');
            Query.SQL.Add('                                      :bci_cliente,               ');
            Query.SQL.Add('                                      :bci_vendedor,              ');
            Query.SQL.Add('                                      :bci_valor,                 ');
            Query.SQL.Add('                                      :bci_gerar,                 ');
            Query.SQL.Add('                                      :bci_status,                ');
            Query.SQL.Add('                                      :bci_dt_emissao,            ');
            Query.SQL.Add('                                      :bci_parcela,               ');
            Query.SQL.Add('                                      :bci_dt_vcto)               ');

            if (DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VCTO_BOLETO.AsInteger = 0) then
            begin
              MessageDlg('DIA VCTO da cobrança do cliente ' +
                         DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_FANTASIA_APELIDO.AsString +
                         ' não foi informado.', mtWarning, [mbOK], 0);
              Exit;
            end;

            Query.ParamByName('bci_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
            Query.ParamByName('bci_bordero_cobranca').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
            Query.ParamByName('bci_sequecial').AsInteger        := SequencialBorderoCobrancaItem(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger);
            Query.ParamByName('bci_cliente').AsInteger          := DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_ID.AsInteger;
            Query.ParamByName('bci_vendedor').AsInteger         := DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VENDEDOR.AsInteger;
            Query.ParamByName('bci_valor').AsCurrency           := vVlrParcela;
            Query.ParamByName('bci_gerar').AsString             := 'S';
            Query.ParamByName('bci_status').AsString            := 'A';
            Query.ParamByName('bci_parcela').AsInteger          := i;
            Query.ParamByName('bci_dt_emissao').AsDate          := getNow;

            if (i = 1) then
              Query.ParamByName('bci_dt_vcto').AsDate             := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_VCTO_PRI_PARCELA.AsDateTime
            else
              Query.ParamByName('bci_dt_vcto').AsDate             := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_VCTO_SEG_PARCELA.AsDateTime;

            Query.ExecSQL;

          end

        end;
      end;

      DMBorderoCobranca.fdqryLISTA_CLIENTES.Next

    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirBorderoCobrancaItem(pBorderoCobranca: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_cobranca_item               ');
    Query.SQL.Add(' where (bci_empresa = :bci_empresa) and       ');
    Query.SQL.Add('      (bci_bordero_cobranca = :bci_bordero_cobranca)  ');
    Query.ParamByName('bci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bci_bordero_cobranca').AsInteger := pBorderoCobranca;
    Query.ExecSQL;
    Query.Close;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_cobranca_cliente            ');
    Query.SQL.Add(' where (bcc_empresa = :bcc_empresa) and       ');
    Query.SQL.Add('      (bcc_bordero_cobranca = :bcc_bordero_cobranca)  ');
    Query.ParamByName('bcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bcc_bordero_cobranca').AsInteger := pBorderoCobranca;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirBorderoCobrancaCliente();
var
  Query: TFDQuery;
  vDtVcto, vDia: string;
  i, vParcelas, vMeses: Integer;
  vParcelaPorporcional, vVlrParcela: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;

    ConstruiSplash('Aguarde... Incluíndo os clientes.', 'V', True);

    DMBorderoCobranca.fdqryLISTA_CLIENTES.First;
    i := 0;

    FrmSplash.pbProgresso.Position := 1;
    FrmSplash.pbProgresso.Properties.Min := 1;
    FrmSplash.pbProgresso.Properties.Max := DMBorderoCobranca.fdqryLISTA_CLIENTES.RecordCount;

    while (not(DMBorderoCobranca.fdqryLISTA_CLIENTES.Eof)) do
    begin
      i := i + 1;

      FrmSplash.pbProgresso.Position := i + 1;
      FrmSplash.pbProgresso.Refresh;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_BORDERO_COBRANCA_CLIENTE (BCC_EMPRESA,                ');
      Query.SQL.Add('                                                    BCC_BORDERO_COBRANCA,       ');
      Query.SQL.Add('                                                    BCC_CLIENTE,                ');
      Query.SQL.Add('                                                    BCC_VALOR,                  ');
      Query.SQL.Add('                                                    BCC_GERAR,                  ');
      Query.SQL.Add('                                                    BCC_DIA_VCTO,               ');
      Query.SQL.Add('                                                    BCC_STATUS,                 ');
      Query.SQL.Add('                                                    BCC_FORMA_PGTO,             ');
      Query.SQL.Add('                                                    BCC_PARCELA)                ');
      Query.SQL.Add(' values (:BCC_EMPRESA,                                                          ');
      Query.SQL.Add('         :BCC_BORDERO_COBRANCA,                                                 ');
      Query.SQL.Add('         :BCC_CLIENTE,                                                          ');
      Query.SQL.Add('         :BCC_VALOR,                                                            ');
      Query.SQL.Add('         :BCC_GERAR,                                                            ');
      Query.SQL.Add('         :BCC_DIA_VCTO,                                                         ');
      Query.SQL.Add('         :BCC_STATUS,                                                           ');
      Query.SQL.Add('         :BCC_FORMA_PGTO,                                                       ');
      Query.SQL.Add('         :BCC_PARCELA)                                                          ');
      Query.SQL.Add(' matching (BCC_EMPRESA, BCC_BORDERO_COBRANCA, BCC_CLIENTE)                      ');

      Query.ParamByName('BCC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('BCC_BORDERO_COBRANCA').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
      Query.ParamByName('BCC_CLIENTE').AsInteger          := DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_ID.AsInteger;
      Query.ParamByName('BCC_VALOR').AsCurrency           := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_VALOR.AsCurrency;
      Query.ParamByName('BCC_GERAR').AsString             := 'S';
      Query.ParamByName('BCC_STATUS').AsString            := 'N';
      Query.ParamByName('BCC_PARCELA').AsInteger          := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_NR_PARCELAS.AsInteger;
      Query.ParamByName('BCC_DIA_VCTO').AsInteger         := DMBorderoCobranca.fdqryLISTA_CLIENTESCLI_VCTO_BOLETO.AsInteger;
      Query.ParamByName('BCC_FORMA_PGTO').AsInteger       := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_FORMA_PGTO.AsInteger;
      Query.ExecSQL;

      DMBorderoCobranca.fdqryLISTA_CLIENTES.Next

    end;
    Query.Close;
  finally
    FreeAndNil(Query);
    DestruirSplash;
  end;
end;

procedure ExcluirBorderoCobrancaCliente(pBorderoCobranca: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_cobranca_cliente            ');
    Query.SQL.Add(' where (bcc_empresa = :bcc_empresa) and       ');
    Query.SQL.Add('      (bcc_bordero_cobranca = :bcc_bordero_cobranca)  ');
    Query.ParamByName('bcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bcc_bordero_cobranca').AsInteger := pBorderoCobranca;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirBorderoCobrancaEmpresa();
var
  Query: TFDQuery;
  vDtVcto, vDia: string;
  i, vParcelas, vMeses: Integer;
  vParcelaPorporcional, vVlrParcela: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;

    DMBorderoCobranca.fdqryLISTA_EMPRESA.First;

    while (not(DMBorderoCobranca.fdqryLISTA_EMPRESA.Eof)) do
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_BORDERO_COBRANCA_CLIENTE (BCC_EMPRESA,                ');
      Query.SQL.Add('                                                    BCC_BORDERO_COBRANCA,       ');
      Query.SQL.Add('                                                    BCC_CLIENTE,                ');
      Query.SQL.Add('                                                    BCC_VALOR,                  ');
      Query.SQL.Add('                                                    BCC_GERAR,                  ');
      Query.SQL.Add('                                                    BCC_DIA_VCTO,               ');
      Query.SQL.Add('                                                    BCC_STATUS,                 ');
      Query.SQL.Add('                                                    BCC_PARCELA)                ');
      Query.SQL.Add(' values (:BCC_EMPRESA,                                                          ');
      Query.SQL.Add('         :BCC_BORDERO_COBRANCA,                                                 ');
      Query.SQL.Add('         :BCC_CLIENTE,                                                          ');
      Query.SQL.Add('         :BCC_VALOR,                                                            ');
      Query.SQL.Add('         :BCC_GERAR,                                                            ');
      Query.SQL.Add('         :BCC_DIA_VCTO,                                                         ');
      Query.SQL.Add('         :BCC_STATUS,                                                           ');
      Query.SQL.Add('         :BCC_PARCELA)                                                          ');
      Query.SQL.Add(' matching (BCC_EMPRESA, BCC_BORDERO_COBRANCA, BCC_CLIENTE)                      ');

      Query.ParamByName('BCC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('BCC_BORDERO_COBRANCA').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
      Query.ParamByName('BCC_CLIENTE').AsInteger          := DMBorderoCobranca.fdqryLISTA_EMPRESAEMP_ID_EMPRESA.AsInteger;
      Query.ParamByName('BCC_VALOR').AsCurrency           := DMBorderoCobranca.fdqryLISTA_EMPRESAPEV_VALOR_TOTAL.AsCurrency;
      Query.ParamByName('BCC_GERAR').AsString             := 'S';
      Query.ParamByName('BCC_STATUS').AsString            := 'N';
      Query.ParamByName('BCC_PARCELA').AsInteger          := 1;
      Query.ParamByName('BCC_DIA_VCTO').AsInteger         := DMBorderoCobranca.fdqryLISTA_EMPRESAEMP_VCTO_BOLETO.AsInteger;
      Query.ExecSQL;

      DMBorderoCobranca.fdqryLISTA_EMPRESA.Next

    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirBorderoCobrancaEmpresa(pBorderoCobranca: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_cobranca_cliente            ');
    Query.SQL.Add(' where (bcc_empresa = :bcc_empresa) and       ');
    Query.SQL.Add('      (bcc_bordero_cobranca = :bcc_bordero_cobranca)  ');
    Query.ParamByName('bcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bcc_bordero_cobranca').AsInteger := pBorderoCobranca;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Financeiro
procedure GerarFinanceiro(pAcao: string);
var
  objRecebimento: TRecebimento;
  registro: TBookmark;
begin
  try
    try
      // Excluir Recebimentos Gerados para Gerar novamente
      if pAcao = 'I' then
      begin
        UClassBorderoCobranca.ExcluirRecebimentosGerados('COBRANCA',
                                                         DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger,
                                                         DMBorderoCobranca.fdtrnsBorderoCobranca);
      end;

      objRecebimento := TRecebimento.Create;
      registro := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GetBookmark;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.DisableControls;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
      while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Eof) do
      begin
        if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_GERAR.AsString = 'S') then
        begin

          if (VerificarSeRecebimentoExiste(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger) = 0) then
          begin
            if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger > 0) then
              pAcao := 'A'
            else
              pAcao := 'I';
          end;

          if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger > 0) then
          begin
            if (pAcao = 'A') then
            begin
              objRecebimento.RecId        := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger;
              objRecebimento.RecDtEmissao := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_EMISSAO.AsDateTime;
            end
            else
              objRecebimento.RecDtEmissao     := getDate;
          end
          else
            objRecebimento.RecDtEmissao     := getDate;

          objRecebimento.RecTipo          := 'DP';
          objRecebimento.RecStatus        := 'AB';
          objRecebimento.RecCliente       := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_CLIENTE.AsInteger;
          objRecebimento.RecDtVencimento  := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsDateTime;
          objRecebimento.RecDtLancamento  := getNow();
          objRecebimento.RecDocumento     := 'C' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsString + '-' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsString;
          objRecebimento.RecValor         :=  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_VALOR.AsCurrency;
          objRecebimento.RecAberto        := 'S';
          objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
          objRecebimento.RecOrigem        := 'COBRANCA';
          objRecebimento.RecIdOrigem      := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsInteger;

          if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsInteger = 13) then
          begin
            objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA COBRANCA: ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsString +
                                               sLineBreak +
                                               DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_PARCELA.AsString + ' PARCELA DO DECIMO TERCEIRO.';
          end
          else
            objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA COBRANCA: ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsString;

          objRecebimento.RecSistema       := 'S';
          objRecebimento.RecPagoCartao    := 'N';
          objRecebimento.RecVendedor      := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_VENDEDOR.AsInteger;
          objRecebimento.RecPercComissao  := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMVDR_COMISSAO.AsCurrency;
          objRecebimento.RecValorComissao := TGlobal.GetInstance.Arredondar(((DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_VALOR.AsCurrency * DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMVDR_COMISSAO.AsCurrency) / 100), 2);

          UClassRecebimento.IncluirRecebimento(objRecebimento, DMBorderoCobranca.fdtrnsBorderoCobranca, pAcao);

          if (pAcao = 'I') then
            UClassBorderoCobranca.AtualizaCodigoRecebimento(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsInteger, DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsInteger);

        end;
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
      end;
      //Atualiza Status Bordero Cobrança - Faturado
      if (pAcao = 'I') then
      begin
        if ((DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString <> 'E') and
           (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString <> 'B'))
        then
          DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString := 'F';
      end;
    finally
      if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0) then
      begin
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GotoBookmark(Registro);
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.FreeBookmark(Registro);
      end;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.EnableControls;
      // Refresh Query dos ítens
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Refresh;
      // Posiciona no primeiro registro
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
      // Libera a variável
      FreeAndNil(objRecebimento);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure CancelarRecebimento(pRecebimento: Integer);
var
  Query: TFDQuery;
  ClassRecebimentoItem: TRecebimentoItem;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Delete from tb_recebimento_item                                                   ');
    Query.SQL.Add(' where                                                                             ');
    Query.SQL.Add('     ((tb_recebimento_item.rit_empresa = :rec_empresa)                             ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_recebimento_item.rit_recebimento = :rec_id))                              ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger      := pRecebimento;
    Query.ExecSQL;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Delete from tb_recebimento                                                             ');
    Query.SQL.Add(' where                                                                             ');
    Query.SQL.Add('     ((tb_recebimento.rec_empresa = :rec_empresa)                                  ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_recebimento.rec_id = :rec_id))                                            ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger      := pRecebimento;
    Query.ExecSQL;
    Query.Close;

    // Comitar
    if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
      DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
  finally
    FreeAndNil(Query);
    FreeAndNil(ClassRecebimentoItem);
  end;
end;


//Boletos
procedure EmitirBoleto(pImprimirBoleto: Boolean = True);
var
  vStatusNF: string;
  vAberturaPedido: TParametro;
  vBoletoConf: integer;
  vTemBoleto: Boolean;
  registro: TBookmark;
begin
  // Boletos
  vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
  if (vBoletoConf = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;

  try
    //Limpa lista para não acumular varios boletos
    DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
    //Variavel para verificar se deu tudo certo
    vTemBoleto := True;
    //Gerar os boletos
    UClassBorderoCobranca.GerarBoletos(vBoletoConf, pImprimirBoleto);

    registro := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GetBookmark;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.DisableControls;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
    while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Eof) do
    begin

      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_GERAR.AsString <> 'S') then
      begin
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
        Continue;
      end;

      //Imprimir Todas a boletas
      try
        //Mostrar Mensagem
        vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO BOLETO: ' +
                                                   DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_FANTASIA_APELIDO.AsString, 100);
        // Abrir Query Boletos
        UClassBoleto.FiltrarQueryListaBoletos(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMREC_DOCUMENTO.AsString,
                                              EmptyStr,
                                              EmptyStr,
                                              'COBRANCA',
                                              EmptyStr,
                                              EmptyStr,
                                              DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsString,
                                              0,
                                              0,
                                              0,
                                              0);
        UClassBorderoCobranca.ImprimirBoletosCobranca;
      finally
        FreeAndNil(vHint);
        UClassBoleto.FecharQueryListaBoletos;
      end;

      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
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
    // Limpar Boletos
    DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
    if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0) then
    begin
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GotoBookmark(Registro);
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.FreeBookmark(Registro);
    end;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.EnableControls;
  end;
end;

procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);
var
  registro: TBookmark;
  vBoleto:  TBoleto;
  vCliente: TCliente;
  vParcela: Integer;
  vAberturaConf: TParametro;
begin
  vParcela := 0;
  // Incluir Boletos SISTEMA = SIM
  vAberturaConf.pInteger01 := pBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO BOLETOS...', 000);
  try
    registro := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GetBookmark;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.DisableControls;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
    while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Eof) do
    begin
      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_STATUS.AsString <> 'F') then
      begin
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
        Continue;
      end;

      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_GERAR.AsString <> 'S') then
      begin
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
        Continue;
      end;

      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMREC_STATUS.AsString = 'AB') then
      begin
        vBoleto := TBoleto.Create;
        vCliente := UClassCliente.RetornarDadosCliente(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_CLIENTE.AsInteger);
        try
          vBoleto.BolId                   := TGlobal.GetInstance.proximoID('TB_BOLETO');
          vBoleto.BolBoletoConf           := pBoletoConf;
          vBoleto.BolSelecionado          := 'S';
          vBoleto.BolStatus               := 'A';
          vBoleto.BolCarteira             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
          vBoleto.BolEspecieDoc           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
          vBoleto.BolDocumento            := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMREC_DOCUMENTO.AsString;
          vBoleto.BolParcela              := vParcela + 1;
          vBoleto.BolDtDocumento          := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_EMISSAO.AsDateTime;
          vBoleto.BolDtVencimento         := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsDateTime;
          vBoleto.BolDtLancamento         := getNow;
          vBoleto.BolNossoNumero          := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsString;
          vBoleto.BolValorDocumento       := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_VALOR.AsCurrency;

          vBoleto.BolValorAbatimento      := 0;
          vBoleto.BolDtAbatimento         := 0;
          vBoleto.BolValorMoraJuros       := 0;
          vBoleto.BolDtMoraJuros          := 0;
          vBoleto.BolValorDesconto        := 0;
          vBoleto.BolDtDesconto           := 0;
          vBoleto.BolPercentualMulta      := 0;
          vBoleto.BolDtProtesto           := 0;
          vBoleto.BolcProtestoTipo        := EmptyStr;
          vBoleto.BolcJurosTipo           := EmptyStr;

          // abatimento
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
              vBoleto.BolDtAbatimento  := (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
          end;

          // Desconto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorDesconto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger > 0) then
              vBoleto.BolDtDesconto := (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger);
          end;

          // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
            begin
              // Taxa juros mensal transformar em Valor Por dia
              vBoleto.BolCodigoMora := '1';
              vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
              vBoleto.BolPercentualJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
            end
            else
            begin
              vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
              vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
            end;

            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
              vBoleto.BolDtMoraJuros := (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
            else
              vBoleto.BolDtMoraJuros := 0;
          end;

          // Multa
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
              vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_VALOR.AsCurrency)
            else
              vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
          end;
          if not(vBoleto.BolDtMoraJuros > 0) then
            vBoleto.BolDtMoraJuros := (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsDateTime + 1);
          // Protesto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
          begin
            vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
            vBoleto.BolDtProtesto    := (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
          end;

          vBoleto.BolLocalPag             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString; //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';

          if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsInteger < 13) then
            vBoleto.BolMensagem := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MENSAGEM.AsString;

          if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsInteger = 13) then
          begin
            if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_PARCELA.AsInteger = 1) then
              vBoleto.BolMensagem := 'REFERENTE A 1a PARCELA DO DECIMO TERCEIRO';

            if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_PARCELA.AsInteger = 2) then
              vBoleto.BolMensagem := 'REFERENTE A 2a PARCELA DO DECIMO TERCEIRO';
          end;

          vBoleto.BolRecebimento          := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger;
          vBoleto.BolOrigem               := 'COBRANCA';
          vBoleto.BolIdOrigem             := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;

          vBoleto.BolSacadoNome           := vCliente.CliRSocialNome;
          vBoleto.BolSacadoCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
          vBoleto.BolSacadoEndereco       := vCliente.CliEndereco;
          vBoleto.BolSacadoNumero         := vCliente.CliNumero;
          vBoleto.BolSacadoCompl          := vCliente.CliComplemento;
          vBoleto.BolSacadoBairro         := vCliente.CliBairro;
          vBoleto.BolSacadoCidade         := vCliente.CliCidade.CidNome;
          vBoleto.BolSacadoUf             := vCliente.CliCidade.CidUF;
          vBoleto.BolSacadoCep            := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);
          // Incluir Boleto
          UClassBoleto.IncluirBoleto(vBoleto, DMBorderoCobranca.fdtrnsBorderoCobranca);
        finally
          FreeAndNil(vCliente);
          FreeAndNil(vBoleto);
        end;
      end;
      UClassBorderoCobranca.AtualizaStatusBorderoItem(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsInteger, DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsInteger, 'B');
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
    end;

    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.EnableControls;
    if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0) then
    begin
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GotoBookmark(Registro);
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.FreeBookmark(Registro);
    end;

    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Refresh;

  finally
    FreeAndNil(vHint);
    UClassBoleto.FecharQueryBoletoConf;
  end;

  if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
    DMBorderoCobranca.fdtrnsBorderoCobranca.CommitRetaining;

  if (pImprimirBoleto = True) then
  begin
    // Abrir Query Boletos
    try
      UClassBoleto.FiltrarQueryListaBoletos(EmptyStr,
                                            EmptyStr,
                                            EmptyStr,
                                            'COBRANCA',
                                            DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsString,
                                            EmptyStr,
                                            DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsString,
                                            0,
                                            0,
                                            0,
                                            0);
      // Imprimir boletos originados desse PDV
      UClassBoleto.ImprimirBoletos;
      UClassBoleto.MarcarBoletos('N');
    finally
      UClassBoleto.FecharQueryListaBoletos;
    end;
  end;
end;

procedure ImprimirBoletosCobranca();
var
  registro: TBookmark;
  vBoleto: TBoleto;
  vAberturaConf: TParametro;
begin
  registro := DMBoleto.fdqryLISTA_BOLETO.GetBookmark;
  DMBoleto.fdqryLISTA_BOLETO.EnableControls;
  DMBoleto.fdqryLISTA_BOLETO.First;
  // Percorrer Boleto e Adicionar os Selecionados
  while not(DMBoleto.fdqryLISTA_BOLETO.Eof) do
  begin
    vAberturaConf.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;
    UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
    UClassBoleto.ConfigurarComponenteACBrBoleto();
    vBoleto := TBoleto.Create;
    try
      if DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString <> 'C' then
      begin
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
        vBoleto.BolDtMulta            := DMBoleto.fdqryLISTA_BOLETOBOL_DT_MULTA.AsDateTime;
        vBoleto.BolDtDesconto         := DMBoleto.fdqryLISTA_BOLETOBOL_DT_DESCONTO.AsDateTime;
        vBoleto.BolDtAbatimento       := DMBoleto.fdqryLISTA_BOLETOBOL_DT_ABATIMENTO.AsDateTime;
        vBoleto.BolTipoProtesto       := DMBoleto.fdqryLISTA_BOLETOBOL_TIPO_PROTESTO.AsString;
        vBoleto.BolDtProtesto         := DMBoleto.fdqryLISTA_BOLETOBOL_DT_PROTESTO.AsDateTime;
        vBoleto.BolPercentualMulta    := DMBoleto.fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA.AsCurrency;
        vBoleto.BolMensagem           := DMBoleto.fdqryLISTA_BOLETOBOL_MENSAGEM.AsString;
        vBoleto.BolParcela            := DMBoleto.fdqryLISTA_BOLETOBOL_PARCELA.AsInteger;
        AdicionarBoleto(vBoleto);
      end;
    finally
      FreeAndNil(vBoleto);
      UClassBoleto.FecharQueryBoletoConf;
    end;
    DMBoleto.fdqryLISTA_BOLETO.Next;
  end;
  if (Registro <> nil) and (DMBoleto.fdqryLISTA_BOLETO.RecordCount > 0) then
  begin
    DMBoleto.fdqryLISTA_BOLETO.GotoBookmark(Registro);
    DMBoleto.fdqryLISTA_BOLETO.FreeBookmark(Registro);
  end;
end;

procedure AlterarSelecaoItens(pBordero: Integer; pSelecionar: string);
var
  QueryAlterarItens: TFDQuery;
  registro: TBookmark;
begin
  if not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.active) then
    exit;
  registro := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GetBookmark;
  try
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
    while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Eof) do
    begin
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Edit;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_GERAR.AsString := pSelecionar;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Post;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0) then
    begin
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GotoBookmark(Registro);
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.FreeBookmark(Registro);
    end;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.EnableControls;
  end;
end;

procedure AtualizaStatusBorderoItem(pBorderoCobranca, pSequencial: Integer; pStatus: string);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_bordero_cobranca_item                                                   ');
    Query.SQL.Add(' SET tb_bordero_cobranca_item.bci_status = :pStatus                                ');
    Query.SQL.Add(' where                                                                             ');
    Query.SQL.Add('     ((tb_bordero_cobranca_item.bci_empresa = :bci_empresa)                        ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_bordero_cobranca_item.bci_bordero_cobranca = :bci_bordero)                ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_bordero_cobranca_item.bci_sequencial = :bci_sequencial))                  ');
    Query.ParamByName('bci_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bci_bordero').AsInteger    := pBorderoCobranca;
    Query.ParamByName('bci_sequencial').AsInteger := pSequencial;
    Query.ParamByName('pStatus').AsString := pStatus;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
      DMBorderoCobranca.fdtrnsBorderoCobranca.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ConfigurarComponenteEmail(pPadrao: Integer);
begin
  try
    DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.Close;
    DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.ParamByName('bolc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.ParamByName('bolc_id').AsInteger := pPadrao;
    DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.Open;

    DMBoleto.ACBrMail.Host := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_HOST.AsString;
    DMBoleto.ACBrMail.Port := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_PORTA.AsString;
    DMBoleto.ACBrMail.Username := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL.AsString;
    DMBoleto.ACBrMail.Password := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_SENHA.AsString;
    DMBoleto.ACBrMail.From := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL.AsString;
//    DMBoleto.ACBrMail.SetSSL := False; // SSL - ConexÃ£o Segura
//    DMBoleto.ACBrMail.SetTLS := True; // Auto TLS
    DMBoleto.ACBrMail.SetSSL := (DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL_SSL.AsString = 'S'); // SSL - ConexÃ£o Segura
    DMBoleto.ACBrMail.SetTLS := (DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL_TSL.AsString = 'S'); // Auto TLS
    DMBoleto.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
    DMBoleto.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMBoleto.ACBrMail.FromName := 'Boleto emitido pela empresa ' + TGlobal.GetInstance.EmpFantasia;

    DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.Close;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure EnviarEmailBoleto();
var
  vStatusNF, vDocBol: string;
  vAberturaPedido: TParametro;
  vBoletoConf: integer;
  vTemBoleto, vTemEmail: Boolean;
  registro: TBookmark;
  vMensagem: TStringList;
  vBoleto: TBoleto;
  vAberturaConf: TParametro;
begin
  // Boletos
  vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
  if (vBoletoConf = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;

  //Configura o componente de e-mail
  UClassBorderoCobranca.ConfigurarComponenteEMail(vBoletoConf);

  try
    //Variavel para verificar se deu tudo certo
    vTemBoleto := True;
    vTemEmail := False;
//    registro := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GetBookmark;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.DisableControls;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
    while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Eof) do
    begin

      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_GERAR.AsString <> 'S') then
      begin
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
        Continue;
      end;

      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_EMAIL.AsString = EmptyStr) then
      begin
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
        Continue;
      end;

      //Imprimir Todas a boletas
      try
        vTemEmail := True;
        vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... ENVIANDO E-MAIL PARA ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_FANTASIA_APELIDO.AsString, 000);
        //Mensagem E-Mail
        vMensagem := TstringList.Create;
        vMensagem.Add('Segue em anexo Documento de Nº: ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsString);
        vMensagem.Add('No valor de : ' + FormatCurr('###,##0.00', DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_VALOR.AsCurrency));
        vMensagem.Add('Com vencimento no dia: ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsString);

        if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsInteger > 12) then
          vMensagem.Add('Duplicata referente a ' +
                        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_PARCELA.AsString +
                        'ª Parcela do Décimo Terceiro.');

        if (Trim(DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_MSG_EMAIL.AsString) <> EmptyStr) then
          vMensagem.Text := vMensagem.Text + sLineBreak + DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_MSG_EMAIL.AsString;

        // Abrir Query Boletos
        vDocBol := 'C' +
                   DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsString +
                   '-' +
                   DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsString;

        UClassBoleto.FiltrarQueryListaBoletos(vDocBol,
                                              EmptyStr,
                                              EmptyStr,
                                              'COBRANCA',
                                              EmptyStr,
                                              EmptyStr,
                                              IntToStr(vBoletoConf),
                                              0,
                                              0,
                                              0,
                                              0);

        //Limpa lista para não acumular varios boletos
        DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
        //Cria boleto
        UClassBorderoCobranca.ImprimirBoletosCobranca;
        //Enviar E-Mail
        DMBoleto.ACBrBoleto.EnviarEmail(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_EMAIL.AsString,
                                        'Boleto ' + TGlobal.GetInstance.EmpFantasia,
                                        vMensagem,
                                        True);
        //Muda status dos itens
        UClassBorderoCobranca.AtualizaStatusBorderoItem(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsInteger,
                                                        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsInteger,
                                                        'E');
        //Atualiza tabela
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Refresh;

      finally
        FreeAndNil(vHint);
        vMensagem.Free;
        UClassBoleto.FecharQueryBoletoConf;
        UClassBoleto.FecharQueryListaBoletos;
      end;

      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
    end;

    if (vTemEmail) then
      MessageDlg('E-Mail enviado com sucesso.', mtInformation, [mbOK], 0)
    else
      MessageDlg('Cliente não tem E-Mail cadastrado.', mtWarning, [mbOK], 0);
  finally

    // Volta ao normal
//    if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0) then
//    begin
//      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.GotoBookmark(Registro);
//      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.FreeBookmark(Registro);
//    end;
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.EnableControls;

    // Limpar Boletos
    DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
    UClassBoleto.FecharQueryBoletoConf;
  end;
end;

//Item
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Bordero
  DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Close;
  DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.ParamByName('bci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.ParamByName('bci_bordero_cobranca').AsInteger := pAbertura.pInteger01;
  DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.ParamByName('bci_sequencial').AsInteger := pAbertura.pInteger02;
  DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Open;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin

  DMBorderoCobranca.fdtrnsBorderoCobranca.StartTransaction;
  DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    UClassBorderoCobranca.AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA.AsInteger := pAbertura.pInteger01;
    DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsInteger := pAbertura.pInteger02;

    // 5 - Aplicar um commit não cíclico
    if (DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.State in [dsEdit, dsInsert]) then
      DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Post;

    if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
      DMBorderoCobranca.fdtrnsBorderoCobranca.CommitRetaining;

    UClassBorderoCobranca.AbrirQueryItem(pAbertura);

    // 6 - Colocar o dataset em modo de edição
    DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Edit;
  end;

  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('bci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('bci_bordero_cobranca').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('bci_sequencial').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vCobID, vDescCob: string; // Variavel para armazenar ID e Nome para Auditoria
  vCodRec: Integer;
begin
  if (Botao = 'CON') then
  begin
    vCodRec  := DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsInteger;
    vCobID   := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsString;
    vDescCob := Copy('Cobrança: ' + DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsString + ' - ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_FANTASIA_APELIDO.AsString, 1 , 100);
    if (Acao = 'A')then
    begin
      //Altera o status da cobrança para digitado
      DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_STATUS.AsString := 'A';
      //Limpa o código do recebimento na cobrança
      DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsString := EmptyStr;
      if (DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.State in [dsEdit, dsInsert]) then
        DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Post;
      //Cancelar recebimento
      UClassBorderoCobranca.CancelarRecebimento(vCodRec);
      if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
        DMBorderoCobranca.fdtrnsBorderoCobranca.CommitRetaining;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.State in [dsEdit, dsInsert]) then
      DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Cancel;
    if (DMBorderoCobranca.fdtrnsBorderoCobranca.Active) then
      DMBorderoCobranca.fdtrnsBorderoCobranca.Rollback;
  end;
  DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM.Close;
end;

procedure ExcluirRecebimentosGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    // Excluir Movimentações dos Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_recebimento.rec_id from tb_recebimento    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)     ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')         ');   // Alterado por diego 17/08/2016
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem) ');
    Query.SQL.Add(' order by tb_recebimento.rec_id                      ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_Origem').AsString := pOrigem;
    Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      UClassRecebimento.ExcluirRecebimentoItem(Query.FieldByName('rec_id').AsInteger, 0, pTransacao);
      Query.Next;
    end;

    // Excluir Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_recebimento    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')          ');  // Alterado por diego 17/08/2016
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)     ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem) ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_origem').AsString := pOrigem;
    Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarSeRecebimentoExiste(pIdOrigem: Integer): Integer;
var
  Query: TFDQuery;
  vObjRecebimento: TRecebimento;
begin
  Query := TFDQuery.Create(nil);
  vObjRecebimento := TRecebimento.Create;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                ');
    Query.SQL.Add('     count (*) as vQtde                                                ');
    Query.SQL.Add(' from tb_recebimento                                                   ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('     (tb_recebimento.rec_empresa = :rec_empresa)                       ');
    Query.SQL.Add('   and                                                                 ');
    Query.SQL.Add('     (tb_recebimento.rec_origem = ''COBRANCA'')                        ');
    Query.SQL.Add('   and                                                                 ');
    Query.SQL.Add('     (tb_recebimento.rec_id_origem = :rec_id_origem)                   ');
    Query.ParamByName('rec_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('vQtde').AsInteger
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

procedure EnviarEmailCobranca(pMensagem, pEmail: string);
var
  i, vBoletoConf: integer;
  vMensagem: TStringList;
begin
  // Boletos
  vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
  if (vBoletoConf = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;

  DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.Close;
  DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.ParamByName('bolc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.ParamByName('bolc_id').AsInteger := vBoletoConf;
  DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.Open;

  try
    try

      // Enviar Email
      DMBorderoCobranca.ACBrMail.Clear;
      DMBorderoCobranca.ACBrMail.Host := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_HOST.AsString;
      DMBorderoCobranca.ACBrMail.Port := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_PORTA.AsString;
      DMBorderoCobranca.ACBrMail.Username := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL.AsString;
      DMBorderoCobranca.ACBrMail.Password := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_SENHA.AsString;
      DMBorderoCobranca.ACBrMail.From := DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL.AsString;
      DMBorderoCobranca.ACBrMail.SetSSL := (DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL_SSL.AsString = 'S'); // SSL - ConexÃ£o Segura
      DMBorderoCobranca.ACBrMail.SetTLS := (DMBorderoCobranca.fdqryLISTA_BOLETO_CONFBOLC_EMAIL_TSL.AsString = 'S'); // Auto TLS
      DMBorderoCobranca.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
      DMBorderoCobranca.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)

      DMBorderoCobranca.ACBrMail.Subject := 'Boleto em aberto Parmasoft Ltda.';
      DMBorderoCobranca.ACBrMail.AltBody.Text := pMensagem;
      DMBorderoCobranca.ACBrMail.Body.Text := pMensagem;
      DMBorderoCobranca.ACBrMail.AddAddress(pEmail);

      DMBorderoCobranca.ACBrMail.Send(false);
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Enviar Email: ' + E.Message);
      end;
    end;
  finally
    DMBorderoCobranca.fdqryLISTA_BOLETO_CONF.Close;
  end;
end;

procedure AbrirQueryListaCarne(pCliente: integer);
begin
  DMBorderoCobranca.fdqryLISTA_CARNE.Close;
  DMBorderoCobranca.fdqryLISTA_CARNE.ParamByName('bci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_CARNE.ParamByName('bci_cliente').AsInteger := pCliente;
  DMBorderoCobranca.fdqryLISTA_CARNE.Open;
end;

procedure ExcluirCarne(pCarne: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_BORDERO_COBRANCA_ITEM                 ');
    Query.SQL.Add(' where (BCI_EMPRESA = :BCI_EMPRESA) and               ');
    Query.SQL.Add('       (BCI_BORDERO_COBRANCA = :BCI_BORDERO_COBRANCA) ');
    Query.ParamByName('BCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BCI_BORDERO_COBRANCA').AsInteger := pCarne;
    Query.ExecSQL;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_BOLETO                                ');
    Query.SQL.Add(' where (BOL_EMPRESA = :BOL_EMPRESA) and               ');
    Query.SQL.Add('       (BOL_ORIGEM = ''CARNE'') and                   ');
    Query.SQL.Add('       (BOL_ID_ORIGEM = :BOL_ID_ORIGEM)               ');
    Query.ParamByName('BOL_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BOL_ID_ORIGEM').AsInteger := pCarne;
    Query.ExecSQL;

    UClassRecebimento.ExcluirRecebimentosGerados('CARNE', pCarne, DMBorderoCobranca.fdtrnsBorderoCobranca);
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarFinanceiroCarneCliente();
var
  vValorTotalParcelado, vValorParcela, vValorComissao, vValorComissaoSup : Currency;
  vCarne, vParcela, vContador: Integer;
  vDataVencimento: TDateTime;
  vAbertura: TParametro;
  Query: TFDQuery;
  vInicioAno: Boolean;
begin
  if DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Active then
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Refresh;

  try
    if not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.RecordCount = 0) then
    begin
      if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString = 'E') then
        UClassRecebimento.ExcluirRecebimentosGerados('COBRANCA', DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger, DMBorderoCobranca.fdtrnsBorderoCobranca);

      vContador := 0;

      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.FetchAll;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.First;

      if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
        ConstruiSplash('Aguarde... Gerando carnê dos clientes.', 'V', True)
      else
        ConstruiSplash('Aguarde... Gerando boletos.', 'V', True);

      FrmSplash.pbProgresso.Position := 1;
      FrmSplash.pbProgresso.Properties.Min := 1;
      FrmSplash.pbProgresso.Properties.Max := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.RecordCount;

      while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Eof) do
      begin
        vContador := vContador + 1;

        FrmSplash.pbProgresso.Position := vContador + 1;
        FrmSplash.pbProgresso.Refresh;

        if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTEBCC_GERAR.AsString = 'S') then
        begin
          if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
          begin
            vCarne := TGlobal.GetInstance.proximoID('TB_NUMERO_CARNE');
            vAbertura.pInteger01 := vCarne;
          end
          else
          begin
            vCarne := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
            vAbertura.pInteger01 := vCarne;
          end;

          Query := TFDQuery.Create(nil);
          try
            Query.Connection := DMBase.fdconBase;
            Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
            Query.Close;
            Query.SQL.Clear;
            Query.SQL.Add(' update or insert into TB_BORDERO_COBRANCA_ITEM (BCI_EMPRESA,              ');
            Query.SQL.Add('                                                 BCI_BORDERO_COBRANCA,     ');
            Query.SQL.Add('                                                 BCI_SEQUENCIAL,           ');
            Query.SQL.Add('                                                 BCI_CLIENTE,              ');
            Query.SQL.Add('                                                 BCI_DT_EMISSAO,           ');
            Query.SQL.Add('                                                 BCI_FORMA_PGTO,           ');
            Query.SQL.Add('                                                 BCI_DATA_REFERENCIA,      ');
            Query.SQL.Add('                                                 BCI_COBRANCA_ORIGEM,      ');
            Query.SQL.Add('                                                 BCI_PARCELA)              ');
            Query.SQL.Add('                                         values (:BCI_EMPRESA,             ');
            Query.SQL.Add('                                                 :BCI_BORDERO_COBRANCA,    ');
            Query.SQL.Add('                                                 :BCI_SEQUENCIAL,          ');
            Query.SQL.Add('                                                 :BCI_CLIENTE,             ');
            Query.SQL.Add('                                                 :BCI_DT_EMISSAO,          ');
            Query.SQL.Add('                                                 :BCI_FORMA_PGTO,          ');
            Query.SQL.Add('                                                 :BCI_DATA_REFERENCIA,     ');
            Query.SQL.Add('                                                 :BCI_COBRANCA_ORIGEM,     ');
            Query.SQL.Add('                                                 :BCI_PARCELA)             ');
            Query.SQL.Add(' matching (BCI_EMPRESA, BCI_BORDERO_COBRANCA, BCI_SEQUENCIAL)              ');

            Query.ParamByName('BCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
            Query.ParamByName('BCI_BORDERO_COBRANCA').AsInteger := vCarne;
            Query.ParamByName('BCI_SEQUENCIAL').AsInteger := 1;
            Query.ParamByName('BCI_CLIENTE').AsInteger := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTEBCC_CLIENTE.AsInteger;
            Query.ParamByName('BCI_DT_EMISSAO').AsDate := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DT_EMISSAO.AsDateTime;
            Query.ParamByName('BCI_PARCELA').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_NR_PARCELAS.AsInteger;
            Query.ParamByName('BCI_FORMA_PGTO').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_FORMA_PGTO.AsInteger;
            Query.ParamByName('BCI_DATA_REFERENCIA').AsDate := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DATA_REF.AsDateTime;
            Query.ParamByName('BCI_COBRANCA_ORIGEM').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
            Query.ExecSQL;
          finally
            FreeAndNil(Query);
          end;

          if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
            UClassRecebimento.ExcluirRecebimentosGerados('CARNE', vCarne, DMBorderoCobranca.fdtrnsBorderoCobranca);

          vInicioAno := (MonthOf(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DATA_REF.AsDateTime) = 1);

          for vParcela := 1 to DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_NR_PARCELAS.AsInteger do
          begin
            // Adiciona um mês à data inicial

             if (vParcela = 1) then
               vDataVencimento := CalcularDataVencimento(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DATA_REF.AsDateTime, Trunc(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTEBCC_DIA_VCTO.AsInteger), vInicioAno)
             else
               vDataVencimento := CalcularDataVencimento(vDataVencimento, Trunc(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTEBCC_DIA_VCTO.AsInteger));

            objRecebimento := TRecebimento.Create;
            try
              objRecebimento.RecTipo          := 'DP';
              objRecebimento.RecStatus        := 'AB';
              objRecebimento.RecCliente       := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTEBCC_CLIENTE.AsInteger;
              objRecebimento.RecDtVencimento  := vDataVencimento;
              objRecebimento.RecDtLancamento  := getNow();
              objRecebimento.RecFormaPagto    := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_FORMA_PGTO.AsInteger;

              if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
                objRecebimento.RecDocumento     := 'C' + IntToStr(vCarne) + '-' + IntToStr(vParcela)
              else
                objRecebimento.RecDocumento     := 'C' + IntToStr(vCarne) + '-' + IntToStr(vContador);

              objRecebimento.RecValor         := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTEBCC_VALOR.AsCurrency;
              objRecebimento.RecAberto        := 'S';
              objRecebimento.RecUsuario       := TGlobal.GetInstance.UsuId;
              objRecebimento.RecIdOrigem      := vCarne;

              if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
              begin
                objRecebimento.RecDtEmissao     := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DATA_REF.AsDateTime;
                objRecebimento.RecOrigem        := 'CARNE';
                objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELO CARNÊ: ' + IntToStr(vCarne);
              end
              else
              begin
                objRecebimento.RecDtEmissao     := getNow();
                objRecebimento.RecOrigem        := 'COBRANCA';
                objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA COBRANÇA: ' + IntToStr(vCarne);
              end;

              objRecebimento.RecSistema       := 'S';
              objRecebimento.RecPagoCartao    := 'N';
              objRecebimento.RecParcela       := vParcela;
              objRecebimento.RecQtdeParcela   := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_NR_PARCELAS.AsInteger;
              objRecebimento.RecBorderoCobranca := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;

              UClassRecebimento.IncluirRecebimento(objRecebimento, DMBorderoCobranca.fdtrnsBorderoCobranca, 'I');
            finally
              FreeAndNil(objRecebimento);
            end;
          end;

          DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Edit;
            DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTEBCC_STATUS.AsString := 'S';
          DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Post;
        end;

        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Next;
      end;

      DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString := 'G';
    end;
  finally
    DestruirSplash;
  end;
end;

function CalcularDataVencimento(DataInicial: TDateTime; DiaVencimento: Word; pInicioAno: Boolean = False): TDateTime;
var
  Ano, Mes, Dia: Word;
  DataFinal: TDateTime;
begin
  // Obtém o ano e mês da data inicial
  DecodeDate(DataInicial, Ano, Mes, Dia);
  // Adiciona um mês à data inicial
  if not(pInicioAno) then
    DataFinal := IncMonth(DataInicial, 1)
  else
    DataFinal := DataInicial;
  // Ajusta o mês para garantir que a data final esteja no mês correto
  DecodeDate(DataFinal, Ano, Mes, Dia);
  // Ajusta o dia da data final para o dia de vencimento
  // Se o dia do vencimento é maior do que o último dia do mês, ajusta para o último dia do mês
  if DiaVencimento > DaysInMonth(DataFinal) then
    DiaVencimento := DaysInMonth(DataFinal);
  DataFinal := EncodeDate(Ano, Mes, DiaVencimento);
  Result := DataFinal;
end;

procedure GerarBoletosCarne(Acao: string);
var
  registro: TBookmark;
  vBoleto:  TBoleto;
  vCliente: TCliente;
  vAberturaConf: TParametro;
  vTM, vBoletoConf, vContador: Integer;
  vStatusNF: string;
  vAberturaPedido: TParametro;
  vTemBoleto: Boolean;
begin
  // Boletos
  vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();

  if (vBoletoConf = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;

  // Incluir Boletos SISTEMA = SIM
  vTM := 0;
  vAberturaConf.pInteger01 := vBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  ConstruiSplash('Aguarde... Filtrando os dados.', 'V', False);

  try

    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.Close;
    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.ParamByName('rec_bordero_cobranca').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.ParamByName('rec_origem').AsString := IfThen(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString = 'E', 'COBRANCA', 'CARNE');
    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.Open();

    registro := DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.GetBookmark;
    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.DisableControls;
    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.FetchAll;
    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.First;

    if not(DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      Exit;

    if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
      ConstruiSplash('Aguarde... Preparando os carnês para impressão.', 'V', True)
    else
      ConstruiSplash('Aguarde... Preparando os boletos para impressão.', 'V', True);

    FrmSplash.pbProgresso.Position := 1;
    FrmSplash.pbProgresso.Properties.Min := 1;
    FrmSplash.pbProgresso.Properties.Max := DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.RecordCount;

    vContador := 0;

    UClassBoleto.ExcluirBoletos(IfThen(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString = 'E', 'COBRANCA', 'CARNE'),
                                0,
                                DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger,
                                DMBorderoCobranca.fdtrnsBorderoCobranca);

    while not(DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      vContador := vContador + 1;

      FrmSplash.pbProgresso.Position := vContador + 1;
      FrmSplash.pbProgresso.Refresh;


      vBoleto := TBoleto.Create;
      vCliente := UClassCliente.RetornarDadosCliente(DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_CLIENTE.AsInteger);
      try
        vBoleto.BolId                   := TGlobal.GetInstance.proximoID('TB_BOLETO');
        vBoleto.BolBoletoConf           := vBoletoConf;
        vBoleto.BolSelecionado          := 'S';
        vBoleto.BolStatus               := 'A';
        vBoleto.BolCarteira             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
        vBoleto.BolEspecieDoc           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
        vBoleto.BolDocumento            := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString;
        vBoleto.BolParcela              := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_PARCELA.AsInteger;
        vBoleto.BolDtDocumento          := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
        vBoleto.BolDtVencimento         := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
        vBoleto.BolDtLancamento         := getNow;
        vBoleto.BolValorDocumento       := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsCurrency;

        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PAG_FACIL.AsString = 'S') then
        begin
          vTM := Length(DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString);

          if (DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString <> 'BL') then
          begin
            vBoleto.BolNossoNumero := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString +
                                      TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(TGlobal.GetInstance.proximoID('TB_PAG_FACIL')), '0', (10 - vTM));

            vBoleto.BolAvalistaNome           := TGlobal.GetInstance.EmpRazao_social;
            vBoleto.BolAvalistaCnpjCpf        := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj);
            vBoleto.BolAvalistaEndereco       := TGlobal.GetInstance.EmpEndereco;
            vBoleto.BolAvalistaNumero         := TGlobal.GetInstance.EmpNumero;
            vBoleto.BolAvalistaCompl          := TGlobal.GetInstance.EmpComplemento;
            vBoleto.BolAvalistaBairro         := TGlobal.GetInstance.EmpBairro;
            vBoleto.BolAvalistaCidade         := TGlobal.GetInstance.CidNome;
            vBoleto.BolAvalistaUf             := TGlobal.GetInstance.EstSigla;
            vBoleto.BolAvalistaFone           := TGlobal.GetInstance.EmpTelefone;
            vBoleto.BolAvalistaCep            := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCep);
          end
          else
            vBoleto.BolNossoNumero := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_ID.AsString;
        end
        else
        begin
          //Na GramDecor como o id está maior que 1.000.000 tive que fazer essa rotina para funcionar
          //pois, o boleto do santander estava dando problema
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsInteger > 0) then
            vBoleto.BolNossoNumero := IntToStr(DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger - DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsInteger)
          else
            vBoleto.BolNossoNumero := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_ID.AsString;
        end;

        vBoleto.BolValorAbatimento      := 0;
        vBoleto.BolDtAbatimento         := 0;
        vBoleto.BolValorMoraJuros       := 0;
        vBoleto.BolDtMoraJuros          := 0;
        vBoleto.BolValorDesconto        := 0;
        vBoleto.BolDtDesconto           := 0;
        vBoleto.BolPercentualMulta      := 0;
        vBoleto.BolDtProtesto           := 0;
        vBoleto.BolcProtestoTipo        := EmptyStr;
        vBoleto.BolcJurosTipo           := EmptyStr;

        // abatimento
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
        begin
          vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
            vBoleto.BolDtAbatimento  := (DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
        end;

        // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
        begin
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
          begin
            // Taxa juros mensal transformar em Valor Por dia
            vBoleto.BolCodigoMora := '1';
            vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
            vBoleto.BolPercentualJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
          end
          else
          begin
            vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
            vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
          end;

          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
            vBoleto.BolDtMoraJuros := (DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
          else
            vBoleto.BolDtMoraJuros := 0;
        end;

        // Multa
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
        begin
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
            vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMBorderoCobranca.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsCurrency)
          else
            vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
        end;
        if not(vBoleto.BolDtMoraJuros > 0) then
          vBoleto.BolDtMoraJuros := (DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + 1);
        // Protesto
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
        begin
          vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
          vBoleto.BolDtProtesto    := (DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
        end;

        vBoleto.BolLocalPag             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString; //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';

        if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
        begin
          vBoleto.BolMensagem := 'CARNE DE MENSALIDADE (' +
                                 TGlobal.GetInstance.EmpFantasia +
                                 ') PARCELA ' +
                                 DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_PARCELA.AsString +
                                 ' DE ' +
                                 DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_QTDE_PARCELA.AsString;
        end;

        vBoleto.BolRecebimento          := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
        vBoleto.BolOrigem               := IfThen(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString = 'E', 'COBRANCA', 'CARNE');
        vBoleto.BolIdOrigem             := DMBorderoCobranca.fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM.AsInteger;;

        vBoleto.BolSacadoNome           := vCliente.CliRSocialNome;
        vBoleto.BolSacadoCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
        vBoleto.BolSacadoEndereco       := vCliente.CliEndereco;
        vBoleto.BolSacadoNumero         := vCliente.CliNumero;
        vBoleto.BolSacadoCompl          := vCliente.CliComplemento;
        vBoleto.BolSacadoBairro         := vCliente.CliBairro;
        vBoleto.BolSacadoCidade         := vCliente.CliCidade.CidNome;
        vBoleto.BolSacadoUf             := vCliente.CliCidade.CidUF;
        vBoleto.BolSacadoCep            := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);
        vBoleto.BolBorderocobranca      := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
        // Incluir Boleto
        UClassBoleto.IncluirBoleto(vBoleto, DMBorderoCobranca.fdtrnsBorderoCobranca);
      finally
        FreeAndNil(vCliente);
        FreeAndNil(vBoleto);
      end;

      DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.Next;
    end;

    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.EnableControls;
    if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;

    DMBorderoCobranca.fdqryLISTA_RECEBIMENTO.Refresh;

  finally
    DestruirSplash;
    UClassBoleto.FecharQueryBoletoConf;
  end;

  // Abrir Query Boletos
  try
    UClassBorderoCobranca.FiltrarQueryListaBoletos(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger, 0);

    if (DMBorderoCobranca.fdqryLISTA_BOLETO.RecordCount > 0) then
    begin
      UClassBorderoCobranca.ImprimirBoletosCarne('C');
      if ((Acao = 'A') or (Acao = 'I')) then
        DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString := 'F';
    end;
  finally
    DMBorderoCobranca.fdqryLISTA_BOLETO.Close;
  end;
end;

procedure FiltrarQueryListaBoletos(pCobranca, pCidade: Integer);
begin
  DMBorderoCobranca.fdqryLISTA_BOLETO.Close;
  DMBorderoCobranca.fdqryLISTA_BOLETO.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryLISTA_BOLETO.ParamByName('bol_bordero_cobranca').AsInteger  := pCobranca;
  DMBorderoCobranca.fdqryLISTA_BOLETO.ParamByName('cli_cidade').AsInteger  := pCidade;
  DMBorderoCobranca.fdqryLISTA_BOLETO.Open;
end;

procedure ImprimirBoletosCarne(pTipoBoleto: string = '');
var
  registro: TBookmark;
  vBoleto: TBoleto;
  vAberturaConf: TParametro;
  vContador: Integer;
  vCaminhoPDF: String;
begin
  ConstruiSplash('Aguarde... Gerando os carnês dos clientes.', 'V', True);
  FrmSplash.pbProgresso.Position := 1;
  FrmSplash.pbProgresso.Properties.Min := 1;
  FrmSplash.pbProgresso.Properties.Max := DMBorderoCobranca.fdqryLISTA_BOLETO.RecordCount;

  try
    registro := DMBorderoCobranca.fdqryLISTA_BOLETO.GetBookmark;
    DMBorderoCobranca.fdqryLISTA_BOLETO.EnableControls;
    DMBorderoCobranca.fdqryLISTA_BOLETO.First;
    // Percorrer Boleto e Adicionar os Selecionados
    while not(DMBorderoCobranca.fdqryLISTA_BOLETO.Eof) do
    begin
      vContador := vContador + 1;

      FrmSplash.pbProgresso.Position := vContador + 1;
      FrmSplash.pbProgresso.Refresh;

      if (DMBorderoCobranca.fdqryLISTA_BOLETOBOL_STATUS.AsString = 'C') then
      begin
        DMBorderoCobranca.fdqryLISTA_BOLETO.Next;
        continue;
      end;

      vAberturaConf.pInteger01 := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;

      UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);

      UClassBoleto.ConfigurarComponenteACBrBoleto();

      if not(pTipoBoleto = '') then
      begin
        if (pTipoBoleto = 'C') then
          DMBoleto.ACBrBoletoFCFR.FastReportFile := ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETOCARNE.FR3'
        else
        if (pTipoBoleto = 'A') then
          DMBoleto.ACBrBoletoFCFR.FastReportFile := ExtractFilePath(Application.ExeName) + 'BOLETOS\REPORT\BOLETO.FR3';
      end;

      vBoleto := TBoleto.Create;
      try
        vBoleto.BolDtVencimento       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DT_VENCIMENTO.AsDateTime;
        vBoleto.BolDtDocumento        := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DT_DOCUMENTO.AsDateTime;
        vBoleto.BolDocumento          := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;
        vBoleto.BolEspecieDoc         := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_ESPECIE_DOC.AsString;
        vBoleto.BolCarteira           := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_CARTEIRA.AsString;
        vBoleto.BolNossoNumero        := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_NOSSO_NUMERO.AsString;
        vBoleto.BolValorDocumento     := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency;
        vBoleto.BolSacadoNome         := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_NOME.AsString;
        vBoleto.BolSacadoCnpjCpf      := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_CNPJ_CPF.AsString;
        vBoleto.BolSacadoEndereco     := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_ENDERECO.AsString;
        vBoleto.BolSacadoNumero       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_NUMERO.AsString;
        vBoleto.BolSacadoBairro       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_BAIRRO.AsString;
        vBoleto.BolSacadoCidade       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_CIDADE.AsString;
        vBoleto.BolSacadoUf           := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_UF.AsString;
        vBoleto.BolSacadoCep          := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_SACADO_CEP.AsString;
        vBoleto.BolLocalPag           := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_LOCAL_PAG.AsString;
        vBoleto.BolCodigoMora         := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_CODIGO_MORA.AsString;
        vBoleto.BolValorMoraJuros     := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_VALOR_MORA_JUROS.AsCurrency;
        vBoleto.BolValorDesconto      := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_VALOR_DESCONTO.AsCurrency;
        vBoleto.BolValorAbatimento    := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_VALOR_ABATIMENTO.AsCurrency;
        vBoleto.BolDtMoraJuros        := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DT_MORA_JUROS.AsDateTime;
        vBoleto.BolDtMulta            := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DT_MULTA.AsDateTime;
        vBoleto.BolDtDesconto         := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DT_DESCONTO.AsDateTime;
        vBoleto.BolDtAbatimento       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DT_ABATIMENTO.AsDateTime;
        vBoleto.BolTipoProtesto       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_TIPO_PROTESTO.AsString;
        vBoleto.BolDtProtesto         := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_DT_PROTESTO.AsDateTime;
        vBoleto.BolPercentualMulta    := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA.AsCurrency;
        vBoleto.BolMensagem           := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_MENSAGEM.AsString;
        vBoleto.BolParcela            := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_PARCELA.AsInteger;

        vBoleto.BolAvalistaNome         := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_NOME.AsString;
        vBoleto.BolAvalistaCnpjCpf      := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_CNPJ_CPF.AsString;
        vBoleto.BolAvalistaEndereco     := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_ENDERECO.AsString;
        vBoleto.BolAvalistaNumero       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_NUMERO.AsString;
        vBoleto.BolAvalistaBairro       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_BAIRRO.AsString;
        vBoleto.BolAvalistaCidade       := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_CIDADE.AsString;
        vBoleto.BolAvalistaUf           := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_UF.AsString;
        vBoleto.BolAvalistaCep          := DMBorderoCobranca.fdqryLISTA_BOLETOBOL_AVALISTA_CEP.AsString;

        UClassBoleto.AdicionarBoleto(vBoleto);
      finally
        FreeAndNil(vBoleto);
        UClassBoleto.FecharQueryBoletoConf;
      end;
      DMBorderoCobranca.fdqryLISTA_BOLETO.Next;
    end;
  finally
    DestruirSplash;
  end;
  // Imprimir Boletos Selecionados
  //DMBoleto.ACBrBoleto.GerarPDF('C:\Temp\Boleto.pdf');

  ConstruiSplash('Aguarde... Criando arquivo PDF dos carnês.', 'V', False);

  try
    vCaminhoPDF := ExtractFilePath(Application.ExeName) + '\Boleto_' + FormatDateTime('yyyymmdd_hhnnss', Now) + '.pdf';
    DMBoleto.ACBrBoletoFCFR.NomeArquivo := vCaminhoPDF;
    DMBoleto.ACBrBoletoFCFR.GerarPDF;
  finally
    DestruirSplash;
    MessageDlg('Caminho do PDF ' + vCaminhoPDF, mtInformation, [mbOK], 0);
  end;

  // Limpar Boletos
  DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
  if (Registro <> nil) and (DMBorderoCobranca.fdqryLISTA_BOLETO.RecordCount > 0) then
  begin
    DMBorderoCobranca.fdqryLISTA_BOLETO.GotoBookmark(Registro);
    DMBorderoCobranca.fdqryLISTA_BOLETO.FreeBookmark(Registro);
  end;
end;

procedure AlterarSelecaoClientes(pBordero: Integer; pSelecionar: string);
var
  Query: TFDQuery;
  vDtVcto, vDia: string;
  i, vParcelas, vMeses: Integer;
  vParcelaPorporcional, vVlrParcela: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoCobranca.fdtrnsBorderoCobranca;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update TB_BORDERO_COBRANCA_CLIENTE                   ');
    Query.SQL.Add(' set                                                  ');
    Query.SQL.Add('     BCC_GERAR = :BCC_GERAR                            ');
    Query.SQL.Add(' where (BCC_EMPRESA = :BCC_EMPRESA) and                ');
    Query.SQL.Add('       (BCC_BORDERO_COBRANCA = :BCC_BORDERO_COBRANCA)  ');
    Query.ParamByName('BCC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BCC_BORDERO_COBRANCA').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
    Query.ParamByName('BCC_GERAR').AsString             := pSelecionar;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


end.
