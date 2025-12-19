unit UClassGTIN;

interface


uses UDMGTIN, UClassGlobal, sysutils, ACBrDFeSSL, ACBRGTINConversao, pcnConversao, blcksock;

type
  TGTIN = class
  private
    FStat: Integer;
    FDtHrResposta: TDateTime;
    FMotivo: String;
    FTipoGtin: Integer;
    FDescricaoProduto: String;
    FNCM: String;
    FCEST: String;
    FEncontrou: Boolean;

  published
    property Stat          : Integer   read FStat         write FStat;
    property DtHrResposta  : TDateTime read FDtHrResposta write FDtHrResposta;
    property Motivo        : string    read FMotivo       write FMotivo;
    property TipoGtin      : Integer   read FTipoGtin     write FTipoGtin;
    property DescricaoProduto: string  read FDescricaoProduto    write FDescricaoProduto;
    property NCM           : string    read FNCM          write FNCM;
    property CEST          : string    read FCEST         write FCEST;
    property Encontrou     : Boolean   read FEncontrou    write FEncontrou;
  public

    function ConfigurarGTIN(): Boolean;
    procedure ConsultarGTIN(pCogigo: String);
  end;

implementation

{ TGTIN }


function TGTIN.ConfigurarGTIN: Boolean;
var
  ok: Boolean;
begin
   Result := False;
  try
    if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosResposta)) then
      raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

    // Repassa Dados para componente AcBrNFe
    DMGTIN.ACBrGTIN.Configuracoes.Certificados.ArquivoPFX  := TGlobal.GetInstance.EmpnCertificadoCaminho;
    DMGTIN.ACBrGTIN.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    DMGTIN.ACBrGTIN.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;
    DMGTIN.ACBrGTIN.Configuracoes.Certificados.VerificarValidade := True;

    // Versão Nota Fiscal
    if (TGlobal.GetInstance.EmpnCertificadoSSLLib > -1) then
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLLib := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib)
    else
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLLib := libCustom;

    if (TGlobal.GetInstance.EmpnCertificadoSSLCryptLib > -1) then
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLCryptLib := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib)
    else
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLCryptLib := cryWinCrypt;

    if (TGlobal.GetInstance.EmpnCertificadoSSLHttpLib > -1) then
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLHttpLib := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib)
    else
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLHttpLib := httpWinHttp;

    if (TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib > -1) then
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib)
    else
      DMGTIN.ACBrGTIN.Configuracoes.Geral.SSLXmlSignLib := xsMsXml;


    DMGTIN.ACBrGTIN.Configuracoes.Geral.VersaoDF            := ve100;

    DMGTIN.ACBrGTIN.Configuracoes.Geral.FormaEmissao          := teNormal;
    DMGTIN.ACBrGTIN.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarResposta = 'S');


    DMGTIN.ACBrGTIN.Configuracoes.Geral.ValidarDigest := False;
    DMGTIN.ACBrGTIN.Configuracoes.Geral.ExibirErroSchema      := True;
    DMGTIN.ACBrGTIN.Configuracoes.RespTec.IdCSRT                 := TGLobal.GetInstance.EmrtIdCSRT;
    DMGTIN.ACBrGTIN.Configuracoes.RespTec.CSRT                   := Trim(TGLobal.GetInstance.EmrtCSRT);

    // WebServices
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

    DMGTIN.ACBrGTIN.Configuracoes.WebServices.Visualizar     := False;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.Salvar         := True;

    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_TLSv1_2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_3')) then
      DMGTIN.ACBrGTIN.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

    with DMGTIN.ACBrGTIN.Configuracoes.Arquivos do
    begin
      Salvar             := True;
      SepararPorMes      := True;
      AdicionarLiteral   := False;
      SepararPorCNPJ     := False;
      SepararPorModelo   := True;
      PathSalvar         := TGlobal.GetInstance.EmpnCaminhoLOG + '\GTIN';
      PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\GTIN';
      DownloadDFe.PathDownload  := TGlobal.GetInstance.EmpnCaminhoXMLRecebido;
    end;

    DMGTIN.ACBrGTIN.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.AguardarConsultaRet := 1000;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.IntervaloTentativas := 1000;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.Tentativas          := 5;
    DMGTIN.ACBrGTIN.Configuracoes.WebServices.TimeOut := 5000;

    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;


procedure TGTIN.ConsultarGTIN(pCogigo: String);
begin
  if (DMGTIN.ACBrGTIN.Consultar(pCogigo)) then
  begin
    Self.FStat     := DMGTIN.ACBrGTIN.WebServices.Consulta.cStat;
    Self.FDtHrResposta := DMGTIN.ACBrGTIN.WebServices.Consulta.dhResp;
    Self.FMotivo   := DMGTIN.ACBrGTIN.WebServices.Consulta.xMotivo;
    Self.FTipoGtin := DMGTIN.ACBrGTIN.WebServices.Consulta.tpGTIN;
    Self.FDescricaoProduto := DMGTIN.ACBrGTIN.WebServices.Consulta.xProd;
    Self.FNCM      := DMGTIN.ACBrGTIN.WebServices.Consulta.NCM;
    Self.FCEST     := DMGTIN.ACBrGTIN.WebServices.Consulta.CEST;

    Self.Encontrou := ((Self.FStat = 9490) or (Self.FStat = 9496)) ;

  end
  else
    Self.Encontrou := False;
end;

end.
