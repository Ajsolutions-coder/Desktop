unit UClassBackup;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes,
     UClassEmpresa, UDMEmpresa, UDMBackup, Vcl.Forms;

type

  TAuditoria = Class
  Protected
    FAudEmpresa       : Integer;
    FAudId            : Integer;
    FAudData          : TDate;
    FAudHora          : TTime;
    FAudRealizado     : String;
    FAudUpLoad        : string;
    FAudEmail         : string;
    FAudCaminhoBackup : string;

  Published
    property AudEmpresa       : Integer   read FAudEmpresa       write FAudEmpresa;
    property AudId            : Integer   read FAudId            write FAudId;
    property AudData          : TDate     read FAudData          write FAudData;
    property AudHora          : TTime     read FAudHora          write FAudHora;
    property AudRealizado     : string    read FAudRealizado     write FAudRealizado;
    property AudUpLoad        : string    read FAudUpLoad        write FAudUpLoad;
    property AudEmail         : string    read FAudEmail         write FAudEmail;
    property AudCaminhoBackup : string    read FAudCaminhoBackup write FAudCaminhoBackup;
  End;

  //CONFIGURACAO
  procedure FinalizarCadastroConfig(Botao, Acao: string);
  procedure IniciarCadastroConfig(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryConfig(pAbertura: TParametro);
  function RetornaConfiguracao(pCadastro: string): Integer;

  //AGENDAMENTO
  procedure FinalizarCadastroAgenda(Botao, Acao: string);
  procedure IniciarCadastroAgenda(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryAgenda(pAbertura: TParametro);
  procedure AbrirQueryListaAgenda();
  procedure InserirTabelaAgenda(pHora: string);
  function VerificaSeExisteHorario(pHora: string): Boolean;

  //E-MAIL
  procedure AbrirQueryListaEMail();
  procedure InserirTabelaEMail(pEMail: string);
  function VerificaSeExisteEMail(pEMail: string): Boolean;

  //HISTORICO
  procedure AbrirQueryListaAuditoria();
  procedure IncluirHistorico(pAuditoria: TAuditoria);
  function RetornarUltimoHistorico(): Integer;
  function ProximoIdHistorico(): Integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

//CONFIGURACAO
procedure IniciarCadastroConfig(Acao: string; pAbertura: TParametro);
begin
  DMBackup.fdtrnsBackup.StartTransaction;
  DMBackup.fdqryTB_CONFIGURA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryConfig(pAbertura);

    // 2 - Incluir o novo registro
    DMBackup.fdqryTB_CONFIGURA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMBackup.fdqryTB_CONFIGURACON_EMPRESA.AsInteger        := TGlobal.GetInstance.EmpId;
    DMBackup.fdqryTB_CONFIGURACON_PROTOCOLO.AsString       := 'LOCAL';
    DMBackup.fdqryTB_CONFIGURACON_SERVER.AsString          := 'LOCALHOST';
    DMBackup.fdqryTB_CONFIGURACON_USER_NAME.AsString       := 'SYSDBA';
    DMBackup.fdqryTB_CONFIGURACON_PASSWORD.AsString        := 'masterkey';
    DMBackup.fdqryTB_CONFIGURACON_PORTA.AsString           := '3050';
    DMBackup.fdqryTB_CONFIGURACON_DIAS_ARMAZENAR.AsInteger := 15;

    // Gravo no banco de dados
    DMBackup.fdqryTB_CONFIGURA.Post;

    if (DMBackup.fdtrnsBackup.Active) then
       DMBackup.fdtrnsBackup.CommitRetaining;

    // 2 - Colocar o dataset em modo de edição
    DMBackup.fdqryTB_CONFIGURA.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConfig(pAbertura);

     // 2 - Colocar o dataset em modo de edição
    DMBackup.fdqryTB_CONFIGURA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConfig(pAbertura);
  end;
end;

procedure FinalizarCadastroConfig(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMBackup.fdqryTB_CONFIGURA.State in [dsEdit, dsInsert]) then
        DMBackup.fdqryTB_CONFIGURA.Post;
    end;
    // Comitar
    if (DMBackup.fdtrnsBackup.Active) then
      DMBackup.fdtrnsBackup.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      DMBackup.fdqryTB_CONFIGURA.Delete;
      if (DMBackup.fdtrnsBackup.Active) then
        DMBackup.fdtrnsBackup.Commit;
    end
    else
    begin
      if (DMBackup.fdqryTB_CONFIGURA.State in [dsEdit]) then
        DMBackup.fdqryTB_CONFIGURA.Cancel;
    end;
  end;
  DMBackup.fdqryTB_CONFIGURA.Close;
end;

procedure AbrirQueryConfig(pAbertura: TParametro);
begin
  DMBackup.fdqryTB_CONFIGURA.Close;
  DMBackup.fdqryTB_CONFIGURA.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBackup.fdqryTB_CONFIGURA.Open;
end;

function RetornaConfiguracao(pCadastro: string): Integer;
var
  Query: TFDQuery;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBackup.fdtrnsBackup;
    Query.Close;
    Query.SQL.Clear;

    if (pCadastro = 'CONFIGURACAO') then
    begin
      Query.SQL.Add(' select coalesce(tb_configuracao.con_empresa, 0) as con_empresa             ');
      Query.SQL.Add(' from tb_configuracao                                                       ');
      Query.SQL.Add(' where                                                                      ');
      Query.SQL.Add('  (tb_configuracao.con_empresa = :con_empresa)                              ');
      Query.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.Open;

      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('con_empresa').AsInteger;
    end
    else
    if (pCadastro = 'AGENDAMENTO') then
    begin
      Query.SQL.Add(' select coalesce(tb_agendamento.age_empresa, 0) as age_empresa              ');
      Query.SQL.Add(' from tb_agendamento                                                        ');
      Query.SQL.Add(' where                                                                      ');
      Query.SQL.Add('  (tb_agendamento.age_empresa = :age_empresa)                               ');
      Query.ParamByName('age_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.Open;

      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('age_empresa').AsInteger;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//AGENDAMENTO
procedure IniciarCadastroAgenda(Acao: string; pAbertura: TParametro);
begin
  DMBackup.fdtrnsBackup.StartTransaction;
  DMBackup.fdqryTB_AGENDA_DIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryAgenda(pAbertura);

    // 2 - Incluir o novo registro
    DMBackup.fdqryTB_AGENDA_DIA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMBackup.fdqryTB_AGENDA_DIAAGE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBackup.fdqryTB_AGENDA_DIAAGE_SEGUNDA.AsString  := 'N';
    DMBackup.fdqryTB_AGENDA_DIAAGE_TERCA.AsString    := 'N';
    DMBackup.fdqryTB_AGENDA_DIAAGE_QUARTA.AsString   := 'N';
    DMBackup.fdqryTB_AGENDA_DIAAGE_QUINTA.AsString   := 'N';
    DMBackup.fdqryTB_AGENDA_DIAAGE_SEXTA.AsString    := 'N';
    DMBackup.fdqryTB_AGENDA_DIAAGE_SABADO.AsString   := 'N';
    DMBackup.fdqryTB_AGENDA_DIAAGE_DOMINGO.AsString  := 'N';

    // Gravo no banco de dados
    DMBackup.fdqryTB_AGENDA_DIA.Post;

    if (DMBackup.fdtrnsBackup.Active) then
       DMBackup.fdtrnsBackup.CommitRetaining;

    // 2 - Colocar o dataset em modo de edição
    DMBackup.fdqryTB_AGENDA_DIA.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryAgenda(pAbertura);

     // 2 - Colocar o dataset em modo de edição
    DMBackup.fdqryTB_AGENDA_DIA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryAgenda(pAbertura);
  end;
end;

procedure FinalizarCadastroAgenda(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMBackup.fdqryTB_AGENDA_DIA.State in [dsEdit, dsInsert]) then
        DMBackup.fdqryTB_AGENDA_DIA.Post;
    end;
    // Comitar
    if (DMBackup.fdtrnsBackup.Active) then
      DMBackup.fdtrnsBackup.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      DMBackup.fdqryTB_AGENDA_DIA.Delete;
      if (DMBackup.fdtrnsBackup.Active) then
        DMBackup.fdtrnsBackup.Commit;
    end
    else
    begin
      if (DMBackup.fdqryTB_AGENDA_DIA.State in [dsEdit]) then
        DMBackup.fdqryTB_AGENDA_DIA.Cancel;
    end;
  end;
  DMBackup.fdqryTB_AGENDA_DIA.Close;
end;

procedure AbrirQueryListaAgenda();
begin
  DMBackup.fdqryLISTA_AGENDA_HORA.Close;
  DMBackup.fdqryLISTA_AGENDA_HORA.ParamByName('hor_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBackup.fdqryLISTA_AGENDA_HORA.Open;
end;

procedure AbrirQueryAgenda(pAbertura: TParametro);
begin
  AbrirQueryListaAgenda;

  DMBackup.fdqryTB_AGENDA_DIA.Close;
  DMBackup.fdqryTB_AGENDA_DIA.ParamByName('age_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBackup.fdqryTB_AGENDA_DIA.Open;
end;

procedure InserirTabelaAgenda(pHora: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_HORARIO(HOR_EMPRESA,     ');
    Query.SQL.Add('                        HOR_HORA)        ');
    Query.SQL.Add('                values (:HOR_EMPRESA,    ');
    Query.SQL.Add('                        :HOR_HORA)       ');
    Query.ParamByName('HOR_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('HOR_HORA').AsString := pHora;
    Query.ExecSQL();
    if (DMBackup.fdtrnsBackup.Active) then
      DMBackup.fdtrnsBackup.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExisteHorario(pHora: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Result := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_horario.hor_hora                   ');
    Query.SQL.Add(' from tb_horario                              ');
    Query.SQL.Add(' where                                        ');
    Query.SQL.Add('     (tb_horario.hor_empresa = :hor_empresa)  ');
    Query.SQL.Add('   and                                        ');
    Query.SQL.Add('     (tb_horario.hor_hora = :hor_hora)        ');
    Query.ParamByName('hor_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('hor_hora').AsString := pHora;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//E-MAIL
procedure AbrirQueryListaEMail();
begin
  DMBackup.fdqryLISTA_EMAIL.Close;
  DMBackup.fdqryLISTA_EMAIL.ParamByName('ema_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBackup.fdqryLISTA_EMAIL.Open;
end;

procedure InserirTabelaEMail(pEMail: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_EMAIL(EMA_EMPRESA,     ');
    Query.SQL.Add('                      EMA_EMAIL)       ');
    Query.SQL.Add('              values (:EMA_EMPRESA,    ');
    Query.SQL.Add('                      :EMA_EMAIL)      ');
    Query.ParamByName('EMA_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('EMA_EMAIL').AsString := pEMail;
    Query.ExecSQL();
    if (DMBackup.fdtrnsBackup.Active) then
      DMBackup.fdtrnsBackup.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExisteEMail(pEMail: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Result := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_email.ema_email                    ');
    Query.SQL.Add(' from tb_email                                ');
    Query.SQL.Add(' where                                        ');
    Query.SQL.Add('     (tb_email.ema_empresa = :ema_empresa)    ');
    Query.SQL.Add('   and                                        ');
    Query.SQL.Add('     (tb_email.ema_email = :ema_email)        ');
    Query.ParamByName('ema_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ema_email').AsString := pEMail;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//HISTORICO
procedure AbrirQueryListaAuditoria();
begin
  DMBackup.fdqryLISTA_AUDITORIA.Close;
  DMBackup.fdqryLISTA_AUDITORIA.ParamByName('aud_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBackup.fdqryLISTA_AUDITORIA.Open;
end;

procedure IncluirHistorico(pAuditoria: TAuditoria);
var
  Query: TFDQuery;
begin
  DMBackup.fdtrnsBackup.StartTransaction;
  DMBackup.fdqryLISTA_AUDITORIA.Close;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBackup.fdtrnsBackup;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update or insert into TB_AUDITORIA (AUD_EMPRESA,         ');
    Query.SQL.Add('                                      AUD_ID,              ');
    Query.SQL.Add('                                      AUD_DATA,            ');
    Query.SQL.Add('                                      AUD_HORA,            ');
    Query.SQL.Add('                                      AUD_REALIZADO,       ');
    Query.SQL.Add('                                      AUD_UPLOAD,          ');
    Query.SQL.Add('                                      AUD_EMAIL,           ');
    Query.SQL.Add('                                      AUD_CAMINHO_BACKUP)  ');
    Query.SQL.Add('                              values (:AUD_EMPRESA,        ');
    Query.SQL.Add('                                      :AUD_ID,             ');
    Query.SQL.Add('                                      :AUD_DATA,           ');
    Query.SQL.Add('                                      :AUD_HORA,           ');
    Query.SQL.Add('                                      :AUD_REALIZADO,      ');
    Query.SQL.Add('                                      :AUD_UPLOAD,         ');
    Query.SQL.Add('                                      :AUD_EMAIL,          ');
    Query.SQL.Add('                                      :AUD_CAMINHO_BACKUP) ');
    Query.SQL.Add('  matching (AUD_EMPRESA, AUD_ID, AUD_HORA)                 ');

    Query.ParamByName('AUD_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('AUD_ID').AsInteger            := pAuditoria.AudId;
    Query.ParamByName('AUD_DATA').AsDate             := pAuditoria.AudData;
    Query.ParamByName('AUD_HORA').AsTime             := pAuditoria.AudHora;
    Query.ParamByName('AUD_REALIZADO').AsString      := pAuditoria.AudRealizado;
    Query.ParamByName('AUD_UPLOAD').AsString         := pAuditoria.AudUpLoad;
    Query.ParamByName('AUD_EMAIL').AsString          := pAuditoria.AudEmail;
    Query.ParamByName('AUD_CAMINHO_BACKUP').AsString := pAuditoria.AudCaminhoBackup;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);

    if (DMBackup.fdtrnsBackup.Active) then
      DMBackup.fdtrnsBackup.CommitRetaining;

    UClassBackup.AbrirQueryListaAuditoria;
  end;
end;

function RetornarUltimoHistorico(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBackup.fdtrnsBackup;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_auditoria.aud_id), 0)                ');
    Query.SQL.Add('from tb_auditoria                                           ');
    Query.SQL.Add('where                                                       ');
    Query.SQL.Add('  (tb_auditoria.aud_empresa = :aud_empresa)                 ');
    Query.ParamByName('aud_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function ProximoIdHistorico(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBackup.fdtrnsBackup;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_auditoria.aud_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_auditoria                                           ');
    Query.SQL.Add('where                                                       ');
    Query.SQL.Add('  (tb_auditoria.aud_empresa = :aud_empresa)                 ');
    Query.ParamByName('aud_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

end.
