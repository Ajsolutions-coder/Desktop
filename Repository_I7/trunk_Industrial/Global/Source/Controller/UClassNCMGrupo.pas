unit UClassNCMGrupo;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassNCMTributoMsg, Vcl.Forms;

type
  TNCMGrupo = Class
  Protected
    FNcmgId: Integer;
    FNcmgDescricao: string;
    FNcmgNCM: string;

  Published
    property NcmgId : integer read FNcmgId write FNcmgId;
    property NcmgDescricao : string read FNcmgDescricao write FNcmgDescricao;
    property NcmgNCM : string read FNcmgNCM write FNcmgNCM;
  End;

  TNCMTributo = Class
  Protected
    FNcmtNcm         : string;
    FNcmtEstado      : integer;
    FNcmtIcmsOrigem  : string;
    FNcmtIcmsCst     : string;
    FNcmtIcmsCsosn   : string;
    FNcmtIcmsAliq    : Currency;
    FNcmtIcmsModBc   : string;
    FNcmtIcmsRedBc   : Currency;
    FNcmtIcmsStMva   : Currency;
    FNcmtIcmsStAliq  : Currency;
    FNcmtIcmsStRedBc : Currency;
    FNcmtFCPAliq     : Currency;
    FNcmtFCPSTAliq   : Currency;
    FNcmtDifAliq     : Currency;
    FNcmtIcmsStModBc : string;
    FNcmtTipoProd    : string;
    FNcmtTipoDest    : string;
    FNcmtCfop        : string;
    FNcmtMsg         : TNCMTributoMsg;
    FNcmtMotDeson    : integer;
    FNcmtCodBenef    : string;
    FNcmtIPICst      : string;
    FNcmtIPIAliq     : Currency;

  Published
    property NcmtNcm         : string     read  FNcmtNcm          write FNcmtNcm;
    property NcmtEstado      : integer    read  FNcmtEstado       write FNcmtEstado;
    property NcmtIcmsOrigem  : string     read  FNcmtIcmsOrigem   write FNcmtIcmsOrigem;
    property NcmtIcmsCst     : string     read  FNcmtIcmsCst      write FNcmtIcmsCst;
    property NcmtIcmsCsosn   : string     read  FNcmtIcmsCsosn    write FNcmtIcmsCsosn;
    property NcmtIcmsAliq    : Currency   read  FNcmtIcmsAliq     write FNcmtIcmsAliq;
    property NcmtIcmsModBc   : string     read  FNcmtIcmsModBc    write FNcmtIcmsModBc;
    property NcmtIcmsRedBc   : Currency   read  FNcmtIcmsRedBc    write FNcmtIcmsRedBc;
    property NcmtIcmsStMva   : Currency   read  FNcmtIcmsStMva    write FNcmtIcmsStMva;
    property NcmtIcmsStAliq  : Currency   read  FNcmtIcmsStAliq   write FNcmtIcmsStAliq;
    property NcmtIcmsStRedBc : Currency   read  FNcmtIcmsStRedBc  write FNcmtIcmsStRedBc;
    property NcmtDifAliq     : Currency   read  FNcmtDifAliq      write FNcmtDifAliq;
    property NcmtFCPAliq     : Currency   read  FNcmtFCPAliq      write FNcmtFCPAliq;
    property NcmtFCPSTAliq   : Currency   read  FNcmtFCPSTAliq      write FNcmtFCPSTAliq;
    property NcmtIcmsStModBc : string     read  FNcmtIcmsStModBc  write FNcmtIcmsStModBc;
    property NcmtTipoProd    : string     read  FNcmtTipoProd  write FNcmtTipoProd;
    property NcmtTipoDest    : string     read  FNcmtTipoDest  write FNcmtTipoDest;
    property NcmtMotDeson    : integer    read  FNcmtMotDeson  write FNcmtMotDeson;
    property NcmtCodBenef    : string     read  FNcmtCodBenef  write FNcmtCodBenef;
    property NcmtCfop        : string     read  FNcmtCfop  write FNcmtCfop;
    property NcmtMsg         : TNCMTributoMsg     read  FNcmtMsg  write FNcmtMsg;
    property NcmtIPICst      : string     read  FNcmtIPICst      write FNcmtIPICst;
    property NcmtIPIAliq     : Currency   read  FNcmtIPIAliq     write FNcmtIPIAliq;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  function ProximoID(): Integer;
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosNCMGrupo(pGrupo: Integer): TNCMGrupo;

  // Tributos UF - Inter Estaduais
  procedure AbrirQueryListaTributoUF(pGrupoTrib: Integer; pNCM: string);
  procedure AbrirQueryTributoUF(pAbertura: TParametro);
  procedure IniciarCadastroTributoUF(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroTributoUF(Botao, Acao: string);
  function RetornarDadosTributo(pGrupoTrib, pGrupoCFOP: Integer; pNCM, pUF: string; pTipoDest: string = 'T'; pTipoProd: string = 'T'; pCFOP: string = ''): TNCMTributo;

implementation

uses UDMNCMGrupo, UDMCidade;

procedure AbrirQueryLista;
begin
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.Open();
end;

procedure FecharQueryLista;
begin
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.Close;
  if (DMNCMGrupo.fdtrnsNCMGrupo.Active) then
    DMNCMGrupo.fdtrnsNCMGrupo.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB);
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.SQL.Clear;
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.SQL.Add(' order by tb_ncm_grupo_trib.ncmg_descricao');
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Close;
  DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.ParamByName('ncmg_id').AsInteger := pAbertura.pInteger01;
  DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Open;

  UClassNCMGrupo.AbrirQueryListaTributoUF(DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_ID.AsInteger,
                                          DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.AsString);
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.State in [dsEdit, dsInsert]) then
        DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Post;
      if (DMNCMGrupo.fdtrnsNCMGrupo.Active) then
        DMNCMGrupo.fdtrnsNCMGrupo.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Delete;
      if (DMNCMGrupo.fdtrnsNCMGrupo.Active) then
        DMNCMGrupo.fdtrnsNCMGrupo.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.State in [dsEdit]) then
      DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Cancel;
    if (DMNCMGrupo.fdtrnsNCMGrupo.Active) then
      DMNCMGrupo.fdtrnsNCMGrupo.Rollback;
  end;
  DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNCMGrupo.fdtrnsNCMGrupo.StartTransaction;
  DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_ID.AsInteger := UClassNCMGrupo.ProximoID;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB.Edit;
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
    Query.Transaction := DMNCMGrupo.fdtrnsNCMGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_ncm_grupo_trib.ncmg_id) + 1 PROXIMO_ID from tb_ncm_grupo_trib ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMNCMGrupo.fdqryPESQUISA_NCM_GRUPO.Close;
  Result := DMNCMGrupo.fdqryPESQUISA_NCM_GRUPO;
end;

procedure FecharQueryPesquisa();
begin
  DMNCMGrupo.fdqryPESQUISA_NCM_GRUPO.Close;
end;

function RetornarDadosNCMGrupo(pGrupo: Integer): TNCMGrupo;
var
  Query: TFDQuery;
  vNCMGrupo: TNCMGrupo;
begin
  vNCMGrupo := TNCMGrupo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNCMGrupo.fdtrnsNCMGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                  ');
    Query.SQL.Add('  tb_ncm_grupo_trib.ncmg_id,                            ');
    Query.SQL.Add('  tb_ncm_grupo_trib.ncmg_descricao,                     ');
    Query.SQL.Add('  tb_ncm_grupo_trib.ncmg_ncm                            ');
    Query.SQL.Add('from tb_ncm_grupo_trib                                  ');
    Query.SQL.Add('where                                                   ');
    Query.SQL.Add('   (                                                    ');
    Query.SQL.Add('      (tb_ncm_grupo_trib.ncmg_id = :ncmg_id)            ');
    Query.SQL.Add('   )                                                    ');
    Query.ParamByName('ncmg_id').AsInteger := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vNCMGrupo.NcmgId             := Query.FieldByName('ncmg_id').AsInteger;
      vNCMGrupo.NcmgDescricao      := Query.FieldByName('ncmg_descricao').AsString;
      vNCMGrupo.NcmgNCM            := Query.FieldByName('ncmg_ncm').AsString;
    end
    else
      vNCMGrupo.NcmgId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vNCMGrupo;
end;

// Tributos UF - Inter Estaduais
procedure AbrirQueryListaTributoUF(pGrupoTrib: Integer; pNCM: string);
begin
  DMCidade.fdqryLISTA_ESTADO.Open();

  DMNCMGrupo.fdqryLISTA_NCM_TRIBUTO.Close;
  DMNCMGrupo.fdqryLISTA_NCM_TRIBUTO.ParamByName('ncmt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNCMGrupo.fdqryLISTA_NCM_TRIBUTO.ParamByName('ncmt_grupo_trib').AsInteger := pGrupoTrib;
  DMNCMGrupo.fdqryLISTA_NCM_TRIBUTO.ParamByName('ncmt_ncm').AsString := pNCM;
  DMNCMGrupo.fdqryLISTA_NCM_TRIBUTO.Open();
end;

procedure AbrirQueryTributoUF(pAbertura: TParametro);
begin
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Close;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.ParamByName('ncmt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.ParamByName('ncmt_grupo_trib').AsInteger   := pAbertura.pInteger01;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.ParamByName('ncmt_ncm').AsString  := pAbertura.pString01;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.ParamByName('ncmt_estado').AsInteger   := pAbertura.pInteger02;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.ParamByName('ncmt_tipo_dest').AsString  := pAbertura.pString02;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.ParamByName('ncmt_tipo_prod').AsString  := pAbertura.pString03;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.ParamByName('ncmt_cfop').AsString  := pAbertura.pString04;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Open();
end;

procedure IniciarCadastroTributoUF(Acao: String; pAbertura: TParametro);
begin
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryTributoUF(pAbertura);

    // 2 - Incluir o novo registro
    DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Insert;
    // 3 - Preencher Chaves
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_GRUPO_TRIB.AsInteger := pAbertura.pInteger01;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_NCM.AsString := pAbertura.pString01;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_MOD_BC.AsString      := '3';
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ORIGEM.AsString      := '0';
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ALIQ.AsCurrency      := 0;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_RED_BC.AsCurrency    := 0;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_MOD_BC.AsString   := '4';
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_MVA.AsCurrency    := 0;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_ALIQ.AsCurrency   := 0;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_RED_BC.AsCurrency := 0;
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_FCP_ALIQ.AsCurrency       := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTributoUF(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTributoUF(pAbertura);
  end;
end;

procedure FinalizarCadastroTributoUF(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNCMGrupo.fdqryTB_NCM_TRIBUTO.State in [dsInsert, dsEdit]) then
        DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      if (DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Active) then
        DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Delete;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNCMGrupo.fdqryTB_NCM_TRIBUTO.State in [dsEdit, dsInsert]) then
      DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Cancel;
  end;
  DMNCMGrupo.fdqryTB_NCM_TRIBUTO.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
end;

function RetornarDadosTributo(pGrupoTrib, pGrupoCFOP: Integer; pNCM, pUF: string; pTipoDest: string = 'T'; pTipoProd: string = 'T'; pCFOP: string = ''): TNCMTributo;
var
  Query: TFDQuery;
  vNCMTributo: TNCMTributo;
begin
  vNCMTributo := TNCMTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNCMGrupo.fdtrnsNCMGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                            ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_ncm,                                                      ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_estado,                                                   ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_icms_origem,                                              ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_icms_cst,                                                 ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_icms_csosn,                                               ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_cod_benef,                                                ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_mot_deson,                                                ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_icms_aliq, 0) as ncmt_icms_aliq,                 ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_dif_aliq, 0) as ncmt_dif_aliq,                   ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_icms_mod_bc,                                              ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_icms_red_bc, 0) as ncmt_icms_red_bc,             ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_icms_st_mva, 0) as ncmt_icms_st_mva,             ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_icms_st_aliq, 0) as ncmt_icms_st_aliq,           ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_icms_st_red_bc, 0) as ncmt_icms_st_red_bc,       ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_fcp_aliq, 0) as ncmt_fcp_aliq,                   ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_fcp_st_aliq, 0) as ncmt_fcp_st_aliq,             ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_icms_st_mod_bc,                                           ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_tipo_prod,                                                ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_tipo_dest,                                                ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_cfop,                                                     ');
    Query.SQL.Add('     tb_estado.est_sigla,                                                          ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_ipi_cst,                                                  ');
    Query.SQL.Add('     coalesce(tb_ncm_tributo.ncmt_ipi_aliq, 0) as ncmt_ipi_aliq,                   ');
    Query.SQL.Add('     tb_ncm_tributo.ncmt_msg_fiscal                                                ');
    Query.SQL.Add(' from tb_ncm_tributo                                                               ');
    Query.SQL.Add('    left outer join tb_estado on (tb_ncm_tributo.ncmt_estado = tb_estado.est_id)   ');
    Query.SQL.Add('    left outer join tb_cfop on (tb_ncm_tributo.ncmt_cfop = tb_cfop.cfop_codigo)    ');
    Query.SQL.Add(' where                                                                             ');
    Query.SQL.Add('       (tb_ncm_tributo.ncmt_empresa = :ncmt_empresa)                               ');

    Query.SQL.Add('    and                                                                            ');
    Query.SQL.Add('       (tb_ncm_tributo.ncmt_grupo_trib = :ncmt_grupo_trib)                         ');

    Query.SQL.Add('    and                                                                            ');
    Query.SQL.Add('       (tb_ncm_tributo.ncmt_ncm = :ncmt_ncm)                                       ');

    Query.SQL.Add('    and                                                                            ');
    Query.SQL.Add('       (tb_estado.est_sigla = :est_sigla)                                          ');

    Query.SQL.Add('    and                                                                            ');
    Query.SQL.Add('       (tb_ncm_tributo.ncmt_tipo_dest = :ncmt_tipo_dest)                           ');

    if (pTipoProd <> '') then
    begin
      Query.SQL.Add('    and (tb_ncm_tributo.ncmt_tipo_prod = :ncmt_tipo_prod)                          ');
      Query.ParamByName('ncmt_tipo_prod').AsString := pTipoProd;
    end;

    if (pGrupoCFOP > 0) then
    begin
      Query.SQL.Add('    and (tb_cfop.cfop_grupo = :cfop_grupo)                                       ');
      Query.ParamByName('cfop_grupo').AsInteger := pGrupoCFOP;
    end;

    if (pCFOP <> '') then
    begin
      Query.SQL.Add('    and (tb_ncm_tributo.ncmt_cfop = :ncmt_cfop)                                  ');
      Query.ParamByName('ncmt_cfop').AsString := pCFOP;
    end;

    Query.SQL.Add('    order by tb_ncm_tributo.ncmt_cfop                                              ');

    Query.ParamByName('ncmt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ncmt_grupo_trib').AsInteger := pGrupoTrib;
    Query.ParamByName('ncmt_ncm').AsString := pNCM;
    Query.ParamByName('est_sigla').AsString := pUF;
    Query.ParamByName('ncmt_tipo_dest').AsString := pTipoDest;

//    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlgrupotrib.txt');

    Query.Open;
    Query.First;
    if (Query.RecordCount > 0) then
    begin
      vNCMTributo.NcmtNcm         := Query.FieldByName('ncmt_ncm').AsString;
      vNCMTributo.NcmtEstado      := Query.FieldByName('ncmt_estado').AsInteger;
      vNCMTributo.NcmtIcmsorigem  := Query.FieldByName('ncmt_icms_origem').AsString;
      vNCMTributo.NcmtIcmsCst     := Query.FieldByName('ncmt_icms_cst').AsString;
      vNCMTributo.NcmtIcmsCsosn   := Query.FieldByName('ncmt_icms_csosn').AsString;
      vNCMTributo.NcmtIcmsAliq    := Query.FieldByName('ncmt_icms_aliq').AsCurrency;
      vNCMTributo.NcmtIcmsModBc   := Query.FieldByName('ncmt_icms_mod_bc').AsString;
      vNCMTributo.NcmtIcmsRedBc   := Query.FieldByName('ncmt_icms_red_bc').AsCurrency;
      vNCMTributo.NcmtIcmsStMva   := Query.FieldByName('ncmt_icms_st_mva').AsCurrency;
      vNCMTributo.NcmtIcmsStAliq  := Query.FieldByName('ncmt_icms_st_aliq').AsCurrency;
      vNCMTributo.NcmtIcmsStRedBc := Query.FieldByName('ncmt_icms_st_red_bc').AsCurrency;
      vNCMTributo.NcmtFCPAliq     := Query.FieldByName('ncmt_fcp_aliq').AsCurrency;
      vNCMTributo.NcmtFCPSTAliq   := Query.FieldByName('ncmt_fcp_st_aliq').AsCurrency;
      vNCMTributo.NcmtIcmsStModBc := Query.FieldByName('ncmt_icms_st_mod_bc').AsString;
      vNCMTributo.NcmtTipoProd    := Query.FieldByName('ncmt_tipo_prod').AsString;
      vNCMTributo.NcmtTipoDest    := Query.FieldByName('ncmt_tipo_dest').AsString;
      vNCMTributo.NcmtCfop        := Query.FieldByName('ncmt_cfop').AsString;
      vNCMTributo.NcmtDifAliq     := Query.FieldByName('ncmt_dif_aliq').AsCurrency;
      vNCMTributo.NcmtCodBenef    := Query.FieldByName('ncmt_cod_benef').AsString;
      vNCMTributo.NcmtMotDeson    := Query.FieldByName('ncmt_mot_deson').AsInteger;
      vNCMTributo.NcmtIPICst      := Query.FieldByName('ncmt_ipi_cst').AsString;
      vNCMTributo.NcmtIPIAliq     := Query.FieldByName('ncmt_ipi_aliq').AsCurrency;

      vNCMTributo.NcmtMsg         := UClassNCMTributoMsg.RetornarDadosMsg(Query.FieldByName('ncmt_msg_fiscal').AsInteger);
    end
    else
      vNCMTributo.NcmtNcm := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vNCMTributo;
end;


end.
