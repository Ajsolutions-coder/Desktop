unit UClassNFe;

interface

uses StrUtils, UDMNFe, UClassGlobal, System.SysUtils, ACBrNFe, FireDAC.Comp.Client, pcnConversao, pcnConversaoNFe, Controls, DateUtils,
  pcnAuxiliar, ACBrValidador, ACBrUtil, SHDocVw, Winapi.msxml, System.Variants, System.Classes, Forms,
  UClassCliente, ACBrDFeSSL, ACBrDFeConfiguracoes, blcksock, Winapi.ShellAPI, Winapi.Windows,
  MaskUtils, ClientClassesUnit1, MidasLib, Midas,
  vcl.Dialogs, ACBRNFeDANFECLass, Wpp.Manager, Wpp.Types, Wpp.Utils;
  type
  TValorTributos = record
    vTribNacionais: Currency;
    vTribEstaduais: Currency;
    vTribMunicipal: Currency;
  end;

  procedure AbrirQuery(pNotaFiscal: Integer; pTransacao: TFDTransaction);
  procedure  AbrirQueryDI(pAbertura: TParametro);
  procedure FecharQuery();
  procedure AtualizarStatusNotaFiscal(pNotaFiscal: Integer; pStatus: String; pTransacao: TFDTransaction);
  procedure AtualizarEnvioEmailNotaFiscal(pNotaFiscal: Integer; pEmail: String; pTransacao: TFDTransaction);
  function RetornarEmailDestinatario(pNota: integer): string;
  function RetornarXMLNFe(pIdNota: integer): string;
  function RetornarIDNotaFiscal(pModelo: string; pSerie, pNumero, pAmbiente: Integer): Integer;
  procedure AbrirQueryListaRecebimentosEspecie(pNotaFiscal: Integer);
  procedure AbrirQueryListaFinanceiro(pNotaFiscal: Integer);
  function ConfigurarComponenteNFCe: Boolean;
  function ConfigurarComponenteNFE: Boolean;
  function ConfigurarComponente(pModelo: String = '55'): Boolean;
  procedure AlterarDataHoraUltimaVerificacaoSefaz();
  function VerificarStatus(pDisparoErro: Boolean): Boolean;
  function CalcularTributosAprox(pNotaId: Integer; pTransacao: TFDTransaction): TValorTributos;
  function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pNatOp: Integer; pValorTotal, pAliqCredIcms, pValorCredICMS: Currency; pTipoDest, pUF: string; pTransacao: TFDTransaction): string;
  function MontarDadosAdicionaisObrigatoriosNFCe(pNotaFiscal: Integer; pValorTotal: Currency; pTransacao: TFDTransaction): string;
  function MontarFormasPagtoObs(pNotaFiscal: Integer): String;
  function MontarVendedorObs(pVendedor: Integer): String;
  function MontarPedidosObs(pNotaFiscal: Integer): String;
  procedure AtualizarDtHrContigencia(pDataHora: TDateTime);
  function RetornarDadosAdicionais(pTipoDest: String; pGeraFunRural: Boolean; pTransacao: TFDTransaction): String;
  function PreencherDadosNFe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction; pDataHora: TDateTime = 0): Boolean;
  procedure AtualizarDadosNFe(pIdNotaFiscal, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pRecibo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
  procedure AtualizarDadosCancNFe(pIdNotaFiscal, pCodRetorno: Integer; pMotivo, pMsgRetorno, pProtocolo, pCaminhoXML, pXML, pXMLCanc: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
  procedure GerarNotaFiscal(pTransacao: TFDTransaction);
  procedure ValidarNotaFiscal();
  procedure AssinarNotaFiscal();
  function TransmitirNotaFiscal(pTransacao: TFDTransaction; pImprimir: Boolean = False; pSincrono: Boolean = False; pIgnorarEmissaoAtrasada: Boolean = False; pRetransmitirSemProt: Boolean = False): String;
  procedure ConfigurarEnvioEmail();
  procedure EnviarEmailNFe(pTransacao: TFDTransaction; pDestinatario: String; pAssunto: String = ''; pMsg: String = ''; pCancelamento:Boolean = False);
  procedure AtualizarDadosCartaCorrecao(pIdNotaFiscal, pSeq: Integer; pProtocolo, pCaminhoXML, pXML, pCorrecao: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
  procedure TransmitirCartaCorrecao(pXML, pCorrecao: String; pSeq: Integer; pTransacao: TFDTransaction);
  procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
  procedure ImprimirInutilizacao(pXML: String);
  procedure ConfigurarEnvioEmailRelatorios(pCliente: integer = 0);
  procedure ImprimeDanfeNotaFiscal();
  procedure AbrirDanfePDF(pCaminho: string);
  procedure PreVisualizarDANFE(pIdNota: Integer; pTransacao: TFDTransaction; pPDF: Boolean = True);
  procedure ConsultarSituacaoXMLSefaz(pXML: String);
  procedure ConsultarSituacaoChaveNFefaz(pChave: String);
  procedure CancelarNFe(pXML, pMotivo, pTipo: String; pTransacao: TFDTransaction; pChaveSubstituta: String = ''; pProtocolo: String = '');
  procedure CarregarComponenteNFeComXML(pXML: string);
  procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
  procedure ImprimiEvento(pXMLNF, pXMLEvento: string);
  function ProximoLoteNFe(): integer;
  function VerificarNotasNaoInutilizadas(): String;

  procedure EnviarWhatsAppNFe(pTransacao: TFDTransaction; pDestinatario: String; pAssunto: String = ''; pMsg: String = '');
  function RetornarCelularDestinatario(pNota: integer): string;
  procedure EnviarEmailEvento(pXMLNF, pXMLEvento, pEmail, pAssunto, pMensagem: String);

var
  VisualizarXML: String;

implementation

uses UDMBase, UClassProduto, UClassFornecedor, UClassNFePreencher, UClassVendedor; //, UClassNFeLote,UClassMapaMesa;

procedure AbrirQuery(pNotaFiscal: Integer; pTransacao: TFDTransaction);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMNFe.fdqryTB_NOTA_FISCAL.Transaction := pTransacao;
  DMNFe.fdqryTB_NOTA_FISCAL.Close;
  DMNFe.fdqryTB_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFe.fdqryTB_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pNotaFiscal;
  DMNFe.fdqryTB_NOTA_FISCAL.Open;

  DMNFe.fdqryTB_NOTA_FISCAL.Transaction := pTransacao;
  DMNFe.fdqryTB_NOTA_FISCAL_LOCAL.Close;
  DMNFe.fdqryTB_NOTA_FISCAL_LOCAL.ParamByName('nfl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFe.fdqryTB_NOTA_FISCAL_LOCAL.ParamByName('nfl_id').AsInteger := pNotaFiscal;
  DMNFe.fdqryTB_NOTA_FISCAL_LOCAL.Open;

  // AbrirQuery Itens NF
  DMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Transaction := pTransacao;
  DMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  DMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
  DMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Open();

  // AbrirQuery Itens NF
  DMNFe.fdqryLISTA_NOTA_FISCAL_REF.Transaction := pTransacao;
  DMNFe.fdqryLISTA_NOTA_FISCAL_REF.Close;
  DMNFe.fdqryLISTA_NOTA_FISCAL_REF.ParamByName('nfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFe.fdqryLISTA_NOTA_FISCAL_REF.ParamByName('nfr_nota_fiscal').AsInteger := pNotaFiscal;
  DMNFe.fdqryLISTA_NOTA_FISCAL_REF.Open();

  DMNFe.fdqryLISTA_LOTES.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  DMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  DMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  DMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  DMNFe.fdqryRECEBIMENTO_ESPECIE.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;

//  TNFeLote.MontarQueryItemsLote();
end;

// Informações DI - Produtos Importados
procedure  AbrirQueryDI(pAbertura: TParametro);
begin
  DMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  DMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
  DMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_item').AsInteger := pAbertura.pInteger02;
  DMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Open;
end;

procedure FecharQuery();
begin
  DMNFe.fdqryTB_NOTA_FISCAL.Close;
  DMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  DMNFe.fdqryLISTA_NOTA_FISCAL_REF.Close;
end;

procedure AtualizarStatusNotaFiscal(pNotaFiscal: Integer; pStatus: String; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_nota_fiscal set                      ');
    Query.SQL.Add(' tb_nota_fiscal.nf_id_servidor = null,          ');
    Query.SQL.Add(' tb_nota_fiscal.nf_status = :nf_status          ');
    Query.SQL.Add(' where (nf_empresa = :nf_empresa) and          ');
    Query.SQL.Add('       (nf_id = :nf_id)                         ');
    Query.ParamByName('nf_status').AsString := pStatus;
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNotaFiscal;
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
    Query.SQL.Add(' update tb_nota_fiscal set                              ');
    Query.SQL.Add('   tb_nota_fiscal.nf_email_enviado = :nf_email_enviado,   ');
    Query.SQL.Add('   tb_nota_fiscal.nf_email_dest    = :nf_email_dest       ');
    Query.SQL.Add(' where (nf_empresa = :nf_empresa) and          ');
    Query.SQL.Add('       (nf_id = :nf_id)                         ');
    Query.ParamByName('nf_email_enviado').AsString := 'S';
    Query.ParamByName('nf_email_dest').AsString    := pEmail;
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNotaFiscal;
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

function RetornarCelularDestinatario(pNota: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                              ');
    Query.SQL.Add('    tb_cliente.cli_celular                                                                                                           ');
    Query.SQL.Add(' from tb_nota_fiscal                                                                                                                 ');
    Query.SQL.Add('   inner join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id) ');
    Query.SQL.Add(' where                                                                                                                               ');
    Query.SQL.Add('   (                                                                                                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)                                                                                      ');
    Query.SQL.Add('   and                                                                                                                               ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id = :nf_id)                                                                                                ');
    Query.SQL.Add('   )                                                                                                                                 ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNota;
    Query.Open();
    Result := Query.FieldByName('cli_celular').AsString;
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
    Query.SQL.Add('    tb_nota_fiscal_nfe.nfe_xml                               ');
    Query.SQL.Add(' from tb_nota_fiscal_nfe                                     ');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)            ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_nota_fiscal_nfe.nfe_notafiscal = :nfe_id)              ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfe_id').AsInteger := pIdNota;
    Query.Open();
    Result := Query.FieldByName('nfe_xml').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarIDNotaFiscal(pModelo: string; pSerie, pNumero, pAmbiente: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1                                            ');
    Query.SQL.Add('    coalesce(tb_nota_fiscal.nf_id, 0) as nf_id            ');
    Query.SQL.Add('from tb_nota_fiscal                                       ');
    Query.SQL.Add('    left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)           ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_modelo = :nf_modelo)             ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_serie = :nf_serie)               ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_numero = :nf_numero)             ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_emitir_receber = ''E'')          ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nota_fiscal_nfe.nfe_ambiente = :nfe_ambiente)    ');
    Query.SQL.Add('   order by tb_nota_fiscal.nf_id desc                     ');

    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_modelo').AsString   := pModelo;
    Query.ParamByName('nf_serie').AsInteger   := pSerie;
    Query.ParamByName('nf_numero').AsInteger  := pNumero;
    Query.ParamByName('nfe_ambiente').AsInteger  := pAmbiente;
    Query.Open;
    Result := Query.FieldByName('nf_id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaRecebimentosEspecie(pNotaFiscal: Integer);
begin
  DMNFe.fdqryRECEBIMENTO_ESPECIE.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  DMNFe.fdqryRECEBIMENTO_ESPECIE.Close();
  DMNFe.fdqryRECEBIMENTO_ESPECIE.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFe.fdqryRECEBIMENTO_ESPECIE.ParamByName('rec_nota_fiscal').AsInteger   := pNotaFiscal;
  DMNFe.fdqryRECEBIMENTO_ESPECIE.Open();
end;

procedure AbrirQueryListaFinanceiro(pNotaFiscal: Integer);
begin
  DMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  DMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Close();
  DMNFe.fdqryLISTA_NOTA_FISCAL_FIN.ParamByName('nff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFe.fdqryLISTA_NOTA_FISCAL_FIN.ParamByName('nff_nota_fiscal').AsInteger   := pNotaFiscal;
  DMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Open();
end;

function ConfigurarComponenteNFCe: Boolean;
var
  ok: Boolean;
begin
   Result := False;
  try
    if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe)) then
      begin
         ForceDirectories(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe);
         if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe)) then
             raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');
      end;

    // Repassa Dados para componente AcBrNFe
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX  := Trim(TGlobal.GetInstance.EmpnCertificadoCaminho);
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie := Trim(TGlobal.GetInstance.EmpnCertificadoSerial);
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.Senha       := Trim(TGlobal.GetInstance.EmpnCertificadoSenha);
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;

    // Geral
    DMNFe.ACBrNFeNota.Configuracoes.Geral.ModeloDF             := moNFCe;
    // Versão Nota Fiscal
    if (TGlobal.GetInstance.EmpnCertificadoSSLLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLLib := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLLib := libCustom;

    if (TGlobal.GetInstance.EmpnCertificadoSSLCryptLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib := cryWinCrypt;

    if (TGlobal.GetInstance.EmpnCertificadoSSLHttpLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHTTPLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib := httpWinHttp;

    if (TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := xsMsXml;

//    if not(TGlobal.GetInstance.EmpnWsSSLType = EmptyStr) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType      := TSSLType(TGlobal.GetInstance.EmpnWsSSLTypeNFCe)
//     else
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType        := LT_TLSv1_2;

    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_all')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSHv2')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv2')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv3')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_1')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_2')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_3')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

    // Versão Nota Fiscal
    DMNFe.ACBrNFeNota.Configuracoes.Geral.VersaoDF              := StrToVersaoDF(ok, TGlobal.GetInstance.EmpnVersaoNFCe);
    if (trim(TGlobal.GetInstance.EmpnVersaoQRCode) = '0')
       or (trim(TGlobal.GetInstance.EmpnVersaoQRCode) = '1')
       or (trim(TGlobal.GetInstance.EmpnVersaoQRCode) = '2')
       or (trim(TGlobal.GetInstance.EmpnVersaoQRCode) = '3') then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.VersaoQRCode          := StrToVersaoQrCode(ok, TGlobal.GetInstance.EmpnVersaoQRCode)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.VersaoQRCode          := StrToVersaoQrCode(ok, '3');


    DMNFe.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
    DMNFe.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarRespostaNFCe = 'S');
    DMNFe.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrig = 'S');

    if (TGlobal.GetInstance.EmpnGerarTagRepasseICMS = 'S') then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtSempre
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtNunca;

    DMNFe.ACBrNFeNota.Configuracoes.Geral.ValidarDigest := False;
    DMNFe.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
    DMNFe.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;
    DMNFe.ACBrNFeNota.Configuracoes.Geral.FormatoAlerta    := '[ %TAGNIVEL%%TAG% ]   %DESCRICAO% - %MSG%';

    DMNFe.ACBrNFeNota.Configuracoes.Geral.IdCSC                 := Trim(TGLobal.GetInstance.EmpnIdCSCNFCe);
    DMNFe.ACBrNFeNota.Configuracoes.Geral.CSC                   := Trim(TGLobal.GetInstance.EmpnCSCNFCe);

    DMNFe.ACBrNFeNota.Configuracoes.RespTec.IdCSRT                 := TGLobal.GetInstance.EmrtIdCSRT;
    DMNFe.ACBrNFeNota.Configuracoes.RespTec.CSRT                   := Trim(TGLobal.GetInstance.EmrtCSRT);

    // WebServices
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

    DMNFe.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := Trim(TGlobal.GetInstance.EmpnWsProxyHost);
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := Trim(TGlobal.GetInstance.EmpnWsProxyPorta);
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := Trim(TGlobal.GetInstance.EmpnWsProxyUsuario);
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := Trim(TGlobal.GetInstance.EmpnWsProxySenha);
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

    with DMNFe.ACBrNFeNota.Configuracoes.Arquivos do
    begin
      SalvarApenasNFeProcessadas := True;
      Salvar             := True;
      SepararPorMes      := True;
      AdicionarLiteral   := False;
      EmissaoPathNFe     := True;
      SalvarEvento       := True;
      SepararPorCNPJ     := False;
      SepararPorModelo   := True;
      PathSalvar         := Trim(TGlobal.GetInstance.EmpnCaminhoLOGNFCe);
      PathSchemas        := Trim(TGlobal.GetInstance.EmpnGeralArquivosSchema);
      PathNFe            := Trim(TGlobal.GetInstance.EmpnCaminhoNFCe);
      PathInu            := Trim(TGlobal.GetInstance.EmpnCaminhoInu);
      PathEvento         := Trim(TGlobal.GetInstance.EmpnCaminhoEVENTONFCe);
    end;

//    // tempo de retorno
//    if (TGlobal.GetInstance.EmpnWsAjustarAguardar = 'S') or (TGlobal.GetInstance.EmpnWsAjustarAguardar = 'N') then
//    begin
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := (TGlobal.GetInstance.EmpnWsAjustarAguardar = 'S');
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := TGlobal.GetInstance.EmpnWsAguardarCons;
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.IntervaloTentativas := TGlobal.GetInstance.EmpnWsIntervalo;
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.Tentativas          := TGlobal.GetInstance.EmpnWsTentativas;
//    end
//    else
//    begin
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.IntervaloTentativas := 1000;
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.Tentativas          := 1000;
//    end;

//    DMNFe.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := (TGlobal.GetInstance.EmpnWsAjustarAguardar = 'S');
//    if (TGlobal.GetInstance.EmpnWsAguardarCons > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := TGlobal.GetInstance.EmpnWsAguardarCons
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 1000;

//    if (TGlobal.GetInstance.EmpnWsIntervalo > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.IntervaloTentativas := TGlobal.GetInstance.EmpnWsIntervalo
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.IntervaloTentativas := 1000;

//    if (TGlobal.GetInstance.EmpnWsTentativas > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.Tentativas          := TGlobal.GetInstance.EmpnWsTentativas
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.Tentativas          := 5;

//    if (TGlobal.GetInstance.EmpnWsTimeOut > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnWsTimeOut
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := 5000;

    // Danfe
    DMNFe.ACBrNFeNota.DANFE := DMNFe.ACBrNFeDANFCEFR;
    DMNFe.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '4');
    DMNFe.ACBrNFeDANFCEFR.MostraPreview := (TGlobal.GetInstance.EmpnNFCePreview <> 'N');
    DMNFe.ACBrNFeDANFCEFR.MostraSetup := (TGlobal.GetInstance.EmpnNFCeSetup <> 'N');
    DMNFe.ACBrNFeDANFCEFR.NumCopias := 1;

    if (DMNFe.ACBrNFeNota.Configuracoes.Geral.FormaEmissao = teOffLine) then
    begin
      if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
        DMNFe.ACBrNFeDANFCEFR.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
    end
    else
    begin
      if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
        DMNFe.ACBrNFeDANFCEFR.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
    end;

//    DMNFe.ACBrNFeDANFCEFR.ExibeResumoCanhoto := True;
    // Logo
    DMNFe.ACBrNFeDANFCEFR.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
    DMNFe.ACBrNFeDANFCEFR.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDFNFCe;
    DMNFe.ACBrNFeDANFCEFR.Impressora := TGlobal.GetInstance.RetornarNomeImpressoraPadrao;
    DMNFe.ACBrNFeDANFCEFR.Sistema    := 'AJ Solutions (32) 98712-1992';

    if (TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe <> EmptyStr) then
    begin
      DMNFe.ACBrNFeDANFCEFR.FastFile := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe;
      DMNFe.ACBrNFeDANFCEFR.FastFileEvento := ExtractFilePath(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe) + '\EVENTOSNFCE.fr3';
      DMNFe.ACBrNFeDANFCEFR.FastFileInutilizacao := ExtractFilePath(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe) + '\INUTILIZACAONFCE.fr3';
    end
    else
    begin
      DMNFe.ACBrNFeDANFCEFR.FastFile := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\DANFeNFCe5_00.fr3';
      DMNFe.ACBrNFeDANFCEFR.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\EVENTOSNFCE.fr3';
      DMNFe.ACBrNFeDANFCEFR.FastFileInutilizacao := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\INUTILIZACAONFCE.fr3';
    end;

    DMNFe.ACBrNFeDANFCEFR.MargemEsquerda := 0;
    DMNFe.ACBrNFeDANFCEFR.MargemDireita := 0;
    DMNFe.ACBrNFeDANFCEFR.MargemSuperior := 0;
    DMNFe.ACBrNFeDANFCEFR.MargemInferior := 0;

    //DMNFe.ACBrNFeDANFCEFR.ExpandeLogoMarca := (TGlobal.GetInstance.EmpnExpandirLogoNFCe = 'S');
    if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDFNFCe))) then
      CreateDir(TGlobal.GetInstance.EmpnCaminhoPDFNFCe);
//    end;
    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao configurar: ' + E.Message);
    end;
  end;
end;

function ConfigurarComponenteNFE: Boolean;
var
  ok: Boolean;
begin
   Result := False;
  try
    if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosResposta)) then
      begin
         ForceDirectories(TGlobal.GetInstance.EmpnGeralArquivosResposta);
         if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosResposta)) then
             raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');
      end;

    // Repassa Dados para componente AcBrNFe
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX  := TGlobal.GetInstance.EmpnCertificadoCaminho;
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;
    DMNFe.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;

    // Geral
    DMNFe.ACBrNFeNota.Configuracoes.Geral.ModeloDF := moNFe;

    // Versão Nota Fiscal
    if (TGlobal.GetInstance.EmpnCertificadoSSLLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLLib := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLLib := libCustom;

    if (TGlobal.GetInstance.EmpnCertificadoSSLCryptLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib := cryWinCrypt;

    if (TGlobal.GetInstance.EmpnCertificadoSSLHTTPLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHTTPLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib := httpWinHttp;

    if (TGlobal.GetInstance.EmpnCertificadoSSLXMLSignLib > -1) then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXMLSignLib)
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := xsMsXml;


    DMNFe.ACBrNFeNota.Configuracoes.Geral.VersaoDF            := StrToVersaoDF(ok, TGlobal.GetInstance.EmpnVersaoNFe);
    DMNFe.ACBrNFeNota.Configuracoes.Geral.VersaoQRCode        := StrToVersaoQrCode(ok, TGlobal.GetInstance.EmpnVersaoQRCode);

    DMNFe.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
    DMNFe.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarResposta = 'S');
    DMNFe.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrig = 'S');

    if (TGlobal.GetInstance.EmpnGerarTagRepasseICMS = 'S') then
      DMNFe.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtSempre
    else
      DMNFe.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtNunca;

    DMNFe.ACBrNFeNota.Configuracoes.Geral.ValidarDigest := False;
    DMNFe.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
    DMNFe.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;

    DMNFe.ACBrNFeNota.Configuracoes.RespTec.IdCSRT                 := TGLobal.GetInstance.EmrtIdCSRT;
    DMNFe.ACBrNFeNota.Configuracoes.RespTec.CSRT                   := Trim(TGLobal.GetInstance.EmrtCSRT);

    // WebServices
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

    DMNFe.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
    DMNFe.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

//    if (TGlobal.GetInstance.EmpnWsSSLType > -1) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType      :=  TSSLType(TGlobal.GetInstance.EmpnWsSSLType)
//    else
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType        := LT_TLSv1_2;
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_3')) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

    with DMNFe.ACBrNFeNota.Configuracoes.Arquivos do
    begin
      SalvarApenasNFeProcessadas := True;
      Salvar             := True;
      SepararPorMes      := True;
      AdicionarLiteral   := False;
      EmissaoPathNFe     := True;
      SalvarEvento       := True;
      SepararPorCNPJ     := False;
      SepararPorModelo   := True;
//      PathSalvar         := TGlobal.GetInstance.EmpnCaminhoLOG;
//      PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema;
      PathNFe            := TGlobal.GetInstance.EmpnCaminhoNFe;
      PathInu            := TGlobal.GetInstance.EmpnCaminhoInu;
      PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTO;
      DownloadDFe.PathDownload  := TGlobal.GetInstance.EmpnCaminhoXMLRecebido;
      PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\LOG';
      PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFE';


    end;

//    DMNFe.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := (TGlobal.GetInstance.EmpnWsAjustarAguardar = 'S');
//    if (TGlobal.GetInstance.EmpnWsAguardarCons > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := TGlobal.GetInstance.EmpnWsAguardarCons
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 1000;

//    if (TGlobal.GetInstance.EmpnWsIntervalo > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.IntervaloTentativas := TGlobal.GetInstance.EmpnWsIntervalo
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.IntervaloTentativas := 1000;

//    if (TGlobal.GetInstance.EmpnWsTentativas > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.Tentativas          := TGlobal.GetInstance.EmpnWsTentativas
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.Tentativas          := 5;

//    if (TGlobal.GetInstance.EmpnWsTimeOut > 0) then
//      DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnWsTimeOut
//    else
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := 5000;

    // Danfe
    DMNFe.ACBrNFeNota.DANFE := DMNFe.ACBrNFeDANFEFast;
    DMNFe.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '1');
    // Exibir opçoes de impressao
    DMNFe.ACBrNFeDANFEFast.MostraPreview := (TGlobal.GetInstance.EmpnNFePreview <> 'N');
    DMNFe.ACBrNFeDANFEFast.MostraSetup := (TGlobal.GetInstance.EmpnNFeEscolherImpressora <> 'N');
    DMNFe.ACBrNFeDANFEFast.NumCopias := 1;
    if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
      DMNFe.ACBrNFeDANFEFast.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias;

    DMNFe.ACBrNFeDANFEFast.ExibeResumoCanhoto := True;
    // Logo
    DMNFe.ACBrNFeDANFEFast.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
    DMNFe.ACBrNFeDANFEFast.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDF;
    DMNFe.ACBrNFeDANFEFast.Sistema := 'AJ Solutions (32) 98712-1992';
    DMNFe.ACBrNFeDANFEFast.Impressora := TGlobal.GetInstance.RetornarNomeImpressoraPadrao;

//    if (TGlobal.GetInstance.EmpnGeralArquivoReport <> EmptyStr) then
//    begin
//      DMNFe.ACBrNFeDANFEFast.FastFile := TGlobal.GetInstance.EmpnGeralArquivoReport;
//      DMNFe.ACBrNFeDANFEFast.FastFileEvento := ExtractFilePath(TGlobal.GetInstance.EmpnGeralArquivoReport) + '\EVENTOS.fr3';
//      DMNFe.ACBrNFeDANFEFast.FastFileInutilizacao := ExtractFilePath(TGlobal.GetInstance.EmpnGeralArquivoReport) + '\INUTILIZACAO.fr3';
//    end
//    else
//    begin
      DMNFe.ACBrNFeDANFEFast.FastFile := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\DANFeRetratoNovo.fr3';
      DMNFe.ACBrNFeDANFEFast.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\EVENTOS.fr3';
      DMNFe.ACBrNFeDANFEFast.FastFileInutilizacao := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\INUTILIZACAO.fr3';
//    end;

    DMNFe.ACBrNFeDANFEFast.MargemEsquerda := 0;
    DMNFe.ACBrNFeDANFEFast.MargemDireita := 0;
    DMNFe.ACBrNFeDANFEFast.MargemSuperior := 0;
    DMNFe.ACBrNFeDANFEFast.MargemInferior := 0;

    //DMNFe.ACBrNFeDANFEFast.ExpandeLogoMarca := (TGlobal.GetInstance.EmpnGeralExpandirLogo = 'S');
    if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDF))) then
      CreateDir(TGlobal.GetInstance.EmpnCaminhoPDF);
//    end;
    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao configurar: ' + E.Message);
    end;
  end;
end;

function ConfigurarComponente(pModelo: String = '55'): Boolean;
begin
  if (pModelo = '65') then
    Result := ConfigurarComponenteNFCe
  else
    Result := ConfigurarComponenteNFE;
end;

procedure AlterarDataHoraUltimaVerificacaoSefaz();
var
  Query: TFDQuery;
begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMBase.fdtrnsBase;
//    Query.Close;
//    Query.SQL.Clear;
//
//    Query.SQL.Add(' update TB_EMP_CONF_NFE                                                  ');
//    Query.SQL.Add(' set                                                                     ');
//    Query.SQL.Add('     EMPN_DT_HR_ULTIMA_VERIFICACAO      = :EMPN_DT_HR_ULTIMA_VERIFICACAO ');
//    Query.SQL.Add(' where (EMPN_EMPRESA = :EMPN_EMPRESA)                                     ');
//
//    // Salvar apenas Arquivo sem caminho
//    Query.ParamByName('EMPN_DT_HR_ULTIMA_VERIFICACAO').AsDateTime := getNow;
//    Query.ParamByName('EMPN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
//
//    Tglobal.GetInstance.EmpnDtHrUltimaVerificacao :=  Query.ParamByName('EMPN_DT_HR_ULTIMA_VERIFICACAO').AsDateTime;
//    Query.ExecSQL;
//
//    if DMBase.fdtrnsBase.Active then
//      DMBase.fdtrnsBase.Commit;
//
//  finally
//    FreeAndNil(Query);
//  end;
end;

function VerificarStatus(pDisparoErro: Boolean): Boolean;
begin
  try
    Result := DMNFe.ACBrNFeNota.WebServices.StatusServico.Executar;
    UClassNFe.AlterarDataHoraUltimaVerificacaoSefaz;
  except
    on E: Exception do
    begin
      Result := False;

      UClassNFe.AlterarDataHoraUltimaVerificacaoSefaz;
      if (pDisparoErro) then
        raise Exception.Create(E.Message);
    end;
  end;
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

function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pNatOp: Integer; pValorTotal, pAliqCredIcms, pValorCredICMS: Currency; pTipoDest, pUF: string; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
  vValorTributos : TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
//  vObjTrbiributacao: TTrbiTributo;
  vValorCreditoIcms: Currency;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal, pTransacao);
    if (TGlobal.GetInstance.EmpCrt = 1) then
      vDadosAdicionais := 'DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

    if (TGlobal.GetInstance.EmpCrt = 1) and (pValorCredIcms > 0) then
    vDadosAdicionais := vDadosAdicionais + #13 + 'PERMITE O APROVEITAMENTO DO CRÉDITO DE ICMS NO VALOR DE R$' + FormatCurr(',0.00', pValorCredIcms) + ' CORRESPONDENTE À ALÍQUOTA DE ' + FormatCurr(',0.00', pAliqCredIcms) + '%, NOS TERMOS DO ART. 23 DA LEI COMPLEMENTAR 123.';



    vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                                 ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                                 ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' ;

  // Valores Agrupados por CFOP
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_nota_fiscal_item.nfi_cfop,                            ');
    Query.SQL.Add('       sum (tb_nota_fiscal_item.nfi_valor_total) as Total_Cfop  ');
    Query.SQL.Add('from tb_nota_fiscal_item                                        ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add(' ( tb_nota_fiscal_item.nfi_empresa = :nfi_empresa )             ');
    Query.SQL.Add(' and ( tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal ) ');
    Query.SQL.Add('  group by tb_nota_fiscal_item.nfi_cfop                         ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL CFOP ' + Query.FieldByName('nfi_cfop').AsString +': '
                         +FormatCurr(',0.00', Query.FieldByName('Total_Cfop').AsCurrency) + '.';

      if (pAliqCredIcms > 0) and ((Query.FieldByName('nfi_cfop').AsString = '5102') or (Query.FieldByName('nfi_cfop').AsString = '6102')) then
        vValorCreditoIcms := vValorCreditoIcms + (Query.FieldByName('Total_Cfop').AsCurrency * pAliqCredIcms / 100);

      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vDadosAdicionais;
end;


function MontarDadosAdicionaisObrigatoriosNFCe(pNotaFiscal: Integer; pValorTotal: Currency; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
  vValorTributos : TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
  //vObjTrbiributacao: TTrbiTributo;
  vValorCreditoIcms: Currency;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal, pTransacao);
    if (TGlobal.GetInstance.EmpCrt = 1) then
      vDadosAdicionais := ' DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

    vDadosAdicionais := vDadosAdicionais + #13 + ' TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                                 ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                                 ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' ;


  Result := vDadosAdicionais;
end;

function MontarFormasPagtoObs(pNotaFiscal: Integer): String;
var
  vDescricao: String;
begin
  vDescricao := EmptyStr;
  UClassNFe.AbrirQueryListaRecebimentosEspecie(pNotaFiscal);
  try
    if not(DMNFe.fdqryRECEBIMENTO_ESPECIE.RecordCount > 0) then
      exit;
    DMNFe.fdqryRECEBIMENTO_ESPECIE.FetchAll;
    DMNFe.fdqryRECEBIMENTO_ESPECIE.First;

    while not(DMNFe.fdqryRECEBIMENTO_ESPECIE.Eof) do
    begin
      if (vDescricao <> EmptyStr) then
        vDescricao := vDescricao + ', ';
      vDescricao := vDescricao + DMNFe.fdqryRECEBIMENTO_ESPECIEESP_DESCRICAO.AsString + ': ' + FormatCurr(',0.00', DMNFe.fdqryRECEBIMENTO_ESPECIEVALOR_DOCUMENTO.AsCurrency);
      DMNFe.fdqryRECEBIMENTO_ESPECIE.Next;
    end;
    vDescricao := ' Pagamentos: (' + vDescricao  + ')';
  finally
    DMNFe.fdqryRECEBIMENTO_ESPECIE.Close;
    Result := vDescricao;
  end;
end;

function MontarVendedorObs(pVendedor: Integer): String;
var
  vPessoa: TVendedor;
begin
  Result := '';
  vPessoa := UClassVendedor.RetornarDadosVendedor(pVendedor);
  try
    if (vPessoa.VdrId > 0) then
    begin
      Result := ' Vendedor: ' + IntToStr(vPessoa.VdrId) + ' - ' + vPessoa.VdrRSocialNome;
    end;
  finally
    FreeAndNil(vPessoa);
  end;
end;

function MontarPedidosObs(pNotaFiscal: Integer): String;
var
  vDescricao: String;
  Query: TFDQuery;
begin
  vDescricao := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select distinct                                              ');
    Query.SQL.Add('      tb_nota_fiscal_item.nfi_pedido_venda                     ');
    Query.SQL.Add('  from tb_nota_fiscal_item                                     ');
    Query.SQL.Add('  where                                                        ');
    Query.SQL.Add('   (                                                           ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)         ');
    Query.SQL.Add('   and                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal) ');
    Query.SQL.Add('   and                                                         ');
    Query.SQL.Add('      (coalesce(tb_nota_fiscal_item.nfi_pedido_venda, 0) > 0)  ');
    Query.SQL.Add('   )                                                           ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open();
    while not(Query.Eof) do
    begin
      if (vDescricao = EmptyStr) then
        vDescricao := Query.FieldByName('nfi_pedido_venda').AsString
      else
        vDescricao := vDescricao + ', ' + Query.FieldByName('nfi_pedido_venda').AsString;
      Query.Next;
    end;
    if (vDescricao <> EmptyStr) then
    begin
      if (Query.RecordCount > 1) then
        vDescricao := ' Pedidos: ' + vDescricao + '.'
      else
        vDescricao := ' Pedido: ' + vDescricao + '.';
    end;
  finally
    FreeAndNil(Query);
    Result := vDescricao;
  end;
end;

procedure AtualizarDtHrContigencia(pDataHora: TDateTime);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_EMP_CONF_NFE set                         ');
    Query.SQL.Add(' TB_EMP_CONF_NFE.EMPN_DT_HR_CONT = :EMPN_DT_HR_CONT ');
    Query.SQL.Add(' where (EMPN_EMPRESA = :EMPN_EMPRESA)               ');
    Query.ParamByName('EMPN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('EMPN_DT_HR_CONT').AsDateTime := pDataHora;

    TGlobal.GetInstance.EmpnDtHrCont := pDataHora;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosAdicionais(pTipoDest: String; pGeraFunRural: Boolean; pTransacao: TFDTransaction): String;
var
  vDadosAdicionais: String;
  vDescFormaPagto, vVendedorObs, vPedidoObs: String;
  vFornecedor: TFornecedor;
begin
  vDadosAdicionais := '';
  // Montar Dados Adicionais com informações de tributos obrigátoria se não for NFC-e (modelo 65) finalidade da NF for 1 - NORMAL
  if (DMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger = 65) then
  begin



    vDadosAdicionais := UClassNFe.MontarDadosAdicionaisObrigatoriosNFCe(DMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                                    DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency,
                                                                    pTransacao);
    if (DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_ID.Asinteger > 0) then
      vDadosAdicionais := vDadosAdicionais + #13 +
      iif(DMNFe.fdqryTB_NOTA_FISCALNF_TIPO_LOCAL.AsString = 'R', 'Local Retirada: ', 'Local Entrega: ')
      + DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_LOGRADOURO.AsString + ', ' + iif(DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NUMERO.AsString <> EmptyStr, DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NUMERO.AsString, 'S/N')
      + iif(DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COMPLEMENTO.AsString <> EmptyStr, ', ' + DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COMPLEMENTO.AsString, '')
      + iif(DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_BAIRRO.AsString <> EmptyStr, ', ' + DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_BAIRRO.AsString, '')
      + iif(DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE.AsInteger > 0, ', ' + DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE_NOME.AsString + '-' + DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_UF.AsString, '')
      + iif(DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NOME.AsString <> EmptyStr, ', ' + iif(DMNFe.fdqryTB_NOTA_FISCALNF_TIPO_LOCAL.AsString = 'R', 'Expedidor: ', 'Recebedor: ') + DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NOME.AsString, '')
      + iif(DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString <> EmptyStr, ' Tel: ' + FormatMaskText(Tglobal.GetInstance.RetornarMascaraTelefone(DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString),
                                                                                                        DMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString), '');

    if (DMNFe.fdqryTB_NOTA_FISCALNF_NUMERO_DAV.AsInteger > 0) then
      vDadosAdicionais := vDadosAdicionais + '#DAV ' + DMNFe.fdqryTB_NOTA_FISCALNF_NUMERO_DAV.AsString;

  end
  else
  if (DMNFe.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) then
  begin
    vDadosAdicionais := UClassNFe.MontarDadosAdicionaisObrigatorios(DMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                                    DMNFe.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger,
                                                                    DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency,
                                                                    DMNFe.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency,
                                                                    DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS.AsCurrency,
                                                                    pTipoDest,
                                                                    DMNFe.fdqryTB_NOTA_FISCALNF_DEST_UF.AsString,
                                                                    pTransacao);
    if (DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat > 0) then
      vDadosAdicionais := vDadosAdicionais + #13 + ' ICMS UF DEST. R$' + FormatCurr(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat);

    if (DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP_UF_DEST.AsFloat > 0) then
      vDadosAdicionais := vDadosAdicionais + ' FCP UF DEST. R$' + FormatCurr(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP_UF_DEST.AsFloat);

    if (DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat > 0) then
      vDadosAdicionais := vDadosAdicionais + ' ICMS Desonerado R$ ' + FormatCurr(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat);

    // preencher os dados do FUNRURAL se no fornecedor tiver preenchido e a referencia for de produtor rural

    if (DMNFe.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.Asstring = 'E' )then
    begin
        vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNFe.fdqryTB_NOTA_FISCALNF_PESSOA.asinteger);
        if vFornecedor.ForFunrural > 0 then
        begin
         vDadosAdicionais := vDadosAdicionais +  #13 +
                       'Desconto de ' + FormatFloat(',0.00',vFornecedor.ForFunrural ) + '% '
                       + '(' + FormatFloat(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat * (vFornecedor.ForFunrural / 100)) + ')'
                       + ' referente ao FUNRURAL, base de cálculo R$' + FormatFloat(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat) ;
        end;
    end;

    if (TGlobal.GetInstance.EmpnFunrural > 0) and (DMNFe.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.asString = 'S' )then
    begin

         vDadosAdicionais := vDadosAdicionais +  #13 +
                       'Desconto de ' + FormatFloat(',0.00',TGlobal.GetInstance.EmpnFunrural ) + '% '
                       + '(' + FormatFloat(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat * (TGlobal.GetInstance.EmpnFunrural / 100)) + ')'
                       + ' referente ao FUNRURAL, base de cálculo R$' + FormatFloat(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat) ;

    end;


  end
  else
  begin
    if (DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEV.AsFloat > 0) then
      vDadosAdicionais := 'IPI DEVOLVIDO NO VALOR DE R$' + FormatCurr(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEV.AsFloat) + '.';
  end;

  if ((DMNFe.fdqryTB_NOTA_FISCALNF_ICMS_DESON_TOTAL.AsString = 'S') and (DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat > 0)) then
      vDadosAdicionais := vDadosAdicionais + ' ICMS DESONERADO R$' + FormatCurr(',0.00', DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat);

  if (DMNFe.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString <> EmptyStr) then
    vDadosAdicionais := vDadosAdicionais + #13 + DMNFe.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString;

  if (DMNFe.fdqryTB_NOTA_FISCALNF_PEDIDO_OBS.AsString = 'S') then
  begin
    vPedidoObs := UclassNFe.MontarPedidosObs(DMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    if (vPedidoObs <> EmptyStr) then
      vDadosAdicionais := vDadosAdicionais + #13 + vPedidoObs;
  end;

  if (DMNFe.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO_OBS.AsString = 'S') then
  begin
    vDescFormaPagto := UclassNFe.MontarFormasPagtoObs(DMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    if (vDescFormaPagto <> EmptyStr) then
      vDadosAdicionais := vDadosAdicionais + #13 + vDescFormaPagto;
  end;

  if (DMNFe.fdqryTB_NOTA_FISCALNF_VENDEDOR_OBS.AsString = 'S') and (DMNFe.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger > 0) then
  begin
    vVendedorObs := UclassNFe.MontarVendedorObs(DMNFe.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger);
    if (vVendedorObs <> EmptyStr) then
      vDadosAdicionais := vDadosAdicionais + #13 + vVendedorObs;
  end;

  Result := vDadosAdicionais;
end;

function PreencherDadosNFe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction; pDataHora: TDateTime = 0): Boolean;
var
  vNfePreencher: TNFePreencher;
begin
  // Garantir que vai comitar a transação
  // pq agora a classe que gera e transmite NFe tem sua propria transação
  // necessário para solução de pendencias em segundo plano
  if (pTransacao.Active) then
    pTransacao.CommitRetaining;
  vNfePreencher := TNFePreencher.Create(DMNFe);
  try
    Result := vNfePreencher.PreencherDadosNFe(pIdNotaFiscal, pTransacao, pDataHora)
  finally
    FreeAndNil(vNfePreencher);
  end;
end;

procedure AtualizarDadosNFe(pIdNotaFiscal, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pRecibo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_NOTA_FISCAL_NFE                         ');
    Query.SQL.Add(' set                                               ');
    Query.SQL.Add('     NFE_CHAVE_ACESSO = :NFE_CHAVE_ACESSO,         ');
    if (pProtocolo <> EmptyStr) then
      Query.SQL.Add('     NFE_PROTOCOLO_AUT = :NFE_PROTOCOLO_AUT,       ');
    if (pRecibo <> EmptyStr) then
      Query.SQL.Add('     NFE_RECIBO = :NFE_RECIBO,                     ');
    if (pDataHora > 0) then
      Query.SQL.Add('     NFE_DATA_HORA_TRANS = :NFE_DATA_HORA_TRANS,   ');
    if (pCodRetorno > 0) then
      Query.SQL.Add('     NFE_COD_RETORNO = :NFE_COD_RETORNO,           ');
    if (pMsgRetorno <> EmptyStr) then
      Query.SQL.Add('     NFE_MSG_RETORNO = :NFE_MSG_RETORNO,           ');
    Query.SQL.Add('     NFE_CAMINHO_PDF = :NFE_CAMINHO_PDF,           ');
    Query.SQL.Add('     NFE_CAMINHO_XML = :NFE_CAMINHO_XML,           ');
    Query.SQL.Add('     NFE_USUARIO = :NFE_USUARIO,                   ');
    Query.SQL.Add('     NFE_XML = :NFE_XML,                           ');
    Query.SQL.Add('     NFE_LOTE = :NFE_LOTE                          ');
    Query.SQL.Add(' where (NFE_EMPRESA = :NFE_EMPRESA) and            ');
    Query.SQL.Add('       (NFE_NOTAFISCAL = :NFE_NOTAFISCAL)          ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFE_CAMINHO_XML').AsString  := pCaminhoXML;
    Query.ParamByName('NFE_CHAVE_ACESSO').AsString := pChaveAcesso;
    Query.ParamByName('NFE_XML').AsString          := pXML;
    Query.ParamByName('NFE_USUARIO').AsInteger     := TGlobal.GetInstance.UsuId;

    if (pCodRetorno > 0) then
      Query.ParamByName('NFE_COD_RETORNO').AsInteger := pCodRetorno;

    if (pMsgRetorno <> EmptyStr) then
      Query.ParamByName('NFE_MSG_RETORNO').AsString := copy(pMsgRetorno, 1, 200);

    if (pProtocolo <> EmptyStr) then
      Query.ParamByName('NFE_PROTOCOLO_AUT').AsString := pProtocolo;

    if (pRecibo <> EmptyStr) then
      Query.ParamByName('NFE_RECIBO').AsString := pRecibo;

    if (pDataHora > 0) then
      Query.ParamByName('NFE_DATA_HORA_TRANS').AsDateTime := pDataHora;

    // Se tiver Lote Foi transmitido
    if (pLote > 0) then
    begin
      Query.ParamByName('NFE_LOTE').AsInteger := pLote;
      Query.ParamByName('NFE_CAMINHO_PDF').AsString := TGlobal.GetInstance.EmpnCaminhoPDF + '\' + pChaveAcesso + '.PDF';
    end;

    Query.ParamByName('NFE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFE_NOTAFISCAL').AsInteger := pIdNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarDadosCancNFe(pIdNotaFiscal, pCodRetorno: Integer; pMotivo, pMsgRetorno, pProtocolo, pCaminhoXML, pXML, pXMLCanc: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_NOTA_FISCAL_NFE                               ');
    Query.SQL.Add(' set                                                     ');
    Query.SQL.Add('     NFE_COD_RETORNO      = :NFE_COD_RETORNO,            ');
    Query.SQL.Add('     NFE_MSG_RETORNO      = :NFE_MSG_RETORNO,            ');
    Query.SQL.Add('     NFE_CAMINHO_XML_CANC = :NFE_CAMINHO_XML_CANC,       ');
    Query.SQL.Add('     NFE_DATA_HORA_CANC = :NFE_DATA_HORA_CANC,           ');
    Query.SQL.Add('     NFE_PROTOCOLO_CANC = :NFE_PROTOCOLO_CANC,           ');
    Query.SQL.Add('     NFE_MOTIVO_CANCELAMENTO = :NFE_MOTIVO_CANCELAMENTO, ');
    Query.SQL.Add('     NFE_USUARIO_CANCEL = :NFE_USUARIO_CANCEL,           ');
    Query.SQL.Add('     NFE_XML = :NFE_XML,                                 ');
    Query.SQL.Add('     NFE_XML_CANC = :NFE_XML_CANC                        ');
    Query.SQL.Add(' where (NFE_EMPRESA = :NFE_EMPRESA) and                  ');
    Query.SQL.Add('       (NFE_NOTAFISCAL = :NFE_NOTAFISCAL)                ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFE_COD_RETORNO').AsInteger         := pCodRetorno;
    Query.ParamByName('NFE_MSG_RETORNO').AsString          := copy(pMsgRetorno, 1, 200);
    Query.ParamByName('NFE_CAMINHO_XML_CANC').AsString     := pCaminhoXML;
    Query.ParamByName('NFE_DATA_HORA_CANC').AsDateTime     := pDataHora;
    Query.ParamByName('NFE_PROTOCOLO_CANC').AsString       := pProtocolo;
    Query.ParamByName('NFE_MOTIVO_CANCELAMENTO').AsString  := pMotivo;
    Query.ParamByName('NFE_USUARIO_CANCEL').AsInteger      := TGlobal.GetInstance.UsuId;
    Query.ParamByName('NFE_XML').AsString := pXML;
    Query.ParamByName('NFE_XML_CANC').AsString := pXMLCanc;


    Query.ParamByName('NFE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFE_NOTAFISCAL').AsInteger := pIdNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarNotaFiscal(pTransacao: TFDTransaction);
var
  i : Integer;
  vIDNota: Integer;
  Query: TFDQuery;
begin
  // Gerar as NFes
  DMNFe.ACBrNFeNota.NotasFiscais.GerarNFe;
  try
    // Salvar o XML no caminho especificado
    for i := 0 to Pred(DMNFe.ACBrNFeNota.NotasFiscais.Count) do
    begin
      DMNFe.ACBrNFeNota.NotasFiscais.Items[i].GravarXML;
      // Atualizar os dados de cada NFe
      vIDNota := UClassNFe.RetornarIDNotaFiscal(IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.modelo),
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.serie,
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF,
                                                StrToIntDef(TpAmbToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.tpAmb), 1));
      UClassNFe.AtualizarDadosNFe(vIDNota,
                                  0,
                                  0,
                                  TGlobal.GetInstance.RemovePalavra(UpperCase(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.infNFe.ID), 'NFE'),
                                  EmptyStr,
                                  EmptyStr,
                                  EmptyStr,
                                  DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NomeArq,
                                  DMNFe.ACBrNFeNota.NotasFiscais.Items[i].XML,
                                  0,
                                  pTransacao);
    end;
  finally
    // Comitar para subir alteração para o bd
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;

end;

procedure ValidarNotaFiscal();
begin
  DMNFe.ACBrNFeNota.NotasFiscais.Validar;
end;

procedure AssinarNotaFiscal();
begin
  DMNFe.ACBrNFeNota.NotasFiscais.Assinar;
  DMNFe.ACBrNFeNota.NotasFiscais.GravarXML();
end;

function TransmitirNotaFiscal(pTransacao: TFDTransaction; pImprimir: Boolean = False; pSincrono: Boolean = False; pIgnorarEmissaoAtrasada: Boolean = False; pRetransmitirSemProt: Boolean = False): String;
var
  i, vIDNota, vCodigoRetorno, vLote: Integer;
  vMsgErro: string;
begin
  vMsgErro := EmptyStr;
  try
    pSincrono := True;
    if (DMNFe.ACBrNFeNota.NotasFiscais.Count = 1) and (DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo = 65) then
      pSincrono := True
    else
    // Configuração que garante que a transmissão será sempre assincrona
    if (TGlobal.GetInstance.EmpnAssincronoSincrono = 'S') then
      pSincrono := False;

    //SIMULAR Não ERRO Transmitiu
//    UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'S', pTransacao);
//    raise Exception.Create('SIMULAR ERRO');
    vLote := ProximoLoteNFe();
    DMNFe.ACBrNFeNota.Enviar(vLote, pImprimir, pSincrono);
  finally
    //SIMULAR ERRO Transmitiu mas não houve retorno
//    UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'S', pTransacao);
//    raise Exception.Create('SIMULAR ERRO');
    try
      if (pSincrono) then
      begin
        // Gravar XML
        vIDNota := UClassNFe.RetornarIDNotaFiscal(IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo),
                                                  DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.serie,
                                                  DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.nNF,
                                                  StrToIntDef(TpAmbToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.tpAmb), 1));

        UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'S', pTransacao);
        DMNFe.ACBrNFeNota.NotasFiscais.Items[0].GravarXML();
        // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
        vCodigoRetorno := iif(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.procNFe.cStat > 0,
                                          DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.procNFe.cStat,
                                          DMNFe.ACBrNFeNota.WebServices.Enviar.cStat);
        if (vCodigoRetorno > 0) then
          UClassNFe.AtualizarDadosNFe(vIDNota,
                                      vCodigoRetorno,  // Diego 04/03/2021 garantir que vai gravar retorno
                                      1,
                                      DMNFe.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.chNFe,
                                      DMNFe.ACBrNFeNota.WebServices.Enviar.xMotivo,
                                      DMNFe.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt,
                                      DMNFe.ACBrNFeNota.WebServices.Enviar.Recibo,
                                      DMNFe.ACBrNFeNota.NotasFiscais[0].NomeArq,
                                      DMNFe.ACBrNFeNota.NotasFiscais[0].XML,
                                      DMNFe.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.dhRecbto,
                                      pTransacao);

        // Atualizar Status NF
        if (not(pRetransmitirSemProt)) and
          ((vCodigoRetorno = 100) or (vCodigoRetorno = 150)) and
          (Trim(DMNFe.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt) = EmptyStr)
        then
        begin
          UClassNFe.TransmitirNotaFiscal(pTransacao,
                                          pImprimir,
                                          pSincrono,
                                          pIgnorarEmissaoAtrasada,
                                          true);
        end
        else if ((vCodigoRetorno = 100) or (vCodigoRetorno = 150)) and
                (Trim(DMNFe.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt) <> EmptyStr) then
        begin
          UClassNFe.AtualizarStatusNotaFiscal(vIDNota, 'T', pTransacao);
          try
            DMNFe.ACBrNFeNota.NotasFiscais.ImprimirPDF;
          except
          end;
        end
        else
          // Atualizar Status NF
        if (vCodigoRetorno = 110) or
           (vCodigoRetorno = 205) or
           (vCodigoRetorno = 301) or
           (vCodigoRetorno = 303) then
        begin
          UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'D', pTransacao);
          try
            DMNFe.ACBrNFeNota.NotasFiscais.ImprimirPDF;
          except
          end;
        end
        else
        if (vCodigoRetorno > 0) then
            UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'E', pTransacao);
      end
      else
      begin
        for i := 0 to Pred(DMNFe.ACBrNFeNota.NotasFiscais.Count) do
        begin
          // Gravar XML
          vIDNota := UClassNFe.RetornarIDNotaFiscal(IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.modelo),
                                                  DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.serie,
                                                  DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF,
                                                  StrToIntDef(TpAmbToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.tpAmb), 1));
          UclassNFe.AtualizarStatusNotaFiscal(vIdNota, 'S', pTransacao);
          DMNFe.ACBrNFeNota.NotasFiscais.Items[i].GravarXML();

          // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
          if (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat > 0) then
            UClassNFe.AtualizarDadosNFe(vIdNota,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat,
                                        1,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.chNFe,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.xMotivo,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.nProt,
                                        DMNFe.ACBrNFeNota.WebServices.Retorno.Recibo,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NomeArq,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].XML,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.dhRecbto,
                                        pTransacao);

          // Atualizar Status NF
          if (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 100) or (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 150) then
          begin
            UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'T', pTransacao);
            DMNFe.ACBrNFeNota.NotasFiscais.Items[i].ImprimirPDF;
            try
              DMNFe.ACBrNFeNota.NotasFiscais.Items[i].ImprimirPDF;
            except
            end;
          end
          else
          // Atualizar Status NF
          if (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 110) or
             (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 205) or
             (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 301) or
             (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 302) or
             (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 303) then
          begin
            UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'D', pTransacao);
            try
              DMNFe.ACBrNFeNota.NotasFiscais.Items[i].ImprimirPDF;
            except
            end;
          end
          else
          begin
            if (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat > 0) then
              UclassNFe.AtualizarStatusNotaFiscal(vIDNota, 'E', pTransacao);
            if (pIgnorarEmissaoAtrasada) and (DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 704) then
              continue
            else
            begin
              if (vMsgErro = EmptyStr) then
                vMsgErro := 'Notas fiscais com erro: ';
              vMsgErro := vMsgErro  + sLineBreak + 'Nr: '+  IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF) + ' Valor: ' + CurrToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Total.ICMSTot.vNF);
            end;
          end;
        end;
      end;
      // em caso de erro garante que grave no banco os dados que já foram obtidos
      if (pTransacao.Active) then
        pTransacao.CommitRetaining;
      // Comentado Diego 28/08/2020 pq no emitir pedido faturado preciso imptrimir depois de transmitir
  //    DMNFe.ACBrNFeNota.NotasFiscais.Clear;

      Result := vMsgErro;
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao tratar retorno transmissão: ' + E.Message);
      end;
    end;
  end;
end;

procedure ConfigurarEnvioEmail();
begin
  DMNFe.ACBrMail.BCC.clear;
  DMNFe.ACBrMail.ReplyTo.clear;
  DMNFe.ACBrMail.Clear;

  if (Trim(TGlobal.GetInstance.UsuEmailHost) <> EmptyStr) then
  begin
    DMNFe.ACBrMail.Host     := TGlobal.GetInstance.UsuEmailHost;                         //'smtp.gmail.com';
    DMNFe.ACBrMail.Port     := TGlobal.GetInstance.UsuEmailPorta;                        //'465';
    DMNFe.ACBrMail.Username := TGlobal.GetInstance.UsuEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNFe.ACBrMail.Password := TGlobal.GetInstance.UsuEmailSenha;                        //'PARMA123';
    DMNFe.ACBrMail.From     := TGlobal.GetInstance.UsuEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNFe.ACBrMail.SetSSL   := (TGlobal.GetInstance.UsuEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMNFe.ACBrMail.SetTLS   := (TGlobal.GetInstance.UsuEmailTSL = 'S');                  //True; // Auto TLS
    DMNFe.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.UsuEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNFe.ACBrMail.UseThread := (TGlobal.GetInstance.UsuEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNFe.ACBrMail.FromName := TGlobal.GetInstance.UsuEmailNome;
    DMNFe.ACBrMail.Subject := 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end
  else
  begin
    DMNFe.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
    DMNFe.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
    DMNFe.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNFe.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
    DMNFe.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNFe.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMNFe.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
    DMNFe.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNFe.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNFe.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;                           //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
    DMNFe.ACBrMail.Subject := TGlobal.GetInstance.EmpnEmailAssunto;
  end;

  if (TGlobal.GetInstance.UsuEmailReplay <> EmptyStr) then
    DMNFe.ACBrMail.AddReplyTo(TGlobal.GetInstance.UsuEmailReplay, TGlobal.GetInstance.UsuEmailReplayNome)
  else
  if (TGlobal.GetInstance.EmpnEmailReplay <> EmptyStr) then
    DMNFe.ACBrMail.AddReplyTo(TGlobal.GetInstance.EmpnEmailReplay, TGlobal.GetInstance.EmpnEmailReplayNome);

  DMNFe.ACBrMail.ClearAttachments;
end;

procedure EnviarEmailNFe(pTransacao: TFDTransaction; pDestinatario: String; pAssunto: String = ''; pMsg: String = ''; pCancelamento:Boolean = False); // Se não informar o Destinatário mando pro que estiver no cadastro do cliente
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vReplayTo: TStringList;
 vAssunto: string;
 vBuscarDestinatarios: Boolean;
 i, vIDNota: Integer;
begin
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vReplayTo := TstringList.Create;
  vMensagem := TstringList.Create;
  vBuscarDestinatarios := (pDestinatario = EmptyStr);
  UClassNFe.ConfigurarEnvioEmail;
  try
    try
      for i := 0 to Pred(DMNFe.ACBrNFeNota.NotasFiscais.Count) do
      begin
        vIDNota := UClassNFe.RetornarIDNotaFiscal(IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.modelo),
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.serie,
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF,
                                                StrToIntDef(TpAmbToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.tpAmb), 1));
        if (vBuscarDestinatarios) then
        begin
          pDestinatario := UClassNFe.RetornarEmailDestinatario(vIDNota);
//          if (pDestinatario = EmptyStr) then
//            if (TGlobal.GetInstance.EconEnviarCCEmailNF = 'S') and  (trim(TGlobal.GetInstance.EconEmail) <> '') then
//              pDestinatario := trim(TGlobal.GetInstance.EconEmail) ;

          if (pDestinatario = EmptyStr) then
            continue;
        end;

//        if (TGlobal.GetInstance.EconEnviarCCEmailNF = 'S') and  (trim(TGlobal.GetInstance.EconEmail) <> '') then
//           CC.Add(trim(TGlobal.GetInstance.EconEmail));

        if (pAssunto <> EmptyStr) then
          vAssunto := pAssunto
        else
          vAssunto := DMNFe.ACBrMail.Subject;

        if pCancelamento then
        vAssunto := 'CANCELAMENTO NFE - ' + vAssunto;

        if (pMsg <> EmptyStr) then
          vMensagem.Text := pMsg
        else
        begin
          if pCancelamento then
          vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica CANCELADA pela empresa: ' + TGlobal.GetInstance.EmpRazao_social)
          else
          vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);

          vMensagem.Add('Série: ' + IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.serie));
          vMensagem.Add('Número: ' + IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF));
        end;

        if (Trim(TGlobal.GetInstance.UsuEmailReplay) <> EmptyStr) then
        begin
          if Trim(TGlobal.GetInstance.UsuEmailReplayNome) <> '' then
            vReplayTo.Add('"' + TGlobal.GetInstance.UsuEmailReplayNome + '" <' + TGlobal.GetInstance.UsuEmailReplay + '>')
          else
            vReplayTo.Add(TGlobal.GetInstance.UsuEmailReplay);
        end
        else
        if (Trim(TGlobal.GetInstance.EmpnEmailReplay) <> EmptyStr) then
        begin
          if Trim(TGlobal.GetInstance.EmpnEmailReplayNome) <> '' then
            vReplayTo.Add('"' + TGlobal.GetInstance.EmpnEmailReplayNome + '" <' + TGlobal.GetInstance.EmpnEmailReplay + '>')
          else
            vReplayTo.Add(TGlobal.GetInstance.EmpnEmailReplay);
        end;

        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].EnviarEmail(pDestinatario
                                               , vAssunto //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil
                                               , vReplayTo); // Anexos

         // Atualizar Envio email
         UClassNFe.AtualizarEnvioEmailNotaFiscal(vIDNota, pDestinatario, pTransacao);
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
    vReplayTo.Free;
  end;
end;

procedure EnviarWhatsAppNFe(pTransacao: TFDTransaction; pDestinatario: String; pAssunto: String = ''; pMsg: String = ''); // Se não informar o Destinatário mando pro que estiver no cadastro do cliente
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vReplayTo: TStringList;
 vAssunto: string;
 vBuscarDestinatarios: Boolean;
 i, vIDNota: Integer;
 Funcoes: TFuncoesClient;
 vRetorno, Arquivo, ArquivoXML: String;
 vHint: THintWindow;
begin
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vReplayTo := TstringList.Create;
  vMensagem := TstringList.Create;
  vBuscarDestinatarios := (pDestinatario = EmptyStr);

  try
  if TGlobal.GetInstance.EmpcWhatsUPTipo = 'A' then
  begin
    DMBase.conWhatsUp.Host := TGlobal.GetInstance.EmpcWhatsUpIp;
    DMBase.conWhatsUp.Port := StrToIntDef(TGlobal.GetInstance.EmpcWhatsUpPorta, 0);
    Funcoes := TFuncoesClient.Create(DMBase.conWhatsUp, false);
  end;
  // configurar componente para salvar na pasta configurada na config do whatsapp para dar certo
  // quando envia de outras maquinas - 12/09/23
  with DMNFe.ACBrNFeNota.Configuracoes.Arquivos do
    begin
      SalvarApenasNFeProcessadas := True;
      Salvar             := True;
      SepararPorMes      := False;
      AdicionarLiteral   := False;
      EmissaoPathNFe     := True;
      SalvarEvento       := True;
      SepararPorCNPJ     := False;
      SepararPorModelo   := False;
      PathSalvar         := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta);
      PathSchemas        := Trim(TGlobal.GetInstance.EmpnGeralArquivosSchema);
      PathNFe            := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta);
      PathInu            := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta);
      PathEvento         := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta);
    end;

      DMNFe.ACBrNFeDANFEFast.PathPDF := TGlobal.GetInstance.EmpcWhatsUpPasta;

    try
      for i := 0 to Pred(DMNFe.ACBrNFeNota.NotasFiscais.Count) do
      begin
        vIDNota := UClassNFe.RetornarIDNotaFiscal(IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.modelo),
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.serie,
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF,
                                                StrToIntDef(TpAmbToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.tpAmb), 1));
        if (vBuscarDestinatarios) then
        begin
          pDestinatario := UClassNFe.RetornarCelularDestinatario(vIDNota);
//          if (pDestinatario = EmptyStr) then
//            begin
//            pDestinatario := UClassMapaMesa.RetornarValorTecladoTouch('Whatsapp para NFE ' + IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF), false);
//            if (pDestinatario = EmptyStr) then
//               continue;
//            end;
        end;

        if (pAssunto <> EmptyStr) then
          vAssunto := pAssunto
        else
          vAssunto := DMNFe.ACBrMail.Subject;

        if (pMsg <> EmptyStr) then
          vMensagem.Text := pMsg
        else
        begin
          vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
          vMensagem.Add('Série: ' + IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.serie));
          vMensagem.Add('Número: ' + IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF));
        end;


        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].ImprimirPDF;
        DMNFe.ACBrNFeNota.NotasFiscais.Items[i].GravarXML;
        Arquivo := DMNFe.ACBrNFeNota.DANFE.ArquivoPDF;
        ArquivoXml := DMNFe.ACBrNFeNota.NotasFiscais.Items[i].NomeArq;
        try
            try
              if TGlobal.GetInstance.EmpcWhatsUPTipo = 'N' then
                 begin
                  TWppManager.Request(hmPost, wrPDF, wpAceito, pDestinatario, ' ', Arquivo);
                  TWppManager.Request(hmPost, wrImagem, wpAceito, pDestinatario, ' ', ArquivoXml);
                  vRetorno := '0';
                 end
              else
                begin
                  vRetorno := Funcoes.waArquivo('', pDestinatario, TGlobal.GetInstance.EmpId, Arquivo, '');
                  vRetorno := Funcoes.waArquivo('', pDestinatario, TGlobal.GetInstance.EmpId, ArquivoXml, '');
                end;
              if (vRetorno <> '0') then
              begin
                MessageDlg(vRetorno , mtWarning, [mbOK], 0);
              end
              else
              begin
                if TGlobal.GetInstance.EmpcWhatsUPTipo = 'N' then
                  TWppManager.Request(hmPost, wrMensagem, wpEnviando, pDestinatario, vMensagem.Text, '')
                else
                  Funcoes.waMensagem(vMensagem.Text, pDestinatario, TGlobal.GetInstance.EmpId);

                vHint := TGlobal.GetInstance.MensagemAviso('WhatsApp com Boleto enviado com sucesso!', 1000);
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
                           'Verifique se o celular ' + Tglobal.GetInstance.FormataTelefone(pDestinatario) + ' está correto,' , mtWarning, [mbOK], 0);
              end;
        end
        finally
          if TGlobal.GetInstance.EmpcWhatsUPTipo = 'A' then
          FreeAndNil(Funcoes);
        end;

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
    vReplayTo.Free;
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
//      for i := 0 to Pred(DMNFe.ACBrNFeNota.NotasFiscais.Count) do
//      begin
//        try
//          DMNFe.ACBrNFeNota.NotasFiscais.Items[i].EnviarEmail(pDestinatario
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

procedure AtualizarDadosCartaCorrecao(pIdNotaFiscal, pSeq: Integer; pProtocolo, pCaminhoXML, pXML, pCorrecao: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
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
    Query.SQL.Add('     NFE_CORRECAO_CCE  = :NFE_CORRECAO_CCE,                 ');
    Query.SQL.Add('     NFE_SEQUENCIA_CCE = :NFE_SEQUENCIA_CCE,                 ');
    Query.SQL.Add('     NFE_XML_CCE = :NFE_XML_CCE                              ');
    Query.SQL.Add(' where (NFE_EMPRESA = :NFE_EMPRESA) and                      ');
    Query.SQL.Add('       (NFE_NOTAFISCAL = :NFE_NOTAFISCAL)                    ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFE_CAMINHO_XML_CCE').AsString     := pCaminhoXML;
    Query.ParamByName('NFE_DATA_HORA_CCE').AsDateTime     := pDataHora;
    Query.ParamByName('NFE_PROTOCOLO_CCE').AsString       := pProtocolo;
    Query.ParamByName('NFE_CORRECAO_CCE').AsString        := pCorrecao;
    Query.ParamByName('NFE_SEQUENCIA_CCE').AsInteger      := pSeq;
    Query.ParamByName('NFE_XML_CCE').AsString := pXML;


    Query.ParamByName('NFE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFE_NOTAFISCAL').AsInteger := pIdNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TransmitirCartaCorrecao(pXML, pCorrecao: String; pSeq: Integer; pTransacao: TFDTransaction);
var
  vIDNota: Integer;
begin
  if (pXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');
//  if (TGlobal.GetInstance.EmpnWsAguardarCons < 20000) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 20000;

//    if (TGlobal.GetInstance.EmpnWsTimeOut < 20000) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := 20000;

  DMNFe.ACBrNFeNota.NotasFiscais.Clear;
  DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
  UClassNFe.CarregarComponenteNFeComXML(pXML);

  DMNFe.ACBrNFeNota.EventoNFe.idLote := 1;
  with DMNFe.ACBrNFeNota.EventoNFe.Evento.Add do
  begin
     infEvento.CNPJ   := TGlobal.GetInstance.EmpCnpj;
     infEvento.dhEvento := getNow;
     infEvento.tpEvento := teCCe;
     infEvento.nSeqEvento := pSeq;
     infEvento.detEvento.xCorrecao := pCorrecao;
  end;
  try
    if (DMNFe.ACBrNFeNota.EnviarEvento(1)) then
    begin

        if not(DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat in [135, 136]) then
        begin
          raise Exception.Create('Ocorreu o seguinte erro ao enviar a carta de correção:'  + sLineBreak +
            'Código: ' + IntToStr(DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat) + sLineBreak +
            'Descrição: ' + DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.xMotivo);
        end;
        // Salvar Retornos
        vIDNota := UClassNFe.RetornarIDNotaFiscal(IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo),
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.serie,
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.nNF,
                                                StrToIntDef(TpAmbToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.tpAmb), 1));
        UClassNFe.AtualizarDadosCartaCorrecao(vIDNota,
                                              pSeq,
                                              DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt,
                                              DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.NomeArquivo,
                                              DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML,
                                              pCorrecao,
                                              DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento,
                                              pTransacao);
      // Salvar PDF
      DMNFe.ACBrNFeNota.ImprimirEventoPDF;
    end;
  finally
//    DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := TGlobal.GetInstance.EmpnWsAguardarCons;
//    DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnWsTimeOut;
    // Comitar para subir alteração para o bd
    DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
    DMNFe.ACBrNFeNota.NotasFiscais.Clear;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;
end;

procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
begin
  // inutiliza na Sefaz
  try
//    if (TGlobal.GetInstance.EmpnWsAguardarCons < 20000) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 20000;

//    if (TGlobal.GetInstance.EmpnWsTimeOut < 20000) then
      DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := 20000;

    DMNFe.ACBrNFeNota.WebServices.Inutiliza(TGlobal.GetInstance.EmpCnpj,
                                                         pJustificativa,
                                                        pAno,
                                                        StrToInt(pModelo),
                                                        pSerie,
                                                        pNrInicial,
                                                        pNrFinal);
  finally
//    DMNFe.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := TGlobal.GetInstance.EmpnWsAguardarCons;
//    DMNFe.ACBrNFeNota.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnWsTimeOut;
  end;
end;

procedure ImprimirInutilizacao(pXML: String);
begin
  if not(DMNFe.ACBrNFeNota.InutNFe.LerXMLFromString(pXML)) then
    raise Exception.Create('Não foi possível carregar XML de inutilização - VERIFIQUE');
  DMNFe.ACBrNFeNota.ImprimirInutilizacao;
end;

procedure CarregarComponenteNFeComXML(pXML: string);
begin
  if not(DMNFe.ACBrNFeNota.NotasFiscais.LoadFromString(pXML)) then
    raise Exception.Create('Não foi possível Carregar XML. ' + sLineBreak);
end;

procedure ConfigurarEnvioEmailRelatorios(pCliente: integer = 0);
var
  vPessoa: TCliente;
begin
//  TGlobal.GetInstance.ConfigurarEnvioEmailRelatorios;
//  DMBase.frxMailExport.Address := '';
//  if (pCliente > 0) then
//  begin
//    vPessoa := UClassPessoa.RetornarDadosPessoa(pCliente);
//    try
//      DMBase.frxMailExport.Address := vPessoa.PesEmail;
//    finally
//      FreeAndNil(vPessoa);
//    end;
//  end;
end;

procedure ImprimeDanfeNotaFiscal();
var
  vArquivoXml: string;
  I: Integer;
begin
  try
    if not(DMNFe.ACBrNFeNota.NotasFiscais.Count > 0) then
    begin
      raise Exception.Create('Não existe NFe à ser impressa - VERIFIQUE');
    end;

//     if (TGlobal.GetInstance.EmpnPerguntaImpNFCE = 'S') and (DMNFe.ACBrNFeNota.NotasFiscais[0].nfe.ide.modelo = 65) then
//     begin
//       if (MsgBoxUp('Deseja imprimir a NFCE?', 'Sim', 'Não') <> mrYes) then
//       begin
//         Exit;
//       end;
//     end;
//
//     if (TGlobal.GetInstance.EmpnPerguntaImpNFE = 'S') and (DMNFe.ACBrNFeNota.NotasFiscais[0].nfe.ide.modelo = 55) then
//     begin
//       if (MsgBoxUp('Deseja imprimir a NFE?', 'Sim', 'Não') <> mrYes) then
//       begin
//         Exit;
//       end;
//     end;

     if (DMNFe.ACBrNFeNota.NotasFiscais[0].nfe.ide.modelo = 65) then
     begin
       for i := 0 to Pred(DMNFe.ACBrNFeNota.NotasFiscais.Count) do
        begin
          if not(((DMNFe.ACBrNFeNota.NotasFiscais[I].NFe.procNFe.cStat = 100)
              or (DMNFe.ACBrNFeNota.NotasFiscais[I].NFe.procNFe.cStat = 150))
             and
             (Trim(DMNFe.ACBrNFeNota.NotasFiscais[I].NFe.procNFe.nProt) <> EmptyStr))
             and
             (DMNFe.ACBrNFeNota.NotasFiscais[I].NFe.Ide.tpEmis = teNormal) then
          begin
             DMNFe.ACBrNFeNota.NotasFiscais.Items[I].NFe.InfAdic.infAdFisco := '***DOCUMENTO SEM VALOR FISCAL***' + SlineBreak +
                                                                        '***DOCUMENTO SEM VALOR FISCAL***' + SlineBreak +
                                                                        '***DOCUMENTO SEM VALOR FISCAL***';
          end;
        end;
     end;

    DMNFe.ACBrNFeNota.NotasFiscais.Imprimir;
  except
    on E: Exception do
    begin
      UClassNFe.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
    end;
  end;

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

procedure PreVisualizarDANFE(pIdNota: Integer; pTransacao: TFDTransaction; pPDF: Boolean = True);
var
  vCaminhoPDF: string;
begin
  try
    DMNFe.ACBrNFeNota.NotasFiscais.Clear;
    UClassNFe.PreencherDadosNFe(pIdNota, pTransacao);
    DMNFe.ACBrNFeNota.NotasFiscais.GerarNFe;

    if (pPDF) then
    begin
      DMNFe.ACBrNFeNota.NotasFiscais.Items[0].ImprimirPDF;
      if (DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo = 65) then
        vCaminhoPDF := TGlobal.GetInstance.EmpnCaminhoPDFNFCe + '\' + TGlobal.GetInstance.RemovePalavra(UpperCase(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE') + '-nfe.PDF'
      else
        vCaminhoPDF := TGlobal.GetInstance.EmpnCaminhoPDF + '\' + TGlobal.GetInstance.RemovePalavra(UpperCase(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE') + '-nfe.PDF';

      UClassNFe.AbrirDanfePDF(vCaminhoPDF);
    end
    else
      DMNFe.ACBrNFeNota.NotasFiscais.Items[0].Imprimir;
  except
    on E: Exception do
    begin
      UClassNFe.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
    end;
  end;
end;

procedure ConsultarSituacaoXMLSefaz(pXML: String);
begin
  if (pXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');
  DMNFe.ACBrNFeNota.NotasFiscais.Clear;
  UClassNFe.CarregarComponenteNFeComXML(pXML);
  DMNFe.ACBrNFeNota.Consultar;
end;

procedure ConsultarSituacaoChaveNFefaz(pChave: String);
begin
  DMNFe.ACBrNFeNota.NotasFiscais.Clear;
  DMNFe.ACBrNFeNota.Consultar(pChave);
end;

procedure CancelarNFe(pXML, pMotivo, pTipo: String; pTransacao: TFDTransaction; pChaveSubstituta: String = ''; pProtocolo: String = '');
var
  vIDNota: Integer;
begin
  if (pXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');
  DMNFe.ACBrNFeNota.NotasFiscais.Clear;
  DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
  UClassNFe.CarregarComponenteNFeComXML(pXML);

  DMNFe.ACBrNFeNota.EventoNFe.idLote := 1;
  with DMNFe.ACBrNFeNota.EventoNFe.Evento.Add do
  begin
    if (pTipo = 'S') then
    begin
      infEvento.tpEvento              := teCancSubst;
      infEvento.detEvento.chNFeRef    := pChaveSubstituta;
      infEvento.detEvento.nProt       := pProtocolo;
      infEvento.detEvento.cOrgaoAutor := UFparaCodigo(TGlobal.GetInstance.EmpnWsUf);
      infEvento.detEvento.verAplic    := '1.0'; //DMBase.Versao;
    end
    else
      infEvento.tpEvento := teCancelamento;

    infEvento.dhEvento := getNow;
    infEvento.detEvento.xJust := pMotivo;
  end;
  try
    if (DMNFe.ACBrNFeNota.EnviarEvento(1)) then
    begin
      DMNFe.ACBrNFeNota.Consultar;

      if (DMNFe.ACBrNFeNota.WebServices.Consulta.cStat = 101) then
      begin
        vIDNota := UClassNFe.RetornarIDNotaFiscal(IntToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo),
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.serie,
                                                DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.nNF,
                                                StrToIntDef(TpAmbToStr(DMNFe.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.tpAmb), 1));
        UClassNFe.AtualizarDadosCancNFe(vIDNota,
                                        DMNFe.ACBrNFeNota.WebServices.Consulta.cStat,
                                        pMotivo,
                                        DMNFe.ACBrNFeNota.WebServices.Consulta.xMotivo,
                                        DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt,
                                        DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.NomeArquivo,
                                        DMNFe.ACBrNFeNota.NotasFiscais.Items[0].XML,
                                        DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML,
                                        DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento,
                                        pTransacao);

        // Atualiza Status
        UClassNFe.AtualizarStatusNotaFiscal(vIDNota, 'C', pTransacao);

        // Salvar PDF
        try
          DMNFe.ACBrNFeNota.ImprimirEventoPDF;
        except
        end;
      end
      else
        raise Exception.Create('Nota Fiscal não foi Cancelada: ' + LineBreak + IntToStr(DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat) + '-' + DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XMotivo);
    end
    else
      raise Exception.Create('Nota Fiscal não foi Cancelada: ' + LineBreak + IntToStr(DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat) + '-' + DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XMotivo);

  finally
    // Comitar para subir alteração para o bd
    DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
    DMNFe.ACBrNFeNota.NotasFiscais.Clear;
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
  DMNFe.ACBrNFeNota.NotasFiscais.Clear;
  UClassNFe.CarregarComponenteNFeComXML(pXMLNF);
  DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
  DMNFe.ACBrNFeNota.EventoNFe.LerXMLFromString(pXMLEvento);

  DMNFe.ACBrNFeNota.ImprimirEvento;
end;

procedure EnviarEmailEvento(pXMLNF, pXMLEvento, pEmail, pAssunto, pMensagem: String);
var Assunto, Mensagem: TStringList;
begin
  try
    Assunto := TStringList.Create;
    Assunto.Text := pAssunto;

    Mensagem := TStringList.Create;
    Mensagem.Text := pMensagem;

    DMNFe.ACBrNFeNota.NotasFiscais.Clear;
    UClassNFe.CarregarComponenteNFeComXML(pXMLNF);

    DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
    DMNFe.ACBrNFeNota.EventoNFe.LerXMLFromString(pXMLEvento);

    DMNFe.ACBrNFeNota.EnviarEmailEvento(pEmail, Assunto.Text, Mensagem);
  finally
    FreeAndNil(Assunto);
    FreeAndNil(Mensagem);
  end;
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

end.
