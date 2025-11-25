unit UClassCaixa;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Forms;

Type
  TCaixa = Class
  Protected
    FPCaxId: Integer;
    FPCaxNome: string;
    FPCaxStatus: string;
    FPCaxTipo: string;
    FPCaxContaAtivo: Integer;
    FPCaxUsuario: integer;
    FPCaxSaldo: Currency;
  Published
    property PCaxId            : Integer read FPCaxId           write FPCaxId;
    property PCaxTipo          : string read FPCaxTipo          write FPCaxTipo;
    property PCaxNome          : string read FPCaxNome          write FPCaxNome;
    property PCaxStatus        : string read FPCaxStatus        write FPCaxStatus;
    property PCaxContaAtivo    : Integer read FPCaxContaAtivo   write FPCaxContaAtivo;
    property PCaxUsuario       : Integer read FPCaxUsuario write FPCaxUsuario;
    property PCaxSaldo         : Currency read FPCaxSaldo write FPCaxSaldo;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosCaixa(pCaixa: Integer; pUsuario: Integer = 0): TCaixa;
  function RetornarQueryPesquisa(pTipo: string = 'P'): TFDQuery; // T - Todos, B - Publico, ,
  procedure FecharQueryPesquisa();

  procedure AbrirQueryMovimentacaoCaixa(pCaixa: Integer; pDataInicial, pDataFinal: TDate);
  function RetornaCaixaPadrao(): integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMCaixa, UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMCaixa.fdqryLISTA_CAIXA.Close;
  DMCaixa.fdqryLISTA_CAIXA.ParamByName('pcax_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCaixa.fdqryLISTA_CAIXA.Open();
end;

procedure FecharQueryLista;
begin
  DMCaixa.fdqryLISTA_CAIXA.Close;
  if (DMCaixa.fdtrnsctnCaixa.Active) then
    DMCaixa.fdtrnsctnCaixa.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCaixa.fdqryLISTA_CAIXA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCaixa.fdqryLISTA_CAIXA);
  DMCaixa.fdqryLISTA_CAIXA.SQL.Clear;
  DMCaixa.fdqryLISTA_CAIXA.SQL.Add(SqlPadrao);
  DMCaixa.fdqryLISTA_CAIXA.SQL.Add(' where (tb_caixa.pcax_empresa = '+ IntToStr(TGlobal.GetInstance.EmpId)+ ' )');
  if (pValor <> EmptyStr) then
    DMCaixa.fdqryLISTA_CAIXA.SQL.Add(' and (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCaixa.fdqryLISTA_CAIXA.SQL.Add(' order by tb_caixa.pcax_descricao');
  DMCaixa.fdqryLISTA_CAIXA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCaixa.fdqryTB_CAIXA.Close;
  DMCaixa.fdqryTB_CAIXA.ParamByName('pcax_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCaixa.fdqryTB_CAIXA.ParamByName('pcax_id').AsInteger := pAbertura.pInteger01;
  DMCaixa.fdqryTB_CAIXA.Open;

  UClassCaixa.AbrirQueryMovimentacaoCaixa(DMCaixa.fdqryTB_CAIXACAX_ID.AsInteger, 0, 0);

  if (DMCaixa.fdqryTB_CAIXACAX_TIPO.AsString = 'P') then
    UClassCaixa.AbrirQueryMovimentacaoCaixa(DMCaixa.fdqryTB_CAIXACAX_ID.AsInteger, 0, 0);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCaxID, vCaxDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCaxID := DMCaixa.fdqryTB_CAIXACAX_ID.AsString;
    vCaxDesc := DMCaixa.fdqryTB_CAIXACAX_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCaixa.fdqryTB_CAIXA.State in [dsEdit, dsInsert]) then
        DMCaixa.fdqryTB_CAIXA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMCaixa.fdqryTB_CAIXA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCaixa.fdqryTB_CAIXA;
      UClassAuditoria.AuditarQuery('TB_CAIXA', 'CAIXA', vCaxID, vCaxDesc, Acao, getNow, QryAnterior, QryNovo, DMCaixa.fdtrnsctnCaixa, TGlobal.GetInstance.UsuId);
    end;
    if (DMCaixa.fdtrnsctnCaixa.Active) then
      DMCaixa.fdtrnsctnCaixa.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCaixa.fdqryTB_CAIXA.State in [dsEdit]) then
      DMCaixa.fdqryTB_CAIXA.Cancel;
    if (DMCaixa.fdtrnsctnCaixa.Active) then
      DMCaixa.fdtrnsctnCaixa.Rollback;
  end;
  DMCaixa.fdqryTB_CAIXA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCaixa.fdtrnsctnCaixa.StartTransaction;
  DMCaixa.fdqryTB_CAIXA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCaixa.fdqryTB_CAIXA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCaixa.fdqryTB_CAIXACAX_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCaixa.fdqryTB_CAIXACAX_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CAIXA');
    DMCaixa.fdqryTB_CAIXACAX_STATUS.AsString := 'A';
    DMCaixa.fdqryTB_CAIXACAX_TIPO.AsString := 'C';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCaixa.fdtrnsctnCaixa;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCaixa.fdqryTB_CAIXA.SQL.Text;
    QryAnterior.ParamByName('pcax_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pcax_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMCaixa.fdqryTB_CAIXA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosCaixa(pCaixa: Integer; pUsuario: Integer = 0): TCaixa;
var
  Query: TFDQuery;
  vCaixa: TCaixa;
begin
  vCaixa := TCaixa.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCaixa.fdtrnsctnCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                                                    ');
    Query.SQL.Add('     tb_caixa.*,                                                                                   ');
    Query.SQL.Add('    (select coalesce(valor_saldo, 0) from sp_saldo_conta_caixa(tb_caixa.cax_empresa,               ');
    Query.SQL.Add('                                                               tb_caixa.cax_id)) as VALOR_SALDO    ');
    Query.SQL.Add('from tb_caixa                                                                                      ');
    Query.SQL.Add('where                                                                                              ');
    Query.SQL.Add('      (tb_caixa.cax_empresa = :cax_empresa)                                                        ');

    if (pCaixa > 0) then
    begin
      Query.SQL.Add('  and (tb_caixa.cax_id = :cax_id)                      ');
      Query.ParamByName('cax_id').AsInteger := pCaixa;
    end;

    if (pUsuario > 0) then
    begin
      Query.SQL.Add('  and (tb_caixa.cax_usuario = :cax_usuario)                        ');
      Query.ParamByName('cax_usuario').AsInteger := pUsuario;
    end;

    Query.ParamByName('cax_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vCaixa.PCaxId            := Query.FieldByName('cax_id').AsInteger;
      vCaixa.PCaxNome          := Query.FieldByName('cax_descricao').AsString;
      vCaixa.PCaxStatus        := Query.FieldByName('cax_status').AsString;
      vCaixa.PCaxTipo          := Query.FieldByName('cax_tipo').AsString;
      vCaixa.PCaxContaAtivo    := Query.FieldByName('cax_conta_ativo').AsInteger;
      vCaixa.PCaxUsuario       := Query.FieldByName('cax_usuario').AsInteger;
      vCaixa.PCaxSaldo         := Query.FieldByName('VALOR_SALDO').AsCurrency;
    end
    else
      vCaixa.FPCaxId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCaixa;
end;

function RetornarQueryPesquisa(pTipo: string = 'P'): TFDQuery; // T - Todos, B - Publico, ,
var
  SqlPadrao: String;
begin
  DMCaixa.fdqryPESQUISA_CAIXA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCaixa.fdqryPESQUISA_CAIXA);
  DMCaixa.fdqryPESQUISA_CAIXA.SQL.Clear;
  DMCaixa.fdqryPESQUISA_CAIXA.SQL.Add(SqlPadrao);

  DMCaixa.fdqryPESQUISA_CAIXA.SQL.Add(' where                                       ');
  DMCaixa.fdqryPESQUISA_CAIXA.SQL.Add('       (tb_caixa.cax_empresa = :cax_empresa) ');
  DMCaixa.fdqryPESQUISA_CAIXA.SQL.Add('     and                                     ');
  DMCaixa.fdqryPESQUISA_CAIXA.SQL.Add('       (tb_caixa.cax_status <> ''I'')        ');

//  if (pTipo = 'P') then
//    DMCaixa.fdqryPESQUISA_CAIXA.SQL.Add('   and (tb_caixa.cax_tipo <> ''P'')        ');

  DMCaixa.fdqryPESQUISA_CAIXA.SQL.Add(' order by tb_caixa.cax_descricao             ');

  DMCaixa.fdqryPESQUISA_CAIXA.ParamByName('cax_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMCaixa.fdqryPESQUISA_CAIXA;
end;

procedure FecharQueryPesquisa();
begin
  DMCaixa.fdqryPESQUISA_CAIXA.Close;
end;

procedure AbrirQueryMovimentacaoCaixa(pCaixa: Integer; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA);
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Clear;
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(SqlPadrao);
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' where (tb_movimento_caixa.mov_empresa = :mov_empresa) ');
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_caixa = :mov_caixa)       ');
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_especie_moeda = ''DN'')   ');
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_status <> ''C'')          ');
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_origem <> ''SD.FINAL'')   ');

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' order by tb_movimento_caixa.mov_id desc ');

  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcontacaixa.txt');

  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_caixa').AsInteger := pCaixa;
  DMCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Open();
end;

function RetornaCaixaPadrao(): integer;
var
  Query: TFDQuery;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCaixa.fdtrnsctnCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_caixa.cax_id                                       ');
    Query.SQL.Add('from tb_caixa                                             ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_caixa.cax_empresa = :cax_empresa)              ');
    Query.ParamByName('cax_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;

    if (Query.RecordCount = 1) then
      Result := Query.FieldByName('cax_id').AsInteger;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
