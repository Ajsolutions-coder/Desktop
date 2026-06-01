unit UClassGlobal;

interface

uses
  DB, SysUtils, Math, Messages,
  System.Types, System.Classes, System.JSON, System.Character,
  System.IniFiles, System.Variants, System.SyncObjs,
  DateUtils, StrUtils,
  Winapi.WinInet, Winapi.Windows, ShellAPI, MMSystem,
  TLHelp32, PsAPI,
  Vcl.Controls, Vcl.Forms, Vcl.Grids, Vcl.Imaging.Jpeg,
  Dialogs, Printers, WinSpool,
  ActnMan, ActnList,
  FireDAC.Comp.Client, FireDAC.Comp.UI,
  FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.UI.Intf, FireDAC.FMXUI.Wait, FireDAC.VCLUI.Wait,
  ACBrValidador, ACBRMail,
  IdHTTP, IdFTP, IdSMTP, IdMessage,
  IdIOHandlerSocket, IdIOHandlerStack,
  IdSSL, IdSSLOpenSSL,
  IdExplicitTLSClientServerBase,
  IdIPWatch, IdICMPClient,
  IdAttachmentFile,
  REST.Response.Adapter,
  ClientClassesUnit1, ComObj, blcksock,
  cxTextEdit, CxGridDBTableView,
  Soap.EncdDecd;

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
    pInteger10: Integer;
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
    pXML: string;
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
    pBoolean01: Boolean;
    pBoolean02: Boolean;
    pBoolean03: Boolean;
    pBoolean04: Boolean;
    pBoolean05: Boolean;
    pTransacao: TFDTransaction;

    class operator Initialize(out Dest: TParametro);
  end;

  TPermissao = record
    pNomeAcao: string;
    pCaptionAcao: string;
    pIncluir: string;
    pExcluir: string;
    pAlterar: string;
    pCancelar: string;
    pFiltrar: string;
    pOpcoes: string;
  end;

  TEspecieMoeda = record
    EspMoeda : String;
    EspValor : Currency;
  End;

  TEmailIds = record
    Emails: String;
    whatsapp: String;
    Nome: String;
    Ids: String;
  End;

  TListaEmails = array of TEmailIds;

  TGlobal = Class
  Protected
    FUsuId                     : Integer;
    FUsuNome                   : string;
    FUsuLogin                  : string;
    FUsuSenha                  : string;
    FUsuAuditor                : string;
    FUsuSistema                : string;
    FUsuVerCusto               : string;
    FUsuFinalizarOrcamento     : string;
    FUsuVerCustoPreVenda       : string;
    FUsuFiltrarFinanceiro      : string;
    FUsuFiltrarOrcamento       : string;
    FUsuPrivilegioAdm          : string;
    FUsuProdAcabado            : string;
    FUsuMatPrima               : string;
    FUsuEmbalagem              : string;
    FUsuUsoConsumo             : string;
    FUsuBalanco                : string;
    FUsuServico                : string;
    FUsuSimularTablet          : string;
    FUsuVendedor               : Integer;
    FUsuSetorMov               : Integer;
    FUsuPreVendaF6             : string;
    FUsuPreVendaCancItem       : string;
    FPreVendaSelVarios         : string;

    FEmpId                     : Integer;
    FEmpTipoEmpresa            : string;
    FEmpRazao_social           : string;
    FEmpFantasia               : string;
    FEmpCnpj                   : string;
    FEmpCrt                    : Integer;
    FEmpCrtSN                  : Integer;
    FEmpIe                     : string;
    FEmpInscMunicipal          : string;
    FEmpIeST                   : string;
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
    FEmpCPFResponsavel         : string;
    FEmpDt_instituicao         : TDate;
    FEmpObservacao             : string;
    FEmpCaminhoDocFiscais      : string;
    FEmpGerar61R               : string;
    FEmpGerarCST_CSON          : string;
    FCidNome                   : string;
    FCidCodigoMunicipio        : string;
    FEstSigla                  : string;
    FEmpnGeralFormaEmissao     : integer;
    FEmpnDtHrCont              : TDateTime;
    FEmpnMotivoCont            : string;
    FEmpnGeralLogo             : string;
    FEmpnGeralSalvarResposta   : string;
    FEmpnGeralArquivosResposta : string;
    FEmpnGeralArquivosSchema   : string;
    FEmpnCertificadoCaminho    : string;
    FEmpnCertificadoSerial     : string;
    FEmpnCertificadoSenha      : string;
    FEmpnCertificadoTimeOut    : integer;
    FEmpnCertificadoSSLLib      : integer;
    FEmpnCertificadoSSLCryptLib : integer;
    FEmpnCertificadoSSLHttpLib  : integer;
    FEmpnCertificadoSSLXmlSignLib : integer;
    FEmpnWsUf                  : string;
    FEmpnWsAmbiente            : integer;
    FEmpnWsProxyHost           : string;
    FEmpnWsProxyPorta          : string;
    FEmpnWsProxyUsuario        : string;
    FEmpnWsProxySenha          : string;
    FEmpnWsSSLType             : string;
    FEmpnNFePreview            : string;
    FEmpnNFeEscolherImpressora : string;
    FEmpnNFeNrVias             : integer;
    FUsuarioSistema            : Boolean;
    FDemo                      : Boolean;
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
    FEmpnSerieNFe              : Integer;
    FEmpnNFeImpressoraPadrao   : string;
    FEmpnVersaoNFCe            : string;
    FEmpnVersaoQRCode          : string;
    FEmpnVersaoNFe             : string;

    FEmpSkin                   : string;
    FEmpnVenderEstNegNFe       : string;
    FEmpValidarLicenca         : string;
    FHoraAbertura              : TTime;
    FHoraFechamento            : TTime;
    FHoraIntervalo             : Integer;
    FEmpMostrarAgenda          : string;
    FEmpMostrarDashBoard       : string;
    FEmpCNAE                   : string;

    FEmpcHerda                  : string;
    FEmpcHerdaCliente           : string;
    FEmpcHerdaProduto           : string;
    FEmpcHerdaVendedor          : string;
    FEmpcEmpresaHerda           : integer;
    FEmpcHerdaTransportador     : string;
    FEmpcHerdaFornecedor        : string;
    FEmpcHerdaFormaPagto        : string;
    FEmpcHerdaTabela            : string;
    FEmpcAumentoTablet          : Currency;
    FEmpcRecCaixa               : Integer;
    FEmpcRecJuros               : Currency;
    FEmpcRecMulta               : Currency;
    FEmpcPagCaixa               : Integer;
    FEmpcEstoqueLoja            : String;
    FEmpcEstoqueDeposito        : String;
    FEmpcValidarDadosFiscais    : String;
    FEmpcInformarCodProduto     : String;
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
    FEmpcCaixaPadrao            : Integer;
    FEmpcValidarCaixa           : String;
    FEmpcCaminhoFotosProd       : String;
    FEmpcObrigarPlanoContas     : String;
    FEmpcTipoPlanoContas        : String;
    FEmpcExcluirICMSBC          : String;
    FEmpcDescICMSCustoMedio     : String;
    FEmpcUsarPrecoPrazoProduto  : String;
    FEmpcUsaRet                 : String;
    FEmpcInicioRet              : TDate;
    FEmpcBasePrecoRet           : TDate;
    FEmpcQualPrecoRet           : string;

    FEmpcRecPlanoContas         : Integer;
    FEmpcPagPlanoContas         : Integer;
    FEmpcContaEstLoja           : Integer;
    FEmpcContaEstDep            : Integer;
    FEmpcContaCustoLoja         : Integer;
    FEmpcContaCustoDep          : Integer;
    FEmpcContaMoraJuros         : Integer;
    FEmpcContaChequeRec         : Integer;
    FEmpcContaCreditoCli        : Integer;
    FEmpcContaMoraJurosPg       : Integer;
    FEmpcContaChequeEmit        : Integer;
    FEmpcContaCreditoForn       : Integer;
    FEmpcContaDescRec           : Integer;
    FEmpcContaDescConcedido     : Integer;
    FEmpcContaResiduoRec        : Integer;
    FEmpcContaResiduoPag        : Integer;
    FEmpcContaDespBancaria      : Integer;
    FEmpcSaldoExeAnt            : integer;
    FEmpcCliForUnificados       : String;
    FEmpcSemiJoiaAtacado        : Currency;
    FEmpcSemiJoiaVarejo         : Currency;
    FEmpcSemiJoiaShopping       : Currency;

    FEmpcExpEmpresa             : integer;
    FEmpcExpCliente             : integer;
    FEmpcExpNatOper             : integer;
    FEmpcExpVendedor            : integer;
    FEmpcExpConferente          : integer;
    FEmpcBuscaCEP               : integer;

    FEmpcExpEmpAntiga           : string;  //Minas Rio
    FEmpcExpEmpNova             : string;  //Minas R

    FEmpnGeralFormaEmissaoMDFe     : Integer;
    FEmpnMotivoContMDFe            : string;
    FEmpnGeralSalvarRespostaMDFe   : string;
    FEmpnGeralArquivosRespostaMDFe : string;
    FEmpnModeloMDFe                : Integer;
    FEmpnSerieMDFe                 : Integer;
    FEmpnRNTRCMDFe                 : String;
    FEmpnCIOTMDFe                  : String;
    FEmpnTipoEmitenteMDFe          : Integer;
    FEmpnTipoCargaMDFe             : Integer;
    FEmpnCaminhoLOGMDFe            : string;
    FEmpnCaminhoMDFe               : string;
    FEmpnCaminhoCancMDFe           : string;
    FEmpnCaminhoMDEMDFe            : string;
    FEmpnCaminhoEVENTOMDFe         : string;
    FEmpnCaminhoPDFMDFe            : string;
    FEmpnCaminhoENCMDFe            : string;
    FEmpnICMSPartilhaUfDest        : Currency;
    FEmpnCamposFatObrig            : string;
    FEmpnGerarTagRepasseICMS        : string;

    FEmpnGeralFormaEmissaoCTe     : Integer;
    FEmpnMotivoContCTe            : string;
    FEmpnGeralSalvarRespostaCTe   : string;
    FEmpnGeralArquivosRespostaCTe : string;
    FEmpnModeloCTe                : Integer;
    FEmpnSerieCTe                 : Integer;
    FEmpnCaminhoLOGCTe            : string;
    FEmpnCaminhoCTe               : string;
    FEmpnCaminhoInuCTe            : string;
    FEmpnCaminhoCancCTe           : string;
    FEmpnCaminhoEVENTOCTe         : string;
    FEmpnCaminhoPDFCTe            : string;

    FEmpnWsUfNFCe                  : string;
    FEmpnWsAmbienteNFCe            : integer;
    FEmpnWsSSLTypeNFCe             : string;
    FEmpnIdCSCNFCe                 : string;
    FEmpnCSCNFCe                   : string;
    FEmpnGeralFormaEmissaoNFCe     : Integer;
    FEmpnMotivoContNFCe            : string;
    FEmpnGeralSalvarRespostaNFCe   : string;
    FEmpnGeralArquivosRespostaNFCe : string;
    FEmpnModeloNFCe                : Integer;
    FEmpnCaminhoLOGNFCe            : string;
    FEmpnCaminhoNFCe               : string;
    FEmpnCaminhoCancNFCe           : string;
    FEmpnCaminhoMDENFCe            : string;
    FEmpnCaminhoEVENTONFCe         : string;
    FEmpnCaminhoPDFNFCe            : string;
    FEmpnCaminhoENCNFCe            : string;
    FEmpnNFCePreview               : string;
    FEmpnNFCeSetup                 : string;
    FEmpnCamposFatObrigNFCe        : string;
    FEmpnCodNatOperNFCe            : integer;
    FEmpNFCeSerie                  : Integer;
    FEmpnCalcPisCofinsNFCe         : string;
    FEmpnPisCofinsPadraoNFCe       : string;
    FEmpnAssincronoSincrono        : string;
    FEmpnMensagemRodapeDanfe       : string;
    FEmpnAssincronoSincronoNFe     : string;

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

    FEmpSerial                  : string;
    FStatusLicenca              : string;
    FValidadeLicenca            : TDate;
    FUsulID                     : integer; // Variavel que recebe ID do Login do usuário - importante para finalizar login
    FEmpVersaoIBPT              : string;  // Variavel que recebe a versão do IBPT

    FEmpnValidadeCertificado    : TDate;

    FEmpcMarkupMin              : Currency;
    FEmpcMarkupMax              : Currency;
    FEmpVlrSalarioMinimo        : Currency;

    //Impressora pos printer
    FImpModeloPosPrinter        : Integer;
    FImpPadroPosPrinter         : string;

    //Valor Saque TEF
    FEmpVlrSaqueTEF             : Currency;

    //Contador
    FEmpNomeContador            : string;
    FEmpCpfContador             : string;
    FEmpAutXMLContador          : string;
    FEmpEMailContador           : string;

    FEmrtIdCSRT        : Integer;
    FEmrtCSRT          : string;
    FEmrtCNPJ          : string;
    FEmrtNome          : string;
    FEmrtEmail         : string;
    FEmrtTelefone      : string;

    FEmpRevendaLicenca : Integer;

    FBoletoPagFacil    : string;
    FClassificaoIPI    : string;

    FEmpiMendesAtivo: string;
    FEmpiMendesCNPJ: string;
    FEmpiMendesLOGIN: string;
    FEmpiMendesSENHA: string;
    FEmpiMendesAMBIENTE: Integer;
    FEmpiRegimeEspecial: string;
    FEmpiTotRegConsulta: Integer;
    FEmpiMendesTpRegNormal: string;
    FEmpiMendesReducaoBcICMS: string;

    FPrincipalAltura  : Integer;
    FPrincipalLargura  : Integer;

    FEmpLogo: TStream;
    FUsuImpressora: Integer;
    FUsuAdministrador: string;

    FEmpcWhatsUpIp: string;
    FEmpcWhatsUpPorta: string;
    FEmpcWhatsUpPasta: string;
    FEmpcWhatsUpTipo: string;

    FUsuEmailHost: string;
    FUsuEmailPorta: string;
    FUsuEmailUsuario: string;
    FUsuEmailSenha: string;
    FUsuEmailNome: string;
    FUsuEmailAssunto: string;
    FUsuEmailSSL: string;
    FUsuEmailTSL: string;
    FUsuEmailConfirma: string;
    FUsuEmailThread: string;
    FUsuEmailReplay: string;
    FUsuEmailReplayNome: string;
    FEmpnFunrural : currency;

    FvTirarNFCe : Boolean;
    FvIdOrigemNFCe: integer;
    FTokenHubDev: String;

    FUsuarioConfig: Boolean;

    FPodeAbrirEXE: string;
    FTipoMenu: integer;

    FEmpcRecCarenciaDias: integer;

    FEmpnNrViasNfse: Integer;
    FEmpnDialogNfse: string;
    FEmpnPreviewNfse: string;
    FEmpnWsFraseNfse: string;
    FEmpnWsSenhaNfse: string;
    FEmpnWsUsuarioNfse: string;
    FEmpnPrefeituraLogo: string;
    FEmpnPrefeituraNfse: string;
    FEmpnArqIniNfse: string;
    FEmpnArqReportFfse: string;
    FEmpnArqSchemaNfse: string;
    FEmpnSalvarRespostaNfse: string;
    FEmpnArquivoRespostaNfse: string;

    FEmpnTipoNFSe: string;
    FEmpnTipoEnvio: string;
    FEmpnWSChaveAutNFSe: string;
    FEmpnWSChaveAcessoNFSe: string;

    FEmpnCaminhoLOGNFSe: string;
    FEmpnCaminhoPDFNFSe: string;

    FEmpnDestacarValorISS: string;
    FEmpnReformaTributariaNFSE: string;
    FEmpnReformaTributaria: string;

  Published
    property UsuId                 : Integer read FUsuId            write FUsuId            ;
    property UsuNome               : string read FUsuNome           write FUsuNome          ;
    property UsuLogin              : string read FUsuLogin          write FUsuLogin         ;
    property UsuSenha              : string read FUsuSenha          write FUsuSenha         ;
    property UsuVerCusto           : string read FUsuVerCusto            write FUsuVerCusto;
    property UsuFinalizarOrcamento : string read FUsuFinalizarOrcamento  write FUsuFinalizarOrcamento;
    property UsuVerCustoPreVenda   : string read FUsuVerCustoPreVenda    write FUsuVerCustoPreVenda;
    property UsuFiltrarFinanceiro  : string read FUsuFiltrarFinanceiro   write FUsuFiltrarFinanceiro;
    property UsuFiltrarOrcamento   : string read FUsuFiltrarOrcamento    write FUsuFiltrarOrcamento;
    property UsuAuditor            : string read FUsuAuditor        write FUsuAuditor       ;
    property UsuSistema            : string read FUsuSistema        write FUsuSistema       ;
    property UsuPrivilegioAdm      : string read FUsuPrivilegioAdm  write FUsuPrivilegioAdm ;

    property UsuProdAcabado        : string read  FUsuProdAcabado   write  FUsuProdAcabado  ;
    property UsuMatPrima           : string read  FUsuMatPrima      write  FUsuMatPrima     ;
    property UsuEmbalagem          : string read  FUsuEmbalagem     write  FUsuEmbalagem    ;
    property UsuUsoConsumo         : string read  FUsuUsoConsumo    write  FUsuUsoConsumo   ;
    property UsuBalanco            : string read  FUsuBalanco       write  FUsuBalanco      ;
    property UsuServico            : string read  FUsuServico       write  FUsuServico      ;
    property UsuSimularTablet      : string read FUsuSimularTablet         write FUsuSimularTablet    ;
    property UsuVendedor           : Integer read FUsuVendedor             write FUsuVendedor    ;
    property UsuSetorMov           : Integer read FUsuSetorMov             write FUsuSetorMov    ;

    property UsuPreVendaF6         : string read FUsuPreVendaF6            write FUsuPreVendaF6;
    property UsuPreVendaCancItem   : string read FUsuPreVendaCancItem      write FUsuPreVendaCancItem;
    property UsuPreVendaSelVarios  : string read FPreVendaSelVarios        write FPreVendaSelVarios;

    property EmpId                 : Integer read FEmpId            write FEmpId            ;
    property EmpTipoEmpresa        : string read FEmpTipoEmpresa    write FEmpTipoEmpresa   ;
    property EmpRazao_social       : string read FEmpRazao_social   write FEmpRazao_social  ;
    property EmpFantasia           : string read FEmpFantasia       write FEmpFantasia      ;
    property EmpCnpj               : string read FEmpCnpj           write FEmpCnpj          ;
    property EmpCrt                : integer read FEmpCrt           write FEmpCrt           ;
    property EmpCrtSN              : Integer read FEmpCrtSN         write FEmpCrtSN         ;
    property EmpIe                 : string read FEmpIe             write FEmpIe            ;
    property EmpIeST               : string read FEmpIeST           write FEmpIeST          ;
    property EmpInscMunicipal      : string read FEmpInscMunicipal  write FEmpInscMunicipal ;
    property EmpEndereco           : string read FEmpEndereco       write FEmpEndereco      ;
    property EmpComplemento        : string read FEmpComplemento    write FEmpComplemento   ;
    property EmpNumero             : string read FEmpNumero         write FEmpNumero        ;
    property EmpBairro             : string read FEmpBairro         write FEmpBairro        ;
    property EmpCidade             : Integer read FEmpCidade        write FEmpCidade        ;
    property EmpCep                : string read FEmpCep            write FEmpCep           ;
    property EmpTelefone           : string read FEmpTelefone       write FEmpTelefone      ;
    property EmpFax                : string read FEmpFax            write FEmpFax           ;
    property EmpCelular            : string read FEmpCelular        write FEmpCelular       ;
    property EmpEmail              : string read FEmpEmail          write FEmpEmail         ;
    property EmpContato            : string read FEmpContato        write FEmpContato       ;
    property EmpCPFResponsavel     : string read FEmpCPFResponsavel write FEmpCPFResponsavel ;
    property EmpDt_instituicao     : TDate read FEmpDt_instituicao  write FEmpDt_instituicao;
    property EmpObservacao         : string read FEmpObservacao     write FEmpObservacao    ;
    property EmpCaminhoDocFiscais  : string read FEmpCaminhoDocFiscais     write FEmpCaminhoDocFiscais    ;
    property EmpGerar61R           : string read FEmpGerar61R              write FEmpGerar61R ;
    property EmpGerarCST_CSON      : string read FEmpGerarCST_CSON         write FEmpGerarCST_CSON ;
    property CidNome               : string read FCidNome                  write FCidNome   ;
    property CidCodigoMunicipio    : string read FCidCodigoMunicipio       write FCidCodigoMunicipio ;
    property EstSigla              : string read FEstSigla                 write FEstSigla        ;
    property UsuarioSistema        : Boolean read FUsuarioSistema          write FUsuarioSistema ;
    property Demo                  : Boolean read FDemo                    write FDemo;
    property EmpSkin               : string read FEmpSkin                  write FEmpSkin    ;
    property EmpValidarLicenca     : string read FEmpValidarLicenca        write FEmpValidarLicenca    ;
    property EmpHrAbertura         : TTime read FHoraAbertura        write FHoraAbertura ;
    property EmpHrFechamento       : TTime read FHoraFechamento      write FHoraFechamento ;
    property EmpHrIntervalo        : Integer read FHoraIntervalo      write FHoraIntervalo ;
    property EmpMostrarAgenda      : string read FEmpMostrarAgenda      write FEmpMostrarAgenda ;
    property EmpMostrarDashBoard   : string read FEmpMostrarDashBoard      write FEmpMostrarDashBoard ;
    property EmpCNAE               : string read FEmpCNAE                  write FEmpCNAE;

    property EmpSerial             : string read FEmpSerial         write FEmpSerial    ;
    property StatusLicenca         : string read FStatusLicenca        write FStatusLicenca ;
    property ValidadeLicenca       : TDate read FValidadeLicenca        write FValidadeLicenca ;

    property EmpnGeralFormaEmissao     : integer read FEmpnGeralFormaEmissao     write FEmpnGeralFormaEmissao     ;
    property EmpnDtHrCont              : TDateTime read FEmpnDtHrCont            write FEmpnDtHrCont     ;
    property EmpnMotivoCont            : String read FEmpnMotivoCont             write FEmpnMotivoCont     ;
    property EmpnGeralLogo             : string read FEmpnGeralLogo              write FEmpnGeralLogo             ;
    property EmpnGeralSalvarResposta   : string read FEmpnGeralSalvarResposta    write FEmpnGeralSalvarResposta   ;
    property EmpnGeralArquivosResposta : string read FEmpnGeralArquivosResposta  write FEmpnGeralArquivosResposta ;
    property EmpnGeralArquivosSchema   : string read FEmpnGeralArquivosSchema    write FEmpnGeralArquivosSchema   ;
    property EmpnCertificadoCaminho    : string read FEmpnCertificadoCaminho     write FEmpnCertificadoCaminho    ;
    property EmpnCertificadoSerial     : string read FEmpnCertificadoSerial      write FEmpnCertificadoSerial     ;
    property EmpnCertificadoSenha      : string read FEmpnCertificadoSenha       write FEmpnCertificadoSenha      ;
    property EmpnValidadeCertificado   : TDate read FEmpnValidadeCertificado     write FEmpnValidadeCertificado;

    property EmpnCertificadoTimeOut        : integer read FEmpnCertificadoTimeOut        write FEmpnCertificadoTimeOut;

    property EmpnCertificadoSSLLib        : integer read FEmpnCertificadoSSLLib        write FEmpnCertificadoSSLLib;
    property EmpnCertificadoSSLCryptLib   : integer read FEmpnCertificadoSSLCryptLib   write FEmpnCertificadoSSLCryptLib;
    property EmpnCertificadoSSLHttpLib    : integer read FEmpnCertificadoSSLHttpLib    write FEmpnCertificadoSSLHttpLib;
    property EmpnCertificadoSSLXmlSignLib : integer read FEmpnCertificadoSSLXmlSignLib write FEmpnCertificadoSSLXmlSignLib;

    property EmpnWsUf                  : string read FEmpnWsUf                   write FEmpnWsUf                  ;
    property EmpnWsAmbiente            : Integer read FEmpnWsAmbiente            write FEmpnWsAmbiente            ;
    property EmpnWsProxyHost           : string read FEmpnWsProxyHost            write FEmpnWsProxyHost           ;
    property EmpnWsProxyPorta          : string read FEmpnWsProxyPorta           write FEmpnWsProxyPorta          ;
    property EmpnWsProxyUsuario        : string read FEmpnWsProxyUsuario         write FEmpnWsProxyUsuario        ;
    property EmpnWsProxySenha          : string read FEmpnWsProxySenha           write FEmpnWsProxySenha          ;
    property EmpnWsSSLType             : string read FEmpnWsSSLType              write FEmpnWsSSLType             ;
    property EmpnNFePreview            : string read FEmpnNFePreview             write FEmpnNFePreview            ;
    property EmpnNFeEscolherImpressora : string read FEmpnNFeEscolherImpressora  write FEmpnNFeEscolherImpressora ;
    property EmpnNFeNrVias             : Integer read FEmpnNFeNrVias             write FEmpnNFeNrVias            ;
    property EmpnSerieNFe              : Integer read FEmpnSerieNFe              write FEmpnSerieNFe             ;
    property EmpnNFeImpressoraPadrao   : string read FEmpnNFeImpressoraPadrao    write FEmpnNFeImpressoraPadrao ;
    property EmpnVenderEstNegNFe       : string read FEmpnVenderEstNegNFe        write FEmpnVenderEstNegNFe ;
    property EmpnVersaoNFCe: string read FEmpnVersaoNFCe write FEmpnVersaoNFCe;
    property EmpnVersaoQRCode: string read FEmpnVersaoQRCode write FEmpnVersaoQRCode;
    property EmpnVersaoNFe: string read FEmpnVersaoNFe write FEmpnVersaoNFe;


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
    property EmpnICMSPartilhaUfDest        : Currency read FEmpnICMSPartilhaUfDest        write FEmpnICMSPartilhaUfDest    ;
    property EmpnCamposFatObrig  : string read FEmpnCamposFatObrig   write FEmpnCamposFatObrig   ;
    property EmpnGerarTagRepasseICMS  : string read FEmpnGerarTagRepasseICMS   write FEmpnGerarTagRepasseICMS   ;

    property EmpcHerda                  : string read FEmpcHerda               write FEmpcHerda       ;
    property EmpcHerdaCliente           : string read FEmpcHerdaCliente        write FEmpcHerdaCliente       ;
    property EmpcHerdaProduto           : string read FEmpcHerdaProduto        write FEmpcHerdaProduto       ;
    property EmpcHerdaVendedor          : string read FEmpcHerdaVendedor       write FEmpcHerdaVendedor      ;
    property EmpcEmpresaHerda           : integer read FEmpcEmpresaHerda       write FEmpcEmpresaHerda       ;
    property EmpcHerdaTransportador     : string read FEmpcHerdaTransportador  write FEmpcHerdaTransportador ;
    property EmpcHerdaFornecedor        : string read FEmpcHerdaFornecedor     write FEmpcHerdaFornecedor    ;
    property EmpcHerdaFormaPagto        : string read FEmpcHerdaFormaPagto     write FEmpcHerdaFormaPagto    ;
    property EmpcHerdaTabela            : string read FEmpcHerdaTabela         write FEmpcHerdaTabela        ;
    property EmpcAumentoTablet          : Currency read FEmpcAumentoTablet     write FEmpcAumentoTablet      ;
    property EmpcEstoqueLoja            : string read FEmpcEstoqueLoja     write FEmpcEstoqueLoja ;
    property EmpcEstoqueDeposito        : string read FEmpcEstoqueDeposito     write FEmpcEstoqueDeposito ;
    property EmpcInformarCodProduto     : string read FEmpcInformarCodProduto     write FEmpcInformarCodProduto ;
    property EmpcValidarDadosFiscais    : string read FEmpcValidarDadosFiscais write FEmpcValidarDadosFiscais ;
    property EmpcPisCstSai              : String   read FEmpcPisCstSai      write FEmpcPisCstSai     ;
    property EmpcPisAliqSai             : Currency read FEmpcPisAliqSai     write FEmpcPisAliqSai    ;
    property EmpcPisCstEnt              : String   read FEmpcPisCstEnt      write FEmpcPisCstEnt     ;
    property EmpcPisAliqEnt             : Currency read FEmpcPisAliqEnt     write FEmpcPisAliqEnt    ;
    property EmpcCofinsCstSai           : String   read FEmpcCofinsCstSai   write FEmpcCofinsCstSai  ;
    property EmpcCofinsAliqSai          : Currency read FEmpcCofinsAliqSai  write FEmpcCofinsAliqSai ;
    property EmpcCofinsCstEnt           : String   read FEmpcCofinsCstEnt   write FEmpcCofinsCstEnt  ;
    property EmpcCofinsAliqEnt          : Currency read FEmpcCofinsAliqEnt  write FEmpcCofinsAliqEnt ;
    property EmpcIpiCst                 : String   read FEmpcIpiCst         write FEmpcIpiCst        ;
    property EmpcIpiAliq                : Currency read FEmpcIpiAliq        write FEmpcIpiAliq       ;
    property EmpcCaminhoFotosProd       : String   read FEmpcCaminhoFotosProd write FEmpcCaminhoFotosProd    ;
    property EmpcExcluirCMSBC           : String   read FEmpcExcluirICMSBC    write FEmpcExcluirICMSBC    ;
    property EmpcDescICMSCustoMedio     : String   read FEmpcDescICMSCustoMedio  write FEmpcDescICMSCustoMedio;
    property EmpcUsarPrecoPrazoProduto  : String   read FEmpcUsarPrecoPrazoProduto  write FEmpcUsarPrecoPrazoProduto;

    property EmpcUsaRet                 : string  read FEmpcUsaRet             write FEmpcUsaRet;
    property EmpcInicioRet              : TDate   read FEmpcInicioRet          write FEmpcInicioRet;
    property EmpcBasePrecoRet           : TDate   read FEmpcBasePrecoRet       write FEmpcBasePrecoRet;
    property EmpcQualPrecoRet           : string  read FEmpcQualPrecoRet       write FEmpcQualPrecoRet;

    property EmpcRecCaixa               : integer read FEmpcRecCaixa           write FEmpcRecCaixa           ;
    property EmpcRecJuros               : Currency read FEmpcRecJuros          write FEmpcRecJuros           ;
    property EmpcRecMulta               : Currency read FEmpcRecMulta          write FEmpcRecMulta           ;
    property EmpcPagCaixa               : integer read FEmpcPagCaixa           write FEmpcPagCaixa           ;

    property EmpcRecPlanoContas         : integer read FEmpcRecPlanoContas     write FEmpcRecPlanoContas     ;
    property EmpcPagPlanoContas         : integer read FEmpcPagPlanoContas     write FEmpcPagPlanoContas     ;
    property EmpcSaldoExeAnt            : integer read FEmpcSaldoExeAnt        write FEmpcSaldoExeAnt     ;
    property EmpcContaEstLoja           : integer read FEmpcContaEstLoja       write FEmpcContaEstLoja       ;
    property EmpcContaEstDep            : integer read FEmpcContaEstDep        write FEmpcContaEstDep        ;
    property EmpcContaCustoLoja         : integer read FEmpcContaCustoLoja     write FEmpcContaCustoLoja     ;
    property EmpcContaCustoDep          : integer read FEmpcContaCustoDep      write FEmpcContaCustoDep      ;
    property EmpcContaMoraJuros         : integer read FEmpcContaMoraJuros     write FEmpcContaMoraJuros     ;
    property EmpcContaChequeRec         : integer read FEmpcContaChequeRec     write FEmpcContaChequeRec     ;
    property EmpcContaCreditoCli        : integer read FEmpcContaCreditoCli    write FEmpcContaCreditoCli    ;
    property EmpcContaMoraJurosPg       : integer read FEmpcContaMoraJurosPg   write FEmpcContaMoraJurosPg   ;
    property EmpcContaChequeEmit        : integer read FEmpcContaChequeEmit    write FEmpcContaChequeEmit    ;
    property EmpcContaCreditoForn       : integer read FEmpcContaCreditoForn   write FEmpcContaCreditoForn   ;

    property EmpcContaDescRec           : integer read FEmpcContaDescRec       write FEmpcContaDescRec       ;
    property EmpcContaDescConcedido     : integer read FEmpcContaDescConcedido write FEmpcContaDescConcedido ;
    property EmpcContaResiduoRec        : integer read FEmpcContaResiduoRec    write FEmpcContaResiduoRec    ;
    property EmpcContaResiduoPag        : integer read FEmpcContaResiduoPag    write FEmpcContaResiduoPag    ;
    property EmpcContaDespBancaria      : integer read FEmpcContaDespBancaria  write FEmpcContaDespBancaria  ;
    property EmpcCliForUnificados       : String  read FEmpcCliForUnificados   write FEmpcCliForUnificados    ;

    property EmpcObrigarPlanoContas    : string read FEmpcObrigarPlanoContas  write FEmpcObrigarPlanoContas;
    property EmpcTipoPlanoContas       : string read FEmpcTipoPlanoContas  write FEmpcTipoPlanoContas;

    property EmpcSemiJoiaAtacado       : Currency read FEmpcSemiJoiaAtacado  write FEmpcSemiJoiaAtacado;
    property EmpcSemiJoiaVarejo        : Currency read FEmpcSemiJoiaVarejo  write FEmpcSemiJoiaVarejo;
    property EmpcSemiJoiaShopping      : Currency read FEmpcSemiJoiaShopping write FEmpcSemiJoiaShopping;

    property EmpcExpEmpresa        : Integer read FEmpcExpEmpresa  write FEmpcExpEmpresa;
    property EmpcExpCliente        : Integer read FEmpcExpCliente  write FEmpcExpCliente;
    property EmpcExpNatOper        : Integer read FEmpcExpNatOper  write FEmpcExpNatOper;
    property EmpcExpVendedor       : Integer read FEmpcExpVendedor  write FEmpcExpVendedor;
    property EmpcExpConferente     : Integer read FEmpcExpConferente  write FEmpcExpConferente;
    property EmpcExpEmpAntiga      : string read FEmpcExpEmpAntiga  write FEmpcExpEmpAntiga;
    property EmpcExpEmpNova        : string read FEmpcExpEmpNova  write FEmpcExpEmpNova;

    property EmpcBuscaCEP          : Integer read FEmpcBuscaCEP    write FEmpcBuscaCep;

    property EmpnGeralFormaEmissaoMDFe     : Integer  read FEmpnGeralFormaEmissaoMDFe     write FEmpnGeralFormaEmissaoMDFe ;
    property EmpnMotivoContMDFe            : string   read FEmpnMotivoContMDFe            write FEmpnMotivoContMDFe;
    property EmpnGeralSalvarRespostaMDFe   : string   read FEmpnGeralSalvarRespostaMDFe   write FEmpnGeralSalvarRespostaMDFe;
    property EmpnGeralArquivosRespostaMDFe : string   read FEmpnGeralArquivosRespostaMDFe write FEmpnGeralArquivosRespostaMDFe;
    property EmpnModeloMDFe                : Integer  read FEmpnModeloMDFe                write FEmpnModeloMDFe            ;
    property EmpnSerieMDFe                 : Integer  read FEmpnSerieMDFe          write FEmpnSerieMDFe             ;
    property EmpnRNTRCMDFe                 : string read FEmpnRNTRCMDFe            write FEmpnRNTRCMDFe   ;
    property EmpnCIOTMDFe                  : string read FEmpnCIOTMDFe             write FEmpnCIOTMDFe   ;
    property EmpnTipoEmitenteMDFe          : Integer read FEmpnTipoEmitenteMDFe   write FEmpnTipoEmitenteMDFe ;
    property EmpnTipoCargaMDFe             : Integer  read FEmpnTipoCargaMDFe          write FEmpnTipoCargaMDFe      ;
    property EmpnCaminhoLOGMDFe            : string read FEmpnCaminhoLOGMDFe       write FEmpnCaminhoLOGMDFe   ;
    property EmpnCaminhoMDFe               : string read FEmpnCaminhoMDFe          write FEmpnCaminhoMDFe   ;
    property EmpnCaminhoCancMDFe           : string read FEmpnCaminhoCancMDFe      write FEmpnCaminhoCancMDFe   ;
    property EmpnCaminhoMDEMDFe            : string read FEmpnCaminhoMDEMDFe       write FEmpnCaminhoMDEMDFe   ;
    property EmpnCaminhoEVENTOMDFe         : string read FEmpnCaminhoEVENTOMDFe    write FEmpnCaminhoEVENTOMDFe   ;
    property EmpnCaminhoPDFMDFe            : string read FEmpnCaminhoPDFMDFe       write FEmpnCaminhoPDFMDFe   ;
    property EmpnCaminhoENCMDFe            : string read FEmpnCaminhoENCMDFe       write FEmpnCaminhoENCMDFe   ;

    property EmpnWsUfNFCe                  : string   read FEmpnWsUfNFCe                 write FEmpnWsUfNFCe;
    property EmpnWsAmbienteNFCe            : integer  read FEmpnWsAmbienteNFCe           write FEmpnWsAmbienteNFCe ;
    property EmpnWsSSLTypeNFCe             : string   read FEmpnWsSSLTypeNFCe            write FEmpnWsSSLTypeNFCe;
    property EmpnIdCSCNFCe                 : string   read FEmpnIdCSCNFCe                write FEmpnIdCSCNFCe ;
    property EmpnCSCNFCe                   : string   read FEmpnCSCNFCe                  write FEmpnCSCNFCe ;
    property EmpnGeralFormaEmissaoNFCe     : Integer  read FEmpnGeralFormaEmissaoNFCe     write FEmpnGeralFormaEmissaoNFCe ;
    property EmpnMotivoContNFCe            : string   read FEmpnMotivoContNFCe            write FEmpnMotivoContNFCe;
    property EmpnGeralSalvarRespostaNFCe   : string   read FEmpnGeralSalvarRespostaNFCe   write FEmpnGeralSalvarRespostaNFCe;
    property EmpnGeralArquivosRespostaNFCe : string   read FEmpnGeralArquivosRespostaNFCe write FEmpnGeralArquivosRespostaNFCe;
    property EmpnModeloNFCe                : Integer  read FEmpnModeloNFCe                write FEmpnModeloNFCe            ;
    property EmpnCaminhoLOGNFCe            : string read FEmpnCaminhoLOGNFCe       write FEmpnCaminhoLOGNFCe   ;
    property EmpnCaminhoNFCe               : string read FEmpnCaminhoNFCe          write FEmpnCaminhoNFCe   ;
    property EmpnCaminhoCancNFCe           : string read FEmpnCaminhoCancNFCe      write FEmpnCaminhoCancNFCe   ;
    property EmpnCaminhoMDENFCe            : string read FEmpnCaminhoMDENFCe       write FEmpnCaminhoMDENFCe   ;
    property EmpnCaminhoEVENTONFCe         : string read FEmpnCaminhoEVENTONFCe    write FEmpnCaminhoEVENTONFCe   ;
    property EmpnCaminhoPDFNFCe            : string read FEmpnCaminhoPDFNFCe       write FEmpnCaminhoPDFNFCe   ;
    property EmpnCaminhoENCNFCe            : string read FEmpnCaminhoENCNFCe       write FEmpnCaminhoENCNFCe   ;
    property EmpnNFCePreview               : string read FEmpnNFCePreview          write FEmpnNFCePreview   ;
    property EmpnNFCeSetup                 : string read FEmpnNFCeSetup            write FEmpnNFCeSetup     ;
    property EmpnCamposFatObrigNFCe        : string read FEmpnCamposFatObrigNFCe   write FEmpnCamposFatObrigNFCe   ;
    property EmpnCodNatOperNFCe            : Integer read FEmpnCodNatOperNFCe      write FEmpnCodNatOperNFCe   ;
    property EmpNFCeSerie                  : Integer read FEmpNFCeSerie            write FEmpNFCeSerie   ;
    property EmpnCalcPisCofinsNFCe         : string read FEmpnCalcPisCofinsNFCe   write FEmpnCalcPisCofinsNFCe   ;
    property EmpnPisCofinsPadraoNFCe       : string read FEmpnPisCofinsPadraoNFCe   write FEmpnPisCofinsPadraoNFCe   ;
    property EmpnAssincronoSincrono        : string read FEmpnAssincronoSincrono   write FEmpnAssincronoSincrono   ;
    property EmpnMensagemRodapeDanfe       : string read FEmpnMensagemRodapeDanfe  write FEmpnMensagemRodapeDanfe  ;
    property EmpnAssincronoSincronoNFe     : string read FEmpnAssincronoSincronoNFe   write FEmpnAssincronoSincronoNFe   ;

    property EmpnGeralFormaEmissaoCTe     : Integer  read FEmpnGeralFormaEmissaoCTe     write FEmpnGeralFormaEmissaoCTe ;
    property EmpnMotivoContCTe            : string   read FEmpnMotivoContCTe            write FEmpnMotivoContCTe;
    property EmpnGeralSalvarRespostaCTe   : string   read FEmpnGeralSalvarRespostaCTe   write FEmpnGeralSalvarRespostaCTe;
    property EmpnGeralArquivosRespostaCTe : string   read FEmpnGeralArquivosRespostaCTe write FEmpnGeralArquivosRespostaCTe;
    property EmpnModeloCTe                : Integer  read FEmpnModeloCTe                write FEmpnModeloCTe            ;
    property EmpnSerieCTe                 : Integer  read FEmpnSerieCTe                 write FEmpnSerieCTe             ;
    property EmpnCaminhoLOGCTe            : string read FEmpnCaminhoLOGCTe       write FEmpnCaminhoLOGCTe   ;
    property EmpnCaminhoCTe               : string read FEmpnCaminhoCTe          write FEmpnCaminhoCTe   ;
    property EmpnCaminhoCancCTe           : string read FEmpnCaminhoCancCTe      write FEmpnCaminhoCancCTe   ;
    property EmpnCaminhoEVENTOCTe         : string read FEmpnCaminhoEVENTOCTe    write FEmpnCaminhoEVENTOCTe   ;
    property EmpnCaminhoPDFCTe            : string read FEmpnCaminhoPDFCTe       write FEmpnCaminhoPDFCTe   ;
    property EmpnCaminhoInuCTe            : string read FEmpnCaminhoInuCTe   write FEmpnCaminhoInuCTe   ;

    property EmpnEmailHost            : string read FEmpnEmailHost             write FEmpnEmailHost      ;
    property EmpnEmailPorta           : string read FEmpnEmailPorta            write FEmpnEmailPorta     ;
    property EmpnEmailUsuario         : string read FEmpnEmailUsuario          write FEmpnEmailUsuario   ;
    property EmpnEmailSenha           : string read FEmpnEmailSenha            write FEmpnEmailSenha     ;
    property EmpnEmailAssunto         : string read FEmpnEmailAssunto          write FEmpnEmailAssunto   ;
    property EmpnEmailSSL             : string read FEmpnEmailSSL              write FEmpnEmailSSL       ;
    property EmpnEmailTSL             : string read FEmpnEmailTSL              write FEmpnEmailTSL       ;
    property EmpnEmailConfirma        : string read FEmpnEmailConfirma         write FEmpnEmailConfirma  ;
    property EmpnEmailThread          : string read FEmpnEmailThread           write FEmpnEmailThread    ;
    property EmpnEmailReplay          : string read FEmpnEmailReplay           write FEmpnEmailReplay;
    property EmpnEmailReplayNome      : string read FEmpnEmailReplayNome       write FEmpnEmailReplayNome;

    property  UsulID                     : integer read FUsulID                 write FUsulID    ;
    property  EmpVersaoIBPT              : string read FEmpVersaoIBPT           write FEmpVersaoIBPT    ;

    property  EmpcMarkupMin              : Currency read FEmpcMarkupMin         write FEmpcMarkupMin  ;
    property  EmpcMarkupMax              : Currency read FEmpcMarkupMax         write FEmpcMarkupMax  ;
    property  EmpVlrSalarioMinimo        : Currency read FEmpVlrSalarioMinimo   write FEmpVlrSalarioMinimo;

    property  EmpcCaixaPadrao            : integer read FEmpcCaixaPadrao       write FEmpcCaixaPadrao  ;
    property  EmpcValidarCaixa           : string read FEmpcValidarCaixa       write FEmpcValidarCaixa ;

    property  ImpModeloPosPrinter        : Integer read FImpModeloPosPrinter      write FImpModeloPosPrinter ;
    property  ImpPadraoPosPrinter        : string  read FImpPadroPosPrinter       write FImpPadroPosPrinter ;

    property  EmpVlrSaqueTEF             : Currency read FEmpVlrSaqueTEF        write FEmpVlrSaqueTEF;

    property  EmpNomeContador            : string read FEmpNomeContador        write FEmpNomeContador;
    property  EmpCpfContador             : string read FEmpCpfContador         write FEmpCpfContador;
    property  EmpAutXMLContador          : string read FEmpAutXMLContador      write FEmpAutXMLContador;
    property  EmpEMailContador           : string read FEmpEMailContador       write FEmpEMailContador;

    property EmrtIdCSRT        : Integer read FEmrtIdCSRT        write FEmrtIdCSRT;
    property EmrtCSRT          : string  read FEmrtCSRT          write FEmrtCSRT;
    property EmrtCNPJ          : string  read FEmrtCNPJ          write FEmrtCNPJ;
    property EmrtNome          : string  read FEmrtNome          write FEmrtNome;
    property EmrtEmail         : string  read FEmrtEmail         write FEmrtEmail;
    property EmrtTelefone      : string  read FEmrtTelefone      write FEmrtTelefone;
    property EmpRevendaLicenca : Integer read FEmpRevendaLicenca write FEmpRevendaLicenca;
    property EmpBoletoPagFacil : string read FBoletoPagFacil     write FBoletoPagFacil;
    property EmpClassificaoIPI : string read FClassificaoIPI     write FClassificaoIPI;

    property EmpiMendesAtivo: string read FEmpiMendesAtivo write FEmpiMendesAtivo;
    property EmpiMendesCNPJ: string read FEmpiMendesCNPJ write FEmpiMendesCNPJ;
    property EmpiMendesSENHA: string read FEmpiMendesSENHA write FEmpiMendesSENHA;
    property EmpiMendesLOGIN: string read FEmpiMendesLOGIN write FEmpiMendesLOGIN;
    property EmpiMendesAMBIENTE: Integer read FEmpiMendesAMBIENTE write FEmpiMendesAMBIENTE;
    property EmpiRegimeEspecial: string read FEmpiRegimeEspecial write FEmpiRegimeEspecial;
    property EmpiTotRegConsulta: Integer read FEmpiTotRegConsulta write FEmpiTotRegConsulta;
    property EmpiMendesTpRegNormal: string read FEmpiMendesTpRegNormal write FEmpiMendesTpRegNormal;
    property EmpiMendesReducaoBcICMS: string read FEmpiMendesReducaoBcICMS write FEmpiMendesReducaoBcICMS;

    property  EmpPrincipalAltura  : Integer read FPrincipalAltura   write FPrincipalAltura;
    property  EmpPrincipalLargura : Integer read FPrincipalLargura  write FPrincipalLargura;

    property EmpLogo: TStream read FEmpLogo write FEmpLogo;
    property UsuImpressora: Integer read FUsuImpressora write FUsuImpressora;
    function RetornarImpressoraArqIni: String;
    property UsuAdministrador: string read FUsuAdministrador write FUsuAdministrador;

    property EmpcWhatsUpIp: string read FEmpcWhatsUpIp write FEmpcWhatsUpIp;
    property EmpcWhatsUpPorta: string read FEmpcWhatsUpPorta write FEmpcWhatsUpPorta;
    property EmpcWhatsUpPasta: string read FEmpcWhatsUpPasta write FEmpcWhatsUpPasta;
    property EmpcWhatsUpTipo: string read FEmpcWhatsUpTipo write FEmpcWhatsUpTipo;

    property UsuEmailHost: string read FUsuEmailHost write FUsuEmailHost;
    property UsuEmailPorta: string read FUsuEmailPorta write FUsuEmailPorta;
    property UsuEmailUsuario: string read FUsuEmailUsuario write FUsuEmailUsuario;
    property UsuEmailSenha: string read FUsuEmailSenha write FUsuEmailSenha;
    property UsuEmailNome: string read FUsuEmailNome write FUsuEmailNome;
    property UsuEmailAssunto: string read FUsuEmailAssunto write FUsuEmailAssunto;
    property UsuEmailSSL: string read FUsuEmailSSL write FUsuEmailSSL;
    property UsuEmailTSL: string read FUsuEmailTSL write FUsuEmailTSL;
    property UsuEmailConfirma: string read FUsuEmailConfirma write FUsuEmailConfirma;
    property UsuEmailThread: string read FUsuEmailThread write FUsuEmailThread;
    property UsuEmailReplay: string read FUsuEmailReplay write FUsuEmailReplay;
    property UsuEmailReplayNome: string read FUsuEmailReplayNome write FUsuEmailReplayNome;

    property EmpnFunrural: currency read FEmpnFunrural write FEmpnFunrural;
    property vTirarNFCe: Boolean read FvTirarNFCe write FvTirarNFCe;
    property vIdOrigemNFCe: integer read FvIdOrigemNFCe write FvIdOrigemNFCe;

    property TokenHubDev: string read FTokenHubDev write FTokenHubDev;

    property UsuarioConfig: Boolean read FUsuarioConfig write FUsuarioConfig;

    property TipoMenu: integer read FTipoMenu write FTipoMenu;
    property PodeAbrirEXE: string read FPodeAbrirEXE write FPodeAbrirEXE;

    property EmpcRecCarenciaDias: Integer read FEmpcRecCarenciaDias write FEmpcRecCarenciaDias;

    // NFSe
    property EmpnCaminhoLOGNFSe: string read FEmpnCaminhoLOGNFSe write FEmpnCaminhoLOGNFCe;
    property EmpnCaminhoPDFNFSe: string read FEmpnCaminhoPDFNFSe write FEmpnCaminhoPDFNFSe;

    property EmpnNrViasNfse: Integer read FEmpnNrViasNfse write FEmpnNrViasNfse;
    property EmpnDialogNfse: string read FEmpnDialogNfse write FEmpnDialogNfse;
    property EmpnPreviewNfse: string read FEmpnPreviewNfse write FEmpnPreviewNfse;
    property EmpnWsFraseNfse: string read FEmpnWsFraseNfse write FEmpnWsFraseNfse;
    property EmpnWsSenhaNfse: string read FEmpnWsSenhaNfse write FEmpnWsSenhaNfse;
    property EmpnWsUsuarioNfse: string read FEmpnWsUsuarioNfse write FEmpnWsUsuarioNfse;
    property EmpnPrefeituraLogo: string read FEmpnPrefeituraLogo write FEmpnPrefeituraLogo;
    property EmpnPrefeituraNfse: string read FEmpnPrefeituraNfse write FEmpnPrefeituraNfse;
    property EmpnArqIniNfse: string read FEmpnArqIniNfse write FEmpnArqIniNfse;
    property EmpnArqReportFfse: string read FEmpnArqReportFfse write FEmpnArqReportFfse;
    property EmpnArqSchemaNfse: string read FEmpnArqSchemaNfse write FEmpnArqSchemaNfse;
    property EmpnSalvarRespostaNfse: string read FEmpnSalvarRespostaNfse write FEmpnSalvarRespostaNfse;
    property EmpnArquivoRespostaNfse: string read FEmpnArquivoRespostaNfse write FEmpnArquivoRespostaNfse;

    property EmpnTipoNFSe: string read FEmpnTipoNFSe write FEmpnTipoNFSe;
    property EmpnTipoEnvio: string read FEmpnTipoEnvio write FEmpnTipoEnvio;
    property EmpnWSChaveAutNFSe: string read FEmpnWSChaveAutNFSe write FEmpnWSChaveAutNFSe;
    property EmpnWSChaveAcessoNFSe: string read FEmpnWSChaveAcessoNFSe write FEmpnWSChaveAcessoNFSe;

    property EmpnDestacarValorISS: String read FEmpnDestacarValorISS write FEmpnDestacarValorISS;
    property EmpnReformaTributariaNFSE: string read FEmpnReformaTributariaNFSE write FEmpnReformaTributariaNFSE;
    property EmpnReformaTributaria: string read FEmpnReformaTributaria write FEmpnReformaTributaria;

    class var FInstance: TGlobal;
    class function GetInstance: TGlobal;
    function TraduzirErro(Msg: string; DataSet: TObject): string;
    function valorPorExtenso(Vlr: Real; pTipo: string = 'MOEDA'): string;
    function FrFileExists(FileName : string):boolean;
    function MostraHora(): string;
    function MostraData(pMostrarDia: Boolean = True): string;
    function RetornaMesPorExtenso(Mes: Integer): string;
    function ValidarCampos(var Msg: string; pCampo, pValorCampo: string): Boolean;
    function VerificarCaracterEspecial(key: char): Boolean;
    function RemoveMascara(texto: string): string;
    function VerificarCaracterNumerais(key: char): Boolean;
    function proximoID(PTabela: string; pMultiEmpresa: Boolean = True): Integer;
    function UltimoSequencial(pTabela: string): Integer;
    procedure AtualizarSequencia(PTabela: String; PSequencia: Integer; pMultiEmpresa: Boolean);
    function RetornarCorpoSql(objeto: TObject; pCorpoTodo: Boolean = False): String;
    function RetornarCorpoSqlNovo(objeto: TObject; pUltimoWhere: Boolean = True): String;
    function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
    function ValidarDocumento(var Msg: string;TipoCampo,Complemento, Valor: string):boolean;
    function FormatarCampo(TipoCampo, ValorCampo: string; vUF: string = ''): string;
    procedure AtualizaStatuProdutosLogin();
    function Logar(empresa, login, senha: string; var msg: string): Boolean;
    procedure CarregarParametrosSistema(id_empresa, id_usuario: Integer);
    function DeletarID(PTabela: string; pID: Integer; pMultiEmpresa: Boolean = True): Integer;
    procedure CarregarPermissoesUsuario(pAcoes: TActionManager);
    procedure CarregarPermissoesUsuarioNovo(pAcoes: TActionManager);
    function HabilitarFuncoesForm(pNomeAcao:String): TPermissao;
    function DataSQL(data: TDateTime): String;
    function MensagemAviso(const Msg: string; const Tempo: Cardinal): THintWindow;
    function Arredondar(Value: Extended; Decimals: integer): Extended;
    function RemovePalavra(origem: string; apagar: string): String;
    function EnviarEmail(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
    function EnviarEmail2(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
    function EnviarEmailRelatorio(Assunto, Corpo: String; Anexos, ListaDestinatarios: TStringList; pUsuario: Integer = 0; pEmpresa:Integer = 0): Boolean;
    function EnviarEmailAJ(Assunto, Corpo: String; Anexos, ListaDestinatarios: TStringList; pUsuario: Integer = 0; pEmpresa: Integer=0): Boolean;

    function ExecutarSQL(Sql: string) : string;
    function RetornarLogoEmpresa: TJPEGImage;
    function RetornarNomeImpressoraPadrao: string;

    function RetornaDataExtenso(data : TDate) : string;
    function IsNumerico(S : String) : Boolean;
    function FormataTelefone(sTelefone: String): String;
    function VersaoExe: String;
    function DataExe: String;
    function ZerosEsquerda(Texto:String; Quant:Integer): String;
    function ZerosDireita(Texto:String; Quant:Integer): String;
    function PreencherEspacoDireita(S: string; Ch: Char; Len: Integer): string;
    function PreencherEspacoEsquerda(S: string; Ch: Char; Len: Integer): string;

    function getNomePC(): string;
    function getIPLocal(): string;
    function getImpressora: THandle;
    function getConexaoInternet: Boolean;
    procedure EnviarComandoImpressora(pComando, pMarca: string; pNomeImpressora: string = '');
    function RetornaNumerosString(fField : String): String;
    function StringTemLetras(const S: string): Boolean;
    function SubstituirCaracterEspecial(aTexto : string; aLimExt : boolean) : string;
    function VerificaConexaoInternet(): Boolean;

    procedure VerificarRegistrosDemo(pNomeTabela, pCampo: String);
    procedure DuplicarQuery(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction);

    //Configurações Comandos PosPrinter AcBr
    procedure PosPrinterLerImpPadrao();
    procedure PosPrinterGravarImpPadrao(pModelo: Integer; pImpressora: string);
    function PosPrinterCentralizar(pTexto: string; pTamanho: Integer): string;

    //funcao que retorno o código ASCII dos caracteres
    function AsciiToInt(Caracter: Char): Integer;
    function StringToHex(S: String): string;
    function HexToString(H: String): String;
    Function Criptografa(texto: string; chave: integer): String;
    Function DesCriptografa(texto: string; chave: integer): String;
    function BaixarArquivoFTP(pHOST, pUserName, pPassword, pOrigemFTP, pDestino: string; pPort: integer): Boolean;

    //limpar memoria
    procedure TrimAppMemorySize();

    class procedure JsonToDataset(vDataset: TDataSet; pJSON: string);

    procedure DuplicarQueryNova(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction; pCampoEmpresa: String = ''; pEmp: Integer = 0);

    procedure EnviarMensagemWhats(pTelefone, pMsg: String);

    function RetornarMascaraTelefone(vTelefone: string): string;
    function RetornarInscUF(pUF: String): String;
    function VerificaFormularioAberto(AFormClass: TFormClass): Boolean;
    procedure MakeRounded(Control: TWinControl);
    function GerarEAN13(const Codigo12: string): string;
    class function MaquinaDesenvolvedor(): Boolean;
    function getSerialHD(): String;

    procedure ConfigurarEnvioEmailRelatorios();
    class function AtePrimeiroPontoEVirgula(const S: string): string;
    function ExcelParaStringGrid(pCaminho: String): TStringGrid;

    function AbrirLoginSistema(Sender: TComponent): Boolean;

  private
    PermissoesUsuario: Array [0..500] of TPermissao;
    function CalculaDigitoEAN13(const Cod12: string): string;

  End;

  function getDate(): TDate;
  function getNow(): TDateTime;
  function PingIp(host : String): Boolean;
  procedure ArredondarComponente(Componente: TWinControl; const Radius: SmallInt);

  function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;

  procedure DestruirSplash();
  procedure ConstruiSplash(pMsg, pAcao: String; pProgressBar: Boolean = False);

  procedure InitParametro(var vPar: TParametro);
  function SoNumero(fField : String): String;
  function KillTask(sFile: string): Boolean;
  procedure TrimAppMemorySize;
  function LimparEspacoPonto(fField : String): String;


implementation

{ TGlobal }

uses UDMBase, UClassUsuario, USplash, UClassImpressoras, UClassEmpresa, Wpp.Manager, Wpp.Types, UClassFormulario, UClassLogin, UFrmSplashAbertura, ULogin, UManEmpresa;


function TGlobal.StringTemLetras(const S: string): Boolean;
var
  C: Char;
begin
  Result := False;
  for C in S do
  begin
    if TCharacter.IsLetter(C) or (C = ' ') then
      Exit(True);
  end;
end;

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

class function TGlobal.AtePrimeiroPontoEVirgula(const S: string): string;
var
  P: Integer;
begin
  P := Pos(';', S);
  if P > 0 then
    Result := Copy(S, 1, P - 1)
  else
    Result := S; // se não tiver ;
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

function TGlobal.CalculaDigitoEAN13(const Cod12: string): string;
begin

end;

procedure TGlobal.CarregarParametrosSistema(id_empresa, id_usuario: Integer);
var
  Query: TFDQuery;
  ArquivoINI : TIniFile;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmBase.fdtrnsBase;

    // USUÁRIO
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                             ');
    Query.SQL.Add('  tb_usuario.usu_id,                                                               ');
    Query.SQL.Add('  tb_usuario.usu_nome,                                                             ');
    Query.SQL.Add('  tb_usuario.usu_login,                                                            ');
    Query.SQL.Add('  tb_usuario.usu_senha,                                                            ');
    Query.SQL.Add('  tb_usuario.usu_ver_custo,                                                        ');
    Query.SQL.Add('  tb_usuario.usu_finalizar_orcamento,                                              ');
    Query.SQL.Add('  tb_usuario.usu_filtrar_financeiro,                                               ');
    Query.SQL.Add('  tb_usuario.usu_filtrar_orcamento,                                                ');
    Query.SQL.Add('  tb_usuario.usu_privilegio_administrador,                                         ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_ver_custo_pre_venda, ''N'') as usu_ver_custo_pre_venda,  ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_prod_acabado, ''S'') as usu_prod_acabado,                ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_mat_prima, ''S'') as usu_mat_prima,                      ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_embalagem, ''S'') as usu_embalagem,                      ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_uso_consumo, ''S'') as usu_uso_consumo,                  ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_balanca, ''S'') as usu_balanca,                          ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_servico,  ''S'') as usu_servico,                         ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_simular_tablet,  ''N'') as usu_simular_tablet,           ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_vendedor,  0) as usu_vendedor,                           ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_setor_mov,  0) as usu_setor_mov,                         ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_pre_venda_f6, ''S'') as usu_pre_venda_f6,                ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_pre_venda_can_item, ''S'') as usu_pre_venda_can_item,    ');
    Query.SQL.Add('  coalesce(tb_usuario.usu_pre_venda_sel_varias, ''S'') as usu_pre_venda_sel_varias ');
    Query.SQL.Add('from tb_usuario                                                                    ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_usuario.usu_id = :usu_id)                                                    ');
    Query.ParamByName('usu_id').AsInteger := id_usuario;
    Query.Open;
    UsuId                 := Query.FieldByName('usu_id').AsInteger;
    UsuNome               := Query.FieldByName('usu_nome').AsString;
    UsuLogin              := Query.FieldByName('usu_login').AsString;
    UsuSenha              := Query.FieldByName('usu_senha').AsString;
    UsuFinalizarOrcamento := Query.FieldByName('usu_finalizar_orcamento').AsString;
    UsuVerCusto           := Query.FieldByName('usu_ver_custo').AsString;
    UsuFiltrarFinanceiro  := Query.FieldByName('usu_filtrar_financeiro').AsString;
    UsuFiltrarOrcamento   := Query.FieldByName('usu_filtrar_orcamento').AsString;
    UsuPrivilegioAdm      := Query.FieldByName('usu_privilegio_administrador').AsString;
    UsuAdministrador      := Query.FieldByName('usu_privilegio_administrador').AsString;
    UsuProdAcabado        := Query.FieldByName('usu_prod_acabado').AsString;
    UsuMatPrima           := Query.FieldByName('usu_mat_prima').AsString;
    UsuEmbalagem          := Query.FieldByName('usu_embalagem').AsString;
    UsuUsoConsumo         := Query.FieldByName('usu_uso_consumo').AsString;
    UsuBalanco            := Query.FieldByName('usu_balanca').AsString;
    UsuServico            := Query.FieldByName('usu_servico').AsString;
    UsuSimularTablet      := Query.FieldByName('usu_simular_tablet').AsString;
    UsuVendedor           := Query.FieldByName('usu_vendedor').AsInteger;
    UsuSetorMov           := Query.FieldByName('usu_setor_mov').AsInteger;
    UsuVerCustoPreVenda   := Query.FieldByName('usu_ver_custo_pre_venda').AsString;
    UsuPreVendaF6         := Query.FieldByName('usu_pre_venda_f6').AsString;
    UsuPreVendaCancItem   := Query.FieldByName('usu_pre_venda_can_item').AsString;
    UsuPreVendaSelVarios  := Query.FieldByName('usu_pre_venda_sel_varias').AsString;

    // EMPRESA
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_id,                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_tipo_empresa,                                                              ');
    Query.SQL.Add('    tb_empresa.emp_fantasia,                                                                  ');
    Query.SQL.Add('    tb_empresa.emp_razao_social,                                                              ');
    Query.SQL.Add('    tb_empresa.emp_cnpj,                                                                      ');
    Query.SQL.Add('    tb_empresa.emp_crt,                                                                       ');
    Query.SQL.Add('    tb_empresa.emp_ie,                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_insc_municipal,                                                            ');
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
    Query.SQL.Add('    tb_empresa.emp_cpf_responsavel,                                                           ');
    Query.SQL.Add('    tb_empresa.emp_dt_instituicao,                                                            ');
    Query.SQL.Add('    tb_empresa.emp_observacao,                                                                ');
    Query.SQL.Add('    tb_empresa.emp_caminho_doc_fiscais,                                                       ');
    Query.SQL.Add('    tb_empresa.emp_gerar_61r,                                                                 ');
    Query.SQL.Add('    tb_empresa.emp_gerar_cst_cson,                                                            ');
    Query.SQL.Add('    tb_empresa.emp_versao_ibpt,                                                               ');
    Query.SQL.Add('    tb_empresa.emp_serial,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_mensagem_danfe,                                                            ');
    Query.SQL.Add('    coalesce(tb_empresa.emp_validar_licenca, ''N'') as emp_validar_licenca,                   ');
    Query.SQL.Add('    tb_empresa.emp_hora_inicial,                                                              ');
    Query.SQL.Add('    tb_empresa.emp_hora_final,                                                                ');
    Query.SQL.Add('    tb_empresa.emp_hora_intervalo,                                                            ');
    Query.SQL.Add('    tb_empresa.emp_cnae,                                                                      ');
    Query.SQL.Add('    tb_empresa.emp_logo,                                                                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_dt_hr_cont,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_logo,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta,                                               ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivos_resposta,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arquivos_schema,                                               ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_caminho,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_serial,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_senha,                                                   ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_vcto,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_timeout,                                                 ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_ssllib,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_sslcryptlib,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_sslhttplib,                                              ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_certificado_sslxmlsignlib,                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_caminho_xml_recebido,                                                ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_nfe_nr_vias,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_nfe_preview,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_nfe_escolher_impressora,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_gerar_tag_repasse_icms,                                              ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_uf,                                                               ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_ambiente,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_host,                                                       ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_porta,                                                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_usuario,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_proxy_senha,                                                      ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ws_ssl_type,                                                         ');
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
    Query.SQL.Add('    tb_emp_conf_nfe.empn_vender_estoque_negativo,                                             ');
    Query.SQL.Add('    tb_cidade.cid_codigo_municipio,                                                           ');
    Query.SQL.Add('    tb_cidade.cid_nome,                                                                       ');
    Query.SQL.Add('    tb_estado.est_sigla,                                                                      ');
    Query.SQL.Add('    tb_pais.pai_sigla,                                                                        ');
    Query.SQL.Add('    tb_pais.pai_codigo,                                                                       ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda,                                                         ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda_cliente,                                                 ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda_produto,                                                 ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda_vendedor,                                                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_empresa_herda,                                                 ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda_transportador,                                           ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda_forma_pagto,                                             ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda_fornecedor,                                              ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_herda_tabela,                                                  ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_estoque_loja,                                                  ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_estoque_deposito,                                              ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_caminho_fotos_prod,                                            ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_informar_cod_produto,                                          ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_caixa, 0) as empc_rec_caixa,                      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_juros, 0) as empc_rec_juros,                      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_multa, 0) as empc_rec_multa,                      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_pag_caixa, 0) as empc_pag_caixa,                      ');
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
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_cli_for_unificados, ''N'') as empc_cli_for_unificados,');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao_mdfe,                                            ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont_mdfe,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta_mdfe,                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_arq_resposta_mdfe,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_modelo_mdfe,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_serie_mdfe,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_rntrc_mdfe,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ciot_mdfe,                                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_tipo_emitente_mdfe,                                                  ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_tipo_carga_mdfe,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_forma_emissao_cte,                                             ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_motivo_cont_cte,                                                     ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_geral_salvar_resposta_cte,                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_arq_resposta_cte,                                                    ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_modelo_cte,                                                          ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_serie_cte,                                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_serie_nfe,                                                           ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_versao_nfce,                                                         ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_versao_qrcode,                                                       ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_versao_nfe, ''3.10'') as empn_versao_nfe,                   ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_nfce_pis_cofins_padrao,                                              ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_campos_fat_obrig, ''N'') as empn_campos_fat_obrig,          ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_markup_minimo,                                                 ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_markup_maximo,                                                 ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_caixa_padrao,                                                  ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_validar_caixa,                                                 ');
    Query.SQL.Add('    tb_empresa.emp_valor_salario,                                                             ');
    Query.SQL.Add('    tb_empresa.emp_classificacao_ipi,                                                         ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_plano_contas, 0) as empc_rec_plano_contas,        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_pag_plano_contas, 0) as empc_pag_plano_contas,        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_est_loja, 0) as empc_conta_est_loja,            ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_est_dep, 0) as empc_conta_est_dep,              ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_custo_loja, 0) as empc_conta_custo_loja,        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_custo_dep, 0) as empc_conta_custo_dep,          ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_cheque_rec, 0) as empc_conta_cheque_rec,        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_mora_juros, 0) as empc_conta_mora_juros,        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_credito_cli, 0) as empc_conta_credito_cli,      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_cheque_emit, 0) as empc_conta_cheque_emit,      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_mora_juros_pg, 0) as empc_conta_mora_juros_pg,  ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_credito_forn, 0) as empc_conta_credito_forn,    ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_desc_rec, 0) as empc_conta_desc_rec,            ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_desc_concedido, 0) as empc_conta_desc_concedido,');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_residuo_rec, 0) as empc_conta_residuo_rec,      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_residuo_pag, 0) as empc_conta_residuo_pag,      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_conta_desp_bancaria, 0) as empc_conta_desp_bancaria,  ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_obrigar_plano_contas, ''S'') as empc_obrigar_plano_contas, ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_tipo_plano_contas, ''S'') as empc_tipo_plano_contas,  ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_exlcuir_icms_bc, ''N'') as empc_exlcuir_icms_bc,      ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_perc_atacado_semijoias, 0) as empc_perc_atacado_semijoias,  ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_perc_varejo_semijoias, 0) as empc_perc_varejo_semijoias,    ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_perc_shop_semijoias, 0) as empc_perc_shop_semijoias,        ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_rec_carencia_dias, 0) empc_rec_carencia_dias,          ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_exp_empresa,                                                   ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_exp_cliente,                                                   ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_exp_nat_oper,                                                  ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_exp_vendedor,                                                  ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_exp_conferente,                                                ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_exp_caminho_emp_antiga,                                        ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_exp_caminho_emp_nova,                                          ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_desc_icms_custo_medio,                                         ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_usar_preco_prazo,                                              ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_busca_cep, 8) as empc_busca_cep,                      ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_token_hubdev,                                                  ');

    Query.SQL.Add('    tb_emp_conf_cadastros.empc_whatsup_ip,                                                    ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_whatsup_porta,                                                 ');
    Query.SQL.Add('    tb_emp_conf_cadastros.EMPC_WHATSUP_PASTA,                                                 ');
    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.EMPC_WHATSUP_TIPO, ''A'') as EMPC_WHATSUP_TIPO,            ');

    Query.SQL.Add('    coalesce(tb_emp_conf_cadastros.empc_usa_ret, ''N'') as empc_usa_ret,                      ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_inicio_ret,                                                    ');
    Query.SQL.Add('    (tb_emp_conf_cadastros.empc_inicio_ret - tb_emp_conf_cadastros.empc_base_custo_medio_ret) as empc_base_custo_medio_ret,  ');
    Query.SQL.Add('    tb_emp_conf_cadastros.empc_qual_preco_ret,                                                ');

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
    Query.SQL.Add('   tb_emp_conf_nfe.empn_tipo_nfse,                                                           ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_tipo_envio,                                                          ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_ws_chave_aut_nfse,                                                   ');
    Query.SQL.Add('   tb_emp_conf_nfe.empn_ws_chave_acesso_nfse,                                                ');

    Query.SQL.Add('    tb_emp_contador.econ_nome,                                                                ');
    Query.SQL.Add('    tb_emp_contador.econ_cpf,                                                                 ');
    Query.SQL.Add('    tb_emp_contador.econ_email,                                                               ');
    Query.SQL.Add('    coalesce(tb_emp_contador.econ_aut_xml, ''N'') as econ_aut_xml,                            ');
    Query.SQL.Add('    empn_ws_uf_nfce,                                                                          ');
    Query.SQL.Add('    empn_ws_ambiente_nfce,                                                                    ');
    Query.SQL.Add('    empn_ws_ssl_type_nfce,                                                                    ');
    Query.SQL.Add('    empn_id_csc_nfce,                                                                         ');
    Query.SQL.Add('    empn_CSC_nfce,                                                                            ');
    Query.SQL.Add('    empn_geral_forma_emissao_nfce,                                                            ');
    Query.SQL.Add('    empn_geral_salvar_resposta_nfce,                                                          ');
    Query.SQL.Add('    empn_geral_arq_resposta_nfce,                                                             ');
    Query.SQL.Add('    empn_modelo_nfce,                                                                         ');
    Query.SQL.Add('    empn_motivo_cont_nfce,                                                                    ');
    Query.SQL.Add('    empn_nfce_preview,                                                                        ');
    Query.SQL.Add('    empn_nfce_escolher_impressora,                                                            ');
    Query.SQL.Add('    empn_campos_fat_obrig_nfce,                                                               ');
    Query.SQL.Add('    empn_cod_nat_oper_nfce,                                                                   ');
    Query.SQL.Add('    coalesce(empn_nfce_calc_pis_cofins, ''N'') as empn_nfce_calc_pis_cofins,                  ');
    Query.SQL.Add('    coalesce(tb_emp_conf_nfe.empn_assincrono_sincrono, ''N'') as empn_assincrono_sincrono,    ');
    Query.SQL.Add('    tb_emp_resp_tecnico.emrt_cnpj,                                                            ');
    Query.SQL.Add('    tb_emp_resp_tecnico.emrt_nome,                                                            ');
    Query.SQL.Add('    tb_emp_resp_tecnico.emrt_email,                                                           ');
    Query.SQL.Add('    tb_emp_resp_tecnico.emrt_telefone,                                                        ');
    Query.SQL.Add('    tb_emp_resp_tecnico.emrt_id_csrt,                                                         ');
    Query.SQL.Add('    tb_emp_resp_tecnico.emrt_csrt,                                                            ');
    Query.SQL.Add('   coalesce(tb_emp_conf_imendes.empi_ativar, ''N'') as empi_ativar,                          ');
    Query.SQL.Add('   tb_emp_conf_imendes.empi_cnpj,                                                            ');
    Query.SQL.Add('   tb_emp_conf_imendes.empi_login,                                                           ');
    Query.SQL.Add('   tb_emp_conf_imendes.empi_senha,                                                           ');
    Query.SQL.Add('   tb_emp_conf_imendes.empi_ambiente,                                                        ');
    Query.SQL.Add('   coalesce(tb_emp_conf_imendes.empi_qtde_reg, 500) as empi_qtde_reg,                        ');
    Query.SQL.Add('   coalesce(tb_emp_conf_imendes.empi_regime_especial, ''N'') as empi_regime_especial,        ');
    Query.SQL.Add('   tb_emp_conf_imendes.empi_tipo_regime_normal,                                              ');
    Query.SQL.Add('   coalesce(tb_emp_conf_imendes.empi_reducao_bc_icms, ''N'') as empi_reducao_bc_icms         ');
    Query.SQL.Add('from tb_empresa                                                                               ');
    Query.SQL.Add('   left outer join tb_emp_conf_nfe on (tb_empresa.emp_id = tb_emp_conf_nfe.empn_empresa)      ');
    Query.SQL.Add('   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.cid_id)                    ');
    Query.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                     ');
    Query.SQL.Add('   left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id)                           ');
    Query.SQL.Add('   left outer join tb_emp_conf_cadastros on (tb_empresa.emp_id = tb_emp_conf_cadastros.empc_empresa) ');
    Query.SQL.Add('   left outer join tb_emp_contador on (tb_empresa.emp_id = tb_emp_contador.econ_empresa)      ');
    Query.SQL.Add('   left outer join tb_emp_resp_tecnico on (tb_empresa.emp_id = tb_emp_resp_tecnico.emrt_empresa)     ');
    Query.SQL.Add('   left outer join tb_emp_conf_imendes on (tb_empresa.emp_id = tb_emp_conf_imendes.empi_empresa) ');

    Query.SQL.Add('where                                                                                        ');
    Query.SQL.Add('  (tb_empresa.emp_id = :emp_id)                                                              ');
    Query.ParamByName('emp_id').AsInteger := id_empresa;

    Query.Open;
    EmpId                     := Query.FieldByName('emp_id').AsInteger;
    EmpTipoEmpresa            := Query.FieldByName('emp_tipo_empresa').AsString;
    EmpFantasia               := Query.FieldByName('emp_fantasia').AsString;
    EmpRazao_social           := Query.FieldByName('emp_razao_social').AsString;
    EmpCnpj                   := Query.FieldByName('emp_cnpj').AsString;
    EmpCrt                    := Query.FieldByName('emp_crt').AsInteger;

    if (EmpCrt = 1) or (EmpCrt = 4) then
      EmpCrtSN         := 1
    else
      EmpCrtSN         := 0;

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
    EmpCpfResponsavel         := Query.FieldByName('emp_cpf_responsavel').AsString;
    EmpDt_instituicao         := Query.FieldByName('emp_dt_instituicao').AsDateTime;
    EmpObservacao             := Query.FieldByName('emp_observacao').AsString;
    EmpCaminhoDocFiscais      := Query.FieldByName('emp_caminho_doc_fiscais').AsString;
    EmpGerar61R               := Query.FieldByName('emp_gerar_61r').AsString;
    EmpGerarCST_CSON          := Query.FieldByName('emp_gerar_cst_cson').AsString;
    EmpVersaoIBPT             := Query.FieldByName('emp_versao_ibpt').AsString;
    EmpSerial                 := Query.FieldByName('emp_serial').AsString;
    CidNome                   := Query.FieldByName('cid_nome').AsString;
    EstSigla                  := Query.FieldByName('est_sigla').AsString;
    CidCodigoMunicipio        := Query.FieldByName('cid_codigo_municipio').AsString;
    EmpClassificaoIPI         := Query.FieldByName('emp_classificacao_ipi').AsString;
    EmpValidarLicenca         := Query.FieldByName('emp_validar_licenca').AsString;
    EmpCNAE                   := Query.FieldByName('emp_cnae').AsString;

    if not(Query.FieldByName('emp_logo').AsString = EmptyStr) then
    begin
      EmpLogo := Query.CreateBlobStream((Query.FieldByName('emp_logo') as TBlobField), bmRead);
    end
    else
      EmpLogo := nil;

    EmpHrAbertura             := Query.FieldByName('emp_hora_inicial').AsDateTime;
    EmpHrFechamento           := Query.FieldByName('emp_hora_final').AsDateTime;
    EmpHrIntervalo            := Query.FieldByName('emp_hora_intervalo').AsInteger;

    EmpnGeralFormaEmissao         := Query.FieldByName('empn_geral_forma_emissao').AsInteger;
    EmpnDtHrCont                  := Query.FieldByName('empn_dt_hr_cont').AsDateTime;
    EmpnMotivoCont                := Query.FieldByName('empn_motivo_cont').AsString;
    EmpnGeralLogo                 := Query.FieldByName('empn_geral_logo').AsString;
    EmpnGeralSalvarResposta       := Query.FieldByName('empn_geral_salvar_resposta').AsString;
    EmpnGeralArquivosResposta     := Query.FieldByName('empn_geral_arquivos_resposta').AsString;
    EmpnGeralArquivosSchema       := Query.FieldByName('empn_geral_arquivos_schema').AsString;
    EmpnCertificadoCaminho        := Query.FieldByName('empn_certificado_caminho').AsString;
    EmpnCertificadoSerial         := Query.FieldByName('empn_certificado_serial').AsString;
    EmpnCertificadoSenha          := Query.FieldByName('empn_certificado_senha').AsString;
    EmpnValidadeCertificado       := Query.FieldByName('empn_certificado_vcto').AsDateTime;

    EmpnCertificadoTimeOut        := Query.FieldByName('empn_certificado_timeout').AsInteger;

    EmpnCertificadoSSLLib         := Query.FieldByName('empn_certificado_ssllib').AsInteger;
    EmpnCertificadoSSLCryptLib    := Query.FieldByName('empn_certificado_sslcryptlib').AsInteger;
    EmpnCertificadoSSLHttpLib     := Query.FieldByName('empn_certificado_sslhttplib').AsInteger;
    EmpnCertificadoSSLXmlSignLib  := Query.FieldByName('empn_certificado_sslxmlsignlib').AsInteger;

    EmpnCaminhoXMLRecebido        := Query.FieldByName('empn_caminho_xml_recebido').AsString;
    EmpnWsUf                      := Query.FieldByName('empn_ws_uf').AsString;
    EmpnWsAmbiente                := Query.FieldByName('empn_ws_ambiente').AsInteger;
    EmpnWsProxyHost               := Query.FieldByName('empn_ws_proxy_host').AsString;
    EmpnWsProxyPorta              := Query.FieldByName('empn_ws_proxy_porta').AsString;
    EmpnWsProxyUsuario            := Query.FieldByName('empn_ws_proxy_usuario').AsString;
    EmpnWsProxySenha              := Query.FieldByName('empn_ws_proxy_senha').AsString;
    EmpnWsSSLType                 := Query.FieldByName('empn_ws_ssl_type').AsString;
    EmpnNFePreview                := Query.FieldByName('empn_nfe_preview').AsString;
    EmpnNFeEscolherImpressora     := Query.FieldByName('empn_nfe_escolher_impressora').AsString;
    EmpnNFeNrVias                 := Query.FieldByName('empn_nfe_nr_vias').AsInteger;
    EmpnICMSPartilhaUfDest        := Query.FieldByName('empn_icms_partilha_uf_dest').AsCurrency;
    EmpnCamposFatObrig            := Query.FieldByName('empn_campos_fat_obrig').AsString;
    EmpnGerarTagRepasseICMS       := Query.FieldByName('empn_gerar_tag_repasse_icms').AsString;
    EmpnSerieNFe                  := Query.FieldByName('empn_serie_nfe').AsInteger;
    EmpnVenderEstNegNFe           := Query.FieldByName('empn_vender_estoque_negativo').AsString;
    EmpnVersaoNFCe                := Trim(Query.FieldByName('empn_versao_nfce').AsString);
    EmpnVersaoQRCode              := Trim(Query.FieldByName('empn_versao_qrcode').AsString);
    EmpnVersaoNFe                 := Query.FieldByName('empn_versao_nfe').AsString;

    EmpcHerda                       := Query.FieldByName('empc_herda').AsString;
    EmpcHerdaCliente                := Query.FieldByName('empc_herda_cliente').AsString;
    EmpcHerdaProduto                := Query.FieldByName('empc_herda_produto').AsString;
    EmpcHerdaVendedor               := Query.FieldByName('empc_herda_vendedor').AsString;
    EmpcEmpresaHerda                := Query.FieldByName('empc_empresa_herda').AsInteger;
    EmpcHerdaTransportador          := Query.FieldByName('empc_herda_transportador').AsString;
    EmpcHerdaFornecedor             := Query.FieldByName('empc_herda_fornecedor').AsString;
    EmpcHerdaFormaPagto             := Query.FieldByName('empc_herda_forma_pagto').AsString;
    EmpcHerdaTabela                 := Query.FieldByName('empc_herda_tabela').AsString;
    EmpcAumentoTablet               := Query.FieldByName('empc_aumento_tablet').AsCurrency;
    EmpcEstoqueDeposito             := Query.FieldByName('empc_estoque_deposito').AsString;
    EmpcEstoqueLoja                 := Query.FieldByName('empc_estoque_loja').AsString;
    EmpcCaminhoFotosProd            := Query.FieldByName('empc_caminho_fotos_prod').AsString;
    EmpcValidarDadosFiscais         := Query.FieldByName('empc_validar_dados_fiscais').AsString;
    EmpcInformarCodProduto          := Query.FieldByName('empc_informar_cod_produto').AsString;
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
    EmpcExcluirCMSBC                := Query.FieldByName('empc_exlcuir_icms_bc').AsString;
    EmpcDescICMSCustoMedio          := Query.FieldByName('empc_desc_icms_custo_medio').AsString;
    EmpcUsarPrecoPrazoProduto       := Query.FieldByName('empc_usar_preco_prazo').AsString;

    EmpcUsaRet                      := Query.FieldByName('empc_usa_ret').AsString;
    EmpcInicioRet                   := Query.FieldByName('empc_inicio_ret').AsDateTime;
    EmpcBasePrecoRet                := Query.FieldByName('empc_base_custo_medio_ret').AsDateTime;
    EmpcQualPrecoRet                := Query.FieldByName('empc_qual_preco_ret').AsString;

    EmpcRecCaixa                    := Query.FieldByName('empc_rec_caixa').AsInteger;
    EmpcRecJuros                    := Query.FieldByName('empc_rec_juros').AsCurrency;
    EmpcRecMulta                    := Query.FieldByName('empc_rec_multa').AsCurrency;
    EmpcPagCaixa                    := Query.FieldByName('empc_pag_caixa').AsInteger;
    EmpcValidarCaixa                := Query.FieldByName('empc_validar_caixa').AsString;
    EmpcCaixaPadrao                 := Query.FieldByName('empc_caixa_padrao').AsInteger;

    EmpcRecPlanoContas              := Query.FieldByName('empc_rec_plano_contas').AsInteger;
    EmpcPagPlanoContas              := Query.FieldByName('empc_pag_plano_contas').AsInteger;
//    EmpcSaldoExeAnt                 := Query.FieldByName('empc_saldo_exe_ant').AsInteger;
    EmpcContaEstLoja                := Query.FieldByName('empc_conta_est_loja').AsInteger;
    EmpcContaEstDep                 := Query.FieldByName('empc_conta_est_dep').AsInteger;
    EmpcContaCustoLoja              := Query.FieldByName('empc_conta_custo_loja').AsInteger;
    EmpcContaCustoDep               := Query.FieldByName('empc_conta_custo_dep').AsInteger;
    EmpcContaChequeRec              := Query.FieldByName('empc_conta_cheque_rec').AsInteger;
    EmpcContaMoraJuros              := Query.FieldByName('empc_conta_mora_juros').AsInteger;
    EmpcContaCreditoCli             := Query.FieldByName('empc_conta_credito_cli').AsInteger;
    EmpcContaChequeEmit             := Query.FieldByName('empc_conta_cheque_emit').AsInteger;
    EmpcContaMoraJurosPg            := Query.FieldByName('empc_conta_mora_juros_pg').AsInteger;
    EmpcContaCreditoForn            := Query.FieldByName('empc_conta_credito_forn').AsInteger;
    EmpcContaDescRec                := Query.FieldByName('empc_conta_desc_rec').AsInteger;
    EmpcContaDescConcedido          := Query.FieldByName('empc_conta_desc_concedido').AsInteger;
    EmpcContaResiduoRec             := Query.FieldByName('empc_conta_residuo_rec').AsInteger;
    EmpcContaResiduoPag             := Query.FieldByName('empc_conta_residuo_pag').AsInteger;
    EmpcContaDespBancaria           := Query.FieldByName('empc_conta_desp_bancaria').AsInteger;
    EmpcContaDespBancaria           := Query.FieldByName('empc_conta_desp_bancaria').AsInteger;
    EmpcCliForUnificados            := Query.FieldByName('empc_cli_for_unificados').AsString;

    EmpcObrigarPlanoContas          := Query.FieldByName('empc_obrigar_plano_contas').AsString;
    EmpcTipoPlanoContas             := Query.FieldByName('empc_tipo_plano_contas').AsString;

    EmpcSemiJoiaAtacado             := Query.FieldByName('empc_perc_atacado_semijoias').AsCurrency;
    EmpcSemiJoiaVarejo              := Query.FieldByName('empc_perc_varejo_semijoias').AsCurrency;
    EmpcSemiJoiaShopping            := Query.FieldByName('empc_perc_shop_semijoias').AsCurrency;

    EmpcExpEmpresa                  := Query.FieldByName('empc_exp_empresa').AsInteger;
    EmpcExpCliente                  := Query.FieldByName('empc_exp_cliente').AsInteger;
    EmpcExpNatOper                  := Query.FieldByName('empc_exp_nat_oper').AsInteger;
    EmpcExpVendedor                 := Query.FieldByName('empc_exp_vendedor').AsInteger;
    EmpcExpConferente               := Query.FieldByName('empc_exp_conferente').AsInteger;
    EmpcBuscaCEP                    := Query.FieldByName('empc_busca_cep').AsInteger;
    EmpcExpEmpAntiga                := Query.FieldByName('empc_exp_caminho_emp_antiga').AsString;
    EmpcExpEmpNova                  := Query.FieldByName('empc_exp_caminho_emp_nova').AsString;

    TokenHubDev                    := Query.FieldByName('empc_token_hubdev').AsString;

    EmpnCaminhoLOG                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\LOG\';
    EmpnCaminhoNFe                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\NFE\';
    EmpnCaminhoCanc                 := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\NFE\';
    EmpnCaminhoInu                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\NFE';
    EmpnCaminhoDPEC                 := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\NFE\';
    EmpnCaminhoCCE                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\NFE\';
    EmpnCaminhoMDE                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\NFE';
    EmpnCaminhoEVENTO               := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\NFE\';
    EmpnCaminhoPDF                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\PDF\';

    EmpnGeralFormaEmissaoMDFe       := Query.FieldByName('empn_geral_forma_emissao_mdfe').AsInteger;
    EmpnGeralSalvarRespostaMDFe     := Query.FieldByName('empn_geral_salvar_resposta_mdfe').AsString;
    EmpnGeralArquivosRespostaMDFe   := Query.FieldByName('empn_geral_arq_resposta_mdfe').AsString;
    EmpnModeloMDFe                  := Query.FieldByName('empn_modelo_mdfe').AsInteger;
    EmpnSerieMDFe                   := Query.FieldByName('empn_serie_mdfe').AsInteger;
    EmpnRNTRCMDFe                   := Query.FieldByName('empn_rntrc_mdfe').AsString;
    EmpnCIOTMDFe                    := Query.FieldByName('empn_ciot_mdfe').AsString;
    EmpnTipoEmitenteMDFe            := Query.FieldByName('empn_tipo_emitente_mdfe').AsInteger;
    EmpnTipoCargaMDFe               := Query.FieldByName('empn_tipo_carga_mdfe').AsInteger;
    EmpnMotivoContMDFe              := Query.FieldByName('empn_motivo_cont_mdfe').AsString;
    EmpnCaminhoLOGMDFe              := EmpnGeralArquivosRespostaMDFe + '\XML\LOG\';
    EmpnCaminhoMDFe                 := EmpnGeralArquivosRespostaMDFe + '\XML\MDFE\';
    EmpnCaminhoCancMDFe             := EmpnGeralArquivosRespostaMDFe + '\XML\MDFE\';
    EmpnCaminhoMDEMDFe              := EmpnGeralArquivosRespostaMDFe + '\XML\';
    EmpnCaminhoEVENTOMDFe           := EmpnGeralArquivosRespostaMDFe + '\XML\';
    EmpnCaminhoPDFMDFe              := EmpnGeralArquivosRespostaMDFe + '\PDF\';
    EmpnCaminhoENCMDFe              := TGlobal.GetInstance.EmpnGeralArquivosRespostaMDFe + '\XML\MDFE\';

    EmpnWsUfNFCe                    := Query.FieldByName('empn_ws_uf_nfce').AsString;
    EmpnWsAmbienteNFCe              := Query.FieldByName('empn_ws_ambiente_nfce').AsInteger;
    EmpnWsSSLTypeNFCe               := Query.FieldByName('empn_ws_ssl_type_nfce').AsString;
    EmpnIdCSCNFCe                   := Query.FieldByName('empn_id_csc_nfce').AsString;
    EmpnCSCNFCe                     := Query.FieldByName('empn_CSC_nfce').AsString;
    EmpnGeralFormaEmissaoNFCe       := Query.FieldByName('empn_geral_forma_emissao_nfce').AsInteger;
    EmpnGeralSalvarRespostaNFCe     := Query.FieldByName('empn_geral_salvar_resposta_nfce').AsString;
    EmpnGeralArquivosRespostaNFCe   := Query.FieldByName('empn_geral_arq_resposta_nfce').AsString;
    EmpnModeloNFCe                  := Query.FieldByName('empn_modelo_nfce').AsInteger;
    EmpnMotivoContNFCe              := Query.FieldByName('empn_motivo_cont_nfce').AsString;
    EmpnCaminhoLOGNFCe              := EmpnGeralArquivosRespostaNFCe + '\XML\LOG\';
    EmpnCaminhoNFCe                 := EmpnGeralArquivosRespostaNFCe + '\XML\NFCE\';
    EmpnCaminhoCancNFCe             := EmpnGeralArquivosRespostaNFCe + '\XML\NFCE\';
    EmpnCaminhoMDENFCe              := EmpnGeralArquivosRespostaNFCe + '\XML\';
    EmpnCaminhoEVENTONFCe           := EmpnGeralArquivosRespostaNFCe + '\XML\';
    EmpnCaminhoPDFNFCe              := EmpnGeralArquivosRespostaNFCe + '\PDF\';
    EmpnCaminhoENCNFCe              := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\XML\NFCE\';
    EmpnNFCePreview                 := Query.FieldByName('empn_nfce_preview').AsString;
    EmpnNFCeSetup                   := Query.FieldByName('empn_nfce_escolher_impressora').AsString;
    EmpnCamposFatObrigNFCe          := Query.FieldByName('empn_campos_fat_obrig_nfce').AsString;
    EmpnCodNatOperNFCe              := Query.FieldByName('empn_cod_nat_oper_nfce').AsInteger;
    EmpnCalcPisCofinsNFCe           := Query.FieldByName('empn_nfce_calc_pis_cofins').AsString;
    EmpnPisCofinsPadraoNFCe         := Query.FieldByName('empn_nfce_pis_cofins_padrao').AsString;
    EmpnAssincronoSincrono          := Query.FieldByName('empn_assincrono_sincrono').AsString;
    EmpnMensagemRodapeDanfe         := Query.FieldByName('emp_mensagem_danfe').AsString;

    EmpnGeralFormaEmissaoCTe       := Query.FieldByName('empn_geral_forma_emissao_cte').AsInteger;
    EmpnMotivoContCTe              := Query.FieldByName('empn_motivo_cont_cte').AsString;
    EmpnGeralSalvarRespostaCTe     := Query.FieldByName('empn_geral_salvar_resposta_cte').AsString;
    EmpnGeralArquivosRespostaCTe   := Query.FieldByName('empn_arq_resposta_cte').AsString;
    EmpnModeloCTe                  := Query.FieldByName('empn_modelo_cte').AsInteger;
    EmpnSerieCTe                   := Query.FieldByName('empn_serie_cte').AsInteger;
    EmpnCaminhoInu                  := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\';

    EmpnNrViasNfse          := Query.FieldByName('empn_nr_vias_nfse').AsInteger;
    EmpnDialogNfse          := Trim(Query.FieldByName('empn_dialog_nfse').AsString);
    EmpnPreviewNfse         := Trim(Query.FieldByName('empn_preview_nfse').AsString);
    EmpnWsFraseNfse         := Trim(Query.FieldByName('empn_ws_frase_nfse').AsString);
    EmpnWsSenhaNfse         := Trim(Query.FieldByName('empn_ws_senha_nfse').AsString);
    EmpnWsUsuarioNfse       := Trim(Query.FieldByName('empn_ws_usuario_nfse').AsString);
    EmpnPrefeituraLogo      := Trim(Query.FieldByName('empn_prefeitura_logo').AsString);
    EmpnPrefeituraNfse      := Trim(Query.FieldByName('empn_prefeitura_nfse').AsString);
    EmpnArqIniNfse          := Trim(Query.FieldByName('empn_arq_ini_nfse').AsString);
    EmpnArqReportFfse       := Trim(Query.FieldByName('empn_arq_report_nfse').AsString);
    EmpnArqSchemaNfse       := Trim(Query.FieldByName('empn_arq_schema_nfse').AsString);
    EmpnSalvarRespostaNfse  := Trim(Query.FieldByName('empn_salvar_resposta_nfse').AsString);
    EmpnArquivoRespostaNfse := Trim(Query.FieldByName('empn_arquivo_resposta_nfse').AsString);
    EmpnTipoNFSe            := Query.FieldByName('empn_tipo_nfse').AsString;
    EmpnTipoEnvio           := Query.FieldByName('empn_tipo_envio').AsString;
    EmpnWSChaveAutNFSe      := Query.FieldByName('empn_ws_chave_aut_nfse').AsString;
    EmpnWSChaveAcessoNFSe   := Query.FieldByName('empn_ws_chave_acesso_nfse').AsString;

    EmpnCaminhoLOGNFSe := EmpnArquivoRespostaNfse + '\LOG\';
    EmpnCaminhoPDFNFSe := EmpnArquivoRespostaNfse + '\PDF\';

    EmpnEmailHost                 := Query.FieldByName('empn_email_host').AsString;
    EmpnEmailPorta                := Query.FieldByName('empn_email_porta').AsString;
    EmpnEmailUsuario              := Query.FieldByName('empn_email_usuario').AsString;
    EmpnEmailSenha                := Query.FieldByName('empn_email_senha').AsString;
    EmpnEmailAssunto              := Query.FieldByName('empn_email_assunto').AsString;
    EmpnEmailSSL                  := Query.FieldByName('empn_email_ssl').AsString;
    EmpnEmailTSL                  := Query.FieldByName('empn_email_tsl').AsString;
    EmpnEmailConfirma             := Query.FieldByName('empn_email_confirma').AsString;
    EmpnEmailThread               := Query.FieldByName('empn_email_thread').AsString;
    EmpnEmailReplay               := Trim(Query.FieldByName('empn_email_replay').AsString);
    EmpnEmailReplayNome           := Trim(Query.FieldByName('empn_email_replay_nome').AsString);

    EmpnCaminhoLOGCTe              := EmpnGeralArquivosRespostaCTe + '\XML\LOG\';
    EmpnCaminhoCTe                 := EmpnGeralArquivosRespostaCTe + '\XML\CTE\';
    EmpnCaminhoCancCTe             := EmpnGeralArquivosRespostaCTe + '\XML\CTE\';
    EmpnCaminhoEVENTOCTe           := EmpnGeralArquivosRespostaCTe + '\XML\';
    EmpnCaminhoPDFCTe              := EmpnGeralArquivosRespostacte + '\PDF\';
    EmpnCaminhoCTe                 := TGlobal.GetInstance.EmpnGeralArquivosRespostaCTe + '\XML\CTE\';
    EmpnCaminhoInuCTe              := TGlobal.GetInstance.EmpnGeralArquivosRespostaCTe + '\XML\';

    EmpcMarkupMin                   := Query.FieldByName('empc_markup_minimo').AsCurrency;
    EmpcMarkupMax                   := Query.FieldByName('empc_markup_maximo').AsCurrency;
    EmpVlrSalarioMinimo             := Query.FieldByName('emp_valor_salario').AsCurrency;

    EmrtIdCSRT                      := Query.FieldByName('emrt_id_csrt').AsInteger;
    EmrtCSRT                        := Query.FieldByName('emrt_csrt').AsString;
    EmrtCNPJ                        := Query.FieldByName('emrt_cnpj').AsString;
    EmrtNome                        := Query.FieldByName('emrt_nome').AsString;
    EmrtEmail                       := Query.FieldByName('emrt_email').AsString;
    EmrtTelefone                    := Query.FieldByName('emrt_telefone').AsString;

    if (EmpCaminhoDocFiscais <> EmptyStr) then
      EmpCaminhoDocFiscais := TGlobal.GetInstance.EmpCaminhoDocFiscais + '\';

    EmpNomeContador             := Query.FieldByName('econ_nome').AsString;
    EmpCpfContador              := Query.FieldByName('econ_cpf').AsString;
    EmpAutXMLContador           := Query.FieldByName('econ_aut_xml').AsString;
    EmpEMailContador            := Query.FieldByName('econ_email').AsString;

    EmpimendesAtivo := Query.FieldByName('empi_ativar').AsString;
    EmpimendesCNPJ := Query.FieldByName('empi_cnpj').AsString;

    if not(Query.FieldByName('empi_login').AsString = EmptyStr) then
    begin
      EmpimendesLOGIN := Query.FieldByName('empi_login').AsString;
      EmpimendesSENHA := Query.FieldByName('empi_senha').AsString;
    end
    else
    begin
      EmpimendesLOGIN := '04871082000109';
      EmpimendesSENHA := 'DQn3di3UiIcu';
    end;

    EmpimendesAMBIENTE := Query.FieldByName('empi_ambiente').AsInteger;
    EmpiRegimeEspecial := Query.FieldByName('empi_regime_especial').AsString;
    EmpiTotRegConsulta := Query.FieldByName('empi_qtde_reg').AsInteger;
    EmpiMendesTpRegNormal := Query.FieldByName('empi_tipo_regime_normal').AsString;
    EmpiMendesReducaoBcICMS := Query.FieldByName('empi_reducao_bc_icms').AsString;

    EmpcWhatsUpIp    := iif(trim(DmBase.WhatsUpIp) <> '',  trim(DmBase.WhatsUpIp), Trim(Query.FieldByName('empc_whatsup_ip').AsString));
    EmpcWhatsUpPorta := iif(trim(DmBase.WhatsUpPorta) <> '',  trim(DmBase.WhatsUpPorta),Trim(Query.FieldByName('empc_whatsup_porta').AsString));
    EmpcWhatsUpPasta := iif(trim(DmBase.WhatsUpPasta) <> '',  trim(DmBase.WhatsUpPasta),Trim(Query.FieldByName('EMPC_WHATSUP_PASTA').AsString));
    EmpcWhatsUpTipo := iif(trim(DmBase.WhatsUpTipo) <> '',  trim(DmBase.WhatsUpTipo),Trim(Query.FieldByName('EMPC_WHATSUP_TIPO').AsString));

    EmpcRecCarenciaDias := Query.FieldByName('empc_rec_carencia_dias').AsInteger;

    //Busco a impressora padrão da nf-e
    ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
    try
      EmpnNFeImpressoraPadrao := ArquivoINI.ReadString('NOTA FISCAL', 'Impressora Padrão', '');
    finally
      ArquivoINI.Free;
    end;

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
  // Se Usuario e Empresa forem igual a Zero não carrega Parametros Usuário
  // Usuário Parmasoft
  if (TGlobal.GetInstance.UsuarioSistema) then
    exit;

  if (TGlobal.GetInstance.Demo) then
    exit;

  // Att Automaticamente tabela Formulario
  UClassFormulario.PreencherTabelaAcoes(pAcoes);

  Query := TFDQuery.Create(nil);
  try
    // limpo todas as permissões
    for i := 0 to 500 do
    begin
      PermissoesUsuario[i].pNomeAcao    := EmptyStr;
      PermissoesUsuario[i].pCaptionAcao := EmptyStr;
      PermissoesUsuario[i].pIncluir     := EmptyStr;
      PermissoesUsuario[i].pExcluir     := EmptyStr;
      PermissoesUsuario[i].pAlterar     := EmptyStr;
      PermissoesUsuario[i].pCancelar    := EmptyStr;
    end;

    for i := 0 to Pred(PAcoes.ActionCount) do
    begin
      if not((PAcoes.Actions[i].Name = 'act_Sis_Sair') or (PAcoes.Actions[i].Name = 'act_Sis_Logoff')) then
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

procedure TGlobal.CarregarPermissoesUsuarioNovo(pAcoes: TActionManager);
var
  Query: TFDQuery;
  I, j: Integer;
begin
  // Att Automaticamente tabela Formulario
  UClassFormulario.PreencherTabelaAcoesNovo(pAcoes);

  // Se Usuario e Empresa forem igual a Zero não carrega Parametros Usuário
  // Usuário Config
  if (TGlobal.GetInstance.UsuarioConfig) then
  begin
    // Varre Action do sistema e habilita todas Ações
    for I := 0 to Pred(pAcoes.ActionCount) do
    begin
      if not((pAcoes.Actions[I].Name = 'act_Sis_Sair') or (pAcoes.Actions[I].Name = 'act_Sis_Logoff')) then
      begin
        TAction(pAcoes.Actions[I]).Visible := True;
        TAction(pAcoes.Actions[I]).Enabled := True;
      end;
    end;

    if (TGlobal.GetInstance.UsuarioConfig) then
      exit;
  end;

  // Usuário Administrador
  if (TGlobal.GetInstance.UsuAdministrador = 'S') then
  begin
    // Varre Action do sistema e habilita todas Ações
    for I := 0 to Pred(pAcoes.ActionCount) do
    begin
      if ((pAcoes.Actions[I].Category = 'Configurações') and not(TGlobal.MaquinaDesenvolvedor)) then
      begin
        TAction(pAcoes.Actions[I]).Visible := False;
        TAction(pAcoes.Actions[I]).Enabled := False;
      end
      else
      if ((pAcoes.Actions[I].Name = 'act_Sis_Sair') or (pAcoes.Actions[I].Name = 'act_Sis_Logoff') or (pAcoes.Actions[I].Name = 'act_Cad_Outros'))
      then
      begin
        TAction(pAcoes.Actions[I]).Visible := True;
        TAction(pAcoes.Actions[I]).Enabled := True;
      end
      else
      begin
        // Alimenta Array PermissoesUsuario com dados para controlar acesso
        // aos botões de inclui, excluir e deletar registros
        TAction(pAcoes.Actions[I]).Visible := True;
        TAction(pAcoes.Actions[I]).Enabled := True;
        PermissoesUsuario[I].pNomeAcao := pAcoes.Actions[I].Name;
        PermissoesUsuario[I].pCaptionAcao := pAcoes.Actions[I].Caption;
        PermissoesUsuario[I].pIncluir := 'S';
        PermissoesUsuario[I].pExcluir := 'S';
        PermissoesUsuario[I].pAlterar := 'S';
        PermissoesUsuario[I].pCancelar := 'S';
        PermissoesUsuario[I].pFiltrar := 'S';
        PermissoesUsuario[I].pOpcoes := 'S';
      end;
      Application.ProcessMessages;
    end;
    exit;
  end;

  Query := TFDQuery.Create(nil);
  try
    // Varre Action do sistema e desabilita todas Ações
    for I := 0 to Pred(pAcoes.ActionCount) do
    begin
      if (pAcoes.Actions[I].Category = 'Configurações') then
      begin
        TAction(pAcoes.Actions[I]).Visible := False;
        TAction(pAcoes.Actions[I]).Enabled := False;
      end
      else
      if not((pAcoes.Actions[I].Name = 'act_Sis_Sair') or (pAcoes.Actions[I].Name = 'act_Sis_Logoff') or
        (pAcoes.Actions[I].Name = 'act_Cad_Outros'))
      then
      begin
        TAction(pAcoes.Actions[I]).Visible := False;
        TAction(pAcoes.Actions[I]).Enabled := False;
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
    while (not(Query.Eof)) do
    begin
      // Alimenta Array PermissoesUsuario com dados para controlar acesso
      // aos botões de inclui, excluir e deletar registros
      PermissoesUsuario[j].pNomeAcao := Query.FieldByName('form_acao').AsString;
      PermissoesUsuario[j].pCaptionAcao := Query.FieldByName('form_descricao').AsString;
      PermissoesUsuario[j].pIncluir := Query.FieldByName('uper_incluir').AsString;
      PermissoesUsuario[j].pExcluir := Query.FieldByName('uper_excluir').AsString;
      PermissoesUsuario[j].pAlterar := Query.FieldByName('uper_alterar').AsString;
      PermissoesUsuario[j].pCancelar := Query.FieldByName('uper_cancelar').AsString;
      for I := 0 to Pred(pAcoes.ActionCount) do // Varre Action do sistema
      begin
        // Habilita a Action se ela estiver dentro da Query
        if TAction(pAcoes.Actions[I]).Name = PermissoesUsuario[j].pNomeAcao then
        begin
          TAction(pAcoes.Actions[I]).Visible := True;
          TAction(pAcoes.Actions[I]).Enabled := True;
          Break;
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
  DMBase.frxMailExport.SmtpHost := TGlobal.GetInstance.EmpnEmailHost;
  DMBase.frxMailExport.SmtpPort := StrToIntDef(TGlobal.GetInstance.EmpnEmailPorta, 0);
  DMBase.frxMailExport.login := TGlobal.GetInstance.EmpnEmailUsuario;
  DMBase.frxMailExport.Password := TGlobal.GetInstance.EmpnEmailSenha;
  DMBase.frxMailExport.FromName := TGlobal.GetInstance.EmpnEmailUsuario;
  DMBase.frxMailExport.FromMail := TGlobal.GetInstance.EmpnEmailUsuario;
  DMBase.frxMailExport.ConfurmReading := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');
end;

function TGlobal.Criptografa(texto: string; chave: integer): String;
var
  cont:integer;
  retorno:string;
begin
  if (trim(texto)=EmptyStr) or (chave=0) then
  begin
    result:=texto;
  end
  else
  begin
    retorno:='';
    for cont:=1 to length(texto) do
    begin
      retorno:=retorno+chr(asciitoint(texto[cont])+chave);
    end;
    result:=StringToHex(retorno);
  end;
end;

function TGlobal.DataExe: String;
var
  vData : TDateTime;
begin
  { Obtendo a data de um executável qualquer. }
  FileAge(Application.ExeName, vData);

  { Obtendo a data do próprio exe }
  FileAge(ParamStr( 0 ), vdata);

  Result := FormatDateTime('dd/mm/yyyy hh:mm', vdata);
end;

function TGlobal.DataSQL(data: TDateTime): String;
begin
   Result := QuotedStr(FormatDateTime('MM/DD/YYYY', data));
end;


function TGlobal.DeletarID(PTabela: string; pID: Integer; pMultiEmpresa: Boolean = True): Integer;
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
  if (trim(texto)=EmptyStr) or (chave=0) then
  begin
    result:=texto;
  end
  else
  begin
    retorno:='';
    for cont:=1 to length(texto) do
    begin
      retorno:=retorno+chr(asciitoint(texto[cont])-chave);
    end;
    result := retorno;
  end;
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
      try
      if not(NovaQuery.Fields[i].FieldName = pCampoID) and not(NovaQuery.Fields[i].ReadOnly) then
        NovaQuery.Fields[i].Value := pQuery.FieldByName(NovaQuery.Fields[i].FieldName).Value;
      except

      end;
    end;
    NovaQuery.Post;
  finally
    FreeAndNil(NovaQuery);
  end;
end;

procedure TGlobal.DuplicarQueryNova(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction; pCampoEmpresa: String; pEmp: Integer);
var
  NovaQuery: TFDQuery;
  I, j: Integer;
  vCampo: TField;
begin
  NovaQuery := TFDQuery.Create(nil);
  try
    NovaQuery.FieldOptions.AutoCreateMode := acCombineAlways;
    NovaQuery.Connection := DMBase.fdconBase;
    NovaQuery.Transaction := pTransacao;
    NovaQuery.Close;
    NovaQuery.SQL.Clear;
    NovaQuery.SQL.Text := pQuery.SQL.Text;
    NovaQuery.Open;
    NovaQuery.Insert;
    NovaQuery.FieldByName(pCampoID).AsInteger := pID;
    if (pCampoEmpresa <> EmptyStr) then
      NovaQuery.FieldByName(pCampoEmpresa).AsInteger := pEmp;

    for I := 0 to NovaQuery.Fields.Count - 1 do
    begin
      vCampo := pQuery.FindField(NovaQuery.Fields[I].FieldName);
      if (vCampo <> Nil) then
      begin
        // Qdo campo for unico ou não quiser copiá-lo colocar tag do field com valor 1
        if not(NovaQuery.Fields[I].FieldName = pCampoID) and not(NovaQuery.Fields[I].FieldName = pCampoEmpresa)
           and not(NovaQuery.Fields[I].ReadOnly)
           and (vCampo.Tag <> 1 )
        then
           NovaQuery.Fields[I].Value := vCampo.Value;
      end;
    end;
    NovaQuery.Post;
  finally
    FreeAndNil(NovaQuery);
  end;
end;

function TGlobal.FormatarCampo(TipoCampo, ValorCampo: string; vUF: string = ''): string;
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
    DMBase.acbrvldrValidar.TipoDocto := docCEP
  else
  if TipoCampo = 'IE' then
  begin
    DMBase.acbrvldrValidar.TipoDocto := docInscEst;
    DMBase.acbrvldrValidar.Complemento := vUF;
  end;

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
      result := Trim(Copy(ipbuffer, 1, 50));
end;

function TGlobal.getSerialHD: String;
var
  DriveLetter : string;
  NotUsed:     DWORD;
  VolumeFlags: DWORD;
  VolumeInfo:  array[0..MAX_PATH] of AnsiChar;
  VolumeSerialNumber: DWORD;
begin
  try
    DriveLetter := GetEnvironmentVariable('SystemDrive');
    GetVolumeInformation(PChar(DriveLetter + '\'),
      nil, SizeOf(VolumeInfo), @VolumeSerialNumber, NotUsed,
      VolumeFlags, nil, 0);
    Result := IntToHex(VolumeSerialNumber, 8);
  except
    Result := '????????';
  end;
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

procedure TGlobal.EnviarComandoImpressora(pComando, pMarca: string; pNomeImpressora: string = '');
var
  vBuffer, vComandoG, vComandoC: ansiString;
  vTexto: TextFile;
  Buffer: array of Char;
  Size: DWORD;
  H: THandle;
  vCaminho: string;
  hPrinter: THandle;
  DocInfo: DOC_INFO_1;
  BytesWritten: DWORD;
  Cmd: array[0..4] of Byte;
begin
  if (pMarca = 'ELGIN') then
  begin
    // Comando ESC p 0 60 120
    Cmd[0] := 27;
    Cmd[1] := 112;
    Cmd[2] := 0;
    Cmd[3] := 60;
    Cmd[4] := 120;

    if OpenPrinter(PChar(pNomeImpressora), hPrinter, nil) then
    try
      DocInfo.pDocName := 'Abrir Gaveta';
      DocInfo.pOutputFile := nil;
      DocInfo.pDatatype := 'RAW';

      if LongBool(StartDocPrinter(hPrinter, 1, @DocInfo)) then
      try
        if LongBool(StartPagePrinter(hPrinter)) then
        try
          WritePrinter(hPrinter, @Cmd[0], SizeOf(Cmd), BytesWritten);
        finally
          EndPagePrinter(hPrinter);
        end;
      finally
        EndDocPrinter(hPrinter);
      end;
    finally
      ClosePrinter(hPrinter);
    end
  end
  else
  begin
    if (pMarca = 'BEMATECH') then
    begin
      vComandoG := #27 + #118;
      vComandoC := #27 + #109;
    end
    else
    if (pMarca = 'DARUMA') then
    begin
      vComandoG := #27 + 'p';
      vComandoC := #27 + 'p';
    end;

    H := GetImpressora;
    try
      try
        if (pComando = 'G') then
          vBuffer := vComandoG
        else
        if (pComando = 'C') then
          vBuffer := vComandoC;
      finally
        Buffer := nil;
      end;
    finally
      ClosePrinter(H);
    end;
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

function TGlobal.iif(Condicao: Boolean; RetornaTrue,
  RetornaFalse: Variant): Variant;
begin
  if (Condicao) then
    Result := RetornaTrue
  else
    Result := RetornaFalse;
end;

function TGlobal.MostraData(pMostrarDia: Boolean = True): string;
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

  if (pMostrarDia) then
    MostraData := StrDiaSemana + ' ' + DateToStr(DtHoje)
  else
    MostraData := DateToStr(DtHoje);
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

function TGlobal.RetornarCorpoSql(objeto: TObject; pCorpoTodo: Boolean = False): String;
var
	posicaoFinal: Integer;
	corpoSQL: String;
	sqlComponente: String;
begin
  if(objeto.ClassName = 'TFDQuery')then
    sqlComponente := TFDQuery(objeto).SQL.Text;
	// -------------------------
	// RETORNANDO SQL INFORMADO
	// -------------------------
  if (pCorpoTodo = False) then
  begin
    posicaoFinal := 0;
    posicaoFinal := POS('WHERE', UpperCase(sqlComponente)) - 1;

    if (posicaoFinal <= 0) then
      posicaoFinal := POS('ORDER', UpperCase(sqlComponente)) - 1;

    if (posicaoFinal <= 0) then
      posicaoFinal := length(sqlComponente);

    corpoSQL := Copy(sqlComponente, 1, posicaoFinal) + ' ' ;
  end
  else
    corpoSQL := sqlComponente;

	Result   := (corpoSQL);
end;

// Quando pUltimoWhere True retorna sql até encontrar ultimo Where, qdo False retorna sql até encontrar primeiro Where
function TGlobal.RetornarCorpoSqlNovo(objeto: TObject; pUltimoWhere: Boolean = True): String;
var
  posicaoFinal: Integer;
  corpoSQL: String;
  sqlComponente, sqlReverso: String;
begin
  if (objeto.ClassName = 'TFDQuery') then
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

    corpoSQL := Copy(sqlReverso, posicaoFinal, length(sqlReverso)) + ' ';
    corpoSQL := Copy(ReverseString(corpoSQL), 1, length(corpoSQL) - Integer(iif(posicaoFinal > 0, 5, 0))) + ' ';
  end
  else
  begin
    posicaoFinal := 0;
    posicaoFinal := POS('WHERE', UpperCase(sqlComponente)) - 1;
    if (posicaoFinal <= 0) then
      posicaoFinal := POS('ORDER', UpperCase(sqlComponente)) - 1;

    if (posicaoFinal <= 0) then
      posicaoFinal := length(sqlComponente);

    corpoSQL := Copy(sqlComponente, 1, posicaoFinal) + ' ';
  end;
  // posicaoFinal := POS('WHERE', UpperCase(sqlComponente)) - 1;
  // if (posicaoFinal <= 0) then
  // posicaoFinal := POS('ORDER', UpperCase(sqlComponente)) - 1;
  //
  // if (posicaoFinal <= 0) then
  // posicaoFinal := length(sqlComponente);
  //
  // corpoSQL := Copy(sqlComponente, 1, posicaoFinal) + ' ' ;
  Result := (corpoSQL);
end;

function TGlobal.RetornarImpressoraArqIni: String;
var
  ArquivoINI: TIniFile;
  servidor, banco, vendorLib: String;
begin
  ArquivoINI := TIniFile.Create(DMBase.caminhoINI);
  try
    Result := ArquivoINI.ReadString('PDV', 'IMPRESSORAPADRAO', '');
  finally
    ArquivoINI.Free;
  end;
end;

function TGlobal.RetornarInscUF(pUF: String): String;
var
  Query: TFDQuery;
  vIE: String;
begin
  vIE := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select TB_EMPRESA_IE.IE_INSC_ESTADUAL  ');
    Query.SQL.Add(' from TB_EMPRESA_IE                     ');
    Query.SQL.Add(' where                                  ');
    Query.SQL.Add(' TB_EMPRESA_IE.IE_EMPRESA = :IE_EMPRESA ');
    Query.SQL.Add(' and                                    ');
    Query.SQL.Add(' TB_EMPRESA_IE.IE_UF = :IE_UF           ');

    Query.ParamByName('IE_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('IE_UF').AsString   := pUF;

    Query.Open;
    if (Query.RecordCount > 0) then
      vIE := Query.FieldByName('IE_INSC_ESTADUAL').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
    Result := Trim(vIE);
  end;
end;

function TGlobal.RetornarLogoEmpresa: TJPEGImage;
var
  vFoto: TStream;
  vImagem: TJPEGImage;
begin
  if not(Assigned(TGlobal.GetInstance.EmpLogo)) then
    exit;
  // Criando a instância de TBitmap (pode ser JPG tb)
  vImagem := TJPEGImage.Create;
  // Carregando a imagem a partir do stream TStream
  vImagem.LoadFromStream(TGlobal.GetInstance.EmpLogo);

  Result := vImagem;
end;

function TGlobal.RetornarMascaraTelefone(vTelefone: string): string;
begin
  case length(vTelefone) of
    8:
      Result := '9999-9999;0;_'; // 8 digitos SEM DDD (ex: 34552318)
    9:
      Result := '99999-9999;0;_'; // 9 digitos SEM DDD (ex: 991916889)
    10:
      Result := '(99)9999-9999;0;_'; // 8 Digitos (convencional, ex: 7734552318)
    11:
      Result := '(99)99999-9999;0;_'; // 9 Digitos (novos números, ex: 77991916889)
    12:
      Result := '+99(99)9999-9999;0;_'; // Se foram 12 digitos possívelmente digitou a operadora também
    13:
      Result := '+99(99)99999-9999;0;_'; // Se foram 13 digitos possívelmente digitou a operadora também
  else
    Result := EmptyStr; // Mantém na forma que o usuário digitou
  end;
end;

function TGlobal.RetornarNomeImpressoraPadrao: string;
var
  vImpressora: TImpressora;
  vImpressoraIni: String;
begin
  if (TGlobal.GetInstance.UsuImpressora > 0) then
  begin
    vImpressora := UClassImpressoras.RetornaDadosImpressora(TGlobal.GetInstance.UsuImpressora);
    try
      if (vImpressora.ImpId > 0) and (vImpressora.ImpCaminho <> EmptyStr) then
      begin
        Result := vImpressora.ImpCaminho;
        exit;
      end;
    finally
      FreeAndNil(vImpressora);
    end;
  end;

  vImpressoraIni := RetornarImpressoraArqIni;
  if trim(vImpressoraIni) <> '' then
    begin
         Result := vImpressoraIni;
         exit;
    end;

  if (Printer.PrinterIndex > 0) then
  begin
    Result := Printer.Printers[Printer.PrinterIndex];
  end
  else
  begin
    Result := '';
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
  end;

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
  end;

  { se o erro for de violação de chave estrangeira }
  if (Pos('violation of FOREIGN KEY constraint', Msg) > 0) then
  begin
    Tabela := Copy(Msg, (Pos('on table', Msg) + 9), ((Pos('Foreign key', Msg) - 2) - (Pos('on table', Msg) + 9)));
    Delete(Tabela, Pos('TB_', Tabela), 3);
    Delete(Tabela, Pos('"', Tabela), 1);
    Delete(Tabela, Pos('"', Tabela), 1);
    mensagemTraduzida := Format('O registro possui ligação com %s, verifique!'  + #13#10 + Msg, [Tabela]);
  end;
  Result := 'ATENÇÃO !!!' + #13#10 + #13#10 + mensagemTraduzida;

end;

function TGlobal.UltimoSequencial(pTabela: string): Integer;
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
    Query.SQL.Add('and  (tb_sequencial.seq_empresa = :seq_empresa) ');
    Query.SQL.Add(' order by tb_sequencial.seq_sequencial desc ');
    Query.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('seq_tabela').AsString := PTabela;
    Query.Open;
    if (Query.RecordCount > 0) then
      proximo_id := Query.FieldByName('seq_sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function TGlobal.ValidarCampos(var Msg: string; pCampo,
  pValorCampo: string): Boolean;
begin
  if (Trim(pValorCampo) = EmptyStr) then
  begin
    Msg := ' O campo obrigatório ' + pCampo + ' está em branco! - VERIFIQUE';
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

function TGlobal.valorPorExtenso(Vlr: Real; pTipo: string = 'MOEDA'): string;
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

  if (pTipo = 'MOEDA') then
  begin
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
  end;
  valorPorExtenso := s;
end;

function TGlobal.VerificaConexaoInternet: Boolean;
begin
  Result := False;
  if InternetCheckConnection('http://www.google.com/', 1, 0) then
    Result := True
  else
    Result := False;
end;

function TGlobal.VerificaFormularioAberto(AFormClass: TFormClass): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Screen.FormCount - 1 do
  begin
    if Screen.Forms[I] is AFormClass then
    begin
      Result := True;
      Exit;
    end;
  end;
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
  Remove = '|.-(),;/&';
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

procedure TGlobal.VerificarRegistrosDemo(pNomeTabela, pCampo: String);
var
  Query: TFDQuery;
begin
  // VERIFICAR SE ESTA USANDO DEMONSTRAÇÃO, SE ESTIVER LIMITAR 10 REGISTROS NA TABELA
  if not(TGlobal.GetInstance.Demo) then
    Exit;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select count(*) as qtde ');
    Query.SQL.Add(' from  ' + pNomeTabela);
    if (pCampo <> EmptyStr) then
    begin
      Query.SQL.Add(' where ');
      Query.SQL.Add('  (' + pCampo + ' = :empresa) ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    end;
    Query.Open;
    if (Query.FieldByName('qtde').AsInteger >= 10) then
    begin
      raise Exception.Create('Demonstração só permite inclusão de 10 registros.');
    end;;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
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

function TGlobal.BaixarArquivoFTP(pHOST, pUserName, pPassword, pOrigemFTP, pDestino: string;
  pPort: integer): Boolean;
var
  ftp: TIdFTP;
  ms: TMemoryStream;
begin
  ftp := TIdFTP.Create(Application);
  ms := TMemoryStream.Create;
  Result := False;
  try
    ftp.host := pHOST; // Endereço do servidor FTP
    ftp.port := pPort;
    ftp.username := pUserName;
    ftp.password := pPassword;
    ftp.Connect();
    AssErt(ftp.Connected);
    ftp.ChangeDir('/FTP_PARMASOFT/TabelaIBPT'); // Definir a pasta no servidor
    ftp.Get(pOrigemFtp, pDestino, True); // Receber o arquivo do servidor
    Result := True;
  finally
    ms.Free;
    ftp.Free;
  end;
end;

function TGlobal.Logar(empresa, login, senha: string; var msg: string): Boolean;
var
  logou: Boolean;
  vEmpresa, vUsuario: Integer;
  vDataUltLogin: TUsuarioLogin;
  Query: TFDQuery;
begin
  logou := False;
  vEmpresa := 0;
  vUsuario := 0;

  if ((Login = 'CONFIG') and (Senha = 'AJ123')) then
  begin
    TGlobal.GetInstance.UsuarioConfig := False;
    TGlobal.GetInstance.UsuarioSistema := True;
    logou := True;
    Result := Logou;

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
    finally
      Query.Close;
      FreeAndNil(Query);
    end;

    TGlobal.GetInstance.CarregarParametrosSistema(vEmpresa, 0);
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

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_usuario.usu_login ');
    Query.SQL.Add('from tb_usuario ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  tb_usuario.usu_login = :usu_login ');
    Query.ParamByName('usu_login').AsString := login;
    Query.Open;
    if (not(Query.RecordCount > 0)) then
    begin
      msg := ' USUÁRIO NÃO ENCONTRADO';
      result := logou;
      Exit;
    end;

  // Verificar a senha do usuário
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_usuario.usu_id,                                    ');
    Query.SQL.Add('    coalesce(tb_usuario.usu_status, ''A'') as usu_status  ');
    Query.SQL.Add('from tb_usuario                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('  (tb_usuario.usu_login = :usu_login) and                 ');
    Query.SQL.Add('  (tb_usuario.usu_senha = :usu_senha)                     ');
    Query.ParamByName('usu_login').AsString := login;
    Query.ParamByName('usu_senha').AsString := senha;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vUsuario := Query.FieldByName('usu_id').AsInteger;

      if (Query.FieldByName('usu_status').AsString <> 'A') then
      begin
        msg := ' USUÁRIO INATIVO!! ';
        result := logou;
        Exit;
      end;
    end
    else
    begin
      msg := ' SENHA NÃO CONFERE ';
      result := logou;
      Exit;
    end;

  // Verificar se usuário tem acesso à empresa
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

    TGlobal.GetInstance.UsuarioSistema := False;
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
  UClassUsuario.IncluirUsuarioLogin(UsulID);

  Result := logou;
end;

procedure TGlobal.MakeRounded(Control: TWinControl);
var
  R: TRect;
  Rgn: HRGN;
begin
  with Control do
  begin
    R := ClientRect;
    rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, 20, 20);
    Perform(EM_GETRECT, 0, lParam(@r));
    InflateRect(r, -5, -5);
    Perform(EM_SETRECTNP, 0, lParam(@r));
    SetWindowRgn(Handle, rgn, True);
    Invalidate;
  end;
end;

class function TGlobal.MaquinaDesenvolvedor: Boolean;
var
  vSerial: String;
begin
  vSerial := TGlobal.GetInstance.getSerialHD();
  Result := (MatchStr(vSerial, ['F80F889B']));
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

function TGlobal.AbrirLoginSistema(Sender: TComponent): Boolean;
var
  vParametroEmpresa: TParametro;
  vMensagem: string;
begin
//  if (DMBase.TipoEstacao = 'NORMAL') then
//    DMBase.DestruirTelas;

  UClassUsuario.FinalizarUsuarioLogin;
  Result := False;

  if Assigned(FrmSplashAbertura) and (FrmSplashAbertura.Active) then
    FrmSplashAbertura.Close;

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
            MessageDlg('É necessário atualizar os dados da empresa para utilizar o sistema.', mtInformation, [mbOk], 0);
            try
              vParametroEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
              FrmManEmpresa := TFrmManEmpresa.Create(Sender, 'A', vParametroEmpresa);
              if not(FrmManEmpresa.ShowModal = mrOk) then
                exit;
            finally
              FreeAndNil(FrmManEmpresa);
            end;
          end;

          vMensagem := EmptyStr;
          // Se passar na validação Grava Serial
//          if not(TGlobal.GetInstance.UsuarioConfig) and (TLicenca.ValidarLicenca(vMensagem)) then
//          begin
//            if (vMensagem <> EmptyStr) then
//              MessageDlg(vMensagem, mtInformation, [mbOk], 0);
//          end
//          else
//          begin
//            raise Exception.Create(vMensagem);
//          end;
        end;
        Result := True;
      end;
    finally
      FreeAndNil(FrmLogin);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOk], 0);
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

function TGlobal.EnviarEmail(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
Var
  i: integer;
  SMTP: TIdSMTP;
  Msg: TIdMessage;
  SSL: TIdSSLIOHandlerSocketOpenSSL;
begin
  Result := False;
  DMBase.ACBrMail.Clear;
  DMBase.ACBrMail.Host := Host;
  DMBase.ACBrMail.Port := IntToStr(Porta);
  DMBase.ACBrMail.Username := Email;
  DMBase.ACBrMail.Password := Senha;
  DMBase.ACBrMail.From := 'parmasoft@parmasoft.com.br';
  DMBase.ACBrMail.SetSSL := True; // SSL - ConexÃ£o Segura
  DMBase.ACBrMail.SetTLS := False; // Auto TLS
  DMBase.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
  DMBase.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
  DMBase.ACBrMail.Subject := Assunto;
  DMBase.ACBrMail.AltBody.Text := Corpo;
  DMBase.ACBrMail.Body.Text := Corpo;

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
//    SMTP.ReadTimeout   := 10000;
    SSL.SSLOptions.Method := sslvSSLv23;
    SSL.SSLOptions.Mode   := sslmUnassigned;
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

function TGlobal.EnviarEmailAJ(Assunto, Corpo: String; Anexos,
  ListaDestinatarios: TStringList; pUsuario, pEmpresa: Integer): Boolean;
var
  I: Integer;
  vUsuario : TUsuario;
  vEmpresa: TEmpresa;
  vNome: String;
begin
  if pEmpresa = 0 then
     vEmpresa := UClassEmpresa.RetornarDadosEmpresa(TGlobal.GetInstance.EmpId)
  else
     vEmpresa := UClassEmpresa.RetornarDadosEmpresa(pEmpresa);

  Result := False;
  DMBase.ACBrMail.Clear;
  vUsuario := UClassUsuario.RetornarDadosUsuario(pUsuario);

  if (trim(vUsuario.UsuEmailHost) <> EmptyStr) then
  begin
    DMBase.ACBrMail.Host := vUsuario.UsuEmailHost;
    DMBase.ACBrMail.Port := vUsuario.UsuEmailPorta;
    DMBase.ACBrMail.Username := vUsuario.UsuEmailUsuario;
    DMBase.ACBrMail.Password := vUsuario.UsuEmailSenha;
    DMBase.ACBrMail.From := vUsuario.UsuEmailUsuario;
    DMBase.ACBrMail.SetSSL := (vUsuario.UsuEmailSSL = 'S');
    DMBase.ACBrMail.SetTLS := (vUsuario.UsuEmailTSL = 'S');
    DMBase.ACBrMail.ReadingConfirmation := (vUsuario.UsuEmailConfirma = 'S');
    DMBase.ACBrMail.UseThread := (vUsuario.UsuEmailThread = 'S');
    DMBase.ACBrMail.FromName := vUsuario.UsuEmailNome;
  end
  else
  if (trim(TGlobal.GetInstance.UsuEmailHost) <> EmptyStr) then
  begin
    DMBase.ACBrMail.Host := TGlobal.GetInstance.UsuEmailHost;
    DMBase.ACBrMail.Port := TGlobal.GetInstance.UsuEmailPorta;
    DMBase.ACBrMail.Username := TGlobal.GetInstance.UsuEmailUsuario;
    DMBase.ACBrMail.Password := TGlobal.GetInstance.UsuEmailSenha;
    DMBase.ACBrMail.From := TGlobal.GetInstance.UsuEmailUsuario;
    DMBase.ACBrMail.SetSSL := (TGlobal.GetInstance.UsuEmailSSL = 'S');
    DMBase.ACBrMail.SetTLS := (TGlobal.GetInstance.UsuEmailTSL = 'S');
    DMBase.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.UsuEmailConfirma = 'S');
    DMBase.ACBrMail.UseThread := (TGlobal.GetInstance.UsuEmailThread = 'S');
    DMBase.ACBrMail.FromName := TGlobal.GetInstance.UsuEmailNome;
  end
  else
  begin
    DMBase.ACBrMail.Host := vEmpresa.EmpnEmailHost;
    DMBase.ACBrMail.Port := vEmpresa.EmpnEmailPorta;
    DMBase.ACBrMail.Username := vEmpresa.EmpnEmailUsuario;
    DMBase.ACBrMail.Password := vEmpresa.EmpnEmailSenha;
    DMBase.ACBrMail.From := vEmpresa.EmpnEmailUsuario;
    DMBase.ACBrMail.SetSSL := (vEmpresa.EmpnEmailSSL = 'S');
    DMBase.ACBrMail.SetTLS := (vEmpresa.EmpnEmailTSL = 'S');
    DMBase.ACBrMail.ReadingConfirmation := (vEmpresa.EmpnEmailConfirma = 'S');
    DMBase.ACBrMail.UseThread := (vEmpresa.EmpnEmailThread = 'S');
    DMBase.ACBrMail.FromName := vEmpresa.EmpFantasia;
  end;

  DMBase.ACBrMail.Subject := Assunto;
  DMBase.ACBrMail.AltBody.Text := Corpo;
  DMBase.ACBrMail.Body.Text := Corpo;

  if (TGlobal.GetInstance.UsuEmailReplay <> EmptyStr) then
    DMBase.ACBrMail.AddReplyTo(TGlobal.GetInstance.UsuEmailReplay, TGlobal.GetInstance.UsuEmailReplayNome)
  else if (TGlobal.GetInstance.EmpnEmailReplay <> EmptyStr) then
    DMBase.ACBrMail.AddReplyTo(TGlobal.GetInstance.EmpnEmailReplay, TGlobal.GetInstance.EmpnEmailReplayNome);

  DMBase.ACBrMail.MIMEMess.Clear;
  for I := 0 to ListaDestinatarios.Count - 1 do
  begin
    vNome := Trim(ListaDestinatarios[I]);
    if (vNome <> EmptyStr) then
      DMBase.ACBrMail.AddAddress(vNome);
  end;
  // Anexos
  DMBase.ACBrMail.ClearAttachments;
  if Assigned(Anexos) then
  begin
    for I := 0 to Anexos.Count - 1 do
    begin
      DMBase.ACBrMail.AddAttachment(Anexos[I]);
    end;
  end;

  try
    DMBase.ACBrMail.Send(DMBase.ACBrMail.UseThread);
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
  Result := True;
end;

function TGlobal.EnviarEmailRelatorio(Assunto, Corpo: String; Anexos,
  ListaDestinatarios: TStringList; pUsuario, pEmpresa: Integer): Boolean;
var
  I: Integer;
  vUsuario : TUsuario;
  vEmpresa: TEmpresa;
  vNome: String;
begin
  if pEmpresa = 0 then
     vEmpresa := UClassEmpresa.RetornarDadosEmpresa(TGlobal.GetInstance.EmpId)
  else
     vEmpresa := UClassEmpresa.RetornarDadosEmpresa(pEmpresa);

  Result := False;
  DMBase.ACBrMail.Clear;
  vUsuario := UClassUsuario.RetornarDadosUsuario(pUsuario);

  if (trim(vUsuario.UsuEmailHost) <> EmptyStr) then
  begin
    DMBase.ACBrMail.Host := vUsuario.UsuEmailHost;
    DMBase.ACBrMail.Port := vUsuario.UsuEmailPorta;
    DMBase.ACBrMail.Username := vUsuario.UsuEmailUsuario;
    DMBase.ACBrMail.Password := vUsuario.UsuEmailSenha;
    DMBase.ACBrMail.From := vUsuario.UsuEmailUsuario;
    DMBase.ACBrMail.SetSSL := (vUsuario.UsuEmailSSL = 'S');
    DMBase.ACBrMail.SetTLS := (vUsuario.UsuEmailTSL = 'S');
    DMBase.ACBrMail.ReadingConfirmation := (vUsuario.UsuEmailConfirma = 'S');
    DMBase.ACBrMail.UseThread := (vUsuario.UsuEmailThread = 'S');
    DMBase.ACBrMail.FromName := vUsuario.UsuEmailNome;
  end
  else
  if (trim(TGlobal.GetInstance.UsuEmailHost) <> EmptyStr) then
  begin
    DMBase.ACBrMail.Host := TGlobal.GetInstance.UsuEmailHost;
    DMBase.ACBrMail.Port := TGlobal.GetInstance.UsuEmailPorta;
    DMBase.ACBrMail.Username := TGlobal.GetInstance.UsuEmailUsuario;
    DMBase.ACBrMail.Password := TGlobal.GetInstance.UsuEmailSenha;
    DMBase.ACBrMail.From := TGlobal.GetInstance.UsuEmailUsuario;
    DMBase.ACBrMail.SetSSL := (TGlobal.GetInstance.UsuEmailSSL = 'S');
    DMBase.ACBrMail.SetTLS := (TGlobal.GetInstance.UsuEmailTSL = 'S');
    DMBase.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.UsuEmailConfirma = 'S');
    DMBase.ACBrMail.UseThread := (TGlobal.GetInstance.UsuEmailThread = 'S');
    DMBase.ACBrMail.FromName := TGlobal.GetInstance.UsuEmailNome;
  end
  else
  begin
    DMBase.ACBrMail.Host := vEmpresa.EmpnEmailHost;
    DMBase.ACBrMail.Port := vEmpresa.EmpnEmailPorta;
    DMBase.ACBrMail.Username := vEmpresa.EmpnEmailUsuario;
    DMBase.ACBrMail.Password := vEmpresa.EmpnEmailSenha;
    DMBase.ACBrMail.From := vEmpresa.EmpnEmailUsuario;
    DMBase.ACBrMail.SetSSL := (vEmpresa.EmpnEmailSSL = 'S');
    DMBase.ACBrMail.SetTLS := (vEmpresa.EmpnEmailTSL = 'S');
    DMBase.ACBrMail.ReadingConfirmation := (vEmpresa.EmpnEmailConfirma = 'S');
    DMBase.ACBrMail.UseThread := (vEmpresa.EmpnEmailThread = 'S');
    DMBase.ACBrMail.FromName := vEmpresa.EmpFantasia;
  end;

  DMBase.ACBrMail.Subject := Assunto;
  DMBase.ACBrMail.AltBody.Text := Corpo;
  DMBase.ACBrMail.Body.Text := Corpo;

  if (TGlobal.GetInstance.UsuEmailReplay <> EmptyStr) then
    DMBase.ACBrMail.AddReplyTo(TGlobal.GetInstance.UsuEmailReplay, TGlobal.GetInstance.UsuEmailReplayNome)
  else
  if (TGlobal.GetInstance.EmpnEmailReplay <> EmptyStr) then
    DMBase.ACBrMail.AddReplyTo(TGlobal.GetInstance.EmpnEmailReplay, TGlobal.GetInstance.EmpnEmailReplayNome);

  DMBase.ACBrMail.MIMEMess.Clear;
  for I := 0 to ListaDestinatarios.Count - 1 do
  begin
    vNome := Trim(ListaDestinatarios[I]);
    if (vNome <> EmptyStr) then
      DMBase.ACBrMail.AddAddress(vNome);
  end;
  // Anexos
  DMBase.ACBrMail.ClearAttachments;
  if Assigned(Anexos) then
  begin
    for I := 0 to Anexos.Count - 1 do
    begin
      DMBase.ACBrMail.AddAttachment(Anexos[I]);
    end;
  end;

  try
    DMBase.ACBrMail.Send(DMBase.ACBrMail.UseThread);
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
  Result := True;
end;

procedure TGlobal.EnviarMensagemWhats(pTelefone, pMsg: String);
var
  Funcoes: TFuncoesClient;
  vRetorno: String;
  vHint: THintWindow;
begin
  // tratar o tipo de WhatsApp Node ou Antigo
  if (TGlobal.GetInstance.EmpcWhatsUpTipo = 'N') then
    TWppManager.Request(hmPost, wrMensagem, wpAceito, pTelefone, pMsg, '')
  else
  begin
    DMBase.conWhatsUp.Host := TGlobal.GetInstance.EmpcWhatsUpIp;
    DMBase.conWhatsUp.Port := StrToIntDef(TGlobal.GetInstance.EmpcWhatsUpPorta, 0);

    Funcoes := TFuncoesClient.Create(DMBase.conWhatsUp, false);
    try
      try
        vRetorno := Funcoes.waMensagem(pMsg, pTelefone, TGlobal.GetInstance.EmpId);
        if (vRetorno <> '0') then
        begin
          MessageDlg(vRetorno , mtWarning, [mbOK], 0);
        end
        else
        begin
          vHint := TGlobal.GetInstance.MensagemAviso('Whatspp enviado com sucesso!', 1000);
          try
          finally
            FreeAndNil(vHint);
          end;
        end;
      except
        on E : Exception do
        begin
          MessageDlg('Erro ao enviar mensagem Whatsapp. ' + sLineBreak +
                     'Verifique se WhatsUP foi iniciado.' + sLineBreak +
                     'Verifique se o celular ' + Tglobal.GetInstance.FormataTelefone(pTelefone) + ' está correto,' , mtWarning, [mbOK], 0);
        end;
      end
    finally
      FreeAndNil(Funcoes);
    end;
  end;
end;

function TGlobal.ExcelParaStringGrid(pCaminho: String): TStringGrid;
const
  xlCellTypeLastCell = $0000000B;
var
  XLSAplicacao, AbaXLS: OLEVariant;
  RangeMatrix: Variant;
  x, y, k, R: Integer;
  xStringGrid: TStringGrid;
begin
  // Cria Excel- OLE Object
  XLSAplicacao := CreateOleObject('Excel.Application');
  xStringGrid := TStringGrid.Create(nil);
  try
    // Esconde Excel
    XLSAplicacao.Visible := False;
    // Abre o Workbook
    XLSAplicacao.Workbooks.Open(pCaminho);

    { Selecione aqui a aba que você deseja abrir primeiro - 1,2,3,4.... }
    XLSAplicacao.WorkSheets[1].Activate;
    { Selecione aqui a aba que você deseja ativar - começando sempre no 1 (1,2,3,4) }
    AbaXLS := XLSAplicacao.Workbooks[ExtractFileName(pCaminho)].WorkSheets[1];

    AbaXLS.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;
    // Pegar o número da última linha
    x := XLSAplicacao.ActiveCell.Row;
    // Pegar o número da última coluna
    y := XLSAplicacao.ActiveCell.Column;
    // Seta xStringGrid linha e coluna
    xStringGrid.RowCount := x;
    xStringGrid.ColCount := y;
    // Associaca a variant WorkSheet com a variant do Delphi
    RangeMatrix := XLSAplicacao.Range['A1', XLSAplicacao.Cells.Item[x, y]].Value;
    // Cria o loop para listar os registros no TStringGrid
    k := 1;
    repeat
      for R := 1 to y do
      begin
        xStringGrid.Cells[(R - 1), (k - 1)] := RangeMatrix[k, R];
      end;
      Inc(k, 1);
    until k > x;
    RangeMatrix := Unassigned;
    Result := xStringGrid;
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

function TGlobal.ExecutarSQL(Sql: string): string;
var qry: TFDQuery;
begin

  try
    qry := TFDQuery.Create(DMBase.fdconBase);
    qry.Connection := DMBase.fdconBase;
    qry.Transaction := DMBase.fdtrnsBase;

    qry.SQL.Clear;
    qry.SQL.Add(sql);
    qry.ExecSQL;
  finally
    result := 'OK';
    freeAndNil(qry);
  end;
end;

function TGlobal.IsNumerico(S : String) : Boolean;
var
  i: integer;
begin
  Result := TryStrToInt(S, i);
end;

class procedure TGlobal.JsonToDataset(vDataset: TDataSet; pJSON: string);
var
  JObj: TJSONArray;
  vConv : TCustomJSONDataSetAdapter;
begin
  if (pJSON = EmptyStr) then
  begin
    Exit;
  end;

  JObj := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(pJson), 0) as TJSONArray;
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
        Result:= Copy(vTelefone,1,4) + '-' + Copy(vTelefone,5,4);
      end;
    10: //Ex: 3237212121 = (32)3721-2121
      begin
        Result:= '(' + Copy(vTelefone,1,2) + ')' + Copy(vTelefone,3,4) + '-' + Copy(vTelefone,7,4);
      end;
    11: //Ex: 93237212121 = (32)33721-2121
      begin
        Result:= '(' + Copy(vTelefone,1,2) + ')' + Copy(vTelefone,3,5) + '-' + Copy(vTelefone,8,4);
      end;
    12: //Ex: 553237212121 = +55(32)3721-2121
      begin
        Result:= '+' + Copy(vTelefone,1,2) + '(' + Copy(vTelefone,3,2) + ')' + Copy(vTelefone,5,4) + '-' + Copy(vTelefone,9,4);
      end;
    else
      Result:= vTelefone;
  end;
end;

function TGlobal.FrFileExists(FileName: string): boolean;
begin
  // required logic
  Result := FileExists(FileName);
end;

function TGlobal.GerarEAN13(const Codigo12: string): string;
var
  i, SomaImpar, SomaPar, Total, DigVerif: Integer;
begin
  Result := '';
  if Length(Codigo12) <> 12 then Exit;  // Deve ter exatamente 12 dígitos

  SomaImpar := 0;
  SomaPar := 0;
  // Cálculo da direita para esquerda: posições pares (2,4...) x3, ímpares x1
  for i := 12 downto 1 do
  begin
    if ((13 - i) mod 2) = 0 then  // Posição par da direita
      SomaImpar := SomaImpar + StrToInt(Codigo12[i]) * 3
    else
      SomaPar := SomaPar + StrToInt(Codigo12[i]);
  end;
  Total := SomaImpar + SomaPar;
  DigVerif := (10 - (Total mod 10)) mod 10;
  Result := Codigo12 + IntToStr(DigVerif);  // EAN-13 completo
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

procedure ArredondarComponente(Componente: TWinControl; const Radius: SmallInt);
var
  R : TRect;
  Rgn : HRGN;
begin
  with Componente do
  begin
    R := ClientRect;
    rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, 20, 20);
    Perform(EM_GETRECT, 0, lParam(@r));
    InflateRect(r, - 5, - 5);
    Perform(EM_SETRECTNP, 0, lParam(@r));
    SetWindowRgn(Handle, rgn, True);
    Invalidate;
  end;
end;

//Configurações Comandos PosPrinter AcBr
procedure TGlobal.PosPrinterLerImpPadrao();
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'PosPrinter.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     ImpModeloPosPrinter := vINI.ReadInteger('PosPrinter', 'Modelo', ImpModeloPosPrinter);
     ImpPadraoPosPrinter := vINI.ReadString('PosPrinter', 'Impressora', ImpPadraoPosPrinter);
  finally
     vINI.Free ;
  end ;
end;

procedure TGlobal.PosPrinterGravarImpPadrao(pModelo: Integer; pImpressora: string);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'PosPrinter.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteInteger('PosPrinter', 'Modelo', pModelo);
     vINI.WriteString('PosPrinter', 'Impressora', pImpressora);
  finally
     vINI.Free ;
  end ;
end;

function TGlobal.PosPrinterCentralizar(pTexto: string; pTamanho: Integer): string;
var
  i: Integer;
  vCentralizado: String;
begin
  if (pTamanho > Length(pTexto)) then
    begin
      i := trunc((pTamanho - Length(pTexto)) / 2);
      vCentralizado := stringOfchar(' ', i) + pTexto;
    end
  else
    vCentralizado := pTexto;
  Result := vCentralizado;
end;

procedure TGlobal.TrimAppMemorySize;
var
  MainHandle: THandle;
begin
  try
    MainHandle := OpenProcess(PROCESS_ALL_ACCESS, false, GetCurrentProcessID);
    SetProcessWorkingSetSize(MainHandle, $FFFFFFFF, $FFFFFFFF);
    CloseHandle(MainHandle);
  except
  end;
  Application.ProcessMessages;
end;

procedure DestruirSplash();
begin
  if Assigned(FrmSplash) then
  begin
    FrmSplash.Visible := false;
    FrmSplash.Hide;
    FrmSplash.Close;
    FrmSplash.Release;
    FreeAndNil(FrmSplash);
  end;
end;

procedure ConstruiSplash(pMsg, pAcao: String; pProgressBar: Boolean = False);
begin
  if Assigned(FrmSplash) then
    DestruirSplash;

  FrmSplash := TFrmSplash.Create(nil, pMsg, pAcao, pProgressBar);
end;

function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
begin
  if (Condicao) then
    Result := RetornaTrue
  else
    Result := RetornaFalse;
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
  vPar.pInteger10 := 0;

  vPar.pString01 := EmptyStr;
  vPar.pString02 := EmptyStr;
  vPar.pString03 := EmptyStr;
  vPar.pString04 := EmptyStr;
  vPar.pString05 := EmptyStr;
  vPar.pString06 := EmptyStr;
  vPar.pString07 := EmptyStr;
  vPar.pString08 := EmptyStr;
  vPar.pString09 := EmptyStr;
  vPar.pString10 := EmptyStr;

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

  vPar.pTransacao := nil;
end;

function SoNumero(fField : String): String;
var
  I : Byte;
begin
   Result := '';
   for I := 1 To Length(fField) do
       if fField [I] In ['0'..'9'] Then
            Result := Result + fField [I];
end;

function KillTask(sFile: string): Boolean;
var
  verSystem: TOSVersionInfo;
  hdlSnap, hdlProcess: THandle;
  bPath, bLoop: Bool;
  peEntry: TProcessEntry32;
  arrPid: Array [0 .. 1023] of dword;
  iC: dword;
  k, iCount: Integer;
  arrModul: Array [0 .. 299] of char;
  hdlModul: HMODULE;
begin
  Result := False;
  TrimAppMemorySize;
  TerminateProcess(OpenProcess(PROCESS_TERMINATE, False, GetCurrentProcessID), 0);

  Result := True;
end;

procedure TrimAppMemorySize;
var
  MainHandle: THandle;
begin
  try
    MainHandle := OpenProcess(PROCESS_ALL_ACCESS, False, GetCurrentProcessID);
    SetProcessWorkingSetSize(MainHandle, $FFFFFFFF, $FFFFFFFF);
    CloseHandle(MainHandle);
  except
  end;
  Application.ProcessMessages;
end;

function LimparEspacoPonto(fField : String): String;
var
  I : Byte;
begin
   Result := '';
   fField := trim(FField);
   for I := 1 To Length(fField) do
       if (fField [I] <> ' ') and (fField [I] <> '.') Then
            Result := Result + fField [I];
end;

{ TParametro }

class operator TParametro.Initialize(out Dest: TParametro);
begin
  Dest.pInteger01 := 0;
  Dest.pInteger02 := 0;
  Dest.pInteger03 := 0;
  Dest.pInteger04 := 0;
  Dest.pInteger05 := 0;
  Dest.pInteger06 := 0;
  Dest.pInteger07 := 0;
  Dest.pInteger08 := 0;
  Dest.pInteger09 := 0;
  Dest.pInteger10 := 0;
  Dest.pString01 := EmptyStr;
  Dest.pString02 := EmptyStr;
  Dest.pString03 := EmptyStr;
  Dest.pString04 := EmptyStr;
  Dest.pString05 := EmptyStr;
  Dest.pString06 := EmptyStr;
  Dest.pString07 := EmptyStr;
  Dest.pString08 := EmptyStr;
  Dest.pString09 := EmptyStr;
  Dest.pString10 := EmptyStr;
  Dest.pCurrency01 := 0;
  Dest.pCurrency02 := 0;
  Dest.pCurrency03 := 0;
  Dest.pCurrency04 := 0;
  Dest.pCurrency05 := 0;
  Dest.pData01 := 0;
  Dest.pData02 := 0;
  Dest.pData03 := 0;
  Dest.pData04 := 0;
  Dest.pData05 := 0;
  Dest.pBoolean01 := False;
  Dest.pBoolean02 := False;
  Dest.pBoolean03 := False;
  Dest.pBoolean04 := False;
  Dest.pBoolean05 := False;
  Dest.pTransacao := nil;
end;

end.
