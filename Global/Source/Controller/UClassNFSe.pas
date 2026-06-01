unit UClassNFSe;

interface

uses StrUtils, UDMNFSe, UClassGlobal, System.SysUtils, ACBrNFSe, FireDAC.Comp.Client, pcnConversao, pnfsConversao,
  pcnAuxiliar, ACBrValidador, ACBrUtil, SHDocVw, Winapi.msxml, System.Variants, System.Classes, Forms,
  UClassCliente, ACBrDFeSSL, ACBrDFeConfiguracoes, blcksock, Vcl.Dialogs, Winapi.ShellAPI, Winapi.Windows, iniFiles, XMLDoc, XMLIntf;

  type
  TValorTributos = record
    vTribNacionais: Currency;
    vTribEstaduais: Currency;
    vTribMunicipal: Currency;
  end;

  procedure AbrirQuery(pNotaFiscal: Integer; pTransacao: TFDTransaction);
  procedure FecharQuery();
  procedure AtualizarStatusNotaFiscal(pNotaFiscal, pNumeroNFSe: Integer; pStatus: String; pTransacao: TFDTransaction);
  procedure AtualizarEnvioEmailNotaFiscal(pNotaFiscal: Integer; pEmail: String; pTransacao: TFDTransaction);
  function RetornarEmailDestinatario(pNota: integer): string;
  function RetornarXMLNFe(pIdNota: integer): string;
  procedure AbrirQueryListaRecebimentos(pNotaFiscal: Integer);
  function ConfigurarComponenteNFSE(pTipoImpressao: string = 'NORMAL'): Boolean;
  function ConfigurarComponente(): Boolean;
  function VerificarStatus(): Boolean;
  function CalcularTributosAprox(pNotaId: Integer; pTransacao: TFDTransaction): TValorTributos;
  function MontarDadosAdicionaisObrigatoriosNFCe(pNotaFiscal: Integer; pValorTotal: Currency; pTransacao: TFDTransaction): string;
  function PreencherDadosNFSe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction): Boolean;
  procedure AtualizarDadosNFe(pIdNotaFiscal, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pCodVerificacao, pID, pCaminhoXML, pXMLRPS, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
  procedure AtualizarDadosCancNFe(pIdNotaFiscal, pCodRetorno, pCodCancelamento: Integer; pMotivo, pMsgRetorno, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
  procedure GerarNotaFiscal(pTransacao: TFDTransaction);
  procedure ValidarNotaFiscal();
  procedure AssinarNotaFiscal();
  function GerarLink(pNumero, pCodVerificacao: string): String;
  function TransmitirNotaFiscal(pLote: Integer; pTransacao: TFDTransaction; pImprimir: Boolean = False): String;
  procedure ConfigurarEnvioEmail();
  procedure EnviarEmailNFe(pTransacao: TFDTransaction; pDestinatario: String = ''); // Se não informar o Destinatário mando pro que estiver no cadastro do cliente
  procedure AtualizarDadosCartaCorrecao(pIdNotaFiscal, pSeq: Integer; pProtocolo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
  procedure TransmitirCartaCorrecao(pXML, pCorrecao: String; pSeq: Integer; pTransacao: TFDTransaction);
  procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
  procedure ImprimirInutilizacao(pXML: String);
  procedure ConfigurarEnvioEmailRelatorios(pCliente: integer = 0);
  procedure ImprimeDanfeNotaFiscal();
  procedure PreVisualizarDANFE(pIdNota: Integer; pTransacao: TFDTransaction; pPDF: Boolean = True; pTipoImpressao: string = 'NORMAL');
  function ConsultarNFSePorRPS(pXML: String; pLote: Integer): string;
  procedure CancelarNFSe(pIdNota: Integer; pXML, pCodCancelamento, pMotivo: String; pTransacao: TFDTransaction);
  procedure CarregarComponenteNFeComXML(pXML: string; pTipoImpressao: string = 'NORMAL');
  procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
  procedure ImprimiEvento(pXMLNF, pXMLEvento: string);
  function ProximoLoteNFe(): integer;
  function VerificarNotasNaoInutilizadas(): String;
  function RetornaProvedor: String;

  function RetornarIDXML(pXML: String): String;
var
  VisualizarXML: String;

implementation

uses UDMBase, UClassProduto, UDMNotaFiscalServico, UClassCidade;

procedure AbrirQuery(pNotaFiscal: Integer; pTransacao: TFDTransaction);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Transaction := pTransacao;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Close;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.ParamByName('ns_id').AsInteger := pNotaFiscal;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Open;
end;

procedure FecharQuery();
begin
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Close;
end;

procedure AtualizarStatusNotaFiscal(pNotaFiscal, pNumeroNFSe: Integer; pStatus: String; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_nota_servico set                     ');
    if (pNumeroNFSe > 0) then
      Query.SQL.Add(' tb_nota_servico.ns_numero = :ns_numero,   ');

    Query.SQL.Add(' tb_nota_servico.ns_status_nfse = :ns_status   ');
    Query.SQL.Add(' where (ns_empresa = :ns_empresa) and          ');
    Query.SQL.Add('       (ns_id = :ns_id)                        ');
    Query.ParamByName('ns_status').AsString := pStatus;
    Query.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ns_id').AsInteger := pNotaFiscal;
    if (pNumeroNFSe > 0) then
      Query.ParamByName('ns_numero').AsInteger := pNumeroNFSe;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarEnvioEmailNotaFiscal(pNotaFiscal: Integer; pEmail: String; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_nota_servico set                              ');
    Query.SQL.Add('   tb_nota_servico.ns_email_enviado = :ns_email_enviado,   ');
    Query.SQL.Add('   tb_nota_servico.ns_email_dest    = :ns_email_dest       ');
    Query.SQL.Add(' where (ns_empresa = :ns_empresa) and          ');
    Query.SQL.Add('       (ns_id = :ns_id)                         ');
    Query.ParamByName('ns_email_enviado').AsString := 'S';
    Query.ParamByName('ns_email_dest').AsString    := pEmail;
    Query.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ns_id').AsInteger := pNotaFiscal;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;


function RetornarEmailDestinatario(pNota: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                  ');
    Query.SQL.Add('    tb_pessoa.pes_email                                                  ');
    Query.SQL.Add(' from tb_nota_fiscal                                                     ');
    Query.SQL.Add('   inner join tb_pessoa on (tb_nota_fiscal.nf_pessoa = tb_pessoa.pes_id) ');
    Query.SQL.Add(' where                                                                   ');
    Query.SQL.Add('   (                                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)                          ');
    Query.SQL.Add('   and                                                                   ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id = :nf_id)                                    ');
    Query.SQL.Add('   )                                                                     ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNota;
    Query.Open();
    Result := Query.FieldByName('pes_email').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarXMLNFe(pIdNota: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                      ');
    Query.SQL.Add('    tb_nota_servico_nfse.nfse_xml                               ');
    Query.SQL.Add(' from tb_nota_servico_nfse                                     ');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_nota_servico_nfse.nfse_empresa = :nfse_empresa)            ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_nota_servico_nfse.nfse_notafiscal = :nfse_id)              ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('nfse_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfse_id').AsInteger := pIdNota;
    Query.Open();
    Result := Query.FieldByName('nfse_xml').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

// Recebimentos
procedure AbrirQueryListaRecebimentos(pNotaFiscal: Integer);
begin
//  DMNFe.fdqryLISTA_RECEBIMENTO.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
//  DMNFe.fdqryLISTA_RECEBIMENTO.Close();
//  DMNFe.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMNFe.fdqryLISTA_RECEBIMENTO.ParamByName('rec_nota_fiscal').AsInteger   := pNotaFiscal;
//  DMNFe.fdqryLISTA_RECEBIMENTO.Open();
end;

function ConfigurarComponenteNFSE(pTipoImpressao: string = 'NORMAL'): Boolean;
var
  ok: Boolean;
  PathMensal: string;
begin
   Result := False;
  try
    if not(DirectoryExists(TGlobal.GetInstance.EmpnArquivoRespostaNfse)) then
      raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

    // Repassa Dados para componente AcBrNFe
    DMNFSe.ACBrNFSe.Configuracoes.Certificados.ArquivoPFX  := TGlobal.GetInstance.EmpnCertificadoCaminho;
    DMNFSe.ACBrNFSe.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    DMNFSe.ACBrNFSe.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;
    DMNFSe.ACBrNFSe.Configuracoes.Certificados.VerificarValidade := True;

    DMNFSe.ACBrNFSe.SSL.DescarregarCertificado;

    // Versão Nota Fiscal
    if (TGlobal.GetInstance.EmpnCertificadoSSLLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLLib := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLLib := libCustom;

    if (TGlobal.GetInstance.EmpnCertificadoSSLCryptLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLCryptLib := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLCryptLib := cryWinCrypt;

    if (TGlobal.GetInstance.EmpnCertificadoSSLHttpLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLHttpLib := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLHttpLib := httpWinHttp;

    if (TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLXmlSignLib := xsMsXml;

    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.Salvar             := True;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.SepararPorMes      := True;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.AdicionarLiteral   := False;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.EmissaoPathNFSe    := True;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.SepararPorCNPJ     := False;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.SepararPorModelo   := True;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.PathGer            := TGlobal.GetInstance.EmpnArquivoRespostaNfse;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.PathSalvar         := TGlobal.GetInstance.EmpnArquivoRespostaNfse + '\XML\LOG';
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.PathSchemas        := TGlobal.GetInstance.EmpnArqSchemaNfse;

    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.NomeLongoNFSe := True;

    PathMensal := DMNFSe.ACBrNFSe.Configuracoes.Arquivos.GetPathGer(0);
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.PathCan := PathMensal;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.PathSalvar := PathMensal;
    DMNFSe.ACBrNFSe.Configuracoes.Arquivos.Salvar := True;

    DMNFSe.ACBrNFSe.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnSalvarRespostaNfse = 'S');
    DMNFSe.ACBrNFSe.Configuracoes.Geral.ValidarDigest := False;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.ExibirErroSchema      := True;

    DMNFSe.ACBrNFSe.Configuracoes.Geral.PathIniCidades := TGlobal.GetInstance.EmpnArqIniNfse;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.PathIniProvedor := TGlobal.GetInstance.EmpnArqIniNfse;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.CodigoMunicipio := StrToIntDef(TGlobal.GetInstance.CidCodigoMunicipio, 0);
    DMNFSe.ACBrNFSe.Configuracoes.Geral.SenhaWeb := TGlobal.GetInstance.EmpnWsSenhaNfse;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.UserWeb := TGlobal.GetInstance.EmpnWsUsuarioNfse;

    DMNFSe.ACBrNFSe.Configuracoes.Geral.Emitente.CNPJ := TGlobal.GetInstance.EmpCnpj;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.Emitente.InscMun := TGlobal.GetInstance.EmpInscMunicipal;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.Emitente.RazSocial := TGlobal.GetInstance.EmpRazao_social;;

    DMNFSe.ACBrNFSe.Configuracoes.Geral.Emitente.WebUser := TGlobal.GetInstance.EmpnWsUsuarioNfse;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.Emitente.WebSenha := TGlobal.GetInstance.EmpnWsSenhaNfse;
    DMNFSe.ACBrNFSe.Configuracoes.Geral.Emitente.WebFraseSecr := TGlobal.GetInstance.EmpnWsFraseNfse;

    // Versão Nota Fiscal
    if (TGlobal.GetInstance.EmpnCertificadoSSLLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLLib := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLLib := libCustom;

    if (TGlobal.GetInstance.EmpnCertificadoSSLCryptLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLCryptLib := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLCryptLib := cryWinCrypt;

    if (TGlobal.GetInstance.EmpnCertificadoSSLHttpLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLHttpLib := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLHttpLib := httpWinHttp;

    if (TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib > -1) then
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib)
    else
      DMNFSe.ACBrNFSe.Configuracoes.Geral.SSLXmlSignLib := xsMsXml;

    // WebServices
    DMNFSe.ACBrNFSe.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
    DMNFSe.ACBrNFSe.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

    DMNFSe.ACBrNFSe.Configuracoes.WebServices.Visualizar     := False;
    DMNFSe.ACBrNFSe.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
    DMNFSe.ACBrNFSe.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
    DMNFSe.ACBrNFSe.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
    DMNFSe.ACBrNFSe.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
    DMNFSe.ACBrNFSe.Configuracoes.WebServices.Salvar         := True;

    DMNFSe.ACBrNFSe.Configuracoes.WebServices.QuebradeLinha  := ';';

    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_all')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSHv2')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv2')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv3')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_1')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_2')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_TLSv1_2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_3')) then
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

//    DMNFSe.ACBrNFSe.Configuracoes.WebServices.AjustaAguardaConsultaRet := (TGlobal.GetInstance.EmpnWsAjustarAguardar = 'S');

//    if (TGlobal.GetInstance.EmpnWsAguardarCons > 0) then
//      DMNFSe.ACBrNFSe.Configuracoes.WebServices.AguardarConsultaRet := TGlobal.GetInstance.EmpnWsAguardarCons
//    else
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.AguardarConsultaRet := 4000;

//    if (TGlobal.GetInstance.EmpnWsIntervalo > 0) then
//      DMNFSe.ACBrNFSe.Configuracoes.WebServices.IntervaloTentativas := TGlobal.GetInstance.EmpnWsIntervalo
//    else
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.IntervaloTentativas := 1000;

//    if (TGlobal.GetInstance.EmpnWsTentativas > 0) then
//      DMNFSe.ACBrNFSe.Configuracoes.WebServices.Tentativas          := TGlobal.GetInstance.EmpnWsTentativas
//    else
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.Tentativas          := 10;

//    if (TGlobal.GetInstance.EmpnWsTimeOut > 0) then
//      DMNFSe.ACBrNFSe.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnWsTimeOut
//    else
      DMNFSe.ACBrNFSe.Configuracoes.WebServices.TimeOut := 5000;

     DMNFSe.ACBrNFSe.Configuracoes.WebServices.QuebradeLinha := ';';

    // Danfe
    DMNFSe.ACBrDANFSEFast.Logo := TGlobal.GetInstance.EmpnPrefeituraLogo;
    DMNFSe.ACBrDANFSEFast.PrestLogo := TGlobal.GetInstance.EmpnGeralLogo;
    DMNFSe.ACBrDANFSEFast.Prefeitura := TGlobal.GetInstance.EmpnPrefeituraNfse;

    if (pTipoImpressao = 'NORMAL') then
      DMNFSe.ACBrDANFSEFast.PathPDF := PathMensal
    else
      DMNFSe.ACBrDANFSEFast.PathPDF := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta);

    DMNFSe.ACBrDANFSEFast.TipoDANFSE := tpPadrao;
    DMNFSe.ACBrDANFSEFast.Sistema := 'Código UP';
    DMNFSe.ACBrDANFSEFast.MostraPreview := (TGlobal.GetInstance.EmpnPreviewNfse <> 'N');
    DMNFSe.ACBrDANFSEFast.MostraSetup := (TGlobal.GetInstance.EmpnDialogNfse <> 'N');
    DMNFSe.ACBrDANFSEFast.NumCopias := 1;

//    if (TGlobal.GetInstance.EmpnNrViasNfe > 0) then
//      DMNFSe.ACBrDANFSEFast.NumCopias := TGlobal.GetInstance.EmpnNrViasNfse;

    // Logo
    if (TGlobal.GetInstance.EmpnArqReportFfse <> EmptyStr) then
      DMNFSe.ACBrDANFSEFast.FastFile := TGlobal.GetInstance.EmpnArqReportFfse
    else
      DMNFSe.ACBrDANFSEFast.FastFile := TGlobal.GetInstance.EmpnArqReportFfse + '\Report\DANFSeNovo.fr3';

    DMNFSe.ACBrDANFSEFast.ExpandeLogoMarca := True;
    DMNFSe.ACBrDANFSEFast.Impressora := TGlobal.GetInstance.RetornarNomeImpressoraPadrao;

    DMNFSe.ACBrDANFSEFast.MargemEsquerda := 0;
    DMNFSe.ACBrDANFSEFast.MargemDireita := 0;
    DMNFSe.ACBrDANFSEFast.MargemSuperior := 0;
    DMNFSe.ACBrDANFSEFast.MargemInferior := 0;

    if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDF))) then
      CreateDir(TGlobal.GetInstance.EmpnCaminhoPDF);
//    end;
    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function ConfigurarComponente(): Boolean;
begin
  Result := ConfigurarComponenteNFSE;
end;

function VerificarStatus(): Boolean;
begin
end;

function CalcularTributosAprox(pNotaId: Integer; pTransacao: TFDTransaction): TValorTributos;
var
  vValorTributos: TValorTributos;
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                    ');
    Query.SQL.Add('    SUM(tb_nota_fiscal_item.nfi_valor_total * tb_ncm.ncm_aliq_nac / 100) as TributosNac,  ');
    Query.SQL.Add('    SUM(tb_nota_fiscal_item.nfi_valor_total * tb_ncm.ncm_aliq_est / 100) as TributosEst,  ');
    Query.SQL.Add('    SUM(tb_nota_fiscal_item.nfi_valor_total * tb_ncm.ncm_aliq_Mun / 100) as TributosMun   ');
    Query.SQL.Add('from tb_nota_fiscal_item                                                                  ');
    Query.SQL.Add('   left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_ncm.ncm_codigo)            ');
    Query.SQL.Add('where                                                                                     ');
    Query.SQL.Add('   (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                       ');
    Query.SQL.Add('   and                                                                                    ');
    Query.SQL.Add('   (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                               ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vValorTributos.vTribNacionais := Query.FieldByName('TributosNac').AsCurrency;
      vValorTributos.vTribEstaduais := Query.FieldByName('TributosEst').AsCurrency;
      vValorTributos.vTribMunicipal := Query.FieldByName('TributosMun').AsCurrency;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vValorTributos;
end;

function MontarDadosAdicionaisObrigatoriosNFCe(pNotaFiscal: Integer; pValorTotal: Currency; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
  vValorTributos : TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
  vValorCreditoIcms: Currency;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal, pTransacao);
    if (TGlobal.GetInstance.EmpCrtSN = 1) then
      vDadosAdicionais := 'DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

    vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                                 ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                                 ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' ;


  Result := vDadosAdicionais;
end;

procedure PreencherCabecalhoNFe();
begin

end;

function RetornaProvedor: String;
var
  NomeArqParams: String;
  IniParams: TMemIniFile;
  provedor: String;
  vCidade: TCidade;
begin
  try
    NomeArqParams := TGlobal.GetInstance.EmpnArqIniNfse +
      '\Cidades.ini';
    if not FileExists(NomeArqParams) then
      raise Exception.Create('Arquivo de Parâmetro não encontrado: ' +
        NomeArqParams);

    IniParams := TMemIniFile.Create(NomeArqParams);
    vCidade := UClassCidade.RetornarDadosCidade
      (TGlobal.GetInstance.EmpCidade);
    try
      provedor := IniParams.ReadString(vCidade.CidCodMunicipio, 'Provedor', '');
      if (Trim(provedor) = EmptyStr) then
        provedor := 'NÃO ENCONTRADO';

      result := provedor;
    finally
      IniParams.Free;
      FreeAndNil(vCidade);
    end;
  except
    on E: Exception do
    begin
      MessageDlg('Erro ao retornar servidor NFSe', mtWarning, [mbOK], 0);
    end;
  end;
end;



function PreencherDadosNFSe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction): Boolean;
var
  ok: Boolean;
begin
  UClassNFSe.AbrirQuery(pIdNotaFiscal, pTransacao);
  try
    with DMNFSe.ACBrNFSe do
    begin
      NotasFiscais.NumeroLote := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
      NotasFiscais.Transacao := True;

      with NotasFiscais.Add.NFSe do
      begin
        NumeroLote := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;

        Numero := FormatFloat('#########0', StrToInt(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsString));
        IdentificacaoRps.Numero := FormatFloat('#########0', StrToInt(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsString));

        // Para o provedor ISS.NET em ambiente de Homologação mudar a série para '8'
        IdentificacaoRps.Serie := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsString;

        // TnfseTipoRPS = ( trRPS, trNFConjugada, trCupom );
        IdentificacaoRps.Tipo := trRPS;



        DataEmissao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        DataEmissaoRps := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;


        // incluido porque n deu certo pra leopoldina
        if RetornaProvedor = 'Actconv2' then
          Competencia := FormatDateTime('yyyy-mm-dd',DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime);
        (*
          TnfseNaturezaOperacao = ( no1, no2, no3, no4, no5, no6, no7,
          no50, no51, no52, no53, no54, no55, no56, no57, no58, no59,
          no60, no61, no62, no63, no64, no65, no66, no67, no68, no69,
          no70, no71, no72, no78, no79,
          no101, no111, no121, no201, no301,
          no501, no511, no541, no551, no601, no701 );
        *)
        NaturezaOperacao := no1;
        // NaturezaOperacao := no51;
        RegimeEspecialTributacao := StrToRegimeEspecialTributacao(ok, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO.AsString);

        // TnfseSimNao = ( snSim, snNao );
        if (TGlobal.GetInstance.EmpCrtSN = 1) then
          OptanteSimplesNacional := snSim
        else
          OptanteSimplesNacional := snNao;

        // TnfseSimNao = ( snSim, snNao );
        if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL.AsString = 'S') then
          IncentivadorCultural := snSim
        else
          IncentivadorCultural := snNao;


        // TnfseSimNao = ( snSim, snNao );
        // snSim = Ambiente de Produção
        // snNao = Ambiente de Homologação
        if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
          Producao := snSim
        else
          Producao := snNao;

        // TnfseStatusRPS = ( srNormal, srCancelado );
        Status := srNormal;

        // Somente Os provedores Betha, FISSLex e SimplISS permitem incluir no RPS
        // a TAG: OutrasInformacoes os demais essa TAG é gerada e preenchida pelo
        // WebService do provedor.
//        OutrasInformacoes := 'Pagamento a Vista';
        if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString <> '') then
        begin
           OutrasInformacoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString;
        end;

        // Usado quando o RPS for substituir outro
        // RpsSubstituido.Numero := FormatFloat('#########0', i);
        // RpsSubstituido.Serie  := 'UNICA';
        // TnfseTipoRPS = ( trRPS, trNFConjugada, trCupom );
        /// RpsSubstituido.Tipo   := trRPS;

        Servico.Valores.ValorServicos := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
        Servico.Valores.ValorDeducoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency;
        Servico.Valores.ValorPis      := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency;
        Servico.Valores.ValorCofins   := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency;
        Servico.Valores.ValorInss     := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency;
        Servico.Valores.ValorIr       := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency;
        Servico.Valores.ValorCsll     := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency;

        // TnfseSituacaoTributaria = ( stRetencao, stNormal, stSubstituicao );
        // stRetencao = snSim
        // stNormal   = snNao

        // Neste exemplo não temos ISS Retido ( stNormal = Não )
        // Logo o valor do ISS Retido é igual a zero.

        If (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
        begin
          Servico.Valores.IssRetido := stRetencao;
          Servico.Valores.ValorIssRetido := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;
        end
        else
        begin
          Servico.Valores.IssRetido := stNormal;
          Servico.Valores.ValorIssRetido := 0;
        end;

        // TnfseResponsavelRetencao = ( ptTomador, rtPrestador );
        Servico.ResponsavelRetencao := StrToResponsavelRetencao(ok, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsString);


        Servico.Valores.OutrasRetencoes        := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_OUT_RETENCOES.AsCurrency;
        Servico.Valores.DescontoIncondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency;
        Servico.Valores.DescontoCondicionado   := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsCurrency;

        Servico.Valores.BaseCalculo := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
        // No caso do provedor Ginfes devemos informar a aliquota já dividida por 100
        // para outros provedores devemos informar por exemplo 3, mas ao fazer o calculo
        // do valor do ISS devemos dividir por 100
        Servico.Valores.Aliquota := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
        // Solicitado LUCAS - Quanto for empresa do simples nacional, e no cliente nao estiver marcado para reter imposto nao preencher

        // o campo valor do ISS se nao da erro de transmissao mas a aliquota tem que ir preenchida.
        Servico.Valores.ValorISS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;

        if ((TGlobal.GetInstance.EmpnDestacarValorISS <> 'S') and (TGlobal.GetInstance.EmpCrtSN = 1) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString <> 'S')) then
          Servico.Valores.ValorISS := 0;

        Servico.Valores.ValorLiquidoNfse := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
        // Para o provedor ISS.NET em ambiente de Homologação
        // o Codigo CNAE tem que ser '6511102'
        // Servico.CodigoCnae                := '123'; // Informação Opcional
        // Servico.CodigoTributacaoMunicipio := '3314799';
        // Para o provedor ISS.NET em ambiente de Homologação
        // o Codigo do Municipio tem que ser '999'
        Servico.ItemListaServico := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString;
        Servico.CodigoCnae       := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString;
        Servico.CodigoTributacaoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString;

        Servico.Discriminacao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString;
        Servico.CodigoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsString;
        Servico.MunicipioIncidencia := StrToIntDef(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsString, 0);

        // Informar A Exigibilidade ISS para fintelISS [1/2/3/4/5/6/7]
        Servico.ExigibilidadeISS := StrToExigibilidadeISS(ok, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsString);
        Servico.NumeroProcesso   := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString;

        // Informar para Saatri

        Servico.CodigoPais := 1058; // Brasil


        // Somente o provedor SimplISS permite infomar mais de 1 serviço
//        with Servico.ItemServico.add do
//        begin
//          Descricao := 'SERVICO 1';
//          Quantidade := 1;
//          ValorUnitario := 15.00;
////          Servico.ItemServico.Items[].
//        end;

        Prestador.CNPJ := TGlobal.GetInstance.EmpCnpj;
        Prestador.InscricaoMunicipal := TGlobal.GetInstance.EmpInscMunicipal;

        // Para o provedor ISSDigital deve-se informar também:
        Prestador.Senha := TGlobal.GetInstance.EmpnWsSenhaNfse;
        Prestador.FraseSecreta := TGlobal.GetInstance.EmpnWsFraseNfse;
        Prestador.cUF := UFparaCodigo(TGlobal.GetInstance.EstSigla);
        PrestadorServico.Endereco.CodigoMunicipio := TGlobal.GetInstance.CidCodigoMunicipio;
        PrestadorServico.RazaoSocial := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(TGlobal.GetInstance.EmpRazao_social, True), 0, 60);

        Tomador.IdentificacaoTomador.CpfCnpj := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.AsString;
        Tomador.IdentificacaoTomador.InscricaoMunicipal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString;

        if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.AsString <> EmptyStr) then
          Tomador.IdentificacaoTomador.DocTomadorEstrangeiro := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.AsString;
        if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString <> EmptyStr) then
          Tomador.IdentificacaoTomador.InscricaoEstadual := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString;

        Tomador.RazaoSocial := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.AsString, True), 0, 60);

        Tomador.Endereco.Endereco    := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.AsString, False);
        Tomador.Endereco.Numero      := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.AsString;
        Tomador.Endereco.Complemento := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.AsString, False);
        Tomador.Endereco.Bairro      := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.AsString, False);
        Tomador.Endereco.CodigoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO.AsString;
        Tomador.Endereco.UF              := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF.AsString;

        Tomador.Endereco.CodigoPais      := 1058; // Brasil

        Tomador.Endereco.CEP         := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.AsString;
        // Provedor Equiplano é obrigatório o pais e IE
        Tomador.Endereco.xPais := 'BRASIL';
        Tomador.IdentificacaoTomador.InscricaoEstadual := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString;

        Tomador.Contato.Telefone := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.AsString;
        Tomador.Contato.Email    := '';

        // Usado quando houver um intermediario na prestação do serviço
        // IntermediarioServico.RazaoSocial        := 'razao';
        // IntermediarioServico.CpfCnpj            := '00000000000';
        // IntermediarioServico.InscricaoMunicipal := '12547478';


        // Usado quando o serviço for uma obra
        // ConstrucaoCivil.CodigoObra := '88888';
        // ConstrucaoCivil.Art        := '433';
      end;
    end;
    Result := True;
    UClassNFSe.FecharQuery;
  except
    on E: Exception do
    begin
      UClassNFSe.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
    end;
  end;
end;

procedure AtualizarDadosNFe(pIdNotaFiscal, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pCodVerificacao, pID, pCaminhoXML, pXMLRPS, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_NOTA_SERVICO_NFSE                         ');
    Query.SQL.Add(' set                                                 ');
    Query.SQL.Add('     NFSE_CHAVE_ACESSO = :NFSE_CHAVE_ACESSO,         ');
    if (pProtocolo <> EmptyStr) then
      Query.SQL.Add('     NFSE_PROTOCOLO_AUT = :NFSE_PROTOCOLO_AUT,     ');
    if (pCodVerificacao <> EmptyStr) then
      Query.SQL.Add('     NFSE_COD_VERIFICACAO = :NFSE_COD_VERIFICACAO, ');
    if (pDataHora > 0) then
      Query.SQL.Add('     NFSE_DATA_HORA_TRANS = :NFSE_DATA_HORA_TRANS, ');
    if (pCodRetorno > 0) then
      Query.SQL.Add('     NFSE_COD_RETORNO = :NFSE_COD_RETORNO,         ');
    if (pMsgRetorno <> EmptyStr) then
      Query.SQL.Add('     NFSE_MSG_RETORNO = :NFSE_MSG_RETORNO,         ');
    if (pID <> EmptyStr) then
      Query.SQL.Add('     NFSE_ID = :NFSE_ID,         ');

    Query.SQL.Add('     NFSE_CAMINHO_PDF = :NFSE_CAMINHO_PDF,           ');
    Query.SQL.Add('     NFSE_CAMINHO_XML = :NFSE_CAMINHO_XML,           ');
    Query.SQL.Add('     NFSE_USUARIO = :NFSE_USUARIO,                   ');
    Query.SQL.Add('     NFSE_XML_RPS = :NFSE_XML_RPS,                   ');
    Query.SQL.Add('     NFSE_XML = :NFSE_XML,                           ');
    Query.SQL.Add('     NFSE_LOTE = :NFSE_LOTE                          ');
    Query.SQL.Add(' where (NFSE_EMPRESA = :NFSE_EMPRESA) and            ');
    Query.SQL.Add('       (NFSE_NOTAFISCAL = :NFSE_NOTAFISCAL)          ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFSE_CAMINHO_XML').AsString  := pCaminhoXML;
    Query.ParamByName('NFSE_CHAVE_ACESSO').AsString := pChaveAcesso;
    Query.ParamByName('NFSE_XML').AsString          := pXML;
    Query.ParamByName('NFSE_XML_RPS').AsString      := pXMLRPS;
    Query.ParamByName('NFSE_USUARIO').AsInteger     := TGlobal.GetInstance.UsuId;

    if (pCodRetorno > 0) then
      Query.ParamByName('NFSE_COD_RETORNO').AsInteger := pCodRetorno;

    if (pMsgRetorno <> EmptyStr) then
      Query.ParamByName('NFSE_MSG_RETORNO').AsString := pMsgRetorno;

    if (pProtocolo <> EmptyStr) then
      Query.ParamByName('NFSE_PROTOCOLO_AUT').AsString := pProtocolo;

    if (pCodVerificacao <> EmptyStr) then
      Query.ParamByName('NFSE_COD_VERIFICACAO').AsString := pCodVerificacao;

    if (pID <> EmptyStr) then
      Query.ParamByName('NFSE_ID').AsString := pID;

    if (pDataHora > 0) then
      Query.ParamByName('NFSE_DATA_HORA_TRANS').AsDateTime := pDataHora;

    // Se tiver Lote Foi transmitido
    if (pLote > 0) then
    begin
      Query.ParamByName('NFSE_LOTE').AsInteger := pLote;
      Query.ParamByName('NFSE_CAMINHO_PDF').AsString := TGlobal.GetInstance.EmpnCaminhoPDF + '\' + pChaveAcesso + '.PDF';
    end;

    Query.ParamByName('NFSE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFSE_NOTAFISCAL').AsInteger := pIdNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarDadosCancNFe(pIdNotaFiscal, pCodRetorno, pCodCancelamento: Integer; pMotivo, pMsgRetorno, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_NOTA_SERVICO_NFSE                               ');
    Query.SQL.Add(' set                                                       ');
    Query.SQL.Add('     NFSE_COD_RETORNO      = :NFSE_COD_RETORNO,            ');
    Query.SQL.Add('     NFSE_MSG_RETORNO      = :NFSE_MSG_RETORNO,            ');
    Query.SQL.Add('     NFSE_DATA_HORA_CANC   = :NFSE_DATA_HORA_CANC,         ');
    Query.SQL.Add('     NFSE_COD_CANCELAMENTO = :NFSE_COD_CANCELAMENTO,       ');
    Query.SQL.Add('     NFSE_MOTIVO_CANCELAMENTO = :NFSE_MOTIVO_CANCELAMENTO, ');
    Query.SQL.Add('     NFSE_USUARIO_CANCEL   = :NFSE_USUARIO_CANCEL,         ');
    Query.SQL.Add('     NFSE_XML = :NFSE_XML                                  ');
    Query.SQL.Add(' where (NFSE_EMPRESA = :NFSE_EMPRESA) and                  ');
    Query.SQL.Add('       (NFSE_NOTAFISCAL = :NFSE_NOTAFISCAL)                ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFSE_COD_RETORNO').AsInteger         := pCodRetorno;
    Query.ParamByName('NFSE_MSG_RETORNO').AsString          := pMsgRetorno;
    Query.ParamByName('NFSE_DATA_HORA_CANC').AsDateTime     := pDataHora;
    Query.ParamByName('NFSE_COD_CANCELAMENTO').AsInteger    := pCodCancelamento;
    Query.ParamByName('NFSE_MOTIVO_CANCELAMENTO').AsString  := pMotivo;
    Query.ParamByName('NFSE_USUARIO_CANCEL').AsInteger      := TGlobal.GetInstance.UsuId;
    Query.ParamByName('NFSE_XML').AsString := pXML;


    Query.ParamByName('NFSE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFSE_NOTAFISCAL').AsInteger := pIdNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarNotaFiscal(pTransacao: TFDTransaction);
var
  i : Integer;
  Query: TFDQuery;
begin
  // Gerar as NFes
  DMNFSe.ACBrNFSe.NotasFiscais.GerarNFSe;
  try
    // Salvar o XML no caminho especificado
    for i := 0 to Pred(DMNFSe.ACBrNFSe.NotasFiscais.Count) do
    begin
      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].GravarXML;
      // Atualizar os dados de cada NFe
      UClassNFSe.AtualizarDadosNFe(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.NumeroLote, 0),
                                  0,
                                  0,
                                  DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.ChaveNFSe,
                                  EmptyStr,
                                  EmptyStr,
                                  EmptyStr,
                                  DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.InfID.ID,
                                  DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NomeArq,
                                  DMNFSe.ACBrNFSe.NotasFiscais.Items[i].XML,
                                  EmptyStr,
                                  0,
                                  pTransacao);
      // Atualizar Status NF
      UClassNFSe.AtualizarStatusNotaFiscal(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.NumeroLote, 0), 0, 'S', pTransacao);
    end;
  finally
    // Comitar para subir alteração para o bd
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;

end;

procedure ValidarNotaFiscal();
begin
  DMNFSe.ACBrNFSe.NotasFiscais.ValidarLote('0', '');
end;

procedure AssinarNotaFiscal();
begin
  DMNFSe.ACBrNFSe.NotasFiscais.Assinar(True);
  DMNFSe.ACBrNFSe.NotasFiscais.GravarXML();
end;

function GerarLink(pNumero, pCodVerificacao: string): String;
begin
  Result := DMNFSe.ACBrNFSe.LinkNFSe(pNumero, pCodVerificacao);
end;

function TransmitirNotaFiscal(pLote: Integer; pTransacao: TFDTransaction; pImprimir: Boolean = False): String;
var
  i: Integer;
  vMsgErro: string;
  vID: String;
begin
  vMsgErro := EmptyStr;
  try
    if (TGlobal.GetInstance.EmpnTipoEnvio = 'SIN') then
    begin
      DMNFSe.ACBrNFSe.EnviarSincrono(pLote, pImprimir);
    end
    else
    begin
      DMNFSe.ACBrNFSe.Enviar(pLote, pImprimir);
    end;
  finally
    if (TGlobal.GetInstance.EmpnTipoEnvio = 'SIN') then
    begin
      // Gravar XML
      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].GravarXML();

      try
        vID := UClassNFSe.RetornarIDXML(DMNFSe.ACBrNFSe.NotasFiscais[0].XMLNFSe);
      except
        vID := '';
      end;

      // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
      if (DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Situacao <> '') then
        UClassNFSe.AtualizarDadosNFe(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.NumeroLote, 0),
                                    StrToIntDef(DMNFSe.ACBrNFSe.WebServices.ConsSitLoteRPS.Situacao, 0),
                                    StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.NumeroLote, 0),
                                    DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.ChaveNFSe,
                                    DMNFSe.ACBrNFSe.WebServices.ConsSitLoteRPS.aMsg,
                                    DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.Protocolo,
                                    DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.CodigoVerificacao,
                                    vID,
                                    DMNFSe.ACBrNFSe.NotasFiscais[0].NomeArq,
                                    DMNFSe.ACBrNFSe.NotasFiscais[0].XML,
                                    DMNFSe.ACBrNFSe.NotasFiscais[0].XMLNFSe,
                                    DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.dhRecebimento,
                                    pTransacao);
      // Atualizar Status NF
      if (DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.Situacao = '4')  then
      begin
        UclassNFSe.AtualizarStatusNotaFiscal(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.NumeroLote, 0),
                                             StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais[0].NFSe.Numero, 0), 'T', pTransacao);
        DMNFSe.ACBrNFSe.NotasFiscais[0].ImprimirPDF;
      end;
    end
    else
    begin
      for i := 0 to Pred(DMNFSe.ACBrNFSe.NotasFiscais.Count) do
      begin
        // Gravar XML
        DMNFSe.ACBrNFSe.NotasFiscais.Items[i].GravarXML();

        try
          vID := UClassNFSe.RetornarIDXML(DMNFSe.ACBrNFSe.NotasFiscais[i].XMLNFSe);
        except
          vID := '';
        end;

        // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
        if (DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.Situacao <> '') then
          UClassNFSe.AtualizarDadosNFe(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.NumeroLote, 0),
                                      StrToIntDef(DMNFSe.ACBrNFSe.WebServices.ConsSitLoteRPS.Situacao, 0),
                                      StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.NumeroLote, 0),
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.ChaveNFSe,
                                      DMNFSe.ACBrNFSe.WebServices.ConsSitLoteRPS.aMsg,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.Protocolo,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.CodigoVerificacao,
                                      vID,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NomeArq,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].XML,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].XMLNFSe,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.dhRecebimento,
                                      pTransacao);

        if (DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.Status = TnfseStatusRPS.srNormal) then
        begin
        end;

        // Atualizar Status NF
        if (DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.Situacao = '4') then
        begin
          UclassNFSe.AtualizarStatusNotaFiscal(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.NumeroLote, 0),
                                               StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.Numero, 0), 'T', pTransacao);
          DMNFSe.ACBrNFSe.NotasFiscais.Items[i].ImprimirPDF;
        end
        else
        begin
          if (vMsgErro = EmptyStr) then
            vMsgErro := 'Notas fiscais com erro: ';
          vMsgErro := vMsgErro  + sLineBreak + 'RPS: '+  DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.IdentificacaoRps.Numero + ' Valor: ' + CurrToStr(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.ValoresNfse.ValorLiquidoNfse);
        end;

      end;
    end;
    // em caso de erro garante que grave no banco os dados que já foram obtidos
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
    DMNFSe.ACBrNFSe.NotasFiscais.Clear;

    Result := vMsgErro;
  end;
end;

procedure ConfigurarEnvioEmail();
begin
  DMNFSe.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
  DMNFSe.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
  DMNFSe.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
  DMNFSe.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
  DMNFSe.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
  DMNFSe.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
  DMNFSe.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
  DMNFSe.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
  DMNFSe.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
  DMNFSe.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;                           //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  DMNFSe.ACBrMail.Subject := TGlobal.GetInstance.EmpnEmailAssunto;                //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
end;

procedure EnviarEmailNFe(pTransacao: TFDTransaction; pDestinatario: String = ''); // Se não informar o Destinatário mando pro que estiver no cadastro do cliente
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vAssunto: string;
 vBuscarDestinatarios: Boolean;
 i: Integer;
begin
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;
  vBuscarDestinatarios := (pDestinatario = EmptyStr);
  UClassNFSe.ConfigurarEnvioEmail;
  try
    try
      for i := 0 to Pred(DMNFSe.ACBrNFSe.NotasFiscais.Count) do
      begin
        if (vBuscarDestinatarios) then
        begin
          pDestinatario := UClassNFSe.RetornarEmailDestinatario(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.NumeroLote, 0));
          if (pDestinatario = EmptyStr) then
            continue;
        end;
        vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Serviço emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
        vMensagem.Add('Número: ' + DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.Numero);

        DMNFSe.ACBrNFSe.NotasFiscais.Items[i].EnviarEmail(pDestinatario
                                               , TGlobal.GetInstance.EmpnEmailAssunto //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Anexos

         // Atualizar Envio email
         UClassNFSe.AtualizarEnvioEmailNotaFiscal(StrToIntDef(DMNFSe.ACBrNFSe.NotasFiscais.Items[i].NFSe.NumeroLote, 0), pDestinatario, pTransacao);
      end;
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
    CC.Free;
    vMensagem.Free;
    vAnexos.Free;
  end;
end;

//procedure EnviarEmailNFe(pDestinatario: String);
//var
// CC: TStringList;
// vAnexos: TStringList;
// vMensagem: TStringList;
// vAssunto: string;
// i: Integer;
//begin
//  CC := TstringList.Create;
//  vAnexos := TstringList.Create;
//  vMensagem := TstringList.Create;
//  try
//    try
//      vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
//      vMensagem.Add('Série: ' + DMNFe.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
//      vMensagem.Add('Número: ' + DMNFe.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);
//
//      DMNFe.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
//      DMNFe.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
//      DMNFe.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
//      DMNFe.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
//      DMNFe.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
//      DMNFe.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
//      DMNFe.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
//      DMNFe.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
//      DMNFe.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
//      DMNFe.ACBrMail.FromName := TGlobal.GetInstance.EmpnEmailAssunto;                     //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
//
//      for i := 0 to Pred(DMNFSe.ACBrNFSe.NotasFiscais.Count) do
//      begin
//        try
//          DMNFSe.ACBrNFSe.NotasFiscais.Items[i].EnviarEmail(pDestinatario
//                                                 , TGlobal.GetInstance.EmpnEmailAssunto //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
//                                                 , vMensagem
//                                                 , True //Enviar PDF junto
//                                                 , CC //Lista com emails que serão enviado cópias - TStrings
//                                                 , nil ); // Anexos
//
//           // Atualizar Envio email
////         UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal('E');
//        except
//
//        end;
//      end;
//    except
//      on E: Exception do
//      begin
//        raise Exception.Create(E.Message);
//      end;
//    end;
//  finally
//    CC.Free;
//    vMensagem.Free;
//    vAnexos.Free;
//  end;
//end;

procedure AtualizarDadosCartaCorrecao(pIdNotaFiscal, pSeq: Integer; pProtocolo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_NOTA_FISCAL_NFE                                   ');
    Query.SQL.Add(' set                                                         ');
    Query.SQL.Add('     NFE_CAMINHO_XML_CCE = :NFE_CAMINHO_XML_CCE,             ');
    Query.SQL.Add('     NFE_DATA_HORA_CCE = :NFE_DATA_HORA_CCE,                 ');
    Query.SQL.Add('     NFE_PROTOCOLO_CCE = :NFE_PROTOCOLO_CCE,                 ');
    Query.SQL.Add('     NFE_SEQUENCIA_CCE = :NFE_SEQUENCIA_CCE,                 ');
    Query.SQL.Add('     NFE_XML_CCE = :NFE_XML_CCE                              ');
    Query.SQL.Add(' where (NFE_EMPRESA = :NFE_EMPRESA) and                      ');
    Query.SQL.Add('       (NFE_NOTAFISCAL = :NFE_NOTAFISCAL)                    ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFE_CAMINHO_XML_CCE').AsString     := pCaminhoXML;
    Query.ParamByName('NFE_DATA_HORA_CCE').AsDateTime     := pDataHora;
    Query.ParamByName('NFE_PROTOCOLO_CCE').AsString       := pProtocolo;
    Query.ParamByName('NFE_SEQUENCIA_CCE').AsInteger       := pSeq;
    Query.ParamByName('NFE_XML_CCE').AsString := pXML;


    Query.ParamByName('NFE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFE_NOTAFISCAL').AsInteger := pIdNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TransmitirCartaCorrecao(pXML, pCorrecao: String; pSeq: Integer; pTransacao: TFDTransaction);
begin
//  if (pXML = EmptyStr)  then
//    raise Exception.Create('Caminho do XML está vazio');
//  DMNFSe.ACBrNFSe.Configuracoes.WebServices.AguardarConsultaRet := 20000;
//  DMNFSe.ACBrNFSe.Configuracoes.WebServices.TimeOut := 20000;
//
//  DMNFSe.ACBrNFSe.NotasFiscais.Clear;
//  DMNFSe.ACBrNFSe.EventoNFe.Evento.Clear;
//  UClassNFe.CarregarComponenteNFeComXML(pXML);
//
//  DMNFSe.ACBrNFSe.EventoNFe.idLote := 1;
//  with DMNFSe.ACBrNFSe.EventoNFe.Evento.Add do
//  begin
//     infEvento.CNPJ   := TGlobal.GetInstance.EmpCnpj;
//     infEvento.dhEvento := getNow;
//     infEvento.tpEvento := teCCe;
//     infEvento.nSeqEvento := pSeq;
//     infEvento.detEvento.xCorrecao := pCorrecao;
//  end;
//  try
//    if (DMNFSe.ACBrNFSe.EnviarEvento(1)) then
//    begin
//
//        if not(DMNFSe.ACBrNFSe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat in [135, 136]) then
//        begin
//          raise Exception.Create('Ocorreu o seguinte erro ao enviar a carta de correção:'  + sLineBreak +
//            'Código: ' + IntToStr(DMNFSe.ACBrNFSe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat) + sLineBreak +
//            'Descrição: ' + DMNFSe.ACBrNFSe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.xMotivo);
//        end;
//        // Salvar Retornos
//
//        UClassNFe.AtualizarDadosCartaCorrecao(DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFe.Ide.cNF,
//                                              pSeq,
//                                              DMNFSe.ACBrNFSe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt,
//                                              DMNFSe.ACBrNFSe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.NomeArquivo,
//                                              DMNFSe.ACBrNFSe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML,
//                                              DMNFSe.ACBrNFSe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento,
//                                              pTransacao);
//      // Salvar PDF
//      DMNFSe.ACBrNFSe.ImprimirEventoPDF;
//    end;
//  finally
//    DMNFSe.ACBrNFSe.Configuracoes.WebServices.AguardarConsultaRet := 5000;
//    DMNFSe.ACBrNFSe.Configuracoes.WebServices.TimeOut := 5000;
//    // Comitar para subir alteração para o bd
//    DMNFSe.ACBrNFSe.EventoNFe.Evento.Clear;
//    DMNFSe.ACBrNFSe.NotasFiscais.Clear;
//    if (pTransacao.Active) then
//      pTransacao.CommitRetaining;
//  end;
end;

procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
begin
//  // inutiliza na Sefaz
//  try
//    DMNFSe.ACBrNFSe.Configuracoes.WebServices.AguardarConsultaRet := 20000;
//    DMNFSe.ACBrNFSe.Configuracoes.WebServices.TimeOut := 20000;
//    DMNFSe.ACBrNFSe.WebServices.Inutiliza(TGlobal.GetInstance.EmpCnpj,
//                                                         pJustificativa,
//                                                        pAno,
//                                                        StrToInt(pModelo),
//                                                        pSerie,
//                                                        pNrInicial,
//                                                        pNrFinal);
//  finally
//    DMNFSe.ACBrNFSe.Configuracoes.WebServices.AguardarConsultaRet := 5000;
//    DMNFSe.ACBrNFSe.Configuracoes.WebServices.TimeOut := 5000;
//  end;
end;

procedure ImprimirInutilizacao(pXML: String);
begin
//  if not(DMNFSe.ACBrNFSe.InutNFe.LerXMLFromString(pXML)) then
//    raise Exception.Create('Não foi possível carregar XML de inutilização - VERIFIQUE');
//  DMNFSe.ACBrNFSe.ImprimirInutilizacao;
end;


procedure CarregarComponenteNFeComXML(pXML: string; pTipoImpressao: string = 'NORMAL');
begin
  ConfigurarComponenteNFSE(pTipoImpressao);
  if not(DMNFSe.ACBrNFSe.NotasFiscais.LoadFromString(pXML)) then
    raise Exception.Create('Não foi possível Carregar XML. ' + sLineBreak);
end;

procedure ConfigurarEnvioEmailRelatorios(pCliente: integer = 0);
var
  vPessoa: TCliente;
begin
  TGlobal.GetInstance.ConfigurarEnvioEmailRelatorios;
  DMBase.frxMailExport.Address := '';
  if (pCliente > 0) then
  begin
    vPessoa := UClassCliente.RetornarDadosCliente(pCliente);
    try
      DMBase.frxMailExport.Address := vPessoa.CliEmail;
    finally
      FreeAndNil(vPessoa);
    end;
  end;
end;

procedure ImprimeDanfeNotaFiscal();
var
  vArquivoXml: string;
begin
//  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
//      DMNFSe.ACBrDANFSeFast.Cancelada := (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C');

  DMNFSe.ACBrNFSe.NotasFiscais.Imprimir;
  DMNFSe.ACBrNFSe.NotasFiscais.ImprimirPDF;

//  try
//    if not(DMNFSe.ACBrNFSe.NotasFiscais.Count > 0) then
//    begin
//      raise Exception.Create('Não existe NFe à ser impressa - VERIFIQUE');
//    end;

  //  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString <> EmptyStr) then
  //    vArquivoXml := Trim(TGlobal.GetInstance.EmpnCaminhoNFe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString)
  //  else
//    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Active) then
//      DMNotaFiscalEmitida.ACBrNFeDANFEFast.NFeCancelada := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'C');
//
//
//    DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeCampoFatura := ((ObjNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1));
//
//    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
//    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromFile(Trim(pCaminhoXML));
//    if DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.tpEmis = teDPEC then
//    begin
//  //    DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.NFeChave := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID;
//  //    DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.Executar;
//  //    DMNotaFiscalEmitida.ACBrNFeNota.DANFE.ProtocoloNFe := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.nRegDPEC +' '+ DateTimeToStr(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.dhRegDPEC);
//    end;
//    DMNFSe.ACBrNFSe.NotasFiscais.Imprimir;
//  except
//    on E: Exception do
//    begin
//      UClassNFe.FecharQuery;
//      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
//    end;
//  end;

end;

procedure AbrirDanfePDF(pCaminho: string);
var
  Pdir: PChar;
begin
  GetMem(pDir, 256);
  StrPCopy(pDir, pCaminho);
  ShellExecute(0, nil, Pchar(pCaminho), nil, Pdir, SW_SHOWMAXIMIZED);
  FreeMem(pdir, 256);
end;

procedure PreVisualizarDANFE(pIdNota: Integer; pTransacao: TFDTransaction; pPDF: Boolean = True; pTipoImpressao: string = 'NORMAL');
var
  vCaminhoPDF: string;
begin
  try
    DMNFSe.ACBrNFSe.NotasFiscais.Clear;
    UClassNFSe.PreencherDadosNFSe(pIdNota, pTransacao);
    DMNFSe.ACBrNFSe.NotasFiscais.GerarNFSe;

    if (pPDF) then
    begin
      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].GravarXML();
      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].ImprimirPDF;

      if (pTipoImpressao = 'NORMAL') then
        vCaminhoPDF := DMNFSe.ACBrDANFSEFast.PathPDF + TGlobal.GetInstance.RemovePalavra(ExtractFileName(UpperCase(DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NomeArqRps)), '-RPS.XML') + '-NFSE.PDF'
      else
        vCaminhoPDF := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta) + TGlobal.GetInstance.RemovePalavra(ExtractFileName(UpperCase(DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NomeArqRps)), '-RPS.XML') + '-NFSE.PDF';

      if (pTipoImpressao = 'NORMAL') then
        UClassNFSe.AbrirDanfePDF(vCaminhoPDF)
    end
    else
      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].Imprimir;
  except
    on E: Exception do
    begin
      UClassNFSe.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal Serviço: '+E.Message);
    end;
  end;
end;

function ConsultarNFSePorRPS(pXML: String; pLote: Integer): string;
begin
  DMNFSe.ACBrNFSe.NotasFiscais.Clear;
  DMNFSe.ACBrNFSe.NotasFiscais.LoadFromString(pXML);

  DMNFSe.ACBrNFSe.ConsultarNFSeporRps(DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Numero,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Serie,
                                      TipoRPSToStr(DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Tipo),
                                      intToStr(pLote));



  if (DMNFSe.ACBrNFSe.Configuracoes.Geral.Provedor = proProdata) then
  begin
    if (DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.NfseCancelamento.Pedido.CodigoCancelamento <> '') then
      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status := TnfseStatusRPS.srCancelado
    else
      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status := TnfseStatusRPS.srNormal
  end;

  Result := DMNFSe.ACBrNFSe.WebServices.ConsNfseRps.RetWS;
end;

procedure CancelarNFSe(pIdNota: Integer; pXML, pCodCancelamento, pMotivo: String; pTransacao: TFDTransaction);
begin
  if (pXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');
  DMNFSe.ACBrNFSe.NotasFiscais.Clear;

  UClassNFSe.CarregarComponenteNFeComXML(pXML);
  try
    DMNFSe.ACBrNFSe.CancelarNFSe(pCodCancelamento,
                                 DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Numero,
                                 pMotivo,
                                 DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.NumeroLote);

     UClassNFSe.AtualizarDadosCancNFe(pIdNota,
                                      StrToIntDef(DMNFSe.ACBrNFSe.WebServices.ConsSitLoteRPS.Situacao, 0),
                                      StrToIntDef(pCodCancelamento, 0),
                                      pMotivo,
                                      DMNFSe.ACBrNFSe.WebServices.ConsSitLoteRPS.aMsg,
                                      DMNFSe.ACBrNFSe.NotasFiscais.Items[0].XMLNFSe,
                                      DMNFSe.ACBrNFSe.WebServices.CancNfse.DataHora,
                                      pTransacao);

     // Atualiza Status
      UClassNFSe.AtualizarStatusNotaFiscal(pIdNota, 0, 'C', pTransacao);


  finally
    // Comitar para subir alteração para o bd
    DMNFSe.ACBrNFSe.NotasFiscais.Clear;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;
end;

procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
begin
  ACBrUtil.WriteToTXT( PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml',
                        ACBrUtil.ConverteXMLtoUTF8( RetWS ), False, False);
  MyWebBrowser.Navigate(PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml');
end;

procedure ImprimiEvento(pXMLNF, pXMLEvento: string);
begin
//  DMNFSe.ACBrNFSe.NotasFiscais.Clear;
//  UClassNFe.CarregarComponenteNFeComXML(pXMLNF);
//
//  DMNFSe.ACBrNFSe.EventoNFe.Evento.Clear;
//  DMNFSe.ACBrNFSe.EventoNFe.LerXMLFromString(pXMLEvento);
//
//  DMNFSe.ACBrNFSe.ImprimirEvento;
end;

function ProximoLoteNFe(): integer;
var
  Query: TFDQuery;
  vNumeroLote: integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                              ');
    Query.SQL.Add('     coalesce(tb_emp_conf_nfe.empn_lote_nfe, 0) empn_lote_nfe ');
    Query.SQL.Add(' from tb_emp_conf_nfe                                ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa) ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open();
    vNumeroLote := Query.FieldByName('empn_lote_nfe').AsInteger + 1;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_emp_conf_nfe set                            ');
    Query.SQL.Add('      tb_emp_conf_nfe.empn_lote_nfe = :empn_lote_nfe   ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa)   ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('empn_lote_nfe').AsInteger := vNumeroLote;
    Query.ExecSQL;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;

    result := vNumeroLote;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarNotasNaoInutilizadas(): String;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                              ');
    Query.SQL.Add('     coalesce(tb_emp_conf_nfe.empn_lote_nfe, 0) empn_lote_nfe ');
    Query.SQL.Add(' from tb_emp_conf_nfe                                ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa) ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open();

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;

  finally
    FreeAndNil(Query);
  end;
end;

function RetornarIDXML(pXML: String): String;
var
  vXMLDoc: IXMLDocument;
  LNodeElement, LNode: IXMLNode;
  id: String;
begin
  vXMLDoc := TXMLDocument.Create(nil);
  Try
    // abre o XML
    vXMLDoc.LoadFromXML(pXML);

    LNode := vXMLDoc.DocumentElement.ChildNodes.FindNode('Nfse');
    // Le os dados contido nó principal
    LNodeElement := LNode.ChildNodes.Get(0);


    id := LNodeElement.Attributes['Id'];


    REsult := id;
  finally
  end;
end;

end.
