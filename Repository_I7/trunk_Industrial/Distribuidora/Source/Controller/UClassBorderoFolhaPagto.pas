unit UClassBorderoFolhaPagto;

interface

uses UClassGlobal, System.SysUtils, DB, FireDAC.Comp.Client, UDMBase,
     Forms, Vcl.Controls, System.StrUtils, Vcl.Dialogs, System.Classes, system.DateUtils;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQueryBorderoFolhaPagto(pStatus, pColaborador, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure AlterarStatusBordero();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure CalcularValorBordero(pAcao: string);

  procedure AbrirQueryListaFolhaPag(pAbertura: TParametro);
  procedure FecharQueryListaFolhaPag();
  procedure AbrirQuerySelColaborador(pBordero: Integer);
  procedure FecharQuerySelColaborador;
  procedure AlterarSelecaoColaboradores(pSelecionar: string);

  procedure GerarFolhasPagamento();
  procedure ExcluirFolhaPagto(pBordero: integer);


  procedure AtualizarStatusFolhaPagto(pBordero: integer; pStatus: string; pTransacao: TFDTransaction; pData: TDate = 0);
  function RetornarConfPadrao(): Integer;

  procedure AbrirQueryConf(pConf: Integer);
  procedure AlterarUltimoLoteConf(pNovoLote: integer);

  // Gerar Arquivo para exportação para os bancos padrão FEBRABAN
//  3.1.2 - Pagamento Através de Crédito em Conta, Cheque, OP, DOC, TED ou Pagamento com Autenticação
  procedure TXTCriarArquivo();
  procedure TXTEscreverLinhaArquivo(pLinha: string);
  procedure TXTFecharArquivo();
  function DeleteChar(const Ch: Char; const S: string): string;
  procedure GerarHeaderArquivoBB();
  procedure GerarHeaderLote();
  function MontarLinhaA(): string;
  function MontarLinhaB(): string;
  procedure GerarDetalhes();
  procedure GerarTrailerLote();
  procedure GerarTrailerArquivoBB();
  procedure GerarArquivo();

 var
   ArqTxt: TextFile;
   vNomeArquivo: string;
   NrRegistro, SeqRegistro: integer;
   ValorTotalLote, QtdeTotalMoeda: Currency;

implementation

uses UDMBorderoFolhaPagto, UClassFolhaPagamento, UDMFolhaPagamento;

procedure AbrirQueryLista;
begin
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Close;
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.ParamByName('bfp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Close;
  if (DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Active) then
    DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Commit;
end;

procedure FiltrarQueryBorderoFolhaPagto(pStatus, pColaborador, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO);
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Clear;
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Add(SqlPadrao);
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Add(' where (tb_bordero_folha_pgto.bfp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Add(' and (tb_bordero_folha_pgto.bfp_status = ''' + pStatus + ''')' );

  if (pColaborador <> EmptyStr) then
    DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Add(' and (tb_bordero_folha_pgto.bfp_colaborador = ' + pColaborador + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
  begin
    if (pTipoData = 'E') then
      DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Add(' and (tb_bordero_folha_pgto.bfp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
    else
    if (pTipoData = 'P') then
      DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Add(' and (tb_bordero_folha_pgto.bfp_dt_pagamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  end;

  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Add(' order by tb_bordero_folha_pgto.bfp_id desc');
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoFolhaPagto.AbrirQueryListaFolhaPag(pAbertura);

  // Abrir Query para manutenção do Recebimento
  DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Close;
  DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.ParamByName('bfp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.ParamByName('bfp_id').AsInteger := pAbertura.pInteger01;
  DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Open;
end;

procedure AlterarStatusBordero();
begin
  if (DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO.AsDateTime > 0) then
    UClassBorderoFolhaPagto.AtualizarStatusFolhaPagto(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger,
                                                    'B', TFDTransaction(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Transaction), DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO.AsDateTime)
  else
    UClassBorderoFolhaPagto.AtualizarStatusFolhaPagto(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger, 'A', TFDTransaction(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Transaction));

  DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_STATUS.AsString := TGlobal.GetInstance.iif(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO.AsDateTime > 0, 'B', 'A');
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Refresh;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsString;
    vAudDescricao := 'MÊS REFERENTE: ' + DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_MES.AsString + '/' + DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ANO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
//      UClassBorderoCobranca.CalcularBordero(Acao);
      // Atualizar status das ocorrências
      if (Acao <> 'V') then
        UClassBorderoFolhaPagto.AlterarStatusBordero();
      UClassBorderoFolhaPagto.CalcularValorBordero(Acao);

      // Gravar Nota Fiscal
      if (DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.State in [dsEdit, dsInsert]) then
        DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Post;
    end
    else
    if (Acao = 'C') then
    begin
      UClassBorderoFolhaPagto.AtualizarStatusFolhaPagto(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger, 'C', TFDTransaction(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Transaction));
      DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_STATUS.AsString := 'C';
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
      UClassBorderoFolhaPagto.ExcluirFolhaPagto(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger);
      DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Delete;
    end;
    // Comitar e fechar Transação
    if (DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Active) then
      DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
//    if (Acao = 'I') then
//    begin
//      if (not(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Active)) then
//        Exit;
////      UClassBorderoCobranca.ExcluirBorderoCobrancaItem(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBDC_ID.AsInteger);
//      DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Delete;
//      if (DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Active) then
//        DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Commit;
//    end
//    else
//    begin
      if (DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.State in [dsEdit]) then
        DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Cancel;
      if (DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Active) then
        DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.Rollback;
//    end;
  end;
  // Fechar Query Manutenção Bordero
  DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Close;
  UClassBorderoFolhaPagto.FecharQueryListaFolhaPag;
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto.StartTransaction;
  DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassBorderoFolhaPagto.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_FOLHA_PGTO');
    pAbertura.pInteger01 := DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_LANCAMENTO.AsDateTime   := getNow;
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_EMISSAO.AsDateTime      := getNow;
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_STATUS.AsString            := 'A';
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_VALOR.AsCurrency           := 0;
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_USUARIO.AsInteger          := TGlobal.GetInstance.UsuId;
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ANO.AsInteger              := YearOf(getDate - 28);
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_MES.AsInteger              := MonthOf(getDate - 28);

    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO.AsInteger := UClassBorderoFolhaPagto.RetornarConfPadrao();


    // 5 - Aplicar um commit não cíclico
    if (DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.State in [dsEdit, dsInsert]) then
      DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Post;

    UClassBorderoFolhaPagto.AbrirQuery(pAbertura);

    // 6 - Colocar o dataset em modo de edição
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Edit;
  end;

  if (Acao = 'A') or (Acao = 'F')then
  begin
    // 1 - Abrir o dataset
    UClassBorderoFolhaPagto.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassBorderoFolhaPagto.AbrirQuery(pAbertura);
  end;
end;

procedure CalcularValorBordero(pAcao: string);
begin
  if ((pAcao = 'I') or (pAcao = 'A')) then
  begin
    // Calcular Valor total do pedido.
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO.OnCalcFields(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO);
    // Total
    DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_VALOR.AsCurrency := DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOFC_VALOR.AsCurrency;
  end;
end;

procedure AbrirQueryListaFolhaPag(pAbertura: TParametro);
begin
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Close;
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.ParamByName('flp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.ParamByName('flp_bordero').AsInteger := pAbertura.pInteger01;
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Open();
end;

procedure FecharQueryListaFolhaPag;
begin
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Close;
end;

procedure AbrirQuerySelColaborador(pBordero: Integer);
begin
  DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Close;
  DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.ParamByName('flp_bordero').AsInteger := pBordero;
  DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Open();
end;

procedure FecharQuerySelColaborador;
begin
  DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Close;
end;

procedure AlterarSelecaoColaboradores(pSelecionar: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Active) then
    Exit;
  registro := DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.GetBookmark;
  DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.DisableControls;
  try
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.First;
    while not(DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Eof) do
    begin
      if (DMBorderoFolhaPagto.fdqryLISTA_COLABORADORCOL_SELECIONADO.AsString <> pSelecionar) then
      begin
        DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Edit;
        DMBorderoFolhaPagto.fdqryLISTA_COLABORADORCOL_SELECIONADO.AsString := pSelecionar;
      end;
      DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Next;
    end;
  finally
    if (registro <> nil) and (DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.RecordCount > 0) then
    begin
      DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.GotoBookmark(registro);
      DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.FreeBookmark(registro);
    end;
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.EnableControls;
  end;
end;

procedure GerarFolhasPagamento();
var
  vAberturaFolhaPagamento: TParametro;
  vFiltro: string;
begin
//  UClassBorderoFolhaPagto.ExcluirFolhaPagto(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger);
  DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.DisableControls;
  try
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.FetchAll;
    vFiltro := DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Filter;
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Filtered := False;
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Filter := 'col_selecionado = ''S''';
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Filtered := True;
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.First;
    while not(DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Eof) do
    begin
      vAberturaFolhaPagamento.pInteger01 := 0;
      vAberturaFolhaPagamento.pInteger02 := 0;
      vAberturaFolhaPagamento.pTransacao := DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto;
      UClassFolhaPagamento.IniciarCadastro('I', vAberturaFolhaPagamento);
      try
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_BORDERO.AsInteger := DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger;
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_MES.AsInteger := DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_MES.AsInteger;
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ANO.AsInteger := DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ANO.AsInteger;
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger  := DMBorderoFolhaPagto.fdqryLISTA_COLABORADORCOL_ID.AsInteger;
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_SALARIO_BASE.AsCurrency := DMBorderoFolhaPagto.fdqryLISTA_COLABORADORCOL_SALARIO_VALOR.AsCurrency;

        // Carregar Ocorrencias
        UClassFolhaPagamento.CarregarOcorrencias;
      finally
        UClassFolhaPagamento.FinalizarCadastro('CON', 'I');
      end;
      DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Next;
    end;
  finally
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Filtered := False;
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Filter   := vFiltro;
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.Filtered := True;
    DMBorderoFolhaPagto.fdqryLISTA_COLABORADOR.EnableControls;
  end;
end;

procedure ExcluirFolhaPagto(pBordero: integer);
var
   vAberturaFolhaPag: TParametro;
begin
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.DisableControls;
  try
    DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.FetchAll;
    DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.First;
    while not(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Eof) do
    begin
      vAberturaFolhaPag.pInteger01 := DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_ID.AsInteger;
      vAberturaFolhaPag.pTransacao := DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto;
      try
        UClassFolhaPagamento.IniciarCadastro('E', vAberturaFolhaPag);
      finally
        UClassFolhaPagamento.FinalizarCadastro('CON', 'E');
      end;
      DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Next;
    end;
  finally
    DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.EnableControls;
  end;
end;


procedure AtualizarStatusFolhaPagto(pBordero: integer; pStatus: string; pTransacao: TFDTransaction; pData: TDate = 0);
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := pTransacao;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_FOLHA_PAGAMENTO set                       ');
    if (pData > 0) then
      Query.SQL.Add('  flp_dt_pagamento = :flp_dt_pagamento,            ');
    Query.SQL.Add('  flp_status = :flp_status                           ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('    (tb_folha_pagamento.flp_empresa = :flpc_empresa) ');
    Query.SQL.Add('  and                                                ');
    Query.SQL.Add('    (tb_folha_pagamento.flp_bordero = :flp_bordero)  ');

    Query.ParamByName('flpc_empresa').AsInteger     := tglobal.GetInstance.EmpId;
    Query.ParamByName('flp_bordero').AsInteger      := pBordero;
    Query.ParamByName('flp_status').AsString        := pStatus;
    if (pData > 0) then
      Query.ParamByName('flp_dt_pagamento').AsDate := pData;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarConfPadrao(): Integer;
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1               ');
    Query.SQL.Add('  tb_folha_pag_conf.flc_id    ');
    Query.SQL.Add(' from tb_folha_pag_conf       ');
    Query.SQL.Add(' where                        ');
    Query.SQL.Add('   (                          ');
    Query.SQL.Add('      (tb_folha_pag_conf.flc_empresa = :flc_empresa) ');
    Query.SQL.Add('   and                                               ');
    Query.SQL.Add('      (tb_folha_pag_conf.flc_padrao = ''S'')         ');
    Query.SQL.Add('   )                                                 ');

    Query.ParamByName('flc_empresa').AsInteger     := tglobal.GetInstance.EmpId;
    Query.Open;
    if Query.RecordCount > 0 then
      Result := query.FieldByName('flc_id').AsInteger
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryConf(pConf: Integer);
begin
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.Close;
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.ParamByName('flc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.ParamByName('flc_id').AsInteger := pConf;
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.Open;
end;

procedure AlterarUltimoLoteConf(pNovoLote: integer);
begin
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.Edit;
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_LOTE.AsInteger := pNovoLote;
  DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.Post;
end;

 // Gerar Arquivo para exportação para os bancos padrão FEBRABAN
//  3.1.2 - Pagamento Através de Crédito em Conta, Cheque, OP, DOC, TED ou Pagamento com Autenticação
procedure TXTCriarArquivo();
begin
  AssignFile(ArqTxt, vNomeArquivo);
  Rewrite(ArqTxt);
  Append(ArqTxt); //Cria o arquivo
end;

procedure TXTEscreverLinhaArquivo(pLinha: string);
begin
  Writeln(ArqTxt, pLinha);
end;

procedure TXTFecharArquivo();
begin
  Closefile(ArqTxt); //fecha o handle de arquivo
end;

function DeleteChar(const Ch: Char; const S: string): string;
var
  Posicao: integer;
begin
  Result := S;
  Posicao := Pos(Ch, Result);
  while Posicao > 0 do
  begin
    Delete(Result, Posicao, 1);
    Posicao := Pos(Ch, Result);
  end;
end;

procedure GerarHeaderArquivoBB();
var
  vLinha: String;
begin
  vLinha := TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString, '0', 3) +               // Codigo Banco
            '0000'  +                                                                                                                         // Lote de Serviço
            '0' +                                                                                                                             // Registro
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 9) +                                                                          // Uso Exclusivo FEBRABAN / CNAB
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_EMP_TIPO_INSC.AsString +                                                            // Tipo Inscrição da Empresa
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_EMP_NUMERO_INC.AsString, '0', 14) +     // Numero Inscrição da Empresa
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 20) +            // Convênio com Banco
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA.AsString, '0', 5) +             // Agencia
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA_DIG.AsString +                                                              // DV
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CONTA.AsString, '0', 12) +              // Conta
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_DIG.AsString +                                                                // DV
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_AG_CONTA_DIG.AsString, ' ', 1)+                                                             // Dígito Verificador da Ag/Conta
            TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_EMP_NOME.AsString, ' ', 30) +            // Nome Empresa
            TGlobal.GetInstance.PreencherEspacoDireita('BANCO DO BRASIL S.A.', ' ', 30) +                                                     // Nome do Banco: BANCO DO BRASIL S.A.
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 10) +                                                                         // Uso Exclusivo FEBRABAN / CNAB
            '1' +                                                                                                                             // '1' = Remessa (Cliente Banco) '2' = Retorno (Banco Cliente)
            FormatDateTime('DDMMYYYY', getDate) +                                                                                             // Data de Geração do Arquivo
            FormatDateTime('HHMMSS', getNow) +                                                                                                // Hora de Geração do Arquivo
            FormatCurr('000000', DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_LOTE.AsInteger) +                                                                                                    // Lote
            TGlobal.GetInstance.PreencherEspacoEsquerda('083', '0', 3) +                                                                          // Nº da Versão do Layout do Arquivo
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 5) +                                                                          // Densidade de Gravação do Arquivo
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 20) +                                                                         // Uso reservado do banco
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 20) +                                                                         // Uso reservado da empresa
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 29) ;                                                                         // Uso Exclusivo FEBRABAN / CNAB
  //Ciar linha
  UClassBorderoFolhaPagto.TXTEscreverLinhaArquivo(vLinha);
end;

procedure GerarHeaderLote();
var
  vLinha: String;
begin
  NrRegistro := 0;
  SeqRegistro := 0;
  ValorTotalLote := 0;
  QtdeTotalMoeda := 0;

  vLinha := TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString, '0', 3) + // Codigo Banco
            '0001' +  // Lote
            '1' +                                                                                                             // Registro
            'C' +                                                                                                             // Operação
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_TIPO_SERVICO.AsString +                                                // Tipo do serviço  G025
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_FORMA_LANCAMENTO.AsString +                                             // Forma Lançamento  G029
            '042' +                                                                                                            // Versão Layout
            ' '   +                                                                                                            // Uso Febraban BRANCOS
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_EMP_TIPO_INSC.AsString +                                                // Tipo Inscrição da Empresa
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_EMP_NUMERO_INC.AsString +                                               // Numero Inscrição da Empresa
            TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CONVENIO.AsString, ' ', 20) + // Convênio com Banco
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA.AsString, '0', 5) + // Agencia
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA_DIG.AsString, ' ', 1) +// DV
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CONTA.AsString, '0', 12) +   // Conta
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_DIG.AsString, ' ', 1) +                                                    // DV
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_AG_CONTA_DIG.AsString, ' ', 1) +                                                  // Dígito Verificador da Ag/Conta
            TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_EMP_NOME.AsString, ' ', 30) + // Nome Empresa
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 40) +                                                           // Mensagem
            TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_ENDERECO.AsString, ' ', 30) + // endereço
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_NUMERO.AsString, '0', 5)  + // Numero
            TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_COMPLEMENTO.AsString, ' ', 15) + // Complemento
            TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CIDADE.AsString, ' ', 20) +      // Cidade
            DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CEP.AsString +                                                             // CEP completo
            'MG' +                                                                                                                // UF
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 8) +                                                              // Uso Febraban BRANCOS
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 10)                                                               // Codigos Ocorrencias Retorno
  ;
  //Ciar linha
  UClassBorderoFolhaPagto.TXTEscreverLinhaArquivo(vLinha);
  NrRegistro := NrRegistro + 1;
end;

function MontarLinhaA(): string;
var
  vLinha: string;
begin
  vLinha := TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString, '0', 3) + // Codigo Banco
          '0001'                                                                                                        +  // Informar o número do lote ao qual pertence o registro. Deve ser igual ao número informado no Header do lote.
          '3'                                                                                                           +  // Registro
          FormatCurr('00000', SeqRegistro)                                                                               +  // Numero sequencialRegistro
          'A'  + // Cod Segmento
          '0'  + // Tipo Movimento             '0' = Indica INCLUSÃO
          '00' + // Codigo instrução movimento '00' = Inclusão de Registro Detalhe Liberado
          TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CAMARA.AsString, '0', 3)  + // codigo camara centralizador
          TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_BANCO.AsString, '0', 3) + // Codigo Banco Favorecido
          TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_AGENCIA.AsString, '0', 5) + // Agencia Favorecido
          DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_AGENCIA_DIG.AsString +  // DV Agencia Favorecido
          TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_CONTA.AsString, '0', 12) + // Conta Favorecido
          DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_CONTA_DIG.AsString +  // DV ContaFavorecido
          TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_CC_AG_DIG.AsString, ' ', 1) +  // DV AG/CC
          TGlobal.GetInstance.PreencherEspacoDireita(copy(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_NOME.AsString, 1, 30), ' ', 30) + // Nome Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_ID.AsString, ' ', 20)   + // Numero Documento (id folha pagto)
          FormatDateTime('DDMMYYYY', DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_DT_PAGAMENTO.AsDateTime)                + // Data Pagamento
          TGlobal.GetInstance.PreencherEspacoEsquerda('BRL', '0', 3)                                                     + // Tipo Moeda  'BRL' = Real
          TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatCurr('0.00000', 0)), '0', 15)                    + // Qtde da Moeda ???
          TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatCurr('0.00', DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL.AsCurrency)), '0', 15)   + // Valor do pagamento
          TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 20)   + // Numero Documento Atribuido pelo banco (id folha pagto)
          TGlobal.GetInstance.PreencherEspacoDireita('', '0', 8)  + // Data Real do pagamento (Apenas Arquivo Retorno)
          TGlobal.GetInstance.PreencherEspacoDireita('', '0', 15)  + // Valor Real do pagamento (Apenas Arquivo Retorno)
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 40)  + // Outras informações G031
          TGlobal.GetInstance.PreencherEspacoDireita('06', ' ', 2)   + // Codigo Finalidade DOC P005 '06' = Pagamento de Salários
          TGlobal.GetInstance.PreencherEspacoDireita('00004', ' ', 5)   + // Codigo Finalidade TED P011   ‘00004’ = Pagamento de Salários
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 2)   + // Codigo Finalidade Complementar P013
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 3)   + // Uso Exclusivo Febraban BRANCOS
          TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 1)   + // Aviso ao Favorecido P006 '0' = não emite aviso
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 10)    // Codigo das ocorrencias pra retorno. '00' = crédito ou débito efetivado  indica que o pagamento foi confirmado
         ;
  Result := vLinha;

   {Codigo finalidade TED P011
  ‘00001’ = Pagamento de Impostos, Tributos e Taxas
  ‘00002’ = Pagamento à Concessionárias de Serviço Público
  ‘00003’ = Pagamentos de Dividendos
  ‘00004’ = Pagamento de Salários
  ‘00005’ = Pagamento de Fornecedores
  ‘00006’ = Pagamento de Honorários
  ‘00007’ = Pagamento de Aluguéis e Taxas de Condomínio
  ‘00008’ = Pagamento de Duplicatas e Títulos
  ‘00009’ = Pagamento de Mensalidade Escolar
  ‘00010’ = Crédito em Conta
  ‘00011’ = Pagamento a Corretoras
  ‘00101’ = Pensão Alimentícia }end;

function MontarLinhaB(): string;
var
  vLinha: string;
begin
  vLinha := TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString, '0', 3) +  // Codigo Banco
          '0001' +                                                                                                               //Informar o número do lote ao qual pertence o registro. Deve ser igual ao número informado no Header do lote.
          '3' +                                                                                                                  // Registro
          FormatCurr('00000', SeqRegistro) +                                                                                     // Numero sequencialRegistro
          'B' +                                                                                                                  // Cod Segmento
          TGlobal.GetInstance.PreencherEspacoEsquerda('', ' ', 3) +                                                              // Uso Febraban Brancos
          '1'  + // Tipo Incricão Favorecido  '0' = Isento / Não Informado, '1' = CPF, '2' = CGC / CNPJ, '3' = PIS / PASEP, '9' = Outros
          TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_CPF.AsString, '0', 14)  + // Numero Incrição Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita(copy(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_ENDERECO.AsString, 1, 30), ' ', 30)  + // Endereco Favorecido
          FormatFloat('00000', StrToIntDef(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_NUMERO.AsString, 0))  + // Numero Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita(copy(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_COMPLEMENTO.AsString, 1, 15), ' ', 15)  + // Complemento Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita(copy(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_BAIRRO.AsString, 1, 15), ' ', 15)  + // Bairro Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita(copy(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCID_NOME.AsString, 1, 20), ' ', 20)   + // Cidade Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGCOL_CEP.AsString, ' ', 8)   + // CEP Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGEST_SIGLA.AsString, ' ', 2)   + // UF Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 8) + // Data do Vencimento
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 15) + // Valor Documento Nominal
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 15) + // Valor Abatimento
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 15)  + // Valor Desconto
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 15)  + // Valor Mora
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 15)  + // Valor Multa
          TGlobal.GetInstance.PreencherEspacoDireita(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_ID.AsString, ' ', 15) + // Codigo Doc Favorecido
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 1)  + // Aviso ao Favorecido P006
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 6) + // Uso Exclusivo do SIAPE.
          TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 8)  // Uso Exclusivo FEBRABAN
         ;
  Result := vLinha;
end;

procedure GerarDetalhes();
var
  Registro: TBookMark;
begin
  registro := DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.GetBookmark;
  DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.DisableControls;
  try
    DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.FetchAll;
    DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.First;
    while not(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Eof) do
    begin
      //Registro Detalhe A
      SeqRegistro := SeqRegistro + 1;   // Seg Detalhes
      UClassBorderoFolhaPagto.TXTEscreverLinhaArquivo(MontarLinhaA);
      NrRegistro := NrRegistro + 1;    // Numero Registros Arquivo

      //Registro Detalhe B
      SeqRegistro := SeqRegistro + 1;   // Seg Detalhes
      UClassBorderoFolhaPagto.TXTEscreverLinhaArquivo(MontarLinhaB);
      NrRegistro := NrRegistro + 1;    // Numero Registros Arquivo

      ValorTotalLote := ValorTotalLote + DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL.AsCurrency;
      QtdeTotalMoeda := QtdeTotalMoeda + DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL.AsCurrency;

      DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Next;
    end;
  finally
    if (Registro <> nil) and (DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.RecordCount > 0) then
    begin
      DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.GotoBookmark(Registro);
      DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.FreeBookmark(Registro);
    end;
    DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.EnableControls;
  end;
end;

procedure GerarTrailerLote();
var
  vLinha: String;
begin
  NrRegistro := NrRegistro + 1; // Numero de Registros do Arquivo;
  vLinha := TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString, '0', 3) + // Codigo Banco
            '0001' +                                                                                                       // Informar o número do lote ao qual pertence o registro. Deve ser igual ao número informado no Header do lote.
            '5'                                                                                                           +  // Registro
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 9) +  // Uso Exclusivo FEBRABAN
            FormatCurr('000000', NrRegistro) +  // Numero sequencial      NRRegistro + 2 (por causa do Header e Trailer )
            TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatCurr('0.00', ValorTotalLote)), '0', 18) +  // Somatorio dos valores Valor obtido pela somatória dos valores de crédito dos registros de detalhe (Registro = '3' / Código de Segmento = 'A').
            TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatCurr('0.00000', 0)), '0', 18) +  // Somatorio qtde de moedas.
            '000000'                                                +  // Numero de avisos
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 165) + // Uso Exclusivo FEBRABAN.
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 10)  // Codigos das ocorrencias para retorno
           ;
  //Ciar linha
  UClassBorderoFolhaPagto.TXTEscreverLinhaArquivo(vLinha);
end;

procedure GerarTrailerArquivoBB();
var
  vLinha: String;
begin
  vLinha := TGlobal.GetInstance.PreencherEspacoEsquerda(DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString, '0', 3) + // Codigo Banco
            '9999' +                                                                                                         // Informar o número do lote ao qual pertence o registro. Deve ser igual ao número informado no Header do lote.
            '9' +                                                                                                            // Registro
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 9) +                                                         // Uso Exclusivo FEBRABAN
            FormatCurr('000000', 1) +                                                                                        // Quantidade de Lotes do Arquivo
            FormatCurr('000000', NrRegistro + 2) +                                                                           // Qtde Registros
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 6) +                                                         // Qtde de Contas p/ Conc. (Lotes)
            TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 205)                                                         // Uso Exclusivo FEBRABAN.
           ;
  //Ciar linha
  UClassBorderoFolhaPagto.TXTEscreverLinhaArquivo(vLinha);
end;

procedure GerarArquivo();
begin
  try
    vNomeArquivo := DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CAMINHO_ARQUIVOS.AsString + '\' + FormatDateTime('yyyymmdd', getDate) + 'FOLHAPAGTO' + DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_LOTE.AsString + '.txt';
    //Se exitir deleta
    if FileExists(vNomeArquivo) then
      DeleteFile(vNomeArquivo);
    //Criar arquivo

    UClassBorderoFolhaPagto.TXTCriarArquivo();

    // Se for BB gerar arquivo Header de Arquivo especifico do banco
    if (DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString = '001') then
      UClassBorderoFolhaPagto.GerarHeaderArquivoBB();

    UClassBorderoFolhaPagto.GerarHeaderLote();
    UClassBorderoFolhaPagto.GerarDetalhes();
    UClassBorderoFolhaPagto.GerarTrailerLote();

    // Se for BB gerar arquivo Header de Arquivo especifico do banco
    if (DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString = '001') then
      UClassBorderoFolhaPagto.GerarTrailerArquivoBB();

    UClassBorderoFolhaPagto.TXTFecharArquivo();

    // Alterar Lote Configuraçao
    UClassBorderoFolhaPagto.AlterarUltimoLoteConf(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_LOTE.AsInteger);
    MessageDlg('Arquivo: "' + vNomeArquivo + '" gerado com sucesso!', mtInformation, [mbok], 0);

  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao gerar o arquivo: ' + e.Message);
    end;
  end;
end;
end.
