unit UClassGTIN;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Spin, Buttons, ComCtrls, OleCtrls, SHDocVw,
  ShellAPI, XMLIntf, XMLDoc, zlib, ACBrBase, ACBrDFe, ACBrGTIN, ACBrDFeSSL,
  pcnConversao, blcksock, ACBrGTINConversao;

  function ConfigurarComponenteGTIN(): Boolean;
  function ConsultarGetin(pGTIN: string): Boolean;

implementation

uses
  UDMGTIN, UClassGlobal;

function ConfigurarComponenteGTIN(): Boolean;
var
  PathMensal: string;
  Ok: Boolean;
begin
  with DMGTIN.ACBrGTIN do
  begin
    Configuracoes.Certificados.ArquivoPFX := TGlobal.GetInstance.EmpnCertificadoCaminho;
    Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;

    SSL.DescarregarCertificado;

    with Configuracoes.Geral do
    begin

      SSLLib        := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib);
      SSLCryptLib   := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib);
      SSLHttpLib    := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib);
      SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib);

      Salvar           := True;
      ExibirErroSchema := False;
      VersaoDF         := ve100;
    end;

    with Configuracoes.WebServices do
    begin
      UF         := TGlobal.GetInstance.EmpnWsUf;;
      Ambiente   := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));
      Visualizar := False;
      Salvar     := True;

      ProxyHost  := TGlobal.GetInstance.EmpnWsProxyHost;
      ProxyPort  := TGlobal.GetInstance.EmpnWsProxyPorta;
      ProxyUser  := TGlobal.GetInstance.EmpnWsProxyUsuario;
      ProxyPass  := TGlobal.GetInstance.EmpnWsProxySenha;

      TimeOut    := TGlobal.GetInstance.EmpnCertificadoTimeOut;
    end;

    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
      SSL.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
      SSL.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
      SSL.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
      SSL.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
      SSL.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
      SSL.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
      SSL.SSLType := LT_TLSv1_2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_3')) then
      SSL.SSLType := LT_TLSv1_3;
//    SSL.SSLType := TSSLType(cbSSLType.ItemIndex);

    with Configuracoes.Arquivos do
    begin
      Salvar           := False;
      AdicionarLiteral := False;
      PathSchemas      := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\GTIN';
      PathGTIN         := TGlobal.GetInstance.EmpnGeralArquivosResposta+'\XML\LOG';
      PathMensal       := GetPathGTIN(0);
      PathSalvar       := PathMensal;
    end;
  end;
end;

function ConsultarGetin(pGTIN: string): Boolean;
begin
  DMGTIN.ACBrGTIN.Consultar(pGTIN);
  Result := not(DMGTIN.ACBrGTIN.WebServices.Consulta.tpGTIN = 0)
end;

end.
