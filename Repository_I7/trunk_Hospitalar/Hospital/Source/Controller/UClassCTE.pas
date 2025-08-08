unit UClassCTE;

interface

uses pcnAuxiliar, ACBrCTe, ACBrCTeDACTEClass, ACBrMail, ACBrBase, ACBrDFe,
     pcnConversao, pcteConversaoCTe, ACBrUtil, ACBrCTeConhecimentos, SysUtils, blcksock,
     FireDAC.Comp.Client, db, Forms, SHDocVw, Winapi.msxml, StrUtils, Dialogs, System.Variants, System.Classes;

procedure AbrirQueryPessoa(pPessoa: integer);
procedure AbrirQuery(pCTe: Integer; pTransacao: TFDTransaction);
procedure FecharQuery();
function ConfigurarComponenteCTe: Boolean;
function VerificarStatus(): Boolean;
procedure AtualizarStatusCTe(pCTe: Integer; pStatus: String; pTransacao: TFDTransaction);
procedure AtualizarDadosCTe(pIdCTe, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pRecibo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
procedure AtualizarDadosCancCTe(pID, pCodRetorno: Integer; pMotivo, pMsgRetorno, pProtocolo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
procedure GerarCTe(pTransacao: TFDTransaction);
procedure ValidarCTe();
procedure AssinarCTe();
procedure TransmitirCTe(pTransacao: TFDTransaction);
function ProximoLoteCTe(): integer;
function PreencherCTe(pIdCte: Integer; pTransacao: TFDTransaction): Boolean;
procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
procedure AtualizarDadosCartaCorrecao(pIdNotaFiscal, pSeq: Integer; pProtocolo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
procedure TransmitirCartaCorrecao(pXML, pCorrecao: String; pSeq: Integer; pTransacao: TFDTransaction);
procedure InutilizarConhecimentos(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
procedure ImprimirInutilizacao(pXML: String);
procedure ImprimeDacte();
procedure ConsultarSituacaoXMLSefaz(pXML: String);
procedure CancelarCTe(pXML, pMotivo: String; pTransacao: TFDTransaction);
procedure CarregarComponenteCTeComXML(pXML: string);
procedure ImprimiEvento(pXML, pXMLEvento: string);
function RetornarEmailDestinatario(pNota: integer): string;
procedure AtualizarEnvioEmailCTe(pCTe: Integer; pEmail: String; pTransacao: TFDTransaction);
procedure ConfigurarEnvioEmail();
procedure EnviarEmailCTe(pTransacao: TFDTransaction; pDestinatario: String = ''); // Se não informar o Destinatário mando pro que estiver no cadastro do cliente
function RetornarXMLCTe(pIdNota: integer): string;
procedure LimparComponenteCTe();

implementation

uses
  UDMCTe, UClassGlobal, UDMBase;


procedure AbrirQueryPessoa(pPessoa: integer);
begin
  DMCTe.fdqryTB_CTE_PESSOA.Close;
  DMCTe.fdqryTB_CTE_PESSOA.ParamByName('ctp_id').AsInteger := pPessoa;
  DMCTe.fdqryTB_CTE_PESSOA.Open;
end;

procedure AbrirQuery(pCTe: Integer; pTransacao: TFDTransaction);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMCTe.fdqryTB_CTE.Transaction := pTransacao;
  DMCTe.fdqryTB_CTE.Close;
  DMCTe.fdqryTB_CTE.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCTe.fdqryTB_CTE.ParamByName('cte_id').AsInteger := pCTe;
  DMCTe.fdqryTB_CTE.Open;

  // AbrirQuery Docs CTE
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Transaction := pTransacao;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Close;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_conhec_transp').AsInteger := pCTe;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Open();

  // AbrirQuery Serviços CTE
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Transaction := pTransacao;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Close;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.ParamByName('cts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.ParamByName('cts_conhec_transp').AsInteger := pCTe;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Open();

  // AbrirQuery Qtdes CTE
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Transaction := pTransacao;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Close;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.ParamByName('ctq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.ParamByName('ctq_conhec_transp').AsInteger := pCTe;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Open();
end;

procedure FecharQuery();
begin
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Close;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Close;
  DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Close;
  DMCTe.fdqryTB_CTE.Close
end;

function ConfigurarComponenteCTe: Boolean;
var
  ok: Boolean;
begin
  Result := False;
  try
    if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosRespostaCTe)) then
      raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');


    // Repassa Dados para componente AcBrNFe
    DMCTe.ACBrCTe.Configuracoes.Certificados.ArquivoPFX := TGlobal.GetInstance.EmpnCertificadoCaminho;
    DMCTe.ACBrCTe.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
    DMCTe.ACBrCTe.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;
    DMCTe.ACBrCTe.Configuracoes.Certificados.VerificarValidade := True;

    // Geral
    DMCTe.ACBrCTe.Configuracoes.Geral.ModeloDF  := moCTe;
    // Versão 3.0  //
    DMCTe.ACBrCTe.Configuracoes.Geral.VersaoDF := ve300;

    DMCTe.ACBrCTe.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissaoCTe));
    DMCTe.ACBrCTe.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarRespostaCTe = 'S');
    DMCTe.ACBrCTe.Configuracoes.Geral.ExibirErroSchema      := True;

    // WebServices
    DMCTe.ACBrCTe.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
    DMCTe.ACBrCTe.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

    DMCTe.ACBrCTe.Configuracoes.WebServices.Visualizar     := False;
    DMCTe.ACBrCTe.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
    DMCTe.ACBrCTe.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
    DMCTe.ACBrCTe.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
    DMCTe.ACBrCTe.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
    DMCTe.ACBrCTe.Configuracoes.WebServices.Salvar         := True;

    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
      DMCTe.ACBrCTe.Configuracoes.WebServices.SSLType := LT_all
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
      DMCTe.ACBrCTe.Configuracoes.WebServices.SSLType := LT_SSHv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
      DMCTe.ACBrCTe.Configuracoes.WebServices.SSLType := LT_SSLv2
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
      DMCTe.ACBrCTe.Configuracoes.WebServices.SSLType := LT_SSLv3
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
      DMCTe.ACBrCTe.Configuracoes.WebServices.SSLType := LT_TLSv1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
      DMCTe.ACBrCTe.Configuracoes.WebServices.SSLType := LT_TLSv1_1
    else
    if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
      DMCTe.ACBrCTe.Configuracoes.WebServices.SSLType := LT_TLSv1_2;

    with DMCTe.ACBrCTe.Configuracoes.Arquivos do
    begin
      SalvarApenasCTeProcessados := True;
      Salvar             := True;
      SepararPorMes      := True;
      AdicionarLiteral   := True;
      EmissaoPathCTe     := True;
      SepararPorCNPJ     := False;
      SepararPorModelo   := True;
      PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosRespostaCTe + '\XML\LOG';
      PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\CTE';
      PathCTe            := TGlobal.GetInstance.EmpnCaminhoCTe;
      PathInu            := TGlobal.GetInstance.EmpnCaminhoInuCTe;
      PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTOCTe;
    end;

    // tempo de retorno
    DMCTe.ACBrCTe.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
    DMCTe.ACBrCTe.Configuracoes.WebServices.AguardarConsultaRet := 4000;

    // Danfe
    if (DMCTe.ACBrCTe.DACTE <> nil) then
    begin
      // Danfe Retrato
      DMCTe.ACBrCTe.DACTE.TipoDACTE := StrToTpImp(ok, '1');
      // Mostrar Preview ao transmitir a NFe
      DMCTe.ACBrCTeDACTEFR.MostraPreview := True;
      // Exiber opçoes de impressao ao mandar imprimir
//      DMCTe.ACBrCTeDACTEFR.ShowDialog := True;
      DMCTe.ACBrCTeDACTEFR.ExibeResumoCanhoto := True;
      // Logo
      DMCTe.ACBrCTeDACTEFR.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
      DMCTe.ACBrCTeDACTEFR.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDFCTe;
      DMCTe.ACBrCTeDACTEFR.FastFile := TGlobal.GetInstance.EmpnGeralArquivosRespostaCTe + '\Report\DACTE_RETRATO.fr3';
      DMCTe.ACBrCTeDACTEFR.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosRespostaCTe + '\Report\DACTE_EVENTOS.fr3';

      DMCTe.ACBrCTeDACTEFR.MargemInferior := 0;
      DMCTe.ACBrCTeDACTEFR.MargemSuperior := 0;
      DMCTe.ACBrCTeDACTEFR.MargemEsquerda := 0;
      DMCTe.ACBrCTeDACTEFR.MargemDireita := 0;

      if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDFCTe))) then
        CreateDir(TGlobal.GetInstance.EmpnCaminhoPDFCTe);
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
  Result := DMCTe.ACBrCTe.WebServices.StatusServico.Executar;
end;

procedure AtualizarStatusCTe(pCTe: Integer; pStatus: String; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_conhecimento_transp set                      ');
    Query.SQL.Add(' tb_conhecimento_transp.cte_status = :cte_status          ');
    Query.SQL.Add(' where (cte_empresa = :cte_empresa) and          ');
    Query.SQL.Add('       (cte_id = :cte_id)                         ');
    Query.ParamByName('cte_status').AsString := pStatus;
    Query.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cte_id').AsInteger := pCTe;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarDadosCTe(pIdCTe, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pRecibo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_CONHECIMENTO_TRANSP_CTE                         ');
    Query.SQL.Add(' set                                               ');
    Query.SQL.Add('     CTE_CHAVE_ACESSO = :CTE_CHAVE_ACESSO,         ');
    if (pProtocolo <> EmptyStr) then
      Query.SQL.Add('     CTE_PROTOCOLO_AUT = :CTE_PROTOCOLO_AUT,       ');
    if (pRecibo <> EmptyStr) then
      Query.SQL.Add('     CTE_RECIBO = :CTE_RECIBO,                     ');
    if (pDataHora > 0) then
      Query.SQL.Add('     CTE_DATA_HORA_TRANS = :CTE_DATA_HORA_TRANS,   ');
    if (pCodRetorno > 0) then
      Query.SQL.Add('     CTE_COD_RETORNO = :CTE_COD_RETORNO,           ');
    if (pMsgRetorno <> EmptyStr) then
      Query.SQL.Add('     CTE_MSG_RETORNO = :CTE_MSG_RETORNO,           ');
    Query.SQL.Add('     CTE_CAMINHO_PDF = :CTE_CAMINHO_PDF,           ');
    Query.SQL.Add('     CTE_CAMINHO_XML = :CTE_CAMINHO_XML,           ');
    Query.SQL.Add('     CTE_USUARIO = :CTE_USUARIO,                   ');
    Query.SQL.Add('     CTE_XML = :CTE_XML,                           ');
    Query.SQL.Add('     CTE_LOTE = :CTE_LOTE                          ');
    Query.SQL.Add(' where (CTE_EMPRESA = :CTE_EMPRESA) and            ');
    Query.SQL.Add('       (CTE_CONHEC_TRANSP = :CTE_CONHEC_TRANSP)          ');

    Query.ParamByName('CTE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTE_CONHEC_TRANSP').AsInteger := pIdCTe;

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('CTE_CAMINHO_XML').AsString  := pCaminhoXML;
    Query.ParamByName('CTE_CHAVE_ACESSO').AsString := pChaveAcesso;
    Query.ParamByName('CTE_XML').AsString          := pXML;
    Query.ParamByName('CTE_USUARIO').AsInteger     := TGlobal.GetInstance.UsuId;

    if (pCodRetorno > 0) then
      Query.ParamByName('CTE_COD_RETORNO').AsInteger := pCodRetorno;

    if (pMsgRetorno <> EmptyStr) then
      Query.ParamByName('CTE_MSG_RETORNO').AsString := pMsgRetorno;

    if (pProtocolo <> EmptyStr) then
      Query.ParamByName('CTE_PROTOCOLO_AUT').AsString := pProtocolo;

    if (pRecibo <> EmptyStr) then
      Query.ParamByName('CTE_RECIBO').AsString := pProtocolo;

    if (pDataHora > 0) then
      Query.ParamByName('CTE_DATA_HORA_TRANS').AsDateTime := pDataHora;

    // Se tiver Lote Foi transmitido
    if (pLote > 0) then
    begin
      Query.ParamByName('CTE_LOTE').AsInteger := pLote;
      Query.ParamByName('CTE_CAMINHO_PDF').AsString := pChaveAcesso + '.PDF';
    end;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarDadosCancCTe(pID, pCodRetorno: Integer; pMotivo, pMsgRetorno, pProtocolo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_CONHECIMENTO_TRANSP_CTE                       ');
    Query.SQL.Add(' set                                                     ');
    Query.SQL.Add('     CTE_COD_RETORNO         = :CTE_COD_RETORNO,         ');
    Query.SQL.Add('     CTE_MSG_RETORNO         = :CTE_MSG_RETORNO,         ');
    Query.SQL.Add('     CTE_CAMINHO_XML_CANC    = :CTE_CAMINHO_XML_CANC,    ');
    Query.SQL.Add('     CTE_DATA_HORA_CANC      = :CTE_DATA_HORA_CANC,      ');
    Query.SQL.Add('     CTE_PROTOCOLO_CANC      = :CTE_PROTOCOLO_CANC,      ');
    Query.SQL.Add('     CTE_MOTIVO_CANCELAMENTO = :CTE_MOTIVO_CANCELAMENTO, ');
    Query.SQL.Add('     CTE_USUARIO_CANCEL      = :CTE_USUARIO_CANCEL,      ');
    Query.SQL.Add('     CTE_XML_CANC            = :CTE_XML_CANC             ');
    Query.SQL.Add(' where (CTE_EMPRESA = :CTE_EMPRESA) and                  ');
    Query.SQL.Add('       (CTE_CONHEC_TRANSP = :CTE_CONHEC_TRANSP)          ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('CTE_COD_RETORNO').AsInteger         := pCodRetorno;
    Query.ParamByName('CTE_MSG_RETORNO').AsString          := pMsgRetorno;
    Query.ParamByName('CTE_CAMINHO_XML_CANC').AsString     := pCaminhoXML;
    Query.ParamByName('CTE_DATA_HORA_CANC').AsDateTime     := pDataHora;
    Query.ParamByName('CTE_PROTOCOLO_CANC').AsString       := pProtocolo;
    Query.ParamByName('CTE_MOTIVO_CANCELAMENTO').AsString  := pMotivo;
    Query.ParamByName('CTE_USUARIO_CANCEL').AsInteger      := TGlobal.GetInstance.UsuId;
    Query.ParamByName('CTE_XML_CANC').AsString := pXML;


    Query.ParamByName('CTE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CTE_CONHEC_TRANSP').AsInteger := pID;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarCTe(pTransacao: TFDTransaction);
var
  i : Integer;
  Query: TFDQuery;
begin
  // Gerar as NFes
  DMCTe.ACBrCTe.Conhecimentos.GerarCTe;
  try
    // Salvar o XML no caminho especificado
    for i := 0 to Pred(DMCTe.ACBrCTe.Conhecimentos.Count) do
    begin
      DMCTe.ACBrCTe.Conhecimentos.Items[i].GravarXML;
      // Atualizar os dados de cada NFe
      UClassCTe.AtualizarDadosCTe(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.cCT,
                                  0,
                                  0,
                                  TGlobal.GetInstance.RemovePalavra(UpperCase(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.infCTe.ID), 'CTE'),
                                  EmptyStr,
                                  EmptyStr,
                                  EmptyStr,
                                  DMCTe.ACBrCTe.Conhecimentos.Items[i].NomeArq,
                                  DMCTe.ACBrCTe.Conhecimentos.Items[i].XML,
                                  0,
                                  pTransacao);

      // Impedir erro de chave não informada - CONFERIR
      DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.infCteComp.chave :=  TGlobal.GetInstance.RemovePalavra(UpperCase(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.infCTe.ID), 'CTE');

      // Atualizar Status NF
      UClassCTe.AtualizarStatusCTe(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.cCT, 'S', pTransacao);
    end;
  finally
    // Comitar para subir alteração para o bd
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;

end;

procedure ValidarCTe();
begin
  DMCTe.ACBrCTe.Conhecimentos.Validar;
end;

procedure AssinarCTe();
begin
  DMCTe.ACBrCTe.Conhecimentos.Assinar;
  DMCTe.ACBrCTe.Conhecimentos.GravarXML();
end;

procedure TransmitirCTe(pTransacao: TFDTransaction);
var
  i: Integer;
begin
    try
       DMCTe.ACBrCTe.Enviar(ProximoLoteCTe, False);
    finally
      for i := 0 to Pred(DMCTe.ACBrCTe.Conhecimentos.Count) do
      begin
        // Gravar XML
        DMCTe.ACBrCTe.Conhecimentos.Items[i].GravarXML();

        // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
        // TRANSMISSÃO
        if (DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.cStat > 0) then
          UClassCTe.AtualizarDadosCTe(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.cCT,
                                      DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.cStat,
                                      1,
                                      DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.chCTe,
                                      DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.xMotivo,
                                      DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.nProt,
                                      DMCTe.ACBrCTe.WebServices.Retorno.Recibo,
                                      DMCTe.ACBrCTe.Conhecimentos.Items[i].NomeArq,
                                      DMCTe.ACBrCTe.Conhecimentos.Items[i].XML,
                                      DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.dhRecbto,
                                      pTransacao);
//        else // ERRO
//        if not(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.cStat > 0) then
//            UClassCTe.AtualizarDadosCTe(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.cCT,
//                                        DMCTe.ACBrCTe.WebServices.Retorno.cStat,
//                                        1,
//                                        DMCTe.ACBrCTe.WebServices.Retorno.ChaveCTe,
//                                        DMCTe.ACBrCTe.WebServices.Retorno.xMotivo,
//                                        DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.nProt,
//                                        DMCTe.ACBrCTe.WebServices.Retorno.Recibo,
//                                        DMCTe.ACBrCTe.Conhecimentos.Items[i].NomeArq,
//                                        DMCTe.ACBrCTe.Conhecimentos.Items[i].XML,
//                                        DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.dhRecbto,
//                                        pTransacao);

        // Atualizar Status NF
        if (DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.procCTe.cStat = 100)  then
        begin
          UClassCTe.AtualizarStatusCTe(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.cCT, 'T', pTransacao);
          DMCTe.ACBrCTe.Conhecimentos.Items[i].ImprimirPDF;
        end;
      end;
      // em caso de erro garante que grave no banco os dados que já foram obtidos
      if (pTransacao.Active) then
        pTransacao.CommitRetaining;
      UClassCTE.LimparComponenteCTE;
    end;
end;

function ProximoLoteCTe(): integer;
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
    Query.SQL.Add('     coalesce(tb_emp_conf_nfe.empn_lote_cte, 0) empn_lote_cte ');
    Query.SQL.Add(' from tb_emp_conf_nfe                                ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa) ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open();
    vNumeroLote := Query.FieldByName('empn_lote_cte').AsInteger + 1;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_emp_conf_nfe set                            ');
    Query.SQL.Add('      tb_emp_conf_nfe.empn_lote_cte = :empn_lote_cte   ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa)   ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('empn_lote_cte').AsInteger := vNumeroLote;
    Query.ExecSQL;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;

    result := vNumeroLote;
  finally
    FreeAndNil(Query);
  end;
end;

function PreencherCTe(pIdCte: Integer; pTransacao: TFDTransaction): Boolean;
var
  ok: Boolean;
begin
  ok := True;
  Result := False;
  UClassCTe.AbrirQuery(pIdCte, pTransacao);
  try
   // O código abaixo faz parte da minha aplicação devendo ser feitas as alterações
   // necessárias para ser utilizado na sua.

    with DMCTE.ACBrCTe.Conhecimentos.Add.CTe do
    begin
      //
      // Dados de Identificação do CT-e
      //
      Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUf);
      Ide.cCT  := DMCTe.fdqryTB_CTECTE_ID.AsInteger;
      Ide.CFOP := DMCTe.fdqryTB_CTECTE_CFOP.AsInteger;
      Ide.natOp := DMCTe.fdqryTB_CTECTE_DESC_NAT_OP.AsString;
      Ide.modelo := DMCTe.fdqryTB_CTECTE_MODELO.AsInteger;
      Ide.serie  := DMCTe.fdqryTB_CTECTE_SERIE.AsInteger;
      Ide.nCT    := DMCTe.fdqryTB_CTECTE_NUMERO.AsInteger;
      Ide.dhEmi  := getNow;
      Ide.tpImp  := tiRetrato;
      Ide.indGlobalizado  := tiNao;

      Ide.tpAmb := StrToTpAmb(ok, DMCTe.fdqryTB_CTECTE_AMBIENTE.AsString);
      Ide.tpEmis := StrToTpEmis(ok, DMCTe.fdqryTB_CTECTE_FORMA_EMISSAO.AsString);

      // TpcteTipoCTe = (tcNormal, tcComplemento, tcAnulacao, tcSubstituto);
      Ide.tpCTe := StrTotpCTe(ok, DMCTe.fdqryTB_CTECTE_TIPO.AsString);

      // TpcnProcessoEmissao = (peAplicativoContribuinte, peAvulsaFisco, peAvulsaContribuinte, peContribuinteAplicativoFisco);
      Ide.procEmi := peAplicativoContribuinte;
      Ide.verProc := '1.0';

      // Ide.refCTE:=''; // Chave de Acesso do CT-e Referenciado
      Ide.cMunEnv := DMCTe.fdqryTB_CTECTE_COD_MUN_EMIT.AsInteger;
      Ide.xMunEnv := DMCTe.fdqryTB_CTECTE_DESC_CIDADE_EMIT.AsString;
      Ide.UFEnv   := DMCTe.fdqryTB_CTECTE_UF_EMIT.AsString;

      // TpcteModal = (mdRodoviario, mdAereo, mdAquaviario, mdFerroviario, mdDutoviario);
      Ide.modal :=  StrToTpModal(ok, DMCTe.fdqryTB_CTECTE_MODALIDADE.AsString);

      // TpcteTipoServico = (tsNormal, tsSubcontratacao, tsRedespacho, tsIntermediario);
      Ide.tpServ := StrToTpServ(ok, DMCTe.fdqryTB_CTECTE_TIPO_SERV.AsString);

      // Origem da Prestação
      Ide.cMunIni := DMCTe.fdqryTB_CTECTE_COD_MUN_ORIG.AsInteger;
      Ide.xMunIni := DMCTe.fdqryTB_CTECTE_DESC_CIDADE_ORIG.AsString;
      Ide.UFIni   := DMCTe.fdqryTB_CTECTE_UF_ORIG.AsString;

      // Destino da Prestação
      Ide.cMunFim := DMCTe.fdqryTB_CTECTE_COD_MUN_DEST.AsInteger;
      Ide.xMunFim := DMCTe.fdqryTB_CTECTE_DESC_CIDADE_DEST.AsString;
      Ide.UFFim   := DMCTe.fdqryTB_CTECTE_UF_DEST.AsString;

      // TpcteRetira = (rtSim, rtNao);
      Ide.retira := StrToTpRetira(ok, DMCTe.fdqryTB_CTECTE_RETIRA.AsString);
      Ide.xdetretira:='';

      Ide.Toma03.Toma := StrToTpTomador(ok, DMCTe.fdqryTB_CTECTE_IND_TOMADOR.AsString);

      // Totamdor do Serviço no CTe 4 = Outros
      if (DMCTe.fdqryTB_CTECTE_IND_TOMADOR.AsInteger = 4) then
      begin
        Ide.Toma4.Toma              := tmOutros;
        Ide.Toma4.CNPJCPF           := DMCTe.fdqryTB_CTECLI_CNPJ_CPF.AsString;
        Ide.Toma4.IE                := TGlobal.GetInstance.iif(DMCTe.fdqryTB_CTECLI_TIPO_PESSOA.AsString = 'J', DMCTe.fdqryTB_CTECLI_IE_RG.AsString, 'ISENTO');

        if (DMCTe.fdqryTB_CTECLI_TIPO_PESSOA.AsString = 'F') then
          Ide.indIEToma := inNaoContribuinte
        else
        if (Ide.Toma4.IE = 'ISENTO')  then
          Ide.indIEToma := inNaoContribuinte
        else
          Ide.indIEToma := inContribuinte;

        Ide.Toma4.xNome             := DMCTe.fdqryTB_CTECLI_RSOCIAL_NOME.AsString;
        Ide.Toma4.xFant             := DMCTe.fdqryTB_CTECLI_FANTASIA_APELIDO.AsString;
        Ide.Toma4.fone              := DMCTe.fdqryTB_CTECLI_TELEFONE.AsString;
        Ide.Toma4.EnderToma.xLgr    := DMCTe.fdqryTB_CTECLI_ENDERECO.AsString;
        Ide.Toma4.EnderToma.nro     := DMCTe.fdqryTB_CTECLI_NUMERO.AsString;
        Ide.Toma4.EnderToma.xCpl    := DMCTe.fdqryTB_CTECLI_COMPLEMENTO.AsString;;
        Ide.Toma4.EnderToma.xBairro := DMCTe.fdqryTB_CTECLI_BAIRRO.AsString;
        Ide.Toma4.EnderToma.cMun    := DMCTe.fdqryTB_CTECLI_COD_MUNICIPIO.AsInteger;
        Ide.Toma4.EnderToma.xMun    := DMCTe.fdqryTB_CTECLI_CIDADE_NOME.AsString;
        Ide.Toma4.EnderToma.CEP     := StrToIntDef(DMCTe.fdqryTB_CTECLI_CEP.AsString, 0);
        Ide.Toma4.EnderToma.UF      := DMCTe.fdqryTB_CTECLI_UF.AsString;
        Ide.Toma4.EnderToma.cPais   := 1058;
        Ide.Toma4.EnderToma.xPais   := 'BRASIL';
      end;
     //
     //  Informações Complementares do CTe
     //
//     compl.xCaracAd := Trim(DM_CNT.Conhec2CaracAdTrans.AsString);
//     compl.xCaracSer := Trim(DM_CNT.Conhec2CaracAdServ.AsString);
//     compl.xEmi := Trim(DM_CNT.Conhec2FuncioEmissorCTe.AsString);


  { APENAS MODAL AEREO --------------------------------------------------------
    compl.fluxo.xOrig := Trim(DM_CNT.Conhec2FluxoOrigem.AsString);

     if Trim(DM_CNT.Conhec2FluxoPassagem.AsString)<>''
      then begin
       with compl.fluxo.pass.Add do
        begin
         xPass := Trim(DM_CNT.Conhec2FluxoPassagem.AsString);
        end;
      end;
     compl.fluxo.xDest := Trim(DM_CNT.Conhec2FluxoDestino.AsString);
     compl.fluxo.xRota := Trim(DM_CNT.Conhec2FluxoRota.AsString);
 ------------------------------------------------------------------------------
  *}

  //   compl.Entrega.TipoData:=StrToTpDataPeriodo(okConversao, IntToStr(DM_CNT.Conhec2EntregaTipoData.AsInteger));

  //   case DM_CNT.Conhec2EntregaTipoData.AsInteger of
  //        0: compl.Entrega.semData.tpPer:=tdSemData;
  //    1,2,3: begin
  //            compl.Entrega.comData.tpPer:=StrToTpDataPeriodo(okConversao, IntToStr(DM_CNT.Conhec2EntregaTipoData.AsInteger));
  //            compl.Entrega.comData.dProg:=DM_CNT.Conhec2EntregaDataI.AsDateTime;
  //           end;
  //        4: begin
  //            compl.Entrega.noPeriodo.tpPer:=tdNoPeriodo;
  //            compl.Entrega.noPeriodo.dIni:=DM_CNT.Conhec2EntregaDataI.AsDateTime;
  //            compl.Entrega.noPeriodo.dFim:=DM_CNT.Conhec2EntregaDataF.AsDateTime;
  //           end;
  //   end;

  //   compl.Entrega.TipoHora:=StrToTpHorarioIntervalo(okConversao, IntToStr(DM_CNT.Conhec2EntregaTipoHora.AsInteger));
  //   case DM_CNT.Conhec2EntregaTipoHora.AsInteger of
  //        0: compl.Entrega.semHora.tpHor:=thSemHorario;
  //    1,2,3: begin
  //            compl.Entrega.comHora.tpHor:=StrToTpHorarioIntervalo(okConversao, IntToStr(DM_CNT.Conhec2EntregaTipoHora.AsInteger));
  //            compl.Entrega.comHora.hProg:=StrToTime(DM_CNT.Conhec2EntregaHoraI.AsString);
  //           end;
  //        4: begin
  //            compl.Entrega.noInter.tpHor:=thNoIntervalo;
  //            compl.Entrega.noInter.hIni:=StrToTime(DM_CNT.Conhec2EntregaHoraI.AsString);
  //            compl.Entrega.noInter.hFim:=StrToTime(DM_CNT.Conhec2EntregaHoraF.AsString);
  //           end;
  //   end;
     compl.xObs     := DMCTe.fdqryTB_CTECTE_OBSERVACAO.AsString;

  //   // Obs do Contribuinte
//     if (trim(DMCTe.fdqryTB_CTECTE_OBSERVACAO.AsString) <> EmptyStr) then begin
//       with compl.ObsCont.Add do
//        begin
//         xCampo := '';
//         xTexto := DMCTe.fdqryTB_CTECTE_OBSERVACAO.AsString;
//        end;
//      end;
  //
  //   // Obs para o Fisco
  //   if (trim(DM_CNT.Conhec2ObsFiscoCampo.AsString)<>'') and
  //      (trim(DM_CNT.Conhec2ObsFiscoTexto.AsString)<>'')
  //    then begin
  //     with compl.ObsFisco.Add do
  //      begin
  //       xCampo:=DM_CNT.Conhec2ObsFiscoCampo.AsString;
  //       xTexto:=DM_CNT.Conhec2ObsFiscoTexto.AsString;
  //      end;
  //    end;

     // Dados do Emitente
      Emit.CNPJ              := DMCTe.fdqryTB_CTEEMP_CNPJ.AsString;
      Emit.IE                := DMCTe.fdqryTB_CTEEMP_IE.AsString;
      Emit.xNome             := DMCTe.fdqryTB_CTEEMP_RAZAO_SOCIAL.AsString;
      Emit.xFant             := DMCTe.fdqryTB_CTEEMP_FANTASIA.AsString;
      Emit.EnderEmit.xLgr    := DMCTe.fdqryTB_CTEEMP_ENDERECO.AsString;
      Emit.EnderEmit.nro     := DMCTe.fdqryTB_CTEEMP_NUMERO.AsString;
      Emit.EnderEmit.xCpl    := DMCTe.fdqryTB_CTEEMP_COMPLEMENTO.AsString;
      Emit.EnderEmit.xBairro := DMCTe.fdqryTB_CTEEMP_BAIRRO.AsString;
      Emit.EnderEmit.cMun    := DMCTe.fdqryTB_CTECID_CODIGO_MUNICIPIO.AsInteger;
      Emit.EnderEmit.xMun    := DMCTe.fdqryTB_CTECID_NOME.AsString;
      Emit.EnderEmit.UF      := DMCTe.fdqryTB_CTEEST_SIGLA.AsString;
      Emit.EnderEmit.CEP     := DMCTe.fdqryTB_CTEEMP_CEP.AsInteger;
      Emit.EnderEmit.fone    := DMCTe.fdqryTB_CTEEMP_TELEFONE.AsString;

     //  Dados do Remetente

      if (DMCTe.fdqryTB_CTECTE_REMETENTE.AsInteger > 0) then
      begin
        UClassCTE.AbrirQueryPessoa(DMCTe.fdqryTB_CTECTE_REMETENTE.AsInteger);
        try
          Rem.xNome             := DMCTe.fdqryTB_CTE_PESSOACTP_NOME.AsString;
          Rem.xFant             := DMCTe.fdqryTB_CTE_PESSOACTP_FANTASIA.AsString;
          Rem.EnderReme.xLgr    := DMCTe.fdqryTB_CTE_PESSOACTP_ENDERECO.AsString;
          Rem.EnderReme.nro     := DMCTe.fdqryTB_CTE_PESSOACTP_NUMERO.AsString;
          Rem.EnderReme.xCpl    := DMCTe.fdqryTB_CTE_PESSOACTP_COMPLEMENTO.AsString;
          Rem.EnderReme.xBairro := DMCTe.fdqryTB_CTE_PESSOACTP_BAIRRO.AsString;
          Rem.EnderReme.cMun    := DMCTe.fdqryTB_CTE_PESSOACTP_COD_MUNICIPIO.AsInteger;
          Rem.EnderReme.xMun    := DMCTe.fdqryTB_CTE_PESSOACTP_CIDADE_NOME.AsString;
          Rem.EnderReme.CEP     := DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsInteger;
          Rem.EnderReme.UF      := DMCTe.fdqryTB_CTE_PESSOACTP_UF.AsString;
          Rem.EnderReme.cPais   := DMCTe.fdqryTB_CTE_PESSOACTP_COD_PAIS.AsInteger;
          Rem.EnderReme.xPais   := DMCTe.fdqryTB_CTE_PESSOACTP_NOME_PAIS.AsString;
          Rem.CNPJCPF           := DMCTe.fdqryTB_CTE_PESSOACTP_CNPJ_CPF.AsString;
          Rem.IE                := DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString;
          Rem.fone              := DMCTe.fdqryTB_CTE_PESSOACTP_TELEFONE.AsString;

          if (DMCte.fdqryTB_CTECTE_IND_TOMADOR.AsInteger = 0) then
          begin
            if (DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString = 'ISENTO')  then
              Ide.indIEToma := inNaoContribuinte
            else
              Ide.indIEToma := inContribuinte;
          end;
        finally
          DMCTe.fdqryTB_CTE_PESSOA.Close;
        end;
      end;
       //  Dados do Destinatario
      if (DMCTe.fdqryTB_CTECTE_DESTINATARIO.AsInteger > 0) then
      begin
        UClassCTE.AbrirQueryPessoa(DMCTe.fdqryTB_CTECTE_DESTINATARIO.AsInteger);
        try
          Dest.xNome             := DMCTe.fdqryTB_CTE_PESSOACTP_NOME.AsString;
          Dest.EnderDest.xLgr    := DMCTe.fdqryTB_CTE_PESSOACTP_ENDERECO.AsString;
          Dest.EnderDest.nro     := DMCTe.fdqryTB_CTE_PESSOACTP_NUMERO.AsString;
          Dest.EnderDest.xCpl    := DMCTe.fdqryTB_CTE_PESSOACTP_COMPLEMENTO.AsString;
          Dest.EnderDest.xBairro := DMCTe.fdqryTB_CTE_PESSOACTP_BAIRRO.AsString;
          Dest.EnderDest.cMun    := DMCTe.fdqryTB_CTE_PESSOACTP_COD_MUNICIPIO.AsInteger;
          Dest.EnderDest.xMun    := DMCTe.fdqryTB_CTE_PESSOACTP_CIDADE_NOME.AsString;
          Dest.EnderDest.CEP     := DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsInteger;
          Dest.EnderDest.UF      := DMCTe.fdqryTB_CTE_PESSOACTP_UF.AsString;
          Dest.EnderDest.cPais   := DMCTe.fdqryTB_CTE_PESSOACTP_COD_PAIS.AsInteger;
          Dest.EnderDest.xPais   := DMCTe.fdqryTB_CTE_PESSOACTP_NOME_PAIS.AsString;
          Dest.CNPJCPF           := DMCTe.fdqryTB_CTE_PESSOACTP_CNPJ_CPF.AsString;
          Dest.IE                := DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString;
          Dest.fone              := DMCTe.fdqryTB_CTE_PESSOACTP_TELEFONE.AsString;
          Dest.ISUF              := DMCTe.fdqryTB_CTE_PESSOACTP_ISUF.AsString;

          if (DMCte.fdqryTB_CTECTE_IND_TOMADOR.AsInteger = 3) then
          begin
            if (DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString = 'ISENTO')  then
              Ide.indIEToma := inNaoContribuinte
            else
              Ide.indIEToma := inContribuinte;
          end;
        finally
          DMCTe.fdqryTB_CTE_PESSOA.Close;
        end;

       // Local de Entrega
      //  if trim(DM_CNT.Conhec2CNPJEnt.AsString)<>''
      //   then begin
      //
      //    if copy(DM_CTA.PessoaFJCGC.AsString,10,4)<>'0000'
      //     then Dest.locEnt.CNPJCPF := Copy(DM_CTA.PessoaFJCGC.AsString, 2, 14)
      //     else Dest.locEnt.CNPJCPF := Copy(DM_CTA.PessoaFJCGC.AsString, 1, 9) +
      //                       Copy(DM_CTA.PessoaFJCGC.AsString, 14, 2);
      //
      //    Dest.locEnt.xNome:=DM_CTA.PessoaFJRSocial.AsString;
      //    Dest.locEnt.xLgr:=DM_CTA.PessoaFJEndereco.AsString;
      //    Dest.locEnt.nro:=DM_CTA.PessoaFJNumero.AsString;
      //    Dest.locEnt.xCpl:=DM_CTA.PessoaFJComplemento.AsString;
      //    Dest.locEnt.xBairro:=DM_CTA.PessoaFJBairro.AsString;
      //    CodigoMunicipio:=DM_CTA.PessoaFJCodigoEstado.AsInteger * 100000 +
      //                   DM_CTA.PessoaFJCodigoMunicipio.AsInteger;
      //    Dest.locEnt.cMun:=CodigoMunicipio;
      //    Dest.locEnt.xMun:=DM_CTA.PessoaFJCidade.AsString;
      //    Dest.locEnt.UF:=DM_CTA.PessoaFJEstado.AsString;
      //   end;
      end;

      if (DMCTe.fdqryTB_CTECTE_SEGURADORA.AsInteger > 0) then
      begin
        with infCTeNorm.seg.Add do
        begin
          case DMCTe.fdqryTB_CTECTE_SEG_RESP.AsInteger of
            0: respSeg:=rsRemetente;
            1: respSeg:=rsExpedidor;
            2: respSeg:=rsRecebedor;
            3: respSeg:=rsDestinatario;
            4: respSeg:=rsEmitenteCTe;
            5: respSeg:=rsTomadorServico;
          end;
          xSeg := Copy(trim(DMCTe.fdqryTB_CTECTE_SEG_NOME.AsString), 1, 30);
          nApol := Copy(trim(DMCTe.fdqryTB_CTECTE_SEG_APOLICE.AsString), 1, 20);
          nAver := DMCTe.fdqryTB_CTECTE_SEG_AVERBACAO.AsString;
        end;
      end;

     //  Dados do Expedidor
      if (DMCTe.fdqryTB_CTECTE_EXPEDIDOR.AsInteger > 0) then
      begin
        UClassCTE.AbrirQueryPessoa(DMCTe.fdqryTB_CTECTE_EXPEDIDOR.AsInteger);
        try
          Exped.xNome              := DMCTe.fdqryTB_CTE_PESSOACTP_NOME.AsString;
          Exped.EnderExped.xLgr    := DMCTe.fdqryTB_CTE_PESSOACTP_ENDERECO.AsString;
          Exped.EnderExped.nro     := DMCTe.fdqryTB_CTE_PESSOACTP_NUMERO.AsString;
          Exped.EnderExped.xCpl    := DMCTe.fdqryTB_CTE_PESSOACTP_COMPLEMENTO.AsString;
          Exped.EnderExped.xBairro := DMCTe.fdqryTB_CTE_PESSOACTP_BAIRRO.AsString;
          Exped.EnderExped.cMun    := DMCTe.fdqryTB_CTE_PESSOACTP_COD_MUNICIPIO.AsInteger;
          Exped.EnderExped.xMun    := DMCTe.fdqryTB_CTE_PESSOACTP_CIDADE_NOME.AsString;
          Exped.EnderExped.CEP     := DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsInteger;
          Exped.EnderExped.UF      := DMCTe.fdqryTB_CTE_PESSOACTP_UF.AsString;
          Exped.EnderExped.cPais   := DMCTe.fdqryTB_CTE_PESSOACTP_COD_PAIS.AsInteger;
          Exped.EnderExped.xPais   := DMCTe.fdqryTB_CTE_PESSOACTP_NOME_PAIS.AsString;
          Exped.CNPJCPF            := DMCTe.fdqryTB_CTE_PESSOACTP_CNPJ_CPF.AsString;
          Exped.IE                 := DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString;
          Exped.fone               := DMCTe.fdqryTB_CTE_PESSOACTP_TELEFONE.AsString;

          if (DMCte.fdqryTB_CTECTE_IND_TOMADOR.AsInteger = 1) then
          begin
            if (DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString = 'ISENTO')  then
              Ide.indIEToma := inNaoContribuinte
            else
              Ide.indIEToma := inContribuinte;
          end;
        finally
          DMCTe.fdqryTB_CTE_PESSOA.Close;
        end;
      end;

      //  Dados do Recebedor
      if (DMCTe.fdqryTB_CTECTE_RECEBEDOR.AsInteger > 0) then
      begin
        UClassCTE.AbrirQueryPessoa(DMCTe.fdqryTB_CTECTE_RECEBEDOR.AsInteger);
        try
          Receb.xNome              := DMCTe.fdqryTB_CTE_PESSOACTP_NOME.AsString;
          Receb.enderReceb.xLgr    := DMCTe.fdqryTB_CTE_PESSOACTP_ENDERECO.AsString;
          Receb.EnderReceb.nro     := DMCTe.fdqryTB_CTE_PESSOACTP_NUMERO.AsString;
          Receb.EnderReceb.xCpl    := DMCTe.fdqryTB_CTE_PESSOACTP_COMPLEMENTO.AsString;
          Receb.EnderReceb.xBairro := DMCTe.fdqryTB_CTE_PESSOACTP_BAIRRO.AsString;
          Receb.EnderReceb.cMun    := DMCTe.fdqryTB_CTE_PESSOACTP_COD_MUNICIPIO.AsInteger;
          Receb.EnderReceb.xMun    := DMCTe.fdqryTB_CTE_PESSOACTP_CIDADE_NOME.AsString;
          Receb.EnderReceb.CEP     := DMCTe.fdqryTB_CTE_PESSOACTP_CEP.AsInteger;
          Receb.EnderReceb.UF      := DMCTe.fdqryTB_CTE_PESSOACTP_UF.AsString;
          Receb.EnderReceb.cPais   := DMCTe.fdqryTB_CTE_PESSOACTP_COD_PAIS.AsInteger;
          Receb.EnderReceb.xPais   := DMCTe.fdqryTB_CTE_PESSOACTP_NOME_PAIS.AsString;
          Receb.CNPJCPF            := DMCTe.fdqryTB_CTE_PESSOACTP_CNPJ_CPF.AsString;
          Receb.IE                 := DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString;
          Receb.fone               := DMCTe.fdqryTB_CTE_PESSOACTP_TELEFONE.AsString;

          if (DMCte.fdqryTB_CTECTE_IND_TOMADOR.AsInteger = 2) then
          begin
            if (DMCTe.fdqryTB_CTE_PESSOACTP_IE.AsString = 'ISENTO')  then
              Ide.indIEToma := inNaoContribuinte
            else
              Ide.indIEToma := inContribuinte;
          end;
        finally
          DMCTe.fdqryTB_CTE_PESSOA.Close;
        end;
      end;

     // Relação das Notas Fiscais
      DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.FetchAll;
      DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.First;
      while not(DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Eof) do
      begin
        if (DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TIPO.AsString = 'NF') then
        begin
          // Nota Fiscal
          with infCTeNorm.infDoc.InfNF.Add do
          begin
//              nRoma := DM_CNT.NotasRomaneioNF.AsString;
//              nPed  := DM_CNT.NotasPedidoNF.AsString;
//              serie := DM_CNT.NotasSerieNF.AsString;
//              nDoc  := DM_CNT.NotasNumeroNF.AsString;
//              dEmi  := DM_CNT.NotasEmissaoNF.AsDateTime;
//              vBC   := RoundTo(DM_CNT.NotasValorBCICMS.AsFloat, -2);
//              vICMS := RoundTo(DM_CNT.NotasValorICMS.AsFloat, -2);
//              vBCST := RoundTo(DM_CNT.NotasValorBCICMSST.AsFloat, -2);
//              vST   := RoundTo(DM_CNT.NotasValorICMSST.AsFloat, -2);
//              vProd := RoundTo(DM_CNT.NotasValorProdutos.AsFloat, -2);
//              vNF   := RoundTo(DM_CNT.NotasValorNF.AsFloat, -2);
//              nCFOP := DM_CNT.NotasCFOPNF.AsInteger;
//              nPeso := RoundTo(DM_CNT.NotasPesoKg.AsFloat, -2);
//              PIN   := DM_CNT.NotasPinSuframa.AsString;
//
//            // Local de Retirada
//
//              if trim(DM_CNT.NotasCNPJRet.AsString)<>''
//              then begin
//                DM_CTA.PessoaFJ.Close;
//                DM_CTA.PessoaFJ.SQL.Clear;
//                DM_CTA.PessoaFJ.SQL.Add('Select * From Sis_PessoaFJ');
//                DM_CTA.PessoaFJ.SQL.Add('Where CGC = :xCGC');
//                DM_CTA.PessoaFJ.Params[0].AsString:=DM_CNT.NotasCNPJRet.AsString;
//                DM_CTA.PessoaFJ.Active:=True;
//                DM_CTA.PessoaFJ.Open;
//
//                if copy(DM_CTA.PessoaFJCGC.AsString,10,4)<>'0000'
//                 then locRet.CNPJCPF := Copy(DM_CTA.PessoaFJCGC.AsString, 2, 14)
//                 else locRet.CNPJCPF := Copy(DM_CTA.PessoaFJCGC.AsString, 1, 9) +
//                        Copy(DM_CTA.PessoaFJCGC.AsString, 14, 2);
//
//                locRet.xNome:=DM_CTA.PessoaFJRSocial.AsString;
//                locRet.xLgr:=DM_CTA.PessoaFJEndereco.AsString;
//                locRet.nro:=DM_CTA.PessoaFJNumero.AsString;
//                locRet.xCpl:=DM_CTA.PessoaFJComplemento.AsString;
//                locRet.xBairro:=DM_CTA.PessoaFJBairro.AsString;
//                CodigoMunicipio:=DM_CTA.PessoaFJCodigoEstado.AsInteger * 100000 +
//                    DM_CTA.PessoaFJCodigoMunicipio.AsInteger;
//                locRet.cMun:=CodigoMunicipio;
//                locRet.xMun:=DM_CTA.PessoaFJCidade.AsString;
//                locRet.UF:=DM_CTA.PessoaFJEstado.AsString;
//              end;
          end;
        end
        else
        if (DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TIPO.AsString = 'NFE') then
        begin
          // Nota Fiscal Eletrônica
          with infCTeNorm.infDoc.infNFe.Add do
          begin
            chave := DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO.AsString;
            PIN   := DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PIN.AsString;
          end;
        end
        else
        if (DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TIPO.AsString = 'OUT') then
        begin
          // Outros Tipos de Documentos
          with infCTeNorm.infDoc.InfOutros.Add do
          begin
//              tpDoc := tdDeclaracao;
//              descOutros := DM_CNT.NotasDescricao.AsString;
//              nDoc     := DM_CNT.NotasNumeroNF.AsString;
//              dEmi     := DM_CNT.NotasEmissaoNF.AsDateTime;
//              vDocFisc := RoundTo(DM_CNT.NotasValorNF.AsFloat, -2);
          end;
        end;
        DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Next;
      end;
      //  Valores da Prestação de Serviço
      vPrest.vTPrest := DMCTe.fdqryTB_CTECTE_VALOR_TOTAL.AsCurrency;
      vPrest.vRec    := DMCTe.fdqryTB_CTECTE_VALOR_RECEBER.AsCurrency;

      // Relação dos Componentes da Prestação de Serviço
      DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.FetchAll;
      DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.First;
      while not(DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.EOF) do
      begin
        with vPrest.comp.Add do
        begin
          xNome := DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_DESCRICAO.AsString;
          vComp := DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_VALOR.AsCurrency;
        end;
        DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Next;
      end;

     //  Valores dos Impostos
     // TpcnCSTIcms = (cst00, cst10, cst20, cst30, cst40, cst41, cst45, cst50, cst51, cst60, cst70, cst80, cst81, cst90);
     // 80 e 81 apenas para CTe
      case AnsiIndexStr( DMCTe.fdqryTB_CTECTE_ICMS_CST.AsString, ['00', '20', '40', '41', '51', '60', '90']) of
      0: begin
          Imp.ICMS.SituTrib     := cst00;
          Imp.ICMS.ICMS00.CST   := cst00; // Tributação Normal ICMS
          Imp.ICMS.ICMS00.vBC   := DMCTe.fdqryTB_CTECTE_ICMS_BC.AsCurrency;
          Imp.ICMS.ICMS00.pICMS := DMCTe.fdqryTB_CTECTE_ICMS_ALIQ.AsCurrency;
          Imp.ICMS.ICMS00.vICMS := DMCTe.fdqryTB_CTECTE_ICMS_VALOR.AsCurrency;
         end;
      1: begin
          Imp.ICMS.SituTrib      := cst20;
          Imp.ICMS.ICMS20.CST    := cst20; // Tributação com BC reduzida do ICMS
          Imp.ICMS.ICMS20.pRedBC := DMCTe.fdqryTB_CTECTE_ICMS_RED_ALIQ.AsCurrency;
          Imp.ICMS.ICMS20.vBC    := DMCTe.fdqryTB_CTECTE_ICMS_BC.AsCurrency;
          Imp.ICMS.ICMS20.pICMS  := DMCTe.fdqryTB_CTECTE_ICMS_ALIQ.AsCurrency;
          Imp.ICMS.ICMS20.vICMS  := DMCTe.fdqryTB_CTECTE_ICMS_VALOR.AsCurrency;
         end;
      2: begin
          Imp.ICMS.SituTrib  := cst40;
          Imp.ICMS.ICMS45.CST := cst40; // ICMS Isento
         end;
      3: begin
          Imp.ICMS.SituTrib  := cst41;
          Imp.ICMS.ICMS45.CST := cst41; // ICMS não Tributada
         end;
      4: begin
          Imp.ICMS.SituTrib  := cst51;
          Imp.ICMS.ICMS45.CST := cst51; // ICMS diferido
         end;
      5: begin
          Imp.ICMS.SituTrib          := cst60;
          Imp.ICMS.ICMS60.CST        := cst60; // ICMS cobrado anter.por ST
          Imp.ICMS.ICMS60.vBCSTRet   := DMCTe.fdqryTB_CTECTE_ICMS_BC.AsCurrency;
          Imp.ICMS.ICMS60.pICMSSTRet := DMCTe.fdqryTB_CTECTE_ICMS_ALIQ.AsCurrency;
          Imp.ICMS.ICMS60.vICMSSTRet := DMCTe.fdqryTB_CTECTE_ICMS_VALOR.AsCurrency;
          Imp.ICMS.ICMS60.vCred      := DMCTe.fdqryTB_CTECTE_ICMS_CRED_VALOR.AsCurrency;
         end;
      6: begin
          Imp.ICMS.SituTrib      := cst90;
          Imp.ICMS.ICMS90.CST    := cst90; // ICMS Outros
          Imp.ICMS.ICMS90.pRedBC := DMCTe.fdqryTB_CTECTE_ICMS_RED_ALIQ.AsCurrency;
          Imp.ICMS.ICMS90.vBC    := DMCTe.fdqryTB_CTECTE_ICMS_BC.AsCurrency;
          Imp.ICMS.ICMS90.pICMS  := DMCTe.fdqryTB_CTECTE_ICMS_ALIQ.AsCurrency;
          Imp.ICMS.ICMS90.vICMS  := DMCTe.fdqryTB_CTECTE_ICMS_VALOR.AsCurrency;
          Imp.ICMS.ICMS90.vCred  := DMCTe.fdqryTB_CTECTE_ICMS_CRED_VALOR.AsCurrency;
         end;
      end;

      if (DMCTe.fdqryTB_CTECTE_ICMS_CST.AsString = 'UF') then
      begin
        Imp.ICMS.SituTrib := cstICMSOutraUF;
        Imp.ICMS.ICMSOutraUF.CST := cstICMSOutraUF;
        Imp.ICMS.ICMSOutraUF.pRedBCOutraUF := DMCTe.fdqryTB_CTECTE_ICMS_RED_ALIQ.AsCurrency;
        Imp.ICMS.ICMSOutraUF.vBCOutraUF    := DMCTe.fdqryTB_CTECTE_ICMS_BC.AsCurrency;
        Imp.ICMS.ICMSOutraUF.pICMSOutraUF  := DMCTe.fdqryTB_CTECTE_ICMS_BC.AsCurrency;
      end;

      if (DMCTe.fdqryTB_CTECTE_ICMS_CST.AsString = 'SN') then
      begin
        Imp.ICMS.SituTrib := cstICMSSN;
        Imp.ICMS.ICMSSN.indSN := 1;
      end;

      // Informação de Partilha de ICMS entre estados
      if (DMCTe.fdqryTB_CTECTE_ICMS_ALIQ_DEST.AsCurrency > 0) then
      begin
        imp.ICMSUFFim.vBCUFFim       := DMCTe.fdqryTB_CTECTE_ICMS_BC_DEST.AsCurrency;
        imp.ICMSUFFim.pICMSUFFim     := DMCTe.fdqryTB_CTECTE_ICMS_ALIQ_DEST.AsCurrency;
        imp.ICMSUFFim.vICMSUFFim     := DMCTe.fdqryTB_CTECTE_ICMS_VALOR_DEST.AsCurrency;
        imp.ICMSUFFim.pICMSInter     := DMCTe.fdqryTB_CTECTE_ICMS_ALIQ_INTER.AsCurrency;
        imp.ICMSUFFim.vICMSUFIni     := DMCTe.fdqryTB_CTECTE_ICMS_VALOR_ORIGEM.AsCurrency;
        imp.ICMSUFFim.pICMSInterPart := DMCTe.fdqryTB_CTECTE_ICMS_PARTILHA.AsCurrency;
        imp.ICMSUFFim.pFCPUFFim      := DMCTe.fdqryTB_CTECTE_FCP_ALIQ.AsCurrency;
        imp.ICMSUFFim.vFCPUFFim      := DMCTe.fdqryTB_CTECTE_FCP_VALOR.AsCurrency;
      end;

      //  Informações da Carga
      if (DMCTe.fdqryTB_CTECTE_VALOR_TOTAL.AsCurrency > 0) then
        infCTeNorm.infCarga.vCarga  := DMCTe.fdqryTB_CTECTE_VALOR_CARGA.AsCurrency;

      infCTeNorm.infCarga.proPred := DMCTe.fdqryTB_CTECTE_PROD_PRED.AsString;
      infCTeNorm.infCarga.xOutCat := DMCTe.fdqryTB_CTECTE_OUT_CAT.AsString;

      // UnidMed = (uM3,uKG, uTON, uUNIDADE, uLITROS);
      DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.FetchAll;
      DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.First;
      while not(DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.EOF) do
      begin
        with infCTeNorm.infCarga.InfQ.Add do
        begin
         cUnid  := StrToUnidMed(ok, DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_UNIDADE.AsString);
         tpMed  := DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_DESC_MEDIDA.AsString;
         qCarga := DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_QUANTIDADE.AsCurrency;
        end;
        DMCTe.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Next;
      end;

  //
  //   //
  //   //  Informações da Seguradora
      if (DMCTe.fdqryTB_CTECTE_SEGURADORA.AsInteger > 0) then
      begin
        with infCTeNorm.seg.Add do
        begin
          case DMCTe.fdqryTB_CTECTE_SEG_RESP.AsInteger of
            0: respSeg:=rsRemetente;
            1: respSeg:=rsExpedidor;
            2: respSeg:=rsRecebedor;
            3: respSeg:=rsDestinatario;
            4: respSeg:=rsEmitenteCTe;
            5: respSeg:=rsTomadorServico;
          end;
          xSeg := Copy(trim(DMCTe.fdqryTB_CTECTE_SEG_NOME.AsString), 1, 30);
          nApol := Copy(trim(DMCTe.fdqryTB_CTECTE_SEG_APOLICE.AsString), 1, 20);
          nAver := DMCTe.fdqryTB_CTECTE_SEG_AVERBACAO.AsString;
        end;
      end;
      //  Dados do Modal Rodoviário
      if (DMCTe.fdqryTB_CTECTE_MODALIDADE.AsInteger = 1) then
      begin
        infCTeNorm.Rodo.RNTRC := DMCTe.fdqryTB_CTECTE_RNTRC.AsString;
//       Rodo.dPrev:=(DM_CNT.Conhec2Data.AsDateTime+1);
      end;

  //
  //   // TpcteLocacao = (ltNao, ltsim);
      infCTeNorm.Rodo.Lota:=ltNao;

     //
     //  Informações do Detalhamento do CTe do tipo Anulação de Valores
     //

     // infCTeAnuEnt.dEmi:=DM_CNT.Conhec2Data.AsDateTime;
     // infCTeAnuEnt.chCTe:='';

    end;
    UClassCTe.FecharQuery;
  except
    on E: Exception do
    begin
      UClassCTe.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
    end;
  end;
end;

procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
begin
  ACBrUtil.WriteToTXT( PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml',
                        ACBrUtil.ConverteXMLtoUTF8( RetWS ), False, False);
  MyWebBrowser.Navigate(PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml');
end;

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
  if (pXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');
  DMCTe.ACBrCTe.Configuracoes.WebServices.AguardarConsultaRet := 20000;
  DMCTe.ACBrCTe.Configuracoes.WebServices.TimeOut := 20000;

  UClassCTE.LimparComponenteCTE;
  UClassCTe.CarregarComponenteCTeComXML(pXML);

  DMCTe.ACBrCTe.EventoCTe.idLote := 1;
  with DMCTe.ACBrCTe.EventoCTe.Evento.Add do
  begin
     infEvento.CNPJ   := TGlobal.GetInstance.EmpCnpj;
     infEvento.dhEvento := getNow;
     infEvento.tpEvento := teCCe;
     infEvento.nSeqEvento := pSeq;
//     infEvento.detEvento.infCorrecao. := pCorrecao;
  end;
  try
    if (DMCTe.ACBrCTe.EnviarEvento(1)) then
    begin

        if not(DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat in [135, 136]) then
        begin
          raise Exception.Create('Ocorreu o seguinte erro ao enviar a carta de correção:'  + sLineBreak +
            'Código: ' + IntToStr(DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat) + sLineBreak +
            'Descrição: ' + DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.xMotivo);
        end;
        // Salvar Retornos

        UClassCTe.AtualizarDadosCartaCorrecao(DMCTe.ACBrCTe.Conhecimentos.Items[0].CTe.Ide.cCT,
                                              pSeq,
                                              DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt,
                                              DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.NomeArquivo,
                                              DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML,
                                              DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento,
                                              pTransacao);
      // Salvar PDF
      DMCTe.ACBrCTe.ImprimirEventoPDF;
    end;
  finally
    DMCTe.ACBrCTe.Configuracoes.WebServices.AguardarConsultaRet := 5000;
    DMCTe.ACBrCTe.Configuracoes.WebServices.TimeOut := 5000;
    // Comitar para subir alteração para o bd
    UClassCTE.LimparComponenteCTE;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;
end;

procedure InutilizarConhecimentos(pSerie, pNrInicial, pNrFinal, pAno, pUsuario: Integer; pModelo, pJustificativa: string);
begin
  // inutiliza na Sefaz
  try
    DMCTe.ACBrCTe.Configuracoes.WebServices.AguardarConsultaRet := 20000;
    DMCTe.ACBrCTe.Configuracoes.WebServices.TimeOut := 20000;
    DMCTe.ACBrCTe.WebServices.Inutiliza(TGlobal.GetInstance.EmpCnpj,
                                                         pJustificativa,
                                                        pAno,
                                                        StrToInt(pModelo),
                                                        pSerie,
                                                        pNrInicial,
                                                        pNrFinal);
  finally
    DMCTe.ACBrCTe.Configuracoes.WebServices.AguardarConsultaRet := 5000;
    DMCTe.ACBrCTe.Configuracoes.WebServices.TimeOut := 5000;
  end;
end;

procedure ImprimirInutilizacao(pXML: String);
begin
  if not(DMCTe.ACBrCTe.InutCTe.LerXMLFromString(pXML)) then
    raise Exception.Create('Não foi possível carregar XML de inutilização - VERIFIQUE');
  DMCTe.ACBrCTe.ImprimirInutilizacao;
end;

procedure ImprimeDacte();
var
  vArquivoXml: string;
begin
  try
    if not(DMCTe.ACBrCTe.Conhecimentos.Count > 0) then
    begin
      raise Exception.Create('Não existe CTe à ser impressa - VERIFIQUE');
    end;

    DMCTe.ACBrCTe.Conhecimentos.Imprimir;
  except
    on E: Exception do
    begin
      UClassCTe.FecharQuery;
      raise Exception.Create('Erro ao Preencher Dados Conhecimento Transporte: '+E.Message);
    end;
  end;
end;

procedure ConsultarSituacaoXMLSefaz(pXML: String);
begin
  if (pXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');
  UClassCTe.LimparComponenteCTe();
  UClassCTe.CarregarComponenteCTeComXML(pXML);
  DMCTe.ACBrCTe.Consultar;
end;

procedure CancelarCTe(pXML, pMotivo: String; pTransacao: TFDTransaction);
begin
  if (pXML = EmptyStr)  then
    raise Exception.Create('Caminho do XML está vazio');
  LimparComponenteCTe;

  UClassCTe.CarregarComponenteCTeComXML(pXML);

  DMCTe.ACBrCTe.EventoCTe.idLote := 1;
  with DMCTe.ACBrCTe.EventoCTe.Evento.Add do
  begin
    infEvento.dhEvento := getNow;
    infEvento.tpEvento := teCancelamento;
    infEvento.detEvento.xJust := pMotivo;
  end;
  try
    if (DMCTe.ACBrCTe.EnviarEvento(1)) then
    begin
      DMCTe.ACBrCTe.Consultar;

      UClassCTe.AtualizarDadosCancCTe(DMCTe.ACBrCTe.Conhecimentos.Items[0].CTe.Ide.cCT,
                                      DMCTe.ACBrCTe.WebServices.Consulta.cStat,
                                      pMotivo,
                                      DMCTe.ACBrCTe.WebServices.Consulta.xMotivo,
                                      DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt,
                                      DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.NomeArquivo,
                                      DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML,
                                      DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento,
                                      pTransacao);

      // Atualiza Status
      UClassCTe.AtualizarStatusCTe(DMCTe.ACBrCTe.Conhecimentos.Items[0].CTe.Ide.cCT, 'C', pTransacao);

      // Salvar PDF
      DMCTe.ACBrCTe.ImprimirEventoPDF;
    end
    else
      raise Exception.Create('Conhecimento de Transporte não foi Cancelada: ' + LineBreak + IntToStr(DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.cStat) + DMCTe.ACBrCTe.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XMotivo);

  finally
    // Comitar para subir alteração para o bd
    UClassCTE.LimparComponenteCTE;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  end;
end;

procedure CarregarComponenteCTeComXML(pXML: string);
begin
  if not(DMCTe.ACBrCTe.Conhecimentos.LoadFromString(pXML)) then
    raise Exception.Create('Não foi possível Carregar XML. ' + sLineBreak);
end;

procedure ImprimiEvento(pXML, pXMLEvento: string);
begin
  UClassCTe.LimparComponenteCTe();
  UClassCTe.CarregarComponenteCTeComXML(pXML);
  DMCTe.ACBrCTe.EventoCTe.LerXMLFromString(pXMLEvento);

  DMCTe.ACBrCTe.ImprimirEvento;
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
    Query.SQL.Add('    tb_cliente.cli_email                                                  ');
    Query.SQL.Add(' from tb_conhecimento_transp                                                     ');
    Query.SQL.Add('   inner join tb_cliente on (tb_conhecimento_transp.cte_empresa = tb_cliente.cli_empresa) and (tb_conhecimento_transp.cte_tomador = tb_cliente.cli_id) ');
    Query.SQL.Add(' where                                                                   ');
    Query.SQL.Add('   (                                                                     ');
    Query.SQL.Add('      (tb_conhecimento_transp.cte_empresa = :cte_empresa)                          ');
    Query.SQL.Add('   and                                                                   ');
    Query.SQL.Add('      (tb_conhecimento_transp.cte_id = :cte_id)                                    ');
    Query.SQL.Add('   )                                                                     ');
    Query.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cte_id').AsInteger := pNota;
    Query.Open();
    Result := Query.FieldByName('cli_email').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarEnvioEmailCTe(pCTe: Integer; pEmail: String; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_conhecimento_transp set                              ');
    Query.SQL.Add('   tb_conhecimento_transp.cte_email_enviado = :cte_email_enviado,   ');
    Query.SQL.Add('   tb_conhecimento_transp.cte_email_dest    = :cte_email_dest       ');
    Query.SQL.Add(' where (cte_empresa = :cte_empresa) and          ');
    Query.SQL.Add('       (cte_id = :cte_id)                         ');
    Query.ParamByName('cte_email_enviado').AsString := 'S';
    Query.ParamByName('cte_email_dest').AsString    := pEmail;
    Query.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cte_id').AsInteger := pCTe;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ConfigurarEnvioEmail();
begin
  if (TGlobal.GetInstance.EmpnEmailUsuario <> EmptyStr) then
  begin
    DMCTe.ACBrMailCTe.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
    DMCTe.ACBrMailCTe.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
    DMCTe.ACBrMailCTe.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMCTe.ACBrMailCTe.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
    DMCTe.ACBrMailCTe.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMCTe.ACBrMailCTe.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMCTe.ACBrMailCTe.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
    DMCTe.ACBrMailCTe.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMCTe.ACBrMailCTe.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMCTe.ACBrMailCTe.FromName := TGlobal.GetInstance.EmpnEmailAssunto;                     //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end
  else
  begin
    DMCTe.ACBrMailCTe.Host := 'smtp.gmail.com';
    DMCTe.ACBrMailCTe.Port := '465';
    DMCTe.ACBrMailCTe.Username := 'controlenfeparmasoft@gmail.com';
    DMCTe.ACBrMailCTe.Password := 'PARMA1234';
    DMCTe.ACBrMailCTe.From := 'controlenfeparmasoft@gmail.com';
    DMCTe.ACBrMailCTe.SetSSL := True; // SSL - ConexÃ£o Segura
    DMCTe.ACBrMailCTe.SetTLS := True; // Auto TLS
    DMCTe.ACBrMailCTe.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
    DMCTe.ACBrMailCTe.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMCTe.ACBrMailCTe.FromName := 'Conhecimento de Transporte Eletrônica emitido pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end;
end;

procedure EnviarEmailCTe(pTransacao: TFDTransaction; pDestinatario: String = ''); // Se não informar o Destinatário mando pro que estiver no cadastro do cliente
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
  UClassCTe.ConfigurarEnvioEmail;
  try
    try
      for i := 0 to Pred(DMCTe.ACBrCTe.Conhecimentos.Count) do
      begin
        if (vBuscarDestinatarios) then
        begin
          pDestinatario := UClassCTe.RetornarEmailDestinatario(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.cCT);
          if (pDestinatario = EmptyStr) then
            continue;
        end;
        vMensagem.Add('Segue em anexo XML e PDF da Conhecimento de Transporte Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
        vMensagem.Add('Série: ' + IntToStr(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.serie));
        vMensagem.Add('Número: ' + IntToStr(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.nCT));

        DMCTe.ACBrCTe.Conhecimentos.Items[i].EnviarEmail(pDestinatario
                                               , 'Conhecimento de Transporte Eletrônica emitido pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Anexos

         // Atualizar Envio email
         UClassCTe.AtualizarStatusCTe(DMCTe.ACBrCTe.Conhecimentos.Items[i].CTe.Ide.cCT, 'E', pTransacao);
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

function RetornarXMLCTe(pIdNota: integer): string;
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
    Query.SQL.Add('    tb_conhecimento_transp_cte.cte_xml                               ');
    Query.SQL.Add(' from tb_conhecimento_transp_cte                                     ');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_conhecimento_transp_cte.cte_empresa = :cte_empresa)            ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_conhecimento_transp_cte.cte_conhec_transp = :cte_id)              ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cte_id').AsInteger := pIdNota;
    Query.Open();
    Result := Query.FieldByName('cte_xml').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LimparComponenteCTe();
begin
  DMCTe.ACBrCTe.Conhecimentos.Clear;
  DMCTe.ACBrCTe.WebServices.Retorno.Clear;
  DMCTe.ACBrCTe.WebServices.Consulta.Clear;
  DMCTe.ACBrCTe.WebServices.Recibo.Clear;
  DMCTe.ACBrCTe.WebServices.DistribuicaoDFe.Clear;
  DMCTe.ACBrCTe.WebServices.EnvioWebService.Clear;
  DMCTe.ACBrCTe.EventoCTe.Evento.Clear;
end;

end.
