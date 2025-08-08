unit UClassInventarioTekSystem;

interface

  uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, System.StrUtils,
       System.IniFiles, System.SysUtils, Forms;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  procedure GerarArquivo(pCaminho, pTipo: string; pDtEstoque: TDate);
  procedure GravarConfigExportacao(pCaminho: string);
  procedure LerConfigExportacao();

  procedure AtualizarDadosGeracao();
  procedure TXTCriarArquivo();
  procedure TXTEscreverLinhaArquivo(pLinha: string);
  procedure TXTFecharArquivo();

  //Tirar caracter de uma string
  function DeleteChar(const Ch: Char; const S: string): string;

  procedure AbrirQueryEstoque(pTipo: string);
  procedure AbrirQueryProduto(pTipo: string);
  procedure AbrirQueryGrupo(pTipo: string);

  //Corpo do Arquivo
  procedure GerarArquivoCabecalho();
  procedure GerarArquivoEstoque(pTipo: string);
  procedure GerarArquivoProduto(pTipo: string);
  procedure GerarArquivoGrupo(pTipo: string);

  var
    QryAnterior, QryNovo: TFDQuery;
    ArqTxt: TextFile;
    vNomeArquivo: string;
    pDataEstoque: TDate;

implementation

uses UDMInventarioTekSystem, UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.Close;
  DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.Open();
end;

procedure FecharQueryLista;
begin
  DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.Close;
  if (DMInventarioTekSystem.fdtrnsInventarioTK.Active) then
    DMInventarioTekSystem.fdtrnsInventarioTK.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Close;
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.ParamByName('pets_id').AsInteger := pAbertura.pInteger01;
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vExporID, vExporNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vExporID   := DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_ID.AsString;
    vExporNome := 'DATA EXPORTAÇÃO: ' + DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_DATA_GERACAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.State in [dsEdit, dsInsert]) then
        DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMInventarioTekSystem.fdqryTB_INVENTARIO_TK;
      UClassAuditoria.AuditarQuery('TB_EXPORTACAO_TEK_SYSTEM', 'EXPORTAÇÃO INVENTÁRIO', vExporID, vExporNome, Acao, getNow, QryAnterior, QryNovo, DMInventarioTekSystem.fdtrnsInventarioTK, TGlobal.GetInstance.UsuId);
    end;
    if (DMInventarioTekSystem.fdtrnsInventarioTK.Active) then
      DMInventarioTekSystem.fdtrnsInventarioTK.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.State in [dsEdit]) then
      DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Cancel;
    if (DMInventarioTekSystem.fdtrnsInventarioTK.Active) then
      DMInventarioTekSystem.fdtrnsInventarioTK.Rollback;
  end;
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMInventarioTekSystem.fdtrnsInventarioTK.StartTransaction;
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Insert;

    // 3 - Buscar o ultimo sequencial
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_EMPRESA.AsInteger       := TGlobal.GetInstance.EmpId;
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_TIPO.AsString           := 'T';
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_ID.AsInteger            := TGlobal.GetInstance.proximoID('TB_EXPORTACAO_TEK_SYSTEM');
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_USUARIO.AsInteger       := TGlobal.GetInstance.UsuId;
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_ARQUIVO.AsString        := 'I';

    UClassInventarioTekSystem.LerConfigExportacao();
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMInventarioTekSystem.fdtrnsInventarioTK;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.SQL.Text;
    QryAnterior.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pets_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure GerarArquivo(pCaminho, pTipo: string; pDtEstoque: TDate);
var
  vLinha: string;
begin
  try
    //Alimenta os parametros
    pDataEstoque := pDtEstoque;
    //Recebe o caminho de criação do arquivo
    vNomeArquivo := (pCaminho + '\INVLIVRO_' + TGlobal.GetInstance.EmpCnpj + '_' + DeleteChar('/', DateToStr(pDtEstoque)) + '.LF');
    //Se exitir deleta
    if FileExists(vNomeArquivo) then
      DeleteFile(vNomeArquivo);
    //Criar arquivo
    UClassInventarioTekSystem.TXTCriarArquivo();
    //Gerar Cabecalho do arquivo
    UClassInventarioTekSystem.GerarArquivoCabecalho();
    //Gerar Estoque
    UClassInventarioTekSystem.GerarArquivoEstoque(pTipo);
    //Gerar Produto
    UClassInventarioTekSystem.GerarArquivoProduto(pTipo);
    //Gerar Fatores de conversão de unidades
    //Gerar Grupo
    UClassInventarioTekSystem.GerarArquivoGrupo(pTipo);
    //Fechar arquivo
    UClassInventarioTekSystem.TXTFecharArquivo();
    // Gravar Conf
    GravarConfigExportacao(DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_CAMINHO.AsString);
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao gerar o arquivo: ' + e.Message);
    end;
  end;
end;

procedure AtualizarDadosGeracao();
begin
  // Preencher Campos para gravar no BD
  if not(DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.State in [dsEdit, dsInsert]) then
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TK.Edit;
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_DATA_GERACAO.AsDateTime := getNow;
  DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_USUARIO.AsInteger       := TGlobal.GetInstance.UsuId;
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
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_CAMINHO.AsString := ArquivoINI.ReadString('CONTABILIDADE', 'Caminho', '');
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

procedure AbrirQueryEstoque(pTipo: string);
begin
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.Close;
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Clear;
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add(' select                           ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('     tb_prod_grupo.pgru_id,       ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('     tb_produto.prd_id,           ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('     tb_produto.prd_descricao,    ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('     tb_produto.prd_un_venda,     ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_inventario) ) as estoque_produto, ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('     tb_produto.prd_preco_custo,  ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('     tb_produto.prd_ncm           ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add(' from tb_produto                  ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add(' where                            ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    (                             ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa)  ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    and                                         ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       (tb_produto.prd_status <> ''I'')         ');

  if (pTipo <> 'T') then
  begin
    if (pTipo = 'N') then
    begin
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    and                                              ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       ((tb_produto.prd_tipo_produto = ''N'')        ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       (tb_produto.prd_tipo_produto = ''G'')         ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       (tb_produto.prd_tipo_produto = ''V'')         ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       (tb_produto.prd_tipo_produto = ''S''))        ');
    end
    else
    begin
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    and                                              ');
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipo) + ') ');
    end;
  end;

  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    and                                         ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('       ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_inventario) )  > 0) ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add('    )                             ');
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.SQL.Add(' order by tb_produto.prd_id       ');

  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.ParamByName('data_inventario').AsDate := pDataEstoque;
  DMInventarioTekSystem.fdqryLISTA_ESTOQUE.Open();
end;

procedure AbrirQueryProduto(pTipo: string);
begin
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.Close;
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Clear;
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add(' select                                       ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_id,                       ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_descricao,                ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_un_venda,                 ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,       ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_ipi_aliq,        ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_icms_cst,        ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,    ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_ncm,                      ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                    ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)              ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                       ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('      ) as prd_cod_barras                                                             ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add(' from tb_produto                                                                      ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add(' where                                            ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    (                                             ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa)    ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    and                                           ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       (tb_produto.prd_status <> ''I'')           ');

  if (pTipo <> 'T') then
  begin
    if (pTipo = 'N') then
    begin
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    and                                              ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       ((tb_produto.prd_tipo_produto = ''N'')        ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       (tb_produto.prd_tipo_produto = ''G'')         ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       (tb_produto.prd_tipo_produto = ''V'')         ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       (tb_produto.prd_tipo_produto = ''S''))        ');
    end
    else
    begin
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    and                                              ');
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipo) + ') ');
    end;
  end;

  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    and                                           ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('       ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_inventario) )  > 0) ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    )                                             ');
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.SQL.Add(' order by tb_produto.prd_id                       ');

  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.ParamByName('data_inventario').AsDate := pDataEstoque;
  DMInventarioTekSystem.fdqryLISTA_PRODUTOS.Open();
end;

procedure AbrirQueryGrupo(pTipo: string);
begin
  DMInventarioTekSystem.fdqryLISTA_GRUPO.Close;
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Clear;
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add(' select                               ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('     tb_prod_grupo.pgru_id,           ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('     tb_prod_grupo.pgru_descricao     ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add(' from tb_produto                      ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add(' where                                ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    (                                 ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa) ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    and                                        ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       (tb_produto.prd_status <> ''I'')        ');

  if (pTipo <> 'T') then
  begin
    if (pTipo = 'N') then
    begin
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    and                                              ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       ((tb_produto.prd_tipo_produto = ''N'')        ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       (tb_produto.prd_tipo_produto = ''G'')         ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       (tb_produto.prd_tipo_produto = ''V'')         ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    or                                               ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       (tb_produto.prd_tipo_produto = ''S''))        ');
    end
    else
    begin
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    and                                              ');
      DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipo) + ') ');
    end;
  end;

  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    and                                        ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('       ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_inventario) )  > 0) ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add('    )                                          ');
  DMInventarioTekSystem.fdqryLISTA_GRUPO.SQL.Add(' group by tb_prod_grupo.pgru_id, tb_prod_grupo.pgru_descricao ');


  DMInventarioTekSystem.fdqryLISTA_GRUPO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventarioTekSystem.fdqryLISTA_GRUPO.ParamByName('data_inventario').AsDate := pDataEstoque;
  DMInventarioTekSystem.fdqryLISTA_GRUPO.Open();
end;

procedure GerarArquivoCabecalho();
var
  vLinha: string;
begin
  vLinha := '00' +                           //Tipo de registro
            TGlobal.GetInstance.EmpCnpj +    //CNPJ da empresa
            DateToStr(pDataEstoque) +        //Data do estoque
            '02';                            //Versao do layout
  //Ciar linha
  UClassInventarioTekSystem.TXTEscreverLinhaArquivo(vLinha);
end;

procedure GerarArquivoEstoque(pTipo: string);
var
  vLinha: string;
begin
  //Abrir Query
  UClassInventarioTekSystem.AbrirQueryEstoque(pTipo);
  try
    //Ler os dados da query
    if (DMInventarioTekSystem.fdqryLISTA_ESTOQUE.RecordCount > 0) then
    begin
      DMInventarioTekSystem.fdqryLISTA_ESTOQUE.First;
      while not(DMInventarioTekSystem.fdqryLISTA_ESTOQUE.Eof) do
      begin
        vLinha := '01' +
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMInventarioTekSystem.fdqryLISTA_ESTOQUEPGRU_ID.AsString, '0', 6) +                       //Código do Grupo
                  TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_ESTOQUEPRD_ID.AsString, ' ', 35) +                       //Código do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMInventarioTekSystem.fdqryLISTA_ESTOQUEPRD_DESCRICAO.AsString, 1, 53), ' ', 53) +   //Descrição do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_ESTOQUEPRD_UN_VENDA.AsString, ' ', 3) +                  //Unidade
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.000', DMInventarioTekSystem.fdqryLISTA_ESTOQUEESTOQUE_PRODUTO.AsCurrency)), '0', 18) + //Quantidade do produto
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.0000', DMInventarioTekSystem.fdqryLISTA_ESTOQUEPRD_PRECO_CUSTO.AsCurrency)), '0', 18) +   //Valor Únitário
                  '1' +                                                                                                                                //Indicador de propriedade
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) +                                                                           //CNPJ do possuidor do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) +                                                                           //IE do possuidor do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.EstSigla, ' ', 2) +                                                   //UF do possuidor do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_ESTOQUEPRD_NCM.AsString, ' ', 8) +                       //Codigo NCM do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMInventarioTekSystem.fdqryLISTA_ESTOQUEPRD_DESCRICAO.AsString, 1, 255), ' ', 255);  //Descrição do produto
        //Ciar linha
        UClassInventarioTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMInventarioTekSystem.fdqryLISTA_ESTOQUE.Next;
      end;
    end;
  finally
    //Fechar Query
    DMInventarioTekSystem.fdqryLISTA_ESTOQUE.Close;
  end;
end;

procedure GerarArquivoProduto(pTipo: string);
var
  vLinha: string;
begin
  //Abrir Query
  UClassInventarioTekSystem.AbrirQueryProduto(pTipo);
  try
    //Ler os dados da query
    if (DMInventarioTekSystem.fdqryLISTA_PRODUTOS.RecordCount > 0) then
    begin
      DMInventarioTekSystem.fdqryLISTA_PRODUTOS.First;
      while not(DMInventarioTekSystem.fdqryLISTA_PRODUTOS.Eof) do
      begin
        vLinha := '02' +
                  TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_ID.AsString, ' ', 35) +                       //Código do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_DESCRICAO.AsString, 1, 53), ' ', 53) +   //Descrição do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_UN_VENDA.AsString, ' ', 3) +                  //Unidade
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) +                 //Código NBM
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 5) +                  //CFOP
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRDT_ICMS_ALIQ.AsCurrency)), '0', 5) + //Aliquota interna do ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRDT_IPI_ALIQ.AsCurrency)), '0', 5) +  //Aliquota do IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRDT_ICMS_CST.AsString, '0', 3) +                 //CST ICMS
                  TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRDT_TIPO_PRODUTO.AsString, ' ', 2) +             //Código de tipo do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_NCM.AsString, ' ', 8) +                       //Código NCM
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 3) +                 //Código EX, conforme IPI
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_NCM.AsString, 1, 2), ' ', 2) +          //Código do genero do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) +                  //Código do serviço
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) +                 //Código do combustivel
                  IfThen(Length(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_COD_BARRAS.AsString) < 8, TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 30), TGlobal.GetInstance.PreencherEspacoDireita(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_COD_BARRAS.AsString, ' ', 30)) + //Código de barras
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMInventarioTekSystem.fdqryLISTA_PRODUTOSPRD_DESCRICAO.AsString, 1, 255), ' ', 255);  //Descrição do produto
        //Ciar linha
        UClassInventarioTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMInventarioTekSystem.fdqryLISTA_PRODUTOS.Next;
      end;
    end;
  finally
    //Fechar Query
    DMInventarioTekSystem.fdqryLISTA_PRODUTOS.Close;
  end;
end;

procedure GerarArquivoGrupo(pTipo: string);
var
  vLinha: string;
begin
  //Abrir Query
  UClassInventarioTekSystem.AbrirQueryGrupo(pTipo);
  try
    //Ler os dados da query
    if (DMInventarioTekSystem.fdqryLISTA_GRUPO.RecordCount > 0) then
    begin
      DMInventarioTekSystem.fdqryLISTA_GRUPO.First;
      while not(DMInventarioTekSystem.fdqryLISTA_GRUPO.Eof) do
      begin
        vLinha := '04' +
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMInventarioTekSystem.fdqryLISTA_GRUPOPGRU_ID.AsString, '0', 6) +                      //Código do Grupo
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMInventarioTekSystem.fdqryLISTA_GRUPOPGRU_DESCRICAO.AsString, 1, 30), ' ', 30); //Descrição do Grupo
        //Ciar linha
        UClassInventarioTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMInventarioTekSystem.fdqryLISTA_GRUPO.Next;
      end;
    end;
  finally
    //Fechar Query
    DMInventarioTekSystem.fdqryLISTA_GRUPO.Close;
  end;
end;

end.
