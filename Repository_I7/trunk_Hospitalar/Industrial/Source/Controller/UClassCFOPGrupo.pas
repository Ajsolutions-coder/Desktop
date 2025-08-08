unit UClassCFOPGrupo;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

type
  TCFOPGrupo = Class
  Protected
    FCfopgId: Integer;
    FCfopgDescricao: string;
    FCfopgEntradaSaida: string;

  Published
    property CfopgId : integer read FCfopgId write FCfopgId;
    property CfopgDescricao : string read FCfopgDescricao write FCfopgDescricao;
    property CfopgEntradaSaida : string read FCfopgEntradaSaida write FCfopgEntradaSaida;
  End;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  function ProximoID(): Integer;
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(pEntradaSaida: String): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosCFOPGrupo(pGrupo: Integer): TCFOPGrupo;
  
implementation

uses UDMCfopGrupo;


procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCfopGrupo.fdqryTB_CFOP_GRUPO.Close;
  DMCfopGrupo.fdqryTB_CFOP_GRUPO.ParamByName('cfopg_id').AsInteger := pAbertura.pInteger01;
  DMCfopGrupo.fdqryTB_CFOP_GRUPO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCfopGrupo.fdqryTB_CFOP_GRUPO.State in [dsEdit, dsInsert]) then
        DMCfopGrupo.fdqryTB_CFOP_GRUPO.Post;
      if (DMCfopGrupo.fdtrnsCFOPGrupo.Active) then
        DMCfopGrupo.fdtrnsCFOPGrupo.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMCfopGrupo.fdqryTB_CFOP_GRUPO.Delete;
      if (DMCfopGrupo.fdtrnsCFOPGrupo.Active) then
        DMCfopGrupo.fdtrnsCFOPGrupo.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCfopGrupo.fdqryTB_CFOP_GRUPO.State in [dsEdit]) then
      DMCfopGrupo.fdqryTB_CFOP_GRUPO.Cancel;
    if (DMCfopGrupo.fdtrnsCFOPGrupo.Active) then
      DMCfopGrupo.fdtrnsCFOPGrupo.Rollback;
  end;
  DMCfopGrupo.fdqryTB_CFOP_GRUPO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCfopGrupo.fdqryTB_CFOP_GRUPO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMCfopGrupo.fdqryTB_CFOP_GRUPO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCfopGrupo.fdqryTB_CFOP_GRUPOCFOPG_ID.AsInteger := ProximoID;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCfopGrupo.fdqryTB_CFOP_GRUPO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ProximoID: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCfopGrupo.fdtrnsCFOPGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_cfop_grupo.cfopg_id) + 1 PROXIMO_ID from tb_cfop_grupo ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMCfopGrupo.fdtrnsCFOPGrupo.Active) then
      DMCfopGrupo.fdtrnsCFOPGrupo.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;


function RetornarQueryPesquisa(pEntradaSaida: String): TFDQuery;
begin
  DMCfopGrupo.fdqryPESQUISA_CFOP_GRUPO.Close;
  DMCfopGrupo.fdqryPESQUISA_CFOP_GRUPO.ParamByName('cfopg_entrada_saida').AsString := pEntradaSaida;
  Result := DMCfopGrupo.fdqryPESQUISA_CFOP_GRUPO;
end;

procedure FecharQueryPesquisa();
begin
  DMCfopGrupo.fdqryPESQUISA_CFOP_GRUPO.Close;
end;

function RetornarDadosCFOPGrupo(pGrupo: Integer): TCFOPGrupo;
var
  Query: TFDQuery;
  vCFOP: TCFOPGrupo;
begin
  vCFOP := TCFOPGrupo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCfopGrupo.fdtrnsCFOPGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('  tb_cfop_grupo.cfopg_id,                     ');
    Query.SQL.Add('  tb_cfop_grupo.cfopg_descricao,              ');
    Query.SQL.Add('  tb_cfop_grupo.cfopg_entrada_saida           ');
    Query.SQL.Add('from tb_cfop_grupo                            ');
    Query.SQL.Add('where                                         ');
    Query.SQL.Add('   (                                          ');
    Query.SQL.Add('      (tb_cfop_grupo.cfopg_id = :cfopg_id)    ');
    Query.SQL.Add('   )                                          ');
    Query.ParamByName('cfopg_id').AsInteger := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCFOP.CfopgId             := Query.FieldByName('cfopg_id').AsInteger;
      vCFOP.CfopgDescricao      := Query.FieldByName('cfopg_descricao').AsString;
      vCFOP.CfopgEntradaSaida   := Query.FieldByName('cfopg_entrada_saida').AsString;
    end
    else
      vCFOP.CfopgId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCFOP;
end;

end.
