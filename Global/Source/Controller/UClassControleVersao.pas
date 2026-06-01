unit UClassControleVersao;

interface

uses System.SysUtils, System.Classes, UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, System.StrUtils,
       Forms;

function ProximoID: Integer;
procedure InserirScript(pAcao, pVersao: string; pScript: TStringList);
procedure Atualizar(pID: integer; pStatus: string; pLog, pErro: TStringList);
procedure ExecutarScript();
function VerificarAtualizacaoPendente(): boolean;
procedure AtualizarScript();

var
  vArqSql: TextFile;
  vNomeArq: String;

implementation

uses UDmControleVersao;

function ProximoID: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMControleVersao.fdtrnsControleVersao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_controle_versao.ctr_id) + 1 PROXIMO_ID from tb_controle_versao ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMControleVersao.fdtrnsControleVersao.Active) then
      DMControleVersao.fdtrnsControleVersao.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure InserirScript(pAcao, pVersao: string; pScript: TStringList);
var
  Query: TFDQuery;
begin
  DMControleVersao.fdtrnsControleVersao.StartTransaction;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMControleVersao.fdtrnsControleVersao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_CONTROLE_VERSAO (CTR_ID,             ');
    Query.SQL.Add('                                          CTR_ACAO,           ');
    Query.SQL.Add('                                          CTR_STATUS,         ');
    Query.SQL.Add('                                          CTR_VERSAO,         ');
    Query.SQL.Add('                                          CTR_SCRIPT,         ');
    Query.SQL.Add('                                          CTR_DT_LANCAMENTO) ');
    Query.SQL.Add('                                 values (:CTR_ID,             ');
    Query.SQL.Add('                                         :CTR_ACAO,           ');
    Query.SQL.Add('                                         :CTR_STATUS,         ');
    Query.SQL.Add('                                         :CTR_VERSAO,         ');
    Query.SQL.Add('                                         :CTR_SCRIPT,         ');
    Query.SQL.Add('                                         :CTR_DT_LANCAMENTO) ');

    // Depois
    Query.ParamByName('CTR_VERSAO').DataType := ftString;
    Query.ParamByName('CTR_VERSAO').Size     := 20;
    Query.ParamByName('CTR_VERSAO').AsString := pVersao;

    Query.ParamByName('CTR_ID').AsInteger              := ProximoID;
    Query.ParamByName('CTR_ACAO').AsString             := pAcao;
    Query.ParamByName('CTR_STATUS').AsString           := 'P';
    Query.ParamByName('CTR_VERSAO').AsString           := pVersao;
    Query.ParamByName('CTR_SCRIPT').AsString           := pScript.Text;
    Query.ParamByName('CTR_DT_LANCAMENTO').AsDateTime  := getNow;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
    if (DMControleVersao.fdtrnsControleVersao.Active) then
      DMControleVersao.fdtrnsControleVersao.Commit;
  end;
end;

procedure Atualizar(pID: integer; pStatus: string; pLog, pErro: TStringList);
var
  Query: TFDQuery;
begin
  DMControleVersao.fdtrnsControleVersao.StartTransaction;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMControleVersao.fdtrnsControleVersao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_CONTROLE_VERSAO                    ');
    Query.SQL.Add(' set                                          ');
    Query.SQL.Add('     CTR_STATUS = :CTR_STATUS,                ');
    Query.SQL.Add('     CTR_LOG = :CTR_LOG,                      ');
    Query.SQL.Add('     CTR_ERROS = :CTR_ERROS,                  ');
    Query.SQL.Add('     CTR_DT_ATUALIZACAO = :CTR_DT_ATUALIZACAO ');
    Query.SQL.Add(' where (CTR_ID = :CTR_ID)                     ');

    Query.ParamByName('CTR_ID').AsInteger              := pID;
    Query.ParamByName('CTR_STATUS').AsString           := pStatus;
    Query.ParamByName('CTR_LOG').AsString              := pLog.Text;
    Query.ParamByName('CTR_ERROS').AsString             := pErro.Text;
    Query.ParamByName('CTR_DT_ATUALIZACAO').AsDateTime := getNow;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
    if (DMControleVersao.fdtrnsControleVersao.Active) then
      DMControleVersao.fdtrnsControleVersao.Commit;
  end;
end;

procedure ExecutarScript();
var
  vStatus: string;
  vArqScript: String;
begin
  // Percorrer a query e executar Script das que estiverem pendentes
  DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.DisableControls;
  try
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.FetchAll;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Filter := 'ctr_status = ''P''';
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Filtered := True;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.IndexFieldNames := 'ctr_id';
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.First;
    while not(DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Eof) do
    begin
      DMControleVersao.vErro := TStringList.Create;
      DMControleVersao.vLog := TStringList.Create;
      try
        vArqScript  := ExtractFilePath(Application.ExeName) + DMControleVersao.fdqryLISTA_CONTROLE_VERSAOCTR_ACAO.AsString + '.sql';
        DMControleVersao.fdqryLISTA_CONTROLE_VERSAOCTR_SCRIPT.SaveToFile(vArqScript);
        DMControleVersao.fdscrptATUALIZAR.ExecuteFile(vArqScript);

        if (DMControleVersao.vErro.Text = EmptyStr) then
          vStatus := 'A'
        else
          vStatus := 'E';

        UClassControleVersao.Atualizar(DMControleVersao.fdqryLISTA_CONTROLE_VERSAOCTR_ID.AsInteger,
                                       vStatus,
                                       DMControleVersao.vLog,
                                       DMControleVersao.vErro);
        DeleteFile(vArqScript);
      finally
        FreeAndNil(DMControleVersao.vErro);
        FreeAndNil(DMControleVersao.vLog);
      end;
      DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Next;
    end;
  finally
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.EnableControls;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Filtered := False;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.IndexFieldNames := 'ctr_id:D';
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Close;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Open;
  end;
end;


function VerificarAtualizacaoPendente(): boolean;
begin
  DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Open();
  try
    Result := False;
    if (DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Locate('ctr_status', 'P')) then
      Result := True
  finally
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Close;
  end;
end;

procedure AtualizarScript();
var
  i, idxReset: Integer;
  sNomeReset: string;
  Qry: TFDQuery;

  function ExisteControleVersao(const AAcao: string): Boolean;
  begin
    Result := False;

    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add('select first 1 CTR_ID');
    Qry.SQL.Add('from TB_CONTROLE_VERSAO');
    Qry.SQL.Add('where CTR_ACAO = :CTR_ACAO');
    Qry.ParamByName('CTR_ACAO').AsString := AAcao;
    Qry.Open;

    Result := not Qry.IsEmpty;
  end;

begin
  sNomeReset := 'Resetar';
  idxReset := -1;

  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Connection;

    // 1. Achar o índice da Action "Resetar"
    for i := 0 to DMControleVersao.actlstScripts.ActionCount - 1 do
    begin
      if SameText(DMControleVersao.actlstScripts.Actions[i].Caption, sNomeReset) then
      begin
        idxReset := i;
        Break;
      end;
    end;

    if idxReset = -1 then
      Exit;

    // 2. Apaga SOMENTE as ações que estão ANTES do Resetar na ActionList
    // Não usa CTR_ID, para não apagar atualizações novas indevidamente
    if not Qry.Connection.InTransaction then
      Qry.Connection.StartTransaction;

    try
      for i := 0 to idxReset - 1 do
      begin
        Qry.Close;
        Qry.SQL.Clear;
        Qry.SQL.Add('delete from TB_CONTROLE_VERSAO');
        Qry.SQL.Add('where CTR_ACAO = :CTR_ACAO');
        Qry.ParamByName('CTR_ACAO').AsString :=
          DMControleVersao.actlstScripts.Actions[i].Caption;
        Qry.ExecSQL;
      end;

      Qry.Connection.Commit;
    except
      on E: Exception do
      begin
        if Qry.Connection.InTransaction then
          Qry.Connection.Rollback;

        raise Exception.Create('Erro ao limpar scripts anteriores ao Resetar: ' + E.Message);
      end;
    end;

    // 3. Executa do Resetar para frente somente se ainda não existir no banco
    for i := idxReset to DMControleVersao.actlstScripts.ActionCount - 1 do
    begin
      if not ExisteControleVersao(DMControleVersao.actlstScripts.Actions[i].Caption) then
      begin
        DMControleVersao.actlstScripts.Actions[i].Execute;
      end;
    end;

    // 4. Atualiza a query/listagem
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Close;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Open;

  finally
    FreeAndNil(Qry);
  end;
end;

end.
