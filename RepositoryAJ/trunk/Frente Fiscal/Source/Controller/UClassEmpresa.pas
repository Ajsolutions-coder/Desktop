unit UClassEmpresa;

interface

uses UClassGlobal, UDMEmpresa, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade, Dialogs;

Type
  TEmpresa = Class
    EmpId: Integer;
    EmpFantasia: String;
  End;

  TEmpConfNFe  = class
  protected
    FEmpnEmpresa                : Integer;
    FEmpnGeralFormaEmissao      : Integer;
    FEmpnGeralLogo              : string;
    FEmpnGeralSalvarResposta    : string;
    FEmpnGeralArquivosResposta  : string;
    FEmpnGeralArquivosSchema    : string;
    FEmpnCertificadoCaminho     : string;
    FEmpnCertificadoSerial      : string;
    FEmpnCertificadoSenha       : string;
    FEmpnWsUf                   : string;
    FEmpnWsAmbiente             : Integer;
    FEmpnWsProxyHost            : string;
    FEmpnWsProxyPorta           : string;
    FEmpnWsProxyUsuario         : string;
    FEmpnWsProxySenha           : string;

  published
    property EmpnEmpresa               : Integer read FEmpnEmpresa               write FEmpnEmpresa               ;
    property EmpnGeralFormaEmissao     : Integer read FEmpnGeralFormaEmissao     write FEmpnGeralFormaEmissao     ;
    property EmpnGeralLogo             : string  read FEmpnGeralLogo             write FEmpnGeralLogo             ;
    property EmpnGeralSalvarResposta   : string  read FEmpnGeralSalvarResposta   write FEmpnGeralSalvarResposta   ;
    property EmpnGeralArquivosResposta : string  read FEmpnGeralArquivosResposta write FEmpnGeralArquivosResposta ;
    property EmpnGeralArquivosSchema   : string  read FEmpnGeralArquivosSchema   write FEmpnGeralArquivosSchema   ;
    property EmpnCertificadoCaminho    : string  read FEmpnCertificadoCaminho    write FEmpnCertificadoCaminho    ;
    property EmpnCertificadoSerial     : string  read FEmpnCertificadoSerial     write FEmpnCertificadoSerial     ;
    property EmpnCertificadoSenha      : string  read FEmpnCertificadoSenha      write FEmpnCertificadoSenha      ;
    property EmpnWsUf                  : string  read FEmpnWsUf                  write FEmpnWsUf                  ;
    property EmpnWsAmbiente            : Integer read FEmpnWsAmbiente            write FEmpnWsAmbiente            ;
    property EmpnWsProxyHost           : string  read FEmpnWsProxyHost           write FEmpnWsProxyHost           ;
    property EmpnWsProxyPorta          : string  read FEmpnWsProxyPorta          write FEmpnWsProxyPorta          ;
    property EmpnWsProxyUsuario        : string  read FEmpnWsProxyUsuario        write FEmpnWsProxyUsuario        ;
    property EmpnWsProxySenha          : string  read FEmpnWsProxySenha          write FEmpnWsProxySenha          ;
  end;

  TEmpContador = class
    FEconNome                   : string;
    FEconCpf                    : string;
    FEconCnpj                   : string;
    FEconCrc                    : string;
    FEconEndereco               : string;
    FEconNumero                 : string;
    FEconComplemento            : string;
    FEconBairro                 : string;
    FEconCidade                 : Integer;
    FEconCep                    : string;
    FEconTelefone               : string;
    FEconFax                    : string;
    FEconEmail                  : string;

    property EconNome                     : string read FEconNome                 write FEconNome                 ;
    property EconCpf                      : string read FEconCpf                  write FEconCpf                  ;
    property EconCnpj                     : string read FEconCnpj                 write FEconCnpj                 ;
    property EconCrc                      : string read FEconCrc                  write FEconCrc                  ;
    property EconEndereco                 : string read FEconEndereco             write FEconEndereco             ;
    property EconNumero                   : string read FEconNumero               write FEconNumero               ;
    property EconComplemento              : string read FEconComplemento          write FEconComplemento          ;
    property EconBairro                   : string read FEconBairro               write FEconBairro               ;
    property EconCidade                   : Integer read FEconCidade               write FEconCidade              ;
    property EconCep                      : string read FEconCep                  write FEconCep                  ;
    property EconTelefone                 : string read FEconTelefone             write FEconTelefone             ;
    property EconFax                      : string read FEconFax                  write FEconFax                  ;
    property EconEmail                    : string read FEconEmail                write FEconEmail                ;

  end;
  procedure AbrirQueryLista();
  procedure AbrirQueryPesquisa(pAbertura: TParametro);
  procedure FecharQueryLista();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function ProximoID(): Integer;
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  function ExisteCNPJ(pEmpresa: Integer; pCNPJ: string): Boolean;
  // Configurações NFe
  procedure AbrirQueryConfNFe(pAbertura: TParametro);
  // Empresas de heraça
  procedure AbrirQueryEmpresaHeranca(pEmpresa: integer);
  procedure FecharQueryEmpresaHeranca();

implementation

{ TUsuario }

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  UClassEmpresa.AbrirQueryPesquisa(pAbertura);
  DMEmpresa.fdqryTB_EMPRESA.Close;
  DMEmpresa.fdqryTB_EMPRESA.ParamByName('emp_id').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMPRESA.Open;

  DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
  DMEmpresa.fdqryTB_EMP_CONTADOR.ParamByName('econ_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_CONTADOR.Open;
end;

procedure AbrirQueryLista;
begin
  DMEmpresa.fdqryLISTA_EMPRESA.Open();
end;

procedure AbrirQueryPesquisa(pAbertura: TParametro);
begin
  DMEmpresa.fdqryPESQUISA_EMPRESA.Close;
  DMEmpresa.fdqryPESQUISA_EMPRESA.ParamByName('emp_id').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryPESQUISA_EMPRESA.Open;
end;

function ExisteCNPJ(pEmpresa: Integer; pCNPJ: string): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select '''' from tb_empresa ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_empresa.emp_id <> :emp_id) and ');
    Query.SQL.Add('  (tb_empresa.emp_cnpj = :emp_cnpj) ');
    Query.ParamByName('emp_id').AsInteger := pEmpresa;
    Query.ParamByName('emp_cnpj').AsString := pCNPJ;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

procedure FecharQueryLista;
begin
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
  if (DMEmpresa.fdtrnsEmpresa.Active) then
    DMEmpresa.fdtrnsEmpresa.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMEmpresa.fdqryLISTA_EMPRESA);
  DMEmpresa.fdqryLISTA_EMPRESA.SQL.Clear;
  DMEmpresa.fdqryLISTA_EMPRESA.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMEmpresa.fdqryLISTA_EMPRESA.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMEmpresa.fdqryLISTA_EMPRESA.SQL.Add(' order by tb_empresa.emp_id');
  DMEmpresa.fdqryLISTA_EMPRESA.Open();
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin

      if (DMEmpresa.fdqryTB_EMPRESA.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMPRESA.Post;
      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.CommitRetaining;
      // Empresa Conf NFe
      if ((Acao = 'I') or (Acao = 'A')) and (DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_FORMA_EMISSAO.AsInteger > 1) then
        DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_DT_HR_CONT.AsDateTime := Now;

      if (DMEmpresa.fdqryTB_EMP_CONF_NFE.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_CONF_NFE.Post;

      if not (DMEmpresa.fdqryTB_EMP_CONTADORECON_EMPRESA.AsInteger > 0) then
        DMEmpresa.fdqryTB_EMP_CONTADORECON_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;
      if (DMEmpresa.fdqryTB_EMP_CONTADOR.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_CONTADOR.Post;
      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMEmpresa.fdqryTB_EMPRESA.Delete;
      DMEmpresa.fdqryTB_EMP_CONF_NFE.Delete;
      DMEmpresa.fdqryTB_EMP_CONTADOR.Delete;
      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEmpresa.fdqryTB_EMPRESA.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMPRESA.Cancel;
    if (DMEmpresa.fdqryTB_EMP_CONTADOR.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMP_CONTADOR.Cancel;
    if (DMEmpresa.fdqryTB_EMP_CONF_NFE.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMP_CONF_NFE.Cancel;

    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.Rollback;
  end;
  DMEmpresa.fdqryTB_EMPRESA.Close;
  DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
  DMEmpresa.fdqryTB_EMP_CONF_NFE.Close;
  UClassCidade.FecharQueryLista;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMEmpresa.fdqryTB_EMPRESA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);
    AbrirQueryConfNFe(pAbertura);

    // 2 - Incluir o novo registro
    DMEmpresa.fdqryTB_EMPRESA.Insert;
    DMEmpresa.fdqryTB_EMP_CONF_NFE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger := ProximoID;
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;
    DMEmpresa.fdqryTB_EMPRESAEMP_TIPO.AsString := 'M';
    DMEmpresa.fdqryTB_EMPRESAEMP_CRT.AsInteger := 3;  //1 - SIMPLES NACIONAL
                                                      //2 - SIMPLES NACIONAL - EXCESSO DE SUBLIMITE DA RECEITA BRUTA
                                                      //3 - TRIBUTAÇÃO NORMAL
    DMEmpresa.fdqryTB_EMP_CONTADOR.Insert;
    DMEmpresa.fdqryTB_EMP_CONTADORECON_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    AbrirQueryConfNFe(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMEmpresa.fdqryTB_EMPRESA.Edit;
    DMEmpresa.fdqryTB_EMP_CONF_NFE.Edit;
    DMEmpresa.fdqryTB_EMP_CONTADOR.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    AbrirQueryConfNFe(pAbertura);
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
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_empresa.emp_id) + 1 PROXIMO_ID from tb_empresa ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

// Configurações NFe
procedure AbrirQueryConfNFe(pAbertura: TParametro);
begin
  DMEmpresa.fdqryTB_EMP_CONF_NFE.Close;
  DMEmpresa.fdqryTB_EMP_CONF_NFE.ParamByName('empn_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_CONF_NFE.Open;
end;

function RetornarDadosConfNFe(): TEmpConfNFe;
var
  Query: TFDQuery;
  vEmpresaConfNFe: TEmpConfNFe;
begin
  vEmpresaConfNFe := TEmpConfNFe.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_empresa,                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao,             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_logo,                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta,           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivos_resposta,         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivos_schema,           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_caminho,             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_serial,              ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_senha,               ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_uf,                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_ambiente,                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_host,                   ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_porta,                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_usuario,                ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_senha                   ');
    Query.SQL.Add('from tb_emp_conf_nfe                                      ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa)      ');
    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vEmpresaConfNFe.EmpnEmpresa              :=   Query.FieldByName('empn_empresa').AsInteger;
      vEmpresaConfNFe.EmpnGeralFormaEmissao    :=   Query.FieldByName('empn_geral_forma_emissao').AsInteger;
      vEmpresaConfNFe.EmpnGeralLogo            :=   Query.FieldByName('empn_geral_logo').AsString;
      vEmpresaConfNFe.EmpnGeralSalvarResposta  :=   Query.FieldByName('empn_geral_salvar_resposta').AsString;
      vEmpresaConfNFe.EmpnGeralArquivosResposta:=   Query.FieldByName('empn_geral_arquivos_resposta').AsString;
      vEmpresaConfNFe.EmpnGeralArquivosSchema  :=   Query.FieldByName('empn_geral_arquivos_schema').AsString;
      vEmpresaConfNFe.EmpnCertificadoCaminho   :=   Query.FieldByName('empn_certificado_caminho').AsString;
      vEmpresaConfNFe.EmpnCertificadoSerial    :=   Query.FieldByName('empn_certificado_serial').AsString;
      vEmpresaConfNFe.EmpnCertificadoSenha     :=   Query.FieldByName('empn_certificado_senha').AsString;
      vEmpresaConfNFe.EmpnWsUf                 :=   Query.FieldByName('empn_ws_uf').AsString;
      vEmpresaConfNFe.EmpnWsAmbiente           :=   Query.FieldByName('empn_ws_ambiente').AsInteger;
      vEmpresaConfNFe.EmpnWsProxyHost          :=   Query.FieldByName('empn_ws_proxy_host').AsString;
      vEmpresaConfNFe.EmpnWsProxyPorta         :=   Query.FieldByName('empn_ws_proxy_porta').AsString;
      vEmpresaConfNFe.EmpnWsProxyUsuario       :=   Query.FieldByName('empn_ws_proxy_usuario').AsString;
      vEmpresaConfNFe.EmpnWsProxySenha         :=   Query.FieldByName('empn_ws_proxy_senha').AsString;
    end
    else
      vEmpresaConfNFe.EmpnEmpresa := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEmpresaConfNFe;
end;

// Empresas de heraça
procedure AbrirQueryEmpresaHeranca(pEmpresa: integer);
begin
  DMEmpresa.fdqryEMPRESAS_HERANCA.Close;
  DMEmpresa.fdqryEMPRESAS_HERANCA.ParamByName('empc_empresa_herda').AsInteger := pEmpresa;
  DMEmpresa.fdqryEMPRESAS_HERANCA.Open;
end;

procedure FecharQueryEmpresaHeranca();
begin
  DMEmpresa.fdqryEMPRESAS_HERANCA.Close;
  if (DMEmpresa.fdtrnsEmpresa.Active) then
    DMEmpresa.fdtrnsEmpresa.Commit;
end;

end.
