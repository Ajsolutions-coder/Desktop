unit U_MigracaoPessoa;

interface

uses
  System.SysUtils,
  System.Classes,
  FireDAC.Comp.Client,
  FireDAC.Stan.Error;

type
  /// <summary>
  ///  Migração/Padronização para TB_PESSOA (Firebird 2.5) com:
  ///   - Criação de objetos (GEN/TRIGGER/INDEX/SP)
  ///   - Campos *_PES_ID e FKs
  ///   - Migração em lotes (executa blocos de no máximo ABatchSize registros e COMMIT RETAINING)
  ///   - Log opcional em TStrings
  ///
  ///  Requisitos:
  ///   - TB_PESSOA existe
  ///   - Firebird 2.5
  /// </summary>
  TMigracaoPessoa = class
  public
    class procedure RunAll(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer = 500; ALog: TStrings = nil);

    class procedure EnsureObjects(AConn: TFDConnection; ATrans: TFDTransaction; ALog: TStrings = nil);
    class procedure EnsureLinks(AConn: TFDConnection; ATrans: TFDTransaction; ALog: TStrings = nil);

    class procedure MigrateClientes(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer = 500; ALog: TStrings = nil);
    class procedure MigrateFornecedores(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer = 500; ALog: TStrings = nil);
    class procedure MigrateVendedores(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer = 500; ALog: TStrings = nil);
    class procedure MigrateColaboradores(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer = 500; ALog: TStrings = nil);
  private
    class procedure Log(ALog: TStrings; const AMsg: string); static;

    class procedure ExecSQL(AConn: TFDConnection; ATrans: TFDTransaction; const ASQL: string); static;
    class procedure ExecSQLIgnoreExists(AConn: TFDConnection; ATrans: TFDTransaction; const ASQL: string); static;
    class function IsObjectExistsError(const E: Exception): Boolean; static;

    class function ScalarInt(AConn: TFDConnection; ATrans: TFDTransaction; const ASQL: string): Integer; static;

    class procedure CommitBatch(ATrans: TFDTransaction; ALog: TStrings; const AContext: string); static;

    class procedure MigrateByBatches(
      AConn: TFDConnection;
      ATrans: TFDTransaction;
      const AContext: string;
      const ACountPendingSQL: string;
      const AExecBlockTemplateWithRows: string; // usar %d para batch
      ABatchSize: Integer;
      ALog: TStrings
    ); static;
  end;

implementation

uses
  FireDAC.Comp.DataSet;

{ ===== helpers ===== }

class procedure TMigracaoPessoa.Log(ALog: TStrings; const AMsg: string);
begin
  if ALog <> nil then
    ALog.Add(FormatDateTime('yyyy-mm-dd hh:nn:ss', Now) + ' | ' + AMsg);
end;

class procedure TMigracaoPessoa.ExecSQL(AConn: TFDConnection; ATrans: TFDTransaction; const ASQL: string);
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConn;
    Q.Transaction := ATrans;
    Q.SQL.Text := ASQL;
    Q.ExecSQL;
  finally
    Q.Free;
  end;
end;

class function TMigracaoPessoa.IsObjectExistsError(const E: Exception): Boolean;
var
  DBE: EFDDBEngineException;
  Msg: string;
  I: Integer;
begin
  Result := False;

  if not (E is EFDDBEngineException) then
    Exit;

  DBE := EFDDBEngineException(E);
  Msg := LowerCase(DBE.Message);

  // mensagens típicas de "já existe"
  if (Pos('already exists', Msg) > 0) or
     (Pos('unsuccessful metadata update', Msg) > 0) or
     (Pos('duplicate', Msg) > 0) then
    Exit(True);

  // Firebird: -607 pode aparecer em metadados/índices etc
  for I := 0 to DBE.ErrorCount - 1 do
    if DBE.Errors[I].ErrorCode = -607 then
      Exit(True);
end;

class procedure TMigracaoPessoa.ExecSQLIgnoreExists(AConn: TFDConnection; ATrans: TFDTransaction; const ASQL: string);
begin
  try
    ExecSQL(AConn, ATrans, ASQL);
  except
    on E: Exception do
      if not IsObjectExistsError(E) then
        raise;
  end;
end;

class function TMigracaoPessoa.ScalarInt(AConn: TFDConnection; ATrans: TFDTransaction; const ASQL: string): Integer;
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConn;
    Q.Transaction := ATrans;
    Q.SQL.Text := ASQL;
    Q.Open;
    Result := Q.Fields[0].AsInteger;
  finally
    Q.Free;
  end;
end;

class procedure TMigracaoPessoa.CommitBatch(ATrans: TFDTransaction; ALog: TStrings; const AContext: string);
begin
  if (ATrans <> nil) and ATrans.Active then
  begin
    // Retaining mantém a transação viva (bom p/ evitar reabrir tudo e reduzir locks longos)
    ATrans.CommitRetaining;
    Log(ALog, AContext + ': COMMIT RETAINING');
  end;
end;

class procedure TMigracaoPessoa.MigrateByBatches(
  AConn: TFDConnection;
  ATrans: TFDTransaction;
  const AContext: string;
  const ACountPendingSQL: string;
  const AExecBlockTemplateWithRows: string; // usa %d
  ABatchSize: Integer;
  ALog: TStrings
);
var
  PendingBefore, PendingAfter: Integer;
  BatchSQL: string;
  Iter: Integer;
begin
  if ABatchSize <= 0 then
    ABatchSize := 500;

  Iter := 0;

  PendingBefore := ScalarInt(AConn, ATrans, ACountPendingSQL);
  Log(ALog, Format('%s: pendentes = %d', [AContext, PendingBefore]));

  while PendingBefore > 0 do
  begin
    Inc(Iter);

    BatchSQL := Format(AExecBlockTemplateWithRows, [ABatchSize]);
    ExecSQL(AConn, ATrans, BatchSQL);
    CommitBatch(ATrans, ALog, AContext + Format(' (lote %d)', [Iter]));

    PendingAfter := ScalarInt(AConn, ATrans, ACountPendingSQL);

    // Se não diminuiu, evita loop infinito (ex.: registros sem doc, SP não cria, etc.)
    if PendingAfter >= PendingBefore then
    begin
      Log(ALog, Format('%s: atenção, pendentes não diminuíram (%d -> %d). Parando para evitar loop.',
        [AContext, PendingBefore, PendingAfter]));
      Break;
    end;

    Log(ALog, Format('%s: pendentes %d -> %d', [AContext, PendingBefore, PendingAfter]));
    PendingBefore := PendingAfter;
  end;

  Log(ALog, Format('%s: fim (pendentes = %d)', [AContext, PendingBefore]));
end;

{ ===== public ===== }

class procedure TMigracaoPessoa.RunAll(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer; ALog: TStrings);
begin
  if (AConn = nil) or (ATrans = nil) then
    raise Exception.Create('RunAll: conexão/transação inválida.');

  if not ATrans.Active then
    ATrans.StartTransaction;

  try
    Log(ALog, 'Início migração TB_PESSOA');

    EnsureObjects(AConn, ATrans, ALog);
    EnsureLinks(AConn, ATrans, ALog);

    // migra em lotes, com commit retaining
    MigrateClientes(AConn, ATrans, ABatchSize, ALog);
    MigrateFornecedores(AConn, ATrans, ABatchSize, ALog);
    MigrateVendedores(AConn, ATrans, ABatchSize, ALog);
    MigrateColaboradores(AConn, ATrans, ABatchSize, ALog);

    ATrans.Commit;
    Log(ALog, 'Fim migração TB_PESSOA (COMMIT FINAL)');
  except
    on E: Exception do
    begin
      if ATrans.Active then
        ATrans.Rollback;
      Log(ALog, 'Erro migração TB_PESSOA: ' + E.Message);
      raise;
    end;
  end;
end;

class procedure TMigracaoPessoa.EnsureObjects(AConn: TFDConnection; ATrans: TFDTransaction; ALog: TStrings);
const
  SQL_GEN =
    'CREATE GENERATOR GEN_TB_PESSOA_ID';

  SQL_TRG_NORM =
    'CREATE OR ALTER TRIGGER TR_PESSOA_NORM_DOC ' +
    'FOR TB_PESSOA ' +
    'ACTIVE BEFORE INSERT OR UPDATE POSITION 0 ' +
    'AS ' +
    'BEGIN ' +
    '  IF (NEW.PES_CNPJ_CPF IS NOT NULL) THEN ' +
    '  BEGIN ' +
    '    NEW.PES_CNPJ_CPF = TRIM(NEW.PES_CNPJ_CPF); ' +
    '    NEW.PES_CNPJ_CPF = REPLACE(NEW.PES_CNPJ_CPF, ''.'', ''''); ' +
    '    NEW.PES_CNPJ_CPF = REPLACE(NEW.PES_CNPJ_CPF, ''-'', ''''); ' +
    '    NEW.PES_CNPJ_CPF = REPLACE(NEW.PES_CNPJ_CPF, ''/'', ''''); ' +
    '    IF (NEW.PES_CNPJ_CPF = '''') THEN NEW.PES_CNPJ_CPF = NULL; ' +
    '  END ' +
    'END';

  SQL_UX_DOC =
    'CREATE UNIQUE INDEX UX_TB_PESSOA_CNPJCPF ON TB_PESSOA (PES_CNPJ_CPF)';

  SQL_SP =
    'CREATE OR ALTER PROCEDURE SP_GET_OR_CREATE_PESSOA ( ' +
    '    P_TIPO_PESSOA        VARCHAR(1), ' +
    '    P_RSOCIAL_NOME       VARCHAR(100), ' +
    '    P_FANTASIA_APELIDO   VARCHAR(100), ' +
    '    P_CNPJ_CPF           VARCHAR(14), ' +
    '    P_IE_RG              VARCHAR(18), ' +
    '    P_ENDERECO           VARCHAR(100), ' +
    '    P_COMPLEMENTO        VARCHAR(20), ' +
    '    P_NUMERO             VARCHAR(10), ' +
    '    P_BAIRRO             VARCHAR(50), ' +
    '    P_CIDADE             INTEGER, ' +
    '    P_CEP                VARCHAR(10), ' +
    '    P_TELEFONE           VARCHAR(20), ' +
    '    P_CELULAR            VARCHAR(20), ' +
    '    P_EMAIL              VARCHAR(1000), ' +
    '    P_CONTATO            VARCHAR(50), ' +
    '    P_OBSERVACAO         VARCHAR(2000), ' +
    '    P_DT_CADASTRO        DATE, ' +
    '    P_DT_NASCIMENTO      DATE, ' +
    '    P_STATUS             VARCHAR(1), ' +
    '    P_E_CLIENTE          VARCHAR(1), ' +
    '    P_E_FORNECEDOR       VARCHAR(1), ' +
    '    P_E_VENDEDOR         VARCHAR(1), ' +
    '    P_E_COLABORADOR      VARCHAR(1) ' +
    ') ' +
    'RETURNS ( PES_ID_OUT INTEGER ) ' +
    'AS ' +
    'DECLARE VARIABLE V_DOC VARCHAR(14); ' +
    'BEGIN ' +
    '  V_DOC = TRIM(:P_CNPJ_CPF); ' +
    '  IF (V_DOC = '''') THEN V_DOC = NULL; ' +
    '  PES_ID_OUT = NULL; ' +
    '  IF (V_DOC IS NOT NULL) THEN ' +
    '  BEGIN ' +
    '    SELECT P.PES_ID FROM TB_PESSOA P WHERE P.PES_CNPJ_CPF = :V_DOC ROWS 1 INTO :PES_ID_OUT; ' +
    '  END ' +
    '  IF (PES_ID_OUT IS NULL) THEN ' +
    '  BEGIN ' +
    '    PES_ID_OUT = GEN_ID(GEN_TB_PESSOA_ID, 1); ' +
    '    INSERT INTO TB_PESSOA ( ' +
    '      PES_ID, PES_TIPO_PESSOA, PES_RSOCIAL_NOME, PES_FANTASIA_APELIDO, PES_CNPJ_CPF, PES_IE_RG, ' +
    '      PES_ENDERECO, PES_COMPLEMENTO, PES_NUMERO, PES_BAIRRO, PES_CIDADE, PES_CEP, ' +
    '      PES_TELEFONE, PES_CELULAR, PES_EMAIL, PES_CONTATO, PES_OBSERVACAO, ' +
    '      PES_DT_CADASTRO, PES_DT_NASCIMENTO, PES_STATUS, ' +
    '      PES_CLIENTE, PES_FORNECEDOR, PES_VENDEDOR, PES_COLABORADOR ' +
    '    ) VALUES ( ' +
    '      :PES_ID_OUT, :P_TIPO_PESSOA, :P_RSOCIAL_NOME, :P_FANTASIA_APELIDO, :V_DOC, :P_IE_RG, ' +
    '      :P_ENDERECO, :P_COMPLEMENTO, :P_NUMERO, :P_BAIRRO, :P_CIDADE, :P_CEP, ' +
    '      :P_TELEFONE, :P_CELULAR, :P_EMAIL, :P_CONTATO, :P_OBSERVACAO, ' +
    '      COALESCE(:P_DT_CADASTRO, CURRENT_DATE), :P_DT_NASCIMENTO, COALESCE(:P_STATUS, ''A''), ' +
    '      COALESCE(:P_E_CLIENTE, ''N''), COALESCE(:P_E_FORNECEDOR, ''N''), COALESCE(:P_E_VENDEDOR, ''N''), COALESCE(:P_E_COLABORADOR, ''N'') ' +
    '    ); ' +
    '  END ' +
    '  ELSE ' +
    '  BEGIN ' +
    '    UPDATE TB_PESSOA P SET ' +
    '      P.PES_CLIENTE     = CASE WHEN COALESCE(:P_E_CLIENTE,''N'')=''S'' THEN ''S'' ELSE P.PES_CLIENTE END, ' +
    '      P.PES_FORNECEDOR  = CASE WHEN COALESCE(:P_E_FORNECEDOR,''N'')=''S'' THEN ''S'' ELSE P.PES_FORNECEDOR END, ' +
    '      P.PES_VENDEDOR    = CASE WHEN COALESCE(:P_E_VENDEDOR,''N'')=''S'' THEN ''S'' ELSE P.PES_VENDEDOR END, ' +
    '      P.PES_COLABORADOR = CASE WHEN COALESCE(:P_E_COLABORADOR,''N'')=''S'' THEN ''S'' ELSE P.PES_COLABORADOR END, ' +
    '      P.PES_ULTIMA_ALTERACAO = CURRENT_TIMESTAMP ' +
    '    WHERE P.PES_ID = :PES_ID_OUT; ' +
    '  END ' +
    '  SUSPEND; ' +
    'END';
begin
  Log(ALog, 'EnsureObjects: generator');
  ExecSQLIgnoreExists(AConn, ATrans, SQL_GEN);

  Log(ALog, 'EnsureObjects: trigger normalização doc');
  ExecSQL(AConn, ATrans, SQL_TRG_NORM);

  Log(ALog, 'EnsureObjects: unique index doc');
  ExecSQLIgnoreExists(AConn, ATrans, SQL_UX_DOC);

  Log(ALog, 'EnsureObjects: SP get-or-create');
  ExecSQL(AConn, ATrans, SQL_SP);

  CommitBatch(ATrans, ALog, 'EnsureObjects');
end;

class procedure TMigracaoPessoa.EnsureLinks(AConn: TFDConnection; ATrans: TFDTransaction; ALog: TStrings);
begin
  Log(ALog, 'EnsureLinks: adicionando campos *_PES_ID');
  ExecSQLIgnoreExists(AConn, ATrans, 'ALTER TABLE TB_CLIENTE ADD CLI_PES_ID INTEGER');
  ExecSQLIgnoreExists(AConn, ATrans, 'ALTER TABLE TB_FORNECEDOR ADD FOR_PES_ID INTEGER');
  ExecSQLIgnoreExists(AConn, ATrans, 'ALTER TABLE TB_VENDEDOR ADD VDR_PES_ID INTEGER');
  ExecSQLIgnoreExists(AConn, ATrans, 'ALTER TABLE TB_COLABORADOR ADD COL_PES_ID INTEGER');

  Log(ALog, 'EnsureLinks: criando FKs');
  ExecSQLIgnoreExists(AConn, ATrans,
    'ALTER TABLE TB_CLIENTE ADD CONSTRAINT FK_TB_CLIENTE_PESSOA ' +
    'FOREIGN KEY (CLI_PES_ID) REFERENCES TB_PESSOA (PES_ID)');

  ExecSQLIgnoreExists(AConn, ATrans,
    'ALTER TABLE TB_FORNECEDOR ADD CONSTRAINT FK_TB_FORNECEDOR_PESSOA ' +
    'FOREIGN KEY (FOR_PES_ID) REFERENCES TB_PESSOA (PES_ID)');

  ExecSQLIgnoreExists(AConn, ATrans,
    'ALTER TABLE TB_VENDEDOR ADD CONSTRAINT FK_TB_VENDEDOR_PESSOA ' +
    'FOREIGN KEY (VDR_PES_ID) REFERENCES TB_PESSOA (PES_ID)');

  ExecSQLIgnoreExists(AConn, ATrans,
    'ALTER TABLE TB_COLABORADOR ADD CONSTRAINT FK_TB_COLABORADOR_PESSOA ' +
    'FOREIGN KEY (COL_PES_ID) REFERENCES TB_PESSOA (PES_ID)');

  CommitBatch(ATrans, ALog, 'EnsureLinks');
end;

class procedure TMigracaoPessoa.MigrateClientes(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer; ALog: TStrings);
const
  COUNT_SQL =
    'SELECT COUNT(*) FROM TB_CLIENTE C WHERE C.CLI_PES_ID IS NULL';

  // OBS: %d será substituído pelo ABatchSize
  EXEC_BLOCK_TEMPLATE =
    'EXECUTE BLOCK AS ' +
    '  DECLARE VARIABLE V_EMP INTEGER; ' +
    '  DECLARE VARIABLE V_ID  INTEGER; ' +
    '  DECLARE VARIABLE V_PES_ID INTEGER; ' +
    '  DECLARE VARIABLE V_TIPO VARCHAR(1); ' +
    '  DECLARE VARIABLE V_RS   VARCHAR(100); ' +
    '  DECLARE VARIABLE V_FAN  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_DOC  VARCHAR(14); ' +
    '  DECLARE VARIABLE V_IE   VARCHAR(18); ' +
    '  DECLARE VARIABLE V_END  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_COMP VARCHAR(20); ' +
    '  DECLARE VARIABLE V_NUM  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_BAI  VARCHAR(50); ' +
    '  DECLARE VARIABLE V_CID  INTEGER; ' +
    '  DECLARE VARIABLE V_CEP  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_TEL  VARCHAR(20); ' +
    '  DECLARE VARIABLE V_CEL  VARCHAR(20); ' +
    '  DECLARE VARIABLE V_EML  VARCHAR(1000); ' +
    '  DECLARE VARIABLE V_CON  VARCHAR(50); ' +
    '  DECLARE VARIABLE V_OBS  VARCHAR(2000); ' +
    '  DECLARE VARIABLE V_DTC  DATE; ' +
    '  DECLARE VARIABLE V_DTN  DATE; ' +
    '  DECLARE VARIABLE V_STS  VARCHAR(1); ' +
    'BEGIN ' +
    '  FOR ' +
    '    SELECT ' +
    '      C.CLI_EMPRESA, C.CLI_ID, ' +
    '      C.CLI_TIPO_PESSOA, C.CLI_RSOCIAL_NOME, C.CLI_FANTASIA_APELIDO, C.CLI_CNPJ_CPF, C.CLI_IE_RG, ' +
    '      C.CLI_ENDERECO, CAST(C.CLI_COMPLEMENTO AS VARCHAR(20)), C.CLI_NUMERO, C.CLI_BAIRRO, C.CLI_CIDADE, C.CLI_CEP, ' +
    '      C.CLI_TELEFONE, C.CLI_CELULAR, CAST(C.CLI_EMAIL AS VARCHAR(1000)), C.CLI_CONTATO, C.CLI_OBSERVACAO, ' +
    '      C.CLI_DT_CADASTRO, C.CLI_DT_NASCIMENTO, C.CLI_STATUS ' +
    '    FROM TB_CLIENTE C ' +
    '    WHERE C.CLI_PES_ID IS NULL ' +
    '    ROWS %d ' +
    '    INTO ' +
    '      :V_EMP, :V_ID, :V_TIPO, :V_RS, :V_FAN, :V_DOC, :V_IE, ' +
    '      :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, :V_TEL, :V_CEL, :V_EML, :V_CON, :V_OBS, :V_DTC, :V_DTN, :V_STS ' +
    '  DO ' +
    '  BEGIN ' +
    '    SELECT PES_ID_OUT FROM SP_GET_OR_CREATE_PESSOA( ' +
    '      :V_TIPO, :V_RS, :V_FAN, :V_DOC, :V_IE, ' +
    '      :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, ' +
    '      :V_TEL, :V_CEL, :V_EML, :V_CON, :V_OBS, :V_DTC, :V_DTN, :V_STS, ' +
    '      ''S'',''N'',''N'',''N'' ' +
    '    ) INTO :V_PES_ID; ' +
    '    UPDATE TB_CLIENTE C SET C.CLI_PES_ID = :V_PES_ID ' +
    '     WHERE C.CLI_EMPRESA = :V_EMP AND C.CLI_ID = :V_ID; ' +
    '  END ' +
    'END';
begin
  MigrateByBatches(AConn, ATrans, 'Migração CLIENTES', COUNT_SQL, EXEC_BLOCK_TEMPLATE, ABatchSize, ALog);
end;

class procedure TMigracaoPessoa.MigrateFornecedores(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer; ALog: TStrings);
const
  COUNT_SQL =
    'SELECT COUNT(*) FROM TB_FORNECEDOR F WHERE F.FOR_PES_ID IS NULL';

  EXEC_BLOCK_TEMPLATE =
    'EXECUTE BLOCK AS ' +
    '  DECLARE VARIABLE V_EMP INTEGER; ' +
    '  DECLARE VARIABLE V_ID  INTEGER; ' +
    '  DECLARE VARIABLE V_PES_ID INTEGER; ' +
    '  DECLARE VARIABLE V_TIPO VARCHAR(1); ' +
    '  DECLARE VARIABLE V_RS   VARCHAR(100); ' +
    '  DECLARE VARIABLE V_FAN  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_DOC  VARCHAR(14); ' +
    '  DECLARE VARIABLE V_IE   VARCHAR(18); ' +
    '  DECLARE VARIABLE V_END  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_COMP VARCHAR(20); ' +
    '  DECLARE VARIABLE V_NUM  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_BAI  VARCHAR(50); ' +
    '  DECLARE VARIABLE V_CID  INTEGER; ' +
    '  DECLARE VARIABLE V_CEP  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_TEL  VARCHAR(20); ' +
    '  DECLARE VARIABLE V_CEL  VARCHAR(20); ' +
    '  DECLARE VARIABLE V_EML  VARCHAR(1000); ' +
    '  DECLARE VARIABLE V_CON  VARCHAR(50); ' +
    '  DECLARE VARIABLE V_OBS  VARCHAR(2000); ' +
    '  DECLARE VARIABLE V_DTC  DATE; ' +
    '  DECLARE VARIABLE V_DTN  DATE; ' +
    '  DECLARE VARIABLE V_STS  VARCHAR(1); ' +
    'BEGIN ' +
    '  FOR ' +
    '    SELECT ' +
    '      F.FOR_EMPRESA, F.FOR_ID, ' +
    '      F.FOR_TIPO_PESSOA, F.FOR_RSOCIAL_NOME, F.FOR_FANTASIA_APELIDO, F.FOR_CNPJ_CPF, F.FOR_IE_RG, ' +
    '      F.FOR_ENDERECO, F.FOR_COMPLEMENTO, F.FOR_NUMERO, F.FOR_BAIRRO, F.FOR_CIDADE, F.FOR_CEP, ' +
    '      F.FOR_TELEFONE, F.FOR_CELULAR, CAST(F.FOR_EMAIL AS VARCHAR(1000)), F.FOR_CONTATO, F.FOR_OBSERVACAO, ' +
    '      F.FOR_DT_CADASTRO, F.FOR_DT_NASCIMENTO, F.FOR_STATUS ' +
    '    FROM TB_FORNECEDOR F ' +
    '    WHERE F.FOR_PES_ID IS NULL ' +
    '    ROWS %d ' +
    '    INTO ' +
    '      :V_EMP, :V_ID, :V_TIPO, :V_RS, :V_FAN, :V_DOC, :V_IE, ' +
    '      :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, :V_TEL, :V_CEL, :V_EML, :V_CON, :V_OBS, :V_DTC, :V_DTN, :V_STS ' +
    '  DO ' +
    '  BEGIN ' +
    '    SELECT PES_ID_OUT FROM SP_GET_OR_CREATE_PESSOA( ' +
    '      :V_TIPO, :V_RS, :V_FAN, :V_DOC, :V_IE, ' +
    '      :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, ' +
    '      :V_TEL, :V_CEL, :V_EML, :V_CON, :V_OBS, :V_DTC, :V_DTN, :V_STS, ' +
    '      ''N'',''S'',''N'',''N'' ' +
    '    ) INTO :V_PES_ID; ' +
    '    UPDATE TB_FORNECEDOR F SET F.FOR_PES_ID = :V_PES_ID ' +
    '     WHERE F.FOR_EMPRESA = :V_EMP AND F.FOR_ID = :V_ID; ' +
    '  END ' +
    'END';
begin
  MigrateByBatches(AConn, ATrans, 'Migração FORNECEDORES', COUNT_SQL, EXEC_BLOCK_TEMPLATE, ABatchSize, ALog);
end;

class procedure TMigracaoPessoa.MigrateVendedores(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer; ALog: TStrings);
const
  COUNT_SQL =
    'SELECT COUNT(*) FROM TB_VENDEDOR V WHERE V.VDR_PES_ID IS NULL';

  EXEC_BLOCK_TEMPLATE =
    'EXECUTE BLOCK AS ' +
    '  DECLARE VARIABLE V_EMP INTEGER; ' +
    '  DECLARE VARIABLE V_ID  INTEGER; ' +
    '  DECLARE VARIABLE V_PES_ID INTEGER; ' +
    '  DECLARE VARIABLE V_TIPO VARCHAR(1); ' +
    '  DECLARE VARIABLE V_RS   VARCHAR(100); ' +
    '  DECLARE VARIABLE V_FAN  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_DOC  VARCHAR(14); ' +
    '  DECLARE VARIABLE V_IE   VARCHAR(18); ' +
    '  DECLARE VARIABLE V_END  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_COMP VARCHAR(20); ' +
    '  DECLARE VARIABLE V_NUM  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_BAI  VARCHAR(50); ' +
    '  DECLARE VARIABLE V_CID  INTEGER; ' +
    '  DECLARE VARIABLE V_CEP  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_TEL  VARCHAR(20); ' +
    '  DECLARE VARIABLE V_CEL  VARCHAR(20); ' +
    '  DECLARE VARIABLE V_EML  VARCHAR(1000); ' +
    '  DECLARE VARIABLE V_CON  VARCHAR(50); ' +
    '  DECLARE VARIABLE V_OBS  VARCHAR(2000); ' +
    '  DECLARE VARIABLE V_DTC  DATE; ' +
    '  DECLARE VARIABLE V_DTN  DATE; ' +
    '  DECLARE VARIABLE V_STS  VARCHAR(1); ' +
    'BEGIN ' +
    '  FOR ' +
    '    SELECT ' +
    '      V.VDR_EMPRESA, V.VDR_ID, ' +
    '      V.VDR_TIPO_PESSOA, V.VDR_RSOCIAL_NOME, V.VDR_FANTASIA_APELIDO, V.VDR_CNPJ_CPF, V.VDR_IE_RG, ' +
    '      V.VDR_ENDERECO, V.VDR_COMPLEMENTO, V.VDR_NUMERO, V.VDR_BAIRRO, V.VDR_CIDADE, V.VDR_CEP, ' +
    '      V.VDR_TELEFONE, V.VDR_CELULAR, CAST(V.VDR_EMAIL AS VARCHAR(1000)), V.VDR_CONTATO, CAST(V.VDR_OBSERVACAO AS VARCHAR(2000)), ' +
    '      V.VDR_DT_CADASTRO, V.VDR_DT_NASCIMENTO, V.VDR_STATUS ' +
    '    FROM TB_VENDEDOR V ' +
    '    WHERE V.VDR_PES_ID IS NULL ' +
    '    ROWS %d ' +
    '    INTO ' +
    '      :V_EMP, :V_ID, :V_TIPO, :V_RS, :V_FAN, :V_DOC, :V_IE, ' +
    '      :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, :V_TEL, :V_CEL, :V_EML, :V_CON, :V_OBS, :V_DTC, :V_DTN, :V_STS ' +
    '  DO ' +
    '  BEGIN ' +
    '    SELECT PES_ID_OUT FROM SP_GET_OR_CREATE_PESSOA( ' +
    '      :V_TIPO, :V_RS, :V_FAN, :V_DOC, :V_IE, ' +
    '      :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, ' +
    '      :V_TEL, :V_CEL, :V_EML, :V_CON, :V_OBS, :V_DTC, :V_DTN, :V_STS, ' +
    '      ''N'',''N'',''S'',''N'' ' +
    '    ) INTO :V_PES_ID; ' +
    '    UPDATE TB_VENDEDOR V SET V.VDR_PES_ID = :V_PES_ID ' +
    '     WHERE V.VDR_EMPRESA = :V_EMP AND V.VDR_ID = :V_ID; ' +
    '  END ' +
    'END';
begin
  MigrateByBatches(AConn, ATrans, 'Migração VENDEDORES', COUNT_SQL, EXEC_BLOCK_TEMPLATE, ABatchSize, ALog);
end;

class procedure TMigracaoPessoa.MigrateColaboradores(AConn: TFDConnection; ATrans: TFDTransaction; ABatchSize: Integer; ALog: TStrings);
const
  COUNT_SQL =
    'SELECT COUNT(*) FROM TB_COLABORADOR C WHERE C.COL_PES_ID IS NULL';

  EXEC_BLOCK_TEMPLATE =
    'EXECUTE BLOCK AS ' +
    '  DECLARE VARIABLE V_EMP INTEGER; ' +
    '  DECLARE VARIABLE V_ID  INTEGER; ' +
    '  DECLARE VARIABLE V_PES_ID INTEGER; ' +
    '  DECLARE VARIABLE V_RS   VARCHAR(100); ' +
    '  DECLARE VARIABLE V_FAN  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_DOC  VARCHAR(14); ' +
    '  DECLARE VARIABLE V_IE   VARCHAR(18); ' +
    '  DECLARE VARIABLE V_END  VARCHAR(100); ' +
    '  DECLARE VARIABLE V_COMP VARCHAR(20); ' +
    '  DECLARE VARIABLE V_NUM  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_BAI  VARCHAR(50); ' +
    '  DECLARE VARIABLE V_CID  INTEGER; ' +
    '  DECLARE VARIABLE V_CEP  VARCHAR(10); ' +
    '  DECLARE VARIABLE V_DTC  DATE; ' +
    '  DECLARE VARIABLE V_DTN  DATE; ' +
    '  DECLARE VARIABLE V_STS  VARCHAR(1); ' +
    'BEGIN ' +
    '  FOR ' +
    '    SELECT ' +
    '      C.COL_EMPRESA, C.COL_ID, ' +
    '      C.COL_NOME, C.COL_APELIDO, C.COL_CPF, C.COL_RG, ' +
    '      C.COL_ENDERECO, CAST(C.COL_COMPLEMENTO AS VARCHAR(20)), C.COL_NUMERO, C.COL_BAIRRO, C.COL_CIDADE, C.COL_CEP, ' +
    '      C.COL_DT_CADASTRO, C.COL_DT_NASCIMENTO, C.COL_STATUS ' +
    '    FROM TB_COLABORADOR C ' +
    '    WHERE C.COL_PES_ID IS NULL ' +
    '    ROWS %d ' +
    '    INTO ' +
    '      :V_EMP, :V_ID, :V_RS, :V_FAN, :V_DOC, :V_IE, :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, :V_DTC, :V_DTN, :V_STS ' +
    '  DO ' +
    '  BEGIN ' +
    '    SELECT PES_ID_OUT FROM SP_GET_OR_CREATE_PESSOA( ' +
    '      ''F'', :V_RS, :V_FAN, :V_DOC, :V_IE, ' +
    '      :V_END, :V_COMP, :V_NUM, :V_BAI, :V_CID, :V_CEP, ' +
    '      NULL, NULL, NULL, NULL, NULL, ' +
    '      :V_DTC, :V_DTN, :V_STS, ' +
    '      ''N'',''N'',''N'',''S'' ' +
    '    ) INTO :V_PES_ID; ' +
    '    UPDATE TB_COLABORADOR C SET C.COL_PES_ID = :V_PES_ID ' +
    '     WHERE C.COL_EMPRESA = :V_EMP AND C.COL_ID = :V_ID; ' +
    '  END ' +
    'END';
begin
  MigrateByBatches(AConn, ATrans, 'Migração COLABORADORES', COUNT_SQL, EXEC_BLOCK_TEMPLATE, ABatchSize, ALog);
end;

end.
