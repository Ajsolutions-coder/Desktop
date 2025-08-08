unit UClassExportaProdutoTXT;

interface
uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, ComObj, Clipbrd;

Type
  TExportaProdutoTXT = Class
  Protected
    FPtxt_empresa : Integer;
    FPtxt_id      : Integer;
    FPtxt_usuario : Integer;
    FPtxt_emissao : TDate;
    FPtxt_hora    : TTime;
  Published
    property Ptxt_empresa : Integer read FPtxt_empresa write FPtxt_empresa;
    property Ptxt_id      : Integer read FPtxt_id      write FPtxt_id;
    property Ptxt_usuario : Integer read FPtxt_usuario write FPtxt_usuario;
    property Ptxt_emissao : TDate   read FPtxt_emissao write FPtxt_emissao;
    property Ptxt_hora    : TTime   read FPtxt_hora    write FPtxt_hora;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosExportaProdutoTXT(pExportaProdutoTXT: Integer): TExportaProdutoTXT;

  procedure MontandoArquivoTXT(CaminhoArq : string);

  procedure MontandoArquivoExcel(CaminhoArquivo : string);

  // Exportar
  //procedure ExportarExportaProdutoTXTEmpresasHeranca();
  //procedure ExcluirExportaProdutoTXTEmpresaHeranca();

  var
  // Querys para Lançar a Auditoria
  QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro,
  UDMExportaProdutoTXT, UClassProduto, UClassCidade, UManExportaProdutoTXT;

procedure AbrirQueryLista;
begin
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.Close();
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.ParamByName('Ptxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.Open();
end;

procedure FecharQueryLista;
begin
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.Close;
  if (DMExportaProdutoTXT.fdtrnsExportaProdutoTXT.Active) then
    DMExportaProdutoTXT.fdtrnsExportaProdutoTXT.Commit;
end;
procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT);
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.SQL.Clear;
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.SQL.Add(SqlPadrao);

  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.SQL.Add(' where (tb_exporta_Produto_txt.Ptxt_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.SQL.Add(' order by tb_exporta_Produto_txt.Ptxt_id');
  DMExportaProdutoTXT.fdqryLISTA_ExportaProdutoTXT.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Close;
  DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.ParamByName('Ptxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.ParamByName('Ptxt_id').AsInteger := pAbertura.pInteger01;
  DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vExportaProdutoTXTID, vExportaProdutoTXTUsuario: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vExportaProdutoTXTID := DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXTPtxt_ID.AsString;
    vExportaProdutoTXTUsuario := DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXTPtxt_USUARIO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.State in [dsEdit, dsInsert]) then
        DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Post;

      // Exportar grupo para empresas que herdam dessa
      //if (Acao = 'I') or (Acao = 'A') then
      //  UClassExportaProdutoTXT.ExportarExportaProdutoTXTEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      //UClassExportaProdutoTXT.ExcluirExportaProdutoTXTEmpresaHeranca();
      //DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT;
      UClassAuditoria.AuditarQuery('TB_EXPORTA_Produto_TXT', 'EXPORTA ProdutoS TXT', vExportaProdutoTXTID, vExportaProdutoTXTUsuario, Acao, getNow, QryAnterior, QryNovo, DMExportaProdutoTXT.fdtrnsExportaProdutoTXT, TGlobal.GetInstance.UsuId);
    end;
    if (DMExportaProdutoTXT.fdtrnsExportaProdutoTXT.Active) then
      DMExportaProdutoTXT.fdtrnsExportaProdutoTXT.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.State in [dsEdit, dsInsert]) then
      DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Cancel;
    if (DMExportaProdutoTXT.fdtrnsExportaProdutoTXT.Active) then
      DMExportaProdutoTXT.fdtrnsExportaProdutoTXT.Rollback;
  end;
  DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMExportaProdutoTXT.fdtrnsExportaProdutoTXT.StartTransaction;
  DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Insert;

    // 3 - Buscar o ultimo sequencial
    DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXTPtxt_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXTPtxt_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_EXPORTA_Produto_TXT');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMExportaProdutoTXT.fdtrnsExportaProdutoTXT;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT.SQL.Text;
    QryAnterior.ParamByName('Ptxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('Ptxt_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosExportaProdutoTXT(pExportaProdutoTXT: Integer): TExportaProdutoTXT;
var
  Query: TFDQuery;
  vExportaProdutoTXT: TExportaProdutoTXT;
begin
  vExportaProdutoTXT := TExportaProdutoTXT.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMExportaProdutoTXT.fdtrnsExportaProdutoTXT;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_exporta_Produto_txt.Ptxt_id,                                ');
    Query.SQL.Add('    tb_exporta_Produto_txt.Ptxt_usuario                          ');
    Query.SQL.Add('from tb_exporta_Produto_txt                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_exporta_Produto_txt.Ptxt_empresa  = :Ptxt_empresa)       ');
    Query.SQL.Add('   and (tb_exporta_Produto_txt.Ptxt_id = :Ptxt_id)                 ');
    Query.ParamByName('Ptxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('Ptxt_id').AsInteger      := pExportaProdutoTXT;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vExportaProdutoTXT.Ptxt_id      := Query.FieldByName('Ptxt_id').AsInteger;
      vExportaProdutoTXT.Ptxt_usuario := Query.FieldByName('Ptxt_usuario').AsInteger;
    end
    else
      vExportaProdutoTXT.Ptxt_id      := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vExportaProdutoTXT;
end;

procedure ExportarGrupoEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMExportaProdutoTXT.fdtrnsExportaProdutoTXT;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into tb_exporta_Produto_txt (Ptxt_EMPRESA, Ptxt_ID, Ptxt_DESCRICAO)   ');
    Query.SQL.Add('                             values (:Ptxt_EMPRESA, :Ptxt_ID, :Ptxt_DESCRICAO) ');
    Query.SQL.Add(' matching (Ptxt_EMPRESA, Ptxt_ID)                                              ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXT, 'Ptxt_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirGrupoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMExportaProdutoTXT.fdtrnsExportaProdutoTXT;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from tb_exporta_Produto_txt               ');
    Query.SQL.Add(' where (Ptxt_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (Ptxt_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMExportaProdutoTXT.fdqryTB_EXPORTA_Produto_TXTPtxt_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;


procedure MontandoArquivoTXT(CaminhoArq : string);
var
  qryProduto : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objCidade  : TCidade;
  // para usar no TXT
  CaminhoArqTXT : string;
  VarTXT : TextFile;

  vProCod        : string;
  vProNome       : string;
  vProIdFornec   : string;
  vProFornec     : string;
  vProVenda      : string;
  vProUnVenda    : string;
  vProUnCompra   : string;
  vProCxMaster   : string;
  VProPesoLiq    : string;
  vProPesoBru    : string;
  vProMetro3     : string;
  vDisponivel    : string;
  vEstoque       : integer;

begin

  CaminhoArqTXT := (CaminhoArq + '\Produto.txt');      //Coloque o endereço a ser salvo
  AssignFile(VarTXT, CaminhoArqTXT);

  Rewrite(VarTXT);

  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMBase.fdconBase;
  qryProduto.Transaction := DMExportaProdutoTXT.fdtrnsExportaProdutoTXT;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryProduto;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto := TProduto.Create;

  with qryProduto do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                                                  ');
    SQL.Add(' tb_Produto.prd_empresa,                                                                 ');
    SQL.Add(' tb_produto.prd_id,                                                                      ');
    SQL.Add(' tb_produto.prd_descricao,                                                               ');
    SQL.Add(' tb_produto.prd_grupo,                                                                   ');
    SQL.Add(' tb_prod_grupo.pgru_id,                                                                  ');
    SQL.Add(' tb_prod_grupo.pgru_descricao,                                                           ');
    SQL.Add(' tb_produto.prd_preco_venda,                                                             ');
    SQL.Add(' tb_produto.prd_un_venda,                                                                ');
    SQL.Add(' tb_produto.prd_un_compra,                                                               ');
    SQL.Add(' tb_produto.prd_qtde_caixa,                                                              ');
    SQL.Add(' tb_produto.prd_peso_liquido,                                                            ');
    SQL.Add(' tb_produto.prd_peso_bruto,                                                              ');
    SQL.Add(' tb_produto.prd_metragem_cubica,                                                         ');
    SQL.Add(' tb_produto.prd_caixa_master,                                                            ');
    SQL.Add(' tb_produto.prd_estoque as estoque_real,                                                 ');
    SQL.Add(' tb_produto.prd_estoque_nf as estoque_fiscal                                             ');
    SQL.Add(' from tb_produto                                                                         ');
    SQL.Add(' left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)  ');
    SQL.Add(' where                                                                                   ');
    SQL.Add(' (                                                                                       ');
    SQL.Add(' (tb_Produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                  ');
    SQL.Add(' and                                                                                     ');
    SQL.Add(' (tb_Produto.prd_status <> ''I'')                                                        ');
        SQL.Add(' and                                                                                 ');
    SQL.Add(' (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                          ');
    SQL.Add(' )                                                                                       ');
    SQL.Add(' order by tb_Produto.prd_id                                                              ');
    Open;
  end;

//  Vou inibir, pois, quando mando automaticamente (pelo F12 do cadastro), dá erro aqui.
//  with FrmManExportaProdutoTXT do
//  begin
//    gridExportaProdutoTXT.DataSource := nil;
//    gridExportaProdutoTXT.Columns.Clear;
//    qryProduto.DisableControls;
//    gridExportaProdutoTXT.DataSource := dtsProduto;
//    qryProduto.EnableControls;
//    //lblImportandoChipII.Caption := lblImportandoChipII.Caption + 'Importando';
//  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    with objProduto do
    begin
      vProcod      := qryProduto.FieldByName('prd_id').AsString;
      vProNome     := qryProduto.FieldByName('prd_descricao').AsString;
      vProIdFornec := qryProduto.FieldByName('prd_grupo').AsString;
      vProFornec   := qryProduto.FieldByName('pgru_descricao').AsString;
      vProVenda    := qryProduto.FieldByName('prd_preco_venda').AsString;
      vProUnVenda  := qryProduto.FieldByName('prd_un_venda').AsString;
      vProUnCompra := qryProduto.FieldByName('prd_un_compra').AsString;
      vProCxMaster := qryProduto.FieldByName('prd_caixa_master').AsString;
      VProPesoLiq  := qryProduto.FieldByName('prd_peso_liquido').AsString;
      vProPesoBru  := qryProduto.FieldByName('prd_peso_bruto').AsString;
      vProMetro3   := qryProduto.FieldByName('prd_metragem_cubica').AsString;
      vEstoque     := qryProduto.FieldByName('estoque_real').AsInteger;
      if (vEstoque > 0) then
        begin
          vDisponivel := 'S';
        end
      else
        begin
          vDisponivel := 'N';
        end;
    end;

    Writeln(VarTXT, vProCod + '|' + vProNome + '|' + vProIdFornec + '|' + vProFornec + '|' + vProVenda + '|' + vProUnVenda + '|' + vProUnCompra + '|' + vProCxMaster + '|' + VProPesoLiq + '|' + vProPesoBru + '|' + vProMetro3 + '|' + vDisponivel); // escreve no arquivo e desce uma linha

    qryProduto.Next
  end;

  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objCidade);

  Closefile(VarTXT); //fecha o handle de arquivo
end;


procedure MontandoArquivoExcel(CaminhoArquivo : string);
var
  qryProduto : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objCidade  : TCidade;
  // para usar no TXT
  CaminhoArqExcel : string;
  VarTXT : TextFile;

  vProCod        : string;
  vProNome       : string;
  vProIdFornec   : string;
  vProFornec     : string;
  vProVenda      : string;
  vProUnVenda    : string;
  vProUnCompra   : string;
  vProCxMaster   : string;
  VProPesoLiq    : string;
  vProPesoBru    : string;
  vProMetro3     : string;
  vDisponivel    : string;
  vEstoque       : integer;

  objExcel,Sheet,Chart,s : Variant;
  cTitulo                : string;
  i                      : integer;

begin

  // Se existir o arquivo deleto
  if FileExists(GetCurrentDir + '\Produtos.xls') then
    DeleteFile(GetCurrentDir + '\Produtos.xls');

  //OBS: Voce deve usar a Clausula ComObj no USES para usar o EXCEL
  // Utilize também a Clausula Clipbrd pois neste exemplo faremos uso da memória

  // Cria uma instancia para utilizar o Excel
  cTitulo          := 'Planilha de Produtos';
  objExcel         := CreateOleObject('Excel.Application');
  objExcel.Visible := True;
  objExcel.Caption := cTitulo;

  // Adiciona planilha(sheet)
  objExcel.Workbooks.Add;
  objExcel.Workbooks[1].Sheets.Add;
  objExcel.Workbooks[1].WorkSheets[1].Name := cTitulo;
  Sheet                                    := objExcel.Workbooks[1].WorkSheets[cTitulo];

  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMBase.fdconBase;
  qryProduto.Transaction := DMExportaProdutoTXT.fdtrnsExportaProdutoTXT;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryProduto;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto := TProduto.Create;

  with qryProduto do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                                                  ');
    SQL.Add(' tb_Produto.prd_empresa,                                                                 ');
    SQL.Add(' tb_produto.prd_id,                                                                      ');
    SQL.Add(' tb_produto.prd_descricao,                                                               ');
    SQL.Add(' tb_produto.prd_grupo,                                                                   ');
    SQL.Add(' tb_produto.prd_preco_venda,                                                             ');
    SQL.Add(' tb_produto.prd_un_venda,                                                                ');
    SQL.Add(' tb_produto.prd_un_compra,                                                               ');
    SQL.Add(' tb_produto.prd_qtde_caixa,                                                              ');
    SQL.Add(' tb_produto.prd_peso_liquido,                                                            ');
    SQL.Add(' tb_produto.prd_peso_bruto,                                                              ');
    SQL.Add(' tb_produto.prd_metragem_cubica,                                                         ');
    SQL.Add(' tb_produto.prd_caixa_master,                                                            ');
    SQL.Add(' tb_produto.prd_estoque as estoque_real,                                                 ');
    SQL.Add(' tb_produto.prd_estoque_nf as estoque_fiscal                                             ');
    SQL.Add(' from tb_produto                                                                         ');
    SQL.Add(' where                                                                                   ');
    SQL.Add(' (                                                                                       ');
    SQL.Add(' (tb_Produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                  ');
    SQL.Add(' and                                                                                     ');
    SQL.Add(' (tb_Produto.prd_status <> ''I'')                                                        ');
    SQL.Add(' )                                                                                       ');
    SQL.Add(' order by tb_Produto.prd_id                                                              ');
    Open;
  end;

  i := 0;

  qryProduto.First;

  while not qryProduto.Eof do begin
    with objProduto do begin
      i := i + 1;
      if (i = 1) then     // para elaborar a linha do cabeçalho
      begin
        Sheet.Range['A1'] := 'CÓDIGO';
        Sheet.Range['B1'] := 'DESCRIÇÃO PRODUTO';
        Sheet.Range['C1'] := 'FORNECEDOR';
        Sheet.Range['D1'] := 'PREÇO VENDA';
        Sheet.Range['E1'] := 'PREÇO VENDA';
        Sheet.Range['F1'] := 'UN VENDA';
        Sheet.Range['G1'] := 'UN COMPRA';
        Sheet.Range['H1'] := 'CX MASTER';
        Sheet.Range['I1'] := 'PESO LIQUIDO';
        Sheet.Range['J1'] := 'PESO BRUTO';
        Sheet.Range['K1'] := 'ESTOQUE';
        Sheet.Range['L1'] := 'STATUS';
        i := i + 1;     // pulando para linha nº 2 e não atrapalhar o cabeçalho
      end;

        vProcod      := qryProduto.FieldByName('prd_id').AsString;
        vProNome     := qryProduto.FieldByName('prd_descricao').AsString;
        vProIdFornec := qryProduto.FieldByName('prd_grupo').AsString;
        vProVenda    := qryProduto.FieldByName('prd_preco_venda').AsString;
        vProUnVenda  := qryProduto.FieldByName('prd_un_venda').AsString;
        vProUnCompra := qryProduto.FieldByName('prd_un_compra').AsString;
        vProCxMaster := qryProduto.FieldByName('prd_caixa_master').AsString;
        VProPesoLiq  := qryProduto.FieldByName('prd_peso_liquido').AsString;
        vProPesoBru  := qryProduto.FieldByName('prd_peso_bruto').AsString;
        vProMetro3   := qryProduto.FieldByName('prd_metragem_cubica').AsString;
        vEstoque     := qryProduto.FieldByName('estoque_real').AsInteger;
        if (vEstoque > 0) then
        begin
          vDisponivel := 'S';
        end
        else
        begin
          vDisponivel := 'N';
        end;

        Sheet.Cells[i,1] := vProcod;
        Sheet.Cells[i,2] := vProNome;
        Sheet.Cells[i,3] := vProIdFornec;
        Sheet.Cells[i,4] := vEstoque;
        Sheet.Cells[i,5] := vProVenda;
        Sheet.Cells[i,6] := vProUnVenda;
        Sheet.Cells[i,7] := vProUnCompra;
        Sheet.Cells[i,8] := vProCxMaster;
        Sheet.Cells[i,9] := VProPesoLiq;
        Sheet.Cells[i,10] := vProPesoBru;
        Sheet.Cells[i,11] := vProMetro3;
        Sheet.Cells[i,12] := vDisponivel;

      qryProduto.Next

    end;
  end;

  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objCidade);

  // Sheet.PrintPreview; - abre a tela de visualização do Excel
  // Sheet.PrintOut;     - imprime na impressora padrão do Windows

  Sheet.SaveAs(GetCurrentDir + '\Produtos.xls');   // SaveAs - salva automáticamente o arquivo gerado

end;

end.
