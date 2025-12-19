unit UClassMsgFiscal;

interface

uses UClassGlobal, UDMBase, UDMMsgFiscal, DB, FireDAC.Comp.Client, SysUtils;

type
  TMsgFiscal = Class
  Protected
    FMsgId: Integer;
    FMsgDescricao: string;

  Published
    property MsgId : Integer read FMsgId write FMsgId;
    property MsgDescricao : string read FMsgDescricao write FMsgDescricao;
  End;

  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  function RetornarDadosMsg(pMsg: Integer): TMsgFiscal;
  function ProximoID: Integer;

implementation

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMMsgFiscal.fdqryTB_MSG_FISCAL.Close;
  DMMsgFiscal.fdqryTB_MSG_FISCAL.ParamByName('msg_id').AsInteger := pAbertura.pInteger01;
  DMMsgFiscal.fdqryTB_MSG_FISCAL.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMMsgFiscal.fdqryTB_MSG_FISCAL.State in [dsEdit, dsInsert]) then
        DMMsgFiscal.fdqryTB_MSG_FISCAL.Post;
      if (DMMsgFiscal.fdtrnsMsgFiscal.Active) then
        DMMsgFiscal.fdtrnsMsgFiscal.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMMsgFiscal.fdqryTB_MSG_FISCAL.Delete;
      if (DMMsgFiscal.fdtrnsMsgFiscal.Active) then
        DMMsgFiscal.fdtrnsMsgFiscal.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMsgFiscal.fdqryTB_MSG_FISCAL.State in [dsEdit]) then
      DMMsgFiscal.fdqryTB_MSG_FISCAL.Cancel;
    if (DMMsgFiscal.fdtrnsMsgFiscal.Active) then
      DMMsgFiscal.fdtrnsMsgFiscal.Rollback;
  end;
  DMMsgFiscal.fdqryTB_MSG_FISCAL.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMMsgFiscal.fdqryTB_MSG_FISCAL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMMsgFiscal.fdqryTB_MSG_FISCAL.Insert;
    // 3 - Buscar o ultimo sequencial
    DMMsgFiscal.fdqryTB_MSG_FISCALMSG_ID.AsInteger := ProximoID;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMMsgFiscal.fdqryTB_MSG_FISCAL.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryPesquisa();
begin
  DMMsgFiscal.fdqryPESQUISA_MSG_FISCAL.Open;
end;

procedure FecharQueryPesquisa();
begin
  DMMsgFiscal.fdqryPESQUISA_MSG_FISCAL.Close;
end;

function RetornarDadosMsg(pMsg: Integer): TMsgFiscal;
var
  Query: TFDQuery;
  vMsg: TMsgFiscal;
begin
  vMsg := TMsgFiscal.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMMsgFiscal.fdtrnsMsgFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('  tb_msg_fiscal.msg_id,                 ');
    Query.SQL.Add('  tb_msg_fiscal.msg_descricao            ');
    Query.SQL.Add('from tb_msg_fiscal                       ');
    Query.SQL.Add('where                                         ');
    Query.SQL.Add('   (                                          ');
    Query.SQL.Add('      (tb_msg_fiscal.msg_id = :msg_id) ');
    Query.SQL.Add('   )                                          ');
    Query.ParamByName('msg_id').AsInteger := pMsg;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vMsg.FMsgId         := Query.FieldByName('msg_id').AsInteger;
      vMsg.FMsgDescricao   := Query.FieldByName('msg_descricao').AsString;
    end
    else
    begin
      vMsg.FMsgId := 0;
      vMsg.FMsgDescricao   := EmptyStr;
    end;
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
    Query.Transaction := DMMsgFiscal.fdtrnsMsgFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_msg_fiscal.msg_id) + 1 PROXIMO_ID from tb_msg_fiscal ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

end.
