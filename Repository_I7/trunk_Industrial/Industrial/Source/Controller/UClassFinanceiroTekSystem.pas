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
  procedure AbrirQueryRecebidos(pSituacao: string);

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


  procedure GerarArquivo(pCaminho, pTipo, pGerencial, pSituacao: string; pDtInicial, pDtFinal: TDate; pConfig: Integer);
  procedure GerarArquivoCabecalho(pTipo: string);
  procedure GerarArquivoRecPgto(pTipo, pGerencial: string);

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

procedure AbrirQueryRecebidos(pSituacao: string);
var
  SqlPadrao: String;
begin
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS);
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Clear;
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(SqlPadrao);
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' where                                                                                               ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('  (                                                                                                  ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto_retorno.bolr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                 ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto_retorno.bolr_dt_processamento between :data_inicial and :data_final)                ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto.bol_boleto_conf = :bolr_config)                                                     ');

  if (pSituacaoRec = 'D') then
  begin
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto_retorno.bolr_status_boleto = ''DS'')                                                ');
  end
  else
  begin
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   and                                                                                               ');
    DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('      (tb_boleto_retorno.bolr_status_boleto <> ''DS'')                                               ');
  end;

  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add('   )                                                                                                 ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.SQL.Add(' Order by tb_boleto_conf.bolc_banco_nome, tb_boleto_conf.bolc_id, tb_boleto.bol_dt_vencimento desc   ');
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.ParamByName('data_final').AsDate := pDataFinal;
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.ParamByName('bolr_config').AsInteger := pBolConfig;
  DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Open;
end;

procedure GerarArquivo(pCaminho, pTipo, pGerencial, pSituacao: string; pDtInicial, pDtFinal: TDate; pConfig: Integer);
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

      //Criar arquivo
      UClassFinanceiroTekSystem.TXTCriarArquivo();

      //Abrir configuração
      UClassFinanceiroTekSystem.AbrirQueryListaConfigacao;

      //Gerar Cabecalho do arquivo
      UClassFinanceiroTekSystem.GerarArquivoCabecalho(vTipoArquivo);

      //Gerar Cabecalho do arquivo
      UClassFinanceiroTekSystem.GerarArquivoRecPgto(pTipo, pGerencial);

      //Fechar arquivo
      UClassFinanceiroTekSystem.TXTFecharArquivo();

      // Gravar Conf
      GravarConfigExportacao(DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_CAMINHO.AsString);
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

procedure GerarArquivoRecPgto(pTipo, pGerencial: string);
var
  vLinha, vPlano, vDocumento, vHistorico: string;
  vContador: Integer;
  vVlrRecebido, vValor: Currency;
begin
  if (pTipo = 'R') then
  begin
    //Abrir Query Notas Fiscais
    UClassFinanceiroTekSystem.AbrirQueryRecebidos(pSituacaoRec);
    try
      //Ler os dados da query
      if (DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.RecordCount > 0) then
      begin
        DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.First;
        while not(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOS.Eof) do
        begin
          // Conta caixa
          if (pSituacaoRec <> 'D') then
            vPlano := TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS.AsString, ' ', 30)
          else
            vPlano := TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_CONTA_DESCONTADAS.AsString, ' ', 30);

          vHistorico := TGlobal.GetInstance.PreencherEspacoEsquerda(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS_PADRAO.AsString, '0', 6);
          vDocumento := TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSREC_DOCUMENTO.AsString, 1, 12), ' ', 12);
          // Recebimentos
          vLinha := '000000' + //REDUZIDO DEBITO
                    vPlano + //NORMAL DEBIDO
                    '-00002' + //REDUZIDO CREDITO
                    TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_CONFIGURACAOETSC_DUPLICATAS_REC.AsString, ' ', 30) + //NORMAL CREDITO
                    TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSREC_VALOR.AsCurrency)), '0', 20) + //VALOR
                    vHistorico + //CODIGO DO HISTORICO PADRAO
                    vDocumento + //NUMERO DO DOCUMENTO
                    TGlobal.GetInstance.PreencherEspacoEsquerda(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_DT_PROCESSAMENTO.AsString, 1, 2), '0', 2) + //DIA DO LANCAMENTO
                    TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 255) + //COMPLEMENTO DO HISTORICO
                    TGlobal.GetInstance.PreencherEspacoDireita(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_CNPJ_CPF.AsString, ' ', 14) + //CNPJ
                    TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSCLI_RSOCIAL_NOME.AsString, 1, 50), ' ', 50);  //RAZAO SOCIAL
          //Criar linha
          UClassFinanceiroTekSystem.TXTEscreverLinhaArquivo(vLinha);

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
                        TGlobal.GetInstance.PreencherEspacoEsquerda(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_DT_PROCESSAMENTO.AsString, 1, 2), '0', 2) + //DIA DO LANCAMENTO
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
                        TGlobal.GetInstance.PreencherEspacoEsquerda(Copy(DMFinanceiroTekSystem.fdqryLISTA_RECEBIMENTOSBOLR_DT_PROCESSAMENTO.AsString, 1, 2), '0', 2) + //DIA DO LANCAMENTO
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

end.
