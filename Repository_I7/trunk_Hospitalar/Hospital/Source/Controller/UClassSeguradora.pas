unit UClassSeguradora;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

type
  TSeguradora = Class
  Protected
    FSegId: Integer;
    FSegNome: string;
    FSegCNPJ: string;
    FSegApolice: string;
    FSegAverbacao: string;
    FSegStatus: string;
   Published
    property SegId : Integer read FSegId write FSegId;
    property SegNome : string read FSegNome write FSegNome;
    property SegCNPJ : string read FSegCNPJ write FSegCNPJ;
    property SegApolice : string read FSegApolice write FSegApolice;
    property SegAverbacao : string read FSegAverbacao write FSegAverbacao;
    property SegStatus : string read FSegStatus write FSegStatus;
  end;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryPesquisa(pAcao: string);
  procedure FecharQueryPesquisa;
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornarDadosSeguradora(pCodigo: integer; pCnpj: String = ''): TSeguradora;
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  function RetornarQueryPesquisa(): TFDQuery;
  procedure AlterarSeguradoraPrincipal(pSeguradora: Integer; pPrincipal: string);
  function RetornarSeguradoraPrincipal(): TSeguradora;

var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMSeguradora;

procedure AbrirQueryLista;
begin
  DMSeguradora.fdqryLISTA_SEGURADORA.Close();
  DMSeguradora.fdqryLISTA_SEGURADORA.ParamByName('seg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSeguradora.fdqryLISTA_SEGURADORA.Open();
end;

procedure FecharQueryLista;
begin
  DMSeguradora.fdqryLISTA_SEGURADORA.Close;
  if (DMSeguradora.fdtrnsSeguradora.Active) then
    DMSeguradora.fdtrnsSeguradora.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMSeguradora.fdqryTB_SEGURADORA.Close;
  DMSeguradora.fdqryTB_SEGURADORA.ParamByName('seg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSeguradora.fdqryTB_SEGURADORA.ParamByName('seg_id').AsInteger := pAbertura.pInteger01;
  DMSeguradora.fdqryTB_SEGURADORA.Open;
end;

procedure AbrirQueryPesquisa(pAcao: string);
begin
  DMSeguradora.fdqryPESQUISA_SEGURADORA.Close;
  DMSeguradora.fdqryPESQUISA_SEGURADORA.ParamByName('pseg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSeguradora.fdqryPESQUISA_SEGURADORA.Open;
  DMSeguradora.fdqryPESQUISA_SEGURADORA.Filtered := False;
  if (pAcao = 'A') or (pAcao = 'I') then
  begin
    DMSeguradora.fdqryPESQUISA_SEGURADORA.Filter := 'seg_status = ''A''';
    DMSeguradora.fdqryPESQUISA_SEGURADORA.Filtered := True;
  end;
end;

procedure FecharQueryPesquisa;
begin
  DMSeguradora.fdqryPESQUISA_SEGURADORA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSeguradora.fdtrnsSeguradora.StartTransaction;
  DMSeguradora.fdqryTB_SEGURADORA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassSeguradora.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSeguradora.fdqryTB_SEGURADORA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMSeguradora.fdqryTB_SEGURADORASEG_EMPRESA.AsInteger := TGLobal.GetInstance.EmpId;
    DMSeguradora.fdqryTB_SEGURADORASEG_ID.AsInteger      := TGLobal.GetInstance.proximoID('TB_SEGURADORA', True);
    DMSeguradora.fdqryTB_SEGURADORASEG_STATUS.AsString   := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassSeguradora.AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSeguradora.fdtrnsSeguradora;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSeguradora.fdqryTB_SEGURADORA.SQL.Text;
    QryAnterior.ParamByName('seg_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMSeguradora.fdqryTB_SEGURADORA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    UClassSeguradora.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vSegID, vSegNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMSeguradora.fdqryTB_SEGURADORASEG_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vSegID   := DMSeguradora.fdqryTB_SEGURADORASEG_ID.AsString;
    vSegNome := DMSeguradora.fdqryTB_SEGURADORASEG_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSeguradora.fdqryTB_SEGURADORA.State in [dsEdit, dsInsert]) then
        DMSeguradora.fdqryTB_SEGURADORA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Usuairio
      DMSeguradora.fdqryTB_SEGURADORA.Delete;
    end;
      if (Acao <> 'V') then
    begin
      QryNovo := DMSeguradora.fdqryTB_SEGURADORA;
      UClassAuditoria.AuditarQuery('TB_SEGURADORA', 'SEGURADORA', vSegID, vSegNome, Acao, getNow, QryAnterior, QryNovo, DMSeguradora.fdtrnsSeguradora, TGlobal.GetInstance.UsuId);
    end;
    if (DMSeguradora.fdtrnsSeguradora.Active) then
        DMSeguradora.fdtrnsSeguradora.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSeguradora.fdqryTB_SEGURADORA.State in [dsEdit]) then
      DMSeguradora.fdqryTB_SEGURADORA.Cancel;
    if (DMSeguradora.fdtrnsSeguradora.Active) then
      DMSeguradora.fdtrnsSeguradora.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_SEGURADORA', vId, True);
  end;
  DMSeguradora.fdqryTB_SEGURADORA.Close;
end;


function RetornarDadosSeguradora(pCodigo: integer; pCnpj: String = ''): TSeguradora;
var
  Query: TFDQuery;
  vSeguradora: TSeguradora;
begin
  vSeguradora := TSeguradora.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSeguradora.fdtrnsSeguradora;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                           ');
    Query.SQL.Add('     tb_seguradora.seg_id,        ');
    Query.SQL.Add('     tb_seguradora.seg_status,    ');
    Query.SQL.Add('     tb_seguradora.seg_nome,      ');
    Query.SQL.Add('     tb_seguradora.seg_cnpj,      ');
    Query.SQL.Add('     tb_seguradora.seg_averbacao, ');
    Query.SQL.Add('     tb_seguradora.seg_apolice    ');
    Query.SQL.Add(' from tb_seguradora               ');
    Query.SQL.Add(' where                            ');
    Query.SQL.Add('    (tb_seguradora.seg_empresa = :seg_empresa)   ');
    if (pCnpj <> EmptyStr) then
    begin
      Query.SQL.Add(' and (tb_seguradora.seg_cnpj = :seg_cnpj)   ');
      Query.ParamByName('seg_cnpj').AsString := pCnpj;
    end
    else
    begin
      Query.SQL.Add(' and (tb_seguradora.seg_id = :seg_id)   ');
      Query.ParamByName('seg_id').AsInteger      := pCodigo;
    end;
    Query.ParamByName('seg_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vSeguradora.SegId        := Query.FieldByName('seg_id').AsInteger;
      vSeguradora.SegNome      := Query.FieldByName('seg_nome').AsString;
      vSeguradora.SegCNPJ      := Query.FieldByName('seg_cnpj').AsString;
      vSeguradora.SegApolice   := Query.FieldByName('seg_apolice').AsString;
      vSeguradora.SegAverbacao := Query.FieldByName('seg_averbacao').AsString;
      vSeguradora.SegStatus    := Query.FieldByName('seg_status').AsString;
    end
    else
      vSeguradora.SegId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vSeguradora;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMSeguradora.fdqryLISTA_SEGURADORA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSeguradora.fdqryLISTA_SEGURADORA);
  DMSeguradora.fdqryLISTA_SEGURADORA.SQL.Clear;
  DMSeguradora.fdqryLISTA_SEGURADORA.SQL.Add(SqlPadrao);
  DMSeguradora.fdqryLISTA_SEGURADORA.SQL.Add(' where (tb_seguradora.seg_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMSeguradora.fdqryLISTA_SEGURADORA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMSeguradora.fdqryLISTA_SEGURADORA.SQL.Add(' order by tb_seguradora.seg_id desc');
  DMSeguradora.fdqryLISTA_SEGURADORA.Open();
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
//  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;
  DMSeguradora.fdqryPESQUISA_SEGURADORA.ParamByName('seg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMSeguradora.fdqryPESQUISA_SEGURADORA;
end;

procedure AlterarSeguradoraPrincipal(pSeguradora: Integer; pPrincipal: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSeguradora.fdtrnsSeguradora;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_seguradora             ');
    Query.SQL.Add(' set tb_seguradora.seg_principal = :seg_principal ');
    Query.SQL.Add(' where (tb_seguradora.seg_empresa = :seg_empresa) and  ');
    Query.SQL.Add('       (tb_seguradora.seg_id = :seg_id)                ');
    Query.ParamByName('seg_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('seg_id').AsInteger       := pSeguradora;
    Query.ParamByName('seg_principal').AsString := pPrincipal;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarSeguradoraPrincipal(): TSeguradora;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSeguradora.fdtrnsSeguradora;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                             ');
    Query.SQL.Add('      coalesce(tb_seguradora.seg_id, 0) as seg_id  ');
    Query.SQL.Add('  from tb_seguradora                               ');
    Query.SQL.Add('  where (tb_seguradora.seg_empresa = :seg_empresa) ');
    Query.SQL.Add('  and (tb_seguradora.seg_principal = ''S'') ');
    Query.ParamByName('seg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    Result :=  UClassSeguradora.RetornarDadosSeguradora(Query.FieldByName('seg_id').AsInteger);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
