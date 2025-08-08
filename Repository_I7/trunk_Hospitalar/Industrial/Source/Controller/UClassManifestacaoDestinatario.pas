unit UClassManifestacaoDestinatario;

interface

uses UDMBase, ACBrNFe, pcnRetDistDFeInt, System.SysUtils, FireDAC.Comp.Client, UDMManifestacaoDestinario, UClassGlobal, pcnConversao,
     db, pcnConversaoNFe, pcnAuxiliar, blcksock;

procedure AbrirQuery(pManifestacao, pSituacao, pTipoNF: string; pDataInicial, pDataFinal: TDate);
procedure FecharQuery();
function ConfigurarComponenteNFE: Boolean;
function VerificarStatus(): Boolean;
//procedure PesquisarNotasDestinadas(var msg: string; pIndNFe, pEmissorNfe, pFormaPesquisa, pNSU: string; pQtdeNotas: integer);
procedure PesquisarNotasDestinadasDist(var msg: string; pFormaPesquisa, pNSU, pChaveAcesso: string);
function EnviarConfirmacao(var pmsg: string; pChave, pConfirmacao, pConfirmacaoAnt: String): Boolean;
//function DownloadNFeDestinada(var pMsg: string; pChave: String): Boolean;
procedure CancelarConfirmacao();
procedure IncluirNotaDestinada(pNotaDest: TresDFe; pUltimoNSU, pNSU: string; pDataHoraResposta: TDateTime);
function UltimoNSU: String;
procedure AtualizarUltimoNSU(pUltNSU: string);
function VerificarExistenciaNFeDestinada(pChave: string): Integer;

var
  ok: Boolean;

implementation

procedure AbrirQuery(pManifestacao, pSituacao, pTipoNF: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA);
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Clear;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(SqlPadrao);
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' where (tb_nota_fiscal_destinada.nfd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  // 1- Confirmação, 2
  if (pManifestacao <> EmptyStr) then
  begin
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (tb_nota_fiscal_destinada.nfd_confirmacao = ' + QuotedStr(pManifestacao) + ')' );
    // Se status igual a PENDENTE DE RETORNO,  Selecionar tb as NF com Status VALIDADA E ASSINADA
    if (pManifestacao = '0') then
    begin
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' or (tb_nota_fiscal_destinada.nfd_confirmacao = ''4'')' );
    end;
  end;

  if (pSituacao <> EmptyStr) then
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (tb_nota_fiscal_destinada.nfd_situacao_nf = ' + QuotedStr(pSituacao) + ')' );

  if (pTipoNF <> EmptyStr) then
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (tb_nota_fiscal_destinada.nfd_tipo_nf = ' + QuotedStr(pTipoNF) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (tb_nota_fiscal_destinada.nfd_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' order by tb_nota_fiscal_destinada.nfd_id desc');

  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Open();
end;

procedure FecharQuery();
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Open;
  if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
    DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Commit;
end;

function ConfigurarComponenteNFE: Boolean;
var
  ok: Boolean;
begin
  Result := False;
  try
    // Repassa Dados para componente AcBrNFe
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;
    // Repassa Dados para componente AcBrNFe
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX := TGlobal.GetInstance.EmpnCertificadoCaminho;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;

    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Geral.ModeloDF             := moNFe;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Geral.VersaoDF             := ve400;

    // Geral
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Geral.FormaEmissao         := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Geral.Salvar               := False;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Arquivos.PathSalvar           := TGlobal.GetInstance.EmpnGeralArquivosResposta+'\XML\LOG';
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Arquivos.PathSchemas          := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFe';

    // WebServices
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;

    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.TimeOut := 3000;

    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
      DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
      DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
      DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
      DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
      DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
      DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
      DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2;

    with DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Arquivos do
    begin
      SalvarApenasNFeProcessadas := True;
      Salvar             := True;
      SepararPorMes      := True;
      EmissaoPathNFe     := True;
      SalvarEvento       := True;
      SepararPorCNPJ     := False;
      SepararPorModelo   := False;
      PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\LOG';
      PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFE';
      PathNFe            := TGlobal.GetInstance.EmpnCaminhoNFe;
//      PathCan            := TGlobal.GetInstance.EmpnCaminhoCanc;
//      PathCCe            := TGlobal.GetInstance.EmpnCaminhoCCE;
      PathInu            := TGlobal.GetInstance.EmpnCaminhoInu;
      PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTO;
    end;


    // tempo de retorno
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
    DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;

    // Danfe
    if (DMManifestacaoDestinatario.ACBrNFeNota.DANFE <> nil) then
    begin
      // Danfe Retrato
      DMManifestacaoDestinatario.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '1');
      // Mostrar Preview ao transmitir a NFe
      DMManifestacaoDestinatario.ACBrNFeDANFEFast.MostraPreview := True;
      // Exiber opçoes de impressao ao mandar imprimir
      //Inibido na atualização do acbr do dia 17/01/2019
      //DMManifestacaoDestinatario.ACBrNFeDANFEFast.ShowDialog := True;
      // Logo
      DMManifestacaoDestinatario.ACBrNFeDANFEFast.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
      DMManifestacaoDestinatario.ACBrNFeDANFEFast.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDF;
      DMManifestacaoDestinatario.ACBrNFeDANFEFast.FastFile := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\DANFeRetrato_Basic.fr3';
      DMManifestacaoDestinatario.ACBrNFeDANFEFast.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\EVENTOS.fr3';
      if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDF))) then
        CreateDir(TGlobal.GetInstance.EmpnCaminhoPDF);
    end;

    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function VerificarStatus(): Boolean;
begin
  Result := DMManifestacaoDestinatario.ACBrNFeNota.WebServices.StatusServico.Executar;
end;

//procedure PesquisarNotasDestinadas(var msg: string; pIndNFe, pEmissorNfe, pFormaPesquisa, pNSU: string; pQtdeNotas: integer);
//// pNSU 0: Ultimo NSU, 1: Todos    pQtdeNotas: se for maior que 0 Pesquisar até encontrar quantidade informada
//var
//  i, vContNFPesquisadas, vContNFEncontradas: Integer;
//  vUltUsu: string;
//begin
//  UClassManifestacaoDestinatario.ConfigurarComponenteNFE;
//  try
//    vContNFPesquisadas := 0;
//    vContNFEncontradas := 0;
//    msg := EmptyStr;
//    DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear ;
//    DMManifestacaoDestinatario.ACBrNFeNota.EventoNFe.Evento.Clear ;
//    DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ret.Clear ;
//    // Forma Pesquisa = 0: Ultimo NSU, 1: Todos, 2: pesquisar apartir do NSU informado
//    if (pFormaPesquisa = '0') then
//      vUltUsu := UClassManifestacaoDestinatario.UltimoNSU
//    else
//    if (pFormaPesquisa = '1') then
//      vUltUsu := '0'
//    else
//    if (pFormaPesquisa = '2') then
//      vUltUsu := pNSU;
//    repeat
//      DMManifestacaoDestinatario.ACBrNFeNota.ConsultaNFeDest(TGlobal.GetInstance.EmpCnpj,
//                             StrToIndicadorNFe(ok,pIndNFe),
//                             StrToIndicadorEmissor(ok,pEmissorNfe),
//                             vUltUsu);
//      // // Alimentar Contador de notas pesquisadas
//      Inc(vContNFPesquisadas);
//      vUltUsu := DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ultNSU;
//      for i := 0 to DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ret.Count - 1 do
//      begin
//         if (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.cStat = 138) and
//            (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ret.Items[i].resNFe.chNFe <> EmptyStr) then
//         begin
////           UClassManifestacaoDestinatario.IncluirNotaDestinada(DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ret.Items[i].resNFe,
////                                                                DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ultNSU,
////                                                                DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ret.Items[i].resNFe.NSU,
////                                                                DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.dhResp);
//
//           if (msg = EmptyStr) then
//             msg := 'Foram encontradas as notas fiscais:';
//           msg := msg + sLineBreak + 'Chave: ' + DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ret.Items[i].resNFe.chNFe + ' Valor: ' + FormatCurr(',0.00', DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.ret.Items[i].resNFe.vNF);
//           // Alimentar Contador de notas encontradas
//           inc(vContNFEncontradas);
//           if (pQtdeNotas > 0) and (vContNFEncontradas = pQtdeNotas) then
//             break;
//         end;
//      end;
//      if (pQtdeNotas > 0) and (vContNFEncontradas = pQtdeNotas) then
//        break;
//      if (pFormaPesquisa <> '2') then
//        UClassManifestacaoDestinatario.AtualizarUltimoNSU(vUltUsu);
//    until (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.ConsNFeDest.retConsNFeDest.indCont = icNaoPossuiMaisDocumentos);
//    if (msg = EmptyStr) then
//      msg := 'Não Foram encontradas notas fiscais!';
//    msg := 'Foram pesquisadas: ' + IntToStr(vContNFPesquisadas) + ' Notas Fiscais.' + sLineBreak + msg;
//  except
//    on E: Exception do
//    begin
//      raise Exception.Create(E.Message);
//    end;
//  end;
//end;

procedure PesquisarNotasDestinadasDist(var msg: string; pFormaPesquisa, pNSU, pChaveAcesso: string);
// pNSU 0: Ultimo NSU, 1: Todos    pQtdeNotas: se for maior que 0 Pesquisar até encontrar quantidade informada
var
  i, vContNFPesquisadas, vContNFEncontradas: Integer;
  vUltUsu: string;
begin
  UClassManifestacaoDestinatario.ConfigurarComponenteNFE;
  with DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Arquivos do
  begin
    SalvarApenasNFeProcessadas := True;
    Salvar             := True;
    SepararPorMes      := False;
    AdicionarLiteral   := False;
    EmissaoPathNFe     := False;
    SalvarEvento       := False;
    SepararPorCNPJ     := False;
    SepararPorModelo   := False;
    PathSalvar         := TGlobal.GetInstance.EmpnCaminhoXMLRecebido;
  end;
  try
    vContNFPesquisadas := 0;
    vContNFEncontradas := 0;
    msg := EmptyStr;
    DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear ;
    DMManifestacaoDestinatario.ACBrNFeNota.EventoNFe.Evento.Clear ;
    DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Clear ;
    // Forma Pesquisa = 0: Ultimo NSU, 1: Apartir NSU Informado, 2: NSU Expecifico, 3: Chave de Acesso NFe
    if (pFormaPesquisa = '0') then
      vUltUsu := UClassManifestacaoDestinatario.UltimoNSU
    else
    if (pFormaPesquisa = '1') or (pFormaPesquisa = '2') then
      vUltUsu := pNSU;

    repeat
      if (pFormaPesquisa = '0') or (pFormaPesquisa = '1') then
        DMManifestacaoDestinatario.ACBrNFeNota.DistribuicaoDFePorUltNSU(UFparaCodigo(TGlobal.GetInstance.EstSigla),
                                                                      TGlobal.GetInstance.EmpCnpj,
                                                                      vUltUsu)
      else
      if (pFormaPesquisa = '2') then
        DMManifestacaoDestinatario.ACBrNFeNota.DistribuicaoDFePorNSU(UFparaCodigo(TGlobal.GetInstance.EstSigla),
                                                                      TGlobal.GetInstance.EmpCnpj,
                                                                      vUltUsu)
      else
      if (pFormaPesquisa = '3') then
        DMManifestacaoDestinatario.ACBrNFeNota.DistribuicaoDFePorChaveNFe(UFparaCodigo(TGlobal.GetInstance.EstSigla),
                                                                      TGlobal.GetInstance.EmpCnpj,
                                                                      pChaveAcesso);

      // // Alimentar Contador de notas pesquisadas
      Inc(vContNFPesquisadas);
      vUltUsu := DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.ultNSU;
      for i := 0 to DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Count - 1 do
      begin
         if (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.cStat = 138) and
            (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe.chDFe <> EmptyStr) then
         begin
           UClassManifestacaoDestinatario.IncluirNotaDestinada(DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe,
                                                               DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.ultNSU,
                                                               DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].NSU,
                                                               DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.dhResp);


           if (msg = EmptyStr) then
             msg := 'Foram encontradas as notas fiscais:';
           msg := msg + sLineBreak + DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe.chDFe +
                        sLineBreak + 'Valor: ' + FormatCurr(',0.00', DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe.vNF);
           // Alimentar Contador de notas encontradas
           inc(vContNFEncontradas);
         end;
      end;
      if (pFormaPesquisa = '2') or (pFormaPesquisa = '3') then          // Se for Por NSU ou por Chave de acesso não entra em LOOP
        Break
      else
        UClassManifestacaoDestinatario.AtualizarUltimoNSU(vUltUsu);     // Se for pelo ultimo NSU salva o Ultimo NSU encontrado e continua loop

    until (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.cStat = 137);
    if (msg = EmptyStr) then
      msg := 'Não Foram encontradas notas fiscais!'
    else
      msg := 'Notas encontradas: ' + IntToStr(vContNFEncontradas) + sLineBreak + msg;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function EnviarConfirmacao(var pmsg: string; pChave, pConfirmacao, pConfirmacaoAnt: String): Boolean;
var
  pLote: Integer;
begin
  UClassManifestacaoDestinatario.ConfigurarComponenteNFE;
  pLote := 1;
  DMManifestacaoDestinatario.ACBrNFeNota.EventoNFe.Evento.Clear;
  with DMManifestacaoDestinatario.ACBrNFeNota.EventoNFe.Evento.Add do
   begin
     infEvento.nSeqEvento := 1;
     infEvento.chNFe := pChave;
     infEvento.CNPJ   := TGlobal.GetInstance.EmpCnpj;
     infEvento.dhEvento := getNow;
     if (pConfirmacao = '1') then
       infEvento.tpEvento := teManifDestConfirmacao
     else
     if (pConfirmacao = '4') then
       infEvento.tpEvento := teManifDestCiencia
     else
     if (pConfirmacao = '2') then
       infEvento.tpEvento := teManifDestDesconhecimento
     else
     if (pConfirmacao = '3') then
     begin
       infEvento.tpEvento := teManifDestOperNaoRealizada;
       InfEvento.detEvento.xJust := DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_JUSTIFICATIVA.AsString;
     end;


//  (AC,AL,AP,AM,BA,CE,DF,ES,GO,MA,MT,MS,MG,PA,PB,PR,PE,PI,RJ,RN,RS,RO,RR,SC,SP,SE,TO, SEFAZ);
//  (12,27,16,13,29,23,53,32,52,21,51,50,31,15,25,41,26,22,33,24,43,11,14,42,35,28,17, 91);
     infEvento.cOrgao := 91;
   end;
  if DMManifestacaoDestinatario.ACBrNFeNota.EnviarEvento(pLote) then
  begin
    with DMManifestacaoDestinatario.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento do
    begin
      if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.State in [dsInsert, dsEdit]) then
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Edit;
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_PROTOCOLO_CONFIRMACAO.AsString := nProt;
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_DH_CONFIRMACAO.AsDateTime := dhRegEvento;
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_COD_RETORNO.AsInteger := cStat;
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_MSG_RETORNO.AsString  := xMotivo;
      pMsg:=
      'Id: '+Id+#13+
      'tpAmb: '+TpAmbToStr(tpAmb)+#13+
      'cOrgao: '+IntToStr(cOrgao)+#13+
      'cStat: '+IntToStr(cStat)+#13+
      'xMotivo: '+xMotivo+#13+
      'chNFe: '+chNFe+#13+
      'tpEvento: '+TpEventoToStr(tpEvento)+#13+
      'xEvento: '+xEvento+#13+
      'nSeqEvento: '+IntToStr(nSeqEvento)+#13+
      'CNPJDest: '+CNPJDest+#13+
      'emailDest: '+emailDest+#13+
      'dhRegEvento: '+DateTimeToStr(dhRegEvento)+#13+
      'nProt: '+nProt;
      if (cStat in [135, 136]) then
      begin
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Post;
        if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
          DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.CommitRetaining;
        Result := True
      end
      else
      if (cStat = 573) and (pConfirmacaoAnt = '0') then
      begin
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Post;
        if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
          DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.CommitRetaining;
        Result := False
      end
      else
      begin
        Result := False;
      end;
    end;
  end
  else
    Result := False;
end;
//
//function DownloadNFeDestinada(var pMsg: string; pChave: String): Boolean;
//begin
//  ConfigurarComponenteNFE;
//  //DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.WebServices.Visualizar := True; //Se quiser receber msg de Retorno em vídeo
//  DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Arquivos.PathSalvar           := TGlobal.GetInstance.EmpnCaminhoXMLRecebido;
//
//  DMManifestacaoDestinatario.ACBrNFeNota.DownloadNFe.Download.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));
//  DMManifestacaoDestinatario.ACBrNFeNota.DownloadNFe.Download.Chaves.Clear;
//  DMManifestacaoDestinatario.ACBrNFeNota.DownloadNFe.Download.CNPJ := TGlobal.GetInstance.EmpCnpj;
//  DMManifestacaoDestinatario.ACBrNFeNota.DownloadNFe.Download.Chaves.Add.chNFe := pChave;//'411211078806870001465500200001736110000173611005218877';
//  if (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DownloadNFe.Executar) then;
//  begin
//    with (DMManifestacaoDestinatario.ACBrNFeNota.WebServices.DownloadNFe.retDownloadNFe.retNFe.Items[0]) do
//    begin
//      if (cStat in [140]) then
//      begin
//        pMsg:= 'Download do xml: ' + sLineBreak + '"' +chNFe + '"' + '-nfe.xml'
//                +sLineBreak+ 'feito com Sucesso!';
//        Result := True;
//      end
//      else
//      begin
//        pMsg := 'Motivo: ' + IntToStr(cStat) + ' - ' + xMotivo;
//        Result := False;
//      end;
//    end;
//  end;
//  DMManifestacaoDestinatario.ACBrNFeNota.Configuracoes.Arquivos.PathSalvar           := TGlobal.GetInstance.EmpnGeralArquivosResposta+'\XML\LOG';
//end;

procedure CancelarConfirmacao();
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Cancel;
  if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
    DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.RollbackRetaining;
end;

procedure IncluirNotaDestinada(pNotaDest: TresDFe; pUltimoNSU, pNSU: string; pDataHoraResposta: TDateTime);
var
  Query: TFDQuery;
  vIdNota: Integer;
begin
  vIdNota := VerificarExistenciaNFeDestinada(pNotaDest.chDFe);

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update or insert into TB_NOTA_FISCAL_DESTINADA (NFD_EMPRESA,         ');
    Query.SQL.Add('                                       NFD_ID,                         ');
    Query.SQL.Add('                                       NFD_CHAVE_ACESSO,               ');
    Query.SQL.Add('                                       NFD_CNPJ_CPF,                   ');
    Query.SQL.Add('                                       NFD_IE,                         ');
    Query.SQL.Add('                                       NFD_RSOCIAL_NOME,               ');
    Query.SQL.Add('                                       NFD_DT_EMISSAO,                 ');
    Query.SQL.Add('                                       NFD_TIPO_NF,                    ');
    Query.SQL.Add('                                       NFD_VALOR,                      ');
    Query.SQL.Add('                                       NFD_DIG_VAL,                    ');
    Query.SQL.Add('                                       NFD_DH_RECEBIMENTO,             ');
    Query.SQL.Add('                                       NFD_SITUACAO_NF,                ');
    if not(vIdNota > 0) then
      Query.SQL.Add('                                       NFD_CONFIRMACAO,                ');
    Query.SQL.Add('                                       NFD_ULTIMO_NSU,                 ');
    Query.SQL.Add('                                       NFD_NSU,                        ');
    Query.SQL.Add('                                       NFD_DH_RESPOSTA)                ');
    Query.SQL.Add('                              values (:NFD_EMPRESA,                    ');
    Query.SQL.Add('                                      :NFD_ID,                         ');
    Query.SQL.Add('                                      :NFD_CHAVE_ACESSO,               ');
    Query.SQL.Add('                                      :NFD_CNPJ_CPF,                   ');
    Query.SQL.Add('                                      :NFD_IE,                         ');
    Query.SQL.Add('                                      :NFD_RSOCIAL_NOME,               ');
    Query.SQL.Add('                                      :NFD_DT_EMISSAO,                 ');
    Query.SQL.Add('                                      :NFD_TIPO_NF,                    ');
    Query.SQL.Add('                                      :NFD_VALOR,                      ');
    Query.SQL.Add('                                      :NFD_DIG_VAL,                    ');
    Query.SQL.Add('                                      :NFD_DH_RECEBIMENTO,             ');
    Query.SQL.Add('                                      :NFD_SITUACAO_NF,                ');
    if not(vIdNota > 0) then
      Query.SQL.Add('                                      :NFD_CONFIRMACAO,                ');
    Query.SQL.Add('                                      :NFD_ULTIMO_NSU,                 ');
    Query.SQL.Add('                                      :NFD_NSU,                        ');
    Query.SQL.Add('                                      :NFD_DH_RESPOSTA)                ');
    Query.SQL.Add('     matching (NFD_EMPRESA, NFD_CHAVE_ACESSO)                          ');

    Query.ParamByName('NFD_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;

    vIdNota := VerificarExistenciaNFeDestinada(pNotaDest.chDFe);
    if ( vIdNota > 0) then
      Query.ParamByName('NFD_ID').AsInteger            := vIdNota
    else
      Query.ParamByName('NFD_ID').AsInteger            := TGlobal.GetInstance.proximoID('TB_NOTA_DESTINADA');
    Query.ParamByName('NFD_CHAVE_ACESSO').AsString     := pNotaDest.chDFe;
    Query.ParamByName('NFD_CNPJ_CPF').AsString         := pNotaDest.CNPJCPF;
    Query.ParamByName('NFD_IE').AsString               := pNotaDest.IE;
    Query.ParamByName('NFD_RSOCIAL_NOME').AsString     := pNotaDest.xNome;
    Query.ParamByName('NFD_DT_EMISSAO').AsDate         := pNotaDest.dhEmi;
    Query.ParamByName('NFD_TIPO_NF').AsString          := tpNFToStr(pNotaDest.tpNF);
    Query.ParamByName('NFD_VALOR').AsCurrency          := pNotaDest.vNF;
    Query.ParamByName('NFD_DIG_VAL').AsString          := pNotaDest.digVal;
    Query.ParamByName('NFD_DH_RECEBIMENTO').AsDateTime := pNotaDest.dhRecbto;
    Query.ParamByName('NFD_SITUACAO_NF').AsString      := SituacaoDFeToStr(pNotaDest.cSitDFe);
    if not(vIdNota > 0) then
      Query.ParamByName('NFD_CONFIRMACAO').AsString      := '0';
    Query.ParamByName('NFD_ULTIMO_NSU').AsString       := pUltimoNSU;
    Query.ParamByName('NFD_NSU').AsString              := pNSU;
    Query.ParamByName('NFD_DH_RESPOSTA').AsDateTime    := pDataHoraResposta;
    Query.ExecSQL;
    if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
      DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function UltimoNSU: String;
var
  Query: TFDQuery;
  vUltNSU: string;
begin
  vUltNSU := '0';
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                   ');
    Query.SQL.Add('    tb_emp_conf_nfe.empn_ultimo_nsu                      ');
    Query.SQL.Add('from tb_emp_conf_nfe                                     ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('    (tb_emp_conf_nfe.empn_empresa = :empn_empresa)       ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    if (Query.RecordCount > 0) then
      vUltNSU := Query.FieldByName('empn_ultimo_nsu').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vUltNSU;
end;

procedure AtualizarUltimoNSU(pUltNSU: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_EMP_CONF_NFE                           ');
    Query.SQL.Add(' set EMPN_ULTIMO_NSU = :EMPN_ULTIMO_NSU           ');
    Query.SQL.Add(' where (EMPN_EMPRESA = :EMPN_EMPRESA)             ');

    Query.ParamByName('EMPN_ULTIMO_NSU').AsString := pUltNSU;
    Query.ParamByName('EMPN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
    if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
      DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarExistenciaNFeDestinada(pChave: string): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                ');
    Query.SQL.Add('    tb_nota_fiscal_destinada.nfd_id                                   ');
    Query.SQL.Add('from tb_nota_fiscal_destinada                                         ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal_destinada.nfd_empresa = :nfd_empresa)           ');
    Query.SQL.Add('  and (tb_nota_fiscal_destinada.nfd_chave_acesso = :nfd_chave_acesso) ');
    Query.ParamByName('nfd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfd_chave_acesso').AsString := pChave;
    Query.Open;
    if (Query.RecordCount > 0) then
      result := Query.FieldByName('nfd_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
