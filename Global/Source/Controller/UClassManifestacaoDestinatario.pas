unit UClassManifestacaoDestinatario;

interface

uses UDMBase, ACBrNFe, ACBrDFeComum.RetDistDFeInt, System.SysUtils, FireDAC.Comp.Client, UDMManifestacaoDestinario, UClassGlobal, pcnConversao,
     db, Controls, pcnAuxiliar, cxGridDBTableView, Forms, StrUtils, Vcl.Dialogs;

procedure AbrirQueryLista();
procedure FecharQueryLista();
procedure FiltrarQuery(pManifestacao, pSituacao, pTipoNF: string; pDataInicial, pDataFinal: TDate; pFiltro: String = ''; pOrder: String = '');
procedure FecharQuery();
function ConfigurarComponenteAcbr: Boolean;
//function VerificarStatus(): Boolean;
procedure PesquisarNotasDestinadasDist(var msg: string; pFormaPesquisa, pNSU, pChaveAcesso: string);
procedure AtualizarDadosNota(pNota, pCod: Integer; pConfirmacao, pMsg, pProtocolo: String; pDataHora: TDateTime);
function TransmitirLoteManifestacao(var msg: String; pConfirmacao: String): Boolean;
function ManifestarVarios(var msg: String; pConfirmacao: String; pRegistros: TCxGridDBTableView): Boolean;
function EnviarConfirmacao(var pmsg: string; pChave, pConfirmacao, pConfirmacaoAnt: String): Boolean;
procedure CancelarConfirmacao();
procedure IncluirNotaDestinada(pNotaDest: TresDFe; pUltimoNSU, pNSU, pXML: string; pDataHoraResposta: TDateTime);
function UltimoNSU: String;
procedure AtualizarUltimoNSU(pUltNSU: string);
function VerificarExistenciaNFeDestinada(pChave: string): Integer;
procedure LancarNotaFiscal(pXML: string);
function VerificarXmlCompleto(pXml: String): Boolean;
function GetValorTotalNFe(const pXml: string): Double;
var
  ok: Boolean;

implementation

uses UClassNFe, UDMNFe, UManNotaFiscalRecebida,
  UManManifestacaoDestinatarioResposta, UClassNotaFiscalRecebida, UClassPedidoCompra, uDmPedidoCompra, UntPesquisar;

procedure AbrirQueryLista();
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Close;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.ParamByName('nfd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Open;
end;

procedure FecharQueryLista();
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Close;
end;

procedure FiltrarQuery(pManifestacao, pSituacao, pTipoNF: string; pDataInicial, pDataFinal: TDate; pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Filtered:=False;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Close;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Clear;

  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('SELECT                                                                                      ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('    nfd.*,                                                                                  ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('    nf.nf_id AS id_nf_sql                                                                   ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('FROM                                                                                        ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('(                                                                                           ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('    SELECT                                                                                  ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('        nfd.*,                                                                              ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('        CAST(SUBSTRING(nfd.nfd_chave_acesso FROM 21 FOR 2) AS INTEGER) AS modelo,           ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('        CAST(SUBSTRING(nfd.nfd_chave_acesso FROM 23 FOR 3) AS INTEGER) AS serie,            ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('        CAST(SUBSTRING(nfd.nfd_chave_acesso FROM 26 FOR 9) AS INTEGER) AS numero            ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('    FROM tb_nota_fiscal_destinada nfd                                                       ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('    WHERE                                                                                   ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('        nfd.nfd_empresa = :nfd_empresa                                                      ' );

  // 1- Confirmação, 2
  if (pManifestacao <> EmptyStr) then
  begin
    if (pManifestacao = 'S') then
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and ((nfd.nfd_confirmacao = ''4'') or (nfd.nfd_confirmacao = ''0''))' )
    else
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (nfd.nfd_confirmacao = ' + QuotedStr(pManifestacao) + ')' );
  end;

  if (pSituacao <> EmptyStr) then
    begin
    if pSituacao <> '4'  then
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (nfd.nfd_situacao_nf = ' + QuotedStr(pSituacao) + ')' )
    else
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (nfd.NFD_NOTA_FISCAL is null )' );
    end;


  if (pTipoNF <> EmptyStr) then
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' and (nfd.nfd_tipo_nf = ' + QuotedStr(pTipoNF) + ')' );

  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(') nfd                                                                        ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' LEFT JOIN tb_nota_fiscal nf                                                 ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('     ON nf.nf_empresa = nfd.nfd_empresa                                      ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('     AND nf.nf_entrada_saida = ''E''                                         ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('     AND nf.nf_dest_cnpj_cpf = nfd.nfd_cnpj_cpf                              ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('     AND nf.nf_modelo = nfd.modelo                                           ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('     AND nf.nf_serie  = nfd.serie                                            ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add('     AND nf.nf_numero = nfd.numero                                           ' );
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.Add(' ORDER BY nfd.nfd_id DESC;                                                   ' );


  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.ParamByName('nfd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Open();

  if pSituacao = '4'  then
    begin
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Filter := 'ID_NF_SQL = null';
        DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Filtered:=true;
    end;
end;

procedure FecharQuery();
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Open;
  if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
    DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Commit;
end;

function ConfigurarComponenteAcbr: Boolean;
var
  ok: Boolean;
begin
  Result := False;
  try
    UClassNFe.ConfigurarComponente;
    with DMNFe.ACBrNFeNota.Configuracoes.Arquivos do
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
      PathNFe            := TGlobal.GetInstance.EmpnCaminhoXMLRecebido;
      DMNFe.ACBrNFeDANFEFast.PathPDF := TGlobal.GetInstance.EmpnCaminhoXMLRecebido;
    end;
    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure PesquisarNotasDestinadasDist(var msg: string; pFormaPesquisa, pNSU, pChaveAcesso: string);
// pNSU 0: Ultimo NSU, 1: Todos    pQtdeNotas: se for maior que 0 Pesquisar até encontrar quantidade informada
var
  i, vContNFPesquisadas, vContNFEncontradas: Integer;
  vUltUsu: string;
begin
  ConfigurarComponenteAcbr;
  try
    vContNFPesquisadas := 0;
    vContNFEncontradas := 0;
    msg := EmptyStr;
    DMNFe.ACBrNFeNota.NotasFiscais.Clear ;
    DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear ;
    DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Clear ;
    // Forma Pesquisa = 0: Ultimo NSU, 1: Apartir NSU Informado, 2: NSU Expecifico, 3: Chave de Acesso NFe
    if (pFormaPesquisa = '0') then
      vUltUsu := UClassManifestacaoDestinatario.UltimoNSU
    else
    if (pFormaPesquisa = '1') or (pFormaPesquisa = '2') then
      vUltUsu := pNSU;

    repeat
      if (pFormaPesquisa = '0') or (pFormaPesquisa = '1') then
        DMNFe.ACBrNFeNota.DistribuicaoDFePorUltNSU(UFparaCodigo(TGlobal.GetInstance.EstSigla),
                                                                      TGlobal.GetInstance.EmpCnpj,
                                                                      vUltUsu)
      else
      if (pFormaPesquisa = '2') then
        DMNFe.ACBrNFeNota.DistribuicaoDFePorNSU(UFparaCodigo(TGlobal.GetInstance.EstSigla),
                                                                      TGlobal.GetInstance.EmpCnpj,
                                                                      vUltUsu)
      else
      if (pFormaPesquisa = '3') then
        DMNFe.ACBrNFeNota.DistribuicaoDFePorChaveNFe(UFparaCodigo(TGlobal.GetInstance.EstSigla),
                                                                      TGlobal.GetInstance.EmpCnpj,
                                                                      pChaveAcesso);

      // // Alimentar Contador de notas pesquisadas
      Inc(vContNFPesquisadas);
      vUltUsu := DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.ultNSU;
      for i := 0 to DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Count - 1 do
      begin
         if (DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.cStat = 138) and
            (DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe.chDFe <> EmptyStr)
         then
         begin
           UClassManifestacaoDestinatario.IncluirNotaDestinada(DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe,
                                                               DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.ultNSU,
                                                               DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].NSU,
                                                               DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].XML,
                                                               DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.dhResp);


           if (msg = EmptyStr) then
             msg := 'Foram encontradas as notas fiscais:';

           msg := msg + sLineBreak + DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe.chDFe +
                        sLineBreak + 'Valor: ' + ifthen(DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe.vNF = 0,
                                                        FormatCurr(',0.00', DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_VALOR.AsCurrency),
                                                        FormatCurr(',0.00', DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.docZip.Items[i].resDFe.vNF));
           // Alimentar Contador de notas encontradas
           inc(vContNFEncontradas);
         end;
      end;
      if (pFormaPesquisa = '2') or (pFormaPesquisa = '3') then          // Se for Por NSU ou por Chave de acesso não entra em LOOP
        Break
      else
        UClassManifestacaoDestinatario.AtualizarUltimoNSU(vUltUsu);     // Se for pelo ultimo NSU salva o Ultimo NSU encontrado e continua loop

    until (DMNFe.ACBrNFeNota.WebServices.DistribuicaoDFe.retDistDFeInt.cStat = 137);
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

procedure AtualizarDadosNota(pNota, pCod: Integer; pConfirmacao, pMsg, pProtocolo: String; pDataHora: TDateTime);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update or insert into TB_NOTA_FISCAL_DESTINADA (NFD_EMPRESA,    ');
    Query.SQL.Add('                                       NFD_ID,                    ');
    Query.SQL.Add('                                       NFD_PROTOCOLO_CONFIRMACAO, ');
    Query.SQL.Add('                                       NFD_DH_CONFIRMACAO,        ');
    Query.SQL.Add('                                       NFD_COD_RETORNO,           ');
    Query.SQL.Add('                                       NFD_MSG_RETORNO,           ');
    Query.SQL.Add('                                       NFD_CONFIRMACAO)           ');
    Query.SQL.Add('                              values (:NFD_EMPRESA,               ');
    Query.SQL.Add('                                      :NFD_ID,                    ');
    Query.SQL.Add('                                      :NFD_PROTOCOLO_CONFIRMACAO, ');
    Query.SQL.Add('                                      :NFD_DH_CONFIRMACAO,        ');
    Query.SQL.Add('                                      :NFD_COD_RETORNO,           ');
    Query.SQL.Add('                                      :NFD_MSG_RETORNO,           ');
    Query.SQL.Add('                                      :NFD_CONFIRMACAO)           ');
    Query.SQL.Add('     matching (NFD_EMPRESA, NFD_ID)                               ');

    Query.ParamByName('NFD_EMPRESA').AsInteger              := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFD_ID').AsInteger                   := pNota;
    Query.ParamByName('NFD_PROTOCOLO_CONFIRMACAO').AsString := pProtocolo;
    Query.ParamByName('NFD_DH_CONFIRMACAO').AsDateTime      := pDataHora;
    Query.ParamByName('NFD_COD_RETORNO').AsInteger          := pCod;
    Query.ParamByName('NFD_MSG_RETORNO').AsString           := pMsg;
    Query.ParamByName('NFD_CONFIRMACAO').AsString           := pConfirmacao;

    Query.ExecSQL;
    if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
      DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function TransmitirLoteManifestacao(var msg: String; pConfirmacao: String): Boolean;
var
  vLote, I, J, vIdNota: Integer;
  vValue: Variant;
  vMsg: String;
  vErro: Boolean;
begin
  vLote := TGlobal.getInstance.proximoID('LOTE_NF_DEST', False);
  if DMNFe.ACBrNFeNota.EnviarEvento(vLote) then
  begin
    FrmManManifestacaoDestinatarioResposta.mmoRetorno.Lines.Add('----------------------------------------------------------------------');
    for J := 0 to Pred(DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Count) do
    begin
      with DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[J].RetInfEvento do
      begin
        vIdNota := VerificarExistenciaNFeDestinada(chNFe);
        vMsg:=
        String(iif((MatchStr(IntToStr(cStat), ['135', '136', '573'])), 'MANIFESTADO COM SUCESSO', 'ERRO AO MANIFESTAR' )) + sLineBreak+
        'Id: '+ IntToStr(vIdNota) + ' Ambiente: '+TpAmbToStr(tpAmb)+ ' Orgão: '+IntToStr(cOrgao)+ sLineBreak +
        'Cod: '+IntToStr(cStat)+ '  Motivo: '+ xMotivo + sLineBreak +
        'Chave: ' + chNFe + sLineBreak +
        'Evento: ' + TpEventoToStr(tpEvento) + ' - ' + xEvento + sLineBreak +
        'Seq. Evento: '+ IntToStr(nSeqEvento)+ sLineBreak +
        'CNPJ Destinatário: '+ CNPJDest+ ' E-mail: ' + emailDest+ sLineBreak +
        'Data hora evento: '+ DateTimeToStr(dhRegEvento) + sLineBreak +
        'Protocolo: ' + nProt + sLineBreak +
        '----------------------------------------------------------------------';

        if Assigned(FrmManManifestacaoDestinatarioResposta) then
        begin
          FrmManManifestacaoDestinatarioResposta.mmoRetorno.Lines.Add(vMsg);

        end;

        if (MatchStr(IntToStr(cStat), ['135', '136', '573'])) then
        begin
          UClassManifestacaoDestinatario.AtualizarDadosNota(vIdNota, cStat, pConfirmacao, xMotivo, nProt, dhRegEvento);
        end
        else
        begin
          if (msg <> EmptyStr) then
            msg := msg + sLineBreak;
          msg := msg + 'Código: ' + IntToStr(vIdNota) + ' Motivo: ' + IntToStr(cStat)+ '-' + xMotivo;
          vErro := True;
        end;
      end;
    end;
  end
  else
  begin
    raise Exception.Create('Erro ao enviar lote');
  end;

end;


function ManifestarVarios(var msg: String; pConfirmacao: String; pRegistros: TCxGridDBTableView): Boolean;
var
  vLote, I, J, vIdNota: Integer;
  vValue: Variant;
  vMsg: String;
  vErro: Boolean;
begin
  vErro := False;
  try
    if not(pRegistros.Controller.SelectedRecordCount > 0) then
      raise Exception.Create('Nenhuma nota foi selecionado');

    ConfigurarComponenteAcbr;
    DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin

      vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('NFD_CHAVE_ACESSO').Index];
      vIdNota := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('NFD_ID').Index]);

      if (I mod 10 = 0) then
        Application.ProcessMessages;

      with DMNFe.ACBrNFeNota.EventoNFe.Evento.Add do
      begin
       infEvento.nSeqEvento := 1;
       infEvento.chNFe := vValue;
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

       FrmManManifestacaoDestinatarioResposta.mmoRetorno.Lines.Add('Adicionando Nota: ' + IntToStr(vIdNota) + ' chave: ' + String(vValue));



        if (DMNFe.ACBrNFeNota.EventoNFe.Evento.Count = 20) then
        begin
          if not(TransmitirLoteManifestacao(msg, pConfirmacao)) then
          begin
           vErro := True;
          end;
          DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
        end;
      end;
    end;

    if (DMNFe.ACBrNFeNota.EventoNFe.Evento.Count > 0) then
    begin
      if not(TransmitirLoteManifestacao(msg, pConfirmacao)) then
      begin
        vErro := True;
      end;
    end;
  finally
    DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
    Result := Not(vErro);
  end;
end;

function EnviarConfirmacao(var pmsg: string; pChave, pConfirmacao, pConfirmacaoAnt: String): Boolean;
var
  pLote: Integer;
begin
  ConfigurarComponenteAcbr;
  pLote := 1;
  DMNFe.ACBrNFeNota.EventoNFe.Evento.Clear;
  with DMNFe.ACBrNFeNota.EventoNFe.Evento.Add do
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
  if DMNFe.ACBrNFeNota.EnviarEvento(pLote) then
  begin
    with DMNFe.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento do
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
        pMsg:= xEvento + ' efetuado com sucesso!';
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

procedure CancelarConfirmacao();
begin
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Cancel;
  if (DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.Active) then
    DMManifestacaoDestinatario.fdtrnsManifestacaoDestinatario.RollbackRetaining;
end;

procedure IncluirNotaDestinada(pNotaDest: TresDFe; pUltimoNSU, pNSU, pXML: string; pDataHoraResposta: TDateTime);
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
    Query.SQL.Add('                                       NFD_XML,                        ');
    if not(vIdNota > 0) then
      Query.SQL.Add('                                       NFD_CONFIRMACAO,                ');
    Query.SQL.Add('                                       NFD_ULTIMO_NSU,                 ');
    Query.SQL.Add('                                       NFD_NSU,                        ');
    Query.SQL.Add('                                       NFD_XML_COMPLETO,               ');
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
    Query.SQL.Add('                                      :NFD_XML,                        ');
    if not(vIdNota > 0) then
      Query.SQL.Add('                                      :NFD_CONFIRMACAO,                ');
    Query.SQL.Add('                                      :NFD_ULTIMO_NSU,                 ');
    Query.SQL.Add('                                      :NFD_NSU,                        ');
    Query.SQL.Add('                                      :NFD_XML_COMPLETO,               ');
    Query.SQL.Add('                                      :NFD_DH_RESPOSTA)                ');
    Query.SQL.Add('     matching (NFD_EMPRESA, NFD_CHAVE_ACESSO)                          ');

    Query.ParamByName('NFD_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;

    if ( vIdNota > 0) then
      Query.ParamByName('NFD_ID').AsInteger            := vIdNota
    else
      Query.ParamByName('NFD_ID').AsInteger            := TGlobal.GetInstance.proximoID('TB_NOTA_DESTINADA');
    Query.ParamByName('NFD_CHAVE_ACESSO').AsString     := copy(SoNumero(StringReplace(pNotaDest.chDFe, ' ', '', [rfReplaceAll])), 1, 44);
    Query.ParamByName('NFD_CNPJ_CPF').AsString         := pNotaDest.CNPJCPF;
    Query.ParamByName('NFD_IE').AsString               := pNotaDest.IE;
    Query.ParamByName('NFD_RSOCIAL_NOME').AsString     := pNotaDest.xNome;
    Query.ParamByName('NFD_DT_EMISSAO').AsDate         := pNotaDest.dhEmi;
    Query.ParamByName('NFD_TIPO_NF').AsString          := tpNFToStr(pNotaDest.tpNF);
    Query.ParamByName('NFD_VALOR').AsCurrency          := GetValorTotalNFe(pXml);
    Query.ParamByName('NFD_DIG_VAL').AsString          := pNotaDest.digVal;
    Query.ParamByName('NFD_DH_RECEBIMENTO').AsDateTime := pNotaDest.dhRecbto;
    Query.ParamByName('NFD_SITUACAO_NF').AsString      := SituacaoDFeToStr(pNotaDest.cSitDFe);
    Query.ParamByName('NFD_XML').AsString              := pXml;
    if not(vIdNota > 0) then
      Query.ParamByName('NFD_CONFIRMACAO').AsString      := '0';
    Query.ParamByName('NFD_ULTIMO_NSU').AsString       := pUltimoNSU;
    Query.ParamByName('NFD_NSU').AsString              := pNSU;
    Query.ParamByName('NFD_DH_RESPOSTA').AsDateTime    := pDataHoraResposta;
    Query.ParamByName('NFD_XML_COMPLETO').AsString       := iif(UClassManifestacaoDestinatario.VerificarXmlCompleto(pXml), 'S', 'N');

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
    Query.ParamByName('nfd_chave_acesso').AsString := copy(SoNumero(StringReplace(pChave, ' ', '', [rfReplaceAll])), 1, 44);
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

procedure LancarNotaFiscal(pXML: string);
var
  vAberturaNota: TParametro;
begin
  vAberturaNota.pXML := pXML;
  vAberturaNota.pInteger01 := 0;
  vAberturaNota.pInteger02 := 0;
  vAberturaNota.pInteger03 := 0;
  vAberturaNota.pInteger04 := 0;
  vAberturaNota.pInteger05 := 0;

  try
    // Se concluir lançamento da nota grava o ID na NF na nota destinada
    if TNotaFiscalRecebida.AbrirManutencaoNotaFiscalRecebida('I', vAberturaNota) > 0 then
    begin
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Edit;
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_NOTA_FISCAL.AsInteger := FrmManNotaFiscalRecebida.ParametroAbertura.pInteger01;
      DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Post;
    end;
  finally
  //  FreeAndNil(FrmManNotaFiscalRecebida);
  end;

end;

function VerificarXmlCompleto(pXml: String): Boolean;
var
  vAcbrNFe: TACBRNFe;
begin
  vAcbrNFe := TACBrNFe.Create(nil);
  try
    vAcbrNFe.NotasFiscais.LoadFromString(pXml);
    Result := (vAcbrNFe.NotasFiscais.Count > 0);
  finally
    FreeAndNil(vAcbrNFe);
  end;
end;

function GetValorTotalNFe(const pXml: string): Double;
var
  ACBrNFe: TACBrNFe;
begin
  Result := 0;
  ACBrNFe := TACBrNFe.Create(nil);
  try
    try
      ACBrNFe.NotasFiscais.Clear;
      ACBrNFe.NotasFiscais.LoadFromString(pXml);

      if ACBrNFe.NotasFiscais.Count > 0 then
        Result := ACBrNFe.NotasFiscais.Items[0].NFe.Total.ICMSTot.vNF;
    except
      Result := 0;
    end;
  finally
    ACBrNFe.Free;
  end;
end;


end.
