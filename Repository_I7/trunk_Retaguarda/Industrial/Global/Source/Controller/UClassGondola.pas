unit UClassGondola;

interface

uses Winapi.ShellAPI, UDMGondola, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, ACBrETQ, ACBrDevice, System.IniFiles, Forms, ACBrETQClass, Winapi.Windows, WinSpool;

type

  TGondola = Class
  Protected
    FGdlProduto      : Integer;
    FGdlValor        : Currency;
    FGdlUN           : String;
    FGdlCodigoBarras : String;
    FGdlQuantidade  : Integer;
    FGdlUsuario     : Integer;
    FGdlSelecionado : string;
    FGdlDescricao   : string;

  Published
    property GdlProduto     :   Integer   read FGdlProduto      write FGdlProduto        ;
    property GdlValor       :   Currency  read FGdlValor        write FGdlValor        ;
    property GdlUN          :   string    read FGdlUN           write FGdlUN        ;
    property GdlCodigoBarras:   string    read FGdlCodigoBarras write FGdlCodigoBarras        ;
    property GdlQuantidade  :   Integer   read FGdlQuantidade   write FGdlQuantidade     ;
    property GdlUsuario     :   Integer   read FGdlUsuario      write FGdlUsuario        ;
    property GdlSelecionado :   string    read FGdlSelecionado  write FGdlSelecionado    ;
    property GdlDescricao   :   string    read FGdlDescricao    write FGdlDescricao      ;
  End;

  TGondolaConf = record
    Modelo           : Integer;
    Porta            : string;
    LimparMemoria    : Boolean;
    DPI              : Integer;
    Temperatura      : Integer;
    Avanco           : Integer;
    TipoImpressao    : Integer;
    TipoEtiqueta     : Integer;
//    Copias           : Integer;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQueryDadosEmpresa();

  procedure AbrirQueryRelatorio();
  procedure FecharQueryRelatorio();
  procedure ExcluirProdutosGondolaSelecionados();
  procedure IncluirGondola(pGondola: TGondola);

  // Acbr Gondola
  procedure AbrirQueryEtiquetaGondola();
  procedure FecharQueryEtiquetaGondola();
  procedure AbrirQueryEtiquetaGondolaPromocaoQtde(pProduto: Integer);
  procedure AtivarACBrETQ(pGondola: TGondolaConf);
  procedure ImprimirGondolaSimples(pGondola: TGondolaConf);
  procedure ImprimirGondolaSimples76x30(pGondola: TGondolaConf);
  procedure ImprimirGondolaSimples90x50(pGondola: TGondolaConf);
  procedure ImprimirGondolaSimples105x29(pGondola: TGondolaConf);
  procedure ImprimirGondola3Colunas(pGondola: TGondolaConf);
  procedure ImprimirEtiquetaBalanca(pGondola: TGondolaConf);

  procedure SemiJoiasColunaUnica(pGondola: TGondolaConf);
  procedure SemiJoiasColunaDupla(pGondola: TGondolaConf);
  procedure SemiJoiasColunaTripla(pGondola: TGondolaConf);
  procedure SemiJoias_1Col_5Prazo(pGondola: TGondolaConf);
  procedure SemiJoias_3Col_5Prazo(pGondola: TGondolaConf; pTipoSemiJoias: Boolean = True);
  procedure ImprimirGondolaSimples110x30PrecoKg(pGondola: TGondolaConf);

  procedure ConfigurarGondola(pGondola: TGondolaConf);
  function RetornarConfGondola(): TGondolaConf;
  procedure ImprimirGondolaZebra(pEtiqueta: String);

  procedure GravarDados2Colunas30x50(pDesc1, pDesc2, pBarra1, pBarra2, pPreco1, pPreco2: string);
  procedure GravarDadosZebra3Colunas(pDesc1, pDesc2, pDesc3, pBarra1, pBarra2, pBarra3: string);
  procedure GravarDadosZebra3ColunasPreco(pDesc1, pDesc2, pDesc3, pPreco1, pPreco2, pPreco3: string);
  procedure GravarDadosSemiJoias(vReferencia, vLoja, vAtacado, vPrecos, vShop: string);

  procedure ImprimirGondolaZebra100x40();
  procedure ImprimirGondola_2colunas_30x50();
  procedure ImprimirGondolaZebra3Colunas();
  procedure ImprimirGondolaZebra3ColunasPreco();
  procedure ImprimirGondolaZebraMod2();
  procedure ImprimirEtiqDescriBarrasMaior();
  procedure ImprimirEtiqDescriBarrasMenor();
  procedure ImprimirGondolaZebra3ColunasPreco35x24();
  procedure ImprimirGondola_Preco_Promocao(pTipo: string = '');

  procedure AbrirQueryComposicaoProduto(pProduto: integer);

  function RetornarPrecoProduto(pProdutoId: Integer): Currency;

  procedure ImprimirGondolaZebra110X30PrecoKg(pEtiqueta : String);
  procedure ImprimirGondola60x100(pEtiqueta : String);
  procedure ImprimirGondola38x25;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassProduto;

procedure AbrirQueryLista;
begin
  DMGondola.fdqryLISTA_GONDOLA.Close;
  DMGondola.fdqryLISTA_GONDOLA.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryLISTA_GONDOLA.Open();
end;

procedure FecharQueryLista;
begin
  DMGondola.fdqryLISTA_GONDOLA.Close;
  if (DMGondola.fdtrnsGondola.Active) then
    DMGondola.fdtrnsGondola.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin

  DMGondola.fdqryLISTA_GONDOLA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMGondola.fdqryLISTA_GONDOLA);
  DMGondola.fdqryLISTA_GONDOLA.SQL.Clear;
  DMGondola.fdqryLISTA_GONDOLA.SQL.Add(SqlPadrao);
  DMGondola.fdqryLISTA_GONDOLA.SQL.Add(' where ( tb_gondola.gdl_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMGondola.fdqryLISTA_GONDOLA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMGondola.fdqryLISTA_GONDOLA.SQL.Add(' order by tb_produto.prd_descricao');
  DMGondola.fdqryLISTA_GONDOLA.Open();

end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMGondola.fdtrnsGondola.StartTransaction;
  DMGondola.fdqryTB_GONDOLA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMGondola.fdqryTB_GONDOLA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMGondola.fdqryTB_GONDOLAGDL_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMGondola.fdqryTB_GONDOLAGDL_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_GONDOLA');
    DMGondola.fdqryTB_GONDOLAGDL_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMGondola.fdqryTB_GONDOLAGDL_QUANTIDADE.AsInteger := 1;
    DMGondola.fdqryTB_GONDOLAGDL_SELECIONADO.AsString := 'S';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMGondola.fdtrnsGondola;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMGondola.fdqryTB_GONDOLA.SQL.Text;
    QryAnterior.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('gdl_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMGondola.fdqryTB_GONDOLA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMGondola.fdqryTB_GONDOLA.Close;
  DMGondola.fdqryTB_GONDOLA.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryTB_GONDOLA.ParamByName('gdl_id').AsInteger := pAbertura.pInteger01;
  DMGondola.fdqryTB_GONDOLA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGraID, vGraDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGraID := DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMGondola.fdqryTB_GONDOLA.State in [dsEdit, dsInsert]) then
        DMGondola.fdqryTB_GONDOLA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMGondola.fdqryTB_GONDOLA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMGondola.fdqryTB_GONDOLA;
      UClassAuditoria.AuditarQuery('TB_GONDOLA', 'GONDOLA DE PRODUTOS', vGraID, vGraDesc, Acao, getNow, QryAnterior, QryNovo, DMGondola.fdtrnsGondola, TGlobal.GetInstance.UsuId);
    end;
    if (DMGondola.fdtrnsGondola.Active) then
      DMGondola.fdtrnsGondola.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMGondola.fdqryTB_GONDOLA.State in [dsEdit]) then
      DMGondola.fdqryTB_GONDOLA.Cancel;
    if (DMGondola.fdtrnsGondola.Active) then
      DMGondola.fdtrnsGondola.Rollback;
  end;
  DMGondola.fdqryTB_GONDOLA.Close;
end;

procedure AbrirQueryRelatorio();
begin
  DMGondola.fdqryREL_GONDOLA.Filtered := False;
  DMGondola.fdqryREL_GONDOLA.Close;
  DMGondola.fdqryREL_GONDOLA.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryREL_GONDOLA.Open();
end;

procedure FecharQueryRelatorio;
begin
  DMGondola.fdqryREL_GONDOLA.Close;
  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

procedure ExcluirProdutosGondolaSelecionados();
var
  Query: TFDQuery;
begin
  DMGondola.fdqryLISTA_GONDOLA.First;
  while not(DMGondola.fdqryLISTA_GONDOLA.Eof) do
  begin
    if (DMGondola.fdqryLISTA_GONDOLAGDL_SELECIONADO.AsString = 'S') then
    begin
      UClassAuditoria.AuditarQuery('TB_GONDOLA', 'GONDOLA DE PRODUTOS', DMGondola.fdqryLISTA_GONDOLAGDL_PRODUTO.AsString, DMGondola.fdqryLISTA_GONDOLAPRD_DESCRICAO.AsString, 'E', getNow, QryAnterior, QryNovo, DMGondola.fdtrnsGondola, TGlobal.GetInstance.UsuId);
      DMGondola.fdqryLISTA_GONDOLA.Delete;
    end
    else
      DMGondola.fdqryLISTA_GONDOLA.Next;
  end;
  if (DMGondola.fdtrnsGondola.Active) then
    DMGondola.fdtrnsGondola.CommitRetaining;

  DMGondola.fdqryLISTA_GONDOLA.Refresh;

//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMGondola.fdtrnsGondola;
//    // Exclui todos os itens
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' delete from tb_gondola                     ');
//    Query.SQL.Add(' where (gdl_empresa = :gdl_empresa) and     ');
//    Query.SQL.Add('       (gdl_selecionado = :gdl_selecionado) ');
//    Query.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('gdl_selecionado').AsString := 'S';
//    Query.ExecSQL;
//    Query.Close;
//    if (DMGondola.fdtrnsGondola.Active) then
//      DMGondola.fdtrnsGondola.CommitRetaining;
//  finally
//    FreeAndNil(Query);
//  end;
end;

procedure IncluirGondola(pGondola: TGondola);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGondola.fdtrnsGondola;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update or insert into TB_GONDOLA (GDL_EMPRESA,      ');
    Query.SQL.Add('                                    GDL_ID,           ');
    Query.SQL.Add('                                    GDL_PRODUTO,      ');
    Query.SQL.Add('                                    GDL_VALOR,        ');
    Query.SQL.Add('                                    GDL_UN,           ');
    Query.SQL.Add('                                    GDL_CODIGO_BARRAS,');
    Query.SQL.Add('                                    GDL_QUANTIDADE,   ');
    Query.SQL.Add('                                    GDL_SELECIONADO,  ');
    Query.SQL.Add('                                    GDL_USUARIO,      ');
    Query.SQL.Add('                                    GDL_DESCRICAO)    ');
    Query.SQL.Add('                           values (:GDL_EMPRESA,      ');
    Query.SQL.Add('                                   :GDL_ID,           ');
    Query.SQL.Add('                                   :GDL_PRODUTO,      ');
    Query.SQL.Add('                                   :GDL_VALOR,        ');
    Query.SQL.Add('                                   :GDL_UN,           ');
    Query.SQL.Add('                                   :GDL_CODIGO_BARRAS,');
    Query.SQL.Add('                                   :GDL_QUANTIDADE,   ');
    Query.SQL.Add('                                   :GDL_SELECIONADO,  ');
    Query.SQL.Add('                                   :GDL_USUARIO,      ');
    Query.SQL.Add('                                   :GDL_DESCRICAO)    ');
    Query.SQL.Add('  matching (GDL_EMPRESA, GDL_PRODUTO, GDL_UN)         ');

    Query.ParamByName('gdl_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('gdl_id').AsInteger           := TGlobal.GetInstance.proximoID('TB_GONDOLA');
    Query.ParamByName('gdl_produto').AsInteger      := pGondola.GdlProduto;
    Query.ParamByName('gdl_valor').AsCurrency       := pGondola.GdlValor;
    Query.ParamByName('gdl_un').AsString            := pGondola.GdlUN;
    Query.ParamByName('gdl_codigo_barras').AsString := pGondola.GdlCodigoBarras;
    Query.ParamByName('gdl_quantidade').AsInteger   := pGondola.GdlQuantidade;
    Query.ParamByName('gdl_selecionado').AsString   := pGondola.GdlSelecionado;
    Query.ParamByName('gdl_usuario').AsInteger      := pGondola.GdlUsuario;
    Query.ParamByName('gdl_descricao').AsString     := pGondola.GdlDescricao;
    Query.ExecSQL;
    Query.Close;

    UClassAuditoria.AuditarQuery('TB_GONDOLA', 'GONDOLA DE PRODUTOS', IntToStr(pGondola.GdlProduto), pGondola.GdlDescricao, 'I', getNow, nil, nil, DMGondola.fdtrnsGondola, TGlobal.GetInstance.UsuId);
    if (DMGondola.fdtrnsGondola.Active) then
      DMGondola.fdtrnsGondola.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

// Acbr Gondola
procedure AbrirQueryEtiquetaGondola();
begin
  DMGondola.fdqryEtiqueta_Gondola.Close;
  DMGondola.fdqryEtiqueta_Gondola.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryEtiqueta_Gondola.Open();
end;

procedure FecharQueryEtiquetaGondola();
begin
  DMGondola.fdqryEtiqueta_Gondola.Close;
  DMGondola.fdqryLISTA_DADOS_EMPRESA.Close;
end;

procedure AbrirQueryEtiquetaGondolaPromocaoQtde(pProduto: Integer);
begin
  DMGondola.fdqryGONDOLA_PROMOCAO.Close;
  DMGondola.fdqryGONDOLA_PROMOCAO.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryGONDOLA_PROMOCAO.ParamByName('prdm_produto').AsInteger := pProduto;
  DMGondola.fdqryGONDOLA_PROMOCAO.Open();
end;

procedure AtivarACBrETQ(pGondola: TGondolaConf);    // Argox
begin
  with DMGondola.ACBrETQ do
  begin
     DPI           := TACBrETQDPI(pGondola.DPI);
     Modelo        := TACBrETQModelo(pGondola.Modelo);
     Porta         := pGondola.Porta;
     LimparMemoria := pGondola.LimparMemoria;
     Avanco        := pGondola.Avanco;
     Ativar;
  end;
end;

procedure ImprimirGondolaZebra(pEtiqueta : String);
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

  if (pEtiqueta = '0') then
  begin
    DMGondola.frxGONDOLA_ZEBRA_76X30.PrepareReport;
    DMGondola.frxGONDOLA_ZEBRA_76X30.Print;
  end;

  if (pEtiqueta = '1') then
  begin
    DMGondola.frxrptGONDOLA_ZEBRA.PrepareReport;
    DMGondola.frxrptGONDOLA_ZEBRA.Print;
  end;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondolaZebra100x40();
var
  i, x : Integer;
  vDesc1, vDesc2, vDesc3, vCodBar1, vCodBar2, vCodBar3: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;
  x := 0;
  vDesc1   := EmptyStr;
  vDesc2   := EmptyStr;
  vDesc3   := EmptyStr;
  vCodBar1 := EmptyStr;
  vCodBar2 := EmptyStr;
  vCodBar3 := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;

      if (x = 1) then
      begin
        vDesc1   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vCodBar1 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
      end;

      if (x = 2) then
      begin
        vDesc2   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vCodBar2 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
      end;

      if (x = 3) then
      begin
        vDesc3   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vCodBar3 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;

        UClassGondola.GravarDadosZebra3Colunas(vDesc1, vDesc2, vDesc3, vCodBar1, vCodBar2, vCodBar3);
        vDesc1   := EmptyStr;
        vDesc2   := EmptyStr;
        vDesc3   := EmptyStr;
        vCodBar1 := EmptyStr;
        vCodBar2 := EmptyStr;
        vCodBar3 := EmptyStr;
        x        := 0;
      end;

    end;

    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  if ((x > 0) and (x < 3)) then
    UClassGondola.GravarDadosZebra3Colunas(vDesc1, vDesc2, vDesc3, vCodBar1, vCodBar2, vCodBar3);

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxrptGONDOLA_ZEBRA_3COL.PrepareReport;
  DMGondola.frxrptGONDOLA_ZEBRA_3COL.Print;
  //DMGondola.frxrptGONDOLA_ZEBRA_3COL.ShowReport();

  UclassGondola.FecharQueryEtiquetaGondola;

end;

procedure ImprimirGondola_2colunas_30x50();
var
  i, x : Integer;
  vDesc1, vDesc2, vCodBar1, vCodBar2, vPreco1, vPreco2: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;
  x := 0;
  vDesc1   := EmptyStr;
  vDesc2   := EmptyStr;
  vCodBar1 := EmptyStr;
  vCodBar2 := EmptyStr;
  vPreco1  := EmptyStr;
  vPreco2  := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;

      DMGondola.frxrptGONDOLA_ZEBRA_2COL50x30.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);

      if (x = 1) then
      begin
        vDesc1   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vCodBar1 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        vPreco1  := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsString;
      end;

//      if (x = 2) then
//      begin
//        vDesc2   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
//        vCodBar2 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
//        vPreco2  := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsString;

        UClassGondola.GravarDados2Colunas30x50(vDesc1, vDesc2, vCodBar1, vCodBar2, vPreco1, vPreco2);

//        vDesc1   := EmptyStr;
//        vDesc2   := EmptyStr;
//        vCodBar1 := EmptyStr;
//        vCodBar2 := EmptyStr;
//        vPreco1  := EmptyStr;
//        vPreco2  := EmptyStr;
          x        := 0;
//      end;

    end;

    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

//  if ((x > 0) and (x < 2)) then
//    UClassGondola.GravarDados2Colunas30x50(vDesc1, vDesc2, vCodBar1, vCodBar2, vPreco1, vPreco2);

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxrptGONDOLA_ZEBRA_2COL50x30.PrepareReport;
  DMGondola.frxrptGONDOLA_ZEBRA_2COL50x30.Print;
  //DMGondola.frxrptGONDOLA_ZEBRA_2COL50x30.ShowReport();

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondolaZebra3Colunas();
var
  i, x : Integer;
  vDesc1, vDesc2, vDesc3, vCodBar1, vCodBar2, vCodBar3: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;
  x := 0;
  vDesc1   := EmptyStr;
  vDesc2   := EmptyStr;
  vDesc3   := EmptyStr;
  vCodBar1 := EmptyStr;
  vCodBar2 := EmptyStr;
  vCodBar3 := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;

      if (x = 1) then
      begin
        vDesc1   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vCodBar1 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
      end;

      if (x = 2) then
      begin
        vDesc2   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vCodBar2 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
      end;

      if (x = 3) then
      begin
        vDesc3   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vCodBar3 := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;

        UClassGondola.GravarDadosZebra3Colunas(vDesc1, vDesc2, vDesc3, vCodBar1, vCodBar2, vCodBar3);
        vDesc1   := EmptyStr;
        vDesc2   := EmptyStr;
        vDesc3   := EmptyStr;
        vCodBar1 := EmptyStr;
        vCodBar2 := EmptyStr;
        vCodBar3 := EmptyStr;
        x        := 0;
      end;

    end;

    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  if ((x > 0) and (x < 3)) then
    UClassGondola.GravarDadosZebra3Colunas(vDesc1, vDesc2, vDesc3, vCodBar1, vCodBar2, vCodBar3);

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxrptGONDOLA_ZEBRA_3COL.PrepareReport;
  DMGondola.frxrptGONDOLA_ZEBRA_3COL.Print;

  //DMGondola.frxrptGONDOLA_ZEBRA_3COL.ShowReport();

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondolaZebra3ColunasPreco();
var
  i, x : Integer;
  vDesc1, vDesc2, vDesc3, vPreco1, vPreco2, vPreco3: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;
  x := 0;
  vDesc1   := EmptyStr;
  vDesc2   := EmptyStr;
  vDesc3   := EmptyStr;
  vPreco1  := EmptyStr;
  vPreco2  := EmptyStr;
  vPreco3  := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;

      if (x = 1) then
      begin
        vDesc1   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vPreco1  := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsString;
      end;

      if (x = 2) then
      begin
        vDesc2   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vPreco2  := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsString;
      end;

      if (x = 3) then
      begin
        vDesc3   := Trim(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
        vPreco3  := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsString;

        UClassGondola.GravarDadosZebra3ColunasPreco(vDesc1, vDesc2, vDesc3, vPreco1, vPreco2, vPreco3);
        vDesc1   := EmptyStr;
        vDesc2   := EmptyStr;
        vDesc3   := EmptyStr;
        vPreco1  := EmptyStr;
        vPreco2  := EmptyStr;
        vPreco3  := EmptyStr;
        x        := 0;
      end;

    end;

    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  if ((x > 0) and (x < 3)) then
    UClassGondola.GravarDadosZebra3Colunas(vDesc1, vDesc2, vDesc3, vPreco1, vPreco2, vPreco3);

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxGONDOLA_ZEBRA_3COL_PRECO.PrepareReport;
  DMGondola.frxGONDOLA_ZEBRA_3COL_PRECO.Print;
  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondolaZebraMod2();
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

  DMGondola.frxGONDOLA_ZEBRA_MOD2.PrepareReport;
  DMGondola.frxGONDOLA_ZEBRA_MOD2.Print;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirEtiqDescriBarrasMaior();
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString  := Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 1, 17);
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2.AsString := Trim(Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 18, 17));
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO3.AsString := Trim(Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 35, 17));
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

  DMGondola.frxGONDOLA_DescriBarrasMaior.PrepareReport;
  DMGondola.frxGONDOLA_DescriBarrasMaior.Print;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirEtiqDescriBarrasMenor();
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString  := Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 1, 21);
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2.AsString := Trim(Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 22, 21));
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

  DMGondola.frxGONDOLA_DescriBarrasMenor.PrepareReport;
  DMGondola.frxGONDOLA_DescriBarrasMenor.Print;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondolaSimples(pGondola: TGondolaConf);
var
  i: Integer;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
//        for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger do
//        begin
          IniciarEtiqueta;
          // BPLa
          if Modelo = etqPpla then
          begin
            ImprimirTexto(orNormal, 2, 2, 2, 190, 5, DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
            ImprimirTexto(orNormal, 1, 2, 2, 150, 5, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 150, 100, DateTimeToStr(getDate));
            ImprimirBarras(orNormal, 'F', '2', '2', 32, 0, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 90, becSIM);
            ImprimirTexto(orNormal, 3, 3, 4, 15, 300, TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end
          else  // Outros Modelos
          begin
            ImprimirTexto(orNormal, 2, 2, 3, 20, 10, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 34));
            ImprimirTexto(orNormal, 1, 2, 2, 85, 10, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 85, 100, DateTimeToStr(getDate));
            ImprimirBarras(orNormal, 'E30', '2', '2', 130, 10, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 100, becSIM);
            ImprimirTexto(orNormal, 3, 4, 6, 110, 250,  TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end ;
          FinalizarEtiqueta((DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger), pGondola.Avanco);
//        end;
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
      Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;
end;

procedure ImprimirGondolaSimples76x30(pGondola: TGondolaConf);
var
  i: Integer;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
//        for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger do
//        begin
          IniciarEtiqueta;
          // BPLa
          if Modelo = etqPpla then
          begin
            ImprimirTexto(orNormal, 1, 3, 2, 220, 5, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 1, 21));
            ImprimirTexto(orNormal, 1, 3, 2, 190, 5, Trim(Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 22, 21)));
            ImprimirTexto(orNormal, 1, 2, 2, 150, 5, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 150, 100, DateTimeToStr(getDate));
            ImprimirBarras(orNormal, 'F', '2', '2', 32, 0, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 90, becSIM);
            ImprimirTexto(orNormal, 3, 2, 4, 15, 300, TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 10));
          end
          else  // Outros Modelos
          begin
            ImprimirTexto(orNormal, 2, 2, 3, 20, 10, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 34));
            ImprimirTexto(orNormal, 1, 2, 2, 85, 10, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 85, 100, DateTimeToStr(getDate));
            ImprimirBarras(orNormal, 'E30', '2', '2', 130, 10, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 100, becSIM);
            ImprimirTexto(orNormal, 3, 4, 6, 110, 250,  TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end ;
          FinalizarEtiqueta((DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger), pGondola.Avanco);
//        end;
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
      Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;
end;


procedure ImprimirGondolaSimples90x50(pGondola: TGondolaConf);
var
  i: Integer;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
//        for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger do
//        begin
          IniciarEtiqueta;
          // BPLa
          if Modelo = etqPpla then
          begin
            ImprimirTexto(orNormal, 2, 2, 2, 270, 15, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 1, 29));
            ImprimirTexto(orNormal, 2, 2, 2, 210, 15, Trim(Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 30, 29)));
            ImprimirTexto(orNormal, 1, 2, 2, 160, 15, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 160, 100, DateTimeToStr(getDate));
            ImprimirBarras(orNormal, 'F', '2', '2', 32, 50, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 90, becSIM);
            ImprimirTexto(orNormal, 3, 2, 4, 15, 400, TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end
          else  // Outros Modelos
          begin
            ImprimirTexto(orNormal, 2, 2, 3, 20, 10, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 34));
            ImprimirTexto(orNormal, 1, 2, 2, 85, 10, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 85, 100, DateTimeToStr(getDate));
            ImprimirBarras(orNormal, 'E30', '2', '2', 130, 10, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 100, becSIM);
            ImprimirTexto(orNormal, 3, 4, 6, 110, 250,  TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end ;
          FinalizarEtiqueta((DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger), pGondola.Avanco);
//        end;
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
      Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;
end;

procedure ImprimirGondolaSimples105x29(pGondola: TGondolaConf);
var
  i: Integer;
  vPQtde1, vPQtde2, vPQtde3: string;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
        //Verifico se tem promoção de quantidade
        UClassGondola.AbrirQueryEtiquetaGondolaPromocaoQtde(DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger);
        vPQtde1 := EmptyStr;
        vPQtde2 := EmptyStr;
        vPQtde3 := EmptyStr;
        i := 0;
        if (DMGondola.fdqryGONDOLA_PROMOCAO.RecordCount > 0) then
        begin
          DMGondola.fdqryGONDOLA_PROMOCAO.First;
          while not(DMGondola.fdqryGONDOLA_PROMOCAO.Eof) do
          begin
            i := i + 1;
            if i = 1 then
            begin
            vPQtde1 := TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('####0.###', DMGondola.fdqryGONDOLA_PROMOCAOPRDM_QTDE_INI.AsFloat), ' ', 6) +
                       ' ' +
                       DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString +
                       ' ' +
                       'R$' +
                       FormatCurr('####0.00', DMGondola.fdqryGONDOLA_PROMOCAOPRDM_VALOR_PROM.AsCurrency);
            end;
            if i = 2 then
            begin
            vPQtde2 := TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('####0.###', DMGondola.fdqryGONDOLA_PROMOCAOPRDM_QTDE_INI.AsFloat), ' ', 6) +
                       ' ' +
                       DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString +
                       ' ' +
                       'R$' +
                       FormatCurr('####0.00', DMGondola.fdqryGONDOLA_PROMOCAOPRDM_VALOR_PROM.AsCurrency);
            end;
            if i = 3 then
            begin
            vPQtde3 := TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('####0.###', DMGondola.fdqryGONDOLA_PROMOCAOPRDM_QTDE_INI.AsFloat), ' ', 6) +
                       ' ' +
                       DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString +
                       ' ' +
                       'R$' +
                       FormatCurr('####0.00', DMGondola.fdqryGONDOLA_PROMOCAOPRDM_VALOR_PROM.AsCurrency);
            end;
            DMGondola.fdqryGONDOLA_PROMOCAO.Next;
          end;
        end;
        DMGondola.fdqryGONDOLA_PROMOCAO.Close;
        //Inicia etiqueta
        IniciarEtiqueta;
        // BPLa
        ImprimirTexto(orNormal, 1, 2, 2, 220, 5, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 1, 45));
        ImprimirTexto(orNormal, 1, 2, 2, 190, 5, Trim(Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 46, 45)));
        ImprimirTexto(orNormal, 1, 1, 2, 160, 5, 'EMISSAO: ' + DateTimeToStr(getDate));
        ImprimirTexto(orNormal, 1, 2, 2, 160, 600, 'A PARTIR DE:');
        ImprimirTexto(orNormal, 2, 2, 2, 115, 450, vPQtde1);
        ImprimirTexto(orNormal, 2, 2, 2, 60, 450, vPQtde2);
        ImprimirTexto(orNormal, 2, 2, 2, 5, 450, vPQtde3);
        ImprimirTexto(orNormal, 2, 2, 2, 60, 400, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
        ImprimirTexto(orNormal, 3, 2, 4, 15, 5, FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency));
        //Finaliza etiqueta
        FinalizarEtiqueta((DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger), pGondola.Avanco);
        //Proxima etiqueta
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
      Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;
end;

procedure ImprimirGondola3Colunas(pGondola: TGondolaConf);
var
  vCopiasImpressas, vEtiqueta: Integer;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    vEtiqueta := 1;

    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
        vCopiasImpressas := 0;
        while (vCopiasImpressas < DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger) do
        begin
          if (vEtiqueta = 1) then
            IniciarEtiqueta;

          if Modelo = etqPpla then
          begin
            if (vEtiqueta = 1) then
            begin
              ImprimirTexto(orNormal, 1, 2, 1, 170, 50, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 13));
              ImprimirTexto(orNormal, 1, 2, 1, 150, 50, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 14, 13));
              ImprimirTexto(orNormal, 1, 2, 1, 130, 50, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 27, 13));
              ImprimirBarras(orNormal, 'F', '2', '2', 35, 60, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 70);
              vCopiasImpressas := (vCopiasImpressas + 1);
              vEtiqueta := 2;
              if (vCopiasImpressas = DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger) then
              begin
                continue;
              end;
            end;

            if (vEtiqueta = 2)and not(DMGondola.fdqryEtiqueta_Gondola.Eof) then
            begin
              ImprimirTexto(orNormal, 1, 2, 1, 170, 400, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 13));
              ImprimirTexto(orNormal, 1, 2, 1, 150, 400, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 14, 13));
              ImprimirTexto(orNormal, 1, 2, 1, 130, 400, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 27, 13));
              ImprimirBarras(orNormal, 'F', '2', '2', 35, 415, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 8), 70);
              vCopiasImpressas := (vCopiasImpressas + 1);
              vEtiqueta := 3;
              if (vCopiasImpressas = DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger) then
              begin
                continue;
              end;
            end;

            if (vEtiqueta = 3) and not(DMGondola.fdqryEtiqueta_Gondola.Eof) then
            begin
              ImprimirTexto(orNormal, 1, 2, 1, 170, 750, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 13));
              ImprimirTexto(orNormal, 1, 2, 1, 150, 750, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 14, 13));
              ImprimirTexto(orNormal, 1, 2, 1, 130, 750, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 27, 13));
              ImprimirBarras(orNormal, 'F', '2', '2', 35, 770, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 70);
              vCopiasImpressas := (vCopiasImpressas + 1);
              vEtiqueta := 1;
              FinalizarEtiqueta(1, pGondola.Avanco);
              if (vCopiasImpressas = DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger) then
              begin
                continue;
              end;
            end;
          end
          else
            DMGondola.fdqryEtiqueta_Gondola.Next;
        end;
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
      if (vEtiqueta > 1) then
        FinalizarEtiqueta(1, pGondola.Avanco);
      Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;
end;

procedure ImprimirEtiquetaBalanca(pGondola: TGondolaConf);
var
  vCopiasImpressas: Integer;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
        if (DMGondola.fdqryEtiqueta_GondolaPRD_BALANCA_CODIGO.AsInteger > 0) then
        begin
          IniciarEtiqueta;
          // BPLa
          if Modelo = etqPpla then
          begin
            ImprimirTexto(orNormal, 2, 2, 2, 190, 5, DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 150, 5, DateTimeToStr(getDate));
            ImprimirTexto(orNormal, 3, 3, 4, 15, 300, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13) + ' - ' );
      //        ImprimirTexto(orNormal, 3, 3, 2, 15, 300, 'R$');
            ImprimirTexto(orNormal, 3, 3, 4, 15, 300, TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end
          else  // Outros Modelos
          begin
            ImprimirTexto(orNormal, 2, 2, 2, 20, 10, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 34));
            ImprimirTexto(orNormal, 1, 1, 2, 75, 5, 'Cód. Balança');
            ImprimirTexto(orNormal, 3, 4, 6, 110, 5,  TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13) + ' - ' );
            ImprimirTexto(orNormal, 3, 4, 6, 110, 250,  TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end ;
          FinalizarEtiqueta((DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger), pGondola.Avanco);

          Imprimir(1, pGondola.Avanco);
        end;
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;

end;

procedure BijuteriaColunaUnica(pGondola: TGondolaConf);
var
  i, Qtde      : Integer;
  Preco_Atacado: string;
  Preco_Loja   : string;
  Preco_Cheio  : string;
  Linha        : string;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
//        for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger do
//        begin
          IniciarEtiqueta;

          Preco_Atacado := '';
          Preco_Loja    := '';
          Preco_Cheio   := '';
          Linha         := '';
          Qtde          := 0;

          if Modelo = etqPpla then
          begin

            Preco_Atacado := FormatFloat('00000', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency * 0.60));
            Preco_Loja    := FormatFloat('00000', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency * 0.40));
            Preco_Cheio   := FormatFloat('000000', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency);
            Linha         := Preco_Atacado + ' ' + Preco_Loja + ' ' + Preco_Cheio;
            Qtde          := Length(DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString);
            Qtde          := Qtde + 1;  // somei porque se mando o valor correto dos caracteres, a impressão não é feita corretamente. Fica menor. Não sei porque. Com isto fica um "espaço" na frente.

            // ImprimirBarras(orNormal, 'E30', '2', '1', 120, 50, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString, ' ', Qtde), 45, becNAO);   // esse dá certo.
                                               //         // // 50 é o local onde vai iniciar a impressão na linha.                                                              //      // Sim ou não para mostra o número abaixo do codigo.
                                               //         //                                                                                                                     // 60 mede a altura do codigo de barras.
                                               //         // 80 mede a linha onde vai iniciar a impressão.
                                               //
                                               //  esse 2 e o 1 mexem com a largura da barras e consequentemente com o tamanho do caodigo em si.

            //ImprimirBarras(orNormal, 'E30', '2', '2', 120, 50, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString, ' ', Qtde), 45, becNAO);   // esse dá certo.
           // ImprimirBarras(orNormal, 'E30', '2', '1', 120, 50, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString, ' ', Qtde), 45, becNAO);   // esse dá certo.

            ImprimirBarras(orNormal, 'E30', '2', '2', 55, 60, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString, ' ', Qtde), 45, becNAO);   // esse dá certo.
            ImprimirTexto(orNormal, 1, 1, 2, 30, 60, Linha);
            ImprimirTexto(orNormal, 1, 1, 2, 0, 110, DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString);

          end
          else  // Outros Modelos
          begin
            ImprimirTexto(orNormal, 2, 2, 3, 20, 10, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 34));
            ImprimirTexto(orNormal, 1, 2, 2, 85, 10, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
            ImprimirTexto(orNormal, 1, 1, 2, 85, 100, DateTimeToStr(getDate));
            ImprimirBarras(orNormal, 'E30', '2', '2', 130, 10, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 100, becSIM);
            ImprimirTexto(orNormal, 3, 4, 6, 110, 250,  TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
          end ;

          FinalizarEtiqueta((DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger), pGondola.Avanco);
//        end;
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
      Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;
end;


procedure ConfigurarGondola(pGondola: TGondolaConf);
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('GONDOLA', 'Modelo', IntToStr(pGondola.Modelo));
      ArquivoINI.WriteString('GONDOLA', 'Porta', pGondola.Porta);
      ArquivoINI.WriteString('GONDOLA', 'Limpa Memoria', BoolToStr(pGondola.LimparMemoria));
      ArquivoINI.WriteString('GONDOLA', 'DPI', IntToStr(pGondola.DPI));
      ArquivoINI.WriteString('GONDOLA', 'Temperatura', IntToStr(pGondola.Temperatura));
      ArquivoINI.WriteString('GONDOLA', 'Avanco', IntToStr(pGondola.Avanco));
      ArquivoINI.WriteInteger('GONDOLA', 'TipoImpressao', pGondola.TipoImpressao);
      ArquivoINI.WriteInteger('GONDOLA', 'TipoEtiqueta', pGondola.TipoEtiqueta);
//      ArquivoINI.WriteString('GONDOLA', 'Copias', IntToStr(pGondola.Copias));
    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Gôndola: ' + e.Message);
    end;
  end;
end;

function RetornarConfGondola(): TGondolaConf;
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
  vGondola: TGondolaConf;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vGondola.Modelo        := ArquivoINI.ReadInteger('GONDOLA', 'Modelo', 0);
    vGondola.Porta         := ArquivoINI.ReadString('GONDOLA', 'Porta', '');
    vGondola.LimparMemoria := ArquivoINI.ReadBool('GONDOLA', 'Limpa Memoria', False);
    vGondola.DPI           := ArquivoINI.ReadInteger('GONDOLA', 'DPI', 0);
    vGondola.Temperatura   := ArquivoINI.ReadInteger('GONDOLA', 'Temperatura', 0);
    vGondola.Avanco        := ArquivoINI.ReadInteger('GONDOLA', 'Avanco', 0);
    vGondola.TipoImpressao := ArquivoINI.ReadInteger('GONDOLA', 'TipoImpressao', 0);
    vGondola.TipoEtiqueta  := ArquivoINI.ReadInteger('GONDOLA', 'TipoEtiqueta', 0);
//    vGondola.Copias        := ArquivoINI.ReadInteger('GONDOLA', 'Copias', 0);
    Result := vGondola;
  finally
    ArquivoINI.Free;
  end;
end;

procedure GravarDados2Colunas30x50(pDesc1, pDesc2, pBarra1, pBarra2, pPreco1, pPreco2: string);
begin
  DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString    := pDesc1;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString   := pBarra1;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsString  := pPreco1;

    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2.AsString   := pDesc2;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS2.AsString  := pBarra2;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA2.AsString := pPreco2;
  DMGondola.fdmmtGONDOLA_ZEBRA.Post;
end;

procedure GravarDadosSemiJoias(vReferencia, vLoja, vAtacado, vPrecos, vShop: string);
begin
  DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString   := vReferencia;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsString  := vPrecos;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA2.AsString := vLoja;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA3.AsString := vAtacado;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_SHOPPING.AsString  := vShop;
  DMGondola.fdmmtGONDOLA_ZEBRA.Post;
end;

procedure GravarDadosZebra3Colunas(pDesc1, pDesc2, pDesc3, pBarra1, pBarra2, pBarra3: string);
begin
  DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString    := pDesc1;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString   := pBarra1;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2.AsString   := pDesc2;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS2.AsString  := pBarra2;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO3.AsString   := pDesc3;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS3.AsString  := pBarra3;
  DMGondola.fdmmtGONDOLA_ZEBRA.Post;
end;

procedure GravarDadosZebra3ColunasPreco(pDesc1, pDesc2, pDesc3, pPreco1, pPreco2, pPreco3: string);
begin
  DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString    := pDesc1;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsString  := pPreco1;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2.AsString   := pDesc2;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA2.AsString := pPreco2;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO3.AsString   := pDesc3;
    DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA3.AsString := pPreco3;
  DMGondola.fdmmtGONDOLA_ZEBRA.Post;
end;

procedure AbrirQueryDadosEmpresa();
begin
  DMGondola.fdqryLISTA_DADOS_EMPRESA.Close;
  DMGondola.fdqryLISTA_DADOS_EMPRESA.ParamByName('emp_id').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryLISTA_DADOS_EMPRESA.Open();
end;

procedure AbrirQueryComposicaoProduto(pProduto: integer);
begin
  DMGondola.fdqryPRODUTO_COMPOSICAO.Close;
  DMGondola.fdqryPRODUTO_COMPOSICAO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryPRODUTO_COMPOSICAO.ParamByName('prdc_produto').AsInteger := pProduto;
  DMGondola.fdqryPRODUTO_COMPOSICAO.Open();
end;

procedure SemiJoiasColunaUnica(pGondola: TGondolaConf);
var
  i, x: Integer;
  vReferencia, vPrecos, vAtacado, vLoja, vShop: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  x           := 0;
  vReferencia := EmptyStr;
  vPrecos     := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;
      if (x = 1) then
      begin
        vReferencia := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        vLoja    := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency)), ','); // - (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency * 0.40))), ',');

        vShop := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vAtacado := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vPrecos  := TGlobal.GetInstance.RemovePalavra(FormatFloat('0000.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ',');
      end;
      UClassGondola.GravarDadosSemiJoias(vReferencia, vLoja, vAtacado, vPrecos, vShop);
      x := 0;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxSemiJoias1Coluna.PrepareReport;
  DMGondola.frxSemiJoias1Coluna.Print;

  //DMGondola.frxSemiJoias1Coluna.ShowReport();
  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure SemiJoiasColunaDupla(pGondola: TGondolaConf);
var
  i, x                                 : Integer;
  vReferencia, vPrecos, vAtacado, vLoja, vShop: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  x           := 0;
  vReferencia := EmptyStr;
  vPrecos     := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;
      if (x = 1) then
      begin
        vReferencia := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        vLoja    := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency)), ','); // - (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency * 0.40))), ',');

        vShop := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vAtacado := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vPrecos  := TGlobal.GetInstance.RemovePalavra(FormatFloat('0000.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ',');
      end;
      UClassGondola.GravarDadosSemiJoias(vReferencia, vLoja, vAtacado, vPrecos, vShop);
      x := 0;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;
  DMGondola.frxSemiJoias2Colunas.PrepareReport;
  DMGondola.frxSemiJoias2Colunas.Print;
  //DMGondola.frxSemiJoias2Colunas.ShowReport();
  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure SemiJoiasColunaTripla(pGondola: TGondolaConf);
var
  i, x                                 : Integer;
  vReferencia, vPrecos, vAtacado, vLoja, vShop: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  x           := 0;
  vReferencia := EmptyStr;
  vPrecos     := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;
      if (x = 1) then
      begin
        vReferencia := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        vLoja    := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency)), ','); // - (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency * 0.40))), ',');

        vShop := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vAtacado := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vPrecos  := TGlobal.GetInstance.RemovePalavra(FormatFloat('0000.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ',');
      end;
      UClassGondola.GravarDadosSemiJoias(vReferencia, vLoja, vAtacado, vPrecos, vShop);
      x := 0;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxSemiJoias3Colunas.PrepareReport;
  DMGondola.frxSemiJoias3Colunas.Print;

  //DMGondola.frxSemiJoias3Colunas.ShowReport();
  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure SemiJoias_3Col_5Prazo(pGondola: TGondolaConf; pTipoSemiJoias: Boolean = True);
var
  i, x                                 : Integer;
  vReferencia, vPrecos, vAtacado, vLoja, vShop: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  x           := 0;
  vReferencia := EmptyStr;
  vPrecos     := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;
      if (pTipoSemiJoias = True) then
      begin
        if (x = 1) then
        begin
          vReferencia := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          vLoja    := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency)), ','); // - (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency * 0.40))), ',');

          vShop := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

          vAtacado := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

          vPrecos  := TGlobal.GetInstance.RemovePalavra(FormatFloat('0000.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ',');
        end;
        UClassGondola.GravarDadosSemiJoias(vReferencia, vLoja, vAtacado, vPrecos, vShop);
      end
      else
      begin
        if (x = 1) then
        begin
          DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
            DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsString   := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsString;
            DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString   := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
            DMGondola.fdmmtGONDOLA_ZEBRAPRD_REFERENCIA.AsString   := DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString;
            DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency  := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency;
            DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA2.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency;
            DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA3.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency;
            DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_SHOPPING.AsCurrency  := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRA.Post;
        end;
      end;
      x := 0;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  if (pTipoSemiJoias = True) then
  begin
    DMGondola.frxSemiJoias3Col5parcelas.PrepareReport;
    DMGondola.frxSemiJoias3Col5parcelas.Print;
  end
  else
  begin
    //DMGondola.frxSemiJoias3Col5parcelasRef.ShowReport();
    DMGondola.frxSemiJoias3Col5parcelasRef.PrepareReport;
    DMGondola.frxSemiJoias3Col5parcelasRef.Print;
  end;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure SemiJoias_1Col_5Prazo(pGondola: TGondolaConf);
var
  i, x                                 : Integer;
  vReferencia, vPrecos, vAtacado, vLoja, vShop: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  x           := 0;
  vReferencia := EmptyStr;
  vPrecos     := EmptyStr;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      x := x + 1;
      if (x = 1) then
      begin
        vReferencia := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        vLoja    := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency)), ','); // - (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO.AsCurrency * 0.40))), ',');

        vAtacado := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vShop := TGlobal.GetInstance.RemovePalavra(FormatFloat('000.00', (DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING.AsCurrency)), ','); // -(DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO.AsCurrency * 0.60))), ',');

        vPrecos  := TGlobal.GetInstance.RemovePalavra(FormatFloat('0000.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ',');
      end;
      UClassGondola.GravarDadosSemiJoias(vReferencia, vLoja, vAtacado, vPrecos, vShop);
      x := 0;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxSemiJoias1Col5parcelas.PrepareReport;
  DMGondola.frxSemiJoias1Col5parcelas.Print;

  //DMGondola.frxSemiJoias1Col5parcelas.ShowReport();
  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondolaZebra3ColunasPreco35x24();
var
  i, x : Integer;
  vDesc1, vDesc2, vDesc3, vPreco1, vPreco2, vPreco3: string;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;
  UclassGondola.AbrirQueryDadosEmpresa;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.fdmmtGONDOLA_ZEBRA.Refresh;

  DMGondola.frxGONDOLA_ZEBRA_3COL_PRECO_35X24.PrepareReport;
  DMGondola.frxGONDOLA_ZEBRA_3COL_PRECO_35X24.Print;
  UclassGondola.FecharQueryEtiquetaGondola;

end;

procedure ImprimirGondola_Preco_Promocao(pTipo: string = '');
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;
  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger          := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString        := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString       := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency    := RetornarPrecoProduto(DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger);
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString         := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_PROMOCAO.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_VALOR_PROM.AsCurrency;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  if pTipo = '' then
  begin
    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;
    DMGondola.frxGONDOLA_ZEBRA_PR_PRO.PrepareReport;
    DMGondola.frxGONDOLA_ZEBRA_PR_PRO.Print;
  end
  else
  begin
    DMGondola.frxGONDOLA_ZEBRA_PR_PRO_A4.PrepareReport;
    DMGondola.frxGONDOLA_ZEBRA_PR_PRO_A4.ShowReport;
  end;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

function RetornarPrecoProduto(pProdutoId: Integer): Currency;
var
  Query: TFDQuery;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGondola.fdtrnsGondola;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                            ');
    Query.SQL.Add('    tb_produto.prd_preco_venda                                    ');
    Query.SQL.Add('from tb_produto                                                              ');
    Query.SQL.Add('   left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_codigo)        ');
    Query.SQL.Add('where                                                                        ');
    Query.SQL.Add('   (tb_produto.prd_empresa = :prd_empresa)                                   ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id)                                         ');
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.Open;
    if (Query.RecordCount > 0) then
      Result :=   Query.FieldByName('prd_preco_venda').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ImprimirGondolaSimples110x30PrecoKg(pGondola: TGondolaConf);
var
  i: Integer;
begin
  AtivarACBrETQ(pGondola);
  with DMGondola.ACBrETQ do
  begin
    UClassGondola.AbrirQueryEtiquetaGondola;
    DMGondola.fdqryEtiqueta_Gondola.First;
    try
      while not(DMGondola.fdqryEtiqueta_Gondola.Eof) do
      begin
          IniciarEtiqueta;
          if (DMGondola.fdqryEtiqueta_GondolaPRD_PESO_LIQUIDO.AsCurrency > 0) then
          begin
            // PPLa
            if Modelo = etqPpla then
            begin
              ImprimirTexto(orNormal, 2, 2, 2, 190, 5, DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
              ImprimirTexto(orNormal, 1, 2, 2, 150, 20, 'PREÇO KG: ' + FormatFloat('R$ ,0.00',DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency /
                                                        DMGondola.fdqryEtiqueta_GondolaPRD_PESO_LIQUIDO.AsCurrency));
              ImprimirTexto(orNormal, 1, 2, 2, 150, 5, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
              ImprimirBarras(orNormal, 'F', '2', '2', 32, 0, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 90, becSIM);
              ImprimirTexto(orNormal, 3, 3, 4, 15, 300, TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
            end
            else  // Outros Modelos
            begin
              ImprimirTexto(orNormal, 2, 2, 3, 20, 10, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 34));
              ImprimirTexto(orNormal, 1, 2, 2, 85, 10, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
              ImprimirTexto(orNormal, 1, 1, 2, 85, 100, DateTimeToStr(getDate));
              ImprimirBarras(orNormal, 'E30', '2', '2', 130, 10, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 100, becSIM);
              ImprimirTexto(orNormal, 3, 4, 6, 110, 250,  TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
            end ;
          end
          else
          begin
            // PPLa
            if Modelo = etqPpla then
            begin
              ImprimirTexto(orNormal, 2, 2, 2, 190, 5, DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString);
              ImprimirTexto(orNormal, 1, 2, 2, 150, 5, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
              ImprimirTexto(orNormal, 1, 1, 2, 150, 100, DateTimeToStr(getDate));
              ImprimirBarras(orNormal, 'F', '2', '2', 32, 0, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 90, becSIM);
              ImprimirTexto(orNormal, 3, 3, 4, 15, 300, TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
            end
            else  // Outros Modelos
            begin
              ImprimirTexto(orNormal, 2, 2, 3, 20, 10, Copy(DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString, 01, 34));
              ImprimirTexto(orNormal, 1, 2, 2, 85, 10, DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString);
              ImprimirTexto(orNormal, 1, 1, 2, 85, 100, DateTimeToStr(getDate));
              ImprimirBarras(orNormal, 'E30', '2', '2', 130, 10, TGlobal.GetInstance.PreencherEspacoEsquerda(DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString, '0', 13), 100, becSIM);
              ImprimirTexto(orNormal, 3, 4, 6, 110, 250,  TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('R$ ,0.00', DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency), ' ', 11));
            end ;
          end;

          FinalizarEtiqueta((DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.AsInteger), pGondola.Avanco);
//        end;
        DMGondola.fdqryEtiqueta_Gondola.Next;
      end;
      Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      FecharQueryEtiquetaGondola;
    end;
  end;
end;

procedure ImprimirGondolaZebra110X30PrecoKg(pEtiqueta : String);
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;

  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_KG.AsCurrency    := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency /
                                                                  DMGondola.fdqryEtiqueta_GondolaPRD_PESO_LIQUIDO.AsCurrency;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

  DMGondola.frxGONDOLA_ZEBRA_110X30.PrepareReport;
  DMGondola.frxGONDOLA_ZEBRA_110X30.Print;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondola60x100(pEtiqueta : String);
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;


  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;

  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_KG.AsCurrency    := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency /
                                                                  DMGondola.fdqryEtiqueta_GondolaPRD_PESO_LIQUIDO.AsCurrency;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_VALIDADE.AsDateTime     := DMGondola.fdqryEtiqueta_GondolaGDL_DT_VALIDADE.AsDateTime;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

  DMGondola.frxGONDOLA_60X100.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMGondola.frxGONDOLA_60X100.variables['vTelefone']:= QuotedStr(TGlobal.GetInstance.EmpTelefone);

  DMGondola.frxGONDOLA_60X100.PrepareReport;
  DMGondola.frxGONDOLA_60X100.Print;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

procedure ImprimirGondola38x25;
var
  i, x : Integer;
begin
  UclassGondola.AbrirQueryEtiquetaGondola;

  DMGondola.fdmmtGONDOLA_ZEBRA.Close;
  DMGondola.fdmmtGONDOLA_ZEBRA.Open;
  DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  DMGondola.fdqryEtiqueta_Gondola.First;

  while not DMGondola.fdqryEtiqueta_Gondola.Eof do
  begin
    for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
    begin
      DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_KG.AsCurrency    := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency /
                                                                  DMGondola.fdqryEtiqueta_GondolaPRD_PESO_LIQUIDO.AsCurrency;
      DMGondola.fdmmtGONDOLA_ZEBRA.Post;
    end;
    DMGondola.fdqryEtiqueta_Gondola.Next;
  end;

  DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

  DMGondola.frxrptGONDOLA_2COL38x25.PrepareReport;
  DMGondola.frxrptGONDOLA_2COL38x25.Print;

  UclassGondola.FecharQueryEtiquetaGondola;
end;

end.
