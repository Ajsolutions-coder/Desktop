unit UClassFinanceiroTekSystem;

interface

  uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, System.StrUtils,
       System.IniFiles, System.SysUtils, Forms;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AtualizarDadosGeracao();
  function VerificaTotalRecebimento(pRecebimento: Integer): Currency;
  function VerificaSeTituloVoltouCarteiraNormal(pRecebimento: Integer): Boolean;
  procedure AbrirQueryRecebidos(pSituacao, pTipoBaixa: string);
  procedure AbrirQueryPagamentos(pSituacao, pTipoBaixa: string; pDtInicial, pDtFinal: TDate);

  procedure IniciarCadastroConfig(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroConfig(Botao, Acao: string);
  procedure AbrirQueryConfig();
  procedure AbrirQueryListaConfigacao();

  procedure GravarConfigExportacao(pCaminho: string);
  procedure LerConfigExportacao();
  procedure TXTCriarArquivo();
  procedure TXTEscreverLinhaArquivo(pLinha: string);
  procedure TXTFecharArquivo();
  function DeleteChar(const Ch: Char; const S: string): string;

  procedure GerarArquivo(pCaminho, pTipo, pGerencial, pSituacao, pTipoBaixa: string; pDtInicial, pDtFinal: TDate; pConfig: Integer);
  procedure GerarArquivoCabecalho(pTipo: string);
  procedure GerarArquivoRecPgto(pTipo, pGerencial, pTipoBaixa: string);

  var
    QryAnterior, QryNovo: TFDQuery;
    ArqTxt: TextFile;
    vNomeArquivo, pSistema, pSituacaoRec: string;
    pDataInicial, pDataFinal: TDate;
    pBolConfig: Integer;

implementation

uses UDMFinanceiroTekSystem, UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.Close;
  DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.Open();
end;

procedure FecharQueryLista;
begin
  DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.Close;
  if (DMFinanceiroTekSystem.fdtrnsExportacaoTK.Active) then
    DMFinanceiroTekSystem.fdtrnsExportacaoTK.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Close;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.ParamByName('pets_id').AsInteger := pAbertura.pInteger01;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vExporID, vExporNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vExporID   := DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_ID.AsString;
    vExporNome := 'DATA EXPORTAÇÃO: ' + DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_DATA_GERACAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.State in [dsEdit, dsInsert]) then
        DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFinanceiroTekSystem.fdqryTB_EXPORTACAO;
      UClassAuditoria.AuditarQuery('TB_EXPORTACAO_TEK_SYSTEM', 'EXPORTAÇÃO CONTABILIADE', vExporID, vExporNome, Acao, getNow, QryAnterior, QryNovo, DMFinanceiroTekSystem.fdtrnsExportacaoTK, TGlobal.GetInstance.UsuId);
    end;
    if (DMFinanceiroTekSystem.fdtrnsExportacaoTK.Active) then
      DMFinanceiroTekSystem.fdtrnsExportacaoTK.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.State in [dsEdit]) then
      DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Cancel;
    if (DMFinanceiroTekSystem.fdtrnsExportacaoTK.Active) then
      DMFinanceiroTekSystem.fdtrnsExportacaoTK.Rollback;
  end;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFinanceiroTekSystem.fdtrnsExportacaoTK.StartTransaction;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_EMPRESA.AsInteger       := TGlobal.GetInstance.EmpId;
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString           := 'R';
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_GERENCIAL.AsString      := 'N';
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_ID.AsInteger            := TGlobal.GetInstance.proximoID('TB_EXPORTACAO_TEK_SYSTEM');
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_USUARIO.AsInteger       := TGlobal.GetInstance.UsuId;
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_ARQUIVO.AsString        := 'F';

    UClassFinanceiroTekSystem.LerConfigExportacao();

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFinanceiroTekSystem.fdtrnsExportacaoTK;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.SQL.Text;
    QryAnterior.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pets_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AtualizarDadosGeracao();
begin
  // Preencher Campos para gravar no BD
  if not(DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.State in [dsEdit, dsInsert]) then
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Edit;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_DATA_GERACAO.AsDateTime := getNow;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_USUARIO.AsInteger       := TGlobal.GetInstance.UsuId;
end;

procedure AbrirQueryConfig();
begin
  DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Close;
  DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.ParamByName('petsc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Open;
end;

procedure AbrirQueryListaConfigacao();
begin
  DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAO.Close;
  DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAO.ParamByName('petsc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAO.Open;
end;

procedure FinalizarCadastroConfig(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.State in [dsEdit, dsInsert]) then
        DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO;
    end;
    if (DMFinanceiroTekSystem.fdtrnsExportacaoTK.Active) then
      DMFinanceiroTekSystem.fdtrnsExportacaoTK.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.State in [dsEdit]) then
      DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Cancel;
    if (DMFinanceiroTekSystem.fdtrnsExportacaoTK.Active) then
      DMFinanceiroTekSystem.fdtrnsExportacaoTK.Rollback;
  end;
  DMFinanceiroTekSystem.fdqryTB_EXPORTACAO.Close;
end;

procedure IniciarCadastroConfig(Acao: string; pAbertura: TParametro);
begin
  DMFinanceiroTekSystem.fdtrnsExportacaoTK.StartTransaction;
  DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryConfig();

    // 2 - Incluir o novo registro
    DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFinanceiroTekSystem.fdqryTB_CONFIGURACAOETSC_EMPRESA.AsInteger       := TGlobal.GetInstance.EmpId;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConfig();
    // 2 - Colocar o dataset em modo de edição
    DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Edit;
    // 3 - Buscar o ultimo sequencial
    DMFinanceiroTekSystem.fdqryTB_CONFIGURACAOETSC_EMPRESA.AsInteger       := TGlobal.GetInstance.EmpId;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConfig();
  end;
end;

procedure GravarConfigExportacao(pCaminho: string);
var
  ArquivoINI : TIniFile;
  CaminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('CONTABILIDADE', 'Caminho', pCaminho);
    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Exportação: ' + e.Message);
    end;
  end;
end;

procedure LerConfigExportacao();
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_CAMINHO.AsString := ArquivoINI.ReadString('CONTABILIDADE', 'Caminho', '');
  finally
    ArquivoINI.Free;
  end;
end;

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

procedure AbrirQueryRecebidos(pSituacao, pTipoBaixa: string);
var
  SqlPadrao: String;
begin
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Close;
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Clear;

  if (pTipoBaixa = 'R') then //Se for pelo retorno
  begin
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' select distinct                                                                                             ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      substring(tb_boleto_retorno.bolr_nome_arquivo_retorno from 1 for 2) as bolr_nome_arq_ret,              ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_boleto_retorno.bolr_dt_processamento,                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_boleto_retorno.bolr_dt_baixa,                                                                       ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_boleto_retorno.bolr_status_boleto,                                                                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_boleto_antecipado,                                                                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      coalesce(tb_boleto_retorno.bolr_valor_recebido, 0) as bolr_valor_recebido,                             ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      coalesce(tb_boleto_retorno.bolr_valor_desconto, 0) as bolr_valor_desconto,                             ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      coalesce(tb_boleto_retorno.bolr_valor_mora_juros, 0) as bolr_valor_mora_juros,                         ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_conta_bancaria.cbc_plano_contas,                                                                    ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_conta_bancaria.cbc_plano_contas_padrao,                                                             ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_id,                                                                                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_cliente,                                                                            ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_valor,                                                                              ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_documento,                                                                          ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                                           ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_cliente.cli_cnpj_cpf                                                                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' from tb_boleto_retorno                                                                                      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_boleto on (tb_boleto_retorno.bolr_empresa = tb_boleto.bol_empresa) and (tb_boleto_retorno.bolr_id_recebimento = tb_boleto.bol_recebimento) and (tb_boleto.bol_status <> ''C'') ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_boleto_conf.bolc_id) ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_recebimento on (tb_boleto.bol_empresa = tb_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_recebimento.rec_id) and (tb_recebimento.rec_status <> ''CN'') ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_conta_bancaria on (tb_boleto_conf.bolc_empresa = tb_conta_bancaria.cbc_empresa) and (tb_boleto_conf.bolc_conta_banco = tb_conta_bancaria.cbc_banco) and ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                          (tb_boleto_conf.bolc_conta_agencia = tb_conta_bancaria.cbc_banco_agencia) and (tb_boleto_conf.bolc_conta_numero = tb_conta_bancaria.cbc_numero_conta) ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_cliente on (tb_recebimento.rec_empresa = tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_cliente.cli_id) ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' where                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  (                                                                                                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto_retorno.bolr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto_retorno.bolr_status_boleto = ''BX'')                                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto_retorno.bolr_dt_processamento between :data_inicial and :data_final)                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto.bol_boleto_conf = :bolr_config)                                                     ');

    if (pSituacaoRec = 'A') then
    begin
      DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
      DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_recebimento.rec_boleto_antecipado = ''S'')                                                 ');
    end;

    if (pSituacaoRec = 'L') then
    begin
      DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
      DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      ((tb_recebimento.rec_boleto_antecipado = ''N'') OR                                            ');
      DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('       (tb_recebimento.rec_boleto_antecipado IS NULL))                                               ');
    end;

    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   )                                                                                                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' Order by tb_boleto_conf.bolc_banco_nome, tb_boleto_conf.bolc_id, tb_boleto.bol_dt_baixa             ');

    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.ParamByName('bolr_config').AsInteger := pBolConfig;
  end
  else
  if (pTipoBaixa = 'B') then //Se for por borderô
  begin
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  select distinct                                                                                                                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_recebimento.rec_status) as bolr_status_boleto,                                                                           ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_recebimento_item.rit_especie_moeda) as bolr_nome_arq_ret,                                                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_bordero_recebimento.bdr_dt_emissao) as bolr_dt_processamento,                                                            ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_bordero_recebimento.bdr_dt_emissao) as bolr_dt_baixa,                                                                    ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_boleto_antecipado,                                                                                        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      case when (tb_recebimento_item.rit_especie_moeda = ''CH'') then tb_cheque_recebido.chr_valor_cheque                          ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                 else tb_recebimento_item.rit_valor                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      end as bolr_valor_recebido,                                                                                                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      case when (tb_bordero_recebimento.bdr_valor_recebido_total -                                                                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                 tb_bordero_recebimento.bdr_valor_total_receber) < 0 then ((tb_bordero_recebimento.bdr_valor_recebido_total -      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                           tb_bordero_recebimento.bdr_valor_total_receber) /       ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                           tb_bordero_recebimento.bdr_quantidade_recebimento)      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                     else 0                                                        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      end as bolr_valor_desconto,                                                                                                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      case when (tb_bordero_recebimento.bdr_valor_recebido_total -                                                                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                 tb_bordero_recebimento.bdr_valor_total_receber) > 0 then ((tb_bordero_recebimento.bdr_valor_recebido_total -      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                           tb_bordero_recebimento.bdr_valor_total_receber) /       ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                           tb_bordero_recebimento.bdr_quantidade_recebimento)      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                     else 0                                                        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      end as bolr_valor_mora_juros,                                                                                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      case when (tb_recebimento_item.rit_especie_moeda = ''TB'') then tb_conta_bancaria.cbc_plano_contas                           ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('           when (tb_recebimento_item.rit_especie_moeda = ''CH'') then tb_conta_deposito.cbc_plano_contas                           ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                 else tb_exportacao_tek_system_config.etsc_conta_caixa             ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      end as cbc_plano_contas,                                                                                                     ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      case when (tb_recebimento_item.rit_especie_moeda = ''TB'') then tb_conta_bancaria.cbc_plano_contas_padrao                    ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('           when (tb_recebimento_item.rit_especie_moeda = ''CH'') then tb_conta_deposito.cbc_plano_contas_padrao                    ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                 else tb_exportacao_tek_system_config.etsc_duplicatas_rec_padrao   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      end as cbc_plano_contas_padrao,                                                                                              ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_id,                                                                                                       ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_cliente,                                                                                                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      case when (tb_recebimento_item.rit_especie_moeda = ''CH'') then tb_cheque_recebido.chr_valor_cheque                          ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                 else tb_recebimento_item.rit_valor                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      end as rec_valor,                                                                                                            ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_documento,                                                                                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                                                                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_cliente.cli_cnpj_cpf                                                                                                      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   from tb_bordero_recebimento_item                                                                                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_recebimento on (tb_bordero_recebimento_item.bri_empresa = tb_recebimento.rec_empresa) and                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                       (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id)                       ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_recebimento_item on (tb_recebimento_item.rit_empresa = tb_bordero_recebimento_item.bri_empresa) and        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                            (tb_recebimento_item.rit_recebimento = tb_bordero_recebimento_item.bri_recebimento) and ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                            (tb_recebimento_item.rit_acao <> ''IN'')                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_bordero_recebimento on (tb_bordero_recebimento_item.bri_empresa = tb_bordero_recebimento.bdr_empresa) and  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                               (tb_bordero_recebimento_item.bri_bordero_recebimento = tb_bordero_recebimento.bdr_id) and ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                               (tb_bordero_recebimento.bdr_status <> ''C'')                                        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_cliente on (tb_bordero_recebimento.bdr_empresa = tb_cliente.cli_empresa) and (tb_bordero_recebimento.bdr_cliente = tb_cliente.cli_id) ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_exportacao_tek_system_config on (tb_exportacao_tek_system_config.etsc_empresa = tb_bordero_recebimento.bdr_empresa) ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_conta_bancaria_mov on (tb_conta_bancaria_mov.cbcm_empresa = tb_bordero_recebimento.bdr_empresa) and        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                              (tb_conta_bancaria_mov.cbcm_id_origem = tb_bordero_recebimento.bdr_id) and           ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                              (tb_conta_bancaria_mov.cbcm_origem = ''BD.REC'')                                     ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_conta_bancaria on (tb_conta_bancaria_mov.cbcm_empresa = tb_conta_bancaria.cbc_empresa) and                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                          (tb_conta_bancaria_mov.cbcm_banco = tb_conta_bancaria.cbc_banco) and                     ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                          (tb_conta_bancaria_mov.cbcm_banco_agencia = tb_conta_bancaria.cbc_banco_agencia) and     ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                          (tb_conta_bancaria_mov.cbcm_numero_conta = tb_conta_bancaria.cbc_numero_conta)           ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_cheque_recebido on (tb_cheque_recebido.chr_empresa = tb_bordero_recebimento.bdr_empresa) and               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                           (tb_cheque_recebido.chr_id_origem = tb_bordero_recebimento.bdr_id) and                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                           (tb_cheque_recebido.chr_origem = ''BD.REC'')                                            ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_bordero_deposito_cheque on (tb_cheque_recebido.chr_empresa = tb_bordero_deposito_cheque.bddc_empresa) and  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                   (tb_cheque_recebido.chr_id = tb_bordero_deposito_cheque.bddc_cheque_recebido)   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_bordero_deposito on (tb_bordero_deposito_cheque.bddc_empresa = tb_bordero_deposito.bdd_empresa) and        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                            (tb_bordero_deposito_cheque.bddc_bordero_deposito = tb_bordero_deposito.bdd_id)        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_conta_bancaria tb_conta_deposito on (tb_bordero_deposito.bdd_empresa = tb_conta_deposito.cbc_empresa) and  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                            (tb_bordero_deposito.bdd_banco = tb_conta_deposito.cbc_banco) and      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                            (tb_bordero_deposito.bdd_banco_agencia = tb_conta_deposito.cbc_banco_agencia) and ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                            (tb_bordero_deposito.bdd_conta = tb_conta_deposito.cbc_numero_conta)   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                                                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('     left outer join tb_forma_pagto on (tb_recebimento.rec_empresa = tb_forma_pagto.fpg_empresa) and                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                       (tb_recebimento.rec_forma_pagto = tb_forma_pagto.fpg_id)                                    ');

    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  where (tb_bordero_recebimento_item.bri_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  and (tb_bordero_recebimento.bdr_dt_emissao between :data_inicial and :data_final)                             ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  and (tb_recebimento.rec_sistema = ''S'')                                                                      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  and (tb_bordero_recebimento.bdr_status <> ''C'')                                                              ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  and (tb_forma_pagto.fpg_especie_moeda <> ''DN'')                                                              ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' Order by bolr_dt_baixa                                                                                         ');
//    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  end
  else
  if (pTipoBaixa = 'M') then //Se for manual
  begin
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  select distinct                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_recebimento.rec_status) as bolr_status_boleto,                                                        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto.bol_selecionado) as bolr_nome_arq_ret,                                                         ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto.bol_dt_baixa) as bolr_dt_processamento,                                                        ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto.bol_dt_baixa) as bolr_dt_baixa,                                                                ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_boleto_antecipado,                                                                     ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto.bol_valor_documento) as bolr_valor_recebido,                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_recebimento.rec_valor_desconto) as bolr_valor_desconto,                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_recebimento.rec_valor_acrescimo) as bolr_valor_mora_juros,                                            ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_conta_bancaria.cbc_plano_contas) as cbc_plano_contas,                                                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_conta_bancaria.cbc_plano_contas_padrao) as cbc_plano_contas_padrao,                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_id,                                                                                    ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_cliente,                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_valor,                                                                                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_documento,                                                                             ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                                              ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      tb_cliente.cli_cnpj_cpf                                                                                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   from tb_boleto                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('    left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb_boleto_conf.bolc_empresa) and                 ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                      (tb_boleto.bol_boleto_conf = tb_boleto_conf.bolc_id)                      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('    left outer join tb_recebimento on (tb_boleto.bol_empresa = tb_recebimento.rec_empresa) and                  ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                      (tb_boleto.bol_recebimento = tb_recebimento.rec_id) and                   ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                      (tb_recebimento.rec_status <> ''CN'')                                     ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('    left outer join tb_conta_bancaria on (tb_boleto_conf.bolc_empresa = tb_conta_bancaria.cbc_empresa) and      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                         (tb_boleto_conf.bolc_conta_banco = tb_conta_bancaria.cbc_banco) and    ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                         (tb_boleto_conf.bolc_conta_agencia = tb_conta_bancaria.cbc_banco_agencia) and ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                         (tb_boleto_conf.bolc_conta_numero = tb_conta_bancaria.cbc_numero_conta) ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('    left outer join tb_cliente on (tb_recebimento.rec_empresa = tb_cliente.cli_empresa) and                      ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('                                  (tb_recebimento.rec_cliente = tb_cliente.cli_id)                               ');

    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  where (tb_boleto.bol_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                    ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  and (tb_boleto.bol_dt_baixa between :data_inicial and :data_final)                                             ');

    //era esse
    //DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  and (coalesce(tb_boleto.bol_remessa, 0) = 0)                                                                   ');

    //Coloquei esse
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  and (tb_recebimento.rec_origem = ''MANUAL'')                                                                            ');

    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' order by bolr_dt_baixa                                                                                          ');
  end;

//  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlteksystem.txt');

  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.ParamByName('data_final').AsDate := pDataFinal;
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Open;
end;

procedure AbrirQueryPagamentos(pSituacao, pTipoBaixa: string; pDtInicial, pDtFinal: TDate);
var
  SqlPadrao: String;
begin
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.Close;
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Clear;

  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('     select distinct                                                                                                                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    (tb_pagamento.pag_status) as bolr_status_boleto,                                                                                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    (tb_pagamento_item.pit_especie_moeda) as bolr_nome_arq_ret,                                                                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    (tb_bordero_pagamento.bdp_dt_emissao) as bolr_dt_processamento,                                                                                        ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    (lpad(extract(day from tb_bordero_pagamento.bdp_dt_emissao), 2, ''0'')) as bolr_dt_baixa,                                                              ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    case when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and (tb_cheque_emitido.che_valor_cheque > 0)) then tb_cheque_emitido.che_valor_cheque        ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                          else tb_pagamento_item.pit_valor                 ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    end as bolr_valor_recebido,                                                                                                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    case when (tb_bordero_pagamento.bdp_valor_pago_total -                                                                                                 ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               tb_bordero_pagamento.bdp_valor_total_pagar) < 0 then ((tb_bordero_pagamento.bdp_valor_pago_total -                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                    tb_bordero_pagamento.bdp_valor_total_pagar) /                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                    tb_bordero_pagamento.bdp_quantidade_pagamento)                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                   else 0                                                                                  ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    end as bolr_valor_desconto,                                                                                                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    case when (tb_bordero_pagamento.bdp_valor_pago_total -                                                                                                 ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               tb_bordero_pagamento.bdp_valor_total_pagar) > 0 then ((tb_bordero_pagamento.bdp_valor_pago_total -                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                      tb_bordero_pagamento.bdp_valor_total_pagar) /                                        ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                      tb_bordero_pagamento.bdp_quantidade_pagamento)                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                   else 0                                                                                  ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    end as bolr_valor_mora_juros,                                                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    case when ((tb_pagamento_item.pit_especie_moeda = ''TB'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_conta_bancaria.cbc_plano_contas_pg                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (tb_cheque_emitido.che_valor_cheque > 0) and                                                                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_conta_deposito.cbc_plano_contas_pg                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''DN'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               not(coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_plano_conta.plc_pg_avulso                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''TB'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               not(coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_plano_conta.plc_pg_avulso                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (tb_cheque_emitido.che_valor_cheque > 0) and                                                                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               not(coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_plano_conta.plc_pg_avulso                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    else tb_exportacao_tek_system_config.etsc_duplicatas_pgto                                                                                              ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    end as cbc_plano_contas,                                                                                                                               ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    case when ((tb_pagamento_item.pit_especie_moeda = ''TB'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_conta_bancaria.cbc_plano_contas_padrao_pg                                   ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (tb_cheque_emitido.che_valor_cheque > 0) and                                                                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_conta_deposito.cbc_plano_contas_padrao_pg                                   ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''DN'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               not(coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_plano_conta.plc_pg_avulso_padrao                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''TB'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               not(coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_plano_conta.plc_pg_avulso_padrao                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and                                                                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               (tb_cheque_emitido.che_valor_cheque > 0) and                                                                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('               not(coalesce(tb_plano_conta.plc_pg_avulso_padrao, 0) = 0)) then tb_plano_conta.plc_pg_avulso_padrao                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    else tb_exportacao_tek_system_config.etsc_duplicatas_pgto_padrao                                                                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    end as cbc_plano_contas_padrao,                                                                                                                        ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    case when (tb_pagamento_item.pit_especie_moeda = ''TB'') then tb_conta_bancaria.cbc_plano_contas                                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and (tb_cheque_emitido.che_valor_cheque > 0)) then tb_conta_bancaria.cbc_plano_contas        ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('         when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and not(tb_cheque_emitido.che_valor_cheque > 0)) then tb_exportacao_tek_system_config.etsc_conta_caixa ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    else tb_exportacao_tek_system_config.etsc_conta_caixa                                                                                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    end as etsc_conta_caixa,                                                                                                                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                                                                                     ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    tb_pagamento.pag_id,                                                                                                                                             ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    tb_pagamento.pag_fornecedor,                                                                                                                                     ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    case when ((tb_pagamento_item.pit_especie_moeda = ''CH'') and (tb_cheque_emitido.che_valor_cheque > 0)) then tb_cheque_emitido.che_valor_cheque                  ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                                                                          else tb_pagamento_item.pit_valor                           ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    end as rec_valor,                                                                                                                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    tb_pagamento.pag_documento,                                                                                                                                      ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    tb_fornecedor.for_rsocial_nome,                                                                                                                                  ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    tb_fornecedor.for_cnpj_cpf                                                                                                                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('    from tb_bordero_pagamento_item                                                                                                                                   ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_pagamento on (tb_bordero_pagamento_item.bpi_empresa = tb_pagamento.pag_empresa) and                                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                     (tb_bordero_pagamento_item.bpi_pagamento = tb_pagamento.pag_id)                                                                 ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_pagamento_item on (tb_pagamento_item.pit_empresa = tb_bordero_pagamento_item.bpi_empresa) and                                                  ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                          (tb_pagamento_item.pit_pagamento = tb_bordero_pagamento_item.bpi_pagamento) and                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                          (tb_pagamento_item.pit_acao <> ''IN'')                                                                                     ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_bordero_pagamento on (tb_bordero_pagamento_item.bpi_empresa = tb_bordero_pagamento.bdp_empresa) and                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                             (tb_bordero_pagamento_item.bpi_bordero_pagamento = tb_bordero_pagamento.bdp_id) and                                     ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                             (tb_bordero_pagamento.bdp_status <> ''C'')                                                                              ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_fornecedor on (tb_bordero_pagamento.bdp_empresa = tb_fornecedor.for_empresa) and (tb_bordero_pagamento.bdp_fornecedor = tb_fornecedor.for_id)  ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_exportacao_tek_system_config on (tb_exportacao_tek_system_config.etsc_empresa = tb_bordero_pagamento.bdp_empresa)                              ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_conta_bancaria_mov on (tb_conta_bancaria_mov.cbcm_empresa = tb_bordero_pagamento.bdp_empresa) and                                              ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                            (tb_conta_bancaria_mov.cbcm_id_origem = tb_bordero_pagamento.bdp_id) and                                                 ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                            (tb_conta_bancaria_mov.cbcm_origem = ''BD.PAG'')                                                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_conta_bancaria on (tb_conta_bancaria_mov.cbcm_empresa = tb_conta_bancaria.cbc_empresa) and                                                     ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                        (tb_conta_bancaria_mov.cbcm_banco = tb_conta_bancaria.cbc_banco) and                                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                        (tb_conta_bancaria_mov.cbcm_banco_agencia = tb_conta_bancaria.cbc_banco_agencia) and                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                        (tb_conta_bancaria_mov.cbcm_numero_conta = tb_conta_bancaria.cbc_numero_conta)                                               ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_cheque_emitido on (tb_cheque_emitido.che_empresa = tb_bordero_pagamento.bdp_empresa) and                                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                         (tb_cheque_emitido.che_id_origem = tb_bordero_pagamento.bdp_id) and                                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                         (tb_cheque_emitido.che_origem = ''BD.PAG'')                                                                                 ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_bordero_deposito_cheque on (tb_cheque_emitido.che_empresa = tb_bordero_deposito_cheque.bddc_empresa) and                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                 (tb_cheque_emitido.che_id = tb_bordero_deposito_cheque.bddc_cheque_recebido)                                        ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_bordero_deposito on (tb_bordero_deposito_cheque.bddc_empresa = tb_bordero_deposito.bdd_empresa) and                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                          (tb_bordero_deposito_cheque.bddc_bordero_deposito = tb_bordero_deposito.bdd_id)                                            ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_conta_bancaria tb_conta_deposito on (tb_bordero_deposito.bdd_empresa = tb_conta_deposito.cbc_empresa) and                                      ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                          (tb_bordero_deposito.bdd_banco = tb_conta_deposito.cbc_banco) and                                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                          (tb_bordero_deposito.bdd_banco_agencia = tb_conta_deposito.cbc_banco_agencia) and                          ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                                          (tb_bordero_deposito.bdd_conta = tb_conta_deposito.cbc_numero_conta)                                       ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('   left outer join tb_plano_conta on (tb_pagamento.pag_empresa = tb_plano_conta.plc_empresa) and                                                                     ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('                                     (tb_pagamento.pag_plano_contas = tb_plano_conta.plc_id)                                                                         ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('  where (tb_bordero_pagamento_item.bpi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                   ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('  and (tb_bordero_pagamento.bdp_dt_emissao between :data_inicial and :data_final)                               ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('  and (tb_pagamento.pag_sistema = ''S'')                                                                        ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add('  and (tb_bordero_pagamento.bdp_status <> ''C'')                                                                ');
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.Add(' Order by bolr_dt_baixa                                                                                         ');
//  DMFinanceiroTekSystem.fdqryLISTA_PGTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMFinanceiroTekSystem.fdqryLISTA_PGTO.ParamByName('data_inicial').AsDate := pDtInicial;
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.ParamByName('data_final').AsDate := pDtFinal;
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.Open;
end;

procedure GerarArquivo(pCaminho, pTipo, pGerencial, pSituacao, pTipoBaixa: string; pDtInicial, pDtFinal: TDate; pConfig: Integer);
var
  vLinha, vTipoArquivo, vSituacao: string;
begin
  try
    try
      //Alimenta os parametros
      pDataInicial := pDtInicial;
      pDataFinal   := pDtFinal;
      pSistema     := pGerencial;
      pBolConfig   := pConfig;
      pSituacaoRec := pSituacao;

      if (pSituacao = 'D') then
        vSituacao := '_DESCONTADAS';

      if (pTipo = 'R') then
      begin
        vTipoArquivo := 'LCR';
        vNomeArquivo := (pCaminho + '\LCR' + TGlobal.GetInstance.EmpCnpj + vSituacao + '.CTB');
      end
      else
      begin
        vTipoArquivo := 'LCP';
        vNomeArquivo := (pCaminho + '\LCP' + TGlobal.GetInstance.EmpCnpj + vSituacao + '.CTB');
      end;

      //Se exitir deleta
      if FileExists(vNomeArquivo) then
        DeleteFile(vNomeArquivo);

      if (pTipo = 'R') then
      begin
        //Criar arquivo
        UClassFinanceiroTekSystem.TXTCriarArquivo();

        //Abrir configuração
        UClassFinanceiroTekSystem.AbrirQueryListaConfigacao;

        //Gerar Cabecalho do arquivo
        UClassFinanceiroTekSystem.GerarArquivoCabecalho(vTipoArquivo);

        //Gerar Cabecalho do arquivo
        UClassFinanceiroTekSystem.GerarArquivoRecPgto(pTipo, pGerencial, pTipoBaixa);

        //Fechar arquivo
        UClassFinanceiroTekSystem.TXTFecharArquivo();

        // Gravar Conf
        GravarConfigExportacao(DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_CAMINHO.AsString);
      end;
    except
      on E:Exception do
      begin
        raise Exception.Create('Erro ao gerar o arquivo: ' + e.Message);
      end;
    end;
  finally
    //Fechar query configuração
    DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAO.Close;
  end;
end;

procedure GerarArquivoCabecalho(pTipo: string);
var
  vLinha: string;
begin
  vLinha := pTipo +
            TGlobal.GetInstance.EmpCnpj +
            DateToStr(pDataInicial) +
            DateToStr(pDataFinal) +
            TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 394);
  //Ciar linha
  UClassFinanceiroTekSystem.TXTEscreverLinhaArquivo(vLinha);
end;

procedure GerarArquivoRecPgto(pTipo, pGerencial, pTipoBaixa: string);
var
  vLinha, vPlano, vDocumento, vHistorico, vDataDoc: string;
  vContador: Integer;
  vVlrRecebido, vValor: Currency;
begin
  if (pTipo = 'R') then
  begin
    //Abrir Query Notas Fiscais
    UClassFinanceiroTekSystem.AbrirQueryRecebidos(pSituacaoRec, pTipoBaixa);
    try
      //Ler os dados da query
      if (DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.RecordCount > 0) then
      begin
        DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.First;
        while not(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Eof) do
        begin

          vDocumento := TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSREC_DOCUMENTO.AsString, 1, 12), ' ', 12);
          vDataDoc   := FormatDateTime('DD', DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_DT_PROCESSAMENTO.AsDateTime);

          // Conta caixa
          if (DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSREC_BOLETO_ANTECIPADO.AsString = 'S') then
          begin
            vHistorico := TGlobal.GetInstance.PreencherEspacoEsquerda(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_CONTA_DESCONTADAS_PADRAO.AsString, '0', 6);
            vPlano := TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_CONTA_DESCONTADAS.AsString, ' ', 30);
          end
          else
          begin
            vHistorico := TGlobal.GetInstance.PreencherEspacoEsquerda(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS_PADRAO.AsString, '0', 6);
            vPlano := TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS.AsString, ' ', 30);

            //Verifico se retornou do desconto
            if (DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_NOME_ARQ_RET.AsString = 'DS') then
              vDataDoc := FormatDateTime('DD', DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_DT_BAIXA.AsDateTime)
          end;

          // Recebimentos
          vLinha := '000000' + //REDUZIDO DEBITO
                    vPlano + //NORMAL DEBIDO
                    '-00002' + //REDUZIDO CREDITO
                    TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_DUPLICATAS_REC.AsString, ' ', 30) + //NORMAL CREDITO
                    TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSREC_VALOR.AsCurrency)), '0', 20) + //VALOR
                    vHistorico + //CODIGO DO HISTORICO PADRAO
                    vDocumento + //NUMERO DO DOCUMENTO
                    TGlobal.GetInstance.PreencherEspacoEsquerda(vDataDoc, '0', 2) + //DIA DO PROCESSAMENTO
                    TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 255) + //COMPLEMENTO DO HISTORICO
                    TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_CNPJ_CPF.AsString, ' ', 14) + //CNPJ
                    TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_RSOCIAL_NOME.AsString, 1, 50), ' ', 50);  //RAZAO SOCIAL

          //Criar linha
          UClassFinanceiroTekSystem.TXTEscreverLinhaArquivo(vLinha);

          if (pTipoBaixa = 'R') then
          begin
            if ((DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSREC_BOLETO_ANTECIPADO.AsString <> 'S') and
                (DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_STATUS_BOLETO.AsString = 'BX'))
            then
            begin
              if (pSituacaoRec <> 'D') then
              begin
                //Verifico se tem Juros ou desconto
                vVlrRecebido := UClassFinanceiroTekSystem.VerificaTotalRecebimento(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSREC_ID.AsInteger);
                // Verifica se tem juros
                if (((vVlrRecebido - DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_RECEBIDO.AsCurrency) > 0) or
                   ((DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_MORA_JUROS.AsCurrency) > 0))
                then
                begin
                  if (TGlobal.GetInstance.Arredondar(vVlrRecebido - DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_RECEBIDO.AsCurrency, 2) > 0) then
                    vValor := TGlobal.GetInstance.Arredondar(vVlrRecebido - DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_RECEBIDO.AsCurrency, 2)
                  else
                    vValor := DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_MORA_JUROS.AsCurrency;
                  vLinha := '000000' + //REDUZIDO DEBITO
                            TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS.AsString, ' ', 30) + //NORMAL DEBIDO
                            '000000' + //REDUZIDO CREDITO
                            TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_JUROS_REC.AsString, ' ', 30) + //NORMAL CREDITO
                            TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValor)), '0', 20) + //VALOR
                            TGlobal.GetInstance.PreencherEspacoEsquerda(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_JUROS_REC_PADRAO.AsString, '0', 6) + //CODIGO DO HISTORICO PADRAO
                            vDocumento + //NUMERO DO DOCUMENTO
                            TGlobal.GetInstance.PreencherEspacoEsquerda(vDataDoc, '0', 2) + //DIA DO PROCESSAMENTO
                            TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 255) + //COMPLEMENTO DO HISTORICO
                            TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_CNPJ_CPF.AsString, ' ', 14) + //CNPJ
                            TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_RSOCIAL_NOME.AsString, 1, 50), ' ', 50);  //RAZAO SOCIAL
                  //Criar linha
                  UClassFinanceiroTekSystem.TXTEscreverLinhaArquivo(vLinha);
                end;

                // Verifica se tem Desconto
                if (((vVlrRecebido - DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_RECEBIDO.AsCurrency) < 0) or
                   ((DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_DESCONTO.AsCurrency) > 0))
                then
                begin
                  if (TGlobal.GetInstance.Arredondar(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_RECEBIDO.AsCurrency - vVlrRecebido, 2) > 0) then
                    vValor := TGlobal.GetInstance.Arredondar(vVlrRecebido - DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_RECEBIDO.AsCurrency, 2)
                  else
                    vValor := DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_DESCONTO.AsCurrency;
                  vLinha := '000000' + //REDUZIDO DEBITO
                            TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_DESC_CONCEDIDOS.AsString, ' ', 30) + //NORMAL DEBIDO
                            '000000' + //REDUZIDO CREDITO
                            TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS.AsString, ' ', 30) + //NORMAL CREDITO
                            TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValor)), '0', 20) + //VALOR
                            TGlobal.GetInstance.PreencherEspacoEsquerda(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_DESC_CONCEDIDOS_PADRAO.AsString, '0', 6) + //CODIGO DO HISTORICO PADRAO
                            vDocumento + //NUMERO DO DOCUMENTO
                            TGlobal.GetInstance.PreencherEspacoEsquerda(vDataDoc, '0', 2) + //DIA DO PROCESSAMENTO
                            TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 255) + //COMPLEMENTO DO HISTORICO
                            TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_CNPJ_CPF.AsString, ' ', 14) + //CNPJ
                            TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_RSOCIAL_NOME.AsString, 1, 50), ' ', 50);  //RAZAO SOCIAL
                  //Criar linha
                  UClassFinanceiroTekSystem.TXTEscreverLinhaArquivo(vLinha);
                end;
              end;
            end;
          end
          else
          begin
            // Verifica se tem juros
            if (DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_MORA_JUROS.AsCurrency > 0) then
            begin
              vValor := DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_MORA_JUROS.AsCurrency;
              vLinha := '000000' + //REDUZIDO DEBITO
                        TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS.AsString, ' ', 30) + //NORMAL DEBIDO
                        '000000' + //REDUZIDO CREDITO
                        TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_JUROS_REC.AsString, ' ', 30) + //NORMAL CREDITO
                        TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValor)), '0', 20) + //VALOR
                        TGlobal.GetInstance.PreencherEspacoEsquerda(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_JUROS_REC_PADRAO.AsString, '0', 6) + //CODIGO DO HISTORICO PADRAO
                        vDocumento + //NUMERO DO DOCUMENTO
                        TGlobal.GetInstance.PreencherEspacoEsquerda(vDataDoc, '0', 2) + //DIA DO PROCESSAMENTO
                        TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 255) + //COMPLEMENTO DO HISTORICO
                        TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_CNPJ_CPF.AsString, ' ', 14) + //CNPJ
                        TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_RSOCIAL_NOME.AsString, 1, 50), ' ', 50);  //RAZAO SOCIAL
              //Criar linha
              UClassFinanceiroTekSystem.TXTEscreverLinhaArquivo(vLinha);
            end;

            // Verifica se tem Desconto
            if (DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_DESCONTO.AsCurrency > 0) then
            begin
              vValor := DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_VALOR_DESCONTO.AsCurrency;
              vLinha := '000000' + //REDUZIDO DEBITO
                        TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_DESC_CONCEDIDOS.AsString, ' ', 30) + //NORMAL DEBIDO
                        '000000' + //REDUZIDO CREDITO
                        TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS.AsString, ' ', 30) + //NORMAL CREDITO
                        TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValor)), '0', 20) + //VALOR
                        TGlobal.GetInstance.PreencherEspacoEsquerda(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_DESC_CONCEDIDOS_PADRAO.AsString, '0', 6) + //CODIGO DO HISTORICO PADRAO
                        vDocumento + //NUMERO DO DOCUMENTO
                        TGlobal.GetInstance.PreencherEspacoEsquerda(vDataDoc, '0', 2) + //DIA DO PROCESSAMENTO
                        TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 255) + //COMPLEMENTO DO HISTORICO
                        TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_CNPJ_CPF.AsString, ' ', 14) + //CNPJ
                        TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_RSOCIAL_NOME.AsString, 1, 50), ' ', 50);  //RAZAO SOCIAL
              //Criar linha
              UClassFinanceiroTekSystem.TXTEscreverLinhaArquivo(vLinha);
            end;
          end;

          //Proximo registro
          DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Next;
        end;
      end;
    finally
      //Fechar Query
      DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Close;
    end;
  end
  else
  begin
    //Abrir Query Notas Fiscais
    UClassFinanceiroTekSystem.AbrirQueryRecebidos(pSituacaoRec, pTipoBaixa);

  end;

end;

function VerificaTotalRecebimento(pRecebimento: Integer): Currency;
var
  Query: TFDQuery;
begin
  try
    Result := 0;
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMFinanceiroTekSystem.fdtrnsExportacaoTK;
    //Filtrar cupons do periodo
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                 ');
    Query.SQL.Add(' Sum(tb_recebimento_item.rit_valor) as Valor_Recebido                                  ');
    Query.SQL.Add(' from tb_recebimento_item                                                              ');
    Query.SQL.Add(' where                                                                                 ');
    Query.SQL.Add('    (tb_recebimento_item.rit_empresa = :rit_empresa)                                   ');
    Query.SQL.Add('  and                                                                                  ');
    Query.SQL.Add('    (tb_recebimento_item.rit_recebimento = :rit_recebimento)                           ');
    Query.SQL.Add('  and                                                                                  ');
    Query.SQL.Add('    (tb_recebimento_item.rit_acao = ''RC'')                                            ');
    Query.SQL.Add('  and                                                                                  ');
    Query.SQL.Add('    (tb_recebimento_item.rit_origem_movimento <> ''BD.RESIDUO'')                       ');
    Query.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rit_recebimento').AsInteger := pRecebimento;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('Valor_Recebido').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeTituloVoltouCarteiraNormal(pRecebimento: Integer): Boolean;
var
  Query: TFDQuery;
begin
  try
    Result := False;
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMFinanceiroTekSystem.fdtrnsExportacaoTK;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                ');
    Query.SQL.Add('     tb_boleto_retorno.bolr_status_boleto                                              ');
    Query.SQL.Add(' from tb_boleto_retorno                                                                ');
    Query.SQL.Add('    left outer join tb_boleto on (tb_boleto_retorno.bolr_empresa = tb_boleto.bol_empresa) and (tb_boleto_retorno.bolr_id_recebimento = tb_boleto.bol_recebimento) and (tb_boleto.bol_status <> ''C'') ');
    Query.SQL.Add('    left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_boleto_conf.bolc_id) ');
    Query.SQL.Add(' where                                                                                 ');
    Query.SQL.Add('    (                                                                                  ');
    Query.SQL.Add('       (tb_boleto_retorno.bolr_empresa = :bolr_empresa)                                ');
    Query.SQL.Add('     and                                                                               ');
    Query.SQL.Add('       (tb_boleto_retorno.bolr_status_boleto = ''DS'')                                 ');
    Query.SQL.Add('     and                                                                               ');
    Query.SQL.Add('       (tb_boleto_retorno.bolr_id_recebimento = :bolr_recebimento)                     ');
    Query.SQL.Add('     and                                                                               ');
    Query.SQL.Add('       (tb_boleto_retorno.bolr_dt_processamento between :data_inicial and :data_final) ');
    Query.SQL.Add('     and                                                                               ');
    Query.SQL.Add('       (tb_boleto.bol_boleto_conf = :bolr_config)                                      ');
    Query.SQL.Add('    )                                                                                  ');
    Query.ParamByName('bolr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bolr_recebimento').AsInteger := pRecebimento;
    Query.ParamByName('data_inicial').AsDate := pDataInicial;
    Query.ParamByName('data_final').AsDate := pDataFinal;
    Query.ParamByName('bolr_config').AsInteger := pBolConfig;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
