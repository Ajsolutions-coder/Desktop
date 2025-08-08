unit UClassProcedimento;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.IniFiles,
     System.Classes;

Type
  TProcedimento = Class
  Protected
    FProCodigo: string;
    FProDescricao: string;
    FProVl_SH: Currency;
    FProVl_SA: Currency;
    FProVl_SP: Currency;

  Published
    property PProCodigo : string read FProCodigo write FProCodigo;
    property PProDescricao : string read FProDescricao write FProDescricao;
    property PProVl_SH : Currency read FProVl_SH write FProVl_SH;
    property PProVl_SA : Currency read FProVl_SA write FProVl_SA;
    property PProVl_SP : Currency read FProVl_SP write FProVl_SP;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosProcedimento(pProcedimento: string): TProcedimento;
  function RetornaQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa;

  procedure SalvarDadosArquivo(pLinha: string);
  function NumeroDeLinhasTXT(lcPath: String): Integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UDMProcedimento;

procedure AbrirQueryLista;
begin
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.Close;
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.ParamByName('pro_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.Open();
end;

procedure FecharQueryLista;
begin
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.Close;
  if (DMProcedimento.fdtrnsProcedimento.Active) then
    DMProcedimento.fdtrnsProcedimento.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProcedimento.fdqryLISTA_PROCEDIMENTO);
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.SQL.Clear;
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.SQL.Add(SqlPadrao);
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.SQL.Add(' where ( tb_procedimento.pro_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMProcedimento.fdqryLISTA_PROCEDIMENTO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.SQL.Add(' order by tb_procedimento.pro_no_procedimento');
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProcedimento.fdqryTB_PROCEDIMENTO.Close;
  DMProcedimento.fdqryTB_PROCEDIMENTO.ParamByName('pro_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProcedimento.fdqryTB_PROCEDIMENTO.ParamByName('pro_co_procedimento').AsString := pAbertura.pString01;
  DMProcedimento.fdqryTB_PROCEDIMENTO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vProID, vProDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vProID := DMProcedimento.fdqryTB_PROCEDIMENTOPRO_CO_PROCEDIMENTO.AsString;
    vProDesc := DMProcedimento.fdqryTB_PROCEDIMENTOPRO_NO_PROCEDIMENTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProcedimento.fdqryTB_PROCEDIMENTO.State in [dsEdit, dsInsert]) then
        DMProcedimento.fdqryTB_PROCEDIMENTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMProcedimento.fdqryTB_PROCEDIMENTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProcedimento.fdqryTB_PROCEDIMENTO;
      UClassAuditoria.AuditarQuery('TB_PROCEDIMENTO', 'PROCEDIMENTO', vProID, vProDesc, Acao, getNow, QryAnterior, QryNovo, DMProcedimento.fdtrnsProcedimento, TGlobal.GetInstance.UsuId);
    end;
    if (DMProcedimento.fdtrnsProcedimento.Active) then
      DMProcedimento.fdtrnsProcedimento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProcedimento.fdqryTB_PROCEDIMENTO.State in [dsEdit]) then
      DMProcedimento.fdqryTB_PROCEDIMENTO.Cancel;
    if (DMProcedimento.fdtrnsProcedimento.Active) then
      DMProcedimento.fdtrnsProcedimento.Rollback;
  end;
  DMProcedimento.fdqryTB_PROCEDIMENTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProcedimento.fdtrnsProcedimento.StartTransaction;
  DMProcedimento.fdqryTB_PROCEDIMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProcedimento.fdqryTB_PROCEDIMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProcedimento.fdqryTB_PROCEDIMENTOPRO_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProcedimento.fdqryTB_PROCEDIMENTOPRO_STATUS.AsString := 'A';

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProcedimento.fdtrnsProcedimento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProcedimento.fdqryTB_PROCEDIMENTO.SQL.Text;
    QryAnterior.ParamByName('pro_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pro_co_procedimento').AsString := pAbertura.pString01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMProcedimento.fdqryTB_PROCEDIMENTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosProcedimento(pProcedimento: string): TProcedimento;
var
  Query: TFDQuery;
  vProcedimento: TProcedimento;
begin
  vProcedimento := TProcedimento.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProcedimento.fdtrnsProcedimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_procedimento.pro_co_procedimento,                  ');
    Query.SQL.Add('    tb_procedimento.pro_no_procedimento,                  ');
    Query.SQL.Add('    tb_procedimento.pro_vl_sh,                            ');
    Query.SQL.Add('    tb_procedimento.pro_vl_sa,                            ');
    Query.SQL.Add('    tb_procedimento.pro_vl_sp                             ');
    Query.SQL.Add('from tb_procedimento                                      ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_procedimento.pro_empresa = :pro_empresa)        ');
    Query.SQL.Add('   and (tb_procedimento.pro_co_procedimento = :pro_id)    ');
    Query.ParamByName('pro_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pro_id').AsString       := pProcedimento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProcedimento.PProCodigo := Query.FieldByName('pro_co_procedimento').AsString;
      vProcedimento.PProDescricao := Query.FieldByName('pro_no_procedimento').AsString;
      vProcedimento.PProVl_SH := Query.FieldByName('pro_vl_sh').AsCurrency;
      vProcedimento.PProVl_SA := Query.FieldByName('pro_vl_sa').AsCurrency;
      vProcedimento.PProVl_SP := Query.FieldByName('pro_vl_sp').AsCurrency;
    end
    else
      vProcedimento.PProCodigo := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProcedimento;
end;

procedure SalvarDadosArquivo(pLinha: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProcedimento.fdtrnsProcedimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_PROCEDIMENTO (PRO_EMPRESA,                       ');
    Query.SQL.Add('                                        PRO_CO_PROCEDIMENTO,               ');
    Query.SQL.Add('                                        PRO_NO_PROCEDIMENTO,               ');
    Query.SQL.Add('                                        PRO_TP_COMPLEXIBILIDADE,           ');
    Query.SQL.Add('                                        PRO_TP_SEXO,                       ');
    Query.SQL.Add('                                        PRO_QT_MAXIMA_EXECUCAO,            ');
    Query.SQL.Add('                                        PRO_QT_DIAS_PERMANENCIA,           ');
    Query.SQL.Add('                                        PRO_QT_PONTOS,                     ');
    Query.SQL.Add('                                        PRO_VL_IDADE_MINIMA,               ');
    Query.SQL.Add('                                        PRO_VL_IDADE_MAXIMA,               ');
    Query.SQL.Add('                                        PRO_VL_SH,                         ');
    Query.SQL.Add('                                        PRO_VL_SA,                         ');
    Query.SQL.Add('                                        PRO_VL_SP,                         ');
    Query.SQL.Add('                                        PRO_CO_FINANCIAMENTO,              ');
    Query.SQL.Add('                                        PRO_CO_RUBRICA,                    ');
    Query.SQL.Add('                                        PRO_DT_COMPETENCIA,                ');
    Query.SQL.Add('                                        PRO_STATUS)                        ');
    Query.SQL.Add('                                values (:PRO_EMPRESA,                      ');
    Query.SQL.Add('                                        :PRO_CO_PROCEDIMENTO,              ');
    Query.SQL.Add('                                        :PRO_NO_PROCEDIMENTO,              ');
    Query.SQL.Add('                                        :PRO_TP_COMPLEXIBILIDADE,          ');
    Query.SQL.Add('                                        :PRO_TP_SEXO,                      ');
    Query.SQL.Add('                                        :PRO_QT_MAXIMA_EXECUCAO,           ');
    Query.SQL.Add('                                        :PRO_QT_DIAS_PERMANENCIA,          ');
    Query.SQL.Add('                                        :PRO_QT_PONTOS,                    ');
    Query.SQL.Add('                                        :PRO_VL_IDADE_MINIMA,              ');
    Query.SQL.Add('                                        :PRO_VL_IDADE_MAXIMA,              ');
    Query.SQL.Add('                                        :PRO_VL_SH,                        ');
    Query.SQL.Add('                                        :PRO_VL_SA,                        ');
    Query.SQL.Add('                                        :PRO_VL_SP,                        ');
    Query.SQL.Add('                                        :PRO_CO_FINANCIAMENTO,             ');
    Query.SQL.Add('                                        :PRO_CO_RUBRICA,                   ');
    Query.SQL.Add('                                        :PRO_DT_COMPETENCIA,               ');
    Query.SQL.Add('                                        :PRO_STATUS)                       ');
    Query.SQL.Add(' matching (PRO_EMPRESA, PRO_CO_PROCEDIMENTO)                               ');
    Query.ParamByName('PRO_EMPRESA').AsInteger            := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRO_CO_PROCEDIMENTO').AsString     := Trim(Copy(pLinha, 1, 10));
    Query.ParamByName('PRO_NO_PROCEDIMENTO').AsString     := TGlobal.GetInstance.SubstituirCaracterEspecial(Trim(Copy(pLinha, 11, 250)), True);
    Query.ParamByName('PRO_TP_COMPLEXIBILIDADE').AsString := Copy(pLinha, 261, 1);
    Query.ParamByName('PRO_TP_SEXO').AsString             := Copy(pLinha, 262, 1);
    Query.ParamByName('PRO_QT_MAXIMA_EXECUCAO').AsString  := Copy(pLinha, 263, 4);
    Query.ParamByName('PRO_QT_DIAS_PERMANENCIA').AsString := Copy(pLinha, 267, 4);
    Query.ParamByName('PRO_QT_PONTOS').AsString           := Copy(pLinha, 271, 4);
    Query.ParamByName('PRO_VL_IDADE_MINIMA').AsString     := Copy(pLinha, 275, 4);
    Query.ParamByName('PRO_VL_IDADE_MAXIMA').AsString     := Copy(pLinha, 279, 4);
    Query.ParamByName('PRO_VL_SH').AsCurrency             := (StrToFloat(Copy(pLinha, 283, 10)) / 100);
    Query.ParamByName('PRO_VL_SA').AsCurrency             := (StrToFloat(Copy(pLinha, 293, 10)) / 100);
    Query.ParamByName('PRO_VL_SP').AsCurrency             := (StrToFloat(Copy(pLinha, 303, 10)) / 100);
    Query.ParamByName('PRO_CO_FINANCIAMENTO').AsString    := Copy(pLinha, 313, 2);
    Query.ParamByName('PRO_CO_RUBRICA').AsString          := Copy(pLinha, 315, 6);
    Query.ParamByName('PRO_DT_COMPETENCIA').AsString      := Copy(pLinha, 325, 6);
    Query.ParamByName('PRO_STATUS').AsString              := 'A';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function NumeroDeLinhasTXT(lcPath: String): Integer;
Var
  aList: TStringList;
Begin
  // Verifico se o arquivo está onde foi passado pelo parâmetro
  if FileExists( lcPath ) then
  Begin
    // Crio a lista que receberá o arquivo
    aList := TStringList.Create;
    Try
      // Carrego o arquivo para dentro da lista
      aList.LoadFromFile(lcPath);
      // Retorno o número de linhas que o arquivo contem
      Result := aList.Count;
    Finally
      // Destruo o objeto
      FreeAndNil(aList);
    End;
  End
  Else
  Begin
    // Caso eu não encontre o arquivo retorno 0.
    Result := 0;
  End;
End;

function RetornaQueryPesquisa(): TFDQuery;
begin
  DMProcedimento.fdqryPESQUISA_PROCEDIMENTO.ParamByName('pro_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMProcedimento.fdqryPESQUISA_PROCEDIMENTO;
end;

procedure FecharQueryPesquisa;
begin
  DMProcedimento.fdqryPESQUISA_PROCEDIMENTO.Close;
end;

end.
