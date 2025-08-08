unit UClassPermissoesECF;

interface

  uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

type
    TPermissoesECF = Class
  Protected
    FPerId               : Integer;
    FPerStatus           : string;
    FPerAbrirGaveta      : string;
    FPerCancelarItem     : string;
    FPerCancelarCupom    : string;
    FPerDescontoItem     : string;
    FPerDescontoCupom    : string;
    FPerFechamentoCaixa  : string;
    FPerLeituraX         : string;
    FPerMemoriaFiscal    : string;
    FPerReducaoZ         : string;
    FPerSangria          : string;
    FPerSuprimento       : string;
    FPerSairSistema      : string;
    FPerLiberacaoVenda   : string;
    FPerNome             : string;

  Published
    property PerId               : Integer    read FPerId                  write FPerId;
    property PerStatus           : string     read FPerStatus              write FPerStatus;
    property PerAbrirGaveta      : string     read FPerAbrirGaveta         write FPerAbrirGaveta;
    property PerCancelarItem     : string     read FPerCancelarItem        write FPerCancelarItem;
    property PerCancelarCupom    : string     read FPerCancelarCupom       write FPerCancelarCupom;
    property PerDescontoItem     : string     read FPerDescontoItem        write FPerDescontoItem;
    property PerDescontoCupom    : string     read FPerDescontoCupom       write FPerDescontoCupom;
    property PerFechamentoCaixa  : string     read FPerFechamentoCaixa     write FPerFechamentoCaixa;
    property PerLeituraX         : string     read FPerLeituraX            write FPerLeituraX;
    property PerMemoriaFiscal    : string     read FPerMemoriaFiscal       write FPerMemoriaFiscal;
    property PerReducaoZ         : string     read FPerReducaoZ            write FPerReducaoZ;
    property PerSangria          : string     read FPerSangria             write FPerSangria;
    property PerSuprimento       : string     read FPerSuprimento          write FPerSuprimento;
    property PerSairSistema      : string     read FPerSairSistema         write FPerSairSistema;
    property PerLiberacaoVenda   : string     read FPerLiberacaoVenda      write FPerLiberacaoVenda;
    property PerNome             : string     read FPerNome                write FPerNome;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryLookup();
  procedure FecharQueryLookup();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure AbrirQuery(pAbertura: TParametro);

  //funções

  function RetornarDadosPermissoes(pId, pSenha: string): TPermissoesECF;
  function VerificaDuplicidadePermissoes(pSenha : string): Boolean;

  procedure AbrirQueryImpressaoCartaoGerente(pID: Integer);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassUsuario, UDMPermissoesECF;

procedure AbrirQuery;
begin
  UClassPermissoesECF.AbrirQueryLookup;
  DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Close;
  DMPermissoesECF.fdqryTB_PERMISSOES_ECF.ParamByName('per_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPermissoesECF.fdqryTB_PERMISSOES_ECF.ParamByName('per_id').AsInteger := pAbertura.pInteger01;
  DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Open;
end;

procedure AbrirQueryLista;
begin
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.ParamByName('per_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.Open();
end;

procedure FecharQueryLista;
begin
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.Close;
  if (DMPermissoesECF.fdtrnsPermissoesECF.Active) then
    DMPermissoesECF.fdtrnsPermissoesECF.Commit;
end;

procedure AbrirQueryLookup();
begin
  UClassUsuario.AbrirQueryLista;
end;

procedure FecharQueryLookup();
begin
  UClassUsuario.FecharQueryLista;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMPermissoesECF.fdtrnsPermissoesECF.StartTransaction;
  DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;

    // 4 - Preecher os campos chave
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_DATA_CADASTRO.AsDateTime  := getDate;
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_STATUS.AsString           := 'A';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA.AsString     := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM.AsString    := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM.AsString   := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM.AsString    := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM.AsString   := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA.AsString := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_LEITURA_X.AsString        := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL.AsString   := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z.AsString        := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_SANGRIA.AsString          := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO.AsString       := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA.AsString     := 'N';
    DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA.AsString    := 'N';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMPermissoesECF.fdtrnsPermissoesECF;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPermissoesECF.fdqryTB_PERMISSOES_ECF.SQL.Text;
    QryAnterior.ParamByName('per_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('per_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vPermissaoID, vPermissaoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPermissaoID   := DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_ID.AsString;
    vPermissaoNome := TGlobal.GetInstance.UsuNome;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMPermissoesECF.fdqryTB_PERMISSOES_ECF.State in [dsEdit, dsInsert]) then
        DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMPermissoesECF.fdqryTB_PERMISSOES_ECF;
      UClassAuditoria.AuditarQuery('TB_PERMISSOES_ECF', 'PERMISSÕES', vPermissaoID, vPermissaoNome, Acao, Now, QryAnterior, QryNovo, DMPermissoesECF.fdtrnsPermissoesECF, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMPermissoesECF.fdtrnsPermissoesECF.Active) then
      DMPermissoesECF.fdtrnsPermissoesECF.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPermissoesECF.fdqryTB_PERMISSOES_ECF.State in [dsEdit]) then
      DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Cancel;
    if (DMPermissoesECF.fdtrnsPermissoesECF.Active) then
      DMPermissoesECF.fdtrnsPermissoesECF.Rollback;
  end;
  UClassPermissoesECF.FecharQueryLookup;
  // Fechar Querys Financeiro
  DMPermissoesECF.fdqryTB_PERMISSOES_ECF.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;


procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF);
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.SQL.Clear;
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.SQL.Add(SqlPadrao);
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.SQL.Add(' where ( tb_permissoes_ecf.per_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  if (pValor <> EmptyStr) then
    DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.SQL.Add(' and (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor)) + '%') + ')');
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.SQL.Add(' order by tb_permisseos.usu_nome ');
  DMPermissoesECF.fdqryLISTA_PERMISSOES_ECF.Open();
end;

function RetornarDadosPermissoes(pId, pSenha: string): TPermissoesECF;
var
  Query: TFDQuery;
  objPermissoesECF: TPermissoesECF;
begin
  objPermissoesECF := TPermissoesECF.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPermissoesECF.fdtrnsPermissoesECF;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_ecf_permissoes.per_empresa,                        ');
    Query.SQL.Add('    tb_ecf_permissoes.per_id,                             ');
    Query.SQL.Add('    tb_ecf_permissoes.per_status,                         ');
    Query.SQL.Add('    tb_ecf_permissoes.per_abrir_gaveta,                   ');
    Query.SQL.Add('    tb_ecf_permissoes.per_cancelar_item,                  ');
    Query.SQL.Add('    tb_ecf_permissoes.per_cancelar_cupom,                 ');
    Query.SQL.Add('    tb_ecf_permissoes.per_desconto_item,                  ');
    Query.SQL.Add('    tb_ecf_permissoes.per_desconto_cupom,                 ');
    Query.SQL.Add('    tb_ecf_permissoes.per_fechamento_caixa,               ');
    Query.SQL.Add('    tb_ecf_permissoes.per_leitura_x,                      ');
    Query.SQL.Add('    tb_ecf_permissoes.per_memoria_fiscal,                 ');
    Query.SQL.Add('    tb_ecf_permissoes.per_reducao_z,                      ');
    Query.SQL.Add('    tb_ecf_permissoes.per_sangria,                        ');
    Query.SQL.Add('    tb_ecf_permissoes.per_suprimento,                     ');
    Query.SQL.Add('    tb_ecf_permissoes.per_sair_sistema,                   ');
    Query.SQL.Add('    tb_ecf_permissoes.per_liberar_venda,                  ');
    Query.SQL.Add('    tb_usuario.usu_nome                                   ');
    Query.SQL.Add('from tb_ecf_permissoes                                    ');
    Query.SQL.Add('   left outer join tb_usuario on (tb_ecf_permissoes.per_id = tb_usuario.usu_id) ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_ecf_permissoes.per_empresa = :per_empresa)      ');
    Query.ParamByName('per_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    if (pId <> EmptyStr) then
    begin
      Query.SQL.Add('   and                                                    ');
      Query.SQL.Add('      (tb_ecf_permissoes.per_id = :per_id)                ');
      Query.ParamByName('per_id').AsString := pId;
    end;
    if (pSenha <> EmptyStr) then
    begin
      Query.SQL.Add('   and                                                    ');
      Query.SQL.Add('      (tb_ecf_permissoes.per_senha = :per_senha)          ');
      Query.ParamByName('per_senha').AsString := pSenha;
    end;
    Query.SQL.Add('   )                                                      ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      objPermissoesECF.FPerId              :=   Query.FieldByName('per_id').AsInteger;
      objPermissoesECF.FPerStatus          :=   Query.FieldByName('per_status').AsString;
      objPermissoesECF.FPerAbrirGaveta     :=   Query.FieldByName('per_abrir_gaveta').AsString;
      objPermissoesECF.FPerCancelarItem    :=   Query.FieldByName('per_cancelar_item').AsString;
      objPermissoesECF.FPerCancelarCupom   :=   Query.FieldByName('per_cancelar_cupom').AsString;
      objPermissoesECF.FPerDescontoItem    :=   Query.FieldByName('per_desconto_item').AsString;
      objPermissoesECF.FPerDescontoCupom   :=   Query.FieldByName('per_desconto_cupom').AsString;
      objPermissoesECF.FPerFechamentoCaixa :=   Query.FieldByName('per_fechamento_caixa').AsString;
      objPermissoesECF.FPerLeituraX        :=   Query.FieldByName('per_leitura_x').AsString;
      objPermissoesECF.FPerMemoriaFiscal   :=   Query.FieldByName('per_memoria_fiscal').AsString;
      objPermissoesECF.FPerReducaoZ        :=   Query.FieldByName('per_reducao_z').AsString;
      objPermissoesECF.FPerSangria         :=   Query.FieldByName('per_sangria').AsString;
      objPermissoesECF.FPerSuprimento      :=   Query.FieldByName('per_suprimento').AsString;
      objPermissoesECF.FPerSairSistema     :=   Query.FieldByName('per_sair_sistema').AsString;
      objPermissoesECF.FPerLiberacaoVenda  :=   Query.FieldByName('per_liberar_venda').AsString;
      objPermissoesECF.FPerNome            :=   Query.FieldByName('usu_nome').AsString;
    end
    else
      objPermissoesECF.FPerId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := objPermissoesECF;
end;


function VerificaDuplicidadePermissoes(pSenha : string) : Boolean;
var
  objPermissoesECF: TPermissoesECF;
begin
  objPermissoesECF := RetornarDadosPermissoes(DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_ID.AsString, '');
  try
    if (objPermissoesECF.FPerId > 0) then
    begin
      Result := True;
      raise Exception.Create('Permissão já cadastrada!');
    end
    else
      Result := False;
  finally
    objPermissoesECF.Free;
  end;
end;

procedure AbrirQueryImpressaoCartaoGerente(pID: Integer);
begin
  DMPermissoesECF.fdqryCARTAO_SENHA.Close();
  DMPermissoesECF.fdqryCARTAO_SENHA.ParamByName('per_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPermissoesECF.fdqryCARTAO_SENHA.ParamByName('sen_lib_id').AsInteger := pID;
  DMPermissoesECF.fdqryCARTAO_SENHA.Open();
end;

end.
