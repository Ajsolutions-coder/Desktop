unit UClassEmpresa;

interface

uses UClassGlobal, UDMEmpresa, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade, Dialogs, Forms,
  UClassLicencas;

Type
  TEmpresa = Class
    EmpId: Integer;
    EmpFantasia: String;
  End;

  TEmpConfNFe  = class
  protected
    FEmpnEmpresa                   : Integer;
    FEmpnGeralFormaEmissao         : Integer;
    FEmpnGeralLogo                 : string;
    FEmpnGeralSalvarResposta       : string;
    FEmpnGeralArquivosResposta     : string;
    FEmpnGeralArquivosSchema       : string;
    FEmpnCertificadoCaminho        : string;
    FEmpnCertificadoSerial         : string;
    FEmpnCertificadoSenha          : string;
    FEmpnWsUf                      : string;
    FEmpnWsAmbiente                : Integer;
    FEmpnWsProxyHost               : string;
    FEmpnWsProxyPorta              : string;
    FEmpnWsProxyUsuario            : string;
    FEmpnWsProxySenha              : string;

    FEmpnGeralFormaEmissaoMDFe     : Integer;
    FEmpnGeralSalvarRespostaMDFe   : string;
    FEmpnGeralArquivosRespostaMDFe : string;
    FEmpnModeloMDFe                : Integer;
    FEmpnSerieMDFe                 : Integer;
    FEmpnICMSPartilhaUfDest        : Currency;

    FEmpnGeralFormaEmissaoCTe     : Integer;
    FEmpnGeralSalvarRespostaCTe   : string;
    FEmpnGeralArquivosRespostaCTe : string;
    FEmpnModeloCTe                : Integer;
    FEmpnSerieCTe                 : Integer;

  published
    property EmpnEmpresa                   : Integer read FEmpnEmpresa                    write FEmpnEmpresa               ;
    property EmpnGeralFormaEmissao         : Integer read FEmpnGeralFormaEmissao          write FEmpnGeralFormaEmissao     ;
    property EmpnGeralLogo                 : string  read FEmpnGeralLogo                  write FEmpnGeralLogo             ;
    property EmpnGeralSalvarResposta       : string  read FEmpnGeralSalvarResposta        write FEmpnGeralSalvarResposta   ;
    property EmpnGeralArquivosResposta     : string  read FEmpnGeralArquivosResposta      write FEmpnGeralArquivosResposta ;
    property EmpnGeralArquivosSchema       : string  read FEmpnGeralArquivosSchema        write FEmpnGeralArquivosSchema   ;
    property EmpnCertificadoCaminho        : string  read FEmpnCertificadoCaminho         write FEmpnCertificadoCaminho    ;
    property EmpnCertificadoSerial         : string  read FEmpnCertificadoSerial          write FEmpnCertificadoSerial     ;
    property EmpnCertificadoSenha          : string  read FEmpnCertificadoSenha           write FEmpnCertificadoSenha      ;
    property EmpnWsUf                      : string  read FEmpnWsUf                       write FEmpnWsUf                  ;
    property EmpnWsAmbiente                : Integer read FEmpnWsAmbiente                 write FEmpnWsAmbiente            ;
    property EmpnWsProxyHost               : string  read FEmpnWsProxyHost                write FEmpnWsProxyHost           ;
    property EmpnWsProxyPorta              : string  read FEmpnWsProxyPorta               write FEmpnWsProxyPorta          ;
    property EmpnWsProxyUsuario            : string  read FEmpnWsProxyUsuario             write FEmpnWsProxyUsuario        ;
    property EmpnWsProxySenha              : string  read FEmpnWsProxySenha               write FEmpnWsProxySenha          ;

    property EmpnGeralFormaEmissaoMDFe     : Integer  read FEmpnGeralFormaEmissaoMDFe     write FEmpnGeralFormaEmissaoMDFe ;
    property EmpnGeralSalvarRespostaMDFe   : string   read FEmpnGeralSalvarRespostaMDFe   write FEmpnGeralSalvarRespostaMDFe;
    property EmpnGeralArquivosRespostaMDFe : string   read FEmpnGeralArquivosRespostaMDFe write FEmpnGeralArquivosRespostaMDFe;
    property EmpnModeloMDFe                : Integer  read FEmpnModeloMDFe                write FEmpnModeloMDFe            ;
    property EmpnSerieMDFe                 : Integer  read FEmpnSerieMDFe                 write FEmpnSerieMDFe             ;
    property EmpnICMSPartilhaUfDest        : Currency read FEmpnICMSPartilhaUfDest        write FEmpnICMSPartilhaUfDest    ;

    property EmpnGeralFormaEmissaoCTe     : Integer  read FEmpnGeralFormaEmissaoCTe     write FEmpnGeralFormaEmissaoCTe ;
    property EmpnGeralSalvarRespostaCTe   : string   read FEmpnGeralSalvarRespostaCTe   write FEmpnGeralSalvarRespostaCTe;
    property EmpnGeralArquivosRespostaCTe : string   read FEmpnGeralArquivosRespostaCTe write FEmpnGeralArquivosRespostaCTe;
    property EmpnModeloCTe                : Integer  read FEmpnModeloCTe                write FEmpnModeloCTe            ;
    property EmpnSerieCTe                 : Integer  read FEmpnSerieCTe                 write FEmpnSerieCTe             ;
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
  procedure AbrirQueryPesquisa(pEmpresa: Integer);
  procedure FecharQueryLista();
  procedure FecharQueryPesquisa();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function ProximoID(): Integer;
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  function ExisteCNPJ(pEmpresa: Integer; pCNPJ: string): Boolean;

  // Relatorios
  procedure GravarSerial(pEmpresa: Integer; pSerial: string);
  procedure AtualizarLicenca();


implementation

{ TUsuario }

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  UClassEmpresa.AbrirQueryPesquisa(pAbertura.pInteger01);

  DMEmpresa.fdqryTB_EMPRESA.Close;
  DMEmpresa.fdqryTB_EMPRESA.ParamByName('emp_id').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMPRESA.Open;
end;

procedure AbrirQueryLista;
begin
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
  DMEmpresa.fdqryLISTA_EMPRESA.Open();
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := False;
  if TGlobal.GetInstance.Demo then
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := 'emp_demo = ''S'''
  else
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := 'emp_demo <> ''S''';
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := True;
end;

procedure AbrirQueryPesquisa(pEmpresa: integer);
begin
  DMEmpresa.fdqryPESQUISA_EMPRESA.Close;
  DMEmpresa.fdqryPESQUISA_EMPRESA.ParamByName('emp_id').AsInteger := pEmpresa;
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

procedure FecharQueryPesquisa;
begin
  DMEmpresa.fdqryPESQUISA_EMPRESA.Close;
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
      //Gravar Serial
      if (DMEmpresa.fdqryTB_EMPRESA.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMPRESA.Post;
      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.CommitRetaining;

      // Incluir ou alterar licenca
      UClassEmpresa.AtualizarLicenca();

      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMEmpresa.fdqryTB_EMPRESA.Delete;
      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEmpresa.fdqryTB_EMPRESA.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMPRESA.Cancel;
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.Rollback;
  end;
  DMEmpresa.fdqryTB_EMPRESA.Close;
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

    // 2 - Incluir o novo registro
    DMEmpresa.fdqryTB_EMPRESA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger := ProximoID;
    // Informar se é empresa DEMO
    if (TGlobal.GetInstance.Demo) then
      DMEmpresa.fdqryTB_EMPRESAEMP_DEMO.AsString := 'S'
    else
      DMEmpresa.fdqryTB_EMPRESAEMP_DEMO.AsString := 'N';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMEmpresa.fdqryTB_EMPRESA.Edit;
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

procedure GravarSerial(pEmpresa: Integer; pSerial: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_empresa set  ');
    Query.SQL.Add('   tb_empresa.emp_serial = :emp_serial ');
    Query.SQL.Add(' where tb_empresa.emp_id = :emp_id');
    Query.ParamByName('emp_serial').AsString := pSerial;
    Query.ParamByName('emp_id').AsInteger := pEmpresa;
    Query.ExecSQL();
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarLicenca();
var
  vLicenca, vLicencaAtualizada: TLicenca;
  vCidade: TCidade;
begin
  if not(TGLobal.GetInstance.getConexaoInternet) then
    exit;
  vLicencaAtualizada := TLicenca.Create;
  try
    vLicencaAtualizada.CliNome    := DMEmpresa.fdqryTB_EMPRESAEMP_RAZAO_SOCIAL.AsString;
    vLicencaAtualizada.CliCnpjCpf := DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString;
    vLicencaAtualizada.CliDtLancamento := getNow;
    vLicencaAtualizada.CliValidade := getDate + 30;
    vLicencaAtualizada.CliUltimoAcesso := getDate;
    vLicencaAtualizada.CliCnpjCpf       := DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString;
    vLicencaAtualizada.CliStatus        := 'V';
    vLicencaAtualizada.CliNome          := DMEmpresa.fdqryTB_EMPRESAEMP_RAZAO_SOCIAL.AsString;
    vLicencaAtualizada.CliFantasia      := DMEmpresa.fdqryTB_EMPRESAEMP_FANTASIA.AsString;
    vLicencaAtualizada.CliDtLancamento  := getNow;
    vLicencaAtualizada.CliValidade      := getDate + 30;
    vLicencaAtualizada.CliUltimoAcesso  := getNow;
    vLicencaAtualizada.CliEndereco      := DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString;
    vLicencaAtualizada.CliNumero        := DMEmpresa.fdqryTB_EMPRESAEMP_NUMERO.AsString;
    vLicencaAtualizada.CliIe            := DMEmpresa.fdqryTB_EMPRESAEMP_IE.AsString;
    vLicencaAtualizada.CliBairro        := DMEmpresa.fdqryTB_EMPRESAEMP_BAIRRO.AsString;
    vCidade := UClassCidade.RetornarDadosCidade(DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger);
    try
      vLicencaAtualizada.CliCidade        := vCidade.CidNome;
      vLicencaAtualizada.CliUF            := vCidade.CidUF;;
    finally
      FreeAndNil(vCidade);
    end;
    vLicencaAtualizada.CliCEP           := DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString;
    vLicencaAtualizada.CliTelefone      := DMEmpresa.fdqryTB_EMPRESAEMP_TELEFONE.AsString;
    vLicencaAtualizada.CliCelular       := DMEmpresa.fdqryTB_EMPRESAEMP_CELULAR.AsString;
    vLicencaAtualizada.CliEmail         := DMEmpresa.fdqryTB_EMPRESAEMP_EMAIL.AsString;
    vLicencaAtualizada.CliContato       := DMEmpresa.fdqryTB_EMPRESAEMP_CONTATO.AsString;
    vLicencaAtualizada.CliSistema       := ExtractFileName(Application.ExeName);
    vLicencaAtualizada.CliVersao        := TGlobal.GetInstance.VersaoExe;

    vLicenca := UClassLicencas.RetornarLicenca(DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString);
    try
      if (Trim(vLicenca.CliCnpjCpf) = EmptyStr) then
        UClassLicencas.IncluirLicenca(vLicencaAtualizada)
      else
        UClassLicencas.AlterarLicenca(vLicencaAtualizada);
    finally
      FreeAndNil(vLicenca);
    end;
  finally
    FreeAndNil(vLicenca);
  end;
end;

end.
