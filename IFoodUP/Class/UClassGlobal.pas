unit UClassGlobal;

interface
uses db, Messages, SysUtils, FireDAC.Comp.Client, ACBrValidador, ActnMan, ActnList, Vcl.Controls, System.Types, Vcl.Forms, Math,
    REST.Response.Adapter, System.JSON,
    IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdSMTP, IdMessage, IdIPWatch, FireDAC.FMXUI.Wait,
    IdExplicitTLSClientServerBase, System.Classes, IdAttachmentFile, windows,
    FireDAC.Phys, FireDAC.Comp.UI, FireDAC.Phys.FB,
    FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, IdICMPClient,
    FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.VCLUI.Wait, Dialogs, Printers, WinSpool, StrUtils, IniFiles,
    TLHelp32, PsAPI, Vcl.Imaging.jpeg, Vcl.Grids, ComObj, System.Variants, shellapi;

type
  TParametro = record
    pInteger01: Integer;
    pInteger02: Integer;
    pInteger03: Integer;
    pInteger04: Integer;
    pInteger05: Integer;
    pInteger06: Integer;
    pInteger07: Integer;
    pInteger08: Integer;
    pInteger09: Integer;
    pString01: string;
    pString02: string;
    pString03: string;
    pString04: string;
    pString05: string;
    pString06: string;
    pString07: string;
    pString08: string;
    pString09: string;
    pString10: string;
    pAction:  string;
    pData01: TDate;
    pData02: TDate;
    pData03: TDate;
    pData04: TDate;
    pData05: TDate;
    pCurrency01: Currency;
    pCurrency02: Currency;
    pCurrency03: Currency;
    pCurrency04: Currency;
    pCurrency05: Currency;
    pTransacao: TFDTransaction;
  end;

  TPermissao = record
    pNomeAcao: string;
    pCaptionAcao: string;
    pIncluir: string;
    pExcluir: string;
    pAlterar: string;
    pCancelar: string;
    pFiltrar:  string;
    pOpcoes: string;
  end;

  TValorMoeda = record
    EspMoeda : Integer;
    EspValor : Currency;
  End;

  TGlobal = Class
  Protected
    FUsuId                     : Integer;
    FUsuVendedor               : Integer;
    FUsuNome                   : string;
    FUsuLogin                  : string;
    FUsuSenha                  : string;
    FUsuAuditor                : string;
    FUsuSistema                : string;
    FUsuAdministrador          : string;
    FUsuPdvSalvarVenda         : string;
    FUsuPdvFinalizarVenda      : string;
    FUsuJuntarPedidos          : string;
    FUsuTipoDescMax            : string;
    FUsuDescMax                : currency;
    FEmpId                     : Integer;
    FEmpTipoEmpresa            : string;
    FEmpRazao_social           : string;
    FEmpFantasia               : string;
    FEmpCnpj                   : string;
    FEmpCrt                    : Integer;
    FEmpInscMunicipal          : string;
    FEmpIe                     : string;
    FEmpEndereco               : string;
    FEmpComplemento            : string;
    FEmpNumero                 : string;
    FEmpBairro                 : string;
    FEmpCidade                 : integer;
    FEmpCep                    : string;
    FEmpTelefone               : string;
    FEmpFax                    : string;
    FEmpCelular                : string;
    FEmpEmail                  : string;
    FEmpContato                : string;
    FEmpDt_instituicao         : TDate;
    FEmpObservacao             : string;
    FEmpCaminhoDocFiscais      : string;
    FEmpSerial                 : string;
    FEmpRNTRC                  : string;
    FEmpCIOT                   : string;
    FEmpLogo                   : TStream;
    FCidNome                   : string;
    FCidCodigoMunicipio        : string;
    FEstSigla                  : string;
    FEmpnGeralFormaEmissao     : integer;
    FEmpnDtHrUltimaVerificacao : TDateTime;
    FEmpnDtHrCont              : TDateTime;
    FEmpnMotivoCont            : string;
    FEmpnGeralLogo             : string;
    FEmpnGeralExpandirLogo     : string;
    FEmpnGeralSalvarResposta   : string;
    FEmpnGeralArquivosResposta : string;
    FEmpnGeralArquivoReport    : string;
    FEmpnGeralArquivosSchema   : string;
    FEmpnCertificadoCaminho    : string;
    FEmpnCertificadoSerial     : string;
    FEmpnCertificadoSenha      : string;

    FEmpnCertificadoSSLLib     : Integer;
    FEmpnCertificadoCryptLib   : Integer;
    FEmpnCertificadoHTTPLib    : Integer;
    FEmpnCertificadoXMLSignLib : Integer;

    FEmpnWsUf                  : string;
    FEmpnWsSSLType             : Integer;
    FEmpnWsAmbiente            : integer;
    FEmpnWsIntervalo           : integer;
    FEmpnWsTimeOut             : integer;
    FEmpnWsTentativas          : integer;
    FEmpnWsAguardarCons        : integer;
    FEmpnWsAjustarAguardar     : string;
    FEmpnWsProxyHost           : string;
    FEmpnWsProxyPorta          : string;
    FEmpnWsProxyUsuario        : string;
    FEmpnWsProxySenha          : string;

    FEmpnEmailHost             : string;
    FEmpnEmailPorta            : string;
    FEmpnEmailUsuario          : string;
    FEmpnEmailSenha            : string;
    FEmpnEmailAssunto          : string;
    FEmpnEmailSSL              : string;
    FEmpnEmailTSL              : string;
    FEmpnEmailConfirma         : string;
    FEmpnEmailThread           : string;

    FUsuarioParmasoft          : Boolean;
    FStatusLicenca             : string;
    FValidadeLicenca           : TDate;
    FRevenda                   : Integer;

    FEmpnCaminhoLOG            : string;
    FEmpnCaminhoNFe            : string;
    FEmpnCaminhoCanc           : string;
    FEmpnCaminhoInu            : string;
    FEmpnCaminhoDPEC           : string;
    FEmpnCaminhoCCE            : string;
    FEmpnCaminhoPDF            : string;
    FEmpnCaminhoMDE            : string;
    FEmpnCaminhoEVENTO         : string;
    FEmpnCaminhoXMLRecebido    : string;
    FEmpnTelaSelecionarXML     : string;

    FEmpcAumentoTablet          : Currency;
    FEmpcEstoqueLoja            : String;
    FEmpcEstoqueDeposito        : String;
    FEmpcValidarDadosFiscais    : String;
    FEmpcPisCstSai              : String;
    FEmpcPisAliqSai             : Currency;
    FEmpcPisCstEnt              : String;
    FEmpcPisAliqEnt             : Currency;
    FEmpcCofinsCstSai           : String;
    FEmpcCofinsAliqSai          : Currency;
    FEmpcCofinsCstEnt           : String;
    FEmpcCofinsAliqEnt          : Currency;
    FEmpcIpiCst                 : String;
    FEmpcIpiAliq                : Currency;
    FEmpcIpiCstEnt                 : String;
    FEmpcIpiAliqEnt                : Currency;

    FEmpcValidarGrupoTrib       : String;
    FEmpcValidarPlanoContas     : String;
    FEmpcRecTipoJuros           : String;
    FEmpcRecTipoMulta           : String;
    FEmpcRecJuros               : Currency;
    FEmpcRecMulta               : Currency;

    FEmpcWhatsUpIp             : string;
    FEmpcWhatsUpPorta          : string;

    FEmpnPreviewNfe        : string;
    FEmpnDialogNfe         : string;
    FEmpnNrViasNfe         : Integer;
    FEmpnPreviewNfce       : string;
    FEmpnDialogNfce        : string;
    FEmpnNrViasNfce        : Integer;
    FEmpnNrViasOffNfce     : Integer;
    FEmpnPreviewCte        : string;
    FEmpnDialogCte         : string;
    FEmpnNrViasCte         : Integer;
    FEmpnPreviewMdfe       : string;
    FEmpnDialogMdfe        : string;
    FEmpnNrViasMdfe        : Integer;

    FEmpnGeralFormaEmissaoMDFe     : Integer;
    FEmpnGeralSalvarRespostaMDFe   : string;
    FEmpnGeralArquivosRespostaMDFe : string;
    FEmpnGeralArquivoReportMDFe    : string;
    FEmpnGeralArqSchemaMDFe        : string;
    FEmpnModeloMDFe                : Integer;
    FEmpnSerieMDFe                 : Integer;
    FEmpnTipoEmitenteMDFe          : Integer;
    FEmpnModalidadeMDFe            : Integer;
    FEmpnFinalidadeMDFe            : Integer;
    FEmpnCaminhoLOGMDFe            : string;
    FEmpnCaminhoMDFe               : string;
    FEmpnCaminhoCancMDFe           : string;
    FEmpnCaminhoMDEMDFe            : string;
    FEmpnCaminhoEVENTOMDFe         : string;
    FEmpnCaminhoPDFMDFe            : string;
    FEmpnCaminhoENCMDFe            : string;

    FEmpnGeralFormaEmissaoCTe     : Integer;
    FEmpnGeralSalvarRespostaCTe   : string;
    FEmpnGeralArquivosRespostaCTe : string;
    FEmpnGeralArquivoReportCTe    : string;
    FEmpnGeralArquivoSchemaCTe    : string;
    FEmpnModeloCTe                : Integer;
    FEmpnSerieCTe                 : Integer;
    FEmpnTipoEmitenteCTe          : Integer;
    FEmpnModalidadeCTe            : Integer;
    FEmpnFinalidadeCTe            : Integer;
    FEmpnCaminhoLOGCTe            : string;
    FEmpnCaminhoCTe               : string;
    FEmpnCaminhoInuCTe               : string;
    FEmpnCaminhoCancCTe           : string;
    FEmpnCaminhoEVENTOCTe         : string;
    FEmpnCaminhoPDFCTe            : string;

    FEmpnVersaoNFCe               : string;
    FEmpnVersaoQRCode             : string;
    FEmpnFormaEmissaoNFCe         : Integer;
    FEmpnMotivoContNFCe           : string;
    FEmpnSalvarRespostaNFCe       : string;
    FEmpnArqRespostaNFCe          : string;
    FEmpnArqSchemaNFCe            : string;
    FEmpnArqReportNFCe            : string;
    FEmpnIdCSC                    : string;
    FEmpnCsc                      : string;
    FEmpnExpandirLogoNFCe         : string;
    FEmpnFormaImpressao           : string;

    FEmpnCaminhoLOGNFCe            : string;
    FEmpnCaminhoNFCe               : string;
    FEmpnCaminhoCancNFCe           : string;
    FEmpnCaminhoInuNFCe            : string;
    FEmpnCaminhoDPECNFCe           : string;
    FEmpnCaminhoCCENFCe            : string;
    FEmpnCaminhoEVENTONFCe         : string;
    FEmpnCaminhoPDFNFCe            : string;

    FEmpnVersaoNFe            : string;
    FEmpnVersaoCTe            : string;
    FEmpnVersaoMDFe           : string;

    FEmpnAlertarNotasPendentes : string;
    FEmpnTransmitirNFCeOffline : string;
    FEmpnCamposFatObrig        : string;
    FEmpnGrupoCartaoObrig      : string;
    FEmpnTransmissaoAssincrona : string;
    FEmpnGerarTagRepasseICMS  : string;
    FEmpnPermitirNfceContribuinte : string;
    FEmpnCancelarNota          : string;

    FEmpnICMSPartilhaUfDest        : Currency;

    FEmpnNrViasNfse          : integer;
    FEmpnDialogNfse          : string;
    FEmpnPreviewNfse         : string;
    FEmpnWsFraseNfse         : string;
    FEmpnWsSenhaNfse         : string;
    FEmpnWsUsuarioNfse       : string;
    FEmpnPrefeituraLogo      : string;
    FEmpnPrefeituraNfse      : string;
    FEmpnArqIniNfse          : string;
    FEmpnArqReportFfse       : string;
    FEmpnArqSchemaNfse       : string;
    FEmpnSalvarRespostaNfse  : string;
    FEmpnArquivoRespostaNfse : string;

    FEmpnCaminhoLOGNFSe      : string;
    FEmpnCaminhoPDFNFSe      : string;

    FEmpnResolverNaotransmitidas : string;
    FEmpnResolverMotivoInut      : string;
    FEmpnResolverMotivoCanc      : string;
    FEmpnResolverInutDias        : Integer;
    FEmpnResolverInutilizar      : string;
    FEmpnResolverRetransmitir    : string;
    FEmpnResolverAttStatus       : string;
    FEmpnResolverNfceOffline     : string;


    FUsulID                     : integer; // Variavel que recebe ID do Login do usuário - importante para finalizar login
    FEmpVersaoIBPT              : string;  // Variavel que recebe a versão do IBPT

    FEmpcMarkupMin              : Currency;
    FEmpcMarkupMax              : Currency;
    FEmpVlrSalarioMinimo        : Currency;

    FEmrtIdCSRT : Integer;
    FEmrtCSRT   : String;
    FEmrtCNPJ   : String;
    FEmrtNome   : String;
    FEmrtEmail   : String;
    FEmrtTelefone  : String;
    FTipoEstacao                : string;

    FOSGarantiaVencida: Boolean;

  Published
    property UsuId             : Integer read FUsuId            write FUsuId            ;
    property UsuVendedor       : Integer read FUsuVendedor            write FUsuVendedor            ;
    property UsuNome           : string read FUsuNome           write FUsuNome          ;
    property UsuLogin          : string read FUsuLogin          write FUsuLogin         ;
    property UsuSenha          : string read FUsuSenha          write FUsuSenha         ;
    property UsuAuditor        : string read FUsuAuditor        write FUsuAuditor       ;
    property UsuSistema        : string read FUsuSistema        write FUsuSistema       ;
    property UsuAdministrador  : string read FUsuAdministrador  write FUsuAdministrador ;
    property UsuPdvSalvarVenda : string read FUsuPdvSalvarVenda write FUsuPdvSalvarVenda ;
    property UsuPdvFinalizarVenda   : string read FUsuPdvFinalizarVenda  write FUsuPdvFinalizarVenda;
    property UsuJuntarPedidos  : string read FUsuJuntarPedidos  write FUsuJuntarPedidos;
    property UsuTipoDescMax    : string read FUsuTipoDescMax    write FUsuTipoDescMax;
    property UsuDescMax        : currency read FUsuDescMax  write FUsuDescMax;
    property EmpId             : Integer read FEmpId            write FEmpId            ;
    property EmpTipoEmpresa    : string read FEmpTipoEmpresa    write FEmpTipoEmpresa   ;
    property EmpRazao_social   : string read FEmpRazao_social   write FEmpRazao_social  ;
    property EmpFantasia       : string read FEmpFantasia       write FEmpFantasia      ;
    property EmpCnpj           : string read FEmpCnpj           write FEmpCnpj          ;
    property EmpCrt            : integer read FEmpCrt           write FEmpCrt           ;
    property EmpIe             : string read FEmpIe             write FEmpIe            ;
    property EmpInscMunicipal  : string read FEmpInscMunicipal  write FEmpInscMunicipal            ;
    property EmpEndereco       : string read FEmpEndereco       write FEmpEndereco      ;
    property EmpComplemento    : string read FEmpComplemento    write FEmpComplemento   ;
    property EmpNumero         : string read FEmpNumero         write FEmpNumero        ;
    property EmpBairro         : string read FEmpBairro         write FEmpBairro        ;
    property EmpCidade         : Integer read FEmpCidade        write FEmpCidade        ;
    property EmpCep            : string read FEmpCep            write FEmpCep           ;
    property EmpTelefone       : string read FEmpTelefone       write FEmpTelefone      ;
    property EmpFax            : string read FEmpFax            write FEmpFax           ;
    property EmpCelular        : string read FEmpCelular        write FEmpCelular       ;
    property EmpEmail          : string read FEmpEmail          write FEmpEmail         ;
    property EmpContato        : string read FEmpContato        write FEmpContato       ;
    property EmpDt_instituicao : TDate read FEmpDt_instituicao  write FEmpDt_instituicao;
    property EmpObservacao     : string read FEmpObservacao     write FEmpObservacao    ;
    property EmpSerial         : string read FEmpSerial         write FEmpSerial    ;
    property EmpRNTRC          : string read FEmpRNTRC          write FEmpRNTRC    ;
    property EmpCIOT           : string read FEmpCIOT           write FEmpCIOT    ;
    property EmpLogo           : TStream read FEmpLogo           write FEmpLogo    ;

    property EmpCaminhoDocFiscais : string read FEmpCaminhoDocFiscais     write FEmpCaminhoDocFiscais    ;
    property CidNome              : string read FCidNome                  write FCidNome   ;
    property CidCodigoMunicipio   : string read FCidCodigoMunicipio       write FCidCodigoMunicipio ;
    property EstSigla             : string read FEstSigla                 write FEstSigla        ;
    property UsuarioConfig     : Boolean read FUsuarioParmasoft        write FUsuarioParmasoft ;
    property StatusLicenca     : string read FStatusLicenca        write FStatusLicenca ;
    property ValidadeLicenca     : TDate read FValidadeLicenca        write FValidadeLicenca ;
    property Revenda           : Integer read FRevenda        write FRevenda;

    property EmpnGeralFormaEmissao     : integer read FEmpnGeralFormaEmissao     write FEmpnGeralFormaEmissao     ;
    property EmpnDtHrUltimaVerificacao : TDateTime read FEmpnDtHrUltimaVerificacao  write FEmpnDtHrUltimaVerificacao  ;
    property EmpnDtHrCont              : TDateTime read FEmpnDtHrCont            write FEmpnDtHrCont              ;
    property EmpnMotivoCont            : String read FEmpnMotivoCont             write FEmpnMotivoCont            ;
    property EmpnGeralLogo             : string read FEmpnGeralLogo              write FEmpnGeralLogo             ;
    property EmpnGeralExpandirLogo     : string read FEmpnGeralExpandirLogo      write FEmpnGeralExpandirLogo     ;
    property EmpnGeralSalvarResposta   : string read FEmpnGeralSalvarResposta    write FEmpnGeralSalvarResposta   ;
    property EmpnGeralArquivosResposta : string read FEmpnGeralArquivosResposta  write FEmpnGeralArquivosResposta ;
    property EmpnGeralArquivoReport    : string read FEmpnGeralArquivoReport     write FEmpnGeralArquivoReport    ;
    property EmpnGeralArquivosSchema   : string read FEmpnGeralArquivosSchema    write FEmpnGeralArquivosSchema   ;
    property EmpnCertificadoCaminho    : string read FEmpnCertificadoCaminho     write FEmpnCertificadoCaminho    ;
    property EmpnCertificadoSerial     : string read FEmpnCertificadoSerial      write FEmpnCertificadoSerial     ;
    property EmpnCertificadoSenha      : string read FEmpnCertificadoSenha       write FEmpnCertificadoSenha      ;

    property EmpnCertificadoSSLLib     : Integer read FEmpnCertificadoSSLLib      write FEmpnCertificadoSSLLib     ;
    property EmpnCertificadoCryptLib   : Integer read FEmpnCertificadoCryptLib    write FEmpnCertificadoCryptLib   ;
    property EmpnCertificadoHTTPLib    : Integer read FEmpnCertificadoHTTPLib     write FEmpnCertificadoHTTPLib    ;
    property EmpnCertificadoXMLSignLib : Integer read FEmpnCertificadoXMLSignLib  write FEmpnCertificadoXMLSignLib ;

    property EmpnWsUf                  : string read FEmpnWsUf                   write FEmpnWsUf                  ;
    property EmpnWsSSLType             : Integer read FEmpnWsSSLType              write FEmpnWsSSLType             ;
    property EmpnWsAmbiente            : Integer read FEmpnWsAmbiente            write FEmpnWsAmbiente            ;
    property EmpnWsProxyHost           : string read FEmpnWsProxyHost            write FEmpnWsProxyHost           ;
    property EmpnWsProxyPorta          : string read FEmpnWsProxyPorta           write FEmpnWsProxyPorta          ;
    property EmpnWsProxyUsuario        : string read FEmpnWsProxyUsuario         write FEmpnWsProxyUsuario        ;
    property EmpnWsProxySenha          : string read FEmpnWsProxySenha           write FEmpnWsProxySenha          ;
    property EmpnWsIntervalo           : Integer read FEmpnWsIntervalo           write FEmpnWsIntervalo           ;
    property EmpnWsTentativas          : Integer read FEmpnWsTentativas          write FEmpnWsTentativas          ;
    property EmpnWsAguardarCons        : Integer read FEmpnWsAguardarCons        write FEmpnWsAguardarCons        ;
    property EmpnWsAjustarAguardar     : string  read FEmpnWsAjustarAguardar     write FEmpnWsAjustarAguardar     ;
    property EmpnWsTimeOut             : Integer read FEmpnWsTimeOut             write FEmpnWsTimeOut           ;

    property EmpnEmailHost            : string read FEmpnEmailHost             write FEmpnEmailHost      ;
    property EmpnEmailPorta           : string read FEmpnEmailPorta            write FEmpnEmailPorta     ;
    property EmpnEmailUsuario         : string read FEmpnEmailUsuario          write FEmpnEmailUsuario   ;
    property EmpnEmailSenha           : string read FEmpnEmailSenha            write FEmpnEmailSenha     ;
    property EmpnEmailAssunto         : string read FEmpnEmailAssunto          write FEmpnEmailAssunto   ;
    property EmpnEmailSSL             : string read FEmpnEmailSSL              write FEmpnEmailSSL       ;
    property EmpnEmailTSL             : string read FEmpnEmailTSL              write FEmpnEmailTSL       ;
    property EmpnEmailConfirma        : string read FEmpnEmailConfirma         write FEmpnEmailConfirma  ;
    property EmpnEmailThread          : string read FEmpnEmailThread           write FEmpnEmailThread    ;

    property EmpnCaminhoLOG  : string read FEmpnCaminhoLOG   write FEmpnCaminhoLOG   ;
    property EmpnCaminhoNFe  : string read FEmpnCaminhoNFe   write FEmpnCaminhoNFe   ;
    property EmpnCaminhoCanc : string read FEmpnCaminhoCanc  write FEmpnCaminhoCanc  ;
    property EmpnCaminhoInu  : string read FEmpnCaminhoInu   write FEmpnCaminhoInu   ;
    property EmpnCaminhoDPEC : string read FEmpnCaminhoDPEC  write FEmpnCaminhoDPEC  ;
    property EmpnCaminhoCCE  : string read FEmpnCaminhoCCE   write FEmpnCaminhoCCE   ;
    property EmpnCaminhoPDF  : string read FEmpnCaminhoPDF   write FEmpnCaminhoPDF   ;
    property EmpnCaminhoMDE  : string read FEmpnCaminhoMDE   write FEmpnCaminhoMDE   ;
    property EmpnCaminhoEVENTO  : string read FEmpnCaminhoEVENTO   write FEmpnCaminhoEVENTO   ;
    property EmpnCaminhoXMLRecebido  : string read FEmpnCaminhoXMLRecebido   write FEmpnCaminhoXMLRecebido   ;
    property EmpnTelaSelecionarXML  : string read FEmpnTelaSelecionarXML   write FEmpnTelaSelecionarXML   ;
    property EmpnICMSPartilhaUfDest        : Currency read FEmpnICMSPartilhaUfDest        write FEmpnICMSPartilhaUfDest    ;

    property  EmpcAumentoTablet          : Currency read FEmpcAumentoTablet     write FEmpcAumentoTablet      ;
    property  EmpcEstoqueLoja            : string read FEmpcEstoqueLoja     write FEmpcEstoqueLoja ;
    property  EmpcEstoqueDeposito        : string read FEmpcEstoqueDeposito     write FEmpcEstoqueDeposito ;
    property  EmpcValidarDadosFiscais    : string read FEmpcValidarDadosFiscais write FEmpcValidarDadosFiscais ;
    property  EmpcPisCstSai              : String   read FEmpcPisCstSai      write FEmpcPisCstSai     ;
    property  EmpcPisAliqSai             : Currency read FEmpcPisAliqSai     write FEmpcPisAliqSai    ;
    property  EmpcPisCstEnt              : String   read FEmpcPisCstEnt      write FEmpcPisCstEnt     ;
    property  EmpcPisAliqEnt             : Currency read FEmpcPisAliqEnt     write FEmpcPisAliqEnt    ;
    property  EmpcCofinsCstSai           : String   read FEmpcCofinsCstSai   write FEmpcCofinsCstSai  ;
    property  EmpcCofinsAliqSai          : Currency read FEmpcCofinsAliqSai  write FEmpcCofinsAliqSai ;
    property  EmpcCofinsCstEnt           : String   read FEmpcCofinsCstEnt   write FEmpcCofinsCstEnt  ;
    property  EmpcCofinsAliqEnt          : Currency read FEmpcCofinsAliqEnt  write FEmpcCofinsAliqEnt ;
    property  EmpcIpiCst                 : String   read FEmpcIpiCst         write FEmpcIpiCst        ;
    property  EmpcIpiAliq                : Currency read FEmpcIpiAliq        write FEmpcIpiAliq       ;
    property  EmpcIpiCstEnt                 : String   read FEmpcIpiCstEnt         write FEmpcIpiCstEnt        ;
    property  EmpcIpiAliqEnt                : Currency read FEmpcIpiAliqEnt        write FEmpcIpiAliqEnt       ;

    property  EmpcValidarGrupoTrib       : String read FEmpcValidarGrupoTrib   write FEmpcValidarGrupoTrib ;
    property  EmpcValidarPlanoContas     : String read FEmpcValidarPlanoContas write FEmpcValidarPlanoContas  ;
    property  EmpcRecTipoJuros           : String read FEmpcRecTipoJuros     write FEmpcRecTipoJuros  ;
    property  EmpcRecTipoMulta           : String read FEmpcRecTipoMulta     write FEmpcRecTipoMulta  ;
    property  EmpcRecJuros               : Currency read FEmpcRecJuros       write FEmpcRecJuros      ;
    property  EmpcRecMulta               : Currency read FEmpcRecMulta       write FEmpcRecMulta      ;

    property EmpcWhatsUpIp     : string  read FEmpcWhatsUpIp     write FEmpcWhatsUpIp;
    property EmpcWhatsUpPorta   : string  read FEmpcWhatsUpPorta     write FEmpcWhatsUpPorta;

    property EmpnGeralFormaEmissaoMDFe     : Integer  read FEmpnGeralFormaEmissaoMDFe     write FEmpnGeralFormaEmissaoMDFe ;
    property EmpnGeralSalvarRespostaMDFe   : string   read FEmpnGeralSalvarRespostaMDFe   write FEmpnGeralSalvarRespostaMDFe;
    property EmpnGeralArquivosRespostaMDFe : string   read FEmpnGeralArquivosRespostaMDFe write FEmpnGeralArquivosRespostaMDFe;
    property EmpnGeralArquivoReportMDFe    : string   read FEmpnGeralArquivoReportMDFe    write FEmpnGeralArquivoReportMDFe;
    property EmpnGeralArqSchemaMDFe        : string   read FEmpnGeralArqSchemaMDFe        write FEmpnGeralArqSchemaMDFe;
    property EmpnModeloMDFe                : Integer  read FEmpnModeloMDFe                write FEmpnModeloMDFe            ;
    property EmpnSerieMDFe                 : Integer  read FEmpnSerieMDFe                 write FEmpnSerieMDFe             ;
    property EmpnTipoEmitenteMDFe          : Integer  read FEmpnTipoEmitenteMDFe          write FEmpnTipoEmitenteMDFe      ;
    property EmpnFinalidadeMDFe            : Integer  read FEmpnFinalidadeMDFe            write FEmpnFinalidadeMDFe             ;
    property EmpnModalidadeMDFe            : Integer  read FEmpnModalidadeMDFe            write FEmpnModalidadeMDFe             ;

    property EmpnCaminhoLOGMDFe         : string read FEmpnCaminhoLOGMDFe       write FEmpnCaminhoLOGMDFe   ;
    property EmpnCaminhoMDFe            : string read FEmpnCaminhoMDFe          write FEmpnCaminhoMDFe   ;
    property EmpnCaminhoCancMDFe        : string read FEmpnCaminhoCancMDFe      write FEmpnCaminhoCancMDFe   ;
    property EmpnCaminhoMDEMDFe         : string read FEmpnCaminhoMDEMDFe       write FEmpnCaminhoMDEMDFe   ;
    property EmpnCaminhoEVENTOMDFe      : string read FEmpnCaminhoEVENTOMDFe    write FEmpnCaminhoEVENTOMDFe   ;
    property EmpnCaminhoPDFMDFe         : string read FEmpnCaminhoPDFMDFe       write FEmpnCaminhoPDFMDFe   ;
    property EmpnCaminhoENCMDFe         : string read FEmpnCaminhoENCMDFe       write FEmpnCaminhoENCMDFe   ;

    property EmpnGeralFormaEmissaoCTe     : Integer  read FEmpnGeralFormaEmissaoCTe     write FEmpnGeralFormaEmissaoCTe ;
    property EmpnGeralSalvarRespostaCTe   : string   read FEmpnGeralSalvarRespostaCTe   write FEmpnGeralSalvarRespostaCTe;
    property EmpnGeralArquivosRespostaCTe : string   read FEmpnGeralArquivosRespostaCTe write FEmpnGeralArquivosRespostaCTe;
    property EmpnGeralArquivoReportCTe    : string   read FEmpnGeralArquivoReportCTe    write FEmpnGeralArquivoReportCTe;
    property EmpnGeralArquivoSchemaCTe    : string   read FEmpnGeralArquivoSchemaCTe    write FEmpnGeralArquivoSchemaCTe;
    property EmpnModeloCTe                : Integer  read FEmpnModeloCTe                write FEmpnModeloCTe            ;
    property EmpnSerieCTe                 : Integer  read FEmpnSerieCTe                 write FEmpnSerieCTe             ;
    property EmpnTipoEmitenteCTe          : Integer  read FEmpnTipoEmitenteCTe          write FEmpnTipoEmitenteCTe      ;
    property EmpnFinalidadeCTe            : Integer  read FEmpnFinalidadeCTe            write FEmpnFinalidadeCTe             ;
    property EmpnModalidadeCTe            : Integer  read FEmpnModalidadeCTe            write FEmpnModalidadeCTe             ;

    property EmpnCaminhoLOGCTe         : string read FEmpnCaminhoLOGCTe       write FEmpnCaminhoLOGCTe   ;
    property EmpnCaminhoCTe            : string read FEmpnCaminhoCTe          write FEmpnCaminhoCTe   ;
    property EmpnCaminhoCancCTe        : string read FEmpnCaminhoCancCTe      write FEmpnCaminhoCancCTe   ;
    property EmpnCaminhoEVENTOCTe      : string read FEmpnCaminhoEVENTOCTe    write FEmpnCaminhoEVENTOCTe   ;
    property EmpnCaminhoPDFCTe         : string read FEmpnCaminhoPDFCTe       write FEmpnCaminhoPDFCTe   ;
    property EmpnCaminhoInuCTe         : string read FEmpnCaminhoInuCTe       write FEmpnCaminhoInuCTe   ;

    property EmpnVersaoNFCe               : string  read  FEmpnVersaoNFCe         write  FEmpnVersaoNFCe             ;
    property EmpnVersaoQRCode             : string  read  FEmpnVersaoQRCode       write  FEmpnVersaoQRCode             ;
    property EmpnFormaEmissaoNFCe         : Integer read  FEmpnFormaEmissaoNFCe   write  FEmpnFormaEmissaoNFCe       ;
    property EmpnMotivoContNFCe           : string  read  FEmpnMotivoContNFCe     write  FEmpnMotivoContNFCe         ;
    property EmpnSalvarRespostaNFCe       : string  read  FEmpnSalvarRespostaNFCe write  FEmpnSalvarRespostaNFCe     ;
    property EmpnArqRespostaNFCe          : string  read  FEmpnArqRespostaNFCe    write  FEmpnArqRespostaNFCe        ;
    property EmpnArqSchemaNFCe            : string  read  FEmpnArqSchemaNFCe      write  FEmpnArqSchemaNFCe          ;
    property EmpnArqReportNFCe            : string  read  FEmpnArqReportNFCe      write  FEmpnArqReportNFCe          ;
    property EmpnIdCSC                    : string  read  FEmpnIdCSC              write  FEmpnIdCSC                  ;
    property EmpnCsc                      : string  read  FEmpnCsc                write  FEmpnCsc                    ;
    property EmpnExpandirLogoNFCe         : string  read  FEmpnExpandirLogoNFCe   write  FEmpnExpandirLogoNFCe       ;
    property EmpnFormaImpressao           : string  read  FEmpnFormaImpressao     write  FEmpnFormaImpressao         ;

    property EmpnCaminhoLOGNFCe            : string read FEmpnCaminhoLOGNFCe    write  FEmpnCaminhoLOGNFCe    ;
    property EmpnCaminhoNFCe               : string read FEmpnCaminhoNFCe       write  FEmpnCaminhoNFCe       ;
    property EmpnCaminhoCancNFCe           : string read FEmpnCaminhoCancNFCe   write  FEmpnCaminhoCancNFCe   ;
    property EmpnCaminhoInuNFCe            : string read FEmpnCaminhoInuNFCe    write  FEmpnCaminhoInuNFCe    ;
    property EmpnCaminhoDPECNFCe           : string read FEmpnCaminhoDPECNFCe   write  FEmpnCaminhoDPECNFCe   ;
    property EmpnCaminhoCCENFCe            : string read FEmpnCaminhoCCENFCe    write  FEmpnCaminhoCCENFCe    ;
    property EmpnCaminhoEVENTONFCe         : string read FEmpnCaminhoEVENTONFCe write  FEmpnCaminhoEVENTONFCe ;
    property EmpnCaminhoPDFNFCe            : string read FEmpnCaminhoPDFNFCe    write  FEmpnCaminhoPDFNFCe    ;

    property EmpnPreviewNfe        : string  read FEmpnPreviewNfe    write FEmpnPreviewNfe    ;
    property EmpnDialogNfe         : string  read FEmpnDialogNfe     write FEmpnDialogNfe     ;
    property EmpnNrViasNfe         : Integer read FEmpnNrViasNfe     write FEmpnNrViasNfe     ;
    property EmpnPreviewNfce       : string  read FEmpnPreviewNfce   write FEmpnPreviewNfce   ;
    property EmpnDialogNfce        : string  read FEmpnDialogNfce    write FEmpnDialogNfce    ;
    property EmpnNrViasNfce        : Integer read FEmpnNrViasNfce    write FEmpnNrViasNfce    ;
    property EmpnNrViasOffNfce     : Integer read FEmpnNrViasOffNfce write FEmpnNrViasOffNfce ;
    property EmpnPreviewCte        : string  read FEmpnPreviewCte    write FEmpnPreviewCte    ;
    property EmpnDialogCte         : string  read FEmpnDialogCte     write FEmpnDialogCte     ;
    property EmpnNrViasCte         : Integer read FEmpnNrViasCte     write FEmpnNrViasCte     ;
    property EmpnPreviewMdfe       : string  read FEmpnPreviewMdfe   write FEmpnPreviewMdfe   ;
    property EmpnDialogMdfe        : string  read FEmpnDialogMdfe    write FEmpnDialogMdfe    ;
    property EmpnNrViasMdfe        : Integer read FEmpnNrViasMdfe    write FEmpnNrViasMdfe    ;

    property EmpnCaminhoLOGNFSe    : string read FEmpnCaminhoLOGNFSe write  FEmpnCaminhoLOGNFCe;
    property EmpnCaminhoPDFNFSe    : string read FEmpnCaminhoPDFNFSe write  FEmpnCaminhoPDFNFSe;

    // NFSe
    property EmpnNrViasNfse          : integer read FEmpnNrViasNfse          write FEmpnNrViasNfse           ;
    property EmpnDialogNfse          : string read FEmpnDialogNfse          write FEmpnDialogNfse            ;
    property EmpnPreviewNfse         : string read FEmpnPreviewNfse         write FEmpnPreviewNfse           ;
    property EmpnWsFraseNfse         : string read FEmpnWsFraseNfse         write FEmpnWsFraseNfse           ;
    property EmpnWsSenhaNfse         : string read FEmpnWsSenhaNfse         write FEmpnWsSenhaNfse           ;
    property EmpnWsUsuarioNfse       : string read FEmpnWsUsuarioNfse       write FEmpnWsUsuarioNfse         ;
    property EmpnPrefeituraLogo      : string read FEmpnPrefeituraLogo      write FEmpnPrefeituraLogo        ;
    property EmpnPrefeituraNfse      : string read FEmpnPrefeituraNfse      write FEmpnPrefeituraNfse        ;
    property EmpnArqIniNfse          : string read FEmpnArqIniNfse          write FEmpnArqIniNfse            ;
    property EmpnArqReportFfse       : string read FEmpnArqReportFfse       write FEmpnArqReportFfse         ;
    property EmpnArqSchemaNfse       : string read FEmpnArqSchemaNfse       write FEmpnArqSchemaNfse         ;
    property EmpnSalvarRespostaNfse  : string read FEmpnSalvarRespostaNfse  write FEmpnSalvarRespostaNfse    ;
    property EmpnArquivoRespostaNfse : string read FEmpnArquivoRespostaNfse write FEmpnArquivoRespostaNfse   ;

    property EmpnAlertarNotasPendentes : string read FEmpnAlertarNotasPendentes write FEmpnAlertarNotasPendentes;
    property EmpnTransmitirNFCeOffline : string read FEmpnTransmitirNFCeOffline write FEmpnTransmitirNFCeOffline;
    property EmpnCamposFatObrig        : string read FEmpnCamposFatObrig write FEmpnCamposFatObrig;
    property EmpnGrupoCartaoObrig      : string read FEmpnGrupoCartaoObrig write FEmpnGrupoCartaoObrig;
    property EmpnTransmissaoAssincrona : string read FEmpnTransmissaoAssincrona write FEmpnTransmissaoAssincrona;
    property EmpnGerarTagRepasseICMS : string read FEmpnGerarTagRepasseICMS write FEmpnGerarTagRepasseICMS;
    property EmpnPermitirNfceContribuinte : string read FEmpnPermitirNfceContribuinte write FEmpnPermitirNfceContribuinte;
    property EmpnCancelarNota          : string read FEmpnCancelarNota write FEmpnCancelarNota;

    property EmpnVersaoNFe         : string read FEmpnVersaoNFe       write FEmpnVersaoNFe   ;
    property EmpnVersaoCTe         : string read FEmpnVersaoCTe       write FEmpnVersaoCTe   ;
    property EmpnVersaoMDFe        : string read FEmpnVersaoMDFe       write FEmpnVersaoMDFe  ;

    property EmpnResolverNaotransmitidas : string  read  FEmpnResolverNaotransmitidas write  FEmpnResolverNaotransmitidas ;
    property EmpnResolverMotivoInut      : string  read  FEmpnResolverMotivoInut      write  FEmpnResolverMotivoInut      ;
    property EmpnResolverMotivoCanc      : string  read  FEmpnResolverMotivoCanc      write  FEmpnResolverMotivoCanc      ;
    property EmpnResolverInutDias        : Integer read  FEmpnResolverInutDias        write  FEmpnResolverInutDias        ;
    property EmpnResolverInutilizar      : string  read  FEmpnResolverInutilizar      write  FEmpnResolverInutilizar      ;
    property EmpnResolverRetransmitir    : string  read  FEmpnResolverRetransmitir    write  FEmpnResolverRetransmitir    ;
    property EmpnResolverAttStatus       : string  read  FEmpnResolverAttStatus       write  FEmpnResolverAttStatus       ;
    property EmpnResolverNfceOffline     : string  read  FEmpnResolverNfceOffline     write  FEmpnResolverNfceOffline     ;

    property EmrtIdCSRT        : Integer read FEmrtIdCSRT        write FEmrtIdCSRT;
    property EmrtCSRT          : string  read FEmrtCSRT          write FEmrtCSRT;
    property EmrtCNPJ          : string  read FEmrtCNPJ          write FEmrtCNPJ;
    property EmrtNome          : string  read FEmrtNome          write FEmrtNome;
    property EmrtEmail         : string  read FEmrtEmail         write FEmrtEmail;
    property EmrtTelefone      : string  read FEmrtTelefone      write FEmrtTelefone;

    property  UsulID                     : integer read FUsulID                 write FUsulID    ;
    property  EmpVersaoIBPT              : string read FEmpVersaoIBPT           write FEmpVersaoIBPT    ;

    property  EmpcMarkupMin              : Currency read FEmpcMarkupMin         write FEmpcMarkupMin  ;
    property  EmpcMarkupMax              : Currency read FEmpcMarkupMax         write FEmpcMarkupMax  ;
    property  EmpVlrSalarioMinimo        : Currency read FEmpVlrSalarioMinimo   write FEmpVlrSalarioMinimo;
    property  TipoEstacao                : string read FTipoEstacao           write FTipoEstacao    ;
    property  OSGarantiaVencida          : Boolean read FOSGarantiaVencida           write FOSGarantiaVencida    ;


    class var FInstance: TGlobal;
    class function GetInstance: TGlobal;
    procedure CarregarParametrosSistema(id_empresa, id_usuario: Integer);
    function RetornarMascaraTelefone(vTelefone: string): string;
    function RetornarCaixaArqIni(): string;
    function RetornarSerieCaixaArqIni(): string;

    function valorPorExtenso(Vlr: Real): string;
    function RetornarNomeImpressoraPadrao : string;
    function RetornarLogoEmpresa: TJPEGImage;
    function FormatarCampo(TipoCampo, ValorCampo: string): string;

  private
    PermissoesUsuario: Array [0..500] of TPermissao;
  End;


implementation

{ TGlobal }

uses UDMBase, uBotDao;


function TGlobal.FormatarCampo(TipoCampo, ValorCampo: string): string;
begin
  if ValorCampo = EmptyStr then
  begin
    Result := EmptyStr;
    Exit;
  end;
  if TipoCampo = 'CPF' then
    DMBase.acbrvldrValidar.TipoDocto := docCPF
  else
  if TipoCampo = 'CNPJ' then
    DMBase.acbrvldrValidar.TipoDocto := docCNPJ
  else
  if TipoCampo = 'CEP' then
    DMBase.acbrvldrValidar.TipoDocto := docCEP;
  DMBase.acbrvldrValidar.Documento := ValorCampo;
  Result := DMBase.acbrvldrValidar.Formatar;
end;

procedure TGlobal.CarregarParametrosSistema(id_empresa, id_usuario: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := BotDAO.CN;
    Query.Transaction := BotDAO.TR;

    // USUÁRIO
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                     ');
    Query.SQL.Add('  tb_usuario.usu_id,                       ');
    Query.SQL.Add('  tb_usuario.usu_nome,                     ');
    Query.SQL.Add('  tb_usuario.usu_login,                    ');
    Query.SQL.Add('  tb_usuario.usu_senha,                    ');
    Query.SQL.Add('  tb_usuario.usu_administrador,            ');
    Query.SQL.Add('  tb_usuario.usu_vendedor,                 ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_juntar_pedidos, ''S'') as usu_juntar_pedidos, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_pdv_salvar_venda, ''S'') as usu_pdv_salvar_venda, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_pdv_finalizar_venda, ''S'') as usu_pdv_finalizar_venda, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_tipo_desc_max, ''P'') as usu_tipo_desc_max, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_desc_max, 0) as usu_desc_max ');
    Query.SQL.Add('from tb_usuario                            ');
    Query.SQL.Add('where                                      ');
    Query.SQL.Add('  (tb_usuario.usu_id = :usu_id)            ');
    Query.ParamByName('usu_id').AsInteger := id_usuario;
    Query.Open;
    UsuId            := Query.FieldByName('usu_id').AsInteger;
    UsuVendedor      := Query.FieldByName('usu_vendedor').AsInteger;
    UsuNome          := Query.FieldByName('usu_nome').AsString;
    UsuLogin         := Query.FieldByName('usu_login').AsString;
    UsuSenha         := Query.FieldByName('usu_senha').AsString;
    UsuAdministrador := Query.FieldByName('usu_administrador').AsString;
    UsuJuntarPedidos := Query.FieldByName('usu_juntar_pedidos').AsString;
    UsuPdvSalvarVenda := Query.FieldByName('usu_pdv_salvar_venda').AsString;
    UsuPdvFinalizarVenda := Query.FieldByName('usu_pdv_finalizar_venda').AsString;
    UsuTipoDescMax  := Query.FieldByName('usu_tipo_desc_max').AsString;
    UsuDescMax      := Query.FieldByName('usu_desc_max').AsCurrency;

    // EMPRESA
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_id,                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_serial,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_tipo_empresa,                                                              ');
    Query.SQL.Add('    tb_empresa.emp_fantasia,                                                                  ');
    Query.SQL.Add('    tb_empresa.emp_razao_social,                                                              ');
    Query.SQL.Add('    tb_empresa.emp_cnpj,                                                                      ');
    Query.SQL.Add('    tb_empresa.emp_crt,                                                                       ');
    Query.SQL.Add('    tb_empresa.emp_insc_municipal,                                                            ');
    Query.SQL.Add('    tb_empresa.emp_ie,                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_endereco,                                                                  ');
    Query.SQL.Add('    tb_empresa.emp_complemento,                                                               ');
    Query.SQL.Add('    tb_empresa.emp_numero,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_bairro,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_cidade,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_cep,                                                                       ');
    Query.SQL.Add('    tb_empresa.emp_telefone,                                                                  ');
    Query.SQL.Add('    tb_empresa.emp_fax,                                                                       ');
    Query.SQL.Add('    tb_empresa.emp_celular,                                                                   ');
    Query.SQL.Add('    tb_empresa.emp_email,                                                                     ');
    Query.SQL.Add('    tb_empresa.emp_contato,                                                                   ');
    Query.SQL.Add('    tb_empresa.emp_dt_instituicao,                                                            ');
    Query.SQL.Add('    tb_empresa.emp_observacao,                                                                ');
    Query.SQL.Add('    tb_empresa.emp_caminho_doc_fiscais,                                                       ');
    Query.SQL.Add('    tb_empresa.emp_versao_ibpt,                                                               ');
    Query.SQL.Add('    tb_empresa.emp_rntrc,                                                                     ');
    Query.SQL.Add('    tb_empresa.emp_ciot,                                                                      ');
    Query.SQL.Add('    tb_empresa.emp_logo,                                                                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_dt_hr_cont,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_dt_hr_ultima_verificacao,                                            ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_logo,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_expandir_logo,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta,                                               ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivos_resposta,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivos_schema,                                               ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivo_report,                                                ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_caminho,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_serial,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_senha,                                                   ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_certificado_ssllib, -1) as empn_certificado_ssllib,         ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_certificado_cryptlib, -1) as empn_certificado_cryptlib,     ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_certificado_httplib, -1) as empn_certificado_httplib,       ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_certificado_xmlsignlib, -1) as empn_certificado_xmlsignlib, ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_caminho_xml_recebido,                                                ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_tela_selecionar_xml,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_versao_nfce,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_forma_emissao_nfce,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont_nfce,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_salvar_resposta_nfce,                                                ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_arq_resposta_nfce,                                                   ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_arq_schema_nfce,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_arq_report_nfce,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_id_csc,                                                              ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_csc,                                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_expandir_logo_nfce,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_forma_impressao,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_uf,                                                               ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_ws_ssl_type, -1) as empn_ws_ssl_type,                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_ambiente,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_host,                                                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_porta,                                                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_usuario,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_senha,                                                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_ajustar_aguardar,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_aguardar_cons,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_tentativas,                                                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_intervalo,                                                        ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_time_out,                                                         ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_email_host, '''') as empn_email_host,                       ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_email_porta, '''') as empn_email_porta,                     ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_email_usuario, '''') as empn_email_usuario,                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_senha,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_assunto,                                                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_ssl,                                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_tsl,                                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_confirma,                                                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_thread,                                                        ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_icms_partilha_uf_dest,                                               ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_alertar_notas_pendentes,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_transmitir_nfce_offline,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_versao_qrcode,                                                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_campos_fat_obrig,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_grupo_cartao_obrig,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_transmissao_assincrona,                                              ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_gerar_tag_repasse_icms,                                              ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_permitir_nfce_contribuinte,                                          ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_cancelar_nota, ''N'') as empn_cancelar_nota,                ');
    Query.SQL.Add('    tb_cidade.cid_codigo_municipio,                                                           ');
    Query.SQL.Add('    tb_cidade.cid_nome,                                                                       ');
    Query.SQL.Add('    tb_estado.est_sigla,                                                                      ');
    Query.SQL.Add('    tb_pais.pai_sigla,                                                                        ');
    Query.SQL.Add('    tb_pais.pai_codigo,                                                                       ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_estoque_loja,                                                  ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_estoque_deposito,                                              ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_validar_plano_contas,                                          ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_validar_grupo_trib, ''N'')as empc_validar_grupo_trib, ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_rec_tipo_juros,                                                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_rec_tipo_multa,                                                ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_juros, 0) as empc_rec_juros,                      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_multa, 0) as empc_rec_multa,                      ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_aumento_tablet,                                                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_validar_dados_fiscais,                                         ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_pis_cst_sai,                                                   ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_pis_aliq_sai, 0) as empc_pis_aliq_sai,                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_pis_cst_ent,                                                   ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_pis_aliq_ent, 0) as empc_pis_aliq_ent,                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_cofins_cst_sai,                                                ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_cofins_aliq_sai, 0) as empc_cofins_aliq_sai,          ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_cofins_cst_ent,                                                ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_cofins_aliq_ent, 0) as empc_cofins_aliq_ent,          ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_ipi_cst,                                                       ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_ipi_aliq, 0) as empc_ipi_aliq,                        ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_ipi_cst_ent,                                                   ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_ipi_aliq_ent, 0) as empc_ipi_aliq_ent,                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_whatsup_ip,                                                    ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_whatsup_porta,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao_mdfe,                                            ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont_mdfe,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta_mdfe,                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivo_report_mdfe,                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arq_resposta_mdfe,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arq_schema_mdfe,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_modelo_mdfe,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_serie_mdfe,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_finalidade_mdfe,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_modalidade_mdfe,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_tipo_emitente_mdfe,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao_cte,                                            ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont_cte,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta_cte,                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_arq_report_cte,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_arq_schema_cte,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_arq_resposta_cte,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_modelo_cte,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_serie_cte,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_preview_nfe,                                                        ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_dialog_nfe,                                                         ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_nr_vias_nfe, 0) as empn_nr_vias_nfe,                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_preview_nfce,                                                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_dialog_nfce,                                                        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_nr_vias_nfce, 0) as empn_nr_vias_nfce,                     ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_nr_vias_off_nfce, 0) as empn_nr_vias_off_nfce,             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_preview_cte,                                                        ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_dialog_cte,                                                         ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_nr_vias_cte, 0) as empn_nr_vias_cte,                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_preview_mdfe,                                                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_dialog_mdfe,                                                        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_nr_vias_mdfe, 0) as empn_nr_vias_mdfe,                     ');

    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_versao_nfe, ''3.10'') as empn_versao_nfe,                  ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_versao_cte, ''3.00'') as empn_versao_cte,                  ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_versao_mdfe, ''1.00'') as empn_versao_mdfe,                ');

    Query.SQL.Add('   coalesce(tb_emp_conf_nfe.empn_nr_vias_nfse, 0) as empn_nr_vias_nfse,                      ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_dialog_nfse,                                                         ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_preview_nfse,                                                        ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_ws_frase_nfse,                                                       ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_ws_senha_nfse,                                                       ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_ws_usuario_nfse,                                                     ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_prefeitura_logo,                                                     ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_prefeitura_nfse,                                                     ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_arq_ini_nfse,                                                        ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_arq_report_nfse,                                                     ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_arq_schema_nfse,                                                     ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_salvar_resposta_nfse,                                                ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_arquivo_resposta_nfse,                                               ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_nao_transmitidas,                                           ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_motivo_inut,                                                ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_motivo_canc,                                                ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_inut_dias,                                                  ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_inutilizar,                                                 ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_retransmitir,                                               ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_att_status,                                                 ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_resolver_nfce_offline,                                               ');
    Query.SQL.Add('   tb_emp_conf_cadastros.empc_markup_minimo,                                                 ');
    Query.SQL.Add('   tb_emp_conf_cadastros.empc_markup_maximo,                                                 ');
    Query.SQL.Add('   tb_empresa.emp_valor_salario,                                                             ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_cnpj,                                                            ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_nome,                                                            ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_email,                                                           ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_telefone,                                                        ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_id_csrt,                                                         ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_csrt                                                             ');
    Query.SQL.Add('from tb_empresa                                                                               ');
    Query.SQL.Add('   left outer join tb_emp_conf_nfe on (tb_empresa.emp_id = tb_emp_conf_nfe.empn_empresa)      ');
    Query.SQL.Add('   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.cid_id)                    ');
    Query.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                     ');
    Query.SQL.Add('   left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id)                           ');
    Query.SQL.Add('   left outer join tb_emp_conf_cadastros on (tb_empresa.emp_id = tb_emp_conf_cadastros.empc_empresa) ');
    Query.SQL.Add('   left outer join tb_emp_resp_tecnico on (tb_empresa.emp_id = tb_emp_resp_tecnico.emrt_empresa)     ');
    Query.SQL.Add('where                                                                                        ');
    Query.SQL.Add('  (tb_empresa.emp_id = :emp_id)                                                              ');
    Query.ParamByName('emp_id').AsInteger := id_empresa;

    Query.Open;
    EmpId                     := Query.FieldByName('emp_id').AsInteger;
    EmpSerial                 := Query.FieldByName('emp_serial').AsString;
    EmpTipoEmpresa            := Query.FieldByName('emp_tipo_empresa').AsString;
    EmpFantasia               := Query.FieldByName('emp_fantasia').AsString;
    EmpRazao_social           := Query.FieldByName('emp_razao_social').AsString;
    EmpCnpj                   := Query.FieldByName('emp_cnpj').AsString;
    EmpCrt                    := Query.FieldByName('emp_crt').AsInteger;
    EmpIe                     := Query.FieldByName('emp_ie').AsString;
    EmpInscMunicipal          := Query.FieldByName('emp_insc_municipal').AsString;
    EmpEndereco               := Query.FieldByName('emp_endereco').AsString;
    EmpComplemento            := Query.FieldByName('emp_complemento').AsString;
    EmpNumero                 := Query.FieldByName('emp_numero').AsString;
    EmpBairro                 := Query.FieldByName('emp_bairro').AsString;
    EmpCidade                 := Query.FieldByName('emp_cidade').AsInteger;
    EmpCep                    := Query.FieldByName('emp_cep').AsString;
    EmpTelefone               := Query.FieldByName('emp_telefone').AsString;
    EmpFax                    := Query.FieldByName('emp_fax').AsString;
    EmpCelular                := Query.FieldByName('emp_celular').AsString;
    EmpEmail                  := Query.FieldByName('emp_email').AsString;
    EmpContato                := Query.FieldByName('emp_contato').AsString;
    EmpDt_instituicao         := Query.FieldByName('emp_dt_instituicao').AsDateTime;
    EmpObservacao             := Query.FieldByName('emp_observacao').AsString;
    EmpCaminhoDocFiscais      := Query.FieldByName('emp_caminho_doc_fiscais').AsString;
    EmpVersaoIBPT             := Query.FieldByName('emp_versao_ibpt').AsString;
    EmpRNTRC                  := Query.FieldByName('emp_rntrc').AsString;
    EmpCIOT                   := Query.FieldByName('emp_ciot').AsString;
    if not(Query.FieldByName('emp_logo').AsString = EmptyStr) then
    begin
      EmpLogo := Query.CreateBlobStream((Query.FieldByName('emp_logo') as TBlobField), bmRead);
    end
    else
      EmpLogo := nil;

    CidNome                   := Query.FieldByName('cid_nome').AsString;
    EstSigla                  := Query.FieldByName('est_sigla').AsString;
    CidCodigoMunicipio        := Query.FieldByName('cid_codigo_municipio').AsString;

    EmpnGeralFormaEmissao         := Query.FieldByName('empn_geral_forma_emissao').AsInteger;
    EmpnDtHrCont                  := Query.FieldByName('empn_dt_hr_cont').AsDateTime;
    EmpnDtHrUltimaVerificacao     := Query.FieldByName('empn_dt_hr_ultima_verificacao').AsDateTime;
    EmpnMotivoCont                := Query.FieldByName('empn_motivo_cont').AsString;
    EmpnGeralLogo                 := Query.FieldByName('empn_geral_logo').AsString;
    EmpnGeralExpandirLogo         := Query.FieldByName('empn_geral_expandir_logo').AsString;
    EmpnGeralSalvarResposta       := Query.FieldByName('empn_geral_salvar_resposta').AsString;
    EmpnGeralArquivosResposta     := Query.FieldByName('empn_geral_arquivos_resposta').AsString;
    EmpnGeralArquivoReport        := Query.FieldByName('empn_geral_arquivo_report').AsString;
    EmpnGeralArquivosSchema       := Query.FieldByName('empn_geral_arquivos_schema').AsString;
    EmpnCertificadoCaminho        := Query.FieldByName('empn_certificado_caminho').AsString;
    EmpnCertificadoSerial         := Query.FieldByName('empn_certificado_serial').AsString;
    EmpnCertificadoSenha          := Query.FieldByName('empn_certificado_senha').AsString;

    EmpnCertificadoSSLLib         := Query.FieldByName('empn_certificado_ssllib').AsInteger;
    EmpnCertificadoCryptLib       := Query.FieldByName('empn_certificado_cryptlib').AsInteger;
    EmpnCertificadoHTTPLib        := Query.FieldByName('empn_certificado_httplib').AsInteger;
    EmpnCertificadoXMLSignLib     := Query.FieldByName('empn_certificado_xmlsignlib').AsInteger;

    EmpnCaminhoXMLRecebido        := Query.FieldByName('empn_caminho_xml_recebido').AsString;
    EmpnTelaSelecionarXML         := Query.FieldByName('empn_tela_selecionar_xml').AsString;
    EmpnWsUf                      := Query.FieldByName('empn_ws_uf').AsString;
    EmpnWsSSLType                 := Query.FieldByName('empn_ws_ssl_type').AsInteger;
    EmpnWsAmbiente                := Query.FieldByName('empn_ws_ambiente').AsInteger;
    EmpnWsProxyHost               := Query.FieldByName('empn_ws_proxy_host').AsString;
    EmpnWsProxyPorta              := Query.FieldByName('empn_ws_proxy_porta').AsString;
    EmpnWsProxyUsuario            := Query.FieldByName('empn_ws_proxy_usuario').AsString;
    EmpnWsProxySenha              := Query.FieldByName('empn_ws_proxy_senha').AsString;
    EmpnWsAjustarAguardar         := Query.FieldByName('empn_ws_ajustar_aguardar').AsString;
    EmpnWsAguardarCons            := Query.FieldByName('empn_ws_aguardar_cons').AsInteger;
    EmpnWsTentativas              := Query.FieldByName('empn_ws_tentativas').AsInteger;
    EmpnWsIntervalo               := Query.FieldByName('empn_ws_intervalo').AsInteger;
    EmpnWsTimeOut                 := Query.FieldByName('empn_ws_time_out').AsInteger;

    EmpnEmailHost                 := Query.FieldByName('empn_email_host').AsString;
    EmpnEmailPorta                := Query.FieldByName('empn_email_porta').AsString;
    EmpnEmailUsuario              := Query.FieldByName('empn_email_usuario').AsString;
    EmpnEmailSenha                := Query.FieldByName('empn_email_senha').AsString;
    EmpnEmailAssunto              := Query.FieldByName('empn_email_assunto').AsString;
    EmpnEmailSSL                  := Query.FieldByName('empn_email_ssl').AsString;
    EmpnEmailTSL                  := Query.FieldByName('empn_email_tsl').AsString;
    EmpnEmailConfirma             := Query.FieldByName('empn_email_confirma').AsString;
    EmpnEmailThread               := Query.FieldByName('empn_email_thread').AsString;

    EmpnICMSPartilhaUfDest        := Query.FieldByName('empn_icms_partilha_uf_dest').AsCurrency;
    EmpnAlertarNotasPendentes     := Query.FieldByName('empn_alertar_notas_pendentes').AsString;
    EmpnTransmitirNFCeOffline     := Query.FieldByName('empn_transmitir_nfce_offline').AsString;
    EmpnCamposFatObrig            := Query.FieldByName('empn_campos_fat_obrig').AsString;
    EmpnGrupoCartaoObrig          := Query.FieldByName('empn_grupo_cartao_obrig').AsString;
    EmpnTransmissaoAssincrona     := Query.FieldByName('empn_transmissao_assincrona').AsString;
    EmpnGerarTagRepasseICMS       := Query.FieldByName('empn_gerar_tag_repasse_icms').AsString;
    EmpnPermitirNfceContribuinte  := Query.FieldByName('empn_permitir_nfce_contribuinte').AsString;
    EmpnCancelarNota              := Query.FieldByName('empn_cancelar_nota').AsString;

    EmpcAumentoTablet               := Query.FieldByName('empc_aumento_tablet').AsCurrency;
    EmpcEstoqueDeposito             := Query.FieldByName('empc_estoque_deposito').AsString;
    EmpcEstoqueLoja                 := Query.FieldByName('empc_estoque_loja').AsString;
    EmpcValidarDadosFiscais         := Query.FieldByName('empc_validar_dados_fiscais').AsString;
    EmpcPisCstSai                   := Query.FieldByName('empc_pis_cst_sai').AsString;
    EmpcPisAliqSai                  := Query.FieldByName('empc_pis_aliq_sai').AsCurrency;
    EmpcPisCstEnt                   := Query.FieldByName('empc_pis_cst_ent').AsString;
    EmpcPisAliqEnt                  := Query.FieldByName('empc_pis_aliq_ent').AsCurrency;
    EmpcCofinsCstSai                := Query.FieldByName('empc_cofins_cst_sai').AsString;
    EmpcCofinsAliqSai               := Query.FieldByName('empc_cofins_aliq_sai').AsCurrency;
    EmpcCofinsCstEnt                := Query.FieldByName('empc_cofins_cst_ent').AsString;
    EmpcCofinsAliqEnt               := Query.FieldByName('empc_cofins_aliq_ent').AsCurrency;
    EmpcIpiCst                      := Query.FieldByName('empc_ipi_cst').AsString;
    EmpcIpiAliq                     := Query.FieldByName('empc_ipi_aliq').AsCurrency;
    EmpcIpiCstEnt                   := Query.FieldByName('empc_ipi_cst_ent').AsString;
    EmpcIpiAliqEnt                  := Query.FieldByName('empc_ipi_aliq_ent').AsCurrency;

    EmpcValidarPlanoContas          := Query.FieldByName('empc_validar_plano_contas').AsString;
    EmpcValidarGrupoTrib            := Query.FieldByName('empc_validar_grupo_trib').AsString;
    EmpcRecTipoJuros                := Query.FieldByName('empc_rec_tipo_juros').AsString;
    EmpcRecTipoMulta                := Query.FieldByName('empc_rec_tipo_multa').AsString;
    EmpcRecJuros                    := Query.FieldByName('empc_rec_juros').AsCurrency;
    EmpcRecMulta                    := Query.FieldByName('empc_rec_multa').AsCurrency;

    EmpcWhatsupIp                     := Query.FieldByName('empc_whatsup_ip').AsString;
    EmpcWhatsupPorta                  := Query.FieldByName('empc_whatsup_porta').AsString;

    EmpnCaminhoLOG                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\LOG\';
    EmpnCaminhoNFe                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\';
    EmpnCaminhoCanc                 := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\';
    EmpnCaminhoInu                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\';
    EmpnCaminhoDPEC                 := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\';
    EmpnCaminhoCCE                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\';
    EmpnCaminhoMDE                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\';
    EmpnCaminhoEVENTO               := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\';
    EmpnCaminhoPDF                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\PDF\';

    EmpnGeralFormaEmissaoMDFe       := Query.FieldByName('empn_geral_forma_emissao_mdfe').AsInteger;
    EmpnGeralSalvarRespostaMDFe     := Query.FieldByName('empn_geral_salvar_resposta_mdfe').AsString;
    EmpnGeralArqSchemaMDFe          := Query.FieldByName('empn_geral_arq_schema_mdfe').AsString;
    EmpnGeralArquivoReportMDFe          := Query.FieldByName('empn_geral_arquivo_report_mdfe').AsString;
    EmpnGeralArquivosRespostaMDFe   := Query.FieldByName('empn_geral_arq_resposta_mdfe').AsString;
    EmpnModeloMDFe                  := Query.FieldByName('empn_modelo_mdfe').AsInteger;
    EmpnSerieMDFe                   := Query.FieldByName('empn_serie_mdfe').AsInteger;
    EmpnTipoEmitenteMDFe            := Query.FieldByName('empn_tipo_emitente_mdfe').AsInteger;
    EmpnModalidadeMDFe              := Query.FieldByName('empn_modalidade_mdfe').AsInteger;
    EmpnFinalidadeMDFe              := Query.FieldByName('empn_finalidade_mdfe').AsInteger;

    EmpnCaminhoLOGMDFe              := EmpnGeralArquivosRespostaMDFe + '\LOG\';
    EmpnCaminhoMDFe                 := EmpnGeralArquivosRespostaMDFe + '\';
    EmpnCaminhoCancMDFe             := EmpnGeralArquivosRespostaMDFe + '\';
    EmpnCaminhoMDEMDFe              := EmpnGeralArquivosRespostaMDFe + '\';
    EmpnCaminhoEVENTOMDFe           := EmpnGeralArquivosRespostaMDFe + '\';
    EmpnCaminhoPDFMDFe              := EmpnGeralArquivosRespostaMDFe + '\PDF\';
    EmpnCaminhoENCMDFe              := TGlobal.GetInstance.EmpnGeralArquivosRespostaMDFe + '\';

    EmpnGeralFormaEmissaoCTe       := Query.FieldByName('empn_geral_forma_emissao_cte').AsInteger;
    EmpnGeralSalvarRespostaCTe     := Query.FieldByName('empn_geral_salvar_resposta_cte').AsString;
    EmpnGeralArquivosRespostaCTe   := Query.FieldByName('empn_arq_resposta_cte').AsString;
    EmpnGeralArquivoReportCTe      := Query.FieldByName('empn_arq_report_cte').AsString;
    EmpnGeralArquivoSchemaCTe      := Query.FieldByName('empn_arq_schema_cte').AsString;
    EmpnModeloCTe                  := Query.FieldByName('empn_modelo_cte').AsInteger;
    EmpnSerieCTe                   := Query.FieldByName('empn_serie_cte').AsInteger;

    EmpnPreviewNfe     := Query.FieldByName('empn_preview_nfe').AsString;
    EmpnDialogNfe      := Query.FieldByName('empn_dialog_nfe').AsString;
    EmpnNrViasNfe      := Query.FieldByName('empn_nr_vias_nfe').AsInteger;
    EmpnPreviewNfce    := Query.FieldByName('empn_preview_nfce').AsString;
    EmpnDialogNfce     := Query.FieldByName('empn_dialog_nfce').AsString;
    EmpnNrViasNfce     := Query.FieldByName('empn_nr_vias_nfce').AsInteger;
    EmpnNrViasOffNfce  := Query.FieldByName('empn_nr_vias_off_nfce').AsInteger;
    EmpnPreviewCte     := Query.FieldByName('empn_preview_cte').AsString;
    EmpnDialogCte      := Query.FieldByName('empn_dialog_cte').AsString;
    EmpnNrViasCte      := Query.FieldByName('empn_nr_vias_cte').AsInteger;
    EmpnPreviewMdfe    := Query.FieldByName('empn_preview_mdfe').AsString;
    EmpnDialogMdfe     := Query.FieldByName('empn_dialog_mdfe').AsString;
    EmpnNrViasMdfe     := Query.FieldByName('empn_nr_vias_mdfe').AsInteger;

    EmpnVersaoNFe      := Query.FieldByName('empn_versao_nfe').AsString;
    EmpnVersaoCTe      := Query.FieldByName('empn_versao_cte').AsString;
    EmpnVersaoMDFe     := Query.FieldByName('empn_versao_mdfe').AsString;

    EmpnNrViasNfse             := Query.FieldByName('empn_nr_vias_nfse').AsInteger;
    EmpnDialogNfse             := Query.FieldByName('empn_dialog_nfse').AsString;
    EmpnPreviewNfse            := Query.FieldByName('empn_preview_nfse').AsString;
    EmpnWsFraseNfse            := Query.FieldByName('empn_ws_frase_nfse').AsString;
    EmpnWsSenhaNfse            := Query.FieldByName('empn_ws_senha_nfse').AsString;
    EmpnWsUsuarioNfse          := Query.FieldByName('empn_ws_usuario_nfse').AsString;
    EmpnPrefeituraLogo         := Query.FieldByName('empn_prefeitura_logo').AsString;
    EmpnPrefeituraNfse         := Query.FieldByName('empn_prefeitura_nfse').AsString;
    EmpnArqIniNfse             := Query.FieldByName('empn_arq_ini_nfse').AsString;
    EmpnArqReportFfse          := Query.FieldByName('empn_arq_report_nfse').AsString;
    EmpnArqSchemaNfse          := Query.FieldByName('empn_arq_schema_nfse').AsString;
    EmpnSalvarRespostaNfse     := Query.FieldByName('empn_salvar_resposta_nfse').AsString;
    EmpnArquivoRespostaNfse    := Query.FieldByName('empn_arquivo_resposta_nfse').AsString;

    EmpnCaminhoLOGNFSe         := EmpnArquivoRespostaNfse + '\LOG\';
    EmpnCaminhoPDFNFSe         := EmpnArquivoRespostaNfse + '\PDF\';

    EmpnCaminhoLOGCTe              := EmpnGeralArquivosRespostaCTe + '\LOG\';
    EmpnCaminhoCTe                 := EmpnGeralArquivosRespostaCTe + '\';
    EmpnCaminhoCancCTe             := EmpnGeralArquivosRespostaCTe + '\';
    EmpnCaminhoInuCTe              := EmpnGeralArquivosRespostaCTe + '\';
    EmpnCaminhoEVENTOCTe           := EmpnGeralArquivosRespostaCTe + '\';
    EmpnCaminhoPDFCTe              := EmpnGeralArquivosRespostaCTe + '\PDF\';

    EmpnVersaoNFCe                 := Query.FieldByName('empn_versao_nfce').AsString;
    EmpnVersaoQRCode               := Query.FieldByName('empn_versao_qrcode').AsString;
    EmpnFormaEmissaoNFCe           := Query.FieldByName('empn_forma_emissao_nfce').AsInteger;
    EmpnMotivoContNFCe             := Query.FieldByName('empn_motivo_cont_nfce').AsString;
    EmpnSalvarRespostaNFCe         := Query.FieldByName('empn_salvar_resposta_nfce').AsString;
    EmpnArqRespostaNFCe            := Query.FieldByName('empn_arq_resposta_nfce').AsString;
    EmpnArqSchemaNFCe              := Query.FieldByName('empn_arq_schema_nfce').AsString;
    EmpnArqReportNFCe              := Query.FieldByName('empn_arq_report_nfce').AsString;
    EmpnIdCSC                      := Query.FieldByName('empn_id_csc').AsString;
    EmpnCsc                        := Query.FieldByName('empn_csc').AsString;
    EmpnExpandirLogoNFCe           := Query.FieldByName('empn_expandir_logo_nfce').AsString;
    EmpnFormaImpressao             := Query.FieldByName('empn_forma_impressao').AsString;

    EmrtIdCSRT                      := Query.FieldByName('emrt_id_csrt').AsInteger;
    EmrtCSRT                        := Query.FieldByName('emrt_csrt').AsString;
    EmrtCNPJ                        := Query.FieldByName('emrt_cnpj').AsString;
    EmrtNome                        := Query.FieldByName('emrt_nome').AsString;
    EmrtEmail                       := Query.FieldByName('emrt_email').AsString;
    EmrtTelefone                    := Query.FieldByName('emrt_telefone').AsString;

    EmpnCaminhoLOGNFCe                  := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\LOG\';
    EmpnCaminhoNFCe                     := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\';
    EmpnCaminhoCancNFCe                 := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\';
    EmpnCaminhoInuNFCe                  := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\';
    EmpnCaminhoDPECNFCe                 := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\';
    EmpnCaminhoCCENFCe                  := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\';
    EmpnCaminhoEVENTONFCe               := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\';
    EmpnCaminhoPDFNFCe                  := TGlobal.GetInstance.EmpnArqRespostaNFCe + '\PDF\';


    EmpnResolverNaotransmitidas := Query.FieldByName('empn_resolver_nao_transmitidas').AsString;
    EmpnResolverMotivoInut      := Query.FieldByName('empn_resolver_motivo_inut').AsString;
    EmpnResolverMotivoCanc      := Query.FieldByName('empn_resolver_motivo_canc').AsString;
    EmpnResolverInutDias        := Query.FieldByName('empn_resolver_inut_dias').AsInteger;
    EmpnResolverInutilizar      := Query.FieldByName('empn_resolver_inutilizar').AsString;
    EmpnResolverRetransmitir    := Query.FieldByName('empn_resolver_retransmitir').AsString;
    EmpnResolverAttStatus       := Query.FieldByName('empn_resolver_att_status').AsString;
    EmpnResolverNfceOffline     := Query.FieldByName('empn_resolver_nfce_offline').AsString;


    EmpcMarkupMin                   := Query.FieldByName('empc_markup_minimo').AsCurrency;
    EmpcMarkupMax                   := Query.FieldByName('empc_markup_maximo').AsCurrency;
    EmpVlrSalarioMinimo             := Query.FieldByName('emp_valor_salario').AsCurrency;

    OSGarantiaVencida := False;

    if (EmpCaminhoDocFiscais <> EmptyStr) then
      EmpCaminhoDocFiscais := TGlobal.GetInstance.EmpCaminhoDocFiscais + '\';


    //BotDAO.CN.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class function TGlobal.GetInstance: TGlobal;
begin
  if not Assigned(FInstance) then
    Finstance := TGlobal.Create;
  Result := Finstance;
end;


function TGlobal.RetornarCaixaArqIni: string;
begin

end;

function TGlobal.RetornarMascaraTelefone(vTelefone: string): string;
begin
  case Length(vTelefone) of
    8 : Result := '9999-9999;0;_'; //8 digitos SEM DDD (ex: 34552318)
    9 : Result := '99999-9999;0;_'; //9 digitos SEM DDD (ex: 991916889)
   10 : Result := '(99)9999-9999;0;_'; //8 Digitos (convencional, ex: 7734552318)
   11 : Result := '(99)99999-9999;0;_'; //9 Digitos (novos números, ex: 77991916889)
   12 : Result := '+99(99)9999-9999;0;_'; //Se foram 12 digitos possívelmente digitou a operadora também
   13 : Result := '+99(99)99999-9999;0;_'; //Se foram 13 digitos possívelmente digitou a operadora também
  else
    Result := EmptyStr; //Mantém na forma que o usuário digitou
  end;
end;

function TGlobal.RetornarNomeImpressoraPadrao: string;
begin
  if (Printer.PrinterIndex > 0) then begin
    Result := Printer.Printers[Printer.PrinterIndex];
  end else begin
    Result := '';
  end;
end;

function TGlobal.RetornarLogoEmpresa: TJPEGImage;
var
  vFoto   : TStream;
  vImagem : TJPEGImage;
begin
  if not(Assigned(TGlobal.GetInstance.EmpLogo)) then
    exit;
  //Criando a instância de TBitmap (pode ser JPG tb)
  vImagem := TJPEGImage.Create;
  //Carregando a imagem a partir do stream TStream
  vImagem.LoadFromStream(TGlobal.GetInstance.EmpLogo);

  Result := vImagem;
end;

function TGlobal.RetornarSerieCaixaArqIni: string;
var
  ArquivoINI: TIniFile;
  servidor, banco, caminhoINI, vendorLib: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    Result := ArquivoINI.ReadString('PDV', 'SERIE', '');
  finally
    ArquivoINI.Free;
  end;
end;

function TGlobal.valorPorExtenso(Vlr: Real): string;
const
  unidade: array[1..19] of string = ('UM', 'DOIS', 'TRÊS', 'QUATRO', 'CINCO',
             'SEIS', 'SETE', 'OITO', 'NOVE', 'DEZ', 'ONZE',
             'DOZE', 'TREZE', 'QUATORZE', 'QUINZE', 'DEZESSEIS',
             'DEZESSETE', 'DEZOITO', 'dezenove');
  centena: array[1..9] of string = ('CENTO', 'DUZENTOS', 'TREZENTOS',
             'QUATROCENTOS', 'QUINHENTOS', 'SEISCENTOS',
             'SETECENTOS', 'OITOCENTOS', 'NOVECENTOS');
  dezena: array[2..9] of string = ('VINTE', 'TRINTA', 'QUARENTA', 'CINQUENTA',
             'SESSENTA', 'SETENTA', 'OITENTA', 'NOVENTA');
  qualificaS: array[0..4] of string = ('', 'MIL', 'MILHÃO', 'BILHÃO', 'TRILHÃO');
  qualificaP: array[0..4] of string = ('', 'MIL', 'MILHÕES', 'BILHÕES', 'TRILHÕES');
var
                        inteiro: Int64;
                          resto: real;
  vlrS, s, saux, vlrP, centavos: string;
     n, unid, dez, cent, tam, i: integer;
                    umReal, tem: boolean;
begin
  if (vlr = 0) then
  begin
    valorPorExtenso := 'zero';
    exit;
  end;

  inteiro := trunc(vlr); // parte inteira do valor
  resto := vlr - inteiro; // parte fracionária do valor
  vlrS := inttostr(inteiro);
  if (length(vlrS) > 15) then
  begin
    valorPorExtenso := 'Erro: valor superior a 999 trilhões.';
    exit;
  end;

  s := '';
  centavos := inttostr(round(resto * 100));

// definindo o extenso da parte inteira do valor
  i := 0;
  umReal := false; tem := false;
  while (vlrS <> '0') do
  begin
    tam := length(vlrS);
  // retira do valor a 1a. parte, 2a. parte, por exemplo, para 123456789:
  // 1a. parte = 789 (centena)
  // 2a. parte = 456 (mil)
  // 3a. parte = 123 (milhões)
    if (tam > 3)then
    begin
      vlrP := copy(vlrS, tam-2, tam);
      vlrS := copy(vlrS, 1, tam-3);
    end
    else
    begin // última parte do valor
      vlrP := vlrS;
      vlrS := '0';
    end;
    if (vlrP <> '000')then
    begin
      saux := '';
      if (vlrP = '100')then
        saux := 'CEM'
      else
      begin
        n := strtoint(vlrP);        // para n = 371, tem-se:
        cent := n div 100;          // cent = 3 (centena trezentos)
        dez := (n mod 100) div 10;  // dez  = 7 (dezena setenta)
        unid := (n mod 100) mod 10; // unid = 1 (unidade um)
        if (cent <> 0)then
          saux := centena[cent];
        if ((dez <> 0) or (unid <> 0))then
        begin
          if ((n mod 100) <= 19)then
          begin
            if (length(saux) <> 0)then
              saux := saux + ' e ' + unidade[n mod 100]
            else saux := unidade[n mod 100];
          end
          else
          begin
            if (length(saux) <> 0)then
              saux := saux + ' e ' + dezena[dez]
            else saux := dezena[dez];
            if (unid <> 0)then
              if (length(saux) <> 0)then
                saux := saux + ' e ' + unidade[unid]
              else saux := unidade[unid];
          end;
        end;
      end;
      if ((vlrP = '1') or (vlrP = '001'))then
      begin
        if (i = 0) then // 1a. parte do valor (um real)
          umReal := true
        else
          saux := saux + ' ' + qualificaS[i];
      end
      else if (i <> 0)then
        saux := saux + ' ' + qualificaP[i];
      if (length(s) <> 0)then
        s := saux + ', ' + s
      else
        s := saux;
    end;
    if (((i = 0) or (i = 1)) and (length(s) <> 0))then
      tem := true; // tem centena ou mil no valor
      i := i + 1; // próximo qualificador: 1- mil, 2- milhão, 3- bilhão, ...
  end;

  if (length(s) <> 0)then
  begin
    if (umReal)then
      s := s + ' REAL'
    else
    if (tem)then
      s := s + ' REAIS'
    else
      s := s + ' DE REAIS';
  end;
  // definindo o extenso dos centavos do valor
  if (centavos <> '0') then // valor com centavos
  begin
    if (length(s) <> 0) then // se não é valor somente com centavos
      s := s + ' e ';
    if (centavos = '1')then
      s := s + 'UM CENTAVO'
    else
    begin
      n := strtoint(centavos);
      if (n <= 19)then
        s := s + unidade[n]
      else
      begin                 // para n = 37, tem-se:
        unid := n mod 10;   // unid = 37 % 10 = 7 (unidade sete)
        dez := n div 10;    // dez  = 37 / 10 = 3 (dezena trinta)
        s := s + dezena[dez];
        if (unid <> 0) then
          s := s + ' e ' + unidade[unid];
      end;
      s := s + ' CENTAVOS';
    end;
  end;
  valorPorExtenso := s;
end;

end.
