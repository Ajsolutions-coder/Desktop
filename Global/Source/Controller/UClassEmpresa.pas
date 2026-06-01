unit UClassEmpresa;

interface

uses UClassGlobal, UDMEmpresa, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade, Dialogs, Forms; //, UClassLicencas;

Type
  TEmpresa = Class
    FEmpId: Integer;
    FEmpFantasia: String;
    FEmpRazaoSocial: String;
    FEmpCRT: Integer;
    FEmpCRTSN: Integer;
    FEmpCPFCNPJ : String;

    FEmpnEmailHost : String;
    FEmpnEmailPorta : String;
    FEmpnEmailUsuario : String;
    FEmpnEmailSenha : String;
    FEmpnEmailAssunto : String;
    FEmpnEmailSsl : String;
    FEmpnEmailTsl : String;
    FEmpnEmailConfirma : String;
    FEmpnEmailThread : String;
    FEmpnEmailReplay : String;
    FEmpnEmailReplayNome : String;
    FEmpnDescricaoRegime : String;

    published
    property EmpId          : Integer read FEmpId           write FEmpId;
    property EmpCRT         : Integer read FEmpCRT          write FEmpCRT;
    property EmpCRTSN       : Integer read FEmpCRTSN      write FEmpCRTSN;
    property EmpFantasia    : string  read FEmpFantasia     write FEmpFantasia;
    property EmpRazaoSocial : string  read FEmpRazaoSocial  write FEmpRazaoSocial;
    property EmpCPFCNPJ     : string  read FEmpCPFCNPJ      write FEmpCPFCNPJ;

    property EmpnEmailHost     : string  read FEmpnEmailHost      write FEmpnEmailHost;
    property EmpnEmailPorta     : string  read FEmpnEmailPorta      write FEmpnEmailPorta;
    property EmpnEmailUsuario     : string  read FEmpnEmailUsuario      write FEmpnEmailUsuario;
    property EmpnEmailSenha     : string  read FEmpnEmailSenha      write FEmpnEmailSenha;
    property EmpnEmailAssunto     : string  read FEmpnEmailAssunto      write FEmpnEmailAssunto;
    property EmpnEmailSsl     : string  read FEmpnEmailSsl      write FEmpnEmailSsl;
    property EmpnEmailTsl     : string  read FEmpnEmailTsl      write FEmpnEmailTsl;
    property EmpnEmailConfirma     : string  read FEmpnEmailConfirma      write FEmpnEmailConfirma;
    property EmpnEmailThread     : string  read FEmpnEmailThread      write FEmpnEmailThread;
    property EmpnEmailReplay     : string  read FEmpnEmailReplay      write FEmpnEmailReplay;
    property EmpnEmailReplayNome     : string  read FEmpnEmailReplayNome      write FEmpnEmailReplayNome;
    property EmpnDescricaoRegime     : string  read FEmpnDescricaoRegime      write FEmpnDescricaoRegime;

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
  procedure AbrirQueryLista(pStatus: string = '');
  procedure AbrirQueryPesquisa(pEmpresa: Integer);
  procedure FecharQueryLista();
  procedure FecharQueryPesquisa();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function ProximoID(): Integer;
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  function ExisteCNPJ(pEmpresa: Integer; pCNPJ: string): Boolean;

  // Configurações NFe
  procedure AbrirQueryConfNFe(pAbertura: TParametro);

  // Configurações Cadastros
  procedure AbrirQueryConfCadastros(pAbertura: TParametro);
  procedure AplicarCaixaPagamentos();
  procedure AplicarCaixaRecebimentos();
  procedure AplicarPlanoPagamentos();
  procedure AplicarPlanoRecebimentos();

  // Configuração servidor remoto
  procedure AbrirQueryConfServidorRemoto(pAbertura: TParametro);
  procedure FecharQueryConfServidorRemoto();

  // Empresas de heraça
  procedure AbrirQueryEmpresaHeranca(pEmpresa: integer; pEmpresaDestino: Integer = 0);
  procedure FecharQueryEmpresaHeranca();

  // Relatorios
  procedure AbrirQueryRelEmpresa();
  procedure FecharQueryRelEmpresa();
  procedure GravarSerial(pEmpresa: Integer; pSerial: string);
  procedure AtualizarLicenca();

  procedure InserirTabelaInsc_ST(pEstado: integer; pInscricao: string);
  function VerificaSeExisteInsc_St(pEstado: Integer): Boolean;

  procedure AbrirQueryEmpresaRelatorio(pStatus: string = '');

  function RetornarDadosEmpresa(pEmpresa: Integer): TEmpresa;

  procedure AlterarUltimoNumeroNFSe(pSerie: string; pEmpresa, pNumero, pAmbiente: Integer);
  procedure CarregarProvedorNFSe();

var
    QryAnterior,QryAnteriorConf, QryAnteriorCad, QryAnterioriMendes: TFDQuery;
    QryNovo, QryNovoConf, QryNovoCad, QryNovoiMendes: TFDQuery;

implementation

{ TUsuario }

uses UClassLicencas, UDMAuditoria, UClassAuditoria;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  UClassEmpresa.AbrirQueryPesquisa(pAbertura.pInteger01);

  DMEmpresa.fdqryTB_EMPRESA.Close;
  DMEmpresa.fdqryTB_EMPRESA.ParamByName('emp_id').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMPRESA.Open;

  DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
  DMEmpresa.fdqryTB_EMP_CONTADOR.ParamByName('econ_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_CONTADOR.Open;

  DMEmpresa.fdqryTB_CONFIG_TABLET.Close;
  DMEmpresa.fdqryTB_CONFIG_TABLET.ParamByName('ctb_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_CONFIG_TABLET.Open;

  DMEmpresa.fdqryTB_EMP_RESP_TECNICO.Close;
  DMEmpresa.fdqryTB_EMP_RESP_TECNICO.ParamByName('emrt_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_RESP_TECNICO.Open;

  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Close;
  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.ParamByName('emsr_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Open;

  DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Close;
  DMEmpresa.fdqryTB_EMP_CONF_IMENDES.ParamByName('empi_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Open;
end;

procedure AbrirQueryLista(pStatus: string = '');
begin
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
  DMEmpresa.fdqryLISTA_EMPRESA.Open();
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := False;

  if TGlobal.GetInstance.Demo then
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := 'emp_demo = ''S'''
  else
  if (pStatus = EmptyStr) then
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := '(emp_demo <> ''S'')'
  else
  if not(pStatus = EmptyStr) then
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := '(emp_demo <> ''S'') and (emp_status <> ''I'')';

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
var
  vEmpresaId, vEmpresaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vEmpresaId := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsString;
    vEmpresaNome := DMEmpresa.fdqryTB_EMPRESAEMP_FANTASIA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      //Gravar Serial
      if (DMEmpresa.fdqryTB_EMPRESAEMP_SERIAL.AsString = EmptyStr) and (Acao <> 'V') then
        DMEmpresa.fdqryTB_EMPRESAEMP_SERIAL.AsString := TGlobal.GetInstance.Criptografa('VALIDADE' + FormatDateTime('dd/mm/yyyy', (getDate + 30)), 7);

      if (DMEmpresa.fdqryTB_EMPRESA.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMPRESA.Post;

      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.CommitRetaining;

      // Empresa Conf NFe
      if ((Acao = 'I') or (Acao = 'A')) and (DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_FORMA_EMISSAO.AsInteger > 1) then
        DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_DT_HR_CONT.AsDateTime := getNow;

      if (DMEmpresa.fdqryTB_EMP_CONF_NFE.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_CONF_NFE.Post;

      if not (DMEmpresa.fdqryTB_EMP_CONTADORECON_EMPRESA.AsInteger > 0) then
        DMEmpresa.fdqryTB_EMP_CONTADORECON_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

      if (DMEmpresa.fdqryTB_EMP_CONTADOR.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_CONTADOR.Post;

      if not (DMEmpresa.fdqryTB_CONFIG_TABLETCTB_EMPRESA.AsInteger > 0) then
        DMEmpresa.fdqryTB_CONFIG_TABLETCTB_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

      if (DMEmpresa.fdqryTB_CONFIG_TABLET.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_CONFIG_TABLET.Post;

      if not (DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_EMPRESA.AsInteger > 0) then
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

      if (DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Post;

      if not (DMEmpresa.fdqryTB_EMP_RESP_TECNICOEMRT_EMPRESA.AsInteger > 0) then
        DMEmpresa.fdqryTB_EMP_RESP_TECNICOEMRT_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

      if (DMEmpresa.fdqryTB_EMP_RESP_TECNICO.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_RESP_TECNICO.Post;

      if not (DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTOEMSR_EMPRESA.AsInteger > 0) then
        DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTOEMSR_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

      if (DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Post;

      if (DMEmpresa.fdqryTB_EMP_CONF_IMENDES.State in [dsEdit, dsInsert]) then
        DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Post;

      // Incluir ou alterar licenca
      //UClassEmpresa.AtualizarLicenca();


      // Auditar se for diferente de Visualizar
      if (Acao <> 'V') then
      begin
        QryNovo := DMEmpresa.fdqryTB_EMPRESA;
        UClassAuditoria.AuditarQuery('TB_EMPRESA',
                                     'EMPRESA',
                                     vEmpresaId,
                                     vEmpresaNome,
                                     Acao,
                                     getNow,
                                     QryAnterior,
                                     QryNovo,
                                     DMEmpresa.fdtrnsEmpresa,
                                     TGlobal.GetInstance.UsuId);

        QryNovoConf := DMEmpresa.fdqryTB_EMP_CONF_NFE;
        UClassAuditoria.AuditarQuery('TB_EMP_CONF_NFE',
                                     'EMPRESA NFE',
                                     vEmpresaId,
                                     vEmpresaNome,
                                     Acao,
                                     getNow,
                                     QryAnteriorConf,
                                     QryNovoConf,
                                     DMEmpresa.fdtrnsEmpresa,
                                     TGlobal.GetInstance.UsuId);

        QryNovoCad := DMEmpresa.fdqryTB_EMP_CONF_CADASTROS;
        UClassAuditoria.AuditarQuery('TB_EMP_CONF_CADASTROS',
                                     'EMPRESA CADASTRO',
                                     vEmpresaId,
                                     vEmpresaNome,
                                     Acao,
                                     getNow,
                                     QryAnteriorCad,
                                     QryNovoCad,
                                     DMEmpresa.fdtrnsEmpresa,
                                     TGlobal.GetInstance.UsuId);

      end;

      if (DMEmpresa.fdtrnsEmpresa.Active) then
        DMEmpresa.fdtrnsEmpresa.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_NFE.Delete;
      DMEmpresa.fdqryTB_EMP_CONTADOR.Delete;
      DMEmpresa.fdqryTB_CONFIG_TABLET.Delete;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Delete;
      DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Delete;
      DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Delete;
      DMEmpresa.fdqryTB_EMPRESA.Delete;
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

    if (DMEmpresa.fdqryTB_CONFIG_TABLET.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_CONFIG_TABLET.Cancel;

    if (DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Cancel;

    if (DMEmpresa.fdqryTB_EMP_CONF_NFE.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMP_CONF_NFE.Cancel;

    if (DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Cancel;

    if (DMEmpresa.fdqryTB_EMP_CONF_IMENDES.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Cancel;


    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.Rollback;
  end;
  DMEmpresa.fdqryTB_EMPRESA.Close;
  DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
  DMEmpresa.fdqryTB_EMP_RESP_TECNICO.Close;
  DMEmpresa.fdqryTB_CONFIG_TABLET.Close;
  DMEmpresa.fdqryTB_EMP_CONF_NFE.Close;
  DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Close;
  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Close;
  DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Close;
//  UClassCidade.FecharQueryLista;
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
    AbrirQueryConfCadastros(pAbertura);
    AbrirQueryConfServidorRemoto(pAbertura);

    // 2 - Incluir o novo registro
    DMEmpresa.fdqryTB_EMPRESA.Insert;
    DMEmpresa.fdqryTB_EMP_CONF_NFE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger := ProximoID;
    // Informar se é empresa DEMO
    if (TGlobal.GetInstance.Demo) then
      DMEmpresa.fdqryTB_EMPRESAEMP_DEMO.AsString := 'S'
    else
      DMEmpresa.fdqryTB_EMPRESAEMP_DEMO.AsString := 'N';

    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

    DMEmpresa.fdqryTB_EMPRESAEMP_TIPO.AsString := 'M';
    DMEmpresa.fdqryTB_EMPRESAEMP_TIPO_EMPRESA.AsString := 'C';
    DMEmpresa.fdqryTB_EMPRESAEMP_CRT.AsInteger := 3;  //1 - SIMPLES NACIONAL
                                                      //2 - SIMPLES NACIONAL - EXCESSO DE SUBLIMITE DA RECEITA BRUTA
                                                      //3 - TRIBUTAÇÃO NORMAL
    DMEmpresa.fdqryTB_EMP_CONTADOR.Insert;
    DMEmpresa.fdqryTB_EMP_CONTADORECON_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

    DMEmpresa.fdqryTB_CONFIG_TABLET.Insert;
    DMEmpresa.fdqryTB_CONFIG_TABLETCTB_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

    DMEmpresa.fdqryTB_EMP_RESP_TECNICO.Insert;
    DMEmpresa.fdqryTB_EMP_RESP_TECNICOEMRT_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

    DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Insert;
    DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;
    DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA.AsString := 'N';

    DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Insert;
    DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTOEMSR_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

    DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Insert;
    DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;

    // teste
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    AbrirQueryConfNFe(pAbertura);
    AbrirQueryConfCadastros(pAbertura);
    AbrirQueryConfServidorRemoto(pAbertura);

    // 2 - Colocar o dataset em modo de edição
    DMEmpresa.fdqryTB_EMPRESA.Edit;
    DMEmpresa.fdqryTB_EMP_CONF_NFE.Edit;
    DMEmpresa.fdqryTB_EMP_CONTADOR.Edit;
    DMEmpresa.fdqryTB_EMP_RESP_TECNICO.Edit;
    DMEmpresa.fdqryTB_CONFIG_TABLET.Edit;
    DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Edit;
    DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Edit;

    if not(DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_EMPRESA.AsInteger > 0) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Insert;
      DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_EMPRESA.AsInteger := DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger;
    end
    else
      DMEmpresa.fdqryTB_EMP_CONF_IMENDES.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMEmpresa.fdtrnsEmpresa;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMEmpresa.fdqryTB_EMPRESA.SQL.Text;
    QryAnterior.ParamByName('emp_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMEmpresa.fdtrnsEmpresa;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMEmpresa.fdqryTB_EMP_CONF_NFE.SQL.Text;
    QryAnteriorConf.ParamByName('empn_empresa').AsInteger := pAbertura.pInteger01;
    QryAnteriorConf.Open;

    // Copiar Query para Auditar
    QryAnteriorCad := TFDQuery.Create(nil);
    QryAnteriorCad.Connection := DMBase.fdconBase;
    QryAnteriorCad.Transaction := DMEmpresa.fdtrnsEmpresa;
    QryAnteriorCad.Close;
    QryAnteriorCad.SQL.Clear;
    QryAnteriorCad.SQL.Text := DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.SQL.Text;
    QryAnteriorCad.ParamByName('empc_empresa').AsInteger := pAbertura.pInteger01;
    QryAnteriorCad.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    AbrirQueryConfNFe(pAbertura);
    AbrirQueryConfCadastros(pAbertura);
    AbrirQueryConfServidorRemoto(pAbertura);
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

// Configurações Cadastros
procedure AbrirQueryConfCadastros(pAbertura: TParametro);
begin
  DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Close;
  DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.ParamByName('empc_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_CONF_CADASTROS.Open;
end;

// Configuração Servidor Remoto
procedure AbrirQueryConfServidorRemoto(pAbertura: TParametro);
begin
  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Close;
  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.ParamByName('emsr_empresa').AsInteger := pAbertura.pInteger01;
  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Open;
end;

procedure FecharQueryConfServidorRemoto();
begin
  DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTO.Close;
end;


procedure AplicarCaixaPagamentos();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PAGAMENTO                          ');
    Query.SQL.Add(' set                                          ');
    Query.SQL.Add('     PAG_CAIXA = :PAG_CAIXA                   ');
    Query.SQL.Add(' where (PAG_EMPRESA = :PAG_EMPRESA) and       ');
    Query.SQL.Add('       (PAG_TIPO = ''DP'') and                  ');
    Query.SQL.Add('       (PAG_CAIXA is Null)                    ');
    Query.ParamByName('PAG_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PAG_CAIXA').AsInteger   := DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_CAIXA.AsInteger;
    Query.ExecSQL;
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AplicarCaixaRecebimentos();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEBIMENTO                          ');
    Query.SQL.Add(' set                                          ');
    Query.SQL.Add('     REC_CAIXA = :REC_CAIXA                   ');
    Query.SQL.Add(' where (REC_EMPRESA = :REC_EMPRESA) and       ');
    Query.SQL.Add('       (REC_TIPO = ''DP'') and                  ');
    Query.SQL.Add('       (REC_CAIXA is Null)                    ');
    Query.ParamByName('REC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('REC_CAIXA').AsInteger   := DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_CAIXA.AsInteger;
    Query.ExecSQL;
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AplicarPlanoPagamentos();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PAGAMENTO                       ');
    Query.SQL.Add(' set                                       ');
    Query.SQL.Add('     PAG_PLANO_CONTAS = :PAG_PLANO_CONTAS  ');
    Query.SQL.Add(' where (PAG_EMPRESA = :PAG_EMPRESA) and    ');
    Query.SQL.Add('       (PAG_TIPO = ''DP'') and             ');
    Query.SQL.Add('       (PAG_PLANO_CONTAS is Null)          ');
    Query.ParamByName('PAG_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PAG_PLANO_CONTAS').AsInteger   := DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger;
    Query.ExecSQL;
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AplicarPlanoRecebimentos();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEBIMENTO                     ');
    Query.SQL.Add(' set                                       ');
    Query.SQL.Add('     REC_PLANO_CONTAS = :REC_PLANO_CONTAS  ');
    Query.SQL.Add(' where (REC_EMPRESA = :REC_EMPRESA) and    ');
    Query.SQL.Add('       (REC_TIPO = ''DP'') and             ');
    Query.SQL.Add('       (REC_PLANO_CONTAS is Null)          ');
    Query.ParamByName('REC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('REC_PLANO_CONTAS').AsInteger   := DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger;
    Query.ExecSQL;
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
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
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_senha,                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao_mdfe,        ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont_mdfe,                ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta_mdfe,      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arq_resposta_mdfe,         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_modelo_mdfe,                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_serie_mdfe                       ');
    Query.SQL.Add('from tb_emp_conf_nfe                                      ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa)      ');
    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vEmpresaConfNFe.EmpnEmpresa                   :=   Query.FieldByName('empn_empresa').AsInteger;
      vEmpresaConfNFe.EmpnGeralFormaEmissao         :=   Query.FieldByName('empn_geral_forma_emissao').AsInteger;
      vEmpresaConfNFe.EmpnGeralLogo                 :=   Query.FieldByName('empn_geral_logo').AsString;
      vEmpresaConfNFe.EmpnGeralSalvarResposta       :=   Query.FieldByName('empn_geral_salvar_resposta').AsString;
      vEmpresaConfNFe.EmpnGeralArquivosResposta     :=   Query.FieldByName('empn_geral_arquivos_resposta').AsString;
      vEmpresaConfNFe.EmpnGeralArquivosSchema       :=   Query.FieldByName('empn_geral_arquivos_schema').AsString;
      vEmpresaConfNFe.EmpnCertificadoCaminho        :=   Query.FieldByName('empn_certificado_caminho').AsString;
      vEmpresaConfNFe.EmpnCertificadoSerial         :=   Query.FieldByName('empn_certificado_serial').AsString;
      vEmpresaConfNFe.EmpnCertificadoSenha          :=   Query.FieldByName('empn_certificado_senha').AsString;
      vEmpresaConfNFe.EmpnWsUf                      :=   Query.FieldByName('empn_ws_uf').AsString;
      vEmpresaConfNFe.EmpnWsAmbiente                :=   Query.FieldByName('empn_ws_ambiente').AsInteger;
      vEmpresaConfNFe.EmpnWsProxyHost               :=   Query.FieldByName('empn_ws_proxy_host').AsString;
      vEmpresaConfNFe.EmpnWsProxyPorta              :=   Query.FieldByName('empn_ws_proxy_porta').AsString;
      vEmpresaConfNFe.EmpnWsProxyUsuario            :=   Query.FieldByName('empn_ws_proxy_usuario').AsString;
      vEmpresaConfNFe.EmpnWsProxySenha              :=   Query.FieldByName('empn_ws_proxy_senha').AsString;
      vEmpresaConfNFe.EmpnGeralFormaEmissaoMDFe     :=   Query.FieldByName('empn_geral_forma_emissao_mdfe').AsInteger;
      vEmpresaConfNFe.EmpnGeralSalvarRespostaMDFe   :=   Query.FieldByName('empn_geral_salvar_resposta_mdfe').AsString;
      vEmpresaConfNFe.EmpnGeralArquivosRespostaMDFe :=   Query.FieldByName('empn_geral_arq_resposta_mdfe').AsString;
      vEmpresaConfNFe.EmpnModeloMDFe                :=   Query.FieldByName('empn_modelo_mdfe').AsInteger;
      vEmpresaConfNFe.EmpnSerieMDFe                 :=   Query.FieldByName('empn_serie_mdfe').AsInteger;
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
procedure AbrirQueryEmpresaHeranca(pEmpresa: integer; pEmpresaDestino: Integer = 0);
var
  SqlPadrao: String;
begin
  DMEmpresa.fdqryEMPRESAS_HERANCA.Close;
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Clear;
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('select                                                                   ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_empresa,                                  ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda,                                    ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_empresa_herda,                            ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda_cliente,                            ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda_produto,                            ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda_vendedor,                           ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda_transportador,                      ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda_fornecedor,                         ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda_tabela,                             ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('    tb_emp_conf_cadastros.empc_herda_forma_pagto                         ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add('from tb_emp_conf_cadastros                                               ');
  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add(' where (tb_emp_conf_cadastros.empc_empresa_herda = :empc_empresa_herda)  ');

  if (pEmpresaDestino > 0) then
  begin
    DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.Add(' and (tb_emp_conf_cadastros.empc_empresa = :empc_empresa) ');
    DMEmpresa.fdqryEMPRESAS_HERANCA.ParamByName('empc_empresa').AsInteger := pEmpresaDestino;
  end;

  DMEmpresa.fdqryEMPRESAS_HERANCA.ParamByName('empc_empresa_herda').AsInteger := pEmpresa;

//  DMEmpresa.fdqryEMPRESAS_HERANCA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMEmpresa.fdqryEMPRESAS_HERANCA.Open();
end;

procedure FecharQueryEmpresaHeranca();
begin
  DMEmpresa.fdqryEMPRESAS_HERANCA.Close;
end;

//Relatorios
procedure AbrirQueryRelEmpresa();
begin
  DMEmpresa.fdqryREL_EMPRESA.Close;
  DMEmpresa.fdqryREL_EMPRESA.Open;
end;

procedure FecharQueryRelEmpresa;
begin
  DMEmpresa.fdqryREL_EMPRESA.Close;
  if (DMEmpresa.fdtrnsEmpresa.Active) then
    DMEmpresa.fdtrnsEmpresa.Commit;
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
    vLicencaAtualizada.CliCRT           := DMEmpresa.fdqryTB_EMPRESAEMP_CRT.AsInteger;
    vLicencaAtualizada.CliTipo          := DMEmpresa.fdqryTB_EMPRESAEMP_TIPO_EMPRESA.AsString;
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

procedure InserirTabelaInsc_ST(pEstado: integer; pInscricao: string);
var
  vEstado: string;
  Query: TFDQuery;
begin
  case (pEstado) of
    0 : vEstado := 'AC';
    1 : vEstado := 'AL';
    2 : vEstado := 'AP';
    3 : vEstado := 'AM';
    4 : vEstado := 'BA';
    5 : vEstado := 'CE';
    6 : vEstado := 'DF';
    7 : vEstado := 'ES';
    8 : vEstado := 'GO';
    9 : vEstado := 'MA';
   10 : vEstado := 'MT';
   11 : vEstado := 'MS';
   12 : vEstado := 'MG';
   13 : vEstado := 'PA';
   14 : vEstado := 'PB';
   15 : vEstado := 'PR';
   16 : vEstado := 'PE';
   17 : vEstado := 'PI';
   18 : vEstado := 'RJ';
   19 : vEstado := 'RN';
   20 : vEstado := 'RS';
   21 : vEstado := 'RO';
   22 : vEstado := 'RR';
   23 : vEstado := 'SC';
   24 : vEstado := 'SP';
   25 : vEstado := 'SE';
   26 : vEstado := 'TO';
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_IE_SUBSTITUTO (IES_EMPRESA,     ');
    Query.SQL.Add('                               IES_ESTADO,      ');
    Query.SQL.Add('                               IES_IE_ST)       ');
    Query.SQL.Add('                       values (:IES_EMPRESA,    ');
    Query.SQL.Add('                               :IES_ESTADO,     ');
    Query.SQL.Add('                               :IES_IE_ST)      ');
    Query.ParamByName('IES_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('IES_ESTADO').AsString := vEstado;
    Query.ParamByName('IES_IE_ST').AsString := pInscricao;
    Query.ExecSQL();
    if (DMEmpresa.fdtrnsEmpresa.Active) then
      DMEmpresa.fdtrnsEmpresa.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExisteInsc_St(pEstado: Integer): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
  vEstado: string;
begin
  case (pEstado) of
    0 : vEstado := 'AC';
    1 : vEstado := 'AL';
    2 : vEstado := 'AP';
    3 : vEstado := 'AM';
    4 : vEstado := 'BA';
    5 : vEstado := 'CE';
    6 : vEstado := 'DF';
    7 : vEstado := 'ES';
    8 : vEstado := 'GO';
    9 : vEstado := 'MA';
   10 : vEstado := 'MT';
   11 : vEstado := 'MS';
   12 : vEstado := 'MG';
   13 : vEstado := 'PA';
   14 : vEstado := 'PB';
   15 : vEstado := 'PR';
   16 : vEstado := 'PE';
   17 : vEstado := 'PI';
   18 : vEstado := 'RJ';
   19 : vEstado := 'RN';
   20 : vEstado := 'RS';
   21 : vEstado := 'RO';
   22 : vEstado := 'RR';
   23 : vEstado := 'SC';
   24 : vEstado := 'SP';
   25 : vEstado := 'SE';
   26 : vEstado := 'TO';
  end;

  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_ie_substituto.ies_estado                 ');
    Query.SQL.Add(' from tb_ie_substituto                              ');
    Query.SQL.Add(' where                                              ');
    Query.SQL.Add('     (tb_ie_substituto.ies_empresa = :ies_empresa)  ');
    Query.SQL.Add('   and                                              ');
    Query.SQL.Add('     (tb_ie_substituto.ies_estado = :ies_estado)    ');
    Query.ParamByName('ies_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ies_estado').AsString := vEstado;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

procedure AbrirQueryEmpresaRelatorio(pStatus: string = '');
begin
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
  DMEmpresa.fdqryLISTA_EMPRESA.Open();
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := False;

  if (pStatus = 'A') then
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := '(emp_status <> ''I'')'
  else
  if (pStatus = 'I') then
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := '(emp_status = ''I'')'
  else
    DMEmpresa.fdqryLISTA_EMPRESA.Filter := '(emp_status <> '''')';

  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := True;
end;

function RetornarDadosEmpresa(pEmpresa: Integer): TEmpresa;
var
  Query: TFDQuery;
  vEmpresa: TEmpresa;
begin
  vEmpresa := TEmpresa.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                          ');
    Query.SQL.Add('    tb_empresa.emp_id,                                                          ');
    Query.SQL.Add('    tb_empresa.EMP_FANTASIA,                                                    ');
    Query.SQL.Add('    tb_empresa.EMP_RAZAO_SOCIAL,                                                ');
    Query.SQL.Add('    tb_empresa.EMP_CRT,                                                         ');
    Query.SQL.Add('    tb_empresa.EMP_CNPJ,                                                        ');
    Query.SQL.Add('    nf.empn_email_host,                                                         ');
    Query.SQL.Add('    nf.empn_email_porta,                                                        ');
    Query.SQL.Add('    nf.empn_email_usuario,                                                      ');
    Query.SQL.Add('    nf.empn_email_senha,                                                        ');
    Query.SQL.Add('    nf.empn_email_assunto,                                                      ');
    Query.SQL.Add('    nf.empn_email_ssl,                                                          ');
    Query.SQL.Add('    nf.empn_email_tsl,                                                          ');
    Query.SQL.Add('    nf.empn_email_confirma,                                                     ');
    Query.SQL.Add('    nf.empn_email_thread,                                                       ');
    Query.SQL.Add('    nf.empn_email_replay,                                                       ');
    Query.SQL.Add('    nf.empn_email_replay_nome                                                   ');
    Query.SQL.Add('from tb_empresa                                                                 ');
    Query.SQL.Add(' inner join tb_emp_conf_nfe nf on nf.empn_empresa = tb_empresa.emp_id           ');
    Query.SQL.Add(' inner join tb_emp_conf_cadastros nfc on nfc.empc_empresa = tb_empresa.emp_id   ');
    Query.SQL.Add('where                                                                           ');
    Query.SQL.Add('   (                                                                            ');
    Query.SQL.Add('      (tb_empresa.emp_id = :emp_id)                                             ');
    Query.SQL.Add('   )                                                                            ');

    Query.ParamByName('emp_id').AsInteger := pEmpresa;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vEmpresa.EmpId                :=   Query.FieldByName('emp_id').AsInteger;
      vEmpresa.EmpFantasia          :=   Trim(Query.FieldByName('EMP_FANTASIA').AsString);
      vEmpresa.EmpRazaoSocial       :=   Trim(Query.FieldByName('EMP_RAZAO_SOCIAL').AsString);
      vEmpresa.EmpCRT               :=   Query.FieldByName('EMP_CRT').AsInteger;
      if (vEmpresa.EmpCrt = 1) or (vEmpresa.EmpCrt = 4) then
         vEmpresa.EmpCrtSN         := 1
      else
         vEmpresa.EmpCrtSN         := 0;

      vEmpresa.EmpCPFCNPJ           :=   Trim(Query.FieldByName('EMP_CNPJ').AsString);

      vEmpresa.EmpnEmailHost        :=   Trim(Query.FieldByName('empn_email_host').AsString);
      vEmpresa.EmpnEmailPorta       :=   Trim(Query.FieldByName('empn_email_porta').AsString);
      vEmpresa.EmpnEmailUsuario     :=   Trim(Query.FieldByName('empn_email_usuario').AsString);
      vEmpresa.EmpnEmailSenha       :=   Trim(Query.FieldByName('empn_email_senha').AsString);
      vEmpresa.EmpnEmailAssunto     :=   Trim(Query.FieldByName('empn_email_assunto').AsString);
      vEmpresa.EmpnEmailSsl         :=   Trim(Query.FieldByName('empn_email_ssl').AsString);
      vEmpresa.EmpnEmailTsl         :=   Trim(Query.FieldByName('empn_email_tsl').AsString);
      vEmpresa.EmpnEmailConfirma    :=   Trim(Query.FieldByName('empn_email_confirma').AsString);
      vEmpresa.EmpnEmailThread      :=   Trim(Query.FieldByName('empn_email_thread').AsString);
      vEmpresa.EmpnEmailReplay      :=   Trim(Query.FieldByName('empn_email_replay').AsString);
      vEmpresa.EmpnEmailReplayNome  :=   Trim(Query.FieldByName('empn_email_replay_nome').AsString);

      case vEmpresa.EmpCRT of
        1 : vEmpresa.EmpnDescricaoRegime := '1 - SIMPLES NACIONAL';
        2 : vEmpresa.EmpnDescricaoRegime := '2 - SIMPLES NACIONAL - EXCESSO DE SUBLIMITE DA RECEITA BRUTA';
        3 : vEmpresa.EmpnDescricaoRegime := '3 - TRIBUTAÇÃO NORMAL';
        4 : vEmpresa.EmpnDescricaoRegime := '4 - MICRO EMPRESARIO INDIVIDUAL';
      end;
    end
    else
      vEmpresa.EmpId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEmpresa;
end;

procedure CarregarProvedorNFSe();
var
  ok: Boolean;
  PathMensal: string;
  vCodMun: integer;
  vCidade: TCidade;
begin
  try
    DMEmpresa.ACBrNFSeX.LerCidades;
    with DMEmpresa.ACBrNFSeX.Configuracoes do
    begin
      with Certificados do
      begin
        // Repassa Dados para componente AcBrNFe
        ArquivoPFX  := DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_CAMINHO.Asstring;
        NumeroSerie := DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SERIAL.AsString;
        Senha       := DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SENHA.AsString;
        VerificarValidade := True;
      end;

      DMEmpresa.ACBrNFSeX.SSL.DescarregarCertificado;


     // A propriedade CodigoMunicipio tem que ser a ultima a receber o seu valor
      // Pois ela se utiliza das demais configurações
      with DMEmpresa.ACBrNFSeX.Configuracoes.Geral do
      begin
        vCidade := UClassCidade.RetornarDadosCidade(DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.Asinteger);
        try
          vCodMun := StrToIntDef(vCidade.CidCodMunicipio, 0);
          CodigoMunicipio := vCodMun;
        finally
          FreeAndNil(vCidade);
        end;
      end;
    end;

  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

// Configurações NFSe
procedure AlterarUltimoNumeroNFSe(pSerie: string; pEmpresa, pNumero, pAmbiente: Integer);
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    Query.Close;

    // Atualizar TB_NOTA_FISCAL_NUMERO
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into tb_nota_servico_num (nsn_empresa,         ');
    Query.SQL.Add('                                    nsn_serie,           ');
    Query.SQL.Add('                                    nsn_numero,          ');
    Query.SQL.Add('                                    nsn_ambiente)        ');
    Query.SQL.Add('                            values (:nsn_empresa,        ');
    Query.SQL.Add('                                    :nsn_serie,          ');
    Query.SQL.Add('                                    :nsn_numero,         ');
    Query.SQL.Add('                                    :nsn_ambiente)       ');
    Query.SQL.Add(' matching(nsn_empresa, nsn_serie, nsn_ambiente)       ');


    Query.ParamByName('nsn_empresa').AsInteger  := pEmpresa;
    Query.ParamByName('nsn_serie').AsString    := pSerie;
    Query.ParamByName('nsn_numero').AsInteger   := pNumero;
    Query.ParamByName('nsn_ambiente').AsInteger := pAmbiente;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

end.

