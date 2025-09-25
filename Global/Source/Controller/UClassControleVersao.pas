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

procedure AtualizarScript();
var
  i: integer;
begin
  // Abrir Query
  DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Open();
  try
    // Varrer Ações e incluir as que não existir na Query
    for I := 0 to (DMControleVersao.actlstScripts.ActionCount - 1) do
    begin
      if not(DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Locate('ctr_acao', DMControleVersao.actlstScripts.Actions[i].Caption, [])) then
        DMControleVersao.actlstScripts.Actions[i].Execute;
    end;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Refresh;
  finally
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Close;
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

end.
