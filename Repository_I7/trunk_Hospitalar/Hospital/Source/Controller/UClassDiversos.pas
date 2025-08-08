unit UClassDiversos;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;


  //Estado Civil
  procedure FinalizarCadastroEstCivil(Botao, Acao: string);
  procedure IniciarCadastroEstCivil(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryEstCivil(pAbertura: TParametro);
  procedure AbrirQueryPesquisaEstCivil;

  //Parentesco
  procedure FinalizarCadastroParentesco(Botao, Acao: string);
  procedure IniciarCadastroParentesco(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryParentesco(pAbertura: TParametro);
  procedure AbrirQueryPesquisaParentesco;

  //Profissão
  procedure FinalizarCadastroProfissao(Botao, Acao: string);
  procedure IniciarCadastroProfissao(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryProfissao(pAbertura: TParametro);
  procedure AbrirQueryPesquisaProfissao;

  //Profissão
  procedure FinalizarCadastroTipoGuia(Botao, Acao: string);
  procedure IniciarCadastroTipoGuia(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryTipoGuia(pAbertura: TParametro);
  procedure AbrirQueryPesquisaTipoGuia;

  //Funções
  function ExisteEstadoCivil(pDescricao: String): Integer;
  function ExisteParentesco(pDescricao: String): Integer;
  function ExisteProfissao(pDescricao: String): Integer;
  function ExisteTipoGuia(pDescricao: String): Integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMDiversos;

//Estado Civil
procedure AbrirQueryEstCivil(pAbertura: TParametro);
begin
  DMDiversos.fdqryTB_EST_CIVIL.Close;
  DMDiversos.fdqryTB_EST_CIVIL.ParamByName('esc_id').AsInteger := pAbertura.pInteger01;
  DMDiversos.fdqryTB_EST_CIVIL.Open;
end;

procedure FinalizarCadastroEstCivil(Botao, Acao: string);
var
  vEstID, vEstDescriao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vEstID := DMDiversos.fdqryTB_EST_CIVILESC_ID.AsString;
    vEstDescriao := DMDiversos.fdqryTB_EST_CIVILESC_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMDiversos.fdqryTB_EST_CIVIL.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMDiversos.fdqryTB_EST_CIVIL.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMDiversos.fdqryTB_EST_CIVIL.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDiversos.fdqryTB_EST_CIVIL;
      UClassAuditoria.AuditarQuery('TB_ESTADO_CIVIL',
                                   'ESTADO CIVIL',
                                   vEstID,
                                   vEstDescriao,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMDiversos.fdtrnsDiversos,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDiversos.fdqryTB_EST_CIVIL.State in [dsEdit]) then
      DMDiversos.fdqryTB_EST_CIVIL.Cancel;
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Rollback;
  end;
  DMDiversos.fdqryTB_EST_CIVIL.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastroEstCivil(Acao: string; pAbertura: TParametro);
begin
  DMDiversos.fdtrnsDiversos.StartTransaction;
  DMDiversos.fdqryTB_EST_CIVIL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryEstCivil(pAbertura);

    // 2 - Incluir o novo registro
    DMDiversos.fdqryTB_EST_CIVIL.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMDiversos.fdqryTB_EST_CIVILESC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ESTADO_CIVIL');

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryEstCivil(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDiversos.fdtrnsDiversos;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDiversos.fdqryTB_EST_CIVIL.SQL.Text;
    QryAnterior.ParamByName('esc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMDiversos.fdqryTB_EST_CIVIL.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryEstCivil(pAbertura);
  end;
end;

function ExisteEstadoCivil(pDescricao: String): Integer;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDiversos.fdtrnsDiversos;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select * from tb_estado_civil ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_estado_civil.esc_descricao = :esc_descricao) ');
    Query.ParamByName('esc_descricao').AsString := pDescricao;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('ESC_ID').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisaEstCivil;
begin
  DMDiversos.fdqryPESQUISA_EST_CIVIL.Close;
  DMDiversos.fdqryPESQUISA_EST_CIVIL.Open();
end;

//Parentesco
procedure AbrirQueryParentesco(pAbertura: TParametro);
begin
  DMDiversos.fdqryTB_PARENTESCO.Close;
  DMDiversos.fdqryTB_PARENTESCO.ParamByName('par_id').AsInteger := pAbertura.pInteger01;
  DMDiversos.fdqryTB_PARENTESCO.Open;
end;

procedure FinalizarCadastroParentesco(Botao, Acao: string);
var
  vEstID, vEstDescriao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vEstID := DMDiversos.fdqryTB_PARENTESCOPAR_ID.AsString;
    vEstDescriao := DMDiversos.fdqryTB_PARENTESCOPAR_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMDiversos.fdqryTB_PARENTESCO.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMDiversos.fdqryTB_PARENTESCO.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMDiversos.fdqryTB_PARENTESCO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDiversos.fdqryTB_PARENTESCO;
      UClassAuditoria.AuditarQuery('TB_PARENTESCO',
                                   'PARENTESCO',
                                   vEstID,
                                   vEstDescriao,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMDiversos.fdtrnsDiversos,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDiversos.fdqryTB_PARENTESCO.State in [dsEdit]) then
      DMDiversos.fdqryTB_PARENTESCO.Cancel;
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Rollback;
  end;
  DMDiversos.fdqryTB_PARENTESCO.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastroParentesco(Acao: string; pAbertura: TParametro);
begin
  DMDiversos.fdtrnsDiversos.StartTransaction;
  DMDiversos.fdqryTB_PARENTESCO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryParentesco(pAbertura);

    // 2 - Incluir o novo registro
    DMDiversos.fdqryTB_PARENTESCO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMDiversos.fdqryTB_PARENTESCOPAR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PARENTESCO');

    if not(pAbertura.pString01 = EmptyStr) then
      DMDiversos.fdqryTB_PARENTESCOPAR_DESCRICAO.AsString := pAbertura.pString01;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryParentesco(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDiversos.fdtrnsDiversos;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDiversos.fdqryTB_PARENTESCO.SQL.Text;
    QryAnterior.ParamByName('par_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMDiversos.fdqryTB_PARENTESCO.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryParentesco(pAbertura);
  end;
end;

function ExisteParentesco(pDescricao: String): Integer;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDiversos.fdtrnsDiversos;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select * from tb_parentesco ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_parentesco.par_descricao = :par_descricao) ');
    Query.ParamByName('par_descricao').AsString := pDescricao;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('PAR_ID').AsInteger
    else
      Result := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisaParentesco;
begin
  DMDiversos.fdqryPESQUISA_PARENTESCO.Close;
  DMDiversos.fdqryPESQUISA_PARENTESCO.Open();
end;

//Profissao
procedure AbrirQueryProfissao(pAbertura: TParametro);
begin
  DMDiversos.fdqryTB_PROFISSAO.Close;
  DMDiversos.fdqryTB_PROFISSAO.ParamByName('pro_id').AsInteger := pAbertura.pInteger01;
  DMDiversos.fdqryTB_PROFISSAO.Open;
end;

procedure FinalizarCadastroProfissao(Botao, Acao: string);
var
  vEstID, vEstDescriao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vEstID := DMDiversos.fdqryTB_PROFISSAOPRO_ID.AsString;
    vEstDescriao := DMDiversos.fdqryTB_PROFISSAOPRO_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMDiversos.fdqryTB_PROFISSAO.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMDiversos.fdqryTB_PROFISSAO.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMDiversos.fdqryTB_PROFISSAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDiversos.fdqryTB_PROFISSAO;
      UClassAuditoria.AuditarQuery('TB_PROFISSAO',
                                   'PROFISSÃO',
                                   vEstID,
                                   vEstDescriao,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMDiversos.fdtrnsDiversos,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDiversos.fdqryTB_PROFISSAO.State in [dsEdit]) then
      DMDiversos.fdqryTB_PROFISSAO.Cancel;
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Rollback;
  end;
  DMDiversos.fdqryTB_PROFISSAO.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastroProfissao(Acao: string; pAbertura: TParametro);
begin
  DMDiversos.fdtrnsDiversos.StartTransaction;
  DMDiversos.fdqryTB_PROFISSAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryEstCivil(pAbertura);

    // 2 - Incluir o novo registro
    DMDiversos.fdqryTB_PROFISSAO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMDiversos.fdqryTB_PROFISSAOPRO_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROFISSAO');

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryEstCivil(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDiversos.fdtrnsDiversos;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDiversos.fdqryTB_PROFISSAO.SQL.Text;
    QryAnterior.ParamByName('pro_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMDiversos.fdqryTB_PROFISSAO.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryEstCivil(pAbertura);
  end;
end;

function ExisteProfissao(pDescricao: String): Integer;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDiversos.fdtrnsDiversos;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select * from tb_profissao ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_profissao.pro_descricao = :pro_descricao) ');
    Query.ParamByName('pro_descricao').AsString := pDescricao;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('PRO_ID').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisaProfissao;
begin
  DMDiversos.fdqryPESQUISA_PROFISSAO.Close;
  DMDiversos.fdqryPESQUISA_PROFISSAO.Open();
end;

//Tipo Servico
procedure AbrirQueryTipoGuia(pAbertura: TParametro);
begin
  DMDiversos.fdqryTB_TIPO_GUIA.Close;
  DMDiversos.fdqryTB_TIPO_GUIA.ParamByName('tps_id').AsInteger := pAbertura.pInteger01;
  DMDiversos.fdqryTB_TIPO_GUIA.Open;
end;

procedure FinalizarCadastroTipoGuia(Botao, Acao: string);
var
  vEstID, vEstDescriao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vEstID := DMDiversos.fdqryTB_TIPO_GUIATPS_ID.AsString;
    vEstDescriao := DMDiversos.fdqryTB_TIPO_GUIATPS_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMDiversos.fdqryTB_TIPO_GUIA.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMDiversos.fdqryTB_TIPO_GUIA.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMDiversos.fdqryTB_TIPO_GUIA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDiversos.fdqryTB_TIPO_GUIA;
      UClassAuditoria.AuditarQuery('TB_TIPO_SERVICO',
                                   'TIPO DE GUIA',
                                   vEstID,
                                   vEstDescriao,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMDiversos.fdtrnsDiversos,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDiversos.fdqryTB_TIPO_GUIA.State in [dsEdit]) then
      DMDiversos.fdqryTB_TIPO_GUIA.Cancel;
    if (DMDiversos.fdtrnsDiversos.Active) then
      DMDiversos.fdtrnsDiversos.Rollback;
  end;
  DMDiversos.fdqryTB_TIPO_GUIA.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastroTipoGuia(Acao: string; pAbertura: TParametro);
begin
  DMDiversos.fdtrnsDiversos.StartTransaction;
  DMDiversos.fdqryTB_TIPO_GUIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryTipoGuia(pAbertura);

    // 2 - Incluir o novo registro
    DMDiversos.fdqryTB_TIPO_GUIA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMDiversos.fdqryTB_TIPO_GUIATPS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TIPO_SERVICO');

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTipoGuia(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDiversos.fdtrnsDiversos;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDiversos.fdqryTB_TIPO_GUIA.SQL.Text;
    QryAnterior.ParamByName('tps_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMDiversos.fdqryTB_TIPO_GUIA.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTipoGuia(pAbertura);
  end;
end;

function ExisteTipoGuia(pDescricao: String): Integer;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDiversos.fdtrnsDiversos;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select * from tb_tipo_servico ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_tipo_servico.tps_descricao = :tps_descricao) ');
    Query.ParamByName('tps_descricao').AsString := pDescricao;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('tps_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisaTipoGuia;
begin
  DMDiversos.fdqryPESQUISA_TIPO_GUIA.Close;
  DMDiversos.fdqryPESQUISA_TIPO_GUIA.Open();
end;

end.
