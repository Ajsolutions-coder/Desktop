unit UClassNotaFiscalEmitidaPendente;

interface

uses Winapi.ShellAPI, Winapi.Windows, Forms, UClassGlobal, UDMNotaFiscalEmitida, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, ACBrNFe,
     XMLIntf, XMLDoc, StrUtils, Vcl.Dialogs, Vcl.Controls, MidasLib, System.Classes, pcnConversao, ULoadingNFe, DateUtils, Math, ACBrDFeUtil,
     UClassNotaFiscalEmitida, UParametro;
Type
  TNotaFiscalEmitidaPendente = Class
    // Variavel controle para controlar qdo abrir a tela de NFCe deve transmitir as offline
  class var
    vTransmitirNFCeOFFLINE: Boolean;
  Protected

  Published
    class procedure AbrirNotasFiscaisPendentes();
    class procedure FecharNotasFiscaisPendentes;
    class procedure FiltrarNotasFiscaisPendentes(pObjNotaFiscal: TNotaFiscalEmitida; pFiltro: String = ''; pOrder: String = '');
    class procedure AlterarSelecaoNotasFiscaisPendentes(pValor: string);
    class procedure VerificarSelecaoNotasPendentes(pAcao: string);
    class procedure PreencherLoteNotasPendentes();
    class procedure RetransmitirNotasPendentes(pDispararErro: Boolean = True);
    class procedure TransmitirNotasFiscaisPendentes(pEnviarEmail: Boolean; pDispararErro: Boolean = True);
    class procedure InutilizarNotaPendente(pMotivo: string);
    class procedure InutilizarNotasPendentes(pMotivo: string; pDispararErro: Boolean = True);
    class procedure TransmitirTodasOffLine(pDispararErro: Boolean = True);
    class procedure ResolverPendencias();
    class procedure ResolverPendenciasAutomatico();
    class procedure AtualizasStatusTodasNotas(pDispararErro: Boolean = True);
    class procedure RecalcularTributacaoNotasFiscais;
    class procedure AtualizarNcmItemsNF(pTransacao: TFDTransaction);
    class procedure PreencherProdutosSugeridosItensNF;
    class procedure RecalcularTotaisNF;
    class procedure RecalcularAjustesC195NotasFiscais;
  End;

implementation

{ TNotaFiscalEmitidaPendente }

uses UClassNFe, UDMNFe, UClassNotaFiscalEmitidaInutilizacao,
  UClassNotaFiscalEmitidaNFe, UClassNotaFiscalEmitidaLote,
  UClassNotaFiscalEmitidaItem,USplash, UClassNotaFiscalEmitidaItemSugerido;



class procedure TNotaFiscalEmitidaPendente.AbrirNotasFiscaisPendentes;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Open();
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
end;

class procedure TNotaFiscalEmitidaPendente.AlterarSelecaoNotasFiscaisPendentes(
  pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Active) then
    Exit;
  registro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.GetBookmark;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString <> pValor) then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Edit;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString := pValor;
      end;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.GotoBookmark(registro);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.FreeBookmark(registro);
    end;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
  end;
end;

class procedure TNotaFiscalEmitidaPendente.AtualizasStatusTodasNotas(
  pDispararErro: Boolean);
var
  vAberturaNota: TParametro;
  vFiltro, vMotivo: string;
  vRegistro: Integer;
  vXML: String;
  vNotaSubstituta: TNotaFiscalEmitida;
begin
  // Gravar e garantir que notas fiscais não estáo em edição
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Post;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  try
    UClassNotaFiscalEmitida.vMsgErroCancelarOFF := EmptyStr;
    UClassNotaFiscalEmitida.vMsgErroInutilizarOFF := EmptyStr;
    vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
    vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    if (pDispararErro) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := 'nf_selecionado = ''S'' and ((nf_status = ''S'') or (nf_status = ''A'') or (nf_status = ''E'') or (nf_substituida = ''S''))'
    else
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := 'nf_selecionado = ''S'' and ((nf_status = ''S'') or (nf_status = ''A'') or (nfe_cod_retorno = 204) or (nf_substituida = ''S''))';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'ATUALIZANDO SITUAÇÃO NOTAS PENDENTES', 'P');
      UClassNFe.ConfigurarComponente(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString);
      // Preencher NF-e
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
      begin
        DMNFe.ACBrNFeNota.NotasFiscais.Clear;
        FrmLoadingNFe.mmoResposta.Lines.Add('Consultando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
        vXML := UClassNFe.RetornarXMLNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger);
        if (vXML = EmptyStr) then
        begin
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
          continue;                                             
        end;
        UClassNFe.ConsultarSituacaoXMLSefaz(vXML);
        FrmLoadingNFe.mmoResposta.Lines.Add('Retorno: '+ DMNFe.ACBrNFeNota.WebServices.Consulta.cStat.ToString + ' - ' + DMNFe.ACBrNFeNota.WebServices.Consulta.XMotivo);
         // Consultar Situação na SEFAZ NF-e
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENFE_COD_RETORNO.AsInteger <> DMNFe.ACBrNFeNota.WebServices.Consulta.cStat) or
           ((DMNFe.ACBrNFeNota.WebServices.Consulta.cStat in [100, 150]) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString <> 'T')) or
           (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SUBSTITUIDA.AsString = 'S') or
           ((DMNFe.ACBrNFeNota.WebServices.Consulta.cStat in [101]) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString <> 'C')) or
           ((DMNFe.ACBrNFeNota.WebServices.Consulta.cStat = 217))
        then
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
          vAberturaNota.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
          try
            UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNota);
            UClassNotaFiscalEmitida.AtualizarDadosNFe();

            // 4 - Cancelar Substituidas que tiverem transmitidas
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SUBSTITUIDA.AsString = 'S') then
            begin
              if (Trim(Tglobal.GetInstance.EmpnResolverMotivoCanc) = EmptyStr) then
              begin
                UClassNotaFiscalEmitida.vMsgErroCancelarOFF := 'Não foi possível Cancelar as Notas Substituídas por falta de motivo na configuração da empresa.';
                break;
                exit;
              end;
              FrmLoadingNFe.mmoResposta.Lines.Add('Cancelando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
              vMotivo := Trim(Tglobal.GetInstance.EmpnResolverMotivoCanc);
              try
                vNotaSubstituta := UClassNotaFiscalEmitida.RetornarDadosNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SUBSTITUTA.AsInteger);
                try
                  if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit]) then
                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
                  if (vNotaSubstituta.NfStatus <> 'T') then
                    raise Exception.Create('Nota Substituta não está transmitida.');

                  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_TIPO_CANCELAMENTO.AsString       := 'S';
                  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO_SUBSTITUTA.AsString := vNotaSubstituta.NfeChaveAcesso;
                finally
                  FreeAndNil(vNotaSubstituta);
                end;
                TNotaFiscalEmitida.CancelarNFe(vMotivo);
              except
                on E : Exception do
                begin
                  if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit]) then
                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
                  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'S';

                  FrmLoadingNFe.mmoResposta.Lines.Add(e.Message);
                  if (TNotaFiscalEmitida.vMsgErroCancelarOFF = EmptyStr) then
                    TNotaFiscalEmitida.vMsgErroCancelarOFF := 'Notas fiscais SUBSTITUÍDAS com erro no Cancelamento: ';
                  TNotaFiscalEmitida.vMsgErroCancelarOFF := TNotaFiscalEmitida.vMsgErroCancelarOFF  + sLineBreak + 'Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString +
                                ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString + sLineBreak +
                                'Erro: ' + e.Message + '.';
                end;
              end;
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Refresh;
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Refresh;
            end;
          finally
            TNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
          end;
        end;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
      end;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    Application.ProcessMessages;
    if Assigned(FrmLoadingNFe) then
      FreeAndNil(FrmLoadingNFe);
    if (pDispararErro) and (TNotaFiscalEmitida.vMsgErroCancelarOFF <> EmptyStr) then
      raise Exception.Create(TNotaFiscalEmitida.vMsgErroCancelarOFF);
  end;

  try
    vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
    vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := 'nf_selecionado = ''S'' and nf_substituida = ''S'' and nfe_forma_emissao <> 9 and nf_status = ''A''';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
    begin
      if (Trim(Tglobal.GetInstance.EmpnResolverMotivoInut) = EmptyStr) then
      begin
        TNotaFiscalEmitida.vMsgErroInutilizarInexistentes := 'Não foi possível Inutilizar as Notas Substituídas por falta de motivo na configuração da empresa.';
        exit;
      end;
      FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'INUTILIZAR NOTAS SUBSTITUÍDAS', 'P');
      // Preencher NF-e
      UClassNFe.ConfigurarComponente(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
      begin
        DMNFe.ACBrNFeNota.NotasFiscais.Clear;
        vMotivo := Trim(Tglobal.GetInstance.EmpnResolverMotivoInut);
        FrmLoadingNFe.mmoResposta.Lines.Add('Inutilizando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
        try
          TNotaFiscalEmitidaPendente.InutilizarNotaPendente(vMotivo);
        except
          on E : Exception do
          begin
            if (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 102) and
               (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 206) and    // 206 - Rejeição: NF-e já está inutilizada na Base de dados da SEFAZ
               (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 256) and    // 256 -	Rejeição: Uma NF-e da faixa já está inutilizada na Base de dados da SEFAZ
               (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 563)
            then
            begin
              FrmLoadingNFe.mmoResposta.Lines.Add(e.Message);
              if (TNotaFiscalEmitida.vMsgErroInutilizarOFF = EmptyStr) then
                TNotaFiscalEmitida.vMsgErroInutilizarOFF := 'Notas fiscais SUBSTITUÍDAS com erro na Inutilização: ';
              TNotaFiscalEmitida.vMsgErroInutilizarOFF := TNotaFiscalEmitida.vMsgErroInutilizarOFF  + sLineBreak + 'Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString +
                          ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString + sLineBreak +
                          'Erro: ' + E.Message + '.';
            end;
          end;
        end;
        DMNFe.ACBrNFeNota.WebServices.Inutilizacao.Clear;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
      end;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    Application.ProcessMessages;
    if Assigned(FrmLoadingNFe) then
      FreeAndNil(FrmLoadingNFe);
    if (pDispararErro) and (TNotaFiscalEmitida.vMsgErroInutilizarOFF <> EmptyStr) then
      raise Exception.Create(TNotaFiscalEmitida.vMsgErroInutilizarOFF);
  end;
end;

class procedure TNotaFiscalEmitidaPendente.FecharNotasFiscaisPendentes;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Close;
end;

class procedure TNotaFiscalEmitidaPendente.FiltrarNotasFiscaisPendentes(
  pObjNotaFiscal: TNotaFiscalEmitida; pFiltro, pOrder: String);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' where (tb_nota_fiscal.nf_empresa = :nf_empresa )');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' and  (coalesce(tb_nota_fiscal.nf_emitir_receber, ''E'')  = ''E'')    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add('    and                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add('       ((tb_nota_fiscal.nf_status in (''A'', ''S'', ''E'')) or ((tb_nota_fiscal.nf_status = ''T'') and (tb_nota_fiscal.nf_substituida = ''S''))) ');

  if (pObjNotaFiscal.NfModelo <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ''' + pObjNotaFiscal.NfModelo + ''')' );


  if (pObjNotaFiscal.NfNaturezaOperacao > 0) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + IntToStr(pObjNotaFiscal.NfNaturezaOperacao) + ')' );

  if (pObjNotaFiscal.NfPessoa > 0) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' and (tb_nota_fiscal.nf_pessoa = ' + IntToStr(pObjNotaFiscal.NfPessoa) + ')' );

  if ((pObjNotaFiscal.NFDtFinal  > 0) and (pObjNotaFiscal.NFDtFinal >= pObjNotaFiscal.NFDtInicial)) then
  begin
    if (pObjNotaFiscal.NfTipoData = 'E') then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjNotaFiscal.NFDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjNotaFiscal.NFDtFinal) + ')' )
    else
    if (pObjNotaFiscal.NfTipoData = 'S') then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' and (tb_nota_fiscal.nf_data_saida between ' + TGlobal.GetInstance.DataSQL(pObjNotaFiscal.NFDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjNotaFiscal.NFDtFinal) + ')' );
  end;

  if (pFiltro <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(pOrder)
  else
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.SQL.Add(' order by tb_nota_fiscal.nf_id desc');

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Open();
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
end;


class procedure TNotaFiscalEmitidaPendente.InutilizarNotaPendente(
  pMotivo: string);
begin
  try
    // Inutilizar NF-e
    UClassNFe.InutilizarNotasFiscais(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SERIE.AsInteger,
                                     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsInteger,
                                     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsInteger,
                                     YearOf(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_DT_EMISSAO.AsDateTime),
                                     TGlobal.GetInstance.UsuId,
                                     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.Text,
                                     pMotivo);



  finally
    if (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat = 102) or
       (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat = 206) or    // 206 - Rejeição: NF-e já está inutilizada na Base de dados da SEFAZ
       (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat = 256) or    // 256 -	Rejeição: Uma NF-e da faixa já está inutilizada na Base de dados da SEFAZ
       (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat = 563) then  // 563 - Rejeição: Já existe pedido de Inutilização com a mesma faixa de inutilização
    begin
      // Grava notas inutilizadas no bd (SE FOREM INUTILIZADAS) VERIFICAR ESSA CONDIÇÃO
      TNotaFiscalInutilizadas.IncluirSequenciaNotasInutilizadas(TGlobal.GetInstance.EmpnWsAmbiente,
                                                                DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SERIE.AsInteger,
                                                                DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsInteger,
                                                                DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsInteger,
                                                                YearOf(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_DT_EMISSAO.AsDateTime),
                                                                DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat,
                                                                DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.Text,
                                                                DMNFe.ACBrNFeNota.WebServices.Inutilizacao.Protocolo,
                                                                DMNFe.ACBrNFeNota.WebServices.Inutilizacao.xMotivo,
                                                                pMotivo,
                                                                DMNFe.ACBrNFeNota.WebServices.Inutilizacao.XML_ProcInutNFe,
                                                                DMNFe.ACBrNFeNota.WebServices.Inutilizacao.dhRecbto);

      TNotaFiscalInutilizadas.AtualizarNotaFiscalInutilizada(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.Text,
                                                           DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SERIE.AsInteger,
                                                           DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsInteger,
                                                           TGlobal.GetInstance.EmpnWsAmbiente);
    end;
  end;
end;

class procedure TNotaFiscalEmitidaPendente.InutilizarNotasPendentes(
  pMotivo: string; pDispararErro: Boolean);
var
  vRegistro, vPessoa: Integer;
  vFiltro: String;
  vModelo: integer;

begin
  // Gravar e garantir que notas fiscais não estáo em edição
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Post;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  //Tela de Aguarde
  TNotaFiscalEmitida.vMsgErroInutlizarPendente := EmptyStr;
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'INUTILIZANDO', 'I');
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  vRegistro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    // Se dispara erro (veio direto botão inutilizar) inutiliza tb as notas com erro
    if (pDispararErro) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := '(nf_selecionado = ''S'') and (nf_substituida <> ''S'') and ((nf_status = ''S'') or (nf_status = ''A'') or (nf_status = ''E''))'
    else  // se não dispara erro (veio do resolver pendencias) não inutiliza as com erro
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := '(nf_selecionado = ''S'') and (nf_substituida <> ''S'') and ((nf_status = ''S'') or (nf_status = ''A''))';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    // Preencher NF-e
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
    // Configurado Componente
    UClassNFe.ConfigurarComponente(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString);
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      try
        FrmLoadingNFe.mmoResposta.Lines.Add('Inutilizando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
        TNotaFiscalEmitidaPendente.InutilizarNotaPendente(pMotivo);
      except
        on E : Exception do
        begin
          if (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 102) and
             (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 206) and    // 206 - Rejeição: NF-e já está inutilizada na Base de dados da SEFAZ
             (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 256) and    // 256 -	Rejeição: Uma NF-e da faixa já está inutilizada na Base de dados da SEFAZ
             (DMNFe.ACBrNFeNota.WebServices.Inutilizacao.cStat <> 563) then
          begin
            FrmLoadingNFe.mmoResposta.Lines.Add(e.Message);
            if (TNotaFiscalEmitida.vMsgErroInutlizarPendente = EmptyStr) then
              TNotaFiscalEmitida.vMsgErroInutlizarPendente := 'Notas fiscais com erro: ';
            TNotaFiscalEmitida.vMsgErroInutlizarPendente := TNotaFiscalEmitida.vMsgErroInutlizarPendente  + sLineBreak + 'Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString +
                        ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString + sLineBreak +
                        'Erro: ' + E.Message + '.';
          end;
        end;
      end;
      DMNFe.ACBrNFeNota.WebServices.Inutilizacao.Clear;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    FreeAndNil(FrmLoadingNFe);
    if (pDispararErro) and (TNotaFiscalEmitida.vMsgErroInutlizarPendente <> EmptyStr) then
      raise Exception.Create(TNotaFiscalEmitida.vMsgErroInutlizarPendente);
  end;
end;

class procedure TNotaFiscalEmitidaPendente.PreencherLoteNotasPendentes;
var
  vFiltro: string;
  vRegistro: Integer;
begin
  //Tela de Aguarde
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  vRegistro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := '(nf_selecionado = ''S'') and (nf_substituida <> ''S'') and ((nf_status = ''S'') or (nf_status = ''A''))';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    // Preencher NF-e
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
    // Configurado Componente
    UClassNFe.ConfigurarComponente(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString);
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      // se Não estiver Aberta ou sem retorno ou não estiver selecionada pula pra proxima
      if not((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'A')
       or (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'S'))
       or (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString <> 'S') then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
        if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) then
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
        Continue;
      end;
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENFE_FORMA_EMISSAO.AsInteger = 9) or (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENFE_FORMA_EMISSAO.AsInteger = 4) then
      begin
        if Assigned(FrmLoadingNFe) then
          FrmLoadingNFe.mmoResposta.Lines.Add('Carregando XML... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
        UClassNFe.CarregarComponenteNFeComXML(UClassNFe.RetornarXMLNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger))
      end
      else
      begin
        if Assigned(FrmLoadingNFe) then
          FrmLoadingNFe.mmoResposta.Lines.Add('Adicionando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
        UClassNFe.CarregarComponenteNFeComXML(UClassNFe.RetornarXMLNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger))
      end;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
  end;
end;


class procedure TNotaFiscalEmitidaPendente.ResolverPendencias;
var
  vMsgErroGeral : string;
  vFiltro: string;
  vRegistro: Integer;
begin
  // 1 - Consultar Status Sefaz
  // 2 - Transmitir todas Offline
  // 3 - Atualizar Status de todas NF-e
  // 4 - Cancelar Substituidas que tiverem transmitidas
  // 5 - Inutilizar Substituidas que não tiverem Transmitidas
  // 6 - Transmitir ou inutilizar notas fiscais não transmitidas
  // 7 - Retransmitir com erro de tempo
  // 8 - Inutilizar numeros inexistentes
  // Gravar e garantir que notas fiscais não estáo em edição
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Post;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

  vMsgErroGeral := EmptyStr;
  TNotaFiscalEmitida.vMsgErroCancelarOFF := EmptyStr;
  TNotaFiscalEmitida.vMsgErroInutilizarOFF := EmptyStr;
  TNotaFiscalEmitida.vMsgErroInutilizarInexistentes := EmptyStr;
  TNotaFiscalEmitida.vMsgErroTransmitirPendentes := EmptyStr;
  TNotaFiscalEmitida.vMsgErroInutlizarPendente := EmptyStr;
  TNotaFiscalEmitida.vMsgErroRetransmitir := EmptyStr;

  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
  vMsgErroGeral := EmptyStr;
  try
    // 1 - Consultar Status Sefaz
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := 'nf_selecionado = ''S''';
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
      UClassNFe.ConfigurarComponente(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString);

      if not(UClassNFe.VerificarStatus(False)) then
        raise Exception.Create('SEFAZ INATIVO OU INOPERANTE.')
      else
      begin
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString = '65') and (TGlobal.GetInstance.EmpnFormaEmissaoNFCe <> 1) then
           TNotaFiscalEmitidaNFe.TrocarFormaEmissao(1);
      end;

    finally
      FreeAndNil(FrmLoadingNFe);
    end;

    // 2 - Transmitir todas Offline
    if (Tglobal.GetInstance.EmpnResolverNfceOffline = 'S') then
      TNotaFiscalEmitidaPendente.TransmitirTodasOffLine(False);

    // 3 - Atualizar Status de todas NF-e
    // 4 - Cancelar Substituidas que tiverem transmitidas
    // 5 - Inutilizar Substituidas que foram Transmitidas
    if (Tglobal.GetInstance.EmpnResolverAttStatus = 'S') then
      TNotaFiscalEmitidaPendente.AtualizasStatusTodasNotas(False);

    // 6 - Transmitir ou inutilizar notas fiscais não transmitidas
    if (Tglobal.GetInstance.EmpnResolverNaotransmitidas = 'T') then
      TNotaFiscalEmitidaPendente.TransmitirNotasFiscaisPendentes(False, False)
    else
    if (Tglobal.GetInstance.EmpnResolverNaotransmitidas = 'I') then
      TNotaFiscalEmitidaPendente.InutilizarNotasPendentes(TGlobal.GetInstance.EmpnResolverMotivoInut, False);

    // 7 - Retransmitir com erro de tempo
    if (Tglobal.GetInstance.EmpnResolverRetransmitir = 'S') then
      TNotaFiscalEmitidaPendente.RetransmitirNotasPendentes(False);


    // 8 - Inutilizar numeros inexistentes
    if (Tglobal.GetInstance.EmpnResolverInutilizar = 'S') then
    begin
      TNotaFiscalInutilizadas.InutlizarNumeracaoInexistente(False);
    end;

    if (TNotaFiscalEmitida.vMsgErroTransmitirOFF <> EmptyStr) then
      vMsgErroGeral := TNotaFiscalEmitida.vMsgErroTransmitirOFF;

    if (TNotaFiscalEmitida.vMsgErroCancelarOFF <> EmptyStr) then
    begin
      if (vMsgErroGeral <> EmptyStr) then
        vMsgErroGeral := vMsgErroGeral + sLineBreak + sLineBreak;

      vMsgErroGeral := vMsgErroGeral + TNotaFiscalEmitida.vMsgErroCancelarOFF;
    end;

    if (TNotaFiscalEmitida.vMsgErroInutilizarOFF <> EmptyStr) then
    begin
      if (vMsgErroGeral <> EmptyStr) then
        vMsgErroGeral := vMsgErroGeral + sLineBreak + sLineBreak;

      vMsgErroGeral := vMsgErroGeral + TNotaFiscalEmitida.vMsgErroInutilizarOFF;
    end;

    if (TNotaFiscalEmitida.vMsgErroInutilizarInexistentes <> EmptyStr) then
    begin
      if (vMsgErroGeral <> EmptyStr) then
        vMsgErroGeral := vMsgErroGeral + sLineBreak + sLineBreak;

      vMsgErroGeral := vMsgErroGeral + TNotaFiscalEmitida.vMsgErroInutilizarInexistentes;
    end;

    if (TNotaFiscalEmitida.vMsgErroTransmitirPendentes <> EmptyStr) then
    begin
      if (vMsgErroGeral <> EmptyStr) then
        vMsgErroGeral := vMsgErroGeral + sLineBreak + sLineBreak;

      vMsgErroGeral := vMsgErroGeral + TNotaFiscalEmitida.vMsgErroTransmitirPendentes;
    end;

    if (TNotaFiscalEmitida.vMsgErroInutlizarPendente <> EmptyStr) then
    begin
      if (vMsgErroGeral <> EmptyStr) then
        vMsgErroGeral := vMsgErroGeral + sLineBreak + sLineBreak;

      vMsgErroGeral := vMsgErroGeral + TNotaFiscalEmitida.vMsgErroInutlizarPendente;
    end;

    if (TNotaFiscalEmitida.vMsgErroRetransmitir <> EmptyStr) then
    begin
      if (vMsgErroGeral <> EmptyStr) then
        vMsgErroGeral := vMsgErroGeral + sLineBreak + sLineBreak;

      vMsgErroGeral := vMsgErroGeral + TNotaFiscalEmitida.vMsgErroRetransmitir;
    end;

    if (vMsgErroGeral <> EmptyStr) then
      raise Exception.Create(vMsgErroGeral);
  finally
    vMsgErroGeral := EmptyStr;
    TNotaFiscalEmitida.vMsgErroCancelarOFF := EmptyStr;
    TNotaFiscalEmitida.vMsgErroInutilizarOFF := EmptyStr;
    TNotaFiscalEmitida.vMsgErroInutilizarInexistentes := EmptyStr;
    TNotaFiscalEmitida.vMsgErroTransmitirPendentes := EmptyStr;
    TNotaFiscalEmitida.vMsgErroInutlizarPendente := EmptyStr;
    TNotaFiscalEmitida.vMsgErroRetransmitir := EmptyStr;

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
  end;
end;

class procedure TNotaFiscalEmitidaPendente.ResolverPendenciasAutomatico;
begin
  // Selecionar as Notas Fiscais
  TNotaFiscalEmitida.DesmarcarTodosNotasFiscais(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  TNotaFiscalEmitidaPendente.AlterarSelecaoNotasFiscaisPendentes('S');
  TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes('VERIFICAR');
  TNotaFiscalEmitidaPendente.ResolverPendencias();
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
    raise Exception.Create('Ainda existe notas sem retorno')
  else
    MessageDlg('Todas notas resolvidas com sucesso!', mtInformation, [mbOk], 0);
end;

class procedure TNotaFiscalEmitidaPendente.RetransmitirNotasPendentes(
  pDispararErro: Boolean);
var
  vFiltro: string;
  vRegistro: Integer;
  vAberturaRetransmitir: TParametro;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Post;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

  //Tela de Aguarde
  TNotaFiscalEmitida.vMsgErroRetransmitir := EmptyStr;
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'RETRANSMITINDO NOTAS FISCAIS', 'G');
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  vRegistro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    if (pDispararErro) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := '(nf_selecionado = ''S'') and (nf_substituida <> ''S'') and (nfe_forma_emissao <> 9) and ((nf_status = ''E'') or (nf_status = ''S'') or (nf_status = ''A''))'
    else
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := 'nf_selecionado = ''S'' and (nf_substituida <> ''S'') and nfe_forma_emissao <> 9 and (nfe_cod_retorno = 704) and ((nf_status = ''E'') or (nf_status = ''S'') or (nf_status = ''A''))';

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    // Preencher NF-e
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
    // Configurado Componente
    UClassNFe.ConfigurarComponente(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString);
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      vAberturaRetransmitir.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
      TNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaRetransmitir);
      try
        try
          FrmLoadingNFe.mmoResposta.Lines.Add('Retransmitir Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
          TNotaFiscalEmitidaNFe.Retransmitir();
        except
          on E : Exception do
          begin
            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
            FrmLoadingNFe.mmoResposta.Lines.Add(e.Message);
            if (TNotaFiscalEmitida.vMsgErroRetransmitir = EmptyStr) then
              TNotaFiscalEmitida.vMsgErroRetransmitir := 'Notas fiscais com erro na Retransmissão: ';
            TNotaFiscalEmitida.vMsgErroRetransmitir := TNotaFiscalEmitida.vMsgErroRetransmitir  + sLineBreak + 'Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString +
                                   ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString + sLineBreak +
                                   'Erro: ' + E.Message + '.';
          end;
        end;
      finally
        TNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
      end;

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    FreeAndNil(FrmLoadingNFe);
    if (pDispararErro) and (TNotaFiscalEmitida.vMsgErroRetransmitir <> EmptyStr) then
      raise Exception.Create(TNotaFiscalEmitida.vMsgErroRetransmitir);
  end;
end;

class procedure TNotaFiscalEmitidaPendente.TransmitirNotasFiscaisPendentes(
  pEnviarEmail, pDispararErro: Boolean);
var
  AberturaNF: TParametro;
  vQtdeNotasTransmitidas: Integer;
  vRegistro: Integer;
  vErro, vFiltro, vModelo: String;
begin
  TNotaFiscalEmitida.vMsgErroTransmitirPendentes := EmptyStr;
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'TRANSMITINDO NOTAS FISCAIS', 'G');
  try
    vQtdeNotasTransmitidas := 0;
    // Gravar e garantir que notas fiscais não estáo em edição
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

    // Limpar componente acbr e mandar preencher
    DMNFe.ACBrNFeNota.NotasFiscais.Clear;
    // Adicionar Notas no Componente
//    UClassNotaFiscalEmitida.PreencherLoteNotasPendentes;

    vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
    vRegistro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
    try
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := '(nf_selecionado = ''S'') and (nf_substituida <> ''S'') and ((nf_status = ''S'') or (nf_status = ''A''))';
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
      // Preencher NF-e
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
      // Configurado Componente
      vModelo := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString;
      UClassNFe.ConfigurarComponente(vModelo);
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
      begin
        // se Não estiver Aberta ou sem retorno ou não estiver selecionada pula pra proxima
        if not((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'A')
         or (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'S'))
         or (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO.AsString <> 'S') then
        begin
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
          if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) then
            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
          Continue;
        end;
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENFE_FORMA_EMISSAO.AsInteger = 9) or (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENFE_FORMA_EMISSAO.AsInteger = 4) then
        begin
          if Assigned(FrmLoadingNFe) then
            FrmLoadingNFe.mmoResposta.Lines.Add('Carregando XML... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
          UClassNFe.CarregarComponenteNFeComXML(UClassNFe.RetornarXMLNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger))
        end
        else
        begin
          if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'A') then
          begin
            // Preencher NF-e
            UClassNFe.PreencherDadosNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
            FrmLoadingNFe.mmoResposta.Lines.Add('Gerando XML Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
          end
          else
          begin
            if Assigned(FrmLoadingNFe) then
              FrmLoadingNFe.mmoResposta.Lines.Add('Adicionando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);

            UClassNFe.CarregarComponenteNFeComXML(UClassNFe.RetornarXMLNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger))
          end;
        end;

        if (DMNFe.ACBrNFeNota.NotasFiscais.Count = iif(vModelo = '55', 50, 1)) then
        begin
          // Gerar Lote XML Notas Fiscais
          TNotaFiscalEmitidaLote.GerarLoteNFe;
          // Assinar Notas Fiscais
          TNotaFiscalEmitidaLote.AssinarLoteNFe;
          // Validar Notas Fiscais
          TNotaFiscalEmitidaLote.ValidarLoteNFe;
          // Transmitir lote de Notas fiscais
          try
            if (pDispararErro) then
              vErro := TNotaFiscalEmitidaLote.TransmitirLoteNFe()
            else
              vErro := TNotaFiscalEmitidaLote.TransmitirLoteNFe(TGlobal.GetInstance.EmpnResolverRetransmitir = 'S');
          except
            on E : Exception do
            begin
              FrmLoadingNFe.mmoResposta.Lines.Add(e.Message);
              if vErro <> EmptyStr then
              begin
                if (TNotaFiscalEmitida.vMsgErroTransmitirPendentes = EmptyStr) then
                  TNotaFiscalEmitida.vMsgErroTransmitirPendentes := 'Erro ao transmitir notas Não Transmitidas: ';
                TNotaFiscalEmitida.vMsgErroTransmitirPendentes := TNotaFiscalEmitida.vMsgErroTransmitirPendentes  + E.Message + '.';
              end;
            end;
          end;

          DMNFe.ACBrNFeNota.NotasFiscais.Clear;
        end;


        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
      end;
    finally
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    end;

    if (DMNFe.ACBrNFeNota.NotasFiscais.Count > 0) then
    begin
      // Gerar Lote XML Notas Fiscais
      TNotaFiscalEmitidaLote.GerarLoteNFe;
      // Assinar Notas Fiscais
      TNotaFiscalEmitidaLote.AssinarLoteNFe;
      // Validar Notas Fiscais
      TNotaFiscalEmitidaLote.ValidarLoteNFe;
      // Transmitir lote de Notas fiscais
      try
        if (pDispararErro) then
          vErro := TNotaFiscalEmitidaLote.TransmitirLoteNFe()
        else
          vErro := TNotaFiscalEmitidaLote.TransmitirLoteNFe(TGlobal.GetInstance.EmpnResolverRetransmitir = 'S');
      except
        on E : Exception do
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add(e.Message);
          if vErro <> EmptyStr then
          begin
            if (TNotaFiscalEmitida.vMsgErroTransmitirPendentes = EmptyStr) then
              TNotaFiscalEmitida.vMsgErroTransmitirPendentes := 'Erro ao transmitir notas Não Transmitidas: ';
            TNotaFiscalEmitida.vMsgErroTransmitirPendentes := TNotaFiscalEmitida.vMsgErroTransmitirPendentes  + E.Message + '.';
          end;
        end;
      end;
      DMNFe.ACBrNFeNota.NotasFiscais.Clear;
    end;

    if (pDispararErro) and (TNotaFiscalEmitida.vMsgErroTransmitirPendentes <> EmptyStr) then
      raise Exception.Create(TNotaFiscalEmitida.vMsgErroTransmitirPendentes);

  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

class procedure TNotaFiscalEmitidaPendente.TransmitirTodasOffLine(
  pDispararErro: Boolean);
var
  vFiltro, vModelo: string;
  vRegistro, vUltimoItem: Integer;
  vDataContigencia: TDateTime;
begin
  try
    // Gravar e garantir que notas fiscais não estáo em edição
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

    TNotaFiscalEmitida.vMsgErroTransmitirOFF := EmptyStr;
    vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
    vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter   := 'nf_selecionado = ''S'' and nfe_forma_emissao = 9 and ((nf_status = ''S'') or (nf_status = ''A''))';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'TRANSMITINDO NOTAS OFFLINE', 'G');
      vModelo := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString;
      UClassNFe.ConfigurarComponente(vModelo);
      TNotaFiscalEmitida.vErroTransmissao := EmptyStr;
      // Limpar componente acbr e mandar preencher
      DMNFe.ACBrNFeNota.NotasFiscais.Clear;
      // Preencher NF-e
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
      FrmLoadingNFe.mmoResposta.Lines.Add('Carregando lote...');
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
      begin
        // se for não transmitida Gera XML novamente
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'A') then
        begin
          // Preencher NF-e
          UClassNFe.PreencherDadosNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
          FrmLoadingNFe.mmoResposta.Lines.Add('Gerando XML Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);

          vUltimoItem := DMNFe.ACBrNFeNota.NotasFiscais.Count - 1;
          vDataContigencia := (DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dEmi - 29);
          if (DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dhCont < vDataContigencia) then
            DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dhCont := DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dEmi;
        end
        else
        // se for sem retorno carrega XML novamente
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'S') then
        begin
          UClassNFe.CarregarComponenteNFeComXML(UClassNFe.RetornarXMLNFe(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger));
          FrmLoadingNFe.mmoResposta.Lines.Add('Adicionando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);

          vUltimoItem := DMNFe.ACBrNFeNota.NotasFiscais.Count - 1;
          vDataContigencia := (DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dEmi - 29);
          if (DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dhCont < vDataContigencia) then
            DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dhCont := DMNFe.ACBrNFeNota.NotasFiscais.Items[vUltimoItem].NFe.Ide.dEmi;
        end;

        if (DMNFe.ACBrNFeNota.NotasFiscais.Count = iif(vModelo = '55', 50, 1)) then
        begin
          // Gerar Lote XML Notas Fiscais
          FrmLoadingNFe.mmoResposta.Lines.Add('Gerando lote...');
          UClassNFe.GerarNotaFiscal(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
          // Assinar Notas Fiscais
          FrmLoadingNFe.mmoResposta.Lines.Add('Assinando lote...');
          UClassNFe.AssinarNotaFiscal;
          // Validar Notas Fiscais
          FrmLoadingNFe.mmoResposta.Lines.Add('Validando lote...');
          UClassNFe.ValidarNotaFiscal;

          // Transmitir lote de Notas fiscais
          FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo lote...');
          try
            TNotaFiscalEmitida.vErroTransmissao := UClassNFe.TransmitirNotaFiscal(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
            if (TNotaFiscalEmitida.vErroTransmissao <> EmptyStr) then
            begin
              FrmLoadingNFe.mmoResposta.Lines.Add(TNotaFiscalEmitida.vErroTransmissao);
              if (TNotaFiscalEmitida.vMsgErroTransmitirOFF = EmptyStr) then
                TNotaFiscalEmitida.vMsgErroTransmitirOFF := 'Erro na transmissão das Notas Fiscais OFFLINE: ' + sLineBreak + TNotaFiscalEmitida.vErroTransmissao;
            end;
          except
            on E : Exception do
            begin
              FrmLoadingNFe.mmoResposta.Lines.Add(E.Message);
              if (TNotaFiscalEmitida.vMsgErroTransmitirOFF = EmptyStr) then
                TNotaFiscalEmitida.vMsgErroTransmitirOFF := 'Erro na transmissão das Notas Fiscais OFFLINE: ' + sLineBreak + E.Message;
            end;
          end;

          DMNFe.ACBrNFeNota.NotasFiscais.Clear;
        end;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
      end;

      if (DMNFe.ACBrNFeNota.NotasFiscais.Count > 0) then
      begin
        // Gerar Lote XML Notas Fiscais
        FrmLoadingNFe.mmoResposta.Lines.Add('Gerando lote...');
        UClassNFe.GerarNotaFiscal(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
        // Assinar Notas Fiscais
        FrmLoadingNFe.mmoResposta.Lines.Add('Assinando lote...');
        UClassNFe.AssinarNotaFiscal;
        // Validar Notas Fiscais
        FrmLoadingNFe.mmoResposta.Lines.Add('Validando lote...');
        UClassNFe.ValidarNotaFiscal;

        // Transmitir lote de Notas fiscais
        FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo lote...');
        try
          TNotaFiscalEmitida.vErroTransmissao := UClassNFe.TransmitirNotaFiscal(DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
          if (TNotaFiscalEmitida.vErroTransmissao <> EmptyStr) then
          begin
            FrmLoadingNFe.mmoResposta.Lines.Add(TNotaFiscalEmitida.vErroTransmissao);
            if (TNotaFiscalEmitida.vMsgErroTransmitirOFF = EmptyStr) then
              TNotaFiscalEmitida.vMsgErroTransmitirOFF := 'Erro na transmissão das Notas Fiscais OFFLINE: ' + sLineBreak + TNotaFiscalEmitida.vErroTransmissao;
          end;
        except
          on E : Exception do
          begin
            FrmLoadingNFe.mmoResposta.Lines.Add(E.Message);
            if (TNotaFiscalEmitida.vMsgErroTransmitirOFF = EmptyStr) then
              TNotaFiscalEmitida.vMsgErroTransmitirOFF := 'Erro na transmissão das Notas Fiscais OFFLINE: ' + sLineBreak + E.Message;
          end;
        end;
        DMNFe.ACBrNFeNota.NotasFiscais.Clear;
      end;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    if Assigned(FrmLoadingNFe) then
      FreeAndNil(FrmLoadingNFe);
    Application.ProcessMessages;
    if (pDispararErro) and (TNotaFiscalEmitida.vMsgErroTransmitirOFF <> EmptyStr) then
      raise Exception.Create(TNotaFiscalEmitida.vMsgErroTransmitirOFF);
  end;
end;

class procedure TNotaFiscalEmitidaPendente.VerificarSelecaoNotasPendentes(
  pAcao: string);
var
  registro, vPessoa: Integer;
  vFiltro: String;
  vModelo: String;
  vExisteOffLine, vExisteErro: Boolean;
  mensagem: string;
begin
  vExisteOffLine := False;
  vExisteErro := False;
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := 'nf_selecionado = ''S''';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
//    if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
//      raise Exception.Create('Nenhuma Nota Fiscal foi selecionada.');


    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
    vModelo := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO.AsString <> vModelo) then
        raise Exception.Create('Não ? possível selecionar Notas Fiscais com modelos diferentes.');

      if (pAcao = 'TRANSMITIR') then
      begin
        if (TNotaFiscalEmitidaItem.VerificarItensNotaFiscal(mensagem, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger) > 0) then
        begin
          raise Exception.Create('Não ? possível transmitir notas com itens não informados. ' + sLineBreak +
                                 'Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + sLineBreak +
                                 'Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
        end;
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SUBSTITUIDA.AsString = 'S') then
          raise Exception.Create('Não ? possível transmitir notas fiscais substituídas.');
      end;
      if (pAcao = 'RETRANSMITIR') then
      begin
        if (TNotaFiscalEmitidaItem.VerificarItensNotaFiscal(mensagem, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger) > 0) then
        begin
          raise Exception.Create('Não ? possível rettansmitir notas com itens não informados. ' + sLineBreak +
                                 'Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsString + sLineBreak +
                                 'Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO.AsString);
        end;
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_SUBSTITUIDA.AsString = 'S') then
          raise Exception.Create('Não ? possível Retransmitir notas fiscais substituídas.');

        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENFE_FORMA_EMISSAO.AsInteger = 9) then
          raise Exception.Create('Não ? possível Retransmitir Notas Fiscais com Forma de Emissão 9-OFFLINE.');
      end;

      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.AsString = 'E') then
        vExisteErro := True;
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENFE_FORMA_EMISSAO.AsInteger = 9) then
        vExisteOffLine := True;

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Next;
    end;
    if (pAcao = 'INUTILIZAR') then
    begin
      if (vExisteErro) and (MessageDlg('Tem certeza que deseja Inutilizar as Notas Fiscais com Status ERRO DE VALIDAÇÃO?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        raise Exception.Create('Desmarque as notas com Status ERRO DE VALIDAÇÃO e tente Inutlizar novamente');

      if (vExisteOffLine) and (MessageDlg('Tem certeza que deseja Inutilizar as notas com Forma de Emissão 9-OFFLINE?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        raise Exception.Create('Desmarque as Notas Fiscais com Forma de Emissão 9-OFFLINE e tente Inutlizar novamente');
    end;

    if (pAcao = 'TRANSMITIR') then
    begin
      if (vExisteErro) then
        MessageDlg('Notas Fiscais com Status ERRO DE VALIDAÇÃO não serão transmitidas', mtInformation, [mbOk], 0);
    end;

    if (pAcao = 'VERIFICAR') then
    begin
      if (vExisteErro) then
        MessageDlg('Notas Fiscais com Status ERRO DE VALIDAÇÃO não serão transmitidas', mtInformation, [mbOk], 0);
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
  end;
end;

class procedure TNotaFiscalEmitidaPendente.RecalcularTributacaoNotasFiscais;
var
  ParametroAberturaNF: TParametro;
  i, vNotaFiscal, Registro: integer;
  vStatusNF: string;
  vFiltro: String;
begin
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.disableControls;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := 'nf_selecionado = ''S''';
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;

  ConstruiSplash('Recalculando tributação dos itens dos Documentos', 'V', True);
  FrmSplash.pbProgresso.Properties.Min := 0;
  FrmSplash.pbProgresso.Properties.Max := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.recordcount;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      FrmSplash.pbProgresso.Position := FrmSplash.pbProgresso.Position + 1;
      FrmSplash.pbProgresso.Refresh;

      vStatusNF := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.asString;

      if vStatusNF <> 'A' then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.next;
      end
      else
      begin
        vNotaFiscal    :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.asInteger;
        ParametroAberturaNF.pInteger01 := vNotaFiscal;
        ParametroAberturaNF.pString01 := 'MANUAL';
        TNotaFiscalEmitida.IniciarCadastro('A', ParametroAberturaNF);
        TNotaFiscalEmitidaItem.RecalcularTributacaoItens;
        TNotaFiscalEmitida.FinalizarCadastro('CON', 'A');
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.next;
      end;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    DestruirSplash();
  end;
end;

class procedure TNotaFiscalEmitidaPendente.AtualizarNcmItemsNF(pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  pNota, registro: Integer;
  vStatusNF, vFiltro: string;
begin
  Query := TFDQuery.Create(nil);
  try
      try
         vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
         registro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;

         DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.disableControls;

         DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
         DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := 'nf_selecionado = ''S''';
         DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;

         ConstruiSplash('Recalculando tributação dos itens dos Documentos', 'V', True);
         FrmSplash.pbProgresso.Properties.Min := 0;
         FrmSplash.pbProgresso.Properties.Max := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.recordcount;

         pTransacao.StartTransaction;
         DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.first;
         while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
         begin
             FrmSplash.pbProgresso.Position := FrmSplash.pbProgresso.Position + 1;
             FrmSplash.pbProgresso.Refresh;
             vStatusNF := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.asString;

             if (vStatusNF <> 'A') and
                (vStatusNF <> 'E') then
             continue;

             pNota:= DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.asInteger;

             Query.Connection := DMBase.fdconBase;
             Query.Transaction := pTransacao;
             Query.Close;
             Query.SQL.Clear;
             Query.SQL.Add(' update                                                                      ');
             Query.SQL.Add('     tb_nota_fiscal_item                                                     ');
             Query.SQL.Add('     set nfi_ncm = (select PRD_NCM from tb_produto                           ');
             Query.SQL.Add('    where PRD_ID = NFI_PRODUTO)                                              ');
             Query.SQL.Add('    where (nfi_empresa = :nfi_empresa and nfi_nota_fiscal = :nfi_nota_fiscal)');
             Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId ;
             Query.ParamByName('nfi_nota_fiscal').AsInteger  := pNota;
             Query.ExecSql;

             Query.Close;
             Query.SQL.Clear;
             Query.SQL.Add(' update                                                                      ');
             Query.SQL.Add('     tb_nota_fiscal_item                                                     ');
             Query.SQL.Add('     set nfi_cest = (select PRDT_CEST from tb_produto_tributo                ');
             Query.SQL.Add('    where PRDT_PRODUTO = NFI_PRODUTO and PRDT_EMPRESA = :NFI_EMPRESA)                                        ');
             Query.SQL.Add('    where (nfi_empresa = :nfi_empresa and nfi_nota_fiscal = :nfi_nota_fiscal)');
             Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId ;
             Query.ParamByName('nfi_nota_fiscal').AsInteger  := pNota;
             Query.ExecSql;

             DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.next
         end;
         pTransacao.Commit;
       except
           on E: Exception do
           begin
              MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
           end;
       end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    DestruirSplash();

    FreeAndNil(Query);
  end;
end;


class procedure TNotaFiscalEmitidaPendente.PreencherProdutosSugeridosItensNF;
var ParametroAberturaNF: TParametro;
registro, vNotaFiscal: integer;
vStatusNF, vFiltro: string;
i, total: Integer;
begin
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.disableControls;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := 'nf_selecionado = ''S''';
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;

  ConstruiSplash('Preenchendo Sugeridos...', 'V', True);
  Total := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.recordcount;
  i:=0;
  FrmSplash.pbProgresso.Properties.Min := i;
  FrmSplash.pbProgresso.Properties.Max := Total;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.first;
  try
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      ConstruiSplash('Preenchendo Sugeridos...', 'V', True);
      i := i + 1;
      FrmSplash.pbProgresso.Position := i;
      FrmSplash.pbProgresso.Properties.Max := Total;
      FrmSplash.pbProgresso.Refresh;
      vStatusNF := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.asString;

      if vStatusNF <> 'A' then
      begin
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.next;
      end
      else
      begin
          vNotaFiscal    :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.asInteger;
          ParametroAberturaNF.pInteger01 := vNotaFiscal;
          ParametroAberturaNF.pString01 := 'MANUAL';

          TNotaFiscalEmitida.IniciarCadastro('A', ParametroAberturaNF);
          TNotaFiscalEmitidaItemSugerido.PreencherComSugeridos(false);
          TNotaFiscalEmitida.FinalizarCadastro('CON', 'A');

          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.next;
      end;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;
    DestruirSplash();
  end;
end;


class procedure TNotaFiscalEmitidaPendente.RecalcularTotaisNF;
var
  registro, vNota: Integer;
  pAbertura: TParametro;
  vStatusNF, vFiltro: string;
begin
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.disableControls;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := 'nf_selecionado = ''S''';
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;

  ConstruiSplash('Recalculando Totais...', 'V', True);
  FrmSplash.pbProgresso.Properties.Min := 0;
  FrmSplash.pbProgresso.Properties.Max := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.recordcount;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.first;
  try
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
       FrmSplash.pbProgresso.Position := FrmSplash.pbProgresso.Position + 1;
       FrmSplash.pbProgresso.Refresh;
       vStatusNF := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.asString;
       if (vStatusNF = 'A') or (vStatusNF = 'E') then
          begin
            vNota    :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.asInteger;
            pAbertura.pInteger01 := vNota;
            pAbertura.pString01 := 'MANUAL';
            TNotaFiscalEmitida.IniciarCadastro('A', pAbertura);
            TNotaFiscalEmitida.CalcularValorNotaFiscal('A');
            TNotaFiscalEmitida.FinalizarCadastro('CON', 'A');
          end;
       DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.next;
    end;
  finally
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', registro);
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;

     DestruirSplash();
  end;
end;


class procedure TNotaFiscalEmitidaPendente.RecalcularAjustesC195NotasFiscais;
var
  ParametroAberturaNF: TParametro;
  registro, vNotaFiscal: integer;
  vStatusNF, vFiltro: string;
begin
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.AsInteger;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.disableControls;

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := 'nf_selecionado = ''S''';
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;

  ConstruiSplash('Recalculando Ajustes C195/C197...', 'V', True);
  FrmSplash.pbProgresso.Properties.Min := 0;
  FrmSplash.pbProgresso.Properties.Max := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.recordcount;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.first;
  try
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Eof) do
    begin
      FrmSplash.pbProgresso.Position := FrmSplash.pbProgresso.Position + 1;
      FrmSplash.pbProgresso.Refresh;
      vStatusNF := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS.asString;

      vNotaFiscal    :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID.asInteger;
      ParametroAberturaNF.pInteger01 := vNotaFiscal;
      ParametroAberturaNF.pString01 := 'MANUAL';
      TNotaFiscalEmitida.IniciarCadastro('A', ParametroAberturaNF);
      TNotaFiscalEmitidaItem.RecalcularTributacaoAjustesItens;
      TNotaFiscalEmitida.FinalizarCadastro('CON', 'V');

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.next;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := False;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filter := vFiltro;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Filtered := True;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Locate('nf_id', registro);
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.Refresh;
     DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.EnableControls;

     DestruirSplash();
  end;
end;


end.
