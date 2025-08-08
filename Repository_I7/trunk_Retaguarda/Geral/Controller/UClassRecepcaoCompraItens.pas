unit UClassRecepcaoCompraItens;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, SysUtils;

Type
  TRecepcaoCompraItens = Class
  Protected

    Frcoi_empresa                : Integer;
    Frcoi_recepcao_compra        : Integer;
    Frcoi_sequencia              : Integer;
    Frcoi_produto                : Integer;
    Frcoi_descricao              : string;
    Frcoi_quantidade             : Integer;
    Frcoi_valor_unitario         : Integer;
    Frcoi_valor_total            : Integer;
    Frcoi_pedido_compra          : Integer;
    Frcoi_seq_pedido             : Integer;
    Frcoi_unidade                : string;
    Frcoi_tipo_produto           : string;
    Frcoi_caixa_master           : Integer;
    Frcoi_fator_conversao        : Integer;
    Frcoi_qtde_conversao         : Integer;
    Frcoi_qtde_estoque           : Integer;
    Frcoi_valor_ipi              : Integer;
    Frcoi_valor_st               : Integer;
    Frcoi_sub_total              : Integer;
    Frcoi_finaliza_receb_parcial : string;
    Frcoi_obs_receb_parcial      : string;
    Frcoi_lote                   : string;
    Frcoi_selecionado            : string;

  Published
    property rcoi_empresa                : Integer  read Frcoi_empresa                write Frcoi_empresa;
    property rcoi_recepcao_compra        : Integer  read Frcoi_recepcao_compra        write Frcoi_recepcao_compra;
    property rcoi_sequencia              : Integer  read Frcoi_sequencia              write Frcoi_sequencia;
    property rcoi_produto                : Integer  read Frcoi_produto                write Frcoi_produto;
    property rcoi_descricao              : string   read Frcoi_descricao              write Frcoi_descricao;
    property rcoi_quantidade             : Integer  read Frcoi_quantidade             write Frcoi_quantidade;
    property rcoi_valor_unitario         : Integer  read Frcoi_valor_unitario         write Frcoi_valor_unitario;
    property rcoi_valor_total            : Integer  read Frcoi_valor_total            write Frcoi_valor_total;
    property rcoi_pedido_compra          : Integer  read Frcoi_pedido_compra          write Frcoi_pedido_compra;
    property rcoi_seq_pedido             : Integer  read Frcoi_seq_pedido             write Frcoi_seq_pedido;
    property rcoi_unidade                : string   read Frcoi_unidade                write Frcoi_unidade;
    property rcoi_tipo_produto           : string   read Frcoi_tipo_produto           write Frcoi_tipo_produto;
    property rcoi_caixa_master           : Integer  read Frcoi_caixa_master           write Frcoi_caixa_master;
    property rcoi_fator_conversao        : Integer   read Frcoi_fator_conversao        write Frcoi_fator_conversao;
    property rcoi_qtde_conversao         : Integer  read Frcoi_qtde_conversao         write Frcoi_qtde_conversao;
    property rcoi_qtde_estoque           : Integer  read Frcoi_qtde_estoque           write Frcoi_qtde_estoque;
    property rcoi_valor_ipi              : Integer  read Frcoi_valor_ipi              write Frcoi_valor_ipi;
    property rcoi_valor_st               : Integer  read Frcoi_valor_st               write Frcoi_valor_st;
    property rcoi_sub_total              : Integer  read Frcoi_sub_total              write Frcoi_sub_total;
    property rcoi_finaliza_receb_parcial : string   read Frcoi_finaliza_receb_parcial write Frcoi_finaliza_receb_parcial;
    property rcoi_obs_receb_parcial      : string   read Frcoi_obs_receb_parcial      write Frcoi_obs_receb_parcial;
    property rcoi_lote                   : string   read Frcoi_lote                   write Frcoi_lote;
    property rcoi_selecionado            : string   read Frcoi_selecionado            write Frcoi_selecionado;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function BuscarEtiquetaItem(pEtiquetaItens: Integer; pSequenciaItens: Integer): TRecepcaoCompraItens;
  procedure AbrirItensImpressao; //(pEtiqueta : integer);
  procedure FecharItensImpressao;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMRecepcaoCompra, UClassAuditoria, UDMBase,
  UDMEtiquetaRecepcaoCompraItens;

procedure AbrirQueryLista;
begin
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Close;
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Open();
end;

procedure FecharQueryLista;
begin
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Close;
  if (DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Active) then
    DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Commit;
end;

procedure AbrirItensImpressao; // (pEtiqueta : integer);
begin
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Close;
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.ParamByName('rcoi_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.ParamByName('rcoi_recepcao_compra').AsInteger := 5; //pEtiqueta;
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Open();
end;

procedure FecharItensImpressao;
begin
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Close;
  if (DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Active) then
    DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  //DMEtiquetasRecepcaoCompraItens.fdqryPESQUISA_ETIQUETA_ITENS.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  //Result :=  DMEtiquetasRecepcaoCompraItens.fdqryPESQUISA_ETIQUETA_ITENS;
end;

procedure FecharQueryPesquisa;
begin
  //DMEtiquetasRecepcaoCompraItens.fdqryPESQUISA_ETIQUETA_ITENS.Close;
  //if (DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Active) then
  //  DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Commit;
end;


procedure FinalizarCadastro(Botao, Acao: string);
var
  vCasID, vCasNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCasID := DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_RECEPCAO_COMPRA.AsString;
    //vCasNome := DMEtiquetasRecepcaoCompraItens. .fdqryTB_OBRASOBR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.State in [dsEdit, dsInsert]) then
          DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        //UClassEtiquetaItens.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      //UClassEtiquetaItens.ExcluirMarcaEmpresaHeranca();
      DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS;
      UClassAuditoria.AuditarQuery('TB_RECEPCAO_COMPRA_ITEM', 'Etiqueta_Matéria_Prima', vCasID, vCasNome, Acao, getNow, QryAnterior, QryNovo, DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS, TGlobal.GetInstance.UsuId);
    end;
    if (DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Active) then
      DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.State in [dsEdit]) then
      DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Cancel;
    if (DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Active) then
      DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.Rollback;
  end;
  DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS);
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.SQL.Clear;
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.SQL.Add(SqlPadrao);
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.SQL.Add(' where ( TB_RECEPCAO_COMPRA_ITEM.rcoi_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.SQL.Add(' order by TB_RECEPCAO_COMPRA_ITEM.rcoi_recepcao_compra desc');
  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS.StartTransaction;
  DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENSrcoi_empresa.AsInteger := TGlobal.GetInstance.EmpId;
    DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_RECEPCAO_COMPRA.AsInteger := TGlobal.GetInstance.proximoID('TB_RECEPCAO_COMPRA_ITEM');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.SQL.Text;
    QryAnterior.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('rcoi_recepcao_compra').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Close;
  DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.ParamByName('rcoi_recepcao_compra').AsInteger := pAbertura.pInteger01;
  DMEtiquetasRecepcaoCompraItens.fdqryTB_RECEPCAO_COMPRA_ITENS.Open;
end;

function BuscarEtiquetaItem(pEtiquetaItens: Integer; pSequenciaItens: Integer): TRecepcaoCompraItens;
var
  Query: TFDQuery;
  vObjEtiquetaItens: TRecepcaoCompraItens;
begin
  vObjEtiquetaItens := TRecepcaoCompraItens.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                   ');
    Query.SQL.Add('    tb_recepcao_compra_item.rcoi_recepcao_compra,                        ');
    Query.SQL.Add('    tb_recepcao_compra_item.rcoi_lote,                                   ');
    Query.SQL.Add('    tb_recepcao_compra_item.rcoi_descricao                               ');
    Query.SQL.Add('from tb_recepcao_compra_item                                             ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('  (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa)                 ');
    Query.SQL.Add('and                                                                      ');
    Query.SQL.Add('  (tb_recepcao_compra_item.rcoi_recepcao_compra = :rcoi_recepcao_compra) ');
    Query.ParamByName('rcoi_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcoi_recepcao_compra').AsInteger := pEtiquetaItens;
    Query.ParamByName('rcoi_sequencia').AsInteger       := pSequenciaItens;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vObjEtiquetaItens.rcoi_recepcao_compra  := Query.FieldByName('rcoi_recepcao_compra').AsInteger;
      vObjEtiquetaItens.rcoi_lote             := Query.FieldByName('rcoi_lote').Asstring;
      vObjEtiquetaItens.rcoi_descricao        := Query.FieldByName('rcoi_descricao').AsString;
    end
    else
      vObjEtiquetaItens.rcoi_recepcao_compra := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjEtiquetaItens;
end;


end.
