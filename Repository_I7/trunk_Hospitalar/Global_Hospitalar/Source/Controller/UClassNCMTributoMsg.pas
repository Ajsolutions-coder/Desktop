unit UClassNCMTributoMsg;

interface

uses UClassGlobal, UDMBase, UDMNCMTributoMsg, DB, FireDAC.Comp.Client, SysUtils;

type
  TNCMTributoMsg = Class
  Protected
    FNMsgId: Integer;
    FNMsgMensagem: string;

  Published
    property NMsgId : Integer read FNMsgId write FNMsgId;
    property NMsgMensagem : string read FNMsgMensagem write FNMsgMensagem;
  End;

  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosMsg(pMsg: Integer): TNCMTributoMsg;
  function ProximoID: Integer;

implementation

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Close;
  DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.ParamByName('nmsg_id').AsInteger := pAbertura.pInteger01;
  DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.State in [dsEdit, dsInsert]) then
        DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Post;
      if (DMNCMTributoMsg.fdtrnsNCMTributoMsg.Active) then
        DMNCMTributoMsg.fdtrnsNCMTributoMsg.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Delete;
      if (DMNCMTributoMsg.fdtrnsNCMTributoMsg.Active) then
        DMNCMTributoMsg.fdtrnsNCMTributoMsg.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.State in [dsEdit]) then
      DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Cancel;
    if (DMNCMTributoMsg.fdtrnsNCMTributoMsg.Active) then
      DMNCMTributoMsg.fdtrnsNCMTributoMsg.Rollback;
  end;
  DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Insert;
    // 3 - Buscar o ultimo sequencial
    DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSGNMSG_ID.AsInteger := ProximoID;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  Result := DMNCMTributoMsg.fdqryPESQUISA_NCM_TRIBUTO_MSG;
end;

procedure FecharQueryPesquisa();
begin
  DMNCMTributoMsg.fdqryPESQUISA_NCM_TRIBUTO_MSG.Close;
end;

function RetornarDadosMsg(pMsg: Integer): TNCMTributoMsg;
var
  Query: TFDQuery;
  vMsg: TNCMTributoMsg;
begin
  vMsg := TNCMTributoMsg.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNCMTributoMsg.fdtrnsNCMTributoMsg;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('  tb_ncm_tributo_msg.nmsg_id,                 ');
    Query.SQL.Add('  tb_ncm_tributo_msg.nmsg_mensagem            ');
    Query.SQL.Add('from tb_ncm_tributo_msg                       ');
    Query.SQL.Add('where                                         ');
    Query.SQL.Add('   (                                          ');
    Query.SQL.Add('      (tb_ncm_tributo_msg.nmsg_id = :nmsg_id) ');
    Query.SQL.Add('   )                                          ');
    Query.ParamByName('nmsg_id').AsInteger := pMsg;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vMsg.FNMsgId         := Query.FieldByName('nmsg_id').AsInteger;
      vMsg.FNMsgMensagem   := Query.FieldByName('nmsg_mensagem').AsString;
    end
    else
      vMsg.FNMsgId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vMsg;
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
    Query.Transaction := DMNCMTributoMsg.fdtrnsNCMTributoMsg;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_ncm_tributo_msg.nmsg_id) + 1 PROXIMO_ID from tb_ncm_tributo_msg ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMNCMTributoMsg.fdtrnsNCMTributoMsg.Active) then
      DMNCMTributoMsg.fdtrnsNCMTributoMsg.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

end.
