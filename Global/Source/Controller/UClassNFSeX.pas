unit UClassNFSeX;

interface

uses StrUtils, UDMNFSe, UClassGlobal, System.SysUtils, ACBrNFSeX, ACBrNFSeXConversao, ACBrNFSeXWebserviceBase, FireDAC.Comp.Client, pcnConversao,
  pcnAuxiliar, ACBrValidador, ACBrUtil, SHDocVw, Winapi.msxml, System.Variants, System.Classes, Forms,
  UClassCliente, ACBrDFeSSL, ACBrDFeConfiguracoes, blcksock, Vcl.Dialogs, Winapi.ShellAPI, Winapi.Windows, iniFiles, XMLDoc, XMLIntf,
  ACBrNFSeXWebservicesResponse, ACBrNFSeXProviderBase,
  ACBrDFe.Conversao;

type
  TValorTributos = record
    vTribNacionais: Currency;
    vTribEstaduais: Currency;
    vTribMunicipal: Currency;
  end;

procedure AbrirQuery(pNotaFiscal: Integer; pTransacao: TFDTransaction);
procedure FecharQuery();
procedure AtualizarStatusNotaFiscal(pNotaFiscal: Integer; pNumeroNFSe, pStatus: String; pTransacao: TFDTransaction);
procedure AtualizarEnvioEmailNotaFiscal(pNotaFiscal: Integer; pEmail: String; pTransacao: TFDTransaction);
function RetornarEmailDestinatario(pNota: Integer): string;
function RetornarXMLNFe(pIdNota: Integer): string;
procedure AbrirQueryListaRecebimentos(pNotaFiscal: Integer);
function ConfigurarComponenteNFSE(pTipoImpressao: string = 'NORMAL'): Boolean;
function ConfigurarComponente(pTipoImpressao: string = 'NORMAL'): Boolean;
function VerificarStatus(): Boolean;
function CalcularTributosAprox(pNotaId: Integer; pTransacao: TFDTransaction): TValorTributos;
function MontarDadosAdicionaisObrigatoriosNFCe(pNotaFiscal: Integer; pValorTotal: Currency; pTransacao: TFDTransaction): string;
function StrToExigibilidadeISS(out ok: Boolean; const s: string): TnfseExigibilidadeISS;
function PreencherDadosNFSe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction): Boolean;
procedure AtualizarDadosNFe(pIdNotaFiscal, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pCodVerificacao, pID, pCaminhoXML,
  pXMLRPS, pXML, pLink: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
procedure AtualizarDadosCancNFe(pIdNotaFiscal, pCodRetorno, pCodCancelamento: Integer; pMotivo, pMsgRetorno, pXML: string; pDataHora: TDateTime;
  pTransacao: TFDTransaction);
procedure GerarNotaFiscal(pTransacao: TFDTransaction);
procedure ValidarNotaFiscal();
procedure AssinarNotaFiscal();
function GerarLink(pNumero, pCodVerificacao: string): String;
function TransmitirNotaFiscal(pLote: Integer; pTransacao: TFDTransaction; pImprimir: Boolean = False): String;
procedure ConfigurarEnvioEmail();
procedure EnviarEmailNFe(pTransacao: TFDTransaction; pDestinatario: String = '');
// Se não informar o Destinatário mando pro que estiver no cadastro do cliente
procedure AtualizarDadosCartaCorrecao(pIdNotaFiscal, pSeq: Integer; pProtocolo, pCaminhoXML, pXML: string; pDataHora: TDateTime;
  pTransacao: TFDTransaction);
procedure TransmitirCartaCorrecao(pXML, pCorrecao: String; pSeq: Integer; pTransacao: TFDTransaction);
procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
procedure ImprimirInutilizacao(pXML: String);
procedure ConfigurarEnvioEmailRelatorios(pCliente: Integer = 0);
procedure ImprimeDanfeNotaFiscal();
procedure PreVisualizarDANFE(pIdNota: Integer; pTransacao: TFDTransaction; pPDF: Boolean = True; pTipoImpressao: string = 'NORMAL');
function TipoRPSToStr(const t: TTipoRPS): string;
function ConsultarNFSePornumero(pNumero, pSerie, pLote: String): string;
function ConsultarNFSePorRPS(pXML, pCodVerificacao: String): string;
function ConsultarNFSePorLote(pProtocolo, pLote: String): string;
procedure CancelarNFSe(pIdNota: Integer; pXML, pCodCancelamento, pMotivo: String; pTransacao: TFDTransaction; pNrNota: String = '';
  pSerie: String = '');
procedure CarregarComponenteNFeComXML(pXML: string; pTipoImpressao: string = 'NORMAL');
procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
procedure ImprimiEvento(pXMLNF, pXMLEvento: string);
function ProximoLoteNFe(): Integer;
function VerificarNotasNaoInutilizadas(): String;
function RetornaProvedor: String;

function RetornarIDXML(pXML: String): String;
function RetornarDescricaoVariosItens: string;
function AtualizarDadosNFSe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction): Boolean;

var
  VisualizarXML: String;

implementation

uses UDMBase, UClassProduto, UDMNotaFiscalServico, UClassCidade, UClassNaturezaOperacao, UClassNotaFiscalServico;

procedure AbrirQuery(pNotaFiscal: Integer; pTransacao: TFDTransaction);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Transaction := pTransacao;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Close;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.ParamByName('ns_id').AsInteger := pNotaFiscal;
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Open;

  DMNFSe.fdqryTB_NOTA_SERVICO_TRIB.Transaction := pTransacao;
  DMNFSe.fdqryTB_NOTA_SERVICO_TRIB.Close;
  DMNFSe.fdqryTB_NOTA_SERVICO_TRIB.ParamByName('nst_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFSe.fdqryTB_NOTA_SERVICO_TRIB.ParamByName('nst_nota_servico').AsInteger := pNotaFiscal;
  DMNFSe.fdqryTB_NOTA_SERVICO_TRIB.Open;

end;

procedure FecharQuery();
begin
  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICO.Close;
  DMNFSe.fdqryTB_NOTA_SERVICO_TRIB.Close;
end;

procedure AtualizarStatusNotaFiscal(pNotaFiscal: Integer; pNumeroNFSe, pStatus: String; pTransacao: TFDTransaction);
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
    if (pNumeroNFSe <> '0') and (pNumeroNFSe <> EmptyStr) then
      Query.SQL.Add(' tb_nota_servico.ns_numero = :ns_numero,   ');

    Query.SQL.Add(' tb_nota_servico.ns_status_nfse = :ns_status   ');
    Query.SQL.Add(' where (ns_empresa = :ns_empresa) and          ');
    Query.SQL.Add('       (ns_id = :ns_id)                        ');
    Query.ParamByName('ns_status').AsString := pStatus;
    Query.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ns_id').AsInteger := pNotaFiscal;
    if (pNumeroNFSe <> '0') and (pNumeroNFSe <> EmptyStr) then
      Query.ParamByName('ns_numero').AsString := pNumeroNFSe;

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
    Query.ParamByName('ns_email_dest').AsString := pEmail;
    Query.ParamByName('ns_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ns_id').AsInteger := pNotaFiscal;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarEmailDestinatario(pNota: Integer): string;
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

function RetornarXMLNFe(pIdNota: Integer): string;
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
  // DMNFe.fdqryLISTA_RECEBIMENTO.Transaction := DMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  // DMNFe.fdqryLISTA_RECEBIMENTO.Close();
  // DMNFe.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  // DMNFe.fdqryLISTA_RECEBIMENTO.ParamByName('rec_nota_fiscal').AsInteger   := pNotaFiscal;
  // DMNFe.fdqryLISTA_RECEBIMENTO.Open();
end;

function ConfigurarComponenteNFSE(pTipoImpressao: string = 'NORMAL'): Boolean;
var
  ok: Boolean;
  PathMensal: string;
  vCodMun: Integer;
begin
  Result := False;
  try
    DMNFSe.ACBrNFSeX.LerCidades;

    if not(DirectoryExists(TGlobal.GetInstance.EmpnArquivoRespostaNfse)) then
      begin
         ForceDirectories(TGlobal.GetInstance.EmpnArquivoRespostaNfse);
         if not(DirectoryExists(TGlobal.GetInstance.EmpnArquivoRespostaNfse)) then
             raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');
      end;

    with DMNFSe.ACBrNFSeX.Configuracoes do
    begin
      with Certificados do
      begin
        // Repassa Dados para componente AcBrNFe
        ArquivoPFX := TGlobal.GetInstance.EmpnCertificadoCaminho;
        NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
        Senha := TGlobal.GetInstance.EmpnCertificadoSenha;
        VerificarValidade := True;
      end;

      DMNFSe.ACBrNFSeX.SSL.DescarregarCertificado;

      with Geral do
      begin
        // Versão Nota Fiscal
        if (TGlobal.GetInstance.EmpnCertificadoSSLLib > -1) then
          SSLLib := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib)
        else
          SSLLib := libCustom;

        if (TGlobal.GetInstance.EmpnCertificadoSSLCryptLib > -1) then
          SSLCryptLib := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib)
        else
          SSLCryptLib := cryWinCrypt;

        if (TGlobal.GetInstance.EmpnCertificadoSSLHttpLib > -1) then
          SSLHttpLib := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib)
        else
          SSLHttpLib := httpWinHttp;

        if (TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib > -1) then
          SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib)
        else
          SSLXmlSignLib := xsMsXml;

        Salvar := (TGlobal.GetInstance.EmpnSalvarRespostaNfse = 'S');
        ValidarDigest := False;
        ExibirErroSchema := True;
        // UP
        ConsultaAposCancelar := True;
        ConsultaLoteAposEnvio := True;
        RetirarEspacos := False;

        // PathIniCidades := TGlobal.GetInstance.EmpnArqIniNfse;
        // PathIniProvedor := TGlobal.GetInstance.EmpnArqIniNfse;
        with Emitente do
        begin
          CNPJ := TGlobal.GetInstance.EmpCnpj;
          InscMun := TGlobal.GetInstance.EmpInscMunicipal;
          RazSocial := TGlobal.GetInstance.EmpRazao_social;
          WSUser := TGlobal.GetInstance.EmpnWsUsuarioNfse;
          WSSenha := TGlobal.GetInstance.EmpnWsSenhaNfse;
          WSFraseSecr := TGlobal.GetInstance.EmpnWsFraseNfse;
          WSChaveAcesso := TGlobal.GetInstance.EmpnWSChaveAcessoNFSe;
          WSChaveAutoriz := TGlobal.GetInstance.EmpnWSChaveAutNFSe;
        end;
      end;

      with Arquivos do
      begin
        Salvar := True;
        SepararPorMes := True;
        AdicionarLiteral := False;
        EmissaoPathNFSe := True;
        SepararPorCNPJ := False;
        SepararPorModelo := True;
        PathGer := TGlobal.GetInstance.EmpnArquivoRespostaNfse;
        PathSalvar := TGlobal.GetInstance.EmpnArquivoRespostaNfse + '\XML\LOG';
        PathSchemas := TGlobal.GetInstance.EmpnArqSchemaNfse;
        NomeLongoNFSe := True;
        PathMensal := GetPathGer(0);
        PathCan := PathMensal;
        PathSalvar := PathMensal;
        Salvar := True;
        if (DirectoryExists(TGlobal.GetInstance.EmpnArqIniNfse)) then
        begin
          IniServicos := TGlobal.GetInstance.EmpnArqIniNfse;
          DMNFSe.ACBrNFSeX.LerCidades;
        end;
      end;

      with WebServices do
      begin
        // WebServices
        UF := TGlobal.GetInstance.EmpnWsUf;
        Ambiente := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

        Visualizar := False;
        ProxyHost := TGlobal.GetInstance.EmpnWsProxyHost;
        ProxyPort := TGlobal.GetInstance.EmpnWsProxyPorta;
        ProxyUser := TGlobal.GetInstance.EmpnWsProxyUsuario;
        ProxyPass := TGlobal.GetInstance.EmpnWsProxySenha;
        Salvar := True;

        QuebradeLinha := ';';

        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
          SSLType := LT_all
        else
        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
          SSLType := LT_SSHv2
        else
        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
          SSLType := LT_SSLv2
        else
        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
          SSLType := LT_SSLv3
        else
        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
          SSLType := LT_TLSv1
        else
        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
          SSLType := LT_TLSv1_1
        else
        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
          SSLType := LT_TLSv1_2
        else
        if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_3')) then
          SSLType := LT_TLSv1_3;

        AjustaAguardaConsultaRet := True;//(TGlobal.GetInstance.EmpnWsAjustarAguardar = 'S');

//        if (TGlobal.GetInstance.EmpnWsAguardarCons > 0) then
//          AguardarConsultaRet := TGlobal.GetInstance.EmpnWsAguardarCons
//        else
          AguardarConsultaRet := 4000;

//        if (TGlobal.GetInstance.EmpnWsIntervalo > 0) then
//          IntervaloTentativas := TGlobal.GetInstance.EmpnWsIntervalo
//        else
          IntervaloTentativas := 1000;

//        if (TGlobal.GetInstance.EmpnWsTentativas > 0) then
//          Tentativas := TGlobal.GetInstance.EmpnWsTentativas
//        else
          Tentativas := 10;

//        if (TGlobal.GetInstance.EmpnWsTimeOut > 0) then
//          TimeOut := TGlobal.GetInstance.EmpnWsTimeOut
//        else
          TimeOut := 5000;
      end;
    end;

    DMNFSe.ACBrNFSeX.DANFSE := DMNFSe.ACBrNFSeXDANFSeFR;

    with DMNFSe.ACBrNFSeX.DANFSE do
    begin
      // Danfe
      Logo := TGlobal.GetInstance.EmpnPrefeituraLogo;
      Prestador.Logo := TGlobal.GetInstance.EmpnGeralLogo;
      // DMNFSe.ACBrNFSeXDANFSeFR.PrestLogo := TGlobal.GetInstance.EmpnPrefeituraNfse;
      Prefeitura := TGlobal.GetInstance.EmpnPrefeituraNfse;

      if (pTipoImpressao = 'NORMAL') then
        PathPDF := PathMensal
      else
        PathPDF := Trim(TGlobal.GetInstance.EmpcWhatsUpPasta);

      TipoDANFSE := tpGeral;

      Sistema := 'Desenvolvido por AJ Solutions (32) 98712-1992';

      MostraPreview := (TGlobal.GetInstance.EmpnPreviewNfse <> 'N');
      MostraSetup := (TGlobal.GetInstance.EmpnDialogNfse <> 'N');
      NumCopias := 1;

//      if (TGlobal.GetInstance.EmpnNrViasNfe > 0) then
//        NumCopias := TGlobal.GetInstance.EmpnNrViasNfse
    end;

    with DMNFSe.ACBrNFSeXDANFSeFR do
    begin
      // Logo
      if (TGlobal.GetInstance.EmpnArqReportFfse <> EmptyStr) then
        FastFile := TGlobal.GetInstance.EmpnArqReportFfse
      else
        FastFile := TGlobal.GetInstance.EmpnArqReportFfse + '\Report\DANFSeNovo.fr3';

      ExpandeLogoMarca := True; //(TGlobal.GetInstance.EmpnGeralExpandirLogo = 'S');
      Impressora := TGlobal.GetInstance.RetornarNomeImpressoraPadrao;

      MargemEsquerda := 0;
      MargemDireita := 0;
      MargemSuperior := 0;
      MargemInferior := 0;
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['RazaoSocial'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['NomeFantasia'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['CNPJ'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj));
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['IE'] := QuotedStr(TGlobal.GetInstance.EmpIe);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Endereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Numero'] := QuotedStr(TGlobal.GetInstance.EmpNumero);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Bairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['CEP'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep));
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Cidade'] := QuotedStr(TGlobal.GetInstance.CidNome);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Uf'] := QuotedStr(TGlobal.GetInstance.EstSigla);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Telefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Celular'] := QuotedStr(TGlobal.GetInstance.EmpCelular);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Fax'] := QuotedStr(TGlobal.GetInstance.EmpFax);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['Email'] := QuotedStr(TGlobal.GetInstance.EmpEmail);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['CodigoEmpresa']  := QuotedStr(IntToStr(TGlobal.GetInstance.EmpId));
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['IdUsuarioLogado'] := QuotedStr(IntTostr(TGlobal.GetInstance.UsuId));
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['NomeUsuarioLogado'] := QuotedStr(TGlobal.GetInstance.UsuNome);
      DMNFSe.ACBrNFSeXDANFSeFR.frxReport.Variables['IdVendedorUsuarioLogado'] := QuotedStr(IntToStr(TGlobal.GetInstance.UsuVendedor));
    end;

    if (not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDF))) then
      CreateDir(TGlobal.GetInstance.EmpnCaminhoPDF);

    // A propriedade CodigoMunicipio tem que ser a ultima a receber o seu valor
    // Pois ela se utiliza das demais configurações
    with DMNFSe.ACBrNFSeX.Configuracoes.Geral do
    begin
      vCodMun := StrToIntDef(TGlobal.GetInstance.CidCodigoMunicipio, 0);
      CodigoMunicipio := vCodMun;
      // Exemplos de valores para WSChaveAcesso para alguns provedores.
      // if Provedor in [proAgili, proElotech] then
      // Emitente.WSChaveAcesso := '0aA1bB2cC3dD4eE5fF6aA7bB8cC9dDEF';
      //
      if Provedor = proISSNet then
        Emitente.WSChaveAcesso := '';
      //
      // if Provedor = proSigep then
      // Emitente.WSChaveAcesso := 'A001.B0001.C0001';
      //
      // if Provedor = proiiBrasil then
      // Emitente.WSChaveAcesso := 'TLXX4JN38KXTRNSEAJYYEA==';
    end;
    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function ConfigurarComponente(pTipoImpressao: string = 'NORMAL'): Boolean;
begin
  Result := ConfigurarComponenteNFSE(pTipoImpressao);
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
  vValorTributos: TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
  vValorCreditoIcms: Currency;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal, pTransacao);
  if (TGlobal.GetInstance.EmpCrtSN = 1) then
    vDadosAdicionais := 'DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

  vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) + '(' +
    FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) / pValorTotal)) + '%)' + ', ESTADUAIS: ' +
    FormatCurr(',0.00', vValorTributos.vTribEstaduais) + '(' + FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) / pValorTotal)) + '%)' +
    ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '(' +
    FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) / pValorTotal)) + '%). Fonte: IBPT. ';

  Result := vDadosAdicionais;
end;

procedure PreencherCabecalhoNFe();
begin

end;

function RetornaProvedor: String;
var
  NomeArqParams: String;
  IniParams: TMemIniFile;
  Provedor: String;
  vCidade: TCidade;
begin
  try
    NomeArqParams := TGlobal.GetInstance.EmpnArqIniNfse + '\Cidades.ini';
    if not FileExists(NomeArqParams) then
      raise Exception.Create('Arquivo de Parâmetro não encontrado: ' + NomeArqParams);

    IniParams := TMemIniFile.Create(NomeArqParams);
    vCidade := UClassCidade.RetornarDadosCidade(TGlobal.GetInstance.EmpCidade);
    try
      Provedor := IniParams.ReadString(vCidade.CidCodMunicipio, 'Provedor', '');
      if (Trim(Provedor) = EmptyStr) then
        Provedor := 'NÃO ENCONTRADO';

      Result := Provedor;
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

function StrToExigibilidadeISS(out ok: Boolean; const s: string): TnfseExigibilidadeISS;
begin
  Result := StrToEnumerado(ok, s, ['1', '2', '3', '4', '5', '6', '7', '8'], [exiExigivel, exiNaoIncidencia, exiIsencao, exiExportacao, exiImunidade,
    exiSuspensaDecisaoJudicial, exiSuspensaProcessoAdministrativo, exiISSFixo]);
end;

function PreencherDadosNFSe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction): Boolean;
var
  ok: Boolean;
  vNaturezaOperacao: TNaturezaOperacao;
  vParametros: TParametro;
begin
  UClassNFSeX.AbrirQuery(pIdNotaFiscal, pTransacao);
  try
    with DMNFSe.ACBrNFSeX do
    begin
      NotasFiscais.NumeroLote := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
      NotasFiscais.Transacao := True;

      with NotasFiscais.New.NFSe do
      begin
        NumeroLote := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
        Numero := FormatFloat('#########0', StrToInt(iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString <> EmptyStr,
          DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsString)));
        IdentificacaoRps.Numero := FormatFloat('#########0', StrToInt(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsString));
        CodigoVerificacao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONFSE_COD_VERIFICACAO.AsString;

        // Para o provedor ISS.NET em ambiente de Homologação mudar a série para '8'
        IdentificacaoRps.Serie := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsString;

        if Configuracoes.Geral.Provedor in [proISSDSF, proSiat] then
          SeriePrestacao := '99'
        else if  Configuracoes.Geral.Provedor in [proSmarAPD] then
        begin
          SeriePrestacao := '00000';
          IdentificacaoRps.Serie := '00000';
        end
        else
          SeriePrestacao := '1';

        // case Configuracoes.Geral.Provedor of
        // proNFSeBrasil,
        // proEquiplano:
        // IdentificacaoRps.Serie := '1';
        //
        // proSudoeste:
        // IdentificacaoRps.Serie := 'E';
        //
        // proBetha,
        // proISSDSF,
        // proSiat:
        // IdentificacaoRps.Serie := 'NF';
        //
        // proISSNet:
        // if Configuracoes.WebServices.Ambiente = taProducao then
        // IdentificacaoRps.Serie := '1'
        // else
        // IdentificacaoRps.Serie := '8';
        //
        // else
        // IdentificacaoRps.Serie := '85';
        // end;

        // TnfseTipoRPS = ( trRPS, trNFConjugada, trCupom );
        IdentificacaoRps.Tipo := trRPS;

        DataEmissao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        DataEmissaoRps := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        if (Configuracoes.Geral.Provedor = proIPM) and (Configuracoes.Geral.Versao = ve100)  then
        begin
         // Se for IPM verão 1 não informa data competencia
        end
        else
        begin
          Competencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        end;

        if (Configuracoes.Geral.Provedor = proFintelISS) then
        begin
          DataEmissao := Now;
          DataEmissaoRps := Now;
          Competencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        end;

        // vou alimentar aqui pq no portal nacional precisa dessa tag Lucas 17/07/2025
        verAplic := TGlobal.GetInstance.VersaoExe;

        // incluido porque n deu certo pra leopoldina
        // if RetornaProvedor = 'Actconv2' then

        (*
          TnfseNaturezaOperacao = ( no1, no2, no3, no4, no5, no6, no7,
          no50, no51, no52, no53, no54, no55, no56, no57, no58, no59,
          no60, no61, no62, no63, no64, no65, no66, no67, no68, no69,
          no70, no71, no72, no78, no79,
          no101, no111, no121, no201, no301,
          no501, no511, no541, no551, no601, no701 );
        *)
        case Configuracoes.Geral.Provedor of
          // Provedor Thema: 50|51|52|53|54|55|56|57|58|59|60|61|62|63|64|65|66|67|68|69|70|71|72|78|79
          proThema:
            begin
               if TGlobal.getInstance.EmpCrt <> 3 then
               begin
                 if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger =
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no56 // Utilizar quando o prestador do serviço estiver enquadrado no Simples Nacional e a obrigação do recolhimento for do tomador do serviço.
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no59; //mposto recolhido pelo regime único de arrecadação Simples Nacional, sem retenção na fonte;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no58; //Utilizar quando o serviço prestado não sofrer tributação pelo ISS.
                   end
                   else
                   if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger <>
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no66
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no69;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no68;
                   end;
               end
               else
               begin
                 if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger =
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no51 // Utilizar quando o ISS do serviço prestado for devido em Santo Antônio da Patrulha e a obrigação do recolhimento for do tomador do serviço.
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no52; //  Utilizar quando o ISS do serviço prestado for  devido em Santo Antônio da Patrulha e a obrigação do recolhimento for do prestador do serviço.


                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no58;  //tilizar quando o serviço prestado não sofrer tributação pelo ISS.
                   end
                   else
                   if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger <>
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no61
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no62;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no68;
                   end
               end;
            end;
        proBetha:
            begin
               if TGlobal.getInstance.EmpCrt <> 3 then
               begin
                 if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger =
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no1 // Utilizar quando o prestador do serviço estiver enquadrado no Simples Nacional e a obrigação do recolhimento for do tomador do serviço.
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no1; //mposto recolhido pelo regime único de arrecadação Simples Nacional, sem retenção na fonte;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no7; //Utilizar quando o serviço prestado não sofrer tributação pelo ISS.
                   end
                   else
                   if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger <>
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no2
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no2;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no7;
                   end;
               end
               else
               begin
                 if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger =
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no1 // Utilizar quando o ISS do serviço prestado for devido em Santo Antônio da Patrulha e a obrigação do recolhimento for do tomador do serviço.
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no1; //  Utilizar quando o ISS do serviço prestado for  devido em Santo Antônio da Patrulha e a obrigação do recolhimento for do prestador do serviço.


                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no7;  //tilizar quando o serviço prestado não sofrer tributação pelo ISS.
                   end
                   else
                   if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger <>
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no2
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no2;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no7;
                   end
               end;
            end;
        else
          NaturezaOperacao := no1;
        end;

        SituacaoTrib := tsTributadaNoPrestador;
        Situacao := 1;

        if (Configuracoes.Geral.Provedor = proSigISS) then
        begin
            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S')
               and (length(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring) = 14)
               and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.Asinteger > 0 ) then
               SituacaoTrib := TSituacaoTrib.tsTibutadaNoTomador;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString <> 'S')
               and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString = '' ) then
               SituacaoTrib := TSituacaoTrib.tsTributadaNoPrestador;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO.AsString = '5') then
               SituacaoTrib := TSituacaoTrib.tsFixo;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsString = '3') then
               SituacaoTrib := TSituacaoTrib.tsIsenta;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsString = '5') then
               SituacaoTrib := TSituacaoTrib.tsImune;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.Asinteger > 0) then
            begin
               if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.Asinteger <> TGlobal.GetInstance.EmpCidade ) then
               SituacaoTrib := TSituacaoTrib.tsOutroMunicipio;
            end;
        end;


        RegimeEspecialTributacao := StrToEnumerado(ok, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO.AsString,
          ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12', '13', '14'], [retNenhum, retMicroempresaMunicipal, retEstimativa,
          retSociedadeProfissionais, retCooperativa, retMicroempresarioIndividual, retMicroempresarioEmpresaPP, retLucroReal, retLucroPresumido,
          retSimplesNacional, retImune, retEmpresaIndividualRELI, retEmpresaPP, retMicroEmpresario, retOutros]);

        // TnfseSimNao = ( snSim, snNao );
        if (TGlobal.GetInstance.EmpCrtSN = 1) then
          begin
            OptanteSimplesNacional := snSim;
          end
        else
          begin
            OptanteSimplesNacional := snNao;
          end;

        if (Configuracoes.Geral.Provedor = proPadraoNacional) or (Configuracoes.Geral.Provedor = proBetha) or
           (Configuracoes.Geral.Provedor = proPronim) or (Configuracoes.Geral.Provedor = proSilTecnologia) then
            begin
              if (TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 2) then
                begin
                   OptanteSN := osnOptanteMEEPP;
                end
              else if (TGlobal.GetInstance.EmpCrt = 4) then
                OptanteSN := osnOptanteMEI
              else
                OptanteSN := osnNaoOptante;
            end;
        if (Configuracoes.Geral.Provedor = proGovDigital) then
        begin
            if DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.asString <> '' then
                 Servico.CClassTrib := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.asString
               else
                 Servico.CClassTrib := '000001';

            if DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.asString <> '' then
                 Servico.INDOP := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.asString
               else
                 Servico.INDOP := '100301';
        end;

        // TnfseSimNao = ( snSim, snNao );
        if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL.AsString = 'S') then
          IncentivadorCultural := snSim
        else
          IncentivadorCultural := snNao;

        if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
          Producao := snSim
        else
          Producao := snNao;

        // TnfseStatusRPS = ( srNormal, srCancelado );
        StatusRps := srNormal;

        // Somente Os provedores Betha, FISSLex e SimplISS permitem incluir no RPS
        // a TAG: OutrasInformacoes os demais essa TAG é gerada e preenchida pelo
        // WebService do provedor.
        if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString <> '') then
        begin
           OutrasInformacoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString;
           InformacoesComplementares := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString;
        end;

        // Usado quando o RPS for substituir outro
        // RpsSubstituido.Numero := FormatFloat('#########0', i);
        // RpsSubstituido.Serie  := 'UNICA';
        // TnfseTipoRPS = ( trRPS, trNFConjugada, trCupom );
        /// RpsSubstituido.Tipo   := trRPS;

        Servico.Valores.ValorServicos := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
        Servico.Valores.ValorDeducoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency;
        Servico.Valores.AliquotaPis := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency;
        Servico.Valores.ValorPis := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency;
        Servico.Valores.AliquotaCofins := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency;
        Servico.Valores.ValorCofins := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency;
        Servico.Valores.AliquotaInss := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency;
        Servico.Valores.ValorInss := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency;
        Servico.Valores.AliquotaIr := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency;
        Servico.Valores.ValorIr := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency;
        Servico.Valores.AliquotaCsll := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency;
        Servico.Valores.ValorCsll := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency;

        Servico.Valores.RetidoPis := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoCofins := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoInss := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoIr := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoCsll := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString = 'S', snSim, snNao);



        // TnfseSituacaoTributaria = ( stRetencao, stNormal, stSubstituicao );
        // stRetencao = snSim
        // stNormal   = snNao

        // Neste exemplo não temos ISS Retido ( stNormal = Não )
        // Logo o valor do ISS Retido é igual a zero.

        // TnfseResponsavelRetencao = ( ptTomador, rtPrestador );
        Servico.ResponsavelRetencao := TnfseResponsavelRetencao(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger);

        If (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
        begin
          Servico.Valores.IssRetido := stRetencao;
          Servico.Valores.ValorIssRetido := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;

          if (Configuracoes.Geral.Provedor = proPadraoNacional) then
          begin
            if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger = 1 then
              Servico.Valores.tribMun.tpRetISSQN := TtpRetISSQN.trRetidoPeloTomador
            else
              Servico.Valores.tribMun.tpRetISSQN := TtpRetISSQN.trRetidoPeloIntermediario;

            if OptanteSN = osnOptanteMEEPP then
            begin
              Servico.Valores.AliquotaSN := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
              Servico.Valores.tribMun.pAliq := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
              RegimeApuracaoSN := raFederaisMunicipalpeloSN;
            end;

            Servico.Valores.totTrib.indTotTrib := indSim;
            Servico.Valores.totTrib.pTotTribSN := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
          end;
        end
        else
        begin
          if (Configuracoes.Geral.Provedor = proSilTecnologia) then
            Servico.Valores.IssRetido := stNenhum
          else
            Servico.Valores.IssRetido := stNormal;
          Servico.Valores.ValorIssRetido := 0;
          if (Configuracoes.Geral.Provedor = proPadraoNacional) or (Configuracoes.Geral.Provedor = proSilTecnologia) then
               Servico.Valores.totTrib.vTotTribMun := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
          If (Configuracoes.Geral.Provedor = proSilTecnologia) then
            Servico.Valores.tribMun.tpBM  := TTpBM.tbAliquota;
        end;

        Servico.Valores.OutrasRetencoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_OUT_RETENCOES.AsCurrency;
        Servico.Valores.DescontoIncondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency;
        Servico.Valores.DescontoCondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsCurrency;

        Servico.Valores.BaseCalculo := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;

        // No caso do provedor Ginfes devemos informar a aliquota já dividida por 100
        // para outros provedores devemos informar por exemplo 3, mas ao fazer o calculo
        // do valor do ISS devemos dividir por 100
        Servico.Valores.Aliquota := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;

        if ((Configuracoes.Geral.Provedor = proPadraoNacional) or (Configuracoes.Geral.Provedor = probetha) or (Configuracoes.Geral.Provedor = proSilTecnologia))
            and (OptanteSN = osnOptanteMEEPP) then
            begin
              Servico.Valores.AliquotaSN := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
              Servico.Valores.ValorIss := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;
              Servico.Valores.Aliquota := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
              Servico.Valores.tribMun.pAliq := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
              RegimeApuracaoSN := raFederaisMunicipalpeloSN;
              if (TGlobal.GetInstance.EmpCrt = 2) then
              begin
                RegimeApuracaoSN := raFederaisSN; // raFederaisMunicipalforaSN;
              end;
            end;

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
        Servico.CodigoCnae := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString;
        Servico.CodigoTributacaoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString;

        // dados da construcao CIVIL
        {Nome            Tipo           Ocor.   Obr.  Descrição
        ----            -----          -----   ----  ---------
        xLogObra        TString100     1-1     S      Logradouro
        xComplObra      TString100     0-1     N      Complemento
        vNumeroObra     TString6       0-1     N      Número
        xBairroObra     TString100     0-1     N      Bairro
        xCepObra        TCep           0-1     N      Código postal da EBCT
        cCidadeObra     TCodMunIBGE    1-1     S      Código do município conforme IBGE. É
                                                      obrigatório caso se trate de local da obra.
        xCidadeObra     TString60      1-1     S      Nome do município, conforme tabela IBGE.
                                                      É obrigatório caso se trate de local da obra.
        xUfObra         TString2       1-1     S      Sigla do Estado, conforme tabela IBGE. É
                                                      obrigatório caso se trate de local da obra.
        cPaisObra       TcPais         1-1     S      Código do país de acordo com BACEN. É
                                                      obrigatório caso se trate de local da obra.
        xPaisObra       TString100     1-1     S      Nome do país
        numeroArt       TString12      0-1     N      Número ART, usando 12 algarismos, sem
                                                      qualquer formatação, apenas números
        numeroCei       TString12      0-1     N      Número CEI, usando 12 algarismos sem
                                                      qualquer formatação, apenas números
        numeroProj     TString15       0-1     N      Número do projeto
        numeroMatri    TString15       0-1     N      Número de matrícula
        }
        if trim(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CODIGO.asString) <> '' then
        begin
          ConstrucaoCivil.CodigoObra := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CODIGO.asString;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_ART.asString <> '' then
            ConstrucaoCivil.Art := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_ART.asString;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_INF.asString = 'S' then
             ConstrucaoCivil.Endereco.EnderecoInformado := TnfseSimNaoOpc.snoSim
          else if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_INF.asString = 'N' then
             ConstrucaoCivil.Endereco.EnderecoInformado := TnfseSimNaoOpc.snoNao
          else
             ConstrucaoCivil.Endereco.EnderecoInformado := TnfseSimNaoOpc.snoNenhum;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_INF.asString = 'S' then
          begin
            ConstrucaoCivil.Endereco.TipoLogradouro := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_TIPO_LOGRADOURO.asString ;
            ConstrucaoCivil.Endereco.Endereco := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_ENDERECO.asString ;
            ConstrucaoCivil.Endereco.Numero := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_NUMERO.asString ;
            if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_COMPLEMENTO.asString <> '' then
              ConstrucaoCivil.Endereco.Complemento := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_COMPLEMENTO.asString ;

            if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_TIPO_BAIRRO.asString <> '' then
              ConstrucaoCivil.Endereco.TipoBairro := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_TIPO_BAIRRO.asString ;

            ConstrucaoCivil.Endereco.Bairro := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_BAIRRO.AsString ;
            ConstrucaoCivil.Endereco.Cep := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_CEP.AsString ;
            ConstrucaoCivil.Endereco.CodigoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_COD_MUNICIPIO.Asstring ;
            ConstrucaoCivil.Endereco.UF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_UF.asstring ;
            ConstrucaoCivil.Endereco.xMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_MUNICIPIO.asString ;
            ConstrucaoCivil.Endereco.CodigoPais := 1058 ;
            ConstrucaoCivil.Endereco.xPais := 'Brasil';

            if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_REFERENCIA.asString <> '' then
              ConstrucaoCivil.Endereco.PontoReferencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_REFERENCIA.asString ;
          end;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CEI.asString <> '' then
            ConstrucaoCivil.nCei := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CEI.asString;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_PROJETO.asString <> '' then
            ConstrucaoCivil.nProj := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_PROJETO.asString;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MATRICULA.asString <> ''  then
            ConstrucaoCivil.nMatri := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MATRICULA.asString;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_NUMERO_ENCAP.asString <> '' then
            ConstrucaoCivil.nNumeroEncapsulamento := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_NUMERO_ENCAP.asString;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_INSC_IMOB_FISC.asString <> '' then
            ConstrucaoCivil.inscImobFisc := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_INSC_IMOB_FISC.asString;

          ConstrucaoCivil.Tipo := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_TIPO.AsInteger;
          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_REFORMA_CIVIL.asString = 'S' then
            ConstrucaoCivil.ReformaCivil := TnfseSimNao.snSim // Sim ou Nao TnfseSimNao.snSim TnfseSimNao.snNao
          else
            ConstrucaoCivil.ReformaCivil := TnfseSimNao.snNao; // Sim ou Nao TnfseSimNao.snSim TnfseSimNao.snNao

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_LOCAL_CONST.asString <> '' then
            ConstrucaoCivil.LocalConstrucao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_LOCAL_CONST.asString;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CIB.asString <> '' then
            ConstrucaoCivil.Cib := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CIB.asInteger;

          if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_DATA_INICIO.asString <> '' then
            ConstrucaoCivil.DataInicio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_DATA_INICIO.asDateTime; // Data
        end;

        if (Configuracoes.Geral.Provedor = proEL) then
        begin
          Servico.CodigoServicoNacional := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
        end;

        if (Configuracoes.Geral.Provedor = proIssNet) then
        begin
          Servico.CodigoNBS:= DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
          //Servico.CodigoServicoNacional := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
        end;

        if   ((TGlobal.GetInstance.EmpCrt = 1) or  (TGlobal.GetInstance.EmpCrt = 2)) and
             (Configuracoes.Geral.Provedor = proPadraoNacional) and (Configuracoes.Geral.CodigoMunicipio = 3117702) then
        begin

          Servico.CodigoNBS:= DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
          //Servico.CodigoServicoNacional := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
          Servico.Valores.AliquotaSN := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
          Servico.Valores.TotTrib.pTotTribSN := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
          Servico.Valores.TotTrib.pTotTribMun := 0;
          Servico.Valores.TotTrib.vTotTribMun := 0;
          Servico.Valores.totTrib.indTotTrib := indSim;
          Servico.Valores.ValorIss := 0;
          Servico.Valores.Aliquota := 0;
          Servico.Valores.tribMun.pAliq := 0;
          RegimeApuracaoSN := raFederaisMunicipalpeloSN;
        end;

        if (Configuracoes.Geral.Provedor = proBetha) then
        begin
          Servico.CodigoNBS:= DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
          Servico.CodigoServicoNacional := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
        end;

        if (Configuracoes.Geral.Provedor = proGovDigital) then
        begin
          Servico.CodigoNBS:= DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
          //Servico.CodigoServicoNacional := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
        end;


        if (Configuracoes.Geral.Provedor = proPronim) or (Configuracoes.Geral.Provedor = proIssDigital) then
        begin
          Servico.CodigoInterContr:= DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString;
          Servico.CodigoTributacaoMunicipio := '';
          if OptanteSN = osnOptanteMEEPP then
            begin
              Servico.Valores.AliquotaSN := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
              Servico.Valores.tribMun.pAliq := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;
              RegimeApuracaoSN := raFederaisMunicipalpeloSN;
            end;
        end;

        if (Configuracoes.Geral.Provedor in [proBetha, proGovDigital]) and (DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.recordCount > 0) then
        begin
           Servico.Discriminacao := RetornarDescricaoVariosItens;
        end
        else
           Servico.Discriminacao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString;

        Servico.InfAdicional     := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.AsString;

        if Servico.InfAdicional <> ''  then
          Servico.Discriminacao := Servico.Discriminacao + ' - ' +  Servico.InfAdicional;


        Servico.CodigoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsString;

        Servico.MunicipioIncidencia := StrToIntDef(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsString, 0);

        if (Configuracoes.Geral.Provedor = proSigISS) then
           begin
              if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.asString <> '' then
                Servico.MunicipioIncidencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsInteger
              else
                Servico.MunicipioIncidencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsInteger;
           end;


        // Informar A Exigibilidade ISS para fintelISS [1/2/3/4/5/6/7]
        Servico.ExigibilidadeISS := StrToExigibilidadeISS(ok, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsString);
        Servico.NumeroProcesso := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString;
        // Informar para Saatri
        if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor <> proSigISS) then
            Servico.CodigoPais := 1058; // Brasil

        if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proGovDigital) then
        begin
          Servico.CodigoMunicipioLocalPrestacao := StrToIntDef(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsString, 0);
          Servico.MunicipioPrestacaoServico := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCID_NOME.AsString;
          Servico.CodigoPais := 1058; // Brasil
        end;

     //   if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proGISS)
     //      and (Servico.MunicipioIncidencia = 3143906)   then
     //       Servico.CodigoPais := 0076; // Brasil


        // Provedores que permitem informar mais de 1 serviço:
        if (Configuracoes.Geral.Provedor in [proAgili, proAssessorPublico, proCTA, proCTAConsult, proEloTech, proEquiplano, proFacundo, proFGMaiss,
          profintelISS, proGoverna, proInfisc, proIPM, proISSDSF, proRLZ, proSimple, proSimplISS, proSmarAPD, proWebFisco, proSiat]) or
          ((Configuracoes.Geral.Provedor in [proEL]) and (Configuracoes.Geral.Versao = ve100)) then
        begin
          with Servico.ItemServico.Add do
          begin
            Quantidade := 1;
            ItemListaServico := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString;
            CodServ := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
            CodLCServ := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString;
            CodMunPrestacao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsString;
            CodigoCnae := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString;
            Descricao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString;

            // descricao no padrao para impressao da ProBetha
            if Configuracoes.Geral.Provedor = proBetha then
              Descricao := RetornarDescricaoVariosItens;



            SituacaoTributaria := 0;
            if (Configuracoes.Geral.Provedor = proIPM) then
            begin
              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
              begin
                SituacaoTributaria := 1;
                ValorUnitario := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
                ValorTotal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
              end
              else
              begin
                ValorUnitario := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
                ValorTotal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
              end;
            end
            else
            begin
              ValorUnitario := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
              ValorTotal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
            end;

            ValorTributavel := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
            BaseCalculo := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
            ValorDeducoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency;
            xJustDeducao := '';
            DescontoCondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsCurrency;
            DescontoIncondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency;

            Aliquota := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
              ValorIssRetido := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency
            else
              ValorISS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString = 'S') then
            begin
              ValorBCPIS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetPIS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency;
              ValorPis := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString = 'S') then
            begin
              ValorBCCOFINS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetCOFINS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency;
              ValorCofins := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString = 'S') then
            begin
              ValorBCINSS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetINSS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency;
              ValorInss := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString = 'S') then
            begin
              ValorBCCSLL := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetCSLL := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency;
              ValorCsll := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString = 'S') then
            begin
              ValorBCRetIRRF := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetIRRF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency;
              ValorIRRF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency;
            end;
          end;
        end;

        // Provedores que permitem informar mais de 1 serviço:
        if (Configuracoes.Geral.Provedor in [proBetha]) then
        begin
          InitParametro(vParametros);
          vParametros.pInteger01 := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.asInteger;
          UClassNotaFiscalServico.AbrirQueryListaItens(vParametros);
          DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.first;
          while not DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.eof do
          begin
            with Servico.ItemServico.Add do
            begin
              Quantidade := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_QUANTIDADE.asCurrency;
              ItemListaServico := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_NACIONAL.AsString;
              CodServ := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_NBS.AsString;
              CodLCServ := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_NACIONAL.AsString;
              CodMunPrestacao := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_MUNICIPAL.AsString;
              CodigoCnae := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_CNAE.AsString;
              Descricao := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_DESCRICAO.AsString;

              SituacaoTributaria := 0;
              ValorUnitario := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO.AsCurrency;
              ValorTotal := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL.asCurrency;

              ValorTributavel := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
              BaseCalculo := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
              ValorDeducoes := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO.asCurrency;
              xJustDeducao := '';
              DescontoCondicionado := 0;
              DescontoIncondicionado := 0;
              Aliquota := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_ALIQ_ISS.AsCurrency;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
                ValorIssRetido := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_ISS.AsCurrency
              else
                ValorISS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_ISS.AsCurrency;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString = 'S') then
              begin
                ValorBCPIS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetPIS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_PIS.AsCurrency;
                ValorPis := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_PIS.AsCurrency / 100;
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString = 'S') then
              begin
                ValorBCCOFINS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetCOFINS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_COFINS.AsCurrency;
                ValorCofins := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_COFINS.AsCurrency / 100;
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString = 'S') then
              begin
                ValorBCINSS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetINSS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_INSS.AsCurrency;
                ValorInss := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_INSS.AsCurrency / 100;
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString = 'S') then
              begin
                ValorBCCSLL := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetCSLL := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_CSLL.AsCurrency;
                ValorCsll := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_CSLL.AsCurrency / 100
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString = 'S') then
              begin
                ValorBCRetIRRF := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetIRRF := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_IR.AsCurrency;
                ValorIRRF := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_IR.AsCurrency / 100
              end;
            end;

            DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.next;
          end;
        end;


        with Prestador do
        begin
          with IdentificacaoPrestador do
          begin
            CNPJ := TGlobal.GetInstance.EmpCnpj;
            InscricaoMunicipal := TGlobal.GetInstance.EmpInscMunicipal;
            InscricaoEstadual := TGlobal.GetInstance.EmpIe;
            CpfCnpj := TGlobal.GetInstance.EmpCnpj;
          end;
          cUF := UFparaCodigo(TGlobal.GetInstance.EstSigla);
          // provedopr nacional nao manda razao - lucas 14/11
          if (Configuracoes.Geral.Provedor <> proPadraoNacional) then
          begin
            RazaoSocial := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(TGlobal.GetInstance.EmpRazao_social, True), 0, 60);
            NomeFantasia := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(TGlobal.GetInstance.EmpFantasia, True), 0, 60);
          end;

          with Endereco do
          begin
            Endereco := TGlobal.GetInstance.EmpEndereco;
            EnderecoInformado := TnfseSimNaoOpc.snoSim;
            Numero := TGlobal.GetInstance.EmpNumero;
            Complemento := TGlobal.GetInstance.EmpComplemento;
            Bairro := TGlobal.GetInstance.EmpBairro;
            CodigoMunicipio := TGlobal.GetInstance.CidCodigoMunicipio;
            UF := TGlobal.GetInstance.EstSigla;
            CEP := TGlobal.GetInstance.RetornaNumerosString(TGlobal.GetInstance.EmpCep);
            CodigoPais := 1058;
            xPais := 'BRASIL';
          end;

          with Contato do
          begin
            Telefone := TGlobal.GetInstance.RetornaNumerosString(TGlobal.GetInstance.EmpTelefone);
            Email := TGlobal.AtePrimeiroPontoEVirgula(TGlobal.GetInstance.EmpEmail);
          end;
        end;

        with Tomador do
        begin
          with IdentificacaoTomador do
          begin
            if (Configuracoes.Geral.Provedor = proFintelIss) or (Configuracoes.Geral.Provedor = proSigISS) or (Configuracoes.Geral.Provedor = proGiss) or (Configuracoes.Geral.Provedor = proGinfes) then
             begin
               if  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring = ''  then
                  Tipo := TTipoPessoa.tpPFNaoIdentificada
               else
               if  length(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring) = 11 then
                   Tipo := TTipoPessoa.tpPF
               else
               if  (length(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring) = 14)
                   and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.asinteger = TGlobal.GetInstance.EmpCidade)
               then
                   Tipo := TTipoPessoa.tpPJdoMunicipio
               else
               if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.asinteger <> TGlobal.GetInstance.EmpCidade) then
                   Tipo := TTipoPessoa.tpPJforaMunicipio;
             end;
            if (Configuracoes.Geral.Provedor = proFintelIss) and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring = '') then
              CpfCnpj := '00000000000'
            else
              CpfCnpj := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.AsString;

            if (trim(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString) <> EmptyStr) then
              InscricaoMunicipal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.AsString <> EmptyStr) then
              DocEstrangeiro := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.AsString;
            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString <> EmptyStr) then
              InscricaoEstadual := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString;
          end;
          RazaoSocial := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.AsString, True), 0, 60);

          if  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring <> ''  then
          begin
            with Endereco do
            begin
              if Configuracoes.Geral.Provedor in [proIPM] then
                 EnderecoInformado := TNfseSimNaoOpc.snoNao;

              Endereco := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.AsString, False);
              Numero := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.AsString;
              Complemento := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.AsString, False);
              Bairro := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.AsString, False);
              CodigoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO.AsString;
              xMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.AsString;
              UF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF.AsString;
              // se for provedor pronim e o codigo do municipio for 9999999 q vai o codigo do pais se nao for esse codigo
              // tem que ir sem codigo do pais se nao da erro.

              if ((DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor in [proPronim]) and (CodigoMunicipio = '9999999')) or
                 ((DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor <> proPronim) and (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor <> proSigISS))
                 or (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor in [proGiss])
              then
                     CodigoPais := 1058; // Brasil

              xPais := 'BRASIL';
              CEP := TGlobal.GetInstance.RetornaNumerosString(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.AsString);
            end;


            with Contato do
            begin
              Telefone := TGlobal.GetInstance.RetornaNumerosString(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.AsString);
              Email := TGlobal.AtePrimeiroPontoEVirgula(copy(trim(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EMAIL_DEST.AsString), 1, 80));
            end;
          end;
        end;

        // Reforma Tributária
        if (TGlobal.GetInstance.EmpnReformatributariaNFSE = 'S') then
        begin
          IBSCBS.finNFSe := fnfsRegular;
          IBSCBS.indFinal := ifSim;
          IBSCBS.cIndOp := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.AsString;
          // togNenhum, togFornecimento, togRecebimentoPag
          IBSCBS.tpOper := TtpOperGovNFSE.togNenhum;
          infNFSe.IBSCBS.cLocalidadeIncid := StrToIntDef(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsString, 0);
          infNFSe.IBSCBS.xLocalidadeIncid := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCID_NOME.AsString;

          // tcgNenhum, tcgUniao, tcgEstados, tcgDistritoFederal, tcgMunicipios
          if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ENTE_GOV.AsString <> EmptyStr) then
            IBSCBS.tpEnteGov := StrTotpEnteGov(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ENTE_GOV.AsString);

          // idTomadorAdquirenteDestinatarioIguais, idTomadorAdquirenteIguais,
          IBSCBS.indDest := idTomadorAdquirenteDestinatarioIguais;

          IBSCBS.dest.CNPJCPF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.AsString;
          IBSCBS.dest.Nif := '';
          IBSCBS.dest.cNaoNIF := tnnNaoInformado;
          IBSCBS.dest.xNome := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.AsString, True), 0, 60);
          IBSCBS.dest.fone := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.AsString;
          IBSCBS.dest.email := copy(trim(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EMAIL_DEST.AsString), 1, 80);
          IBSCBS.dest.ender.endNac.cMun := StrToIntDef(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.AsString, 0);
          IBSCBS.dest.ender.endNac.CEP := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.AsString;
          IBSCBS.dest.ender.xLgr := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.AsString, False);
          IBSCBS.dest.ender.nro := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.AsString;
          IBSCBS.dest.ender.xCpl := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.AsString, False);
          IBSCBS.dest.ender.xBairro := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.AsString, False);


          // cst000, cst010, cst011, cst200, cst210, cst221, cst400, cst410
          // cst510, cst550, cst800, cst820
          IBSCBS.valores.trib.gIBSCBS.CST := StrToCSTIBSCBS(DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CST.AsString);;
          IBSCBS.valores.trib.gIBSCBS.cClassTrib := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.AsString;


          if (DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_CPRES_COD.Asinteger > 0) then
          begin
            // cpNenhum, cp01, cp02, cp03, cp04, cp05, cp06, cp07, cp08, cp09, cp10,
            // cp11, cp12, cp13
            IBSCBS.valores.trib.gIBSCBS.cCredPres := StrTocCredPres(DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_CPRES_COD.AsString);;
          end;

          IBSCBS.valores.trib.gIBSCBS.gTribRegular.CSTReg := StrToCSTIBSCBS(DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CST.AsString);
          IBSCBS.valores.trib.gIBSCBS.gTribRegular.cClassTribReg := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CLASS_TRIB.AsString;

          IBSCBS.valores.trib.gIBSCBS.gDif.pDifUF := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_DIF_ALIQ.AsFloat;
          IBSCBS.valores.trib.gIBSCBS.gDif.pDifMun := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_DIF_ALIQ.AsFloat;
          IBSCBS.valores.trib.gIBSCBS.gDif.pDifCBS := DMNFSe.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_DIF_ALIQ.AsFloat;

//          IBSCBS.Valores.vBC := 100;
//
//          IBSCBS.Valores.uf.pIBSUF := 5;
//          IBSCBS.Valores.uf.pRedAliqUF := 5;
//          IBSCBS.Valores.uf.pAliqEfetUF := 5;
//
//          IBSCBS.Valores.mun.pIBSMun := 5;
//          IBSCBS.Valores.mun.pRedAliqMun := 5;
//          IBSCBS.Valores.mun.pAliqEfetMun := 5;
//
//          IBSCBS.Valores.fed.pCBS := 5;
//          IBSCBS.Valores.fed.pRedAliqCBS := 5;
//          IBSCBS.Valores.fed.pAliqEfetCBS := 5;
//
//          IBSCBS.totCIBS.vTotNF := 100;
//          IBSCBS.totCIBS.gIBS.vIBSTot := 100;
//          IBSCBS.totCIBS.gIBS.gIBSUFTot.vIBSUF := 100;
//          IBSCBS.totCIBS.gIBS.gIBSMunTot.vIBSMun := 100;
//          IBSCBS.totCIBS.gCBS.vCBS := 100;
        end;

                  // Grupo de NFS-e referenciadas.
          {
          with IBSCBS.gRefNFSe.New do
          begin
            // Chave da NFS-e referenciada
            refNFSe := '12345678901234567890123456789012345678901234567890';
          end;
          }

        // Usado quando houver um intermediario na prestação do serviço
        // IntermediarioServico.RazaoSocial        := 'razao';
        // IntermediarioServico.CpfCnpj            := '00000000000';
        // IntermediarioServico.InscricaoMunicipal := '12547478';

        // Usado quando o serviço for uma obra
        // ConstrucaoCivil.CodigoObra := '88888';
        // ConstrucaoCivil.Art        := '433';
                  { imovel ------------------------------------------
          IBSCBS.imovel.inscImobFisc := '12345678901';
          IBSCBS.imovel.cCIB := '12345678';
          IBSCBS.imovel.ender.cep := '14800000';
          IBSCBS.imovel.ender.endExt.cEndPost := 'cod. postal';
          IBSCBS.imovel.ender.endExt.xCidade := 'cidade do exterior';
          IBSCBS.imovel.ender.endExt.xEstProvReg := 'estado no exterior';
          IBSCBS.imovel.ender.xLgr := 'RUA PRINCIPAL';
          IBSCBS.imovel.ender.nro := '100';
          IBSCBS.imovel.ender.xCpl := '';
          IBSCBS.imovel.ender.xBairro := 'CENTRO';
          }

//          with IBSCBS.valores.gReeRepRes.documentos.New do
//          begin
//            {
//              Grupo de informações de documentos fiscais eletrônicos que se
//              encontram no repositório nacional.
//            }
//            // tcNFSe, tcNFe, tcCTe, tcOutro
//            dFeNacional.tipoChaveDFe := tcOutro;
//            // Informar a descrição se o tipo for tcOutro
//            dFeNacional.xtipoChaveDFe := 'outro tipo de documento';
//            dFeNacional.ChaveDFe := ''; //'1234567890';
//
//            {
//              Grupo de informações de documento fiscais, eletrônicos ou não,
//              que não se encontram no repositório nacional.
//            }
//            docFiscalOutro.cMunDocFiscal := 0;
//            docFiscalOutro.nDocFiscal := '12345';
//            docFiscalOutro.xDocFiscal := 'Carta Remessa de Mercadoria';
//
//            {
//              Grupo de informações de documento não fiscal.
//            }
//            docOutro.nDoc := '12345';
//            docOutro.xDoc := 'Descricao do documento';
//
//            // Os grupos: dFeNacional, docFiscalOutro e docOutro são mutuamente
//            // excludentes, portanto somente um deles pode estar presente no XML
//
//            {
//              Grupo de informações do fornecedor do documento referenciado
//            }
//            {
//            fornec.CNPJCPF := '12345678000123';
//            fornec.NIF := '';
//            // tnnNaoInformado, tnnDispensado, tnnNaoExigencia
//            fornec.cNaoNIF := tnnNaoInformado;
//            fornec.xNome := 'fornecedor xyz';
//            }
//
//            dtEmiDoc := Date;
//            dtCompDoc := Date;
//            // trrr01, trrr02, trrr03, trrr04, trrr99
//            tpReeRepRes := trrr99;
//            // Informar a descrição se o tipo for trrr99.
//            xTpReeRepRes := '';
//            vlrReeRepRes := 0;
//          end;

      end;
    end;
    Result := True;
    UClassNFSeX.FecharQuery;
  except
    on E: Exception do
    begin
      UClassNFSeX.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: ' + E.Message);
    end;
  end;
end;

function AtualizarDadosNFSe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction): Boolean;
var
  ok: Boolean;
  vNaturezaOperacao: TNaturezaOperacao;
  vParametros: TParametro;
begin
  UClassNFSeX.AbrirQuery(pIdNotaFiscal, pTransacao);
  try
    with DMNFSe.ACBrNFSeX do
    begin
      NotasFiscais.NumeroLote := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
      NotasFiscais.Transacao := True;

      with NotasFiscais[0].NFSe do
      begin
        NumeroLote := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
        Numero := FormatFloat('#########0', StrToInt(iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString <> EmptyStr,
          DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsString)));
        IdentificacaoRps.Numero := FormatFloat('#########0', StrToInt(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsString));
        CodigoVerificacao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONFSE_COD_VERIFICACAO.AsString;

        // Para o provedor ISS.NET em ambiente de Homologação mudar a série para '8'
        IdentificacaoRps.Serie := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsString;

        if Configuracoes.Geral.Provedor in [proISSDSF, proSiat] then
          SeriePrestacao := '99'
        else if  Configuracoes.Geral.Provedor in [proSmarAPD] then
        begin
          SeriePrestacao := '00000';
          IdentificacaoRps.Serie := '00000';
        end
        else
          SeriePrestacao := '1';

        // case Configuracoes.Geral.Provedor of
        // proNFSeBrasil,
        // proEquiplano:
        // IdentificacaoRps.Serie := '1';
        //
        // proSudoeste:
        // IdentificacaoRps.Serie := 'E';
        //
        // proBetha,
        // proISSDSF,
        // proSiat:
        // IdentificacaoRps.Serie := 'NF';
        //
        // proISSNet:
        // if Configuracoes.WebServices.Ambiente = taProducao then
        // IdentificacaoRps.Serie := '1'
        // else
        // IdentificacaoRps.Serie := '8';
        //
        // else
        // IdentificacaoRps.Serie := '85';
        // end;

        // TnfseTipoRPS = ( trRPS, trNFConjugada, trCupom );
        IdentificacaoRps.Tipo := trRPS;

        DataEmissao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        DataEmissaoRps := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        if (Configuracoes.Geral.Provedor = proIPM) and (Configuracoes.Geral.Versao = ve100)  then
        begin
         // Se for IPM verão 1 não informa data competencia
        end
        else
        begin
          Competencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO.AsDateTime;
        end;

        // incluido porque n deu certo pra leopoldina
        // if RetornaProvedor = 'Actconv2' then

        (*
          TnfseNaturezaOperacao = ( no1, no2, no3, no4, no5, no6, no7,
          no50, no51, no52, no53, no54, no55, no56, no57, no58, no59,
          no60, no61, no62, no63, no64, no65, no66, no67, no68, no69,
          no70, no71, no72, no78, no79,
          no101, no111, no121, no201, no301,
          no501, no511, no541, no551, no601, no701 );
        *)
        case Configuracoes.Geral.Provedor of
          // Provedor Thema: 50|51|52|53|54|55|56|57|58|59|60|61|62|63|64|65|66|67|68|69|70|71|72|78|79
          proThema:
            begin
               if TGlobal.getInstance.EmpCrt <> 3 then
               begin
                 if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger =
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no56 // Utilizar quando o prestador do serviço estiver enquadrado no Simples Nacional e a obrigação do recolhimento for do tomador do serviço.
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no59; //mposto recolhido pelo regime único de arrecadação Simples Nacional, sem retenção na fonte;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no58; //Utilizar quando o serviço prestado não sofrer tributação pelo ISS.
                   end
                   else
                   if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger <>
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no66
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no69;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no68;
                   end;
               end
               else
               begin
                 if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger =
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no51 // Utilizar quando o ISS do serviço prestado for devido em Santo Antônio da Patrulha e a obrigação do recolhimento for do tomador do serviço.
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no52; //  Utilizar quando o ISS do serviço prestado for  devido em Santo Antônio da Patrulha e a obrigação do recolhimento for do prestador do serviço.


                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no58;  //tilizar quando o serviço prestado não sofrer tributação pelo ISS.
                   end
                   else
                   if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.asInteger <>
                   TGlobal.getInstance.EmpCidade then
                   begin
                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.asString = '1')
                          and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString = 'S') then
                          NaturezaOperacao := no61
                       else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.asString <> 'S') then
                          NaturezaOperacao := no62;

                       if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.asString <> '1') then
                          NaturezaOperacao := no68;
                   end
               end;
            end;
        else
          NaturezaOperacao := no1;
        end;

        SituacaoTrib := tsTributadaNoPrestador;
        Situacao := 1;

        if (Configuracoes.Geral.Provedor = proSigISS) then
        begin
            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S')
               and (length(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring) = 14)
               and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.Asinteger > 0 ) then
               SituacaoTrib := TSituacaoTrib.tsTibutadaNoTomador;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString <> 'S')
               and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString = '' ) then
               SituacaoTrib := TSituacaoTrib.tsTributadaNoPrestador;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO.AsString = '5') then
               SituacaoTrib := TSituacaoTrib.tsFixo;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsString = '3') then
               SituacaoTrib := TSituacaoTrib.tsIsenta;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsString = '5') then
               SituacaoTrib := TSituacaoTrib.tsImune;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.Asinteger > 0) then
            begin
               if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.Asinteger <> TGlobal.GetInstance.EmpCidade ) then
               SituacaoTrib := TSituacaoTrib.tsOutroMunicipio;
            end;
        end;


        RegimeEspecialTributacao := StrToEnumerado(ok, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO.AsString,
          ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12', '13', '14'], [retNenhum, retMicroempresaMunicipal, retEstimativa,
          retSociedadeProfissionais, retCooperativa, retMicroempresarioIndividual, retMicroempresarioEmpresaPP, retLucroReal, retLucroPresumido,
          retSimplesNacional, retImune, retEmpresaIndividualRELI, retEmpresaPP, retMicroEmpresario, retOutros]);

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

        if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
          Producao := snSim
        else
          Producao := snNao;

        // TnfseStatusRPS = ( srNormal, srCancelado );
        StatusRps := srNormal;

        // Somente Os provedores Betha, FISSLex e SimplISS permitem incluir no RPS
        // a TAG: OutrasInformacoes os demais essa TAG é gerada e preenchida pelo
        // WebService do provedor.
        if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString <> '') then
        begin
           OutrasInformacoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString;
           InformacoesComplementares := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.asString;
        end;

        // Usado quando o RPS for substituir outro
        // RpsSubstituido.Numero := FormatFloat('#########0', i);
        // RpsSubstituido.Serie  := 'UNICA';
        // TnfseTipoRPS = ( trRPS, trNFConjugada, trCupom );
        /// RpsSubstituido.Tipo   := trRPS;

        Servico.Valores.ValorServicos := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
        Servico.Valores.ValorDeducoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency;
        Servico.Valores.AliquotaPis := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency;
        Servico.Valores.ValorPis := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency;
        Servico.Valores.AliquotaCofins := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency;
        Servico.Valores.ValorCofins := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency;
        Servico.Valores.AliquotaInss := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency;
        Servico.Valores.ValorInss := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency;
        Servico.Valores.AliquotaIr := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency;
        Servico.Valores.ValorIr := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency;
        Servico.Valores.AliquotaCsll := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency;
        Servico.Valores.ValorCsll := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency;

        Servico.Valores.RetidoPis := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoCofins := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoInss := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoIr := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString = 'S', snSim, snNao);
        Servico.Valores.RetidoCsll := iif(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString = 'S', snSim, snNao);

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
        Servico.ResponsavelRetencao := TnfseResponsavelRetencao(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger);

        Servico.Valores.OutrasRetencoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_OUT_RETENCOES.AsCurrency;
        Servico.Valores.DescontoIncondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency;
        Servico.Valores.DescontoCondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsCurrency;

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
        Servico.CodigoCnae := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString;
        Servico.CodigoTributacaoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL.AsString;

        if Configuracoes.Geral.Provedor = proBetha then
           Servico.Discriminacao := RetornarDescricaoVariosItens
        else
           Servico.Discriminacao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString;

        Servico.CodigoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsString;

        Servico.MunicipioIncidencia := StrToIntDef(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsString, 0);

        if (Configuracoes.Geral.Provedor = proSigISS) then
           begin
              if DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.asString <> '' then
                Servico.MunicipioIncidencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsInteger
              else
                Servico.MunicipioIncidencia := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsInteger;
           end;


        // Informar A Exigibilidade ISS para fintelISS [1/2/3/4/5/6/7]
        Servico.ExigibilidadeISS := StrToExigibilidadeISS(ok, DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsString);
        Servico.NumeroProcesso := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString;
        // Informar para Saatri
        if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor <> proSigISS) then
            Servico.CodigoPais := 1058; // Brasil

     //   if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proGISS)
     //      and (Servico.MunicipioIncidencia = 3143906)   then
     //       Servico.CodigoPais := 0076; // Brasil


        // Provedores que permitem informar mais de 1 serviço:
        if (Configuracoes.Geral.Provedor in [proAgili, proAssessorPublico, proCTA, proCTAConsult, proEloTech, proEquiplano, proFacundo, proFGMaiss,
          profintelISS, proGoverna, proInfisc, proIPM, proISSDSF, proRLZ, proSimple, proSimplISS, proSmarAPD, proWebFisco, proSiat]) or
          ((Configuracoes.Geral.Provedor in [proEL]) and (Configuracoes.Geral.Versao = ve100)) then
        begin
          with Servico.ItemServico.Add do
          begin
            Quantidade := 1;
            ItemListaServico := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString;
            CodServ := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString;
            CodLCServ := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString;
            CodMunPrestacao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsString;
            CodigoCnae := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE.AsString;
            Descricao := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO.AsString;

            // descricao no padrao para impressao da ProBetha
            if Configuracoes.Geral.Provedor = proBetha then
              Descricao := RetornarDescricaoVariosItens;



            SituacaoTributaria := 0;
            if (Configuracoes.Geral.Provedor = proIPM) then
            begin
              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
              begin
                SituacaoTributaria := 1;
                ValorUnitario := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
                ValorTotal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
              end
              else
              begin
                ValorUnitario := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
                ValorTotal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
              end;
            end
            else
            begin
              ValorUnitario := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
              ValorTotal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
            end;

            ValorTributavel := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS.AsCurrency;
            BaseCalculo := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
            ValorDeducoes := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES.AsCurrency;
            xJustDeducao := '';
            DescontoCondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC.AsCurrency;
            DescontoIncondicionado := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND.AsCurrency;

            Aliquota := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
              ValorIssRetido := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency
            else
              ValorISS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString = 'S') then
            begin
              ValorBCPIS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetPIS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency;
              ValorPis := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString = 'S') then
            begin
              ValorBCCOFINS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetCOFINS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency;
              ValorCofins := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString = 'S') then
            begin
              ValorBCINSS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetINSS := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency;
              ValorInss := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString = 'S') then
            begin
              ValorBCCSLL := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetCSLL := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency;
              ValorCsll := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL.AsCurrency;
            end;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString = 'S') then
            begin
              ValorBCRetIRRF := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS.AsCurrency;
              AliqRetIRRF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency;
              ValorIRRF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR.AsCurrency;
            end;
          end;
        end;

        // Provedores que permitem informar mais de 1 serviço:
        if (Configuracoes.Geral.Provedor in [proBetha]) then
        begin
          Servico.ItemServico.Clear;
          InitParametro(vParametros);
          vParametros.pInteger01 := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.asInteger;
          UClassNotaFiscalServico.AbrirQueryListaItens(vParametros);
          DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.first;
          while not DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.eof do
          begin
            with Servico.ItemServico.Add do
            begin
              Quantidade := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_QUANTIDADE.asCurrency;
              ItemListaServico := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_NACIONAL.AsString;
              CodServ := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_NBS.AsString;
              CodLCServ := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_NACIONAL.AsString;
              CodMunPrestacao := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_MUNICIPAL.AsString;
              CodigoCnae := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_CNAE.AsString;
              Descricao := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_DESCRICAO.AsString;

              SituacaoTributaria := 0;
              ValorUnitario := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO.AsCurrency;
              ValorTotal := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL.asCurrency;

              ValorTributavel := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
              BaseCalculo := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
              ValorDeducoes := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO.asCurrency;
              xJustDeducao := '';
              DescontoCondicionado := 0;
              DescontoIncondicionado := 0;

              Aliquota := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_ALIQ_ISS.AsCurrency;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString = 'S') then
                ValorIssRetido := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_ISS.AsCurrency
              else
                ValorISS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_ISS.AsCurrency;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString = 'S') then
              begin
                ValorBCPIS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetPIS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_PIS.AsCurrency;
                ValorPis := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_PIS.AsCurrency / 100;
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString = 'S') then
              begin
                ValorBCCOFINS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetCOFINS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_COFINS.AsCurrency;
                ValorCofins := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_COFINS.AsCurrency / 100;
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString = 'S') then
              begin
                ValorBCINSS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetINSS := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_INSS.AsCurrency;
                ValorInss := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_INSS.AsCurrency / 100;
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString = 'S') then
              begin
                ValorBCCSLL := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetCSLL := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_CSLL.AsCurrency;
                ValorCsll := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_CSLL.AsCurrency / 100
              end;

              if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString = 'S') then
              begin
                ValorBCRetIRRF := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency;
                AliqRetIRRF := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_IR.AsCurrency;
                ValorIRRF := DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR.asCurrency * DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_IR.AsCurrency / 100
              end;
            end;

            DmNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.next;
          end;
        end;


        with Prestador do
        begin
          with IdentificacaoPrestador do
          begin
            CNPJ := TGlobal.GetInstance.EmpCnpj;
            InscricaoMunicipal := TGlobal.GetInstance.EmpInscMunicipal;
            InscricaoEstadual := TGlobal.GetInstance.EmpIe;
            CpfCnpj := TGlobal.GetInstance.EmpCnpj;
          end;
          cUF := UFparaCodigo(TGlobal.GetInstance.EstSigla);
          RazaoSocial := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(TGlobal.GetInstance.EmpRazao_social, True), 0, 60);
          NomeFantasia := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(TGlobal.GetInstance.EmpFantasia, True), 0, 60);
          with Endereco do
          begin
            Endereco := TGlobal.GetInstance.EmpEndereco;
            EnderecoInformado := TnfseSimNaoOpc.snoSim;
            Numero := TGlobal.GetInstance.EmpNumero;
            Complemento := TGlobal.GetInstance.EmpComplemento;
            Bairro := TGlobal.GetInstance.EmpBairro;
            CodigoMunicipio := TGlobal.GetInstance.CidCodigoMunicipio;
            UF := TGlobal.GetInstance.EstSigla;
            CEP := TGlobal.GetInstance.EmpCep;
            CodigoPais := 1058;
            xPais := 'BRASIL';
          end;

          with Contato do
          begin
            Telefone := TGlobal.GetInstance.EmpTelefone;
            Email := TGlobal.GetInstance.EmpEmail;
          end;
        end;

        with Tomador do
        begin
          with IdentificacaoTomador do
          begin
            if (Configuracoes.Geral.Provedor = proSigISS) or (Configuracoes.Geral.Provedor = proGiss) or (Configuracoes.Geral.Provedor = proGinfes) then
             begin
               if  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring = ''  then
                  Tipo := TTipoPessoa.tpPFNaoIdentificada
               else if  length(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring) = 11 then
                   Tipo := TTipoPessoa.tpPF
               else if  (length(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring) = 14)
                   and (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.asinteger = TGlobal.GetInstance.EmpCidade) then
                   Tipo := TTipoPessoa.tpPJdoMunicipio
               else if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.asinteger <> TGlobal.GetInstance.EmpCidade) then
                   Tipo := TTipoPessoa.tpPJforaMunicipio;
             end;
            CpfCnpj := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.AsString;

            if (trim(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString) <> EmptyStr) then
              InscricaoMunicipal := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString;

            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.AsString <> EmptyStr) then
              DocEstrangeiro := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.AsString;
            if (DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString <> EmptyStr) then
              InscricaoEstadual := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString;
          end;
          RazaoSocial := Copy(TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.AsString, True), 0, 60);

          with Endereco do
          begin
            Endereco := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.AsString, False);
            Numero := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.AsString;
            Complemento := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.AsString, False);
            Bairro := TGlobal.GetInstance.SubstituirCaracterEspecial(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.AsString, False);
            CodigoMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO.AsString;
            xMunicipio := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.AsString;
            UF := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF.AsString;
            // se for provedor pronim e o codigo do municipio for 9999999 q vai o codigo do pais se nao for esse codigo
            // tem que ir sem codigo do pais se nao da erro.

            if ((DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor in [proPronim]) and (CodigoMunicipio = '9999999')) or
               ((DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor <> proPronim) and (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor <> proSigISS))
               or (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor in [proGiss]) then
                   CodigoPais := 1058; // Brasil

            xPais := 'BRASIL';
            CEP := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.AsString;
          end;

          with Contato do
          begin
            Telefone := DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.AsString;
            Email := copy(trim(DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_EMAIL_DEST.AsString), 1, 80);
          end;
        end;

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
    UClassNFSeX.FecharQuery;
  except
    on E: Exception do
    begin
      UClassNFSeX.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: ' + E.Message);
    end;
  end;
end;


procedure AtualizarDadosNFe(pIdNotaFiscal, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pCodVerificacao, pID, pCaminhoXML,
  pXMLRPS, pXML, pLink: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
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
    Query.SQL.Add('     NFSE_LINK = :NFSE_LINK,                         ');
    Query.SQL.Add('     NFSE_LOTE = :NFSE_LOTE                          ');
    Query.SQL.Add(' where (NFSE_EMPRESA = :NFSE_EMPRESA) and            ');
    Query.SQL.Add('       (NFSE_NOTAFISCAL = :NFSE_NOTAFISCAL)          ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFSE_CAMINHO_XML').AsString := pCaminhoXML;
    Query.ParamByName('NFSE_CHAVE_ACESSO').AsString := uClassGlobal.LimparEspacoPonto(pChaveAcesso);
    Query.ParamByName('NFSE_XML').AsString := pXML;
    Query.ParamByName('NFSE_LINK').AsString := pLink;
    Query.ParamByName('NFSE_XML_RPS').AsString := pXMLRPS;
    Query.ParamByName('NFSE_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;

    if (pCodRetorno > 0) then
      Query.ParamByName('NFSE_COD_RETORNO').AsInteger := pCodRetorno;

    if (pMsgRetorno <> EmptyStr) then
      Query.ParamByName('NFSE_MSG_RETORNO').AsString := pMsgRetorno;

    if (pID <> EmptyStr) then
      Query.ParamByName('NFSE_ID').AsString := pID;

    if (pProtocolo <> EmptyStr) then
      Query.ParamByName('NFSE_PROTOCOLO_AUT').AsString := pProtocolo;

    if (pCodVerificacao <> EmptyStr) then
      Query.ParamByName('NFSE_COD_VERIFICACAO').AsString := pCodVerificacao;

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

procedure AtualizarDadosCancNFe(pIdNotaFiscal, pCodRetorno, pCodCancelamento: Integer; pMotivo, pMsgRetorno, pXML: string; pDataHora: TDateTime;
  pTransacao: TFDTransaction);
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
    if (pXML <> EmptyStr) then
      Query.SQL.Add('     NFSE_XML = :NFSE_XML,                                 ');
    Query.SQL.Add('     NFSE_USUARIO_CANCEL   = :NFSE_USUARIO_CANCEL         ');
    Query.SQL.Add(' where (NFSE_EMPRESA = :NFSE_EMPRESA) and                  ');
    Query.SQL.Add('       (NFSE_NOTAFISCAL = :NFSE_NOTAFISCAL)                ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFSE_COD_RETORNO').AsInteger := pCodRetorno;
    Query.ParamByName('NFSE_MSG_RETORNO').AsString := pMsgRetorno;
    Query.ParamByName('NFSE_DATA_HORA_CANC').AsDateTime := pDataHora;
    Query.ParamByName('NFSE_COD_CANCELAMENTO').AsInteger := pCodCancelamento;
    Query.ParamByName('NFSE_MOTIVO_CANCELAMENTO').AsString := pMotivo;
    Query.ParamByName('NFSE_USUARIO_CANCEL').AsInteger := TGlobal.GetInstance.UsuId;
    if (pXML <> EmptyStr) then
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
  i: Integer;
  Query: TFDQuery;
begin
  // Gerar as NFes
  DMNFSe.ACBrNFSeX.NotasFiscais.GerarNFSe;
  try
    // Salvar o XML no caminho especificado
    for i := 0 to Pred(DMNFSe.ACBrNFSeX.NotasFiscais.Count) do
    begin
      DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].GravarXML;
      // Atualizar os dados de cada NFe
      UClassNFSeX.AtualizarDadosNFe(StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.NumeroLote, 0), 0, 0,
        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.ChaveAcesso, EmptyStr, EmptyStr, EmptyStr, DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.InfID.ID,
        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NomeArqRps, DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XmlRps, EmptyStr, EmptyStr, 0, pTransacao);
      // Atualizar Status NF
      UClassNFSeX.AtualizarStatusNotaFiscal(StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.NumeroLote, 0), '', 'S', pTransacao);
    end;
  finally
    // Comitar para subir alteração para o bd
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;

end;

procedure ValidarNotaFiscal();
begin
  // DMNFSe.ACBrNFSeX.NotasFiscais.ValidarLote('0', '');
end;

procedure AssinarNotaFiscal();
begin
  // DMNFSe.ACBrNFSeX.NotasFiscais.Assinar(True);
  // DMNFSe.ACBrNFSeX.NotasFiscais.GravarXML();
end;

function GerarLink(pNumero, pCodVerificacao: string): String;
begin
  Result := DMNFSe.ACBrNFSeX.LinkNFSe(pNumero, pCodVerificacao);
end;

function RetornarmodoEnvio(): TmodoEnvio;
var
  ok: Boolean;
begin
  if (TGlobal.GetInstance.EmpnTipoEnvio = EmptyStr) then
  begin
    Result := meAutomatico;
    exit;
  end;

  Result := StrToEnumerado(ok, TGlobal.GetInstance.EmpnTipoEnvio, ['AUT', 'ASS', 'SIN', 'UNI', 'TES'],
    [meAutomatico, meLoteAssincrono, meLoteSincrono, meUnitario, meTeste]);
end;

function TransmitirNotaFiscal(pLote: Integer; pTransacao: TFDTransaction; pImprimir: Boolean = False): String;
var
  i, vLoteRetorno: Integer;
  vMsgErro, vID: string;
  vConfirmada: Boolean;
  vXmlRetorno, vLink, vDescSituacao, vSituacao, vProtocolo, vCodigoVerificacao, vChave: String;
  vNumero, vSerie, vTipo, vNumeroNota: String;
  vErros: TStringList;
  erro: TNFSeEventoCollectionItem;
begin  vMsgErro := EmptyStr;
  try
    DMNFSe.ACBrNFSeX.Emitir(IntToStr(pLote), RetornarmodoEnvio(), pImprimir);
  finally
    if DMNFSe.ACBrNFSeX.WebService.Emite.Erros.Count > 0 then
    begin
      vErros := TStringList.Create;
      try
        for i := 0 to DMNFSe.ACBrNFSeX.WebService.Emite.Erros.Count -1 do
        begin
          erro := DMNFSe.ACBrNFSeX.WebService.Emite.Erros[i];
          vErros.Add('Código  : ' + erro.Codigo);
          vErros.Add('Mensagem: ' + erro.Descricao);
        end;
        raise Exception.Create(vErros.Text);
      finally
        FreeAndnil(vErros);
      end;
    end;

    // Alterado por diego para evitar mais de uma nota qdo repete numero lote (Provedor SPEDGOV)
    //    for i := 0 to Pred(DMNFSe.ACBrNFSeX.NotasFiscais.Count) do
    if (DMNFSe.ACBrNFSeX.NotasFiscais.Count > 0) then
    begin
      if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proSpeedGov) then  //NÃO PODE SER TODOS PROVEDORES
      begin
        if (DMNFSe.ACBrNFSeX.NotasFiscais.Count > 1) then
          raise Exception.Create('O Lote ' + IntToStr(pLote) + ' já foi utilizado, verifique no provedor qual o último lote e altere o ID da Nota Fiscal.');
      end;

      i := 0;
      if ((DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proIPM) and
          (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Versao = ve100)) or
          (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proSigISS) then
      begin

        // Gravar XML
        if (DMNFSe.ACBrNFSeX.WebService.Emite.Sucesso) then
        begin
          try
            vID := UClassNFSeX.RetornarIDXML(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XMLNFSe);
          except
            vID := '';
          end;

          UClassNFSeX.AtualizarDadosNFe(StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.NumeroLote, 0),
                                        StrToIntDef(DMNFSe.ACBrNFSeX.WebService.Emite.Situacao, 0),
                                        StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.NumeroLote, 0),
                                        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.ChaveAcesso,
                                        DMNFSe.ACBrNFSeX.WebService.Emite.DescSituacao,
                                        DMNFSe.ACBrNFSeX.WebService.Emite.Protocolo,
                                        DMNFSe.ACBrNFSeX.WebService.Emite.Protocolo,
                                        vID,
                                        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NomeArq,
                                        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XmlRps,
                                        DMNFSe.ACBrNFSeX.WebService.Emite.XmlRetorno,
                                        DMNFSe.ACBrNFSeX.WebService.Emite.Link,
                                        DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Data, pTransacao);
          UClassNFSeX.AtualizarStatusNotaFiscal(StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.NumeroLote, 0),
                                                DMNFSe.ACBrNFSeX.WebService.Emite.NumeroNota, 'T', pTransacao);
        end
        else
        begin
          if (vMsgErro = EmptyStr) then
            vMsgErro := 'Notas fiscais com erro: ';
          vMsgErro := vMsgErro + sLineBreak + 'RPS: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.IdentificacaoRps.Numero + ' Valor: ' +
            CurrToStr(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.ValoresNfse.ValorLiquidoNfse);
        end;
      end
      else
      begin
        try
          vID := UClassNFSeX.RetornarIDXML(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XMLNFSe);
        except
          vID := '';
        end;

        if (DMNFSe.ACBrNFSeX.WebService.Emite.ModoEnvio = meUnitario) or (DMNFSe.ACBrNFSeX.WebService.Emite.ModoEnvio = meLoteSincrono)  then
        begin
           if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XMLNFSe <> EmptyStr) then
            vXmlRetorno := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XMLNFSe
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.XmlRetorno <> EmptyStr) then
            vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.XmlRetorno
          else
          if (DMNFSe.ACBrNFSeX.WebService.Emite.XmlRetorno <> EmptyStr) then
            vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.Emite.XmlRetorno;

          vNumeroNota := DMNFSe.ACBrNFSeX.WebService.Emite.NumeroNota;
          vLink := DMNFSe.ACBrNFSeX.WebService.Emite.Link;
          vProtocolo := DMNFSe.ACBrNFSeX.WebService.Emite.Protocolo;
          vCodigoVerificacao := DMNFSe.ACBrNFSeX.WebService.Emite.CodigoVerificacao;
          vChave := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.ChaveAcesso;
          vConfirmada := DMNFSe.ACBrNFSeX.WebService.Emite.Sucesso;
          vLoteRetorno := StrToIntDef(DMNFSe.ACBrNFSeX.WebService.Emite.NumeroLote, 0);
        end
        else
        begin
                // se for provedor ABASE pesquisa por RPS pra buscar XML completo
          if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proABase) then
          begin
            vNumero := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.IdentificacaoRps.Numero;
            vSerie := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.IdentificacaoRps.Serie;
            vTipo := TipoRPSToStr(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.IdentificacaoRps.Tipo);
            DMNFSe.ACBrNFSeX.ConsultarNFSePorRPS(vNumero, vSerie, vTipo, '');
            vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.XmlRetorno;
          end;

          // Gravar XML
          DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].GravarXML();

          if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XMLNFSe <> EmptyStr) then
            vXmlRetorno := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XMLNFSe
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.XmlRetorno <> EmptyStr) then
            vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.XmlRetorno
          else
          if (DMNFSe.ACBrNFSeX.WebService.Emite.XmlRetorno <> EmptyStr) then
            vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.Emite.XmlRetorno;


          if (DMNFSe.ACBrNFSeX.WebService.Emite.Link <> EmptyStr) then
            vLink := DMNFSe.ACBrNFSeX.WebService.Emite.Link
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Link <> EmptyStr) then
            vLink := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Link
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Link <> EmptyStr) then
            vLink := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Link;

          if (DMNFSe.ACBrNFSeX.WebService.Emite.Situacao <> EmptyStr) then
            vSituacao := DMNFSe.ACBrNFSeX.WebService.Emite.Situacao
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaSituacao.Situacao <> EmptyStr) then
            vSituacao := DMNFSe.ACBrNFSeX.WebService.ConsultaSituacao.Situacao
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Situacao <> EmptyStr) then
            vSituacao := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Situacao;

          if (DMNFSe.ACBrNFSeX.WebService.Emite.DescSituacao <> EmptyStr) then
            vDescSituacao := DMNFSe.ACBrNFSeX.WebService.Emite.DescSituacao
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaSituacao.Situacao <> EmptyStr) then
            vDescSituacao := DMNFSe.ACBrNFSeX.WebService.ConsultaSituacao.DescSituacao
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.DescSituacao <> EmptyStr) then
            vDescSituacao := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.DescSituacao;

          if (DMNFSe.ACBrNFSeX.WebService.Emite.Protocolo <> EmptyStr) then
            vProtocolo := DMNFSe.ACBrNFSeX.WebService.Emite.Protocolo
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Protocolo <> EmptyStr) then
            vProtocolo := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Protocolo;



          // Nem todos servidores vem o lote em DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.NumeroLote
          vLoteRetorno := StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.NumeroLote, 0);
          if not(vLoteRetorno > 0) then
            vLoteRetorno := StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.NumeroLote, 0);

          vCodigoVerificacao := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.CodigoVerificacao;
          vChave := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.ChaveAcesso;
          vNumeroNota := DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.Numero;

          vConfirmada := False;
          if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].Confirmada) then
          begin
            vConfirmada := True;
          end
          else
          if (DMNFSe.ACBrNFSeX.Provider.ConfigGeral.ConsultaSitLote) and (DMNFSe.ACBrNFSeX.WebService.ConsultaSituacao.Sucesso) then
          begin
            // Alterado diego dia 20/08/2024 Situacao = 1 TRANSMITIDA - 2 CANCELADA - 3 AGUARDANDO
            vConfirmada := DMNFSe.ACBrNFSeX.WebService.ConsultaSituacao.Situacao = '1';
          end
          else
          if (DMNFSe.ACBrNFSeX.Provider.ConfigGeral.ConsultaLote) and (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Sucesso) then
          begin
             vConfirmada := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Situacao = '1';
          end
          else
          begin
            if (vMsgErro = EmptyStr) then
              vMsgErro := 'Notas fiscais com erro: ';
            vMsgErro := vMsgErro + sLineBreak + 'RPS: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.IdentificacaoRps.Numero + ' Valor: ' +
              CurrToStr(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.ValoresNfse.ValorLiquidoNfse);
          end;


        end;



        UClassNFSeX.AtualizarDadosNFe(vLoteRetorno,
                                        StrToIntDef(vSituacao, 0),
                                        vLoteRetorno,
                                        vChave,
                                        vDescSituacao,
                                        vProtocolo,
                                        vCodigoVerificacao,
                                        vID,
                                        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NomeArq,
                                        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XmlRps,
                                        vXmlRetorno,
                                        vLink,
                                        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.dhRecebimento, pTransacao);

        // Atualizar Status NF




        if (vConfirmada) then
        begin
          UClassNFSeX.AtualizarStatusNotaFiscal(vLoteRetorno, vNumeroNota, 'T', pTransacao);
          try
            if (DMNFSe.ACBrNFSeX.NotasFiscais.Count > 1) then
            begin
              DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
              DMNFSe.ACBrNFSeX.NotasFiscais.LoadFromString(vXmlRetorno)
            end;
            DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].ImprimirPDF;
          except
          end;
        end;


      end;
    end;
    // em caso de erro garante que grave no banco os dados que já foram obtidos
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;

    Result := vMsgErro;
  end;
end;

procedure ConfigurarEnvioEmail();
begin
  DMNFSe.ACBrMail.Host := TGlobal.GetInstance.EmpnEmailHost; // 'smtp.gmail.com';
  DMNFSe.ACBrMail.Port := TGlobal.GetInstance.EmpnEmailPorta; // '465';
  DMNFSe.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario; // 'controlenfeparmasoft@gmail.com';
  DMNFSe.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha; // 'PARMA123';
  DMNFSe.ACBrMail.From := TGlobal.GetInstance.EmpnEmailUsuario; // 'controlenfeparmasoft@gmail.com';
  DMNFSe.ACBrMail.SetSSL := (TGlobal.GetInstance.EmpnEmailSSL = 'S'); // True; // SSL - ConexÃ£o Segura
  DMNFSe.ACBrMail.SetTLS := (TGlobal.GetInstance.EmpnEmailTSL = 'S'); // True; // Auto TLS
  DMNFSe.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S'); // False; //Pede confirmaÃ§Ã£o de leitura do email
  DMNFSe.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S'); // False;           //Aguarda Envio do Email(nÃ£o usa thread)
  DMNFSe.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
  // 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  DMNFSe.ACBrMail.Subject := TGlobal.GetInstance.EmpnEmailAssunto;
  // 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
end;

procedure EnviarEmailNFe(pTransacao: TFDTransaction; pDestinatario: String = '');
// Se não informar o Destinatário mando pro que estiver no cadastro do cliente
var
  CC: TStringList;
  vAnexos: TStringList;
  vMensagem: TStringList;
  vAssunto: string;
  vBuscarDestinatarios: Boolean;
  i: Integer;
begin
  CC := TStringList.Create;
  vAnexos := TStringList.Create;
  vMensagem := TStringList.Create;
  vBuscarDestinatarios := (pDestinatario = EmptyStr);
  UClassNFSeX.ConfigurarEnvioEmail;
  try
    try
      for i := 0 to Pred(DMNFSe.ACBrNFSeX.NotasFiscais.Count) do
      begin
        if (vBuscarDestinatarios) then
        begin
          pDestinatario := UClassNFSeX.RetornarEmailDestinatario(StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.NumeroLote, 0));
          if (pDestinatario = EmptyStr) then
            continue;
        end;
        vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Serviço emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
        vMensagem.Add('Número: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.Numero);

        DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].EnviarEmail(pDestinatario, TGlobal.GetInstance.EmpnEmailAssunto
          // 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
          , vMensagem, True // Enviar PDF junto
          , CC // Lista com emails que serão enviado cópias - TStrings
          , nil); // Anexos

        // Atualizar Envio email
        UClassNFSeX.AtualizarEnvioEmailNotaFiscal(StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.NumeroLote, 0), pDestinatario, pTransacao);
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

// procedure EnviarEmailNFe(pDestinatario: String);
// var
// CC: TStringList;
// vAnexos: TStringList;
// vMensagem: TStringList;
// vAssunto: string;
// i: Integer;
// begin
// CC := TstringList.Create;
// vAnexos := TstringList.Create;
// vMensagem := TstringList.Create;
// try
// try
// vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
// vMensagem.Add('Série: ' + DMNFe.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
// vMensagem.Add('Número: ' + DMNFe.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);
//
// DMNFe.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
// DMNFe.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
// DMNFe.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
// DMNFe.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
// DMNFe.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
// DMNFe.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
// DMNFe.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
// DMNFe.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
// DMNFe.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
// DMNFe.ACBrMail.FromName := TGlobal.GetInstance.EmpnEmailAssunto;                     //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
//
// for i := 0 to Pred(DMNFSe.ACBrNFSeX.NotasFiscais.Count) do
// begin
// try
// DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].EnviarEmail(pDestinatario
// , TGlobal.GetInstance.EmpnEmailAssunto //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
// , vMensagem
// , True //Enviar PDF junto
// , CC //Lista com emails que serão enviado cópias - TStrings
// , nil ); // Anexos
//
// // Atualizar Envio email
/// /         UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal('E');
// except
//
// end;
// end;
// except
// on E: Exception do
// begin
// raise Exception.Create(E.Message);
// end;
// end;
// finally
// CC.Free;
// vMensagem.Free;
// vAnexos.Free;
// end;
// end;

procedure AtualizarDadosCartaCorrecao(pIdNotaFiscal, pSeq: Integer; pProtocolo, pCaminhoXML, pXML: string; pDataHora: TDateTime;
  pTransacao: TFDTransaction);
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
    Query.ParamByName('NFE_CAMINHO_XML_CCE').AsString := pCaminhoXML;
    Query.ParamByName('NFE_DATA_HORA_CCE').AsDateTime := pDataHora;
    Query.ParamByName('NFE_PROTOCOLO_CCE').AsString := pProtocolo;
    Query.ParamByName('NFE_SEQUENCIA_CCE').AsInteger := pSeq;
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
  // if (pXML = EmptyStr)  then
  // raise Exception.Create('Caminho do XML está vazio');
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.AguardarConsultaRet := 20000;
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.TimeOut := 20000;
  //
  // DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
  // DMNFSe.ACBrNFSeX.EventoNFe.Evento.Clear;
  // UClassNFe.CarregarComponenteNFeComXML(pXML);
  //
  // DMNFSe.ACBrNFSeX.EventoNFe.idLote := 1;
  // with DMNFSe.ACBrNFSeX.EventoNFe.Evento.Add do
  // begin
  // infEvento.CNPJ   := TGlobal.GetInstance.EmpCnpj;
  // infEvento.dhEvento := getNow;
  // infEvento.tpEvento := teCCe;
  // infEvento.nSeqEvento := pSeq;
  // infEvento.detEvento.xCorrecao := pCorrecao;
  // end;
  // try
  // if (DMNFSe.ACBrNFSeX.EnviarEvento(1)) then
  // begin
  //
  // if not(DMNFSe.ACBrNFSeX.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat in [135, 136]) then
  // begin
  // raise Exception.Create('Ocorreu o seguinte erro ao enviar a carta de correção:'  + sLineBreak +
  // 'Código: ' + IntToStr(DMNFSe.ACBrNFSeX.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat) + sLineBreak +
  // 'Descrição: ' + DMNFSe.ACBrNFSeX.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.xMotivo);
  // end;
  // // Salvar Retornos
  //
  // UClassNFe.AtualizarDadosCartaCorrecao(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFe.Ide.cNF,
  // pSeq,
  // DMNFSe.ACBrNFSeX.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt,
  // DMNFSe.ACBrNFSeX.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.NomeArquivo,
  // DMNFSe.ACBrNFSeX.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML,
  // DMNFSe.ACBrNFSeX.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento,
  // pTransacao);
  // // Salvar PDF
  // DMNFSe.ACBrNFSeX.ImprimirEventoPDF;
  // end;
  // finally
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.AguardarConsultaRet := 5000;
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.TimeOut := 5000;
  // // Comitar para subir alteração para o bd
  // DMNFSe.ACBrNFSeX.EventoNFe.Evento.Clear;
  // DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
  // if (pTransacao.Active) then
  // pTransacao.CommitRetaining;
  // end;
end;

procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
begin
  // // inutiliza na Sefaz
  // try
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.AguardarConsultaRet := 20000;
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.TimeOut := 20000;
  // DMNFSe.ACBrNFSeX.WebServices.Inutiliza(TGlobal.GetInstance.EmpCnpj,
  // pJustificativa,
  // pAno,
  // StrToInt(pModelo),
  // pSerie,
  // pNrInicial,
  // pNrFinal);
  // finally
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.AguardarConsultaRet := 5000;
  // DMNFSe.ACBrNFSeX.Configuracoes.WebServices.TimeOut := 5000;
  // end;
end;

procedure ImprimirInutilizacao(pXML: String);
begin
  // if not(DMNFSe.ACBrNFSeX.InutNFe.LerXMLFromString(pXML)) then
  // raise Exception.Create('Não foi possível carregar XML de inutilização - VERIFIQUE');
  // DMNFSe.ACBrNFSeX.ImprimirInutilizacao;
end;

procedure CarregarComponenteNFeComXML(pXML: string; pTipoImpressao: string = 'NORMAL');
begin
  ConfigurarComponenteNFSE(pTipoImpressao);
  if not(DMNFSe.ACBrNFSeX.NotasFiscais.LoadFromString(pXML)) then
    raise Exception.Create('Não foi possível Carregar XML. ' + sLineBreak);
end;

procedure ConfigurarEnvioEmailRelatorios(pCliente: Integer = 0);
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
  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Active) then
    DMNFSe.ACBrNFSeXDANFSeFR.Cancelada := (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C');

    DMNFSe.ACBrNFSeX.NotasFiscais.Imprimir;
    DMNFSe.ACBrNFSeX.NotasFiscais.ImprimirPDF;

  // try
  // if not(DMNFSe.ACBrNFSeX.NotasFiscais.Count > 0) then
  // begin
  // raise Exception.Create('Não existe NFe à ser impressa - VERIFIQUE');
  // end;

  // if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString <> EmptyStr) then
  // vArquivoXml := Trim(TGlobal.GetInstance.EmpnCaminhoNFe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString)
  // else
  // if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Active) then
  // DMNotaFiscalEmitida.ACBrNFeDANFEFast.NFeCancelada := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'C');
  //
  //
  // DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeCampoFatura := ((ObjNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1));
  //
  // DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  // DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromFile(Trim(pCaminhoXML));
  // if DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.tpEmis = teDPEC then
  // begin
  // //    DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.NFeChave := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID;
  // //    DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.Executar;
  // //    DMNotaFiscalEmitida.ACBrNFeNota.DANFE.ProtocoloNFe := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.nRegDPEC +' '+ DateTimeToStr(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.ConsultaDPEC.dhRegDPEC);
  // end;
  // DMNFSe.ACBrNFSeX.NotasFiscais.Imprimir;
  // except
  // on E: Exception do
  // begin
  // UClassNFe.FecharQuery;
  // raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
  // end;
  // end;

end;

procedure AbrirDanfePDF(pCaminho: string);
var
  Pdir: PChar;
begin
  GetMem(Pdir, 256);
  StrPCopy(Pdir, pCaminho);
  ShellExecute(0, nil, PChar(pCaminho), nil, Pdir, SW_SHOWMAXIMIZED);
  FreeMem(Pdir, 256);
end;

procedure PreVisualizarDANFE(pIdNota: Integer; pTransacao: TFDTransaction; pPDF: Boolean = True; pTipoImpressao: string = 'NORMAL');
var
  vCaminhoPDF: string;
begin
  try
    DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
    UClassNFSeX.PreencherDadosNFSe(pIdNota, pTransacao);
    DMNFSe.ACBrNFSeX.NotasFiscais.GerarNFSe;

    if (pPDF) then
    begin
      DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].GravarXML();
      DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].ImprimirPDF;
      vCaminhoPDF := DMNFSe.ACBrNFSeXDANFSeFR.PathPDF + TGlobal.GetInstance.RemovePalavra
        (ExtractFileName(UpperCase(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NomeArq)), '-NFSE.XML') + '-NFSE.PDF';

      if (pTipoImpressao = 'NORMAL') then
        UClassNFSeX.AbrirDanfePDF(vCaminhoPDF);
    end
    else
      DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].Imprimir;
  except
    on E: Exception do
    begin
      UClassNFSeX.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal Serviço: ' + E.Message);
    end;
  end;
end;

function TipoRPSToStr(const t: TTipoRPS): string;
begin
  Result := EnumeradoToStr(t, ['1', '2', '3', '0'], [trRPS, trNFConjugada, trCupom, trNone]);
end;

function ConsultarNFSePornumero(pNumero, pSerie, pLote: String): string;
var
  vNumero, vXmlRetorno: String;
  vQtdePreencher: Integer;
  InfConsultaNFSe: TInfConsultaNFSe;
begin

  DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
  case DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor of
    proISSCampinas,
    proISSDSF,
    proSiat:
      begin
        InfConsultaNFSe := TInfConsultaNFSe.Create;

        try
          with InfConsultaNFSe do
          begin
            tpConsulta := tcPorNumero;

            NumeroIniNFSe := pNumero;
            NumeroLote := pLote;
//            DataInicial :=  StrToDateDef(xDataIni, 0);
//            DataFinal := StrToDateDef(xDataFin, 0);
            Pagina := 1;
          end;

          DMNFSe.ACBrNFSeX.ConsultarNFSeGenerico(InfConsultaNFSe);
        finally
          InfConsultaNFSe.Free;
        end;
      end;
{
    proFGMaiss,
    proPriMax,
    proWebFisco:
      begin
        InfConsultaNFSe := TInfConsultaNFSe.Create;

        try
          with InfConsultaNFSe do
          begin
            tpConsulta := tcPorNumero;

            NumeroIniNFSe := NumeroNFSe;
          end;

          ACBrNFSeX1.ConsultarNFSeGenerico(InfConsultaNFSe);
        finally
          InfConsultaNFSe.Free;
        end;
      end;
}
    proAssessorPublico:
      begin
        InfConsultaNFSe := TInfConsultaNFSe.Create;

        try
          with InfConsultaNFSe do
          begin
            tpConsulta := tcPorNumero;

            NumeroIniNFSe := pNumero;
            NumeroLote := pLote;
            Pagina := 1;
          end;

          DMNFSe.ACBrNFSeX.ConsultarNFSeGenerico(InfConsultaNFSe);
        finally
          InfConsultaNFSe.Free;
        end;
      end;

    proIPM:
      begin
        InfConsultaNFSe := TInfConsultaNFSe.Create;

        try
          with InfConsultaNFSe do
          begin
            tpConsulta := tcPorNumero;

            NumeroIniNFSe := pNumero;
            SerieNFSe := pSerie;
            CadEconomico := TGlobal.getinstance.EmpInscMunicipal;
          end;

          DMNFSe.ACBrNFSeX.ConsultarNFSeGenerico(InfConsultaNFSe);
        finally
          InfConsultaNFSe.Free;
        end;
      end;

    proSiappa:
      begin
        InfConsultaNFSe := TInfConsultaNFSe.Create;

        try
          with InfConsultaNFSe do
          begin
            tpConsulta := tcPorNumero;

//            NumeroIniNFSe := NumeroNFSe;
//            DataInicial := StrToDateDef('01/' + xDataIni, 0);
//            CodServ := xCodServ;
//            CodVerificacao := xCodVerif;
          end;

          DMNFSe.ACBrNFSeX.ConsultarNFSeGenerico(InfConsultaNFSe);
        finally
          InfConsultaNFSe.Free;
        end;
      end;
  else
    DMNFSe.ACBrNFSeX.ConsultarNFSeporNumero(pNumero);
  end;

  if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe <> EmptyStr) then
    vXmlRetorno := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe
  else
    vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.XmlRetorno;


  Result := vXmlRetorno;
end;

function ConsultarNFSePorRPS(pXML, pCodVerificacao: String): string;
var
  vNumero, vSerie, vTipo, vXmlRetorno: String;
  vQtdePreencher: Integer;
  InfConsultaNFSe: TInfConsultaNFSe;
begin
  DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
  DMNFSe.ACBrNFSeX.NotasFiscais.LoadFromString(pXML);

  if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proIPM) then
  begin
    DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
    InfConsultaNFSe := TInfConsultaNFSe.Create;
    try
      with InfConsultaNFSe do
      begin
        tpConsulta := tcPorCodigoVerificacao;
        CodVerificacao := pCodVerificacao;
      end;

      DMNFSe.ACBrNFSeX.ConsultarNFSeGenerico(InfConsultaNFSe);

      vNumero := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.Situacao;
      Result := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.XmlRetorno;
    finally
      InfConsultaNFSe.Free;
    end;
  end
  else
  begin
    if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proFuturize) then
    begin
      vQtdePreencher := 15 - Length(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Serie);
      vNumero := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Serie + TGlobal.GetInstance.PreencherEspacoEsquerda
        (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Numero, '0', vQtdePreencher);
    end
    else if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proBetha) then
      vNumero := TGlobal.GetInstance.RetornaNumerosString(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.InfID.ID)
    else
      vNumero := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Numero;
    vSerie := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Serie;
    vTipo := TipoRPSToStr(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Tipo);

    DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
    DMNFSe.ACBrNFSeX.ConsultarNFSePorRPS(vNumero, vSerie, vTipo, pCodVerificacao);

    vNumero := DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Situacao;

    if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe <> EmptyStr) then
      vXmlRetorno := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe
    else
      vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.XmlRetorno;


    Result := vXmlRetorno;
  end;
end;

function ConsultarNFSePorLote(pProtocolo, pLote: String): string;
var
  vXmlRetorno: string;
begin
  DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
  if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proABase) then
    DMNFSe.ACBrNFSeX.ConsultarLoteRps(pProtocolo, '')
  else
    DMNFSe.ACBrNFSeX.ConsultarLoteRps(pProtocolo, pLote);

  if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe <> EmptyStr) then
    vXmlRetorno := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].XMLNFSe
  else
    vXmlRetorno := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.XmlRetorno;


  Result := vXmlRetorno;
end;

procedure CancelarNFSe(pIdNota: Integer; pXML, pCodCancelamento, pMotivo: String; pTransacao: TFDTransaction; pNrNota: String = '';
  pSerie: String = '');
var
  InfCancelamento: TInfCancelamento;
begin
  try
    InfCancelamento := TInfCancelamento.Create;
    try
      with InfCancelamento do
      begin
        if (pXML <> EmptyStr) then
        begin
          DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
          UClassNFSeX.CarregarComponenteNFeComXML(pXML);
          NumeroNFSe := iif(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero <> EmptyStr,
            DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero, pNrNota);
          SerieNFSe := iif(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Serie <> EmptyStr,
            DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Serie, pSerie);

          ChaveNFSe := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.ChaveAcesso;
          CodCancelamento := pCodCancelamento;
          MotCancelamento := pMotivo;
          NumeroLote := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.NumeroLote;
          NumeroRps := StrToIntDef(DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Numero, 0);
          SerieRps := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.IdentificacaoRps.Serie;
          ValorNFSe := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.ValoresNfse.ValorLiquidoNfse;
          CodVerificacao := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.CodigoVerificacao;
          Email := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Tomador.Contato.Email;
        end
        else
        begin
          NumeroNFSe := pNrNota;
          SerieNFSe := pSerie;
          CodCancelamento := pCodCancelamento;
          MotCancelamento := pMotivo;

        end;
      end;

      DMNFSe.ACBrNFSeX.CancelarNFSe(InfCancelamento);
    finally
      InfCancelamento.Free;
    end;

    if (DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.Sucesso) then
    begin
      UClassNFSeX.AtualizarDadosCancNFe(pIdNota, StrToIntDef(DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.RetCancelamento.Situacao, 0),
        StrToIntDef(pCodCancelamento, 0), pMotivo, DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.RetCancelamento.MsgCanc, '',
        DMNFSe.ACBrNFSeX.WebService.CancelaNFSe.RetCancelamento.DataHora, pTransacao);

      // Atualiza Status
      UClassNFSeX.AtualizarStatusNotaFiscal(pIdNota, '', 'C', pTransacao);
    end;

  finally
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;
end;

procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
begin
  ACBrUtil.WriteToTXT(PathWithDelim(ExtractFileDir(application.ExeName)) + 'temp.xml', ACBrUtil.ConverteXMLtoUTF8(RetWS), False, False);
  MyWebBrowser.Navigate(PathWithDelim(ExtractFileDir(application.ExeName)) + 'temp.xml');
end;

procedure ImprimiEvento(pXMLNF, pXMLEvento: string);
begin
  // DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
  // UClassNFe.CarregarComponenteNFeComXML(pXMLNF);
  //
  // DMNFSe.ACBrNFSeX.EventoNFe.Evento.Clear;
  // DMNFSe.ACBrNFSeX.EventoNFe.LerXMLFromString(pXMLEvento);
  //
  // DMNFSe.ACBrNFSeX.ImprimirEvento;
end;

function ProximoLoteNFe(): Integer;
var
  Query: TFDQuery;
  vNumeroLote: Integer;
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

    Result := vNumeroLote;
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
  ID: String;
begin
  ID := EmptyStr;
  vXMLDoc := TXMLDocument.Create(nil);
  Try
    // abre o XML
    vXMLDoc.LoadFromXML(pXML);

    LNode := vXMLDoc.DocumentElement.ChildNodes.FindNode('Nfse');
    // Le os dados contido nó principal
    LNodeElement := LNode.ChildNodes.Get(0);
    try
      ID := LNodeElement.Attributes['Id'];
    except
    end;

    Result := ID;
  finally
  end;
end;

function RetornarDescricaoVariosItens: string;
var
Descricao: String;
ParametroAbertura: TParametro;
begin
  InitParametro(ParametroAbertura);
  ParametroAbertura.pInteger01 :=  DMNFSe.fdqryTB_NOTA_FISCAL_SERVICONS_ID.asInteger;
  UClassNotaFiscalServico.AbrirQueryListaItens(ParametroAbertura);
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.first;
  Descricao := '';
  while not DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.eof do
  begin
      Descricao :=  Descricao + '[[Descricao='+DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_DESCRICAO.AsString+
        '][ITEMSERVICO='+DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_MUNICIPAL.AsString+
        '][Aliquota='+StringReplace(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_ISS.AsString, ',', '.', [rfreplaceall]) +
        '][Quantidade='+StringReplace(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_QUANTIDADE.AsString, ',', '.', [rfreplaceall])+
        '][ValorUnitario='+StringReplace(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO.AsString, ',', '.', [rfreplaceall])+
         iif(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO.AsCurrency > 0,
        '][Deducoes='+ StringReplace(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO.AsString, ',', '.', [rfreplaceall]) +']]', ']]');

        DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.next;
  end;

  UClassNotaFiscalServico.FecharQueryListaItens;
  Result := '{' + Descricao + '}';
end;



end.
