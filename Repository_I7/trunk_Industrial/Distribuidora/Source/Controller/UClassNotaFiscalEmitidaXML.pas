unit UClassNotaFiscalEmitidaXML;

interface

uses UClassGlobal, UDMNotaFiscalEmitida, UClassCliente, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, ACBrNFe, blcksock,
     ACBrNFeDANFEClass, ACBrNFeConfiguracoes, pcnAuxiliar, ACBrValidador, System.StrUtils,
     XMLIntf, XMLDoc, ACBrNFe.Classes, pcnConversao, UClassFornecedor, pcnConversaoNFe,
     UClassNaturezaOperacao, UClassTransportador, System.Classes, ACBrMail, UClassNCMGrupo,
     UClassProduto, UClassFormaPagto, ACBrUtil, Vcl.Dialogs, Forms, SHDocVw,
     UAvisoCertificado, ULoadingNFe, System.IniFiles, ACBrPosPrinter, ACBrBAL, Vcl.Controls,
     ACBrDFeConfiguracoes, ACBrDFeSSL;

     procedure AtualizasStatusTodasNotas(pDispararErro: Boolean = True; pIdNota: integer = 0);
     function ConfigurarComponenteNFE(pTipo: string): Boolean;
     procedure ConsultarSituacaoXMLSefaz(pChave: string = '');
     procedure AtualizarDadosNFe(vChaveConsulta: string = '');
     procedure CarregarComponenteNFe(pTipo: string);
     procedure AtualizarDadosNFCeSEFAZ(pChave, pProtocolo: string; pIdNFCe, pCNF: Integer);

implementation

uses UClassRecebimento, UClassChequeRecebido, ShellApi, UClassAuditoria,
  UClassCFOP, UClassNCM, UClassCidade, UDMNFCe, UFrmNFCeLiberaAcao, UFrmProdutoNaoCadastrado, UDMCidade,
  UClassMovimentoCaixa, UClassTabelaPreco, UDMOrcamento, UClassOrcamento, UClassVendedor, UClassIntermediador, UClassNotaFiscalEmitida, UManNotaFiscalEmitida;


procedure AtualizasStatusTodasNotas(pDispararErro: Boolean = True; pIdNota: integer = 0);
var
  vAberturaNota: TParametro;
  vFiltro, vMotivo, vMsgErroCancelarOFF, pArq, vTeste, vXML, wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo, vChaveErro, vReciboErro: string;
  vRegistro, wsStat, vQtde: Integer;
  ok, vNotaPreenchida, vNFCeConfig, vNFeConfig: Boolean;
  wsDataRecebimento, wsDataCancelamento: TDateTime;
begin
  vQtde := 0;

  // Gravar e garantir que notas fiscais não estão em edição
  if (pIdNota = 0) then
  begin
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Post;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  end
  else
  begin
    UClassNotaFiscalEmitida.AbrirQueryListaAtualizarXML(pIdNota);
  end;

  try
    vMsgErroCancelarOFF := EmptyStr;
    vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.DisableControls;

    if (pIdNota = 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := False;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter   := '(nf_selecionado = ''S'') and (nf_status <> ''C'')';
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := True;
    end;

    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
    begin
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Atualizando situação notas pendentes', 'T')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando situação notas pendentes');

      // Preencher NF-e
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Eof) do
      begin
        vQtde := vQtde + 1;
        //Tela de Aguarde
        FrmLoadingNFe.lblAguarde.Caption := 'Aguarde... ' +
                                            IntToStr(vQtde) +
                                            ' de ' +
                                            IntToStr(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount);
        FrmLoadingNFe.lblAguarde.Refresh;

        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          if not(vNFCeConfig) then
            vNFCeConfig := UClassNotaFiscalEmitidaXML.ConfigurarComponenteNFE('NFCE')
        end
        else
        begin
          if not(vNFeConfig) then
            vNFeConfig := UClassNotaFiscalEmitidaXML.ConfigurarComponenteNFE('NFE');
        end;

        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
        FrmLoadingNFe.mmoResposta.Lines.Add('Consultando Nota Fiscal... Código: ' +
                                            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsString +
                                            ' Número: ' +
                                            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString);

        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C') and
           (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO.AsInteger <> 101)
        then
        begin
          vAberturaNota.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;

          UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNota);

          if (pIdNota = 0) then
            UclassNotaFiscalEmitida.AtualizarStatusNotaFiscal('V');

          vChaveErro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString;

          try
            if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO.AsString = '539') then
            begin
              vChaveErro := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[chNFe:', DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_MSG_RETORNO.AsString);
              UClassNotaFiscalEmitidaXML.ConsultarSituacaoXMLSefaz(vChaveErro);
            end
            else
              UClassNotaFiscalEmitidaXML.ConsultarSituacaoXMLSefaz(vChaveErro);
          except

          end;

          if not(pIdNota = 0) then
          begin
            frmManNotaFiscalEmitida.btnGerarClick(nil);
            frmManNotaFiscalEmitida.btnConsultarNFeClick(nil);
          end;

          try
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
            begin
              // Grava Chave NFe
              wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
              wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
              wsChaveAcesso := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].chDFe;

              if not(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt = EmptyStr) then
                wsProtocolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt
              else
                wsProtocolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;
              wsDataRecebimento  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].dhRecbto;
            end
            else
            begin
              wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat;
              wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo;
              wsProtocolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;
              wsDataRecebimento  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.dhRecbto;
              wsChaveAcesso := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave;
            end;
          except

          end;

          FrmLoadingNFe.mmoResposta.Lines.Add(IntToStr(vQtde) +
                                              ' - ' +
                                              'Retorno: ' +
                                              DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat.ToString +
                                              ' - ' +
                                              wsMotivo);


          if (wsStat = 100) then
          begin
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString <> Trim(wsChaveAcesso)) then
            begin
              UClassNotaFiscalEmitidaXML.AtualizarDadosNFCeSEFAZ(Trim(wsChaveAcesso),
                                                                 Trim(wsProtocolo),
                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger,
                                                                 StrToIntDef(Copy(Trim(wsChaveAcesso), 36, 8), 0));
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Refresh;


              // Preencher NF-e
              vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

              if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
                Sleep(2000);

              // Gerar NF-e
              UClassNotaFiscalEmitida.GerarNotaFiscal();

              try
                UClassNotaFiscalEmitidaXML.ConsultarSituacaoXMLSefaz();
              except

              end;

              UClassNotaFiscalEmitidaXML.AtualizarDadosNFe();
            end
            else
              UClassNotaFiscalEmitidaXML.AtualizarDadosNFe();
          end;

          UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
        end;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
      end;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.EnableControls;

    if not(pIdNota = 0) then
      UClassNotaFiscalEmitida.FecharQueryListaAtualizarXML;

    Application.ProcessMessages;

    if Assigned(FrmLoadingNFe) then
      FreeAndNil(FrmLoadingNFe);

    if (pDispararErro) and (vMsgErroCancelarOFF <> EmptyStr) then
      raise Exception.Create(vMsgErroCancelarOFF);
  end;
end;

function ConfigurarComponenteNFE(pTipo: string): Boolean;
var
  ok: Boolean;
begin
   Result := False;
  try
    if (pTipo = 'NFE') then
    begin
      if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosResposta)) then
        raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;

      // Repassa Dados para componente AcBrNFe
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX    := TGlobal.GetInstance.EmpnCertificadoCaminho;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie   := TGlobal.GetInstance.EmpnCertificadoSerial;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.Senha         := TGlobal.GetInstance.EmpnCertificadoSenha;

      // Geral
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ModeloDF             := moNFe;
      // Versão 3.1  //
       DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoDF            := ve400;
      // Versão 2.0
      // DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoDF             := ve200;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarResposta = 'S');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrig = 'S');

      if (TGlobal.GetInstance.EmpnGerarTagRepasseICMS = 'S') then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtSempre
      else
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtNunca;

      // WebServices
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLLib        := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib   := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib    := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib);

      with DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Arquivos do
      begin
        SalvarApenasNFeProcessadas := True;
        Salvar             := True;
        SepararPorMes      := True;
        AdicionarLiteral   := True;
        EmissaoPathNFe     := True;
        SalvarEvento       := True;
        SepararPorCNPJ     := False;
        SepararPorModelo   := False;
        PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\LOG';
        PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFE';
        PathNFe            := TGlobal.GetInstance.EmpnCaminhoNFe;
        PathInu            := TGlobal.GetInstance.EmpnCaminhoInu;
        PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTO;
      end;

      // tempo de retorno
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;
      DMNotaFiscalEmitida.ACBrNFeNota.DANFE := DMNotaFiscalEmitida.ACBrNFeDANFEFast;

      // Danfe
      if (DMNotaFiscalEmitida.ACBrNFeNota.DANFE <> nil) then
      begin
        // Danfe Retrato
        DMNotaFiscalEmitida.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '1');

        // Mostrar Preview ao transmitir a NFe
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MostraPreview := (TGlobal.GetInstance.EmpnNFePreview <> 'N');

        // Mostrar setup
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MostraSetup := (TGlobal.GetInstance.EmpnNFeEscolherImpressora <> 'N');

        // Impressora padrão
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.Impressora := TGlobal.GetInstance.EmpnNFeImpressoraPadrao;

        //DMNotaFiscalEmitida.ACBrNFeDANFEFast.ShowDialog     := True;
        if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
          DMNotaFiscalEmitida.ACBrNFeDANFEFast.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
        else
          DMNotaFiscalEmitida.ACBrNFeDANFEFast.NumCopias := 1;

        DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeResumoCanhoto := True;

        // Logo
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExpandeLogoMarca := True;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDF;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.FastFile := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\DANFeRetratoNovo.fr3';
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\EVENTOS.fr3';

        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemInferior := 0;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemSuperior := 0;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemEsquerda := 0;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemDireita := 0;

        if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDF))) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoPDF);
      end;
    end
    else
    begin
      if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe)) then
        raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;
      // Repassa Dados para componente AcBrNFe
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX     := TGlobal.GetInstance.EmpnCertificadoCaminho;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie    := TGlobal.GetInstance.EmpnCertificadoSerial;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.Senha          := TGlobal.GetInstance.EmpnCertificadoSenha;
      //CSC
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.CSC                   := TGlobal.GetInstance.EmpnCSCNFCe;
      //ID CSC
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.IdCSC                 := TGlobal.GetInstance.EmpnIdCSCNFCe;
      // Geral
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ModeloDF              := moNFCe;
      // Versão 3.1  //
       DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoDF             := ve400;
      // Versão 2.0
       DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoQRCode         := veqr200;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe));
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarRespostaNFCe = 'S');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrigNFCe = 'S');

      // WebServices
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUfNFCe;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbienteNFCe));

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_all')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSHv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnCertificadoTimeOut;

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLLib        := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib   := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib    := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib);

      with DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Arquivos do
      begin
        SalvarApenasNFeProcessadas := True;
        Salvar             := True;
        SepararPorMes      := True;
        AdicionarLiteral   := True;
        EmissaoPathNFe     := True;
        SalvarEvento       := True;
        SepararPorCNPJ     := False;
        SepararPorModelo   := False;
        PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\XML\LOG';
        PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFE';
        PathNFe            := TGlobal.GetInstance.EmpnCaminhoNFCe;
        PathInu            := TGlobal.GetInstance.EmpnCaminhoInu;
        PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTONFCe;
      end;

      // tempo de retorno
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;
      DMNotaFiscalEmitida.ACBrNFeNota.DANFE := DMNotaFiscalEmitida.ACBrNFeDANFCEFR;

      // Danfe
      if (DMNotaFiscalEmitida.ACBrNFeNota.DANFE <> nil) then
      begin
        // Danfe Retrato
        DMNotaFiscalEmitida.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '4');
        // Mostrar Preview ao transmitir a NFe
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.MostraPreview := (TGlobal.GetInstance.EmpnNFCePreview <> 'N');
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.MostraSetup   := (TGlobal.GetInstance.EmpnNFCeSetup <> 'N');

        if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
          DMNotaFiscalEmitida.ACBrNFeDANFCEFR.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
        else
          DMNotaFiscalEmitida.ACBrNFeDANFCEFR.NumCopias := 1;

        //DMNotaFiscalEmitida.ACBrNFeDANFCEFR.ExibeResumoCanhoto := True;
        // Logo
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDFNFCe;
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.FastFile := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\DANFeNFCe.fr3';
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\EventosNFCe.fr3';
        if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDFNFCe))) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoPDFNFCe);
      end;
    end;

    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure ConsultarSituacaoXMLSefaz(pChave: string = '');
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    CarregarComponenteNFe('')
  else
    CarregarComponenteNFe('NFCE');

  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave := pChave;
  DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Executar;

//  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
//
//  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
//    UClassNotaFiscalEmitidaXML.CarregarComponenteNFe('')
//  else
//    UClassNotaFiscalEmitidaXML.CarregarComponenteNFe('NFCE');
//
//  DMNotaFiscalEmitida.ACBrNFeNota.Consultar(pChave);
end;

procedure AtualizarDadosNFe(vChaveConsulta: string = '');
var
  vNotoStatus, vTeste: string;
begin
  // Consultar Situação na SEFAZ NF-e
  try
    UClassNotaFiscalEmitidaXML.ConsultarSituacaoXMLSefaz(vChaveConsulta);
  except

  end;

  try
    // Gravar Dados Consulta
    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo;

    //if (vChaveConsulta = EmptyStr) then
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr)  then
      raise Exception.Create('XML está vazio');

    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString));
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.GravarXML();
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML();

    vTeste := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;
    // não pode tirar esse assinado pq ele é necessario para carregar o xml em DMNFe.ACBrNFeNota.NotasFiscais.Items[0].XML;
    vTeste := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XMLAssinado;

    // Atualizar Status NF
    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 100) then
    begin
      vNotoStatus := 'T';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Protocolo;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto;

      UClassNotaFiscalEmitidaXML.CarregarComponenteNFe('');

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.PDF';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'+ DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.XML';
    end
    else
    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 101) then
    begin
      vNotoStatus := 'C';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CANC.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Protocolo;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'
                                                                              + DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '1101111-procEventoNFe.XML';
      // Se natureza operação da Nota permitir Movimentar Estoque
      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
        UClassNotaFiscalEmitida.MovimentarEstoque('C');
    end
    else
    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 217) then
    begin
      vNotoStatus := 'D';
    end
    else
    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 539) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[chNFe:', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[nRec:', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('cNF', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
    end;

    UclassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vNotoStatus);

    UClassNotaFiscalEmitidaXML.CarregarComponenteNFe('');

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.PDF';
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'+ DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.XML';

//    if (vChaveConsulta = EmptyStr) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].XML;

    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.ImprimirPDF;

  finally
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

procedure AtualizarDadosNFCeSEFAZ(pChave, pProtocolo: string; pIdNFCe, pCNF: Integer);
var
  vQuery: TFDQuery;
begin
  vQuery := TFDQuery.Create(nil);
  try
    vQuery.Connection := DMBase.fdconBase;
    vQuery.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    vQuery.Close;
    vQuery.SQL.Clear;
    vQuery.SQL.Add('   update tb_nota_fiscal_nfe set                         ');
    vQuery.SQL.Add('    tb_nota_fiscal_nfe.nfe_chave_acesso = :pChave,       ');
    vQuery.SQL.Add('    tb_nota_fiscal_nfe.nfe_protocolo_aut = :pProtocolo,  ');
    vQuery.SQL.Add('    tb_nota_fiscal_nfe.nfe_cnf = :pCNF                   ');
    vQuery.SQL.Add('where (tb_nota_fiscal_nfe.nfe_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    vQuery.SQL.Add(' and (tb_nota_fiscal_nfe.nfe_notafiscal = :pNota)       ');
    vQuery.ParamByName('pChave').AsString := pChave;
    vQuery.ParamByName('pProtocolo').AsString := pProtocolo;
    vQuery.ParamByName('pCNF').AsInteger := pCNF;
    vQuery.ParamByName('pNota').AsInteger := pIdNFCe;
    vQuery.ExecSQL;
  finally
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    vQuery.Close;
    FreeAndNil(vQuery);
  end;
end;

procedure CarregarComponenteNFe(pTipo: string);
var
  vArqXML: string;
begin
  vArqXML := TGlobal.GetInstance.EmpnCaminhoNFe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr) and FilesExists(vArqXML) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.LoadFromFile(vArqXML);

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr)  then
    raise Exception.Create('XML está vazio');

  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString));
end;

end.


