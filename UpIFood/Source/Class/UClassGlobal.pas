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
    pBoolean01: Boolean;
    pBoolean02: Boolean;
    pBoolean03: Boolean;
    pBoolean04: Boolean;
    pBoolean05: Boolean;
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
    FUsuDashboard              : string;
    FUsuPdvSalvarVenda         : string;
    FUsuPdvFinalizarVenda      : string;
    FUsuJuntarPedidos          : string;
    FUsuNaoVisualizarCusto     : string;
    FUsuTipoDescMax            : string;
    FUsuDescMax                : currency;
    FUsuCaixa                 : Integer;
    FUsuImpressora               : Integer;
    FUsuEmailHost             : string;
    FUsuEmailPorta            : string;
    FUsuEmailUsuario          : string;
    FUsuEmailSenha            : string;
    FUsuEmailNome            : string;
    FUsuEmailAssunto          : string;
    FUsuEmailSSL              : string;
    FUsuEmailTSL              : string;
    FUsuEmailConfirma         : string;
    FUsuEmailThread           : string;
    FUsuEmailReplay           : string;
    FUsuEmailReplayNome       : string;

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
    FEmpnEmailReplay           : string;
    FEmpnEmailReplayNome       : string;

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
    FEmpcValidarDadosPessoa    : String;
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
    FEmpcAlterarCodProduto      : String;
    FEmpcRecTipoMulta           : String;
    FEmpcRecJuros               : Currency;
    FEmpcRecMulta               : Currency;

    FEmpcWhatsUpIp             : string;
    FEmpcWhatsUpPorta          : string;

    FEmpcMostrarEstoqueEmp     : string;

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
    FEmpnTipoCargaMDFe             : Integer;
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

    FEsatEmitCNPJ     : string;
    FEsatEmitIE       : string;
    FEsatEmitIM       : string;
    FEsatRegTrib      : Integer;
    FEsatRegISSQN     : Integer;
    FEsatIndRatISSQN  : string;
    FEsatSwCNPJ       : string;
    FEsatSwAssinatura : string;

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

    FEconCNPJ: String;
    FEconNome: String;
    FEconAutXML: String;

    FEconDiaSintegra: Integer;
    FEconDiaSped: Integer;
    FEconDiaSpedPisCofins: Integer;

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
    property UsuDashboard  : string read FUsuDashboard  write FUsuDashboard ;
    property UsuPdvSalvarVenda : string read FUsuPdvSalvarVenda write FUsuPdvSalvarVenda ;
    property UsuPdvFinalizarVenda   : string read FUsuPdvFinalizarVenda  write FUsuPdvFinalizarVenda;
    property UsuJuntarPedidos  : string read FUsuJuntarPedidos  write FUsuJuntarPedidos;
    property UsuNaoVisualizarCusto  : string read FUsuNaoVisualizarCusto write FUsuNaoVisualizarCusto;
    property UsuTipoDescMax    : string read FUsuTipoDescMax    write FUsuTipoDescMax;
    property UsuDescMax        : currency read FUsuDescMax      write FUsuDescMax;

    property UsuEmailHost             : string read FUsuEmailHost       write FUsuEmailHost      ;
    property UsuEmailPorta            : string read FUsuEmailPorta      write FUsuEmailPorta     ;
    property UsuEmailUsuario          : string read FUsuEmailUsuario    write FUsuEmailUsuario   ;
    property UsuEmailSenha            : string read FUsuEmailSenha      write FUsuEmailSenha     ;
    property UsuEmailNome             : string read FUsuEmailNome     write FUsuEmailNome     ;
    property UsuEmailAssunto          : string read FUsuEmailAssunto    write FUsuEmailAssunto   ;
    property UsuEmailSSL              : string read FUsuEmailSSL        write FUsuEmailSSL       ;
    property UsuEmailTSL              : string read FUsuEmailTSL        write FUsuEmailTSL       ;
    property UsuEmailConfirma         : string read FUsuEmailConfirma   write FUsuEmailConfirma  ;
    property UsuEmailThread           : string read FUsuEmailThread     write FUsuEmailThread    ;
    property UsuEmailReplay           : string read FUsuEmailReplay     write FUsuEmailReplay    ;
    property UsuEmailReplayNome       : string read FUsuEmailReplayNome write FUsuEmailReplayNome;

    property UsuCaixa          : Integer read FUsuCaixa         write FUsuCaixa         ;
    property UsuImpressora     : Integer read FUsuImpressora    write FUsuImpressora    ;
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
    property EmpnEmailReplay          : string read FEmpnEmailReplay         write FEmpnEmailReplay  ;
    property EmpnEmailReplayNome      : string read FEmpnEmailReplayNome     write FEmpnEmailReplayNome;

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
    property  EmpcValidarDadosPessoa    : string read FEmpcValidarDadosPessoa write FEmpcValidarDadosPessoa ;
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

    property  EmpcAlterarCodProduto       : String read FEmpcAlterarCodProduto   write FEmpcAlterarCodProduto;
    property  EmpcValidarGrupoTrib       : String read FEmpcValidarGrupoTrib   write FEmpcValidarGrupoTrib ;
    property  EmpcValidarPlanoContas     : String read FEmpcValidarPlanoContas write FEmpcValidarPlanoContas  ;
    property  EmpcRecTipoJuros           : String read FEmpcRecTipoJuros     write FEmpcRecTipoJuros  ;
    property  EmpcRecTipoMulta           : String read FEmpcRecTipoMulta     write FEmpcRecTipoMulta  ;
    property  EmpcRecJuros               : Currency read FEmpcRecJuros       write FEmpcRecJuros      ;
    property  EmpcRecMulta               : Currency read FEmpcRecMulta       write FEmpcRecMulta      ;

    property EmpcWhatsUpIp     : string  read FEmpcWhatsUpIp     write FEmpcWhatsUpIp;
    property EmpcWhatsUpPorta   : string  read FEmpcWhatsUpPorta     write FEmpcWhatsUpPorta;

    property EmpcMostrarEstoqueEmp   : string  read FEmpcMostrarEstoqueEmp     write FEmpcMostrarEstoqueEmp;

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
    property EmpnTipoCargaMDFe             : Integer  read FEmpnTipoCargaMDFe          write FEmpnTipoCargaMDFe      ;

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

    property EconNome      : string  read FEconNome      write FEconNome;
    property EconAutXML      : string  read FEconAutXML      write FEconAutXML;
    property EconCNPJ      : string  read FEconCNPJ      write FEconCNPJ;
    property EconDiaSintegra      : integer  read FEconDiaSintegra      write FEconDiaSintegra;
    property EconDiaSped      : integer  read FEconDiaSped      write FEconDiaSped;
    property EconDiaSpedPISCOFINS      : integer  read FEconDiaSpedPISCOFINS      write FEconDiaSpedPISCOFINS;

    property  UsulID                     : integer read FUsulID                 write FUsulID    ;
    property  EmpVersaoIBPT              : string read FEmpVersaoIBPT           write FEmpVersaoIBPT    ;

    property  EmpcMarkupMin              : Currency read FEmpcMarkupMin         write FEmpcMarkupMin  ;
    property  EmpcMarkupMax              : Currency read FEmpcMarkupMax         write FEmpcMarkupMax  ;
    property  EmpVlrSalarioMinimo        : Currency read FEmpVlrSalarioMinimo   write FEmpVlrSalarioMinimo;
    property  TipoEstacao                : string read FTipoEstacao           write FTipoEstacao    ;
    property  OSGarantiaVencida          : Boolean read FOSGarantiaVencida           write FOSGarantiaVencida    ;

    property EsatEmitCNPJ    : string  read  FEsatEMitCNPJ         write  FEsatEMitCNPJ;
    property EsatEmitIE     : string   read  FEsatEmitIE         write  FEsatEmitIE;
    property EsatEmitIM     : string   read  FEsatEmitIM         write  FEsatEmitIM;
    property EsatRegTrib    : Integer  read  FEsatRegTrib         write  FEsatRegTrib;
    property EsatRegISSQN   : Integer  read  FEsatRegISSQN         write  FEsatRegISSQN;
    property EsatIndRatISSQN  : string   read  FEsatIndRatISSQN          write  FEsatIndRatISSQN;
    property EsatSwCNPJ    : string  read  FEsatSwCNPJ         write  FEsatSwCNPJ;
    property EsatSwAssinatura     : string   read  FEsatSwAssinatura         write  FEsatSwAssinatura;

    class var FInstance: TGlobal;
    class function GetInstance: TGlobal;
    procedure DestruirInstance();
    function TraduzirErro(Msg: string; DataSet: TObject): string;
    function valorPorExtenso(Vlr: Real): string;
    function MostraHora(): string;
    function MostraData(): string;
    function RetornaMesPorExtenso(Mes: Integer): string;
    function ValidarCampos(var Msg: string; pCampo, pValorCampo: string): Boolean;
    function VerificarCaracterEspecial(key: char): Boolean;
    function RemoveMascara(texto: string): string;
    function VerificarCaracterNumerais(key: char): Boolean;
    function VerificarCaracterCurrency(key: char): Boolean;
    function proximoID(PTabela: string; pMultiEmpresa: Boolean = True): Integer;
    function DeletarID(PTabela: string; pID: Integer; pMultiEmpresa: Boolean = True): Integer;
    procedure AtualizarSequencia(PTabela: String; PSequencia: Integer; pMultiEmpresa: Boolean);
    function RetornarCorpoSql(objeto: TObject; pUltimoWhere: Boolean = True): String;
    function ValidarDocumento(var Msg: string;TipoCampo,Complemento, Valor: string):boolean;
    function FormatarCampo(TipoCampo, ValorCampo: string):string;
    procedure AtualizaStatuProdutosLogin();
    function Logar(empresa, login, senha: string; var msg: string): Boolean;
    function AbrirLoginSistema(Sender: TComponent): boolean;
    procedure CarregarParametrosSistema(id_empresa, id_usuario: Integer);
    function RetornarLogoEmpresa: TJPEGImage;
    procedure CarregarPermissoesUsuario(pAcoes: TActionManager);
    function HabilitarFuncoesForm(pNomeAcao:String): TPermissao;
    function DataSQL(data: TDateTime): String;
    function MensagemAviso(const Msg: string; const Tempo: Cardinal): THintWindow;
    function Arredondar(Value: Extended; Decimals: integer): Extended;
    function RemovePalavra(origem: string; apagar: string): String;
    function EnviarEmail(Assunto, Corpo: String; Anexos, ListaDestinatarios: TStringList): Boolean;
    function EnviarEmail2(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
    procedure ConfigurarEnvioEmailRelatorios();
    function RetornaDataExtenso(data : TDate) : string;
    function IsNumerico(S : String) : Boolean;
    function FormataTelefone(sTelefone: String): String;
    function VersaoExe: String;
    function ZerosEsquerda(Texto:String; Quant:Integer): String;
    function ZerosDireita(Texto:String; Quant:Integer): String;
    function PreencherEspacoDireita(S: string; Ch: Char; Len: Integer): string;
    function PreencherEspacoEsquerda(S: string; Ch: Char; Len: Integer): string;
    procedure DuplicarQuery(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction);
    function getSerialHD(FDrive:String) :String;
    function getNomePC(): string;
    function getIPLocal(): string;
    function getImpressora: THandle;
    function getConexaoInternet(): Boolean;
    procedure EnviarComandoImpressora(pComando: string);
    function RetornaNumerosString(fField : String): String;
    function SubstituirCaracterEspecial(aTexto : string; aLimExt : boolean) : string;
    //funcao que retorno o código ASCII dos caracteres
    function AsciiToInt(Caracter: Char): Integer;
    function StringToHex(S: String): string;
    function HexToString(H: String): String;
    Function Criptografa(texto:string;chave:integer):String;
    Function DesCriptografa(texto:string;chave:integer):String;
    function ExcelParaStringGrid(pCaminho: String): TStringGrid;
    function RetornarMascaraTelefone(vTelefone: string): string;
    procedure JsonToDataset(var vDataset: TDataSet; pJSON: string);
    function RetornarCaixaArqIni(): string;
    function RetornarSerieCaixaArqIni(): string;
    function RetornarNomeImpressoraPadrao : string;

  private
    PermissoesUsuario: Array [0..500] of TPermissao;
  End;
  function MsgBoxUp(pMsg, pBotaoOK: String; pBotaoCancel: String = ''; pTamanhoFonte: Integer = 16): Integer;
  function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
  function getDate(): TDate;
  function getNow(): TDateTime;
  function PingIp(host : String): Boolean;
  procedure MudarImpressoraPadrao;
  procedure InitParametro(var vPar: TParametro);

  function KillTask(sFile: string): Boolean;
  procedure TrimAppMemorySize;
  function RetornarUFEmpresa(): string;

  procedure DestruirSplash();
  procedure ConstruiSplash(pMsg, pAcao: String; pProgressBar: Boolean = False);


implementation

{ TGlobal }

uses UDMBase, Wininet, ULogin,
  UClassLicencas, UClassFormulario, UMsgBoxUP, USplash;


function TGlobal.StringToHex(S: String): string;
var I: Integer;
begin
  Result:= '';
  for I := 1 to length (S) do
    Result:= Result+IntToHex(ord(S[i]),2);
end;

function TGlobal.SubstituirCaracterEspecial(aTexto : string; aLimExt : boolean) : string;
const
  //Lista de caracteres especiais
  xCarEsp: array[1..38] of String = ('á', 'à', 'ã', 'â', 'ä','Á', 'À', 'Ã', 'Â', 'Ä',
                                     'é', 'è','É', 'È','í', 'ì','Í', 'Ì',
                                     'ó', 'ò', 'ö','õ', 'ô','Ó', 'Ò', 'Ö', 'Õ', 'Ô',
                                     'ú', 'ù', 'ü','Ú','Ù', 'Ü','ç','Ç','ñ','Ñ');
  //Lista de caracteres para troca
  xCarTro: array[1..38] of String = ('a', 'a', 'a', 'a', 'a','A', 'A', 'A', 'A', 'A',
                                     'e', 'e','E', 'E','i', 'i','I', 'I',
                                     'o', 'o', 'o','o', 'o','O', 'O', 'O', 'O', 'O',
                                     'u', 'u', 'u','u','u', 'u','c','C','n', 'N');
  //Lista de Caracteres Extras
  xCarExt: array[1..48] of string = ('<','>','!','@','#','$','%','¨','&','*',
                                     '(',')','_','+','=','{','}','[',']','?',
                                     ';',':',',','|','*','"','~','^','´','`',
                                     '¨','æ','Æ','ø','£','Ø','ƒ','ª','º','¿',
                                     '®','½','¼','ß','µ','þ','ý','Ý');
var
  xTexto : string;
  i : Integer;
begin
   xTexto := aTexto;
   for i:=1 to 38 do
     xTexto := StringReplace(xTexto, xCarEsp[i], xCarTro[i], [rfreplaceall]);
   //De acordo com o parâmetro aLimExt, elimina caracteres extras.
   if (aLimExt) then
     for i:=1 to 48 do
       xTexto := StringReplace(xTexto, xCarExt[i], '', [rfreplaceall]);
   Result := xTexto;
end;

function TGlobal.AsciiToInt(Caracter: Char): Integer;
var
  i: Integer;
begin
  i := 32;
  while i < 255 do begin
    if Chr(i) = Caracter then
      Break;
    i := i + 1;
  end;
  Result := i;
end;

procedure TGlobal.AtualizarSequencia(PTabela: String; PSequencia: Integer; pMultiEmpresa: Boolean);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add(' update or insert into tb_sequencial(seq_empresa, seq_tabela, seq_sequencial) ');
    fdQuery.SQL.Add(' values (:seq_empresa, :seq_tabela, :seq_sequencial) ');
    fdQuery.SQL.Add(' matching (seq_empresa, seq_tabela) ');

    fdQuery.ParamByName('seq_sequencial').AsInteger := PSequencia;
    if (pMultiEmpresa) then
      fdQuery.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdQuery.ParamByName('seq_tabela').AsString := PTabela;
    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

//procedure CarregarImagem;
//var
//  vFoto   : TStream;
//  vImagem : TJPEGImage;
//begin
//  if (DMAtividade.fdqryTB_ATIVIDADEATV_FOTO.AsString = EmptyStr) then
//    exit;
//
//  vFoto := DMAtividade.fdqryTB_ATIVIDADE.CreateBlobStream(DMAtividade.fdqryTB_ATIVIDADEATV_FOTO, bmRead);
////  DMAtividade.fdqryTB_ATIVIDADEATV_FOTO.SaveToStream(vFoto);
//  //Criando a instância de TBitmap (pode ser JPG tb)
//  vImagem := TJPEGImage.Create;
//  //Carregando a imagem a partir do stream TStream
//  vImagem.LoadFromStream(vFoto);
//  //Exibindo a Imagem
//  imgProduto.Picture.Assign(vImagem);
//end;

procedure TGlobal.CarregarParametrosSistema(id_empresa, id_usuario: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmBase.fdtrnsBase;

    // USUÁRIO
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                     ');
    Query.SQL.Add('  tb_usuario.usu_id,                       ');
    Query.SQL.Add('  tb_usuario.usu_nome,                     ');
    Query.SQL.Add('  tb_usuario.usu_login,                    ');
    Query.SQL.Add('  tb_usuario.usu_senha,                    ');
    Query.SQL.Add('  tb_usuario.usu_administrador,            ');
    Query.SQL.Add('  tb_usuario.usu_dashboard,                ');
    Query.SQL.Add('  tb_usuario.usu_email_host,               ');
    Query.SQL.Add('  tb_usuario.usu_email_porta,              ');
    Query.SQL.Add('  tb_usuario.usu_email_login,              ');
    Query.SQL.Add('  tb_usuario.usu_email_nome,               ');
    Query.SQL.Add('  tb_usuario.usu_email_senha,              ');
    Query.SQL.Add('  tb_usuario.usu_email_assunto,            ');
    Query.SQL.Add('  tb_usuario.usu_email_ssl,                ');
    Query.SQL.Add('  tb_usuario.usu_email_tsl,                ');
    Query.SQL.Add('  tb_usuario.usu_email_confirma,           ');
    Query.SQL.Add('  tb_usuario.usu_email_thread,             ');
    Query.SQL.Add('  tb_usuario.usu_email_replay,             ');
    Query.SQL.Add('  tb_usuario.usu_email_replay_nome,        ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_vendedor, 0) as usu_vendedor,     ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_caixa, 0) as usu_caixa,           ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_impressora, 0) as usu_impressora, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_juntar_pedidos, ''S'') as usu_juntar_pedidos, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_pdv_salvar_venda, ''S'') as usu_pdv_salvar_venda, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_pdv_finalizar_venda, ''S'') as usu_pdv_finalizar_venda, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_tipo_desc_max, ''P'') as usu_tipo_desc_max, ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_desc_max, 0) as usu_desc_max, ');
    Query.SQL.Add('  tb_usuario.usu_nao_visualizar_custo      ');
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
    UsuCaixa         := Query.FieldByName('usu_caixa').AsInteger;
    UsuImpressora    := Query.FieldByName('usu_impressora').AsInteger;
    UsuAdministrador := Query.FieldByName('usu_administrador').AsString;
    UsuDashboard     := Query.FieldByName('usu_dashboard').AsString;
    UsuJuntarPedidos := Query.FieldByName('usu_juntar_pedidos').AsString;
    FUsuNaoVisualizarCusto := Query.FieldByName('usu_nao_visualizar_custo').AsString;
    UsuPdvSalvarVenda := Query.FieldByName('usu_pdv_salvar_venda').AsString;
    UsuPdvFinalizarVenda := Query.FieldByName('usu_pdv_finalizar_venda').AsString;
    UsuTipoDescMax  := Query.FieldByName('usu_tipo_desc_max').AsString;
    UsuDescMax      := Query.FieldByName('usu_desc_max').AsCurrency;

    FUsuEmailHost        := Query.FieldByName('usu_email_host').AsString;
    FUsuEmailPorta       := Query.FieldByName('usu_email_porta').AsString;
    FUsuEmailUsuario     := Query.FieldByName('usu_email_login').AsString;
    FUsuEmailNome        := Query.FieldByName('usu_email_nome').AsString;
    FUsuEmailSenha       := Query.FieldByName('usu_email_senha').AsString;
    FUsuEmailAssunto     := Query.FieldByName('usu_email_assunto').AsString;
    FUsuEmailSSL         := Query.FieldByName('usu_email_ssl').AsString;
    FUsuEmailTSL         := Query.FieldByName('usu_email_tsl').AsString;
    FUsuEmailConfirma    := Query.FieldByName('usu_email_confirma').AsString;
    FUsuEmailThread      := Query.FieldByName('usu_email_thread').AsString;
    FUsuEmailReplay      := Query.FieldByName('usu_email_replay').AsString;
    FUsuEmailReplayNome  := Query.FieldByName('usu_email_replay_nome').AsString;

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
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_replay,                                                        ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_email_replay_nome,                                                   ');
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
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_alterar_cod_produto,                                           ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_validar_plano_contas,                                          ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_validar_grupo_trib, ''N'')as empc_validar_grupo_trib, ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_rec_tipo_juros,                                                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_rec_tipo_multa,                                                ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_juros, 0) as empc_rec_juros,                      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_multa, 0) as empc_rec_multa,                      ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_aumento_tablet,                                                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_validar_dados_fiscais,                                         ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_validar_pessoa,                                                ');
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
    Query.SQL.Add('    tb_emp_conf_nfe.empn_tipo_carga_mdfe,                                                     ');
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
    Query.SQL.Add('   coalesce(tb_emp_conf_cadastros.empc_mostrar_estoque_emp, ''N'') as empc_mostrar_estoque_emp, ');
    Query.SQL.Add('   tb_empresa.emp_valor_salario,                                                             ');
    Query.SQL.Add('   tb_emp_contador.econ_cnpj,                                                                ');
    Query.SQL.Add('   tb_emp_contador.econ_nome,                                                                ');
    Query.SQL.Add('   tb_emp_contador.econ_aut_xml,                                                             ');
    Query.SQL.Add('   coalesce(tb_emp_contador.econ_dia_sintegra, 0) as econ_dia_sintegra,                      ');
    Query.SQL.Add('   coalesce(tb_emp_contador.econ_dia_sped, 0) as econ_dia_sped,                              ');
    Query.SQL.Add('   coalesce(tb_emp_contador.econ_dia_sped_piscofins, 0) as econ_dia_sped_piscofins,          ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_cnpj,                                                            ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_nome,                                                            ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_email,                                                           ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_telefone,                                                        ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_id_csrt,                                                         ');
    Query.SQL.Add('   tb_emp_resp_tecnico.emrt_csrt,                                                            ');
    Query.SQL.Add('   tb_emp_sat.esat_sw_cnpj,                                                                 ');
    Query.SQL.Add('   tb_emp_sat.esat_sw_assinatura,                                                           ');
    Query.SQL.Add('   tb_emp_sat.esat_emit_cnpj,                                                               ');
    Query.SQL.Add('   tb_emp_sat.esat_emit_ie,                                                                 ');
    Query.SQL.Add('   tb_emp_sat.esat_emit_im,                                                                 ');
    Query.SQL.Add('   tb_emp_sat.esat_reg_trib,                                                                ');
    Query.SQL.Add('   tb_emp_sat.esat_reg_issqn,                                                               ');
    Query.SQL.Add('   tb_emp_sat.esat_ind_rat_issqn                                                            ');
    Query.SQL.Add(' from tb_empresa                                                                              ');
    Query.SQL.Add('   left outer join tb_emp_sat on (tb_empresa.emp_id = tb_emp_sat.esat_empresa)               ');
    Query.SQL.Add('   left outer join tb_emp_conf_nfe on (tb_empresa.emp_id = tb_emp_conf_nfe.empn_empresa)      ');
    Query.SQL.Add('   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.cid_id)                    ');
    Query.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                     ');
    Query.SQL.Add('   left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id)                           ');
    Query.SQL.Add('   left outer join tb_emp_conf_cadastros on (tb_empresa.emp_id = tb_emp_conf_cadastros.empc_empresa) ');
    Query.SQL.Add('   left outer join tb_emp_resp_tecnico on (tb_empresa.emp_id = tb_emp_resp_tecnico.emrt_empresa)     ');
    Query.SQL.Add('   left outer join tb_emp_contador on (tb_empresa.emp_id = tb_emp_contador.econ_empresa)     ');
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
    EmpnEmailReplay               := Query.FieldByName('empn_email_replay').AsString;
    EmpnEmailReplayNome           := Query.FieldByName('empn_email_replay_nome').AsString;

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
    EmpcValidarDadosPessoa          := Query.FieldByName('empc_validar_pessoa').AsString;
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

    EmpcAlterarCodProduto           := Query.FieldByName('empc_alterar_cod_produto').AsString;
    EmpcValidarPlanoContas          := Query.FieldByName('empc_validar_plano_contas').AsString;
    EmpcValidarGrupoTrib            := Query.FieldByName('empc_validar_grupo_trib').AsString;
    EmpcRecTipoJuros                := Query.FieldByName('empc_rec_tipo_juros').AsString;
    EmpcRecTipoMulta                := Query.FieldByName('empc_rec_tipo_multa').AsString;
    EmpcRecJuros                    := Query.FieldByName('empc_rec_juros').AsCurrency;
    EmpcRecMulta                    := Query.FieldByName('empc_rec_multa').AsCurrency;

    EmpcWhatsupIp                   := Query.FieldByName('empc_whatsup_ip').AsString;
    EmpcWhatsupPorta                := Query.FieldByName('empc_whatsup_porta').AsString;

    EmpcMostrarEstoqueEmp           := Query.FieldByName('empc_mostrar_estoque_emp').AsString;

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
    EmpnTipoCargaMDFe               := Query.FieldByName('empn_tipo_carga_mdfe').AsInteger;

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

    EconNome                        := Query.FieldByName('econ_nome').AsString;
    EconCNPJ                        := Query.FieldByName('econ_cnpj').AsString;
    EconAutXml                      := Query.FieldByName('econ_aut_xml').AsString;
    EconDiaSintegra                 := Query.FieldByName('econ_dia_sintegra').AsInteger;
    EconDiaSped                     := Query.FieldByName('econ_dia_sped').AsInteger;
    EconDiaSpedPISCOFINS            := Query.FieldByName('econ_dia_sped_piscofins').AsInteger;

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

    EsatEmitCNPJ        := Query.FieldByName('esat_emit_cnpj').AsString;
    EsatEmitIE          := Query.FieldByName('esat_emit_ie').AsString;
    EsatEmitIM          := Query.FieldByName('esat_emit_im').AsString;
    EsatRegTrib         := Query.FieldByName('esat_reg_trib').AsInteger;
    EsatRegISSQN        := Query.FieldByName('esat_reg_issqn').AsInteger;
    EsatIndRatISSQN     := Query.FieldByName('esat_ind_rat_issqn').AsString;

    EsatSwCNPJ        := Query.FieldByName('esat_sw_cnpj').AsString;
    EsatSwASSINATURA  := Query.FieldByName('esat_sw_assinatura').AsString;

    OSGarantiaVencida := False;

    if (EmpCaminhoDocFiscais <> EmptyStr) then
      EmpCaminhoDocFiscais := TGlobal.GetInstance.EmpCaminhoDocFiscais + '\';

    ConfigurarEnvioEmailRelatorios;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TGlobal.CarregarPermissoesUsuario(pAcoes: TActionManager);
var
  Query: TFDQuery;
  i, j: Integer;
begin
  // Att Automaticamente tabela Formulario
  UClassFormulario.PreencherTabelaAcoes(pAcoes);
  // Se Usuario e Empresa forem igual a Zero não carrega Parametros Usuário
  // Usuário Config
  if (TGlobal.GetInstance.UsuarioConfig)then
  begin
     // Varre Action do sistema e habilita todas Ações
    for i := 0 to Pred(PAcoes.ActionCount) do
    begin
      if not((PAcoes.Actions[i].Name = 'act_Sis_Sair') or (PAcoes.Actions[i].Name = 'act_Sis_Logoff')) then
      begin
        TAction(PAcoes.Actions[i]).Visible := True;
        TAction(PAcoes.Actions[i]).Enabled := True;
      end;
    end;
    exit;
  end;
  // Usuário Administrador
  if (TGlobal.GetInstance.UsuAdministrador = 'S')then
  begin
     // Varre Action do sistema e habilita todas Ações
    for i := 0 to Pred(PAcoes.ActionCount) do
    begin
      if (PAcoes.Actions[i].Category = 'Configurações') then
      begin
        TAction(PAcoes.Actions[i]).Visible := False;
        TAction(PAcoes.Actions[i]).Enabled := False;
      end
      else
      if ((PAcoes.Actions[i].Name = 'act_Sis_Sair') or (PAcoes.Actions[i].Name = 'act_Sis_Logoff')  or (PAcoes.Actions[i].Name = 'act_Cad_Outros')) then
      begin
        TAction(PAcoes.Actions[i]).Visible := True;
        TAction(PAcoes.Actions[i]).Enabled := True;
      end
      else
      begin
        //  Alimenta Array PermissoesUsuario com dados para controlar acesso
        // aos botões de inclui, excluir e deletar registros
        TAction(PAcoes.Actions[i]).Visible := True;
        TAction(PAcoes.Actions[i]).Enabled := True;
        PermissoesUsuario[i].pNomeAcao    := PAcoes.Actions[i].Name;
        PermissoesUsuario[i].pCaptionAcao := PAcoes.Actions[i].Caption;
        PermissoesUsuario[i].pIncluir     := 'S';
        PermissoesUsuario[i].pExcluir     := 'S';
        PermissoesUsuario[i].pAlterar     := 'S';
        PermissoesUsuario[i].pCancelar    := 'S';
        PermissoesUsuario[i].pFiltrar     := 'S';
        PermissoesUsuario[i].pOpcoes      := 'S';
      end;
      Application.ProcessMessages;
    end;
    exit;
  end;

  Query := TFDQuery.Create(nil);
  try
    // Varre Action do sistema e desabilita todas Ações
    for i := 0 to Pred(PAcoes.ActionCount) do
    begin
      if (PAcoes.Actions[i].Category = 'Configurações') then
      begin
        TAction(PAcoes.Actions[i]).Visible := False;
        TAction(PAcoes.Actions[i]).Enabled := False;
      end
      else
      if not((PAcoes.Actions[i].Name = 'act_Sis_Sair') or (PAcoes.Actions[i].Name = 'act_Sis_Logoff')  or (PAcoes.Actions[i].Name = 'act_Cad_Outros')) then
      begin
        TAction(PAcoes.Actions[i]).Visible := false;
        TAction(PAcoes.Actions[i]).Enabled := false;
      end;
    end;
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.SQL.Add('select                                 ');
    Query.SQL.Add('    tb_usu_permissoes.uper_incluir,    ');
    Query.SQL.Add('    tb_usu_permissoes.uper_excluir,    ');
    Query.SQL.Add('    tb_usu_permissoes.uper_alterar,    ');
    Query.SQL.Add('    tb_usu_permissoes.uper_cancelar,   ');
    Query.SQL.Add('    tb_usu_permissoes.uper_filtrar,    ');
    Query.SQL.Add('    tb_usu_permissoes.uper_opcoes,     ');
    Query.SQL.Add('    tb_formulario.form_acao,           ');
    Query.SQL.Add('    tb_formulario.form_descricao,      ');
    Query.SQL.Add('    tb_formulario.form_id              ');
    Query.SQL.Add('from tb_usu_permissoes                 ');
    Query.SQL.Add('   left outer join tb_formulario on (tb_usu_permissoes.uper_formulario = tb_formulario.form_id) ');
    Query.SQL.Add('where                                     ');
    Query.SQL.Add('   (tb_usu_permissoes.uper_usuario = :uper_usuario) and     ');
    Query.SQL.Add('   (tb_usu_permissoes.uper_empresa = :uper_empresa) ');
    Query.ParamByName('uper_usuario').AsInteger := UsuId;
    Query.ParamByName('uper_empresa').AsInteger := EmpId;
    Query.Open;
    Query.First;
    j := 0;
    // Varre Query
    while (not (Query.Eof)) do
    begin
      //  Alimenta Array PermissoesUsuario com dados para controlar acesso
      // aos botões de inclui, excluir e deletar registros
      PermissoesUsuario[j].pNomeAcao    := Query.FieldByName('form_acao').AsString;
      PermissoesUsuario[j].pCaptionAcao := Query.FieldByName('form_descricao').AsString;
      PermissoesUsuario[j].pIncluir     := Query.FieldByName('uper_incluir').AsString;
      PermissoesUsuario[j].pExcluir     := Query.FieldByName('uper_excluir').AsString;
      PermissoesUsuario[j].pAlterar     := Query.FieldByName('uper_alterar').AsString;
      PermissoesUsuario[j].pCancelar    := Query.FieldByName('uper_cancelar').AsString;
      PermissoesUsuario[j].pFiltrar     := Query.FieldByName('uper_filtrar').AsString;
      PermissoesUsuario[j].pOpcoes      := Query.FieldByName('uper_opcoes').AsString;
      for i := 0 to Pred(PAcoes.ActionCount) do // Varre Action do sistema
      begin
        // Habilita a Action se ela estiver dentro da Query
        if TAction(PAcoes.Actions[i]).Name = PermissoesUsuario[j].pNomeAcao  then
        begin
          TAction(PAcoes.Actions[i]).Visible := True;
          TAction(PAcoes.Actions[i]).Enabled := True;
          break;
        end
      end;
      Inc(j);
      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TGlobal.ConfigurarEnvioEmailRelatorios;
begin
  DMBase.frxMailExport.SmtpHost       := TGlobal.GetInstance.EmpnEmailHost;
  DMBase.frxMailExport.SmtpPort       := StrToIntDef(TGlobal.GetInstance.EmpnEmailPorta, 0);
  DMBase.frxMailExport.Login          := TGlobal.GetInstance.EmpnEmailUsuario;
  DMBase.frxMailExport.Password       := TGlobal.GetInstance.EmpnEmailSenha;
  DMBase.frxMailExport.FromName       := TGlobal.GetInstance.EmpnEmailUsuario;
  DMBase.frxMailExport.FromMail       := TGlobal.GetInstance.EmpnEmailUsuario;
//  DMBase.frxMailExport.Subject        := TGlobal.GetInstance.EmpnEmailAssunto;
  DMBase.frxMailExport.ConfurmReading := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');
end;

function TGlobal.Criptografa(texto: string; chave: integer): String;
var
  cont:integer;
  retorno:string;
begin
  if (trim(texto)=EmptyStr) or (chave=0) then begin
    result:=texto;
  end else begin
    retorno:='';
    for cont:=1 to length(texto) do begin
      retorno:=retorno+chr(asciitoint(texto[cont])+chave);
    end;
    result:=StringToHex(retorno);
  end;
end;

function TGlobal.DataSQL(data: TDateTime): String;
begin
   Result := QuotedStr(FormatDateTime('MM/DD/YYYY', data));
end;


function TGlobal.DeletarID(PTabela: string; pID: Integer;
  pMultiEmpresa: Boolean): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_sequencial.seq_sequencial ');
    Query.SQL.Add('from tb_sequencial                  ');
    Query.SQL.Add('where (tb_sequencial.seq_tabela = :seq_tabela)');
    if (pMultiEmpresa) then
      Query.SQL.Add('and  (tb_sequencial.seq_empresa = :seq_empresa) ');

    Query.SQL.Add(' order by tb_sequencial.seq_sequencial desc ');
    if (pMultiEmpresa) then
      Query.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('seq_tabela').AsString := PTabela;
    Query.Open;
    if (Query.RecordCount > 0) and (Query.FieldByName('seq_sequencial').AsInteger = pID) then
    begin
      proximo_id := Query.FieldByName('seq_sequencial').AsInteger - 1;
      // Atualizar a sequencia
      TGlobal.GetInstance.AtualizarSequencia(PTabela, proximo_id, pMultiEmpresa);
    end;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function TGlobal.DesCriptografa(texto: string; chave: integer): String;
var
  cont:integer;
  retorno:string;
begin
  texto := HexToString(texto);
  if (trim(texto)=EmptyStr) or (chave=0) then begin
    result:=texto;
  end else begin
    retorno:='';
    for cont:=1 to length(texto) do begin
      retorno:=retorno+chr(asciitoint(texto[cont])-chave);
    end;
    result := retorno;
  end;
end;

procedure TGlobal.DestruirInstance;
begin
  FreeAndNil(FInstance);
end;

procedure TGlobal.DuplicarQuery(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction);
var
  NovaQuery: TFDQuery;
  i, j: integer;
begin
  NovaQuery := TFDQuery.Create(nil);
  try
    NovaQuery.Connection := DMBase.fdconBase;
    NovaQuery.Transaction := pTransacao;
    NovaQuery.Close;
    NovaQuery.SQL.Clear;
    NovaQuery.SQL.Text := pQuery.SQL.Text;
    NovaQuery.Open;
    NovaQuery.Insert;

    NovaQuery.FieldByName(pCampoID).AsInteger := pID;
    for i := 0 to NovaQuery.Fields.Count - 1 do
    begin
      if not(NovaQuery.Fields[i].FieldName = pCampoID) and not(NovaQuery.Fields[i].ReadOnly) and (Copy(NovaQuery.Fields[i].FieldName, 1, 5) <> 'CAMPO') then
        NovaQuery.Fields[i].Value := pQuery.FieldByName(NovaQuery.Fields[i].FieldName).Value;
    end;
    NovaQuery.Post;
  finally
    FreeAndNil(NovaQuery);
  end;
end;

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

class function TGlobal.GetInstance: TGlobal;
begin
  if not Assigned(FInstance) then
    Finstance := TGlobal.Create;
  Result := Finstance;
end;

function TGlobal.getIPLocal: string;
var
  IP: TIdIPWatch;
begin
  IP := TIdIPWatch.Create;
  try
    Result := IP.LocalIP;
  finally
    FreeAndNil(IP);
  end;
end;

function TGlobal.getNomePC: string;
var ipbuffer : string;
      nsize : dword;
begin
   nsize := 50;
   SetLength(ipbuffer,nsize);
   if GetComputerName(pchar(ipbuffer),nsize) then
      result := ipbuffer;
end;



function TGlobal.getConexaoInternet: Boolean;
begin
  Result :=  InternetCheckConnection('http://www.google.com/',  1,  0);
end;

function TGlobal.getImpressora: THandle;
var
    Device, Driver, Port: array[0..255] of Char;
    Mode: THandle;
begin
  Printer.GetPrinter(Device, Driver, Port, Mode);
  if not OpenPrinter(@Device, Result, nil) then
    RaiseLastWin32Error;
end;

procedure TGlobal.EnviarComandoImpressora(pComando: string);
var
  vBuffer: ansiString;
  vTexto : TextFile;
  Buffer: array of Char;
  Size: DWORD;
  H: THandle;
begin
  H := GetImpressora;
  try
    GetPrinter(H, 2, nil, 0, @Size);
    SetLength(Buffer, Size);
    try
      GetPrinter(H, 2, @Buffer[0], Size, @Size);

      if (pComando = 'G') then
      begin
        vBuffer := #27+#112 ;
      end
      else
      if (pComando = 'C') then
      begin
        vBuffer := #27+#109 ;
      end;

      AssignFile(vTexto, PPrinterInfo2(@Buffer[0])^.pPortName);
      Rewrite(vTexto);
      WriteLn(vTexto, vBuffer);
      WriteLn(vTexto);
      CloseFile(vTexto);

    finally
      Buffer := nil;
    end;
  finally
    ClosePrinter(H);
  end;
end;

function TGlobal.getSerialHD(FDrive: String): String;
Var
  Serial:DWord;
  DirLen,Flags: DWord;
  DLabel : Array[0..11] of Char;
begin
  Try
    GetVolumeInformation(PChar(FDrive+':\'),dLabel,12,@Serial,DirLen,Flags,nil,0);
    Result := IntTohex(Serial,8);
  Except Result :='';
  end;
end;

function TGlobal.HabilitarFuncoesForm(pNomeAcao: String): TPermissao;
var
  i: Integer;
begin
  //  Varre o Array PermissoesUsuario e retorna se no formulário que
  // correspondente a ação passada por parametro pode incluir, excluir ou alterar;
  for I := 0 to Pred(Length(TGlobal.GetInstance.PermissoesUsuario)) do
  begin
    if (TGlobal.GetInstance.PermissoesUsuario[i].pNomeAcao = pNomeAcao) then
    begin
      Result := TGlobal.GetInstance.PermissoesUsuario[i];
      Break;
    end;
  end;
end;

function TGlobal.HexToString(H: String): String;
var I: Integer;
begin
  Result:= '';
  for I := 1 to length (H) div 2 do
    Result:= Result+Char(StrToInt('$'+Copy(H,(I-1)*2+1,2)));
end;

function MsgBoxUp(pMsg, pBotaoOK: String; pBotaoCancel: String = ''; pTamanhoFonte: Integer = 16): Integer;
var
  vRetorno: Integer;
begin
  vRetorno := mrCancel;
  Application.CreateForm(TFrmMsgBoxUP, FrmMsgBoxUP);
  try
    FrmMsgBoxUP.lblMsg.Caption := pMsg;
    FrmMsgBoxUP.btnOk.Caption := pBotaoOK;
    FrmMsgBoxUP.lblMsg.Style.Font.Size := pTamanhoFonte;
    if (pBotaoCancel = EmptyStr) then
      FrmMsgBoxUP.btnCancelar.Visible := False
    else
      FrmMsgBoxUP.btnCancelar.Caption := pBotaoCancel;
    vRetorno := FrmMsgBoxUP.ShowModal;
  finally
    FreeAndNil(FrmMsgBoxUP);
    Result := vRetorno;
  end;
end;

function iif(Condicao: Boolean; RetornaTrue,
  RetornaFalse: Variant): Variant;
begin
  if (Condicao) then
    Result := RetornaTrue
  else
    Result := RetornaFalse;
end;

function TGlobal.MostraData: string;
var
  DtHoje: TDatetime;
  DiaSemana: integer;
  StrDiaSemana: string;
begin
  DtHoje := Date;
  DiaSemana := DayOfWeek(DtHoje);
  case DiaSemana of
    1: StrDiaSemana := 'Domingo';
    2: StrDiaSemana := 'Segunda-feira';
    3: StrDiaSemana := 'Terça-feira';
    4: StrDiaSemana := 'Quarta-feira';
    5: StrDiaSemana := 'Quinta-feira';
    6: StrDiaSemana := 'Sexta-feira';
    7: StrDiaSemana := 'Sábado';
  end;
  MostraData := StrDiaSemana + ' ' + DateToStr(DtHoje);
end;

function TGlobal.MostraHora: string;
begin
  MostraHora := TimeToStr(Time);
end;

function TGlobal.proximoID(PTabela: string; pMultiEmpresa: Boolean = True): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 coalesce(tb_sequencial.seq_sequencial, 0) as seq_sequencial ');
    Query.SQL.Add('from tb_sequencial                                                         ');
    Query.SQL.Add('where (tb_sequencial.seq_tabela = :seq_tabela)                             ');
    if (pMultiEmpresa) then
      Query.SQL.Add('and  (tb_sequencial.seq_empresa = :seq_empresa) ');
    Query.SQL.Add(' order by tb_sequencial.seq_sequencial desc ');
    if (pMultiEmpresa) then
      Query.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('seq_tabela').AsString := PTabela;
    Query.Open;
    if (Query.RecordCount > 0) then
      proximo_id := Query.FieldByName('seq_sequencial').AsInteger + 1;
    // Atualizar a sequencia
    TGlobal.GetInstance.AtualizarSequencia(PTabela, proximo_id, pMultiEmpresa);
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function TGlobal.RetornaMesPorExtenso(Mes: Integer): string;
var
  StrMes: string;
begin
  case Mes of
    1: StrMes := 'JANEIRO';
    2: StrMes := 'FEVEREIRO';
    3: StrMes := 'MARCO';
    4: StrMes := 'ABRIL';
    5: StrMes := 'MAIO';
    6: StrMes := 'JUNHO';
    7: StrMes := 'JULHO';
    8: StrMes := 'AGOSTO';
    9: StrMes := 'SETEMBRO';
    10: StrMes := 'OUTUBRO';
    11: StrMes := 'NOVEMBRO';
    12: StrMes := 'DEZEMBRO';
  end;
  Result := Trim(StrMes);
end;

function TGlobal.RetornaDataExtenso(data : TDate) : string;
var
  formatada: string;
begin
//  formatada := FormatDateTime('dddd, dd "de" mmmm "de" yyyy', data);
  formatada := FormatDateTime('dd "de" mmmm "de" yyyy', data);
  Result := formatada;
{Aqui a data será exibida em um formato semelhante à "sexta-feira, 22 de outubro de 2008", ou seja, o formato de data longa do Windows.

Para tirar o máximo proveito da função FormatDateTime(), é importante conhecer os caracteres de formatação permitidos na função. Veja:

c - Exibe a data usando o formato dado pela variável global ShortDateFormat, seguida pelas horas usando o formato dado pelo variável global LongTimeFormat. As horas não serão exibidas se o valor das horas indicarem meia-noite.

d - Exibe o dia como um número não precedido de zero (1-31).

dd - Exibe o dia como um número precedido de zero (01-31).

ddd - Exibe o dia como uma abreviação (Dom-Sáb) usando as strings fornecidas pela variável global ShortDayNames.

dddd - Exibe o dia com o nome completo (Domingo-Sábado) usando as strings dadas pela variável global LongDayNames.

ddddd - Exibe a data usando o formato dado pela variável global ShortDateFormat.

dddddd - Exibe a data usando o formato dado pela variável global LongDateFormat.

e - (Windows somente) - Exibe o ano na era/período atual como um número não precedido por zero (somente os locales Japanese, Korean e Taiwanese).

ee - (Windows somente) - Exibe o ano na era/período atual como um número precedido por zero (somente os locales Japanese, Korean e Taiwanese).

g - (Windows somente) - Exibe a era/período atual como uma abreviação (somente os locales Japanese e Taiwanese).

gg - (Windows somente) - Exibe a era/período atual com um nome completo (somente os locales Japanese e Taiwanese).

m - Exibe o mês como um número não precedido por zero (1-12). Se o especificador m seguir imediatamente um especificador h ou hh, os minutos, e não é mês, são exibidos.

mm - Exibe o mês como um número precedido por zero (01-12). Se o especificador m seguir imediatamente um especificador h ou hh, os minutos, e não é mês, são exibidos.

mmm - Exibe o mês como uma abreviação (Jan-Dez) usando as string dadas pela variável global ShortMonthNames.

mmmm - Exibe o mês com um nome completo (Janeiro-Dezembro) usando as strings dadas pela variável global LongMonthNames.

yy - Exibe o ano com dois dígitos (00-99).

yyyy - Exibe o ano com quatro dígitos (0000-9999).

h - Exibe a hora não precedida por zero (0-23).

hh - Exibe a hora precedida por zero (00-23).

n - Exibe os minutos não precedidos por zero (0-59).

nn - Exibe os minutos precedidos por zero (00-59).

s - Exibe os segundos não precedidos por zero (0-59).

ss - Exibe os segundos precedidos por zero (00-59).

z - Exibe os milisegundos não precedidos por zero (0-999).

zzz - Exibe os milisegundos precedidos por zero (000-999).

t - Exibe as horas usando o formato dado pela variável global ShortTimeFormat.

tt - Exibe as horas usando o formato dado pela variável global LongTimeFormat.

am/pm - Usa o relógio de 12 horas para os especificadores h ou h precedentes e exibe "am" para as horas antes do meio-dia e "pm" para as horas depois do meio-dia. O especificador am/pm pode ser em letras minúsculas, maiúsculas ou uma combinação destas.

a/p - Usa o relógio de 12 horas para os especificadores h ou h precedentes e exibe "a" para as horas antes do meio-dia e "p" para as horas depois do meio-dia. O especificador a/p pode ser em letras minúsculas, maiúsculas ou uma combinação destas.

ampm - Usa o relógio de 12 horas para os especificadores h ou hh e exibe o conteúdo da variável global TimeAMString para qualquer hora antes do meio-dia e o conteúdo de TimePMString para as horas depois do meio-dia.

/ - Exibe o caractere de separador de datas dado pela variável global DateSeparator.

: - Exibe o caractere de separador de horas dado pela variável global TimeSeparator.

'xx'/"xx" - Caracteres em aspas simples ou duplas não são formatados.}

end;

function TGlobal.RetornarCaixaArqIni: string;
var
  ArquivoINI: TIniFile;
  servidor, banco, vendorLib: String;
begin
  if (TGlobal.GetInstance.UsuCaixa > 0) then
  begin
    Result := IntToStr(TGlobal.GetInstance.UsuCaixa);
    exit;
  end;

  ArquivoINI := TIniFile.Create(DMBase.caminhoINI);
  try
    Result := ArquivoINI.ReadString('PDV', 'CAIXA', '');
  finally
    ArquivoINI.Free;
  end;
end;

// Quando pUltimoWhere True retorna sql até encontrar ultimo Where, qdo False retorna sql até encontrar primeiro Where
function TGlobal.RetornarCorpoSql(objeto: TObject; pUltimoWhere: Boolean = True): String;
var
	posicaoFinal: Integer;
	corpoSQL: String;
	sqlComponente, sqlReverso: String;
begin
  if(objeto.ClassName = 'TFDQuery')then
    sqlComponente := TFDQuery(objeto).SQL.Text;
	// -------------------------
	// RETORNANDO SQL INFORMADO
	// -------------------------
  if (pUltimoWhere) then
  begin
    posicaoFinal := 0;
    sqlReverso := ReverseString(sqlComponente);
    posicaoFinal := POS(ReverseString('WHERE'), UpperCase(sqlReverso));
    if (posicaoFinal <= 0) then
      posicaoFinal := POS(ReverseString('ORDER'), UpperCase(sqlReverso));

    corpoSQL := Copy(sqlReverso, posicaoFinal, Length(sqlReverso)) + ' ' ;
    corpoSql := Copy(ReverseString(corpoSql), 1, Length(corpoSql) - 5) + ' ' ;
  end
  else
  begin
    posicaoFinal := 0;
    posicaoFinal := POS('WHERE', UpperCase(sqlComponente)) - 1;
    if (posicaoFinal <= 0) then
      posicaoFinal := POS('ORDER', UpperCase(sqlComponente)) - 1;

    if (posicaoFinal <= 0) then
      posicaoFinal := length(sqlComponente);

    corpoSQL := Copy(sqlComponente, 1, posicaoFinal) + ' ' ;
  end;
//	posicaoFinal := POS('WHERE', UpperCase(sqlComponente)) - 1;
//  if (posicaoFinal <= 0) then
//    posicaoFinal := POS('ORDER', UpperCase(sqlComponente)) - 1;
//
//  if (posicaoFinal <= 0) then
//    posicaoFinal := length(sqlComponente);
//
//	corpoSQL := Copy(sqlComponente, 1, posicaoFinal) + ' ' ;
	Result   := (corpoSQL);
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
//var
//  vImpressora: TImpressora;
begin
//  if (TGlobal.GetInstance.UsuImpressora > 0) then
//  begin
//    vImpressora := UClassImpressoras.RetornaDadosImpressora(TGlobal.GetInstance.UsuImpressora);
//    try
//      if (vImpressora.ImpId > 0) and (vImpressora.ImpCaminho <> EmptyStr) then
//      begin
//        Result := vImpressora.ImpCaminho;
//        exit;
//      end;
//    finally
//      FreeAndNil(vImpressora);
//    end;
//  end;

  if (Printer.PrinterIndex > 0) then begin
    Result := Printer.Printers[Printer.PrinterIndex];
  end else begin
    Result := '';
  end;
end;

function TGlobal.RetornarSerieCaixaArqIni: string;
var
  ArquivoINI: TIniFile;
  servidor, banco, vendorLib: String;
begin
  ArquivoINI := TIniFile.Create(DMBase.caminhoINI);
  try
    Result := ArquivoINI.ReadString('PDV', 'SERIE', '');
  finally
    ArquivoINI.Free;
  end;
end;

function TGlobal.TraduzirErro(Msg: string; DataSet: TObject): string;
var
  { campo onde ocorreu o erro }
  Campo: string;
  { tabela onde ocorreu o erro }
  Tabela: string;
  { variável onde ficará armazenada as informações do campo do dataset }
  Field: TFieldDef;
  mensagemTraduzida: string;
begin
  { erro ainda não tratado }
  mensagemTraduzida := Msg;

  { violação de chave primária }
  if (Pos('violation of PRIMARY or UNIQUE KEY', Msg) > 0) then
  begin
    Campo := Copy(Msg, (Pos('constraint', Msg) + 12), ((Pos('on table', Msg) - 2) - (Pos('constraint', Msg) + 12)));
    Delete(Campo, Pos('"', Campo), 1);
    Delete(Campo, Pos('"', Campo), 1);
    Delete(Campo, Pos('UNQ_TB_', Campo), 7);
    Delete(Campo, Pos('PK_TB_', Campo), 6);
    mensagemTraduzida := Format('O registro não pode ser gravado, existe duplicidade na chave %s', [Campo]);
  end
  else
  { se o erro for de um campo NOT NULL com valor nulo }
  if (Pos('validation error for column', Msg) > 0) and (Pos('*** null ***', Msg) > 0) then
  begin
    { Pega o nome do campo na mensagem de erro }
    Campo := Copy(Msg, 29, Pos(',', Msg) - 29);
    { Localiza o campo nas definições do DataSet }
    Field := TDataSet(DataSet).FieldDefs.Find(Campo);
    { se o campo for localizado }
    if (Field <> nil) then
      mensagemTraduzida := Format('O registro não pode ser gravado, o campo ''%s'' precisa ter um valor', [TDataSet(DataSet).FieldByName(campo).DisplayName])
    { se o campo não foi encontrado }
    else
      mensagemTraduzida := Format('O registro não pode ser gravado, o campo ''%s'' precisa ter um valor', [Campo]);
  end
  else
  { se o erro for de violação de chave estrangeira }
  if (Pos('violation of FOREIGN KEY constraint', Msg) > 0) then
  begin
    Tabela := Copy(Msg, (Pos('on table', Msg) + 9), ((Pos('Foreign key', Msg) - 2) - (Pos('on table', Msg) + 9)));
    Delete(Tabela, Pos('TB_', Tabela), 3);
    Delete(Tabela, Pos('"', Tabela), 1);
    Delete(Tabela, Pos('"', Tabela), 1);
    mensagemTraduzida := Format('O registro possui ligação com %s, verifique!'  + #13#10 + Msg, [Tabela]);
  end
  else
  if (Pos('deadlock', LowerCase(Msg)) + Pos('pk_', LowerCase(Msg))) > 0 then
  begin
    mensagemTraduzida := Format('O registro possui não pode ser gravado pois está sendo alterado em outra estação!' + SLineBreak+ 'Verifique as estações e tente novamente.'  + #13#10 + Msg, [Tabela]);
  end;
//  Result := 'ATENÇÃO !!!' + #13#10 + #13#10 + mensagemTraduzida;
  Result := mensagemTraduzida;

end;

function TGlobal.ValidarCampos(var Msg: string; pCampo,
  pValorCampo: string): Boolean;
begin
  if (Trim(pValorCampo) = EmptyStr) then
  begin
    Msg := ' O campo obrigatório ' + pCampo + ' está em branco, verifique!';
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TGlobal.ValidarDocumento(var Msg: string; TipoCampo, Complemento,
  Valor: string): boolean;
begin
  DMBase.acbrvldrValidar.PermiteVazio := False;
  if (TipoCampo = 'CPF') then
    DMBase.acbrvldrValidar.TipoDocto := docCPF
  else
  if (TipoCampo = 'CNPJ') then
    DMBase.acbrvldrValidar.TipoDocto := docCNPJ
  else
  if (TipoCampo = 'CEP') then
  begin
    DMBase.acbrvldrValidar.PermiteVazio := True;
    DMBase.acbrvldrValidar.TipoDocto := docCEP;
  end
  else
  if (TipoCampo = 'IE') then
    DMBase.acbrvldrValidar.TipoDocto := docInscEst;
  DMBase.acbrvldrValidar.Complemento := Complemento;
  DMBase.acbrvldrValidar.Documento := Valor;
  if (not(DMBase.acbrvldrValidar.Validar)) then
  begin
    Msg := DMBase.acbrvldrValidar.MsgErro;
    Result := False;
    Exit;
  end;
  Result := true;
  Exit;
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

function TGlobal.VerificarCaracterCurrency(key: char): Boolean;
Const
  numeros = '0123456789,';//caracteres numerais
begin
  inherited;
  if (Pos(key,numeros) <> 0) or (key = '''') or (key = #8) Then
  begin
    result := true;
  end
  else
    result := false;
end;

function TGlobal.VerificarCaracterEspecial(key: char): Boolean;
Const
  especiais = '¹²³º¢¬§¤Ö╔!@#$%Å▓×▓ŸÐ─├Ä█¨&*+=?*"~^´`¨âÂàÀãÃéÉêÊèÈíÍîÎìÌæÆôòûùø£ØƒáÁóúñÑªº¿®½¼ÓßÔÒõÕµþÚÛÙýÝçÇ';//caracteres especiais que sql não aceita
begin
  inherited;
  if (Pos(key,especiais) <> 0) or (key = '''') Then
  begin
    result := true;
  end
  else
    result := false;
end;

function TGlobal.RemoveMascara(texto: string): string;
{Função que serve para nao aceitar caracteres especiais tipo .-(),;/}
const
  Remove = '.-(),;/& ';
var
  x: Integer;
begin
  result := '';
  for x := 1 to Length(texto) do
  if Pos(texto[x], Remove) <> 0 then

  else
    result := result + texto[x];
end;

function TGlobal.RemovePalavra(origem: string; apagar: string): String;
var
  InicioPalavra, TamanhoPalavra : Integer;
begin
  InicioPalavra := pos(apagar,origem);
  TamanhoPalavra := length(apagar);
  if InicioPalavra > 0 then
  Delete(origem,InicioPalavra,TamanhoPalavra);
  Result := origem;
end;

function TGlobal.VerificarCaracterNumerais(key: char): Boolean;
Const
  numeros = '0123456789';//caracteres numerais
begin
  inherited;
  if (Pos(key,numeros) <> 0) or (key = '''') or (key = #8) Then
  begin
    result := true;
  end
  else
    result := false;
end;

// Atualizar status de todos os produtos - USADO AO ABRIR O SISTEMA
procedure TGlobal.AtualizaStatuProdutosLogin();
var
  StoredProc: TFDStoredProc;
begin
  StoredProc := TFDStoredProc.Create(nil);
  try
    StoredProc.Connection := DMBase.fdconBase;
    StoredProc.Transaction := DMBase.fdtrnsBase;
    StoredProc.StoredProcName := 'SP_ATUALIZAR_PRODUTOS';
    StoredProc.Prepare;
    StoredProc.ExecProc;
    StoredProc.Close;
    // Comitar
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(StoredProc);
  end;
end;

function TGlobal.Logar(empresa, login, senha: string; var msg: string): Boolean;
var
  logou: Boolean;
  vEmpresa, vUsuario: Integer;
//  vDataUltLogin: TUsuarioLogin;
  Query: TFDQuery;
  senhaconfig, senhaUp, vAdm: string;
  Dia, Mes, Ano : Word;
  TelaBina, TelaWhatsUP : HWND;
begin
  logou := False;
  vEmpresa := 0;
  vUsuario := 0;

  DecodeDate(getDate, Ano, Mes, Dia);
  ano := StrToInt(FormatDateTime('yy', getDate));
  senhaconfig := IntToStr(Dia * Mes * Ano * 18);
  senhaUp := 'UP++' + IntToStr(Dia);
  if ((Login = 'CONFIG') and (Senha = senhaconfig)) then
  begin
    TGlobal.GetInstance.UsuarioConfig := True;
    logou := True;
    Result := Logou;
    Exit;
  end;

  if (Trim(empresa) = '') then
  begin
    msg := ' EMPRESA NÃO INFORMADA ';
    Result := logou;
    Exit;
  end;

  if (Trim(login) = '') then
  begin
    msg := ' USUÁRIO NÃO INFORMADO ';
    Result := logou;
    Exit;
  end;

  if (Trim(senha) = '') then
  begin
    msg := ' SENHA NÃO INFORMADA ';
    Result := logou;
    Exit;
  end;

  // VERIFICAR SE EXISTE A EMPRESA
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_empresa.emp_id, tb_empresa.emp_fantasia ');
    Query.SQL.Add('from tb_empresa ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_empresa.emp_fantasia = :empresa) ');
    Query.ParamByName('empresa').AsString := empresa;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vEmpresa := Query.FieldByName('emp_id').AsInteger;
    end
    else
    begin
      msg := ' EMPRESA NÃO ENCONTRADA ';
      Result := logou;
      Exit;
    end;

    if ((login = 'UP') and (senha = senhaUp)) then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select first 1 tb_usuario.usu_id ');
      Query.SQL.Add('from tb_usuario ');
      Query.SQL.Add('where ');
      Query.SQL.Add('  tb_usuario.usu_administrador = ''S'' ');
      Query.Open;
      if (not(Query.RecordCount > 0)) then
      begin
        Msg := ' USUÁRIO NÃO ENCONTRADO';
        Result := logou;
        exit;
      end
      else
      begin
        vUsuario := Query.FieldByName('usu_id').AsInteger;
        vAdm := 'S';
      end;
    end
    else
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select tb_usuario.usu_login ');
      Query.SQL.Add('from tb_usuario ');
      Query.SQL.Add('where ');
      Query.SQL.Add('  tb_usuario.USU_STATUS = ''A'' and  tb_usuario.usu_login = :usu_login ');
      Query.ParamByName('usu_login').AsString := login;
      Query.Open;
      if (not(Query.RecordCount > 0)) then
      begin
        Msg := ' USUÁRIO NÃO ENCONTRADO';
        Result := logou;
        exit;
      end;

      // Verificar a senha do usuário
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select tb_usuario.usu_id, ');
      Query.SQL.Add('      tb_usuario.usu_administrador ');
      Query.SQL.Add('from tb_usuario ');
      Query.SQL.Add('where  ');
      Query.SQL.Add('  (tb_usuario.USU_STATUS = ''A'') and ');
      Query.SQL.Add('  (tb_usuario.usu_login = :usu_login) and ');
      Query.SQL.Add('  (tb_usuario.usu_senha = :usu_senha) ');
      Query.ParamByName('usu_login').AsString := login;
      Query.ParamByName('usu_senha').AsString := senha;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        vUsuario := Query.FieldByName('usu_id').AsInteger;
        vAdm := Query.FieldByName('usu_administrador').AsString;
      end
      else
      begin
        Msg := ' SENHA NÃO CONFERE ';
        Result := logou;
        exit;
      end;
    end;


  // Verificar se usuário tem acesso à empresa se ele não for Administrador

    if (vAdm <> 'S') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select count(tb_usu_permissoes.uper_empresa) permissao from tb_usu_permissoes ');
      Query.SQL.Add('where ');
      Query.SQL.Add('  (tb_usu_permissoes.uper_empresa = :uper_empresa)  and ');
      Query.SQL.Add('  (tb_usu_permissoes.uper_usuario = :uper_usuario) ');
      Query.ParamByName('uper_empresa').AsInteger := vEmpresa;
      Query.ParamByName('uper_usuario').AsInteger := vUsuario;
      Query.Open;
      if (Query.FieldByName('permissao').AsInteger = 0) then
      begin
        msg := ' USUÁRIO NÃO TEM PERMISSÃO PARA ACESSAR EMPRESA';
        result := logou;
        Exit;
      end;
    end;

    TGlobal.GetInstance.UsuarioConfig := False;
    logou := True;

  finally
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
    FreeAndNil(Query);
  end;

  // CARREGAR PARÂMETROS DO SISTEMA
  TGlobal.GetInstance.CarregarParametrosSistema(vEmpresa, vUsuario);
  // Atualizar status de todos os produtos
  TGlobal.GetInstance.AtualizaStatuProdutosLogin;

  // Incluir registro controle de Login
  UsulID := TGlobal.GetInstance.proximoID('TB_USU_LOGIN');
//  UClassUsuario.IncluirUsuarioLogin(UsulID);

  if (DMBase.UpBina = 'S') and (FileExists(ExtractFilePath(Application.ExeName) + 'UPBina.exe')) then
  begin
    TelaBina := FindWindow(Nil,pchar('Integração Bina'));
    if TelaBina = 0 then
      ShellExecute(0,'open',pchar(ExtractFilePath(Application.ExeName) + 'UPBina.exe'),nil,nil,sw_show);
  end;

  if (DMBase.WhatsUP = 'S') and (FileExists(ExtractFilePath(Application.ExeName) + 'WhatsUp.exe')) then
  begin
    TelaWhatsUP := FindWindow(Nil,pchar('Envia Mensagem WhatsUP'));
    if TelaWhatsUP = 0 then
      ShellExecute(0,'open',pchar(ExtractFilePath(Application.ExeName) + 'WhatsUp.exe'),nil,nil,sw_show);
  end;

  Result := logou;
end;

function TGlobal.MensagemAviso(const Msg: string; const Tempo: Cardinal): THintWindow;
var
  R: TRect;
  X: integer;
  Hint: THintWindow;
begin
  Hint := THintWindow.Create(Application);
  with  Hint  do
  begin
    { Calcula o retângulo }
    R := CalcHintRect(Screen.Width, Msg, nil);
    { Centraliza horizontalmente }
    X := R.Right - R.Left + 1;
    R.Left := (Screen.Width - X) div 2;
    R.Right := R.Left + X;
    { Centraliza verticalmente }
    X := R.Bottom - R.Top + 1;
    R.Top := (Screen.Height - X) div 2;
    R.Bottom := R.Top + X;
    { Mostra }
    ActivateHint(R, Msg);
    Update;
    { Aguarda }
    Sleep(Tempo);
  end;
  Result := Hint;
end;

function TGlobal.AbrirLoginSistema(Sender: TComponent): boolean;
var
  vParametroEmpresa: TParametro;
  vMensagem: string;
begin
  Result := False;
  // Atualizar Atualizações
//  UClassControleVersao.AtualizarScript;
  // Verificar Versão se não estiver atualizado abre controle de versões
//  if (UClassControleVersao.VerificarAtualizacaoPendente) then
//  begin
//    Application.CreateForm(TFrmControleVersao, FrmControleVersao);
//    try
//      FrmControleVersao.ShowModal;
//    finally
//      FreeAndNil(FrmControleVersao);
//    end;
//  end;


  try
    Application.CreateForm(TFrmLogin, FrmLogin);
    try
      if (FrmLogin.ShowModal = mrOk) then
      begin
        if not(TGlobal.GetInstance.UsuarioConfig) then
        begin
          // Se a Empresa Logada não possuir CNPJ/CPF Abre o Cadastro de Empresa para atualizar os dados
          if (TGlobal.GetInstance.EmpCnpj = EmptyStr) then
          begin
            MessageDlg('É necessário registrar empresa no retaguarda para utilizar o sistema.', mtInformation, [mbOk], 0);
            try
              vParametroEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
//              FrmManEmpresa := TFrmManEmpresa.Create(Sender, 'A', vParametroEmpresa);
//              if not(FrmManEmpresa.ShowModal = mrOk) then
//                exit;
            finally
//              FreeAndNil(FrmManEmpresa);
            end;
          end;

          vMensagem := EmptyStr;
          // Se passar na validação Grava Serial
          if not(TGlobal.GetInstance.UsuarioConfig) and (TLicenca.ValidarLicenca(vMensagem)) then
          begin
            if (vMensagem <> EmptyStr) then
              MessageDlg(vMensagem, mtInformation, [mbOk], 0);
          end
          else
          begin
            raise Exception.Create(vMensagem);
          end;
        end;
        Result := True;
      end;
    finally
      FreeAndNil(FrmLogin);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtError,[mbOk],0);
      Result := False;
      exit;
    end;
  end;
end;

function TGlobal.Arredondar(Value: Extended; Decimals: integer): Extended;
var
  Factor, Fraction: Extended;
begin
  Factor := IntPower(10, Decimals);
  { A conversão para string e depois para float evita erros de arredondamentos indesejáveis.}
  Value := StrToFloat(FloatToStr(Value * Factor));
  Result := Int(Value);
  Fraction := Frac(Value);
  if Fraction >= 0.5 then
    Result := Result + 1
  else if Fraction <= -0.5 then
    Result := Result - 1;
  Result := Result / Factor;
end;

function TGlobal.EnviarEmail(Assunto, Corpo: String; Anexos, ListaDestinatarios: TStringList): Boolean;
var
  i: Integer;
begin
  Result := False;
  DMBase.ACBrMail.Clear;
  if (Trim(TGlobal.GetInstance.UsuEmailHost) <> EmptyStr) then
  begin
    DMBase.ACBrMail.Host     := TGlobal.GetInstance.UsuEmailHost;                         //'smtp.gmail.com';
    DMBase.ACBrMail.Port     := TGlobal.GetInstance.UsuEmailPorta;                        //'465';
    DMBase.ACBrMail.Username := TGlobal.GetInstance.UsuEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMBase.ACBrMail.Password := TGlobal.GetInstance.UsuEmailSenha;                        //'PARMA123';
    DMBase.ACBrMail.From     := TGlobal.GetInstance.UsuEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMBase.ACBrMail.SetSSL   := (TGlobal.GetInstance.UsuEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMBase.ACBrMail.SetTLS   := (TGlobal.GetInstance.UsuEmailTSL = 'S');                  //True; // Auto TLS
    DMBase.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.UsuEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMBase.ACBrMail.UseThread := (TGlobal.GetInstance.UsuEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMBase.ACBrMail.FromName := TGlobal.GetInstance.UsuEmailNome;
  end
  else
  begin
    DMBase.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
    DMBase.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
    DMBase.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMBase.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
    DMBase.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMBase.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMBase.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
    DMBase.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMBase.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMBase.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
  end;

  DMBase.ACBrMail.Subject := Assunto;
  DMBase.ACBrMail.AltBody.Text := Corpo;
  DMBase.ACBrMail.Body.Text := Corpo;

  if (TGlobal.GetInstance.UsuEmailReplay <> EmptyStr) then
    DMBase.ACBrMail.AddReplyTo(TGlobal.GetInstance.UsuEmailReplay, TGlobal.GetInstance.UsuEmailReplayNome)
  else
  if (TGlobal.GetInstance.EmpnEmailReplay <> EmptyStr) then
    DMBase.ACBrMail.AddReplyTo(TGlobal.GetInstance.EmpnEmailReplay, TGlobal.GetInstance.EmpnEmailReplayNome);


  for i := 0 to ListaDestinatarios.Count -1 do
  begin
    DMBase.ACBrMail.AddAddress(ListaDestinatarios[i]);
  end;

  // Anexos
  if Assigned(Anexos) then
  begin
    for i := 0 to Anexos.Count - 1 do
    begin
      DMBase.ACBrMail.AddAttachment(Anexos[i]);
    end;
  end;
  DMBase.ACBrMail.Send(false);
  Result := True;
end;

function TGlobal.EnviarEmail2(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
Var
  i: integer;
  SMTP: TIdSMTP;
  Msg: TIdMessage;
  SSL: TIdSSLIOHandlerSocketOpenSSL;
begin
  Result := False;
  SMTP:= TIdSMTP.Create(nil);
  SSL := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  Msg := TIdMessage.Create(nil);
  try
    // Configurando componentes de envio
    SMTP.Host      := Host;
    SMTP.IOHandler := SSL;
    SMTP.Username  := Email;
    SMTP.Password  := Senha;
    SMTP.Port      := Porta;
    SMTP.UseTLS    := utUseImplicitTLS;
    SMTP.AuthType  := satDefault;
    SMTP.ConnectTimeout := Timeout;
    SMTP.ReadTimeout   := 10000;
    SSL.SSLOptions.Method := sslvSSLv3;
    SSL.SSLOptions.Mode   := sslmClient;
    Msg.From.Name := TGlobal.GetInstance.EmpFantasia;
    Msg.From.Address := Email;
    // Assunto da Msg
    Msg.Subject := Assunto;
    // Destinatários
    Msg.Recipients.Clear;
    for i := 0 to ListaDestinatarios.Count - 1 do
    begin
      Msg.Recipients.Add;
      Msg.Recipients.Items[Msg.Recipients.Count - 1].Address := ListaDestinatarios[i];
    end;
    // Anexos
    for i := 0 to Anexos.Count - 1 do
    begin
      TIdAttachmentFile.Create(msg.MessageParts,Anexos[i]);
    end;
    // Counteúdo
    Msg.Body.Text := Corpo;
   // Conectando e enviando
    SMTP.Connect;
    SMTP.Authenticate;
    if SMTP.Connected then
    begin
      SMTP.Send(Msg);
      SMTP.Disconnect;
      Result := True;
    end;
  finally
    // Destruindo Variaveis
    FreeAndNil(SMTP);
    FreeAndNil(SSL);
    FreeAndNil(Msg);
  end;

end;

function TGlobal.ExcelParaStringGrid(pCaminho: String): TStringGrid;
const
   xlCellTypeLastCell = $0000000B;
var
   XLSAplicacao, AbaXLS: OLEVariant;
   RangeMatrix: Variant;
   x, y, k, r: Integer;
   xStringGrid: TStringGrid;
begin
  // Cria Excel- OLE Object
  XLSAplicacao := CreateOleObject('Excel.Application');
  XStringGrid := TStringGrid.Create(nil);
  try
  // Esconde Excel
    XLSAplicacao.Visible := False;
    // Abre o Workbook
    XLSAplicacao.Workbooks.Open(pCaminho);

    {Selecione aqui a aba que você deseja abrir primeiro - 1,2,3,4....}
    XLSAplicacao.WorkSheets[1].Activate;
    {Selecione aqui a aba que você deseja ativar - começando sempre no 1 (1,2,3,4) }
    AbaXLS := XLSAplicacao.Workbooks[ExtractFileName(pCaminho)].WorkSheets[1];

    AbaXLS.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;
    // Pegar o número da última linha
    x := XLSAplicacao.ActiveCell.Row;
    // Pegar o número da última coluna
    y := XLSAplicacao.ActiveCell.Column;
    // Seta xStringGrid linha e coluna
    XStringGrid.RowCount := x;
    XStringGrid.ColCount := y;
    // Associaca a variant WorkSheet com a variant do Delphi
    RangeMatrix := XLSAplicacao.Range['A1', XLSAplicacao.Cells.Item[x, y]].Value;
    // Cria o loop para listar os registros no TStringGrid
    k := 1;
    repeat
       for r := 1 to y do
       begin
          XStringGrid.Cells[(r - 1), (k - 1)] := RangeMatrix[k, r];
       end;
       Inc(k, 1);
    until k > x;
    RangeMatrix := Unassigned;
    Result := XStringGrid;
  finally
    // Fecha o Microsoft Excel
    if not VarIsEmpty(XLSAplicacao) then
    begin
      XLSAplicacao.Quit;
      XLSAplicacao := Unassigned;
      AbaXLS := Unassigned;
    end;
  end;
end;

function TGlobal.IsNumerico(S : String) : Boolean;
begin
  Result := True;
  try
    StrToFloat(S);
  except
    Result := False;
  end;
end;

procedure TGlobal.JsonToDataset(var vDataset: TDataSet; pJSON: string);
var
  JObj: TJSONArray;
  vConv : TCustomJSONDataSetAdapter;
begin
  if (pJSON = EmptyStr) then
  begin
    Exit;
  end;

  JObj := TJSONObject.ParseJSONValue(pJSON) as TJSONArray;
  vConv := TCustomJSONDataSetAdapter.Create(Nil);

  try
    vConv.Dataset := vDataset;
    vConv.UpdateDataSet(JObj);
  finally
    vConv.Free;
    JObj.Free;
  end;
end;

function TGlobal.FormataTelefone(sTelefone: String): String;
//Formata o numero do telefone passado como parametro de acordo
//com o tamanho da string
// Nilcemar Ferreira - Out/2011
var
  vTelefone: string;
  vTamanho: Integer;
begin
  vTelefone  := Trim(sTelefone);
  vTamanho   := Length(vTelefone);

  case vTamanho of
    8: //Ex: 37212121
      begin
        Result:= Copy(vTelefone,1,4)+'-'+Copy(vTelefone,5,4);
      end;
    10: //Ex: 3237212121 = (32)3721-2121
      begin
        Result:= '('+Copy(vTelefone,1,2)+')'+Copy(vTelefone,3,4)+'-'+Copy(vTelefone,7,4);
      end;
    11: //Ex: 13237212121 = +1(32)3721-2121
      begin
        Result:= '+'+Copy(vTelefone,1,1)+'('+Copy(vTelefone,2,2)+')'+Copy(vTelefone,4,4)+'-'+Copy(vTelefone,8,4);
      end;
    12: //Ex: 553237212121 = +55(32)3721-2121
      begin
        Result:= '+'+Copy(vTelefone,1,2)+'('+Copy(vTelefone,3,2)+')'+Copy(vTelefone,5,4)+'-'+Copy(vTelefone,9,4);
      end;
    else
      Result:= vTelefone;
  end;
end;

function TGlobal.VersaoExe: String;
type
  PFFI = ^vs_FixedFileInfo;
var
  F : PFFI;
  Handle : Dword;
  Len : Longint;
  Data : Pchar;
  Buffer : Pointer;
  Tamanho : Dword;
  Parquivo: Pchar;
  Arquivo : String;
begin
  Arquivo := Application.ExeName;
  Parquivo := StrAlloc(Length(Arquivo) + 1);
  StrPcopy(Parquivo, Arquivo);
  Len := GetFileVersionInfoSize(Parquivo, Handle);
  Result := '';
  if Len > 0 then
  begin
    Data:=StrAlloc(Len+1);
    if GetFileVersionInfo(Parquivo,Handle,Len,Data) then
    begin
      VerQueryValue(Data, '\',Buffer,Tamanho);
      F := PFFI(Buffer);
      Result := Format('%d.%d.%d.%d',
      [HiWord(F^.dwFileVersionMs),
      LoWord(F^.dwFileVersionMs),
      HiWord(F^.dwFileVersionLs),
      Loword(F^.dwFileVersionLs)]
      );
    end;
    StrDispose(Data);
  end;
  StrDispose(Parquivo);
end;

//função que irá formatar com zeros a esquerda.
function TGlobal.ZerosEsquerda(Texto:String ; Quant:Integer): String;
var
  I, Tamanho : Integer;
  Auxiliar: string;
begin
  Auxiliar := '';
  Tamanho := Length(Texto);
  for I := Tamanho to (Quant - 1) do
    Auxiliar := Auxiliar +'0';
  Result := Auxiliar + Texto;
end;

//função que irá formatar com zeros a direita.
function TGlobal.ZerosDireita(Texto:String ; Quant:Integer): String;
var
  I, Tamanho : Integer; Auxiliar: string;
begin
  Auxiliar := '';
  Tamanho := Length(Texto);
  for I := Tamanho to (Quant - 1) do
    Auxiliar := Auxiliar +'0';
  Result := Texto + Auxiliar;
end;

//função que acrescenta espaço a direita da string
function TGlobal.PreencherEspacoDireita(S: string; Ch: Char; Len: Integer): string;
var   RestLen: Integer;
begin   Result  := S;
  RestLen := Len - Length(s);
  if RestLen < 1 then Exit;
  Result := S + StringOfChar(Ch, RestLen);
end;

//função que acrescenta espaço a esquerda da string
function TGlobal.PreencherEspacoEsquerda(S: string; Ch: Char; Len: Integer): string;
var   RestLen: Integer;
begin   Result  := S;
  RestLen := Len - Length(s);
  if RestLen < 1 then Exit;
  Result := StringOfChar(Ch, RestLen) + S;
end;

function getDate(): TDate;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  DMBase.fdwcrsrBase.ScreenCursor := gcrNone;
  try

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select current_date from rdb$database ');
    Query.Open;
    Result := Query.FieldByName('current_date').AsDateTime;
    Query.Close;
  finally
    DMBase.fdwcrsrBase.ScreenCursor := gcrSQLWait;
    FreeAndNil(Query);
  end;
end;

function getNow(): TDateTime;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    DMBase.fdwcrsrBase.ScreenCursor := gcrNone;
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select current_timestamp from rdb$database ');
    Query.Open;
    Result := Query.FieldByName('current_timestamp').AsDateTime;
    Query.Close;
    DMBase.fdwcrsrBase.ScreenCursor := gcrSQLWait;
  finally
    FreeAndNil(Query);
  end;
end;

function PingIp(host : String): Boolean;
var
  ICMP: TIdICMPClient;
begin
  try
    ICMP := TIdICMPClient.Create(nil);
    with ICMP do
    begin
      PacketSize := 32;
      Host := host;
      ReceiveTimeout := 500;
      Ping;
    end;
    result := (ICMP.ReplyStatus.BytesReceived > 0);
  finally
    ICMP.Free;
  end
end;

function TGlobal.RetornaNumerosString(fField : String): String;
var
  I : Byte;
begin
   Result := '';
   for I := 1 To Length(fField) do
       if fField [I] In ['0'..'9'] Then
            Result := Result + fField [I];
end;

//function PreencherEspacoVazio(Descricao: String; NumEsp: Integer): String;
//var
//  I : Integer;
//  Esp: String;
//begin
//  Esp := StringOfChar(' ', NumEsp);
//  Result := '';
//  for I := 1 to Length(Descricao) do
//    Result := Result + Descricao[I] + Esp;
//end;

procedure MudarImpressoraPadrao;
begin
  //DMBase.dlgPntSetPrinter.Execute();
end;

procedure InitParametro(var vPar: TParametro);
begin
  vPar.pInteger01 := 0;
  vPar.pInteger02 := 0;
  vPar.pInteger03 := 0;
  vPar.pInteger04 := 0;
  vPar.pInteger05 := 0;
  vPar.pInteger06 := 0;
  vPar.pInteger07 := 0;
  vPar.pInteger08 := 0;
  vPar.pInteger09 := 0;

  vPar.pString01 := EmptyStr;
  vPar.pString02 := EmptyStr;
  vPar.pString03 := EmptyStr;
  vPar.pString04 := EmptyStr;
  vPar.pString05 := EmptyStr;
  vPar.pString06 := EmptyStr;
  vPar.pString07 := EmptyStr;
  vPar.pString08 := EmptyStr;
  vPar.pString09 := EmptyStr;

  vPar.pCurrency01 := 0;
  vPar.pCurrency02 := 0;
  vPar.pCurrency03 := 0;
  vPar.pCurrency04 := 0;
  vPar.pCurrency05 := 0;

  vPar.pData01 := 0;
  vPar.pData02 := 0;
  vPar.pData03 := 0;
  vPar.pData04 := 0;
  vPar.pData05 := 0;

  vPar.pBoolean01 := False;
  vPar.pBoolean02 := False;
  vPar.pBoolean03 := False;
  vPar.pBoolean04 := False;
  vPar.pBoolean05 := False;

  vPar.pAction := EmptyStr;

end;
function KillTask(sFile: string): Boolean;
var
  verSystem: TOSVersionInfo;
  hdlSnap,hdlProcess: THandle;
  bPath,bLoop: Bool;
  peEntry: TProcessEntry32;
  arrPid: Array [0..1023] of DWORD;
  iC: DWord;
  k,iCount: Integer;
  arrModul: Array [0..299] of Char;
  hdlModul: HMODULE;
begin
  Result := False;
  TrimAppMemorySize;
  TerminateProcess(OpenProcess(PROCESS_TERMINATE,False, GetCurrentProcessID), 0);

  Result := True;
//  if ExtractFileName(sFile)=sFile then
//    bPath:=false
//  else
//    bPath:=true;
//  verSystem.dwOSVersionInfoSize:=SizeOf(TOSVersionInfo);
//  GetVersionEx(verSystem);
//  if verSystem.dwPlatformId=VER_PLATFORM_WIN32_WINDOWS then
//  begin
//    hdlSnap:=CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
//    peEntry.dwSize:=Sizeof(peEntry);
//    bLoop:=Process32First(hdlSnap,peEntry);
//    while integer(bLoop)<>0 do
//    begin
//      if bPath then
//      begin
//        if CompareText(peEntry.szExeFile,sFile) = 0 then
//        begin
//          TerminateProcess(OpenProcess(PROCESS_TERMINATE,false,peEntry.th32ProcessID), 0);
//          Result := True;
//        end;
//      end
//      else
//      begin
//        if CompareText(ExtractFileName(peEntry.szExeFile),sFile) = 0 then
//        begin
//          TerminateProcess(OpenProcess(PROCESS_TERMINATE,false,peEntry.th32ProcessID), 0);
//          Result := True;
//        end;
//      end;
//      bLoop := Process32Next(hdlSnap,peEntry);
//    end;
//    CloseHandle(hdlSnap);
//  end
//  else
//    if verSystem.dwPlatformId=VER_PLATFORM_WIN32_NT then
//    begin
//      EnumProcesses(@arrPid,SizeOf(arrPid),iC);
//      iCount := iC div SizeOf(DWORD);
//      for k := 0 to Pred(iCount) do
//      begin
//        hdlProcess:=OpenProcess(PROCESS_QUERY_INFORMATION or PROCESS_VM_READ,false,arrPid [k]);
//        if (hdlProcess<>0) then
//        begin
//          EnumProcessModules(hdlProcess,@hdlModul,SizeOf(hdlModul),iC);
//          GetModuleFilenameEx(hdlProcess,hdlModul,arrModul,SizeOf(arrModul));
//          if bPath then
//          begin
//            if CompareText(arrModul,sFile) = 0 then
//            begin
//              TerminateProcess(OpenProcess(PROCESS_TERMINATE or PROCESS_QUERY_INFORMATION,False,arrPid [k]), 0);
//              Result := True;
//            end;
//          end
//          else
//          begin
//            if CompareText(ExtractFileName(arrModul),sFile) = 0 then
//            begin
//              TerminateProcess(OpenProcess(PROCESS_TERMINATE or PROCESS_QUERY_INFORMATION,False,arrPid [k]), 0);
//              Result := True;
//            end;
//          end;
//          CloseHandle(hdlProcess);
//        end;
//      end;
//    end;
end;

procedure TrimAppMemorySize;
var
  MainHandle : THandle;
begin
try
  MainHandle := OpenProcess(PROCESS_ALL_ACCESS, false, GetCurrentProcessID) ;
  SetProcessWorkingSetSize(MainHandle, $FFFFFFFF, $FFFFFFFF) ;
  CloseHandle(MainHandle) ;
except
end;
  Application.ProcessMessages;
end;
//const
//  PROCESS_TERMINATE = $0001;
//var
//  ContinueLoop: BOOL;
//  FSnapshotHandle: THandle;
//  FProcessEntry32: TProcessEntry32;
//begin
//  Result := 0;
//  FSnapshotHandle := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
//  FProcessEntry32.dwSize := SizeOf(FProcessEntry32);
//  ContinueLoop := Process32First(FSnapshotHandle, FProcessEntry32);
//  while Integer(ContinueLoop) <> 0 do
//  begin
//    if ((UpperCase(ExtractFileName(FProcessEntry32.szExeFile)) =
//      UpperCase(ExeFileName)) or (UpperCase(FProcessEntry32.szExeFile) =
//      UpperCase(ExeFileName))) then
//      Result := Integer(TerminateProcess(
//                        OpenProcess(PROCESS_TERMINATE,
//                                    BOOL(0),
//                                    FProcessEntry32.th32ProcessID),
//                                    0));
//     ContinueLoop := Process32Next(FSnapshotHandle, FProcessEntry32);
//  end;
//  CloseHandle(FSnapshotHandle);
//end;

function RetornarUFEmpresa(): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select first 1                                ');
    Query.SQL.Add('     coalesce(tb_estado.est_sigla, '''') as uf    ');
    Query.SQL.Add(' from tb_empresa                                                         ');
    Query.SQL.Add(' left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.cid_id) ');
    Query.SQL.Add(' left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)  ');
    Query.SQL.Add(' where                                                                   ');
    Query.SQL.Add('    (                                                                    ');
    Query.SQL.Add('       (tb_empresa.emp_status = ''A'')                                   ');
    Query.SQL.Add('    )                                                                    ');
    Query.SQL.Add('    order by tb_empresa.emp_id                                           ');
    Query.Open;
    Result    := Query.FieldByName('uf').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure DestruirSplash();
begin
  FrmSplash.Hide;
  FrmSplash.Close;
  FrmSplash.Release;
  FreeAndNil(FrmSplash);
end;

procedure ConstruiSplash(pMsg, pAcao: String; pProgressBar: Boolean = False);
begin
  if Assigned(FrmSplash) then
    DestruirSplash;

  FrmSplash := TFrmSplash.Create(nil, pMsg, pAcao, pProgressBar);
end;

end.
