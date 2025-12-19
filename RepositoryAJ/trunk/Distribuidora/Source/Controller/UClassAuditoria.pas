unit UClassAuditoria;

interface

uses FireDAC.Comp.Client, System.SysUtils, db, UClassGlobal, UDMAuditoria, UDMBase, Classes, Forms, Controls;

Type
  TAuditoria = Class
  Protected
    FAudEmpresa     : Integer;
    FAudTabela      : string;
    FAudIdRegistro  : string;
    FAudSeq         : Integer;
    FAudTabelaDesc  : string;
    FAudDescRegistro  : string;
    FAudCampo       : string;
    FAudCampoDesc   : string;
    FAudValorAntigo : string;
    FAudValorNovo   : string;
    FAudAcao        : string;
    FAudDtLancamento: TDateTime;
    FAudDtAcao      : TDate;
    FAudUsuario     : Integer;
    FAudUsuarioCan  : string;
  Published
    property  AudEmpresa     : Integer    read FAudEmpresa     write FAudEmpresa    ;
    property  AudTabela      : string     read FAudTabela      write FAudTabela     ;
    property  AudIdRegistro  : string     read FAudIdRegistro  write FAudIdRegistro ;
    property  AudSeq         : Integer    read FAudSeq         write FAudSeq        ;
    property  AudTabelaDesc  : string     read FAudTabelaDesc  write FAudTabelaDesc ;
    property  AudDescRegistro  : string     read FAudDescRegistro  write FAudDescRegistro ;
    property  AudCampo       : string     read FAudCampo       write FAudCampo      ;
    property  AudCampoDesc   : string     read FAudCampoDesc   write FAudCampoDesc  ;
    property  AudValorAntigo : string     read FAudValorAntigo write FAudValorAntigo;
    property  AudValorNovo   : string     read FAudValorNovo   write FAudValorNovo  ;
    property  AudAcao        : string     read FAudAcao        write FAudAcao       ;
    property  AudDtLancamento: TDateTime  read FAudDtLancamento write FAudDtLancamento ;
    property  AudDtAcao      : TDate      read FAudDtAcao      write FAudDtAcao     ;
    property  AudUsuario     : Integer    read FAudUsuario     write FAudUsuario    ;
    property  AudUsuarioCan  : string     read FAudUsuarioCan  write FAudUsuarioCan    ;

  End;

  procedure AbrirQueryLista;
  procedure AbrirQueryListaItem;
  procedure FecharQueryLista;
  procedure AbrirQueryAuditoriaRegistro(pTabela, pRegistro: String; pTransacao: TFDTransaction);
  procedure FecharQueryAuditoriaRegistro;
  procedure FiltrarQueryAuditoria(pAcao, pTabela, pCodigo, pUsuario: string; pDataInicial, pDataFinal: TDate);
  procedure AuditarQuery(pTabela, pTabelaDesc, pIdRegistro, pDescRegistro, pAcao: string; pDataAcao: TDateTime; QryAnterior, QryAtual: TFDQuery; pTransacao: TFDTransaction; pUsuario: Integer; pUsuarioCan: string = '');
  procedure IncluirRegistroAuditoria(pAuditoria: TAuditoria; pTransacao: TFDTransaction);
  procedure IncluirRegistroAuditoriaItem(pAuditoria: TAuditoria; pTransacao: TFDTransaction);
  function SequencialAuditoria(pTabela, pIdRegistro: string; pTransacao: TFDTransaction): Integer;
  procedure AbrirQueryComboboxTabela; //Query para alimentar combobox da tela de Filtro

  procedure AbrirQueryRelHistoricoPreco(pProduto: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelCancelPreVenda(pUsuario: string; pDataInicial, pDataFinal: TDate);
  function AbrirAuditoria(AOwner: TComponent; pAbertura: TParametro): integer;

implementation

uses UManAuditoria;


procedure AbrirQueryLista;
begin
  DMAuditoria.fdqryLISTA_AUDITORIA.ParamByName('aud_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMAuditoria.fdqryLISTA_AUDITORIA.ParamByName('aud_dt_acao').AsDate := getDate;
  DMAuditoria.fdqryLISTA_AUDITORIA.Open();
  AbrirQueryListaItem;
end;

procedure AbrirQueryListaItem;
begin
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.ParamByName('aud_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.ParamByName('aud_dt_acao').AsDate := getDate;
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.Open();
end;

procedure FecharQueryLista;
begin
  // Fechar Query que alimenta Combobox de Tabela na tela de filtro
  if (DMAuditoria.fdqryAUDITORIA_TABELAS.Active) then
    DMAuditoria.fdqryAUDITORIA_TABELAS.Close;

  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.Close;
  DMAuditoria.fdqryLISTA_AUDITORIA.Close;
  if (DMAuditoria.fdtrnsAuditoria.Active) then
    DMAuditoria.fdtrnsAuditoria.Commit;
end;

procedure AbrirQueryAuditoriaRegistro(pTabela, pRegistro: String; pTransacao: TFDTransaction);
begin
  // Abrir Query Auditoria Registro
  DMAuditoria.fdqryAUDITORIA_REGISTRO.Transaction := pTransacao;
  DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
  DMAuditoria.fdqryAUDITORIA_REGISTRO.ParamByName('aud_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
  DMAuditoria.fdqryAUDITORIA_REGISTRO.ParamByName('aud_tabela').AsString      := pTabela;
  DMAuditoria.fdqryAUDITORIA_REGISTRO.ParamByName('aud_id_registro').AsString := pRegistro;
  DMAuditoria.fdqryAUDITORIA_REGISTRO.Open();
  // Abrir Query Auditoria Registro Item
  DMAuditoria.fdqryAUDITORIA_REGISTRO_ITEM.Transaction := pTransacao;
  DMAuditoria.fdqryAUDITORIA_REGISTRO_ITEM.Close;
  DMAuditoria.fdqryAUDITORIA_REGISTRO_ITEM.ParamByName('audi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
  DMAuditoria.fdqryAUDITORIA_REGISTRO_ITEM.ParamByName('audi_tabela').AsString      := pTabela;
  DMAuditoria.fdqryAUDITORIA_REGISTRO_ITEM.ParamByName('audi_id_registro').AsString := pRegistro;
  DMAuditoria.fdqryAUDITORIA_REGISTRO_ITEM.Open();
end;

procedure FecharQueryAuditoriaRegistro;
begin
  DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
  DMAuditoria.fdqryAUDITORIA_REGISTRO_ITEM.Close;
end;

procedure FiltrarQueryAuditoria(pAcao, pTabela, pCodigo, pUsuario: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao, SqlPadraoItem, SqlCondicoes: String;
begin
  // Filtrar Query Auditoria Item assim como filtrar a Query Auditoria para fazer mestre detalhe no cxGrid
  DMAuditoria.fdqryLISTA_AUDITORIA.Close;
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAuditoria.fdqryLISTA_AUDITORIA);
  SqlPadraoItem := TGlobal.GetInstance.RetornarCorpoSql(DMAuditoria.fdqryLISTA_AUDITORIA_ITEM);
  DMAuditoria.fdqryLISTA_AUDITORIA.SQL.Clear;
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.SQL.Clear;
  DMAuditoria.fdqryLISTA_AUDITORIA.SQL.Add(SqlPadrao);
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.SQL.Add(SqlPadraoItem);

  SqlCondicoes := ' where (tb_auditoria.aud_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )';

  if (pAcao <> EmptyStr) then
    SqlCondicoes := SqlCondicoes + ' and (tb_auditoria.aud_acao = ' + QuotedStr(pAcao) + ')';

  if (pTabela <> EmptyStr) then
    SqlCondicoes := SqlCondicoes + ' and (tb_auditoria.aud_tabela = ' + QuotedStr(pTabela) + ')';

  if (pCodigo <> EmptyStr) then
    SqlCondicoes := SqlCondicoes + ' and (tb_auditoria.aud_id_registro = ' + QuotedStr(pCodigo) + ')';

  if (pUsuario <> EmptyStr) then
    SqlCondicoes := SqlCondicoes + ' and (tb_auditoria.aud_usuario = ' + QuotedStr(pUsuario)  + ')';

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    SqlCondicoes := SqlCondicoes + ' and (tb_auditoria.aud_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')';

  SqlCondicoes := SqlCondicoes + ' order by tb_auditoria.aud_dt_lancamento desc';

//  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM..SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMAuditoria.fdqryLISTA_AUDITORIA.SQL.Add(SqlCondicoes);
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.SQL.Add(SqlCondicoes);
  DMAuditoria.fdqryLISTA_AUDITORIA.Open();
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.Open();
end;

procedure AuditarQuery(pTabela,
                       pTabelaDesc,
                       pIdRegistro,
                       pDescRegistro,
                       pAcao: string;
                       pDataAcao: TDateTime;
                       QryAnterior,
                       QryAtual: TFDQuery;
                       pTransacao: TFDTransaction;
                       pUsuario: Integer;
                       pUsuarioCan: string = '');
var
  i, j, vSequencia: integer;
  vObjAuditoria: TAuditoria;
  vValorAntigo, vValorNovo: string;
  pAudPai: Boolean; // Registro pai já incluído
begin
  // Auditar Alterações
  if (pAcao = 'A') and (QryAtual <> nil) and (QryAnterior <> nil)then
  begin
    // Varre Query Atual
    pAudPai := False;
    vSequencia := 0;
    for i := 0 to QryAtual.Fields.Count - 1 do
    begin
      // Varre Query antes das Alterações
      for j := 0 to QryAnterior.Fields.Count - 1 do
      begin
        // Se encontrar o field de mesmo nome na Query Atual e na Query Antes das alterações e valor dos fields forem diferente
        // e field for visível Grava auditoria
        if (QryAtual.Fields[i].FieldName = QryAnterior.Fields[j].FieldName)
          and (QryAtual.Fields[i].AsString <> QryAnterior.Fields[j].AsString) and QryAtual.Fields[i].Visible then
        begin
          if (QryAtual.Fields[i].DataType in [ftFloat, ftCurrency, ftBCD]) then
          begin
            vValorAntigo := FormatFloat(TNumericField(QryAtual.Fields[i]).DisplayFormat, QryAnterior.Fields[j].AsFloat);
            vValorNovo := FormatFloat(TNumericField(QryAtual.Fields[i]).DisplayFormat, QryAtual.Fields[i].AsFloat);
          end
          else
          begin
            vValorAntigo := Copy(QryAnterior.Fields[j].AsString, 01, 100);
            vValorNovo := Copy(QryAtual.Fields[i].AsString, 01, 100);
          end;
          vObjAuditoria := TAuditoria.Create;
          vObjAuditoria.AudTabela      := pTabela;
          vObjAuditoria.AudIdRegistro  := pIdRegistro;
          // Se sequencia ainda não obtido buscar proximo sequencial
          if (vSequencia = 0) then
            vSequencia := SequencialAuditoria(pTabela, pIdRegistro, pTransacao);
          vObjAuditoria.AudSeq          := vSequencia;
          vObjAuditoria.AudDescRegistro := pDescRegistro;
          vObjAuditoria.AudTabelaDesc  := pTabelaDesc;
          vObjAuditoria.AudCampo       := QryAtual.Fields[i].FieldName;
          vObjAuditoria.AudCampoDesc   := QryAtual.Fields[i].DisplayName;
          vObjAuditoria.AudValorAntigo := vValorAntigo;
          vObjAuditoria.AudValorNovo   := vValorNovo;
          vObjAuditoria.AudAcao        := pAcao;
          vObjAuditoria.AudDtAcao      := getDate;
          vObjAuditoria.AudDtLancamento := pDataAcao;
          vObjAuditoria.AudUsuario      := pUsuario;
          vObjAuditoria.AudUsuarioCan   := pUsuarioCan;
          if not(pAudPai) then
          begin
            IncluirRegistroAuditoria(vObjAuditoria, pTransacao);
            pAudPai := True;
          end;
          IncluirRegistroAuditoriaItem(vObjAuditoria, pTransacao);
        end;
      end;
    end;
    QryAnterior := nil;
    QryAtual := nil;
  end
  // Auditar Inclusão, Exclusão e Cancelamento
  else
  begin
    vObjAuditoria := TAuditoria.Create;
    try
      vObjAuditoria.AudTabela      := pTabela;
      vObjAuditoria.AudIdRegistro  := pIdRegistro;
      vObjAuditoria.AudSeq         := SequencialAuditoria(pTabela, pIdRegistro, pTransacao);
      vObjAuditoria.AudDescRegistro := pDescRegistro;
      vObjAuditoria.AudTabelaDesc  := pTabelaDesc;
      vObjAuditoria.AudCampo       := EmptyStr;
      vObjAuditoria.AudCampoDesc   := EmptyStr;
      vObjAuditoria.AudValorAntigo := EmptyStr;
      vObjAuditoria.AudValorAntigo := EmptyStr;
      vObjAuditoria.AudAcao        := pAcao;
      vObjAuditoria.AudDtAcao      := getDate;
      vObjAuditoria.AudDtLancamento := pDataAcao;
      vObjAuditoria.AudUsuario      := pUsuario;
      vObjAuditoria.AudUsuarioCan   := pUsuarioCan;
      IncluirRegistroAuditoria(vObjAuditoria, pTransacao);
    finally
      FreeAndNil(vObjAuditoria);
    end;
  end;
end;

procedure IncluirRegistroAuditoria(pAuditoria: TAuditoria; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_AUDITORIA (AUD_EMPRESA,          ');
    Query.SQL.Add('                          AUD_TABELA,           ');
    Query.SQL.Add('                          AUD_ID_REGISTRO,      ');
    Query.SQL.Add('                          AUD_SEQUENCIA,        ');
    Query.SQL.Add('                          AUD_TABELA_DESC,      ');
    Query.SQL.Add('                          AUD_DESC_REGISTRO,    ');
    Query.SQL.Add('                          AUD_ACAO,             ');
    Query.SQL.Add('                          AUD_DT_LANCAMENTO,    ');
    Query.SQL.Add('                          AUD_DT_ACAO,          ');
    Query.SQL.Add('                          AUD_USUARIO,          ');
    Query.SQL.Add('                          AUD_USUARIO_CANCELOU) ');
    Query.SQL.Add('                 values (:AUD_EMPRESA,          ');
    Query.SQL.Add('                         :AUD_TABELA,           ');
    Query.SQL.Add('                         :AUD_ID_REGISTRO,      ');
    Query.SQL.Add('                         :AUD_SEQUENCIA,        ');
    Query.SQL.Add('                         :AUD_TABELA_DESC,      ');
    Query.SQL.Add('                         :AUD_DESC_REGISTRO,    ');
    Query.SQL.Add('                         :AUD_ACAO,             ');
    Query.SQL.Add('                         :AUD_DT_LANCAMENTO,    ');
    Query.SQL.Add('                         :AUD_DT_ACAO,          ');
    Query.SQL.Add('                         :AUD_USUARIO,          ');
    Query.SQL.Add('                         :AUD_USUARIO_CANCELOU) ');

    Query.ParamByName('AUD_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('AUD_TABELA').AsString       := pAuditoria.AudTabela;
    Query.ParamByName('AUD_ID_REGISTRO').AsString  := pAuditoria.AudIdRegistro;
    Query.ParamByName('AUD_SEQUENCIA').AsInteger   := pAuditoria.AudSeq;
    Query.ParamByName('AUD_TABELA_DESC').AsString  := pAuditoria.AudTabelaDesc;
    Query.ParamByName('AUD_DESC_REGISTRO').AsString  := pAuditoria.AudDescRegistro;
    Query.ParamByName('AUD_ACAO').AsString         := pAuditoria.AudAcao;
    Query.ParamByName('AUD_DT_LANCAMENTO').AsDateTime  := pAuditoria.AudDtLancamento;
    Query.ParamByName('AUD_DT_ACAO').AsDate        := pAuditoria.AudDtAcao;
    Query.ParamByName('AUD_USUARIO').AsInteger     := pAuditoria.AudUsuario ;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirRegistroAuditoriaItem(pAuditoria: TAuditoria; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_AUDITORIA_ITEM (AUDI_EMPRESA,        ');
    Query.SQL.Add('                               AUDI_TABELA,         ');
    Query.SQL.Add('                               AUDI_ID_REGISTRO,    ');
    Query.SQL.Add('                               AUDI_AUDITORIA,      ');
    Query.SQL.Add('                               AUDI_CAMPO,          ');
    Query.SQL.Add('                               AUDI_CAMPO_DESC,     ');
    Query.SQL.Add('                               AUDI_VALOR_ANTIGO,   ');
    Query.SQL.Add('                               AUDI_VALOR_NOVO)     ');
    Query.SQL.Add('                      values (:AUDI_EMPRESA,        ');
    Query.SQL.Add('                              :AUDI_TABELA,         ');
    Query.SQL.Add('                              :AUDI_ID_REGISTRO,    ');
    Query.SQL.Add('                              :AUDI_AUDITORIA,      ');
    Query.SQL.Add('                              :AUDI_CAMPO,          ');
    Query.SQL.Add('                              :AUDI_CAMPO_DESC,     ');
    Query.SQL.Add('                              :AUDI_VALOR_ANTIGO,   ');
    Query.SQL.Add('                              :AUDI_VALOR_NOVO)     ');

    Query.ParamByName('AUDI_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('AUDI_TABELA').AsString       := pAuditoria.AudTabela;
    Query.ParamByName('AUDI_ID_REGISTRO').AsString  := pAuditoria.AudIdRegistro;
    Query.ParamByName('AUDI_AUDITORIA').AsInteger   := pAuditoria.AudSeq;
    Query.ParamByName('AUDI_CAMPO').AsString        := pAuditoria.AudCampo;
    Query.ParamByName('AUDI_CAMPO_DESC').AsString   := pAuditoria.AudCampoDesc;
    Query.ParamByName('AUDI_VALOR_ANTIGO').AsString := pAuditoria.AudValorAntigo;
    Query.ParamByName('AUDI_VALOR_NOVO').AsString   := pAuditoria.AudValorNovo;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

function SequencialAuditoria(pTabela, pIdRegistro: string; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_auditoria.aud_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_auditoria                                                  ');
    Query.SQL.Add('where                                                              ');
    Query.SQL.Add('  (tb_auditoria.aud_empresa = :aud_empresa) and                    ');
    Query.SQL.Add('  (tb_auditoria.aud_tabela = :aud_tabela) and                      ');
    Query.SQL.Add('  (tb_auditoria.aud_id_registro = :aud_id_registro)                ');
    Query.ParamByName('aud_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('aud_tabela').AsString := pTabela;
    Query.ParamByName('aud_id_registro').AsString := pIdRegistro;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure AbrirQueryComboboxTabela; //Query para alimentar combobox da tela de Filtro
begin
  DMAuditoria.fdqryAUDITORIA_TABELAS.ParamByName('aud_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMAuditoria.fdqryAUDITORIA_TABELAS.Open;
end;

procedure AbrirQueryRelHistoricoPreco(pProduto: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAuditoria.fdqryREL_AUDI_HIST_PRECO);
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Clear;
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add(SqlPadrao);

  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add(' where                                                                         ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('  (                                                                            ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('     (tb_auditoria.aud_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')  ');

  if (pProduto <> EmptyStr) then
    DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add(pProduto);

  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('   and                                                                         ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('      ((tb_auditoria_item.audi_campo = ''PRD_PRECO_VENDA'')                    ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('   or                                                                          ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('      (tb_auditoria_item.audi_campo = ''PRD_PRECO_CUSTO''))                    ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('   and                                                                         ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('      (tb_auditoria.aud_tabela = ''TB_PRODUTO'')                               ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('   and                                                                         ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('      (tb_auditoria.aud_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('   and                                                                         ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('      ((tb_auditoria.aud_acao = ''A'')                                         ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('   or                                                                          ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('      (tb_auditoria.aud_acao = ''I''))                                         ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add('   )                                                                           ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.SQL.Add(' order by tb_auditoria_item.audi_auditoria desc, tb_auditoria.aud_dt_acao      ');
  DMAuditoria.fdqryREL_AUDI_HIST_PRECO.Open();
end;

procedure AbrirQueryRelCancelPreVenda(pUsuario: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
//  DMAuditoria.fdqryREL_VENDA_CANCEL.Close;
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Clear;
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('   select                                                                             ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     tb_orcamento.orc_id,                                                             ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     tb_orcamento.orc_dt_emissao,                                                     ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     tb_orcamento.orc_valor_total,                                                    ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     tb_orcamento.orc_cliente,                                                        ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                     ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     usu_orc.usu_nome as usu_logado,                                                  ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     coalesce(tb_orcamento.orc_usu_cancelou, ''VERSAO SEM INFORMACAO'') as orc_usu_cancelou    ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     (select cast(tb_auditoria.aud_dt_lancamento as time)                             ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('      from tb_auditoria                                                               ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('      where                                                                           ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('          (tb_auditoria.aud_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')  ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('        and                                                                           ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('          (tb_auditoria.aud_id_registro like tb_orcamento.orc_id)                     ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('        and                                                                           ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('          (tb_auditoria.aud_acao = ''C'')                                             ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('    ) as orc_hr_cancelado,                                                            ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     (select cast(tb_auditoria.aud_dt_lancamento as date)                             ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('      from tb_auditoria                                                               ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('      where                                                                           ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('          (tb_auditoria.aud_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')  ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('        and                                                                           ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('          (tb_auditoria.aud_id_registro like tb_orcamento.orc_id)                     ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('        and                                                                           ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('          (tb_auditoria.aud_acao = ''C'')                                             ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('    ) as orc_dt_cancelado                                                             ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add(' from tb_orcamento                                                                    ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('    left outer join tb_usuario usu_orc on (tb_orcamento.orc_usuario = usu_orc.usu_id) ');
//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('    left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.cli_id) ');

  DMAuditoria.fdqryREL_VENDA_CANCEL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAuditoria.fdqryREL_VENDA_CANCEL);
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Clear;
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add(SqlPadrao);

  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add(' where                                                                                ');
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')         ');
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('   and                                                                         ');
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')');
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('   and                                                                         ');
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     (tb_orcamento.orc_status = ''C'')                                         ');
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('   and                                                                         ');
  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add('     (tb_orcamento.orc_valor_total > 0)                                        ');

  if (pUsuario <> EmptyStr) then
    DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add(pUsuario);

  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.Add(' order by coalesce(tb_orcamento.orc_usu_cancelou, ''VERSAO SEM INFORMACAO''), tb_orcamento.orc_dt_emissao, tb_orcamento.orc_id  ');

//  DMAuditoria.fdqryREL_VENDA_CANCEL.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcancelvenda.txt');

  DMAuditoria.fdqryREL_VENDA_CANCEL.Open();

end;

function AbrirAuditoria(AOwner: TComponent; pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria');
  try

    FrmManAuditoria := TFrmManAuditoria.Create(AOwner, '', pAbertura);
    FrmManAuditoria.Show;
//    if (FrmManClassificacao.ShowModal = mrOk) then
//      result := FrmManClassificacao.ParametroAbertura.pInteger01
//    else
//      result := 0;
  finally
//    FreeAndNil(FrmManClassificacao);
  end;
end;
end.
