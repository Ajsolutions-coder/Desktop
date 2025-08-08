unit UClassBuscaPreco;

interface

  uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.IniFiles,
       System.StrUtils, Forms;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  procedure GerarArquivo(pCaminho: string);
  procedure GerarArquivoExportacao();
  procedure TXTCriarArquivo();
  procedure TXTEscreverLinhaArquivo(pLinha: string);
  procedure TXTFecharArquivo();

  procedure GravarConfigBuscaPreco(pCaminho: string);
  procedure LerConfigBuscaPreco();

  var
    QryAnterior, QryNovo: TFDQuery;
    ArqTxt: TextFile;
    vNomeArquivo: string;

implementation

uses UDMBuscaPreco, UClassAuditoria, UManBuscaPreco;

procedure AbrirQueryLista;
begin
  DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.Close;
  DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.ParamByName('cbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.Open();
end;

procedure FecharQueryLista;
begin
  DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.Close;
  if (DMBuscaPreco.fdtrnsBuscaPreco.Active) then
    DMBuscaPreco.fdtrnsBuscaPreco.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMBuscaPreco.fdqryTB_BUSCA_PRECO.Close;
  DMBuscaPreco.fdqryTB_BUSCA_PRECO.ParamByName('cbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBuscaPreco.fdqryTB_BUSCA_PRECO.ParamByName('cbp_id').AsInteger := pAbertura.pInteger01;
  DMBuscaPreco.fdqryTB_BUSCA_PRECO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vExporID, vExporNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vExporID   := DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_ID.AsString;
    vExporNome := 'DATA EXPORTAÇÃO: ' + DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_DT_LANCAMENTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMBuscaPreco.fdqryTB_BUSCA_PRECO.State in [dsEdit, dsInsert]) then
        DMBuscaPreco.fdqryTB_BUSCA_PRECO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMBuscaPreco.fdqryTB_BUSCA_PRECO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMBuscaPreco.fdqryTB_BUSCA_PRECO;
      UClassAuditoria.AuditarQuery('TB_BUSCA_PRECO', 'EXPORTAÇÃO BUSCA PREÇO', vExporID, vExporNome, Acao, getNow, QryAnterior, QryNovo, DMBuscaPreco.fdtrnsBuscaPreco, TGlobal.GetInstance.UsuId);
    end;
    if (DMBuscaPreco.fdtrnsBuscaPreco.Active) then
      DMBuscaPreco.fdtrnsBuscaPreco.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMBuscaPreco.fdqryTB_BUSCA_PRECO.State in [dsEdit]) then
      DMBuscaPreco.fdqryTB_BUSCA_PRECO.Cancel;
    if (DMBuscaPreco.fdtrnsBuscaPreco.Active) then
      DMBuscaPreco.fdtrnsBuscaPreco.Rollback;
  end;
  DMBuscaPreco.fdqryTB_BUSCA_PRECO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBuscaPreco.fdtrnsBuscaPreco.StartTransaction;
  DMBuscaPreco.fdqryTB_BUSCA_PRECO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBuscaPreco.fdqryTB_BUSCA_PRECO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_CARGA_BUSCA_PRECO');
    DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_DT_EMISSAO.AsDateTime := getDate;
    DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_DT_LANCAMENTO.AsDateTime := getNow;
    DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    UClassBuscaPreco.LerConfigBuscaPreco();
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBuscaPreco.fdqryTB_BUSCA_PRECO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryListaProdutos;
begin
  DMBuscaPreco.fdqryLISTA_PRODUTO.Close;
  DMBuscaPreco.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBuscaPreco.fdqryLISTA_PRODUTO.Open();
end;

procedure GerarArquivo(pCaminho: string);
  procedure AbrirQueryProdutos();
  begin
    DMBuscaPreco.fdqryLISTA_PRODUTO.Close;
    DMBuscaPreco.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMBuscaPreco.fdqryLISTA_PRODUTO.Open;
  end;
begin
  // adição dos itens que serão gerados no arquivo
  AbrirQueryProdutos;
  //Recebe o caminho de criação do arquivo
  vNomeArquivo := (pCaminho + '\PRICETAB.TXT');
  //Se exitir deleta
  if FileExists(vNomeArquivo) then
    DeleteFile(vNomeArquivo);
  //Criar arquivo
  UClassBuscaPreco.TXTCriarArquivo();
  //Gerar Cabecalho do arquivo
  UClassBuscaPreco.GerarArquivoExportacao();
  //Fechar arquivo
  UClassBuscaPreco.TXTFecharArquivo();
end;

procedure GerarArquivoExportacao();
var
  vLinha: string;
begin
  DMBuscaPreco.fdqryLISTA_PRODUTO.First;
  while not(DMBuscaPreco.fdqryLISTA_PRODUTO.Eof) do
  begin
    // Andrea solicitou que fosse mostrado o Estoque. Como temos apenas 2 linhas no busca preços, mostro o Estoque antes da Descrição do produto e na outra linha o preço normalmente.
    vLinha := IfThen(DMBuscaPreco.fdqryLISTA_PRODUTOPRD_COD_BARRAS.AsString <> EmptyStr, DMBuscaPreco.fdqryLISTA_PRODUTOPRD_COD_BARRAS.AsString, DMBuscaPreco.fdqryLISTA_PRODUTOPRD_ID.AsString) +
              '|' + '[' + DMBuscaPreco.fdqryLISTA_PRODUTOPRD_ESTOQUE.AsString + '] - ' + Copy(DMBuscaPreco.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString, 1, 40) +
              '|' + FormatCurr('###0.00', DMBuscaPreco.fdqryLISTA_PRODUTOPRD_PRECO_VENDA.AsCurrency) + '|';
//    vLinha := IfThen(DMBuscaPreco.fdqryLISTA_PRODUTOPRD_COD_BARRAS.AsString <> EmptyStr, DMBuscaPreco.fdqryLISTA_PRODUTOPRD_COD_BARRAS.AsString, DMBuscaPreco.fdqryLISTA_PRODUTOPRD_ID.AsString) +
//              '|' + Copy(DMBuscaPreco.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString, 1, 40) +
//              '|' + FormatCurr('###0.00', DMBuscaPreco.fdqryLISTA_PRODUTOPRD_PRECO_VENDA.AsCurrency) +
//              '|';
    TXTEscreverLinhaArquivo(vLinha);
    frmManBuscaPreco.ProgressBar.Position := frmManBuscaPreco.ProgressBar.Position + 1;
    frmManBuscaPreco.ProgressBar.Refresh;
    DMBuscaPreco.fdqryLISTA_PRODUTO.Next;
  end;
  DMBuscaPreco.fdqryLISTA_PRODUTO.Close;
  // Gravar Conf
  GravarConfigBuscaPreco(DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_CAMINHO_ARQUIVO.AsString);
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

procedure GravarConfigBuscaPreco(pCaminho: string);
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('BUSCA PRECO', 'Caminho', pCaminho);
    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Busca Preçoola: ' + e.Message);
    end;
  end;
end;

procedure LerConfigBuscaPreco();
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_CAMINHO_ARQUIVO.AsString := ArquivoINI.ReadString('BUSCA PRECO', 'Caminho', '');
  finally
    ArquivoINI.Free;
  end;
end;

end.
