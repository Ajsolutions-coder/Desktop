unit UClassNFePreencher;

interface

uses MidasLib, Midas, StrUtils, UDMNFe, UClassGlobal, System.SysUtils, ACBrNFe, FireDAC.Comp.Client, ACBRNFe.Classes, pcnConversao, pcnConversaoNFe, Controls, DateUtils,
  pcnAuxiliar, ACBrValidador, ACBrUtil, SHDocVw, Winapi.msxml, System.Variants, System.Classes, Forms,
  UClassCliente, ACBrDFeSSL, ACBrDFeConfiguracoes, blcksock, Winapi.ShellAPI, Winapi.Windows, MaskUtils, ClientClassesUnit1,
  vcl.Dialogs,ACBRNFeDANFECLass, ACBrNFeNotasFiscais, UClassFornecedor, UDMBase, UClassNaturezaOperacao, UClassNFeDadosAdicionais;

type
  
  TNFePreencher = class
    private
      FDMNFe: TDMNFe;
//      FNFeLote: TNFeLote;
      var
        ok, vOpInterEstadual: Boolean;
        vSeqItens, vSeqParcela: Integer;
        vQtdeItens: Integer;
        vAberturaVeiculo, vAberturaDI: TParametro;
        vCodigoEAN: string;
        vDesconto, vValorFatura, vTotalFinanceiroInformado, vTrocoTemp: Currency;
        vTipoDest, vGrupoCFOP: string;
        vValorTributos : TValorTributos;
        vObsFCP, vObsDifal, vObsLote, vObsICMSDeson, vObsVolume: String;
        vDataContigencia: TDateTime;
        vIndIntermeriador: Integer;
        vFornecedor: TFornecedor;
        GeraFunrural: String;
        vNF : NotaFiscal;
        vItemNF: ACBRNFe.Classes.TDetCollectionItem;
        vNaturezaOperacao: TNaturezaOperacao;

      procedure AbrirQueryCombOrigem();
      procedure AbrirQuery(pNotaFiscal: Integer);
      procedure AbrirQueryDI(pAbertura: TParametro);
      procedure AbrirQueryListaRecebimentosEspecie(pNotaFiscal: Integer);
      procedure AbrirQueryListaFinanceiro(pNotaFiscal: Integer);
      procedure FecharQuery();

      procedure AtualizarDtHrContigencia(pDataHora: TDateTime);
      function RetornarEmailDestinatario(pNota: integer): string;

      // Capa
      function PreencherIde(pDataHora: TDateTime): Boolean;
      procedure NotasReferenciadas();
      procedure ResponsavelTecnico();
      procedure Emitente();
      procedure Destinatario();
      procedure LocalEntregaRetirada();

      // Itens
      procedure ItemProduto();
      procedure ItemLotes();
      procedure ItemImportacao();
      procedure ItemImposto();
      procedure ItemCombustivel();
      procedure ItemMedicamento();
      procedure ItemArma();
      procedure ItemVeiculo();
      procedure Itens();
      procedure Financeiro();

      procedure Transporte();
      procedure Exportacao();
      procedure Total();
      procedure TotalRetencaoTributos();

      procedure Observacao();

    public
      constructor Create(var pDMNFe: TDMNFe); reintroduce;
      destructor Destroy; override;
      function PreencherDadosNFe(pIdNotaFiscal: Integer; pTransacao: TFDTransaction; pDataHora: TDateTime = 0): Boolean;

  end;

implementation
{ TNFePreencher }

uses UclassNotaFiscalEmitidaItemVeiculo; //, UClassCartaoCredito;

function TNFePreencher.PreencherDadosNFe(pIdNotaFiscal: Integer;
  pTransacao: TFDTransaction; pDataHora: TDateTime): Boolean;
begin
  GeraFunrural := 'N';
  vDesconto := 0;
  Result := False;
  try
    AbrirQuery(pIdNotaFiscal);
    vNaturezaOperacao := uClassNaturezaOperacao.RetornarDadosNatOp(FDMNFe.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.asinteger);
    try
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger <> 3) and  not(pDataHora > 0) and (FDMNFe.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'A')
        and (FormatDateTime('MMAA', FDMNFe.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime) <> FormatDateTime('MMAA', getNow)) then
        raise Exception.Create('Não é possível a transmissão de Notas com data de emissão de meses e anos diferentes do atual.');

      vNF := FDMNFe.ACBrNFeNota.NotasFiscais.Add;

      try
        Self.PreencherIde(pDataHora);
      except
        on E: Exception do
        begin
          raise Exception.Create('IDE: '+E.Message);
        end;
      end;

      try
        Self.NotasReferenciadas;
      except
        on E: Exception do
        begin
          raise Exception.Create('Notas referenciadas: '+E.Message);
        end;
      end;


      try
        Self.ResponsavelTecnico;
      except
        on E: Exception do
        begin
          raise Exception.Create('Responsável: '+E.Message);
        end;
      end;

      try
        Self.Emitente();
      except
        on E: Exception do
        begin
          raise Exception.Create('Emitente: '+E.Message);
        end;
      end;

      try
        Self.Destinatario();
      except
        on E: Exception do
        begin
          raise Exception.Create('Destinatario: '+E.Message);
        end;
      end;

      try
        Self.LocalEntregaRetirada();
      except
        on E: Exception do
        begin
          raise Exception.Create('Local entrega: '+E.Message);
        end;
      end;

      try
        Self.Itens();
      except
        on E: Exception do
        begin
          raise Exception.Create('Itens: '+E.Message);
        end;
      end;

      try
        Self.Financeiro();
      except
        on E: Exception do
        begin
          raise Exception.Create('Financeiro: '+E.Message);
        end;
      end;

      try
        Self.Transporte();
      except
        on E: Exception do
        begin
          raise Exception.Create('Transporte: '+E.Message);
        end;
      end;

      try
        Self.Exportacao();
      except
        on E: Exception do
        begin
          raise Exception.Create('Exportacao: '+E.Message);
        end;
      end;

      try
        Self.Total();
      except
        on E: Exception do
        begin
          raise Exception.Create('Total: '+E.Message);
        end;
      end;

      try
        Self.TotalRetencaoTributos();
      except
        on E: Exception do
        begin
          raise Exception.Create('TotalRetencaoTributos: '+E.Message);
        end;
      end;

      try
        Self.Observacao();
      except
        on E: Exception do
        begin
          raise Exception.Create('TotalRetencaoTributos: '+E.Message);
        end;
      end;

      Result := True;
      FecharQuery;
    finally
      try
        if Assigned(vNaturezaOperacao) then
          FreeAndNil(vNaturezaOperacao);
      except
      end;
    end;

  except
    on E: Exception do
    begin
      try
        FecharQuery;
      except
      end;
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
    end;
  end;
end;

function TNFePreencher.PreencherIde(pDataHora: TDateTime): Boolean;
begin
  with vNF.NFe do
  begin
//      infNFe.Versao := 1.0;
    // UF Ambiente WS
    Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUf);
    // ID da Nota Fiscal (MUITO IMPORTANTE PARA PEGAR O RETORNO)
    Ide.cNF := FDMNFe.fdqryTB_NOTA_FISCALNFE_CNF.AsInteger;
    // Natureza Operação
    Ide.natOp := FDMNFe.fdqryTB_NOTA_FISCALNOP_DESCRICAO_NF.AsString;
    // Indicação Pagamento
    if not(FDMNFe.ACBrNFeNota.Configuracoes.Geral.VersaoDF = ve400) then
    begin
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_GERA_FINANCEIRO.AsString = 'S') and (FDMNFe.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) then
      begin
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_IND_PAGTO.AsString = 'V') then
          Ide.indPag := ipVista
        else
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_IND_PAGTO.AsString = 'P') then
          Ide.indPag := ipPrazo
        else
          Ide.indPag := ipOutras;
      end
      else
        Ide.indPag := ipOutras;
    end;
    // Modelo (NF-e = 55) (Formulário = 1)
    Ide.modelo := StrToIntDef(FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString, 0);
    // Serie
    Ide.serie := FDMNFe.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger;
    // Número NFe
    Ide.nNF := FDMNFe.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;
    // Data Emissão
    if FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger = 65 then
    begin
      if pDataHora > 0 then
        Ide.dEmi := pDataHora
      else
        Ide.dEmi := FDMNFe.fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO.AsDateTime;
    end
    else
    begin
      Ide.dEmi := FDMNFe.fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO.AsDateTime;
      // Data Saída/Entada
      Ide.dSaiEnt := StrToDateTime(FDMNFe.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsString + ' ' + FDMNFe.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsString);
      // Horas Saida
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime > 0) then
        Ide.hSaiEnt := StrToDateTime(FDMNFe.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsString + ' ' + FDMNFe.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsString);
    end;

    // Tipo NFe
    Ide.tpNF := iif(FDMNFe.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S',tnSaida, tnEntrada);
    // idDest
    // operação Interestadual ou Interna
    if (FDMNFe.ACBrNFeNota.Configuracoes.Geral.ModeloDF = moNFCe) then
      Ide.idDest := doInterna
    else
    begin
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') or (FDMNFe.fdqryTB_NOTA_FISCALNF_EXPORTACAO.AsString = 'S') then
      begin
        vOpInterEstadual := False;
        if FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CONS_FINAL.asString <> 'S' then
        Ide.idDest := doExterior
        else
        Ide.idDest := doInterna;
      end
      else
      if (FDMNFe.fdqryTB_NOTA_FISCALEST_SIGLA.AsString = FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_UF.AsString) then
      begin
        if (FDMNFe.fdqryTB_NOTA_FISCALEMP_CNPJ.asString = FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF.asstring)
           and ((copy(FDMNFe.fdqryTB_NOTA_FISCALNOP_CFOP.asstring, 1, 1) = '6') or (copy(FDMNFe.fdqryTB_NOTA_FISCALNOP_CFOP.asstring, 1, 1) = '2')) then
        begin
          vOpInterEstadual := True;
          Ide.idDest := doInterestadual;
        end
        else
        begin
          vOpInterEstadual := False;
          Ide.idDest := doInterna;
        end;
      end
      else
      begin
        if (copy(FDMNFe.fdqryTB_NOTA_FISCALNOP_CFOP_INTERESTADUAL.asstring, 1, 1) = '5')
        or (copy(FDMNFe.fdqryTB_NOTA_FISCALNOP_CFOP_INTERESTADUAL.asstring, 1, 1) = '1') then
        begin
          vOpInterEstadual := False;
          Ide.idDest := doInterna;
        end
        else
        begin
          vOpInterEstadual := True;
          Ide.idDest := doInterestadual;
        end;
      end;
    end;
    // Código Municipio
    if not(FDMNFe.fdqryTB_NOTA_FISCALCID_CODIGO_MUNICIPIO.AsInteger > 0) then
      raise Exception.Create('Código Município do Emitente inválido. VERIFIQUE!');
    Ide.cMunFG := FDMNFe.fdqryTB_NOTA_FISCALCID_CODIGO_MUNICIPIO.AsInteger;
    // Tipo emissão 1 - teNormal, 2 - teContingencia, 3 - teSCAN, 4 - teDPEC, 5 - teFSDA  6 - teSVCAN, 7 - teSVCRS, 8 - teSVCSP, 9 - teOffLine
    Ide.tpEmis := StrToTpEmis(ok, FDMNFe.fdqryTB_NOTA_FISCALNFE_FORMA_EMISSAO.AsString);
    // Ambiente
    Ide.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));
    // Finalidade
    Ide.finNFe := StrToFinNFe(ok, FDMNFe.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString);
    // Consumidor final Sim ou Não
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CONS_FINAL.AsString = 'S') then
      Ide.indFinal := cfConsumidorFinal
    else
      Ide.indFinal := cfNao;
    // Indicação de presença do comprador
    Ide.indPres := StrToPresencaComprador(ok, FDMNFe.fdqryTB_NOTA_FISCALNF_IND_PRES.AsString);

    vIndIntermeriador := StrToIntDef(FDMNFe.fdqryTB_NOTA_FISCALNF_IND_INTERMEDIADOR.AsString, -1);

    if (vIndIntermeriador = -1) then
      ide.indIntermed := StrToIndIntermed(ok, '')
    else
    begin
      ide.indIntermed := StrToIndIntermed(ok, IntToStr(vIndIntermeriador));
      if (vIndIntermeriador = 1) then
      begin
        with infIntermed do
        begin
          CNPJ := FDMNFe.fdqryTB_NOTA_FISCALNF_INTERM_CNPJ.AsString;
          idCadIntTran := FDMNFe.fdqryTB_NOTA_FISCALNF_INTERM_IDENT_USUARIO.AsString;
        end;
      end;
    end;

    // Se for Contigencia
    if (FDMNFe.fdqryTB_NOTA_FISCALNFE_FORMA_EMISSAO.AsInteger > 1) then
    begin
      vDataContigencia := (Ide.dEmi - 29);
      if (TGlobal.GetInstance.EmpnDtHrCont < vDataContigencia) then
        AtualizarDtHrContigencia(Ide.dEmi);

      if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      begin
        Ide.dhCont := TGlobal.GetInstance.EmpnDtHrCont;
        Ide.xJust := TGlobal.GetInstance.EmpnMotivoContNFCe;
        if not(Length(Trim(TGlobal.GetInstance.EmpnMotivoContNFCe)) > 15) then
          raise Exception.Create('Para emissão de NFC-e em contigência é necessário uma justificativa com mais de 15 caracteres.');
      end
      else
      begin
        Ide.dhCont := TGlobal.GetInstance.EmpnDtHrCont;
        Ide.xJust := TGlobal.GetInstance.EmpnMotivoCont;
        if not(Length(Trim(TGlobal.GetInstance.EmpnMotivoCont)) > 15) then
          raise Exception.Create('Para emissão de NF-e em contigência é necessário uma justificativa com mais de 15 caracteres.');
      end
    end;
    // Versão do aplicativo
    Ide.verProc := '1.0'; //DMBase.Versao;
  end;
end;

procedure TNFePreencher.ResponsavelTecnico;
begin
  // Responsável Técnico -----------------------------------------------------------------------------------------------
  if (TGlobal.GetInstance.EmrtCNPJ <> EmptyStr)  then
  begin
    with vNF.NFe do
    begin
      infRespTec.idCSRT   := TGlobal.GetInstance.EmrtIdCSRT;
      infRespTec.hashCSRT := TGlobal.GetInstance.EmrtCSRT;
      infRespTec.CNPJ     := TGlobal.GetInstance.EmrtCNPJ;
      infRespTec.xContato := TGlobal.GetInstance.EmrtNome;
      infRespTec.email    := TGlobal.GetInstance.EmrtEmail;
      infRespTec.fone     := TGlobal.GetInstance.EmrtTelefone;
    end;
  end;
end;

function TNFePreencher.RetornarEmailDestinatario(pNota: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := FDMNFe.fdtransNFe;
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


procedure TNFePreencher.Total;
begin
  with vNF.NFe.Total do
  begin
    // total produtos
    with ICMSTot do
    begin
      // se for NF pag Eletronico não informa demais tributações
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_PAG_ELETRONICO.AsString = 'S') then
      begin
        vBC        := 0;
        vICMS      := 0;
        vICMSDeson := 0;
        vFCP       := 0;
        vBCST      := 0;
        vST        := 0;
        vFCPST     := 0;
        vFCPSTRet  := 0;
        vProd      := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat;
        vFrete     := 0;
        vSeg       := 0;
        vDesc      := 0;
        vII        := 0;
        vIPI       := 0;
        vIPIDevol  := 0;
        vPIS       := 0;
        vCOFINS    := 0;
        vOutro     := 0;
        vNF        := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;

      end
      else
      begin
        vBC := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat;
        // SN não tem FCP (soma ao ICMS)
        if (TGlobal.GetInstance.EmpCrt = 1) then
        begin
          vICMS   := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat + FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsFloat;
          vFCP      := 0;
          vICMSDeson := 0;
        end
        else
        begin
          vICMS   := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat;
          vFCP      := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsFloat;
          vICMSDeson := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat;
        end;

        // ICMS Monofasico
        qBCMono := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_MONO.AsFloat;
        vICMSMono := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_MONO.AsFloat;
        qBCMonoReten := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_MONO_RETEN.AsFloat;
        vICMSMonoReten := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_MONO_RETEN.AsFloat;
        qBCMonoRet := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_MONO_RET.AsFloat;
        vICMSMonoRet := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_MONO_RET.AsFloat;

        // Partilha ICMS e FCP
        vFCPUFDest   := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP_UF_DEST.AsFloat;
        vICMSUFRemet := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM.AsFloat;
        vICMSUFDest  := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat;
        // FCP
        vFCPST    := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsFloat;
        vFCPSTRet := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsFloat;
        // ST
        vBCST   := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat;
        vST     := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat;
        // Produtos
        vProd   := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat;
        vFrete  := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat;
        vSeg    := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat;
        vDesc   := vDesconto; //DMNFe.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat;
        vOutro  := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat +
                   FDMNFe.fdqryTB_NOTA_FISCALNF_DESP_ADUANEIRAS.AsCurrency;
        // IPI PIS COFINS
        vIPI    := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat;
        vPIS    := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_PIS.AsFloat;
        vCOFINS := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_COFINS.AsFloat;
        vII :=  FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_II.AsFloat;
        vIPIDevol := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEV.AsFloat;


        // Tem que ser igual ao somatório dos itens
        //Total.ICMSTot.vTotTrib := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_TRIB.AsFloat;
        // TOTAL
        vNF := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
      end;
    end;

    // Grupo total ISSQN - serviços
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_SERVICOS.asCurrency > 0) then
    begin
      with ISSQNtot do
      begin
        vServ       := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_SERVICOS.asCurrency;
        vBC         := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ISS_BC.asCurrency;
        vISS        := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ISS.asCurrency;
        vPIS        := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_PIS_SERVICO.asCurrency;
        vCOFINS     := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_COFINS_SERVICO.asCurrency;
        dCompet     := iif(FDMNFe.fdqryTB_NOTA_FISCALNF_DT_PRESTACAO_SERVICO.AsDateTime > 0,
                           FDMNFe.fdqryTB_NOTA_FISCALNF_DT_PRESTACAO_SERVICO.AsDateTime, getDate);
        vDeducao    := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_DEDUCAO_ISS.asCurrency;
        vOutro      := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_RETENCAO_ISS.asCurrency;
        vDescIncond := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_DESC_INCOND_ISS.asCurrency;
        vDescCond   := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_DESC_COND_ISS.asCurrency;
        vISSRet     := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ISS_RETIDO.asCurrency;
        cRegTrib    := StrToRegTribISSQN(ok, FDMNFe.fdqryTB_NOTA_FISCALNF_ISS_REGIME_TRIBUTACAO.AsString);
      end;
    end;
  end;

end;

procedure TNFePreencher.TotalRetencaoTributos;
begin
  with vNF.NFe.Total.retTrib do
  begin
    vRetPIS := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_PIS_RET.asCurrency;
    vRetCOFINS := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_COFINS_RET.asCurrency;
    vRetCSLL := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_CSLL_RET.asCurrency;
    vBCIRRF := FDMNFe.fdqryTB_NOTA_FISCALNF_BC_IR_RET.asCurrency;
    vIRRF := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_IR_RET.asCurrency;
    vBCRetPrev := FDMNFe.fdqryTB_NOTA_FISCALNF_BC_PREV_RET.asCurrency;
    vRetPrev := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_PREV_RET.asCurrency;
  end;
end;

procedure TNFePreencher.Transporte;
begin
  with vNF.NFe do
  begin
    // Transporte
    // -------------------------------------------------------------------------------------------------------------------------------
    Transp.modFrete := StrTomodFrete(ok, FDMNFe.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString);
    // Volume

    with Transp.Vol.Add do
    begin
      qVol  := FDMNFe.fdqryTB_NOTA_FISCALNF_VOLUME.AsInteger;
      esp   := FDMNFe.fdqryTB_NOTA_FISCALNF_ESPECIE.AsString;
      marca := FDMNFe.fdqryTB_NOTA_FISCALNF_MARCA.AsString;
      nVol  := FDMNFe.fdqryTB_NOTA_FISCALNF_NUMERACAO.AsString;
      pesoL := FDMNFe.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsFloat;
      pesoB := FDMNFe.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsFloat;
    end;
    // Transportadora - Dados Transportador
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger > 0) then
    begin
      Transp.Transporta.CNPJCPF := FDMNFe.fdqryTB_NOTA_FISCALNF_TRANSP_CNPJ_CPF.AsString;
      Transp.Transporta.xNome   := FDMNFe.fdqryTB_NOTA_FISCALNF_TRANSP_NOME.AsString;
      Transp.Transporta.IE      := FDMNFe.fdqryTB_NOTA_FISCALNF_TRANSP_IE.AsString;
      Transp.Transporta.xEnder  := FDMNFe.fdqryTB_NOTA_FISCALNF_TRANSP_ENDERECO.AsString;
      Transp.Transporta.xMun    := FDMNFe.fdqryTB_NOTA_FISCALNF_TRANSP_CIDADE.AsString;
      Transp.Transporta.UF      := FDMNFe.fdqryTB_NOTA_FISCALNF_TRANSP_UF.AsString;
    end;

    if (Trim(FDMNFe.fdqryTB_NOTA_FISCALNF_PLACA.AsString) <> EmptyStr) and (FDMNFe.fdqryTB_NOTA_FISCALEST_SIGLA.AsString = FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_UF.AsString)  then
    begin
      Transp.veicTransp.placa   := Trim(FDMNFe.fdqryTB_NOTA_FISCALNF_PLACA.AsString);
      Transp.veicTransp.UF      := FDMNFe.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString;
    end;
  end;
end;

procedure TNFePreencher.AbrirQuery(pNotaFiscal: Integer);
begin
  try
    // Abrir Query para manutenção da Nota Fiscal
    FDMNFe.fdqryTB_NOTA_FISCAL.Transaction := FDMNFe.fdtransNFE;
    FDMNFe.fdqryTB_NOTA_FISCAL.Close;
    FDMNFe.fdqryTB_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    FDMNFe.fdqryTB_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pNotaFiscal;
    FDMNFe.fdqryTB_NOTA_FISCAL.Open;

    FDMNFe.fdqryTB_NOTA_FISCAL.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;;
    FDMNFe.fdqryTB_NOTA_FISCAL_LOCAL.Close;
    FDMNFe.fdqryTB_NOTA_FISCAL_LOCAL.ParamByName('nfl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    FDMNFe.fdqryTB_NOTA_FISCAL_LOCAL.ParamByName('nfl_id').AsInteger := pNotaFiscal;
    FDMNFe.fdqryTB_NOTA_FISCAL_LOCAL.Open;

    // AbrirQuery Itens NF
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Open();

    // AbrirQuery Itens NF
    FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.Close;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.ParamByName('nfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.ParamByName('nfr_nota_fiscal').AsInteger := pNotaFiscal;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.Open();

    FDMNFe.fdqryLISTA_LOTES.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;
    FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;
    FDMNFe.fdqryRECEBIMENTO_ESPECIE.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;

    //FNFeLote.MontarQueryItemsLote();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao abrir query: ' + sLineBreak + E.Message);
    end;
  end;
end;

procedure TNFePreencher.AbrirQueryCombOrigem;
begin
  FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.Transaction := FDMNFe.fdtransNFE;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.Close;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.ParamByName('nfco_empresa').Asinteger := FDMNFe.fdqryTB_NOTA_FISCALNF_EMPRESA.AsInteger;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.ParamByName('nfco_nota_fiscal').Asinteger := FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.ParamByName('nfco_item').Asinteger := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.Open;
end;

procedure TNFePreencher.AbrirQueryDI(pAbertura: TParametro);
begin
  FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
  FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_item').AsInteger := pAbertura.pInteger02;
  FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Open;
end;

procedure TNFePreencher.AbrirQueryListaFinanceiro(pNotaFiscal: Integer);
begin
  FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Close();
  FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.ParamByName('nff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.ParamByName('nff_nota_fiscal').AsInteger   := pNotaFiscal;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Open();
end;

procedure TNFePreencher.AbrirQueryListaRecebimentosEspecie(
  pNotaFiscal: Integer);
begin
  FDMNFe.fdqryRECEBIMENTO_ESPECIE.Transaction := FDMNFe.fdqryTB_NOTA_FISCAL.Transaction;
  FDMNFe.fdqryRECEBIMENTO_ESPECIE.Close();
  FDMNFe.fdqryRECEBIMENTO_ESPECIE.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  FDMNFe.fdqryRECEBIMENTO_ESPECIE.ParamByName('rec_nota_fiscal').AsInteger   := pNotaFiscal;
  FDMNFe.fdqryRECEBIMENTO_ESPECIE.Open();
end;

procedure TNFePreencher.AtualizarDtHrContigencia(pDataHora: TDateTime);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := FDMNFe.fdtransNFE;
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

constructor TNFePreencher.Create(var pDMNFe: TDMNFe);
begin
  inherited Create;
  FDMNFe := pDmNFe;
//  FNFeLote := TNFeLote.Create(FDmNFe);
end;

procedure TNFePreencher.Destinatario;
var
  vEmail: String;
  vEmailLista: TStringList;
begin
  with vNF.NFe do
  begin
   // Dados Destinatario Remetente -----------------------------------------------------------------------------------------------------------------
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '55') or (FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF.AsString <> EmptyStr)  then
    begin
      Dest.ISUF              := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_SUFRAMA.AsString;
      Dest.CNPJCPF           := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF.AsString;
      Dest.xNome             := copy(FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_NOME.AsString, 0, 60); // iif(TGlobal.GetInstance.EmpnWsAmbiente = 1, FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_NOME.AsString, 'NF-E EMITIDA EM AMBIENTE DE HOMOLOGACAO - SEM VALORFISCAL');
      Dest.EnderDest.xLgr    := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_LOGRADOURO.AsString;
      Dest.EnderDest.nro     := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_NUMERO.AsString;
      Dest.EnderDest.xCpl    := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_COMPLEMENTO.AsString;
      Dest.EnderDest.xBairro := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_BAIRRO.AsString;
      Dest.EnderDest.cMun    := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_COD_MUNICIPIO.AsInteger;
      Dest.EnderDest.xMun    := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CIDADE_NOME.AsString;

      Dest.EnderDest.UF      := FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_UF.AsString;
      Dest.EnderDest.CEP     := StrToIntDef(TGlobal.GetInstance.RemoveMascara(FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CEP.AsString), 0);
      Dest.EnderDest.cPais   := iif((FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_COD_PAIS.AsInteger > 0), FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_COD_PAIS.AsInteger, 1058);
      Dest.EnderDest.xPais   := iif((FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_COD_PAIS.AsInteger > 0), iif((TRIM(FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_PAIS.AsString) = EmptyStr), 'BRASIL', TRIM(FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_PAIS.AsString)), 'BRASIL');
      Dest.EnderDest.fone    := Copy(FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_FONE.AsString, 1, 14);

      vEmail := RetornarEmailDestinatario(FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      if (vEmail <> EmptyStr) then
      begin
       vEmail := SplitString(vEmail, ';')[0];
      end;
      Dest.Email := vEmail;

      // NFC-e não aceita IE
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        Dest.indIEDest := inNaoContribuinte
      else
      begin
        // Contribuinte, isento, não contribuinte
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') or (FDMNFe.fdqryTB_NOTA_FISCALNF_EXPORTACAO.AsString = 'S') or (FDMNFe.fdqryTB_NOTA_FISCALNF_DOC_EXTERIOR.AsString <> '') then
        begin
          Dest.idEstrangeiro := FDMNFe.fdqryTB_NOTA_FISCALNF_DOC_EXTERIOR.AsString;
          Dest.indIEDest := inNaoContribuinte
        end
        else
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_IND_IE.AsString = 'N') then
        begin
          Dest.indIEDest := inNaoContribuinte;
        end
        else
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_IND_IE.AsString = 'I') then
          Dest.indIEDest := inIsento
        else
        begin
          Dest.indIEDest := inContribuinte;
          Dest.IE        := iif(FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_IE.AsString = '', '', FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_IE.AsString);
        end;
      end;

    end
    else // NFC-e não aceita IE
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      Dest.indIEDest := inNaoContribuinte;
   end;
end;

destructor TNFePreencher.Destroy;
begin
//  if Assigned(FNFeLote) then
//    FreeAndnil(FNFeLote);
  inherited;
end;

procedure TNFePreencher.Emitente;
begin
  with vNF.NFe do
  begin
    // Dados do Emitente  -----------------------------------------------------------------------------------------------------------------
    Emit.CRT               := StrToCRT(ok, FDMNFe.fdqryTB_NOTA_FISCALEMP_CRT.AsString);
    Emit.CNPJCPF           := FDMNFe.fdqryTB_NOTA_FISCALEMP_CNPJ.AsString;
    Emit.IE                := FDMNFe.fdqryTB_NOTA_FISCALEMP_IE.AsString;
    //Emit.IEST              := TGlobal.GetInstance.RetornarInscUF(FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_UF.AsString); // Colocar opção no Cadastro de Empresa ????
    Emit.xNome             := copy(FDMNFe.fdqryTB_NOTA_FISCALEMP_RAZAO_SOCIAL.AsString, 0, 60);
    Emit.xFant             := FDMNFe.fdqryTB_NOTA_FISCALEMP_FANTASIA.AsString;
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_SERVICOS.asCurrency > 0) then
      Emit.IM                := FDMNFe.fdqryTB_NOTA_FISCALEMP_INSC_MUNICIPAL.AsString;
    Emit.CNAE              := ''; // Colocar opção no Cadastro de Empresa
    Emit.EnderEmit.xLgr    := FDMNFe.fdqryTB_NOTA_FISCALEMP_ENDERECO.AsString;
    Emit.EnderEmit.nro     := FDMNFe.fdqryTB_NOTA_FISCALEMP_NUMERO.AsString;
    Emit.EnderEmit.xCpl    := FDMNFe.fdqryTB_NOTA_FISCALEMP_COMPLEMENTO.AsString;
    Emit.EnderEmit.xBairro := FDMNFe.fdqryTB_NOTA_FISCALEMP_BAIRRO.AsString;
    Emit.EnderEmit.cMun    := FDMNFe.fdqryTB_NOTA_FISCALCID_CODIGO_MUNICIPIO.AsInteger;
    Emit.EnderEmit.xMun    := FDMNFe.fdqryTB_NOTA_FISCALCID_NOME.AsString;
    Emit.EnderEmit.UF      := FDMNFe.fdqryTB_NOTA_FISCALEST_SIGLA.AsString;
    Emit.EnderEmit.CEP     := FDMNFe.fdqryTB_NOTA_FISCALEMP_CEP.AsInteger;
    Emit.EnderEmit.fone    := Copy(FDMNFe.fdqryTB_NOTA_FISCALEMP_TELEFONE.AsString, 1, 14);
    Emit.EnderEmit.cPais   := FDMNFe.fdqryTB_NOTA_FISCALPAI_CODIGO.AsInteger;
    Emit.EnderEmit.xPais   := FDMNFe.fdqryTB_NOTA_FISCALPAI_NOME.AsString;
  end;
end;

procedure TNFePreencher.Exportacao;
begin
  with vNF.NFe do
  begin
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_EXPORTACAO.AsString = 'S') then
    begin
      with exporta do
      begin
        UFembarq    := FDMNFe.fdqryTB_NOTA_FISCALNF_EXP_UF_SAIDA.AsString;
        UFSaidaPais := FDMNFe.fdqryTB_NOTA_FISCALNF_EXP_UF_SAIDA.AsString;
        xLocExporta := FDMNFe.fdqryTB_NOTA_FISCALNF_EXP_LOC_EXP.AsString;
        xLocEmbarq := FDMNFe.fdqryTB_NOTA_FISCALNF_EXP_LOC_EXP.AsString;
        xLocDespacho := FDMNFe.fdqryTB_NOTA_FISCALNF_EXP_LOC_DESPACHO.AsString;
      end;
    end;
  end;
end;

procedure TNFePreencher.FecharQuery;
begin
  FDMNFe.fdqryTB_NOTA_FISCAL.Close;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.Close;
  FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Close;
  FDMNFe.fdqryTB_NOTA_FISCAL_LOCAL.Close;
end;

procedure TNFePreencher.Financeiro;
//var
//  vAdmCartao: TCartaoCredito;
begin
  with vNF.NFe do
  begin
    vSeqParcela := 0;
    vValorFatura := 0;
    vTotalFinanceiroInformado := 0;
    vTrocoTemp := 0;

    // Informar Dados sobre financeiro
    //  NFE 4.0 - Informações de Pagamento
    //  Obrigatório o preenchimento do Grupo Informações de Pagamento para NF-e e NFC-e. Para as notas com finalidade de Ajuste ou Devolução o
    //  campo Forma de Pagamento deve ser preenchido com 90=Sem Pagamento.
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_FINALIDADE.Asinteger in [3, 4]) then
    begin
    // Se não gerou financeiro informa 90 - Sem Pagto
      with pag.Add do
      begin
        tPag  := fpSemPagamento;
      end;
    end
    else
    begin
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_GERA_FINANCEIRO.AsString = 'S') then
      begin
        // SEMPRE INFORMAR O FINANCEIRO PELO TB_NOTA_FISCAL_FIN  Diego 20/10/2022 (evitar erro de troco)
        AbrirQueryListaFinanceiro(FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
        try
          FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.FetchAll;
          FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.First;
          while not(FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Eof) do
          begin
            // sempre preencher a forma pagamento se tiver gerando financeiro e for modelo
            // 65 pq se nao da erro de transmissao e da muito suporte
            // 27/10/2022
            //if (FDMNFe.fdqryTB_NOTA_FISCALNF_GRUPO_FORMA_PAGTO.AsString = 'S')
            //    or (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '55') then
            begin
              with pag.Add do
              begin
                if FDMNFe.fdqryLISTA_NOTA_FISCAL_FINESP_IND_PAG.asString <> '' then
                  indPag := TpcnIndicadorPagamento(FDMNFe.fdqryLISTA_NOTA_FISCAL_FINESP_IND_PAG.asinteger);

                tPag  := StrToFormaPagamento(ok, FormatFloat('00', FDMNFe.fdqryLISTA_NOTA_FISCAL_FINESP_FORMA_PAG_NF.AsInteger));
                vPag  := FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsFloat;

                if (tPag = fpOutro) then
                  xPag := FDMNFe.fdqryLISTA_NOTA_FISCAL_FINESP_DESCRICAO.asString;

                // No caso de pix o teste que fiz obrigou grupo de cartão
                // informando o tpIntegra = 2 e o CNPJ, com tpIntegra = 1 da erro pois exige nsu
                if (FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_ADM_CARTAO.AsInteger > 0) then
                begin
                  tpIntegra := StrTotpIntegra(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_INTEGRACAO.AsString);
                  CNPJ := Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_CNPJ_CREDENCIADORA.AsString);
                  tBand := StrToBandeiraCartao(ok, Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_BANDEIRA.AsString));

                  cAut := copy(Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_CODIGO_AUT.AsString), 1, 128);
                  if (cAut = EmptyStr) then
                  begin
                    cAut := copy(Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_TEF_NSU.AsString), 1, 128);
                  end;

//                  if (CNPJ = EmptyStr) and (tpIntegra = tiPagIntegrado) then
//                  begin
//                    vAdmCartao := UClassCartaoCredito.RetornarDadosCartaoCredito(FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_ADM_CARTAO.AsInteger);
//                    try
//                      tpIntegra := StrTotpIntegra(ok, IntToStr(vAdmCartao.CcIntegracao));
//                      CNPJ := vAdmCartao.CcCNPJ;
//                    finally
//                      FreeAndNil(vAdmCartao);
//                    end;
//                  end;
                end
                else
                begin
                  if (FDMNFe.fdqryLISTA_NOTA_FISCAL_FINESP_FORMA_PAG_NF.AsInteger = 17) then
                  begin
                    tpIntegra := StrTotpIntegra(ok, '2');
                  end;
                end;
              end;
            end;

            if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '55') then
            begin
              if ((FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString = 'BL') or (FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString = 'PZ')) then
              begin
                with Cobr.Dup.Add do
                begin
                  vSeqParcela := vSeqParcela + 1;
                  nDup  := FormatFloat('000', vSeqParcela);
                  dVenc := FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_DT_VECTO.AsDateTime;
                  vDup  := FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsFloat;
                  vValorFatura := vValorFatura + FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsFloat;
                end;
              end;
            end;

            vTotalFinanceiroInformado := vTotalFinanceiroInformado + FDMNFe.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsFloat;
            FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Next;
          end;

        finally
          FDMNFe.fdqryLISTA_NOTA_FISCAL_FIN.Close;
        end;

        // Informações de fatura tem que ser soma das duplicatas
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '55') and (vValorFatura > 0)  then
        begin
          FDMNFe.ACBrNFeDANFEFast.ExibeCampoFatura := True;
          // Dados Fatura
          if (FDMNFe.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) then
            Cobr.Fat.nFat  := FDMNFe.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsString
          else
            Cobr.Fat.nFat  := FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsString;
          if (vValorFatura > 0) then
          begin
            Cobr.Fat.vOrig := vValorFatura;
            Cobr.Fat.vDesc := 0.00;
            Cobr.Fat.vLiq  := vValorFatura;
          end
          else
          begin
            Cobr.Fat.vOrig := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
            Cobr.Fat.vDesc := 0.00;
            Cobr.Fat.vLiq  := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
          end;
        end;

        // Troco
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_DIFERENCA.AsCurrency > 0) then
        begin
          pag.vTroco := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_DIFERENCA.AsCurrency;
        end
        else
        begin
          // 24-07-24 Diego - Tratamento pra não da erro por falta de troco se por algum motivo calcular errado
          vTrocoTemp := vTotalFinanceiroInformado - FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
          if (vTrocoTemp > 0) then
            pag.vTroco := vTrocoTemp
          else
            pag.vTroco := 0;
        end;
      end
      else
      begin
        // NFC-e é obrigado informar Pagamento
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          // Se não gerou financeiro informa 90 - Sem Pagto
          with pag.Add do
          begin
            tPag  := fpOutro;
            xPag  := 'OUTROS';
            vPag  := FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
          end;
        end
        else
        begin
          // Se não gerou financeiro informa 90 - Sem Pagto
          with pag.Add do
          begin
            tPag  := fpSemPagamento;
          end;
        end;
      end;
    end;
  end;
end;

procedure TNFePreencher.ItemArma;
begin
  if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'O') then
  begin
    try
     //      Só precisa abrir uma vez
     //      FNFeLote.MontarQueryItemsLote;
      if (FDMNFe.fdmtbLOTES.Active) and (FDMNFe.fdmtbLOTES.RecordCount > 0)  then
      begin
        try
          FDMNFe.fdmtbLOTES.Filtered := False;
          FDMNFe.fdmtbLOTES.Filter := 'ITEM = ' + IntToStr(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger);
          FDMNFe.fdmtbLOTES.Filtered := True;
          FDMNFe.fdmtbLOTES.First;
          while not FDMNFe.fdmtbLOTES.eof do
          begin
            with vItemNF.Prod.arma.New do
            begin
              tpArma := StrTotpArma(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNARM_TIPO.AsString);
              descr  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNARM_DESCRICAO.AsString;
              nSerie := FDMNFe.fdmtbLOTESLOTE.AsString;
              nCano := FDMNFe.fdmtbLOTESSERIE_CANO.AsString;
            end;
           FDMNFe.fdmtbLOTES.next;
          end;
        finally
          FDMNFe.fdmtbLOTES.Filtered := False;
        end;
      end;
    except
      vObsLote := EmptyStr;
    end;

  end
end;

procedure TNFePreencher.ItemCombustivel;
begin
  // Se for Combustivel / Gás
  if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'C') then
  begin
    with vItemNF.Prod.comb do
    begin
      cProdANP := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_ANP.AsInteger;
      descANP  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_DESC_ANP.AsString;

      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGLP.AsCurrency > 0) then
        pGLP     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGLP.AsCurrency;
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGNN.AsCurrency > 0) then
        pGNn     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGNN.AsCurrency;
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGNI.AsCurrency > 0) then
        pGNi     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PGNI.AsCurrency;

      vPart    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_VALOR_PARTIDA.AsCurrency;
      UFcons   := TGLobal.GetInstance.EstSigla;
      pBio     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIC_PERC_BIODISEL.AsCurrency;

      AbrirQueryCombOrigem;
      FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.First;
      while not(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.Eof) do
      begin
        with origComb.Add do
        begin
          indImport := StrToindImport(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_ORIGEM.AsString);
          cUFOrig := UFtoCUF(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMEST_SIGLA.AsString);
          pOrig := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEMNFCO_PERC_ORIGEM.AsCurrency;
        end;
        FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM_COMB_ORIGEM.Next;
      end;
    end;
  end
end;

procedure TNFePreencher.ItemImportacao;
begin
  with vItemNF do
  begin
      // IMPORTAÇÃO
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
    begin
      vAberturaDI.pInteger01 := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
      vAberturaDI.pInteger02 := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
      AbrirQueryDI(vAberturaDI);
      with Prod.DI.Add do
      begin
        // Numero DI
        nDi := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NUMERO.AsString;
        // Data DI
        dDi := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DI.AsDateTime;
        // Local Desembarque
        xLocDesemb := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_LOCAL_DESEMB.AsString;
        // UF Desmbarque
        UFDesemb := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_DESEMB.AsString;
        // Data DI
        dDesemb := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DESEMB.AsDateTime;
        // Via de transporte 1 - Marítima; 2 - Fluvial; 3 - Lacustre; 4 - Aérea; 5 - Postal 6 - Ferroviária; 7 - Rodoviária; 8 - Conduto / Rede Transmissão; 9 - Meios Próprios; 10 - Entrada / Saída ficta.
        tpViaTransp := StrToTipoViaTransp(ok, FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VIA_TRANSP.AsString);
        // valor da AFRMM - Adicional ao Frete para Renovação da Marinha Mercante no caso da via de transporte marítima.
        vAFRMM := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_AFRMM.AsCurrency;
        // Forma de importação quanto a intermediação: 1 - Importação por conta própria; 2 - Importação por conta e ordem; 3 - Importação por encomenda;
        tpIntermedio := StrToTipoIntermedio(ok, FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_INTERMEDIO.AsString);
        // CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
        CNPJ := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_CNPJ_ADQ.AsString;
        // Sigla da UF do CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
        UFTerceiro := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_ADQ.AsString;
        // informar o código do exportador, usado nos sistemas internos de informação do emitente da NF-e
        cExportador := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EXPORTADOR.AsString;

        with adi.Add do
        begin
          // Número Adição
          nAdicao := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ADICAO.AsInteger;
          // Sequencia Adição
          nSeqAdi := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM.AsInteger;
          // Código fabricante estrangeiro
          cFabricante := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_COD_FABRICANTE.AsString;
          // Valor desconto DI
          vDescDI := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_DESC.AsCurrency;
          // Número do ato concessório de Drawback quando aplicáve
          nDraw := FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DRAWBACK.AsString;
        end;
      end;
      FDMNFe.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
    end;
  end;

end;

procedure TNFePreencher.ItemImposto;
begin
  with vItemNF do
  begin
    with Imposto do
    begin
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString <> 'S') then
      begin
        // ICMS
        ICMS.orig        := StrToOrig(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString);
        // Se CRT = 1 - SIMPLES NACIONAL
        if (TGlobal.GetInstance.EmpCrt = 1) then
        begin
          if (MatchStr(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, ['02', '15', '53', '61'])) then
            ICMS.CST         := StrToCSTICMS(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString)
          else
          begin
            ICMS.CSOSN       := StrToCSOSNIcms(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString);

            // se for NF pag Eletronico não informa demais tributações
            if (FDMNFe.fdqryTB_NOTA_FISCALNF_PAG_ELETRONICO.AsString = 'S') then
              exit;

            ICMS.pCredSN     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsFloat;
            ICMS.vCredICMSSN := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat;

              // FCP SN não tem FCP (Soma ao icms)
            ICMS.modBC       := StrTomodBC(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MOD_BC.AsString);
            ICMS.vBC         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;
            ICMS.pICMS       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat + FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsFloat;
            ICMS.vICMS       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat + FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;
            ICMS.pRedBC      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat;
          end;
        end
        // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL
        else
        begin
          ICMS.CST         := StrToCSTICMS(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString);
          // Se for Modelo 55 e produto for combustivel e cst 60 informa Rep60
          if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '55') and
             (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'C') and
             (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '60') then
            ICMS.CST         := cstRep60;

          // se for NF pag Eletronico não informa demais tributações
          if (FDMNFe.fdqryTB_NOTA_FISCALNF_PAG_ELETRONICO.AsString = 'S') then
            exit;

          if (TGlobal.GetInstance.EmpnWsUf = 'SC') then
          begin
            if (Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString) <> EmptyStr) then
            begin
              if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '51') then
              begin
                ICMS.cBenefRBC := Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString);
                vItemNF.Prod.cBenef := '';
              end;
            end;
          end;

          ICMS.pCredSN       := 0;
          ICMS.vCredICMSSN   := 0;

          ICMS.modBC       := StrTomodBC(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MOD_BC.AsString);
          ICMS.vBC         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;
          ICMS.pICMS       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat;
          ICMS.vICMS       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat;
          ICMS.pRedBC      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat;

          ICMS.vBCFCP := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC.AsFloat;
          ICMS.pFCP   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsFloat;
          ICMS.vFCP   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;

          // Icms Desonerado
          if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency > 0) then
          begin
            ICMS.vICMSDeson := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency;
            ICMS.motDesICMS := StrTomotDesICMS(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsString);
            ICMS.indDeduzDeson := StrToTIndicadorEx(ok, iif(FDMNFe.fdqryTB_NOTA_FISCALNF_ICMS_DESON_TOTAL.AsString = 'S', '1', '0'));
          end;

          // Icms Diferido
          if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency > 0) then
          begin
            ICMS.pDif     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsCurrency;
            ICMS.vICMSOp  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency;
            ICMS.vICMSDif := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency;
          end;
        end;

        // ICMS Monofásico
        if MatchStr(CSTICMSToStr(ICMS.CST), ['02', '15', '53', '61']) then
        begin
          ICMS.qBCMono := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_MONO.AsFloat;
          ICMS.adRemICMS := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_MONO.AsFloat;
          ICMS.vICMSMono := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO.AsFloat;

          ICMS.qBCMonoReten := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_MONO_RETEN.AsFloat;
          ICMS.adRemICMSReten := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_MONO_RETEN.AsFloat;
          ICMS.vICMSMonoReten := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO_RETEN.AsFloat;

          ICMS.pRedAdRem := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_MONO.AsFloat;
          ICMS.motRedAdRem := StrTomotRedAdRem(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_RED_MONO.AsString);

          // Diego o ACBr ainda não tinha os campos corretos para cst 53  diferimento
          // ICMS.vICMSMonoOp := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO_OP.AsFloat;
          // ICMS.pDif := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO_OP.AsFloat;
          ICMS.vICMSMonoDif := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIF_MONO.AsFloat;

          ICMS.qBCMonoRet := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_MONO_RET.AsFloat;
          ICMS.adRemICMSRet := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_MONO_RET.AsFloat;
          ICMS.vICMSMonoRet := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_MONO_RET.AsFloat;

        end;

        // ST REtido
        ICMS.vBCSTRet         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsFloat;
        ICMS.vICMSSTRet       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsFloat;
        ICMS.vICMSSubstituto  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsFloat;

        // ICMS ST
        ICMS.modBCST       := StrTomodBCST(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsString);
        ICMS.vBCST         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;
        ICMS.pICMSST       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat;
        ICMS.vICMSST       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat;
        ICMS.pMVAST        := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat;
        ICMS.pRedBCST      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat;
        ICMS.vBCST         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;


        //FCP ST
        ICMS.vBCFCPST := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsFloat;
        ICMS.pFCPST   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat;
        ICMS.vFCPST   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat;

        // FCP ST Retido
        ICMS.vBCFCPSTRet := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsFloat;
        ICMS.pFCPSTRet   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsFloat;
        ICMS.vFCPSTRet   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

        ICMS.pST := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PERC_ST.AsFloat;

        // ICMS Efetivo
        ICMS.vBCEfet         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_BC.AsFloat;
        ICMS.pICMSEfet       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_ALIQ.AsFloat;
        ICMS.vICMSEfet       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_VALOR.AsFloat;
        ICMS.pRedBCEfet      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_EFET_RED_BC.AsFloat;


        // Partilha ICMS
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_UF.AsString <> TGlobal.GetInstance.EstSigla) and (FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CONS_FINAL.AsString = 'S') then
        begin
          ICMSUFDest.vBCUFDest      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat;
          ICMSUFDest.pICMSUFDest    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat;
          ICMSUFDest.pICMSInter     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsFloat;
          ICMSUFDest.vICMSUFDest    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;
          ICMSUFDest.vICMSUFRemet   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;
          ICMSUFDest.pICMSInterPart := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsFloat;
          ICMSUFDest.vBCFCPUFDest   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC_UF_DEST.AsFloat;
          ICMSUFDest.pFCPUFDest     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ_UF_DEST.AsFloat;
          ICMSUFDest.vFCPUFDest     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR_UF_DEST.AsFloat;
        end;

        // Imposto devolvido
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 4) then
        begin
          pDevol    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_PERC.AsFloat;
          vIPIDevol := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsFloat;
        end
        else // IPI
        if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString <> EmptyStr) then
        begin
          IPI.CST          := StrToCSTIPI(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString);
          begin
            IPI.vBC          := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC.AsFloat;
            IPI.pIPI         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat;
            IPI.vIPI         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;
            IPI.cEnq         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ENQ.AsString;
          end;
        end;


        // Se for nota de importação
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
        begin
          II.vBc      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II.AsCurrency;
          II.vDespAdu := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsCurrency;
          II.vII      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency;
          II.vIOF     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IOF.AsCurrency;
        end;

      end
      else
      // Se for nota de serviço
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'S') then
      begin
        if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_RETIDO.AsString = 'S') then
        begin
          ISSQN.vBC         := 0;
          ISSQN.vAliq       := 0;
          ISSQN.vISSQN      := 0;
          ISSQN.vISSRet     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR.AsCurrency;
        end
        else
        begin
          ISSQN.vBC         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_BC.AsCurrency;
          ISSQN.vAliq       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_ALIQ.AsCurrency;
          ISSQN.vISSQN      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR.AsCurrency;
          ISSQN.vISSRet     := 0;
        end;
        ISSQN.vDeducao    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_DEDUCAO.AsCurrency;
        ISSQN.vOutro      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_OUTRAS_RET.AsCurrency;
        ISSQN.vDescIncond := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_DESC_INCOND.AsCurrency;
        ISSQN.vDescCond   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_VALOR_DESC_CONDIC.AsCurrency;
        if (StrToIntDef(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_MUN_FG.AsString, 0) > 0) then
          ISSQN.cMunFG      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_MUN_FG.AsInteger;
        ISSQN.cListServ   := Copy(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_SERV_NACIONAL.AsString, 1, 2) + '.' + Copy(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_SERV_NACIONAL.AsString, 3, 2);
        ISSQN.cSitTrib    := StrToISSQNcSitTrib(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_SIT_TRIB.AsString);
        ISSQN.indISSRet   := iif(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_RETIDO.AsString = 'S', iirSim, iirNao);
        ISSQN.indISS      := StrToindISS(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_IND_EXIGIBILIDADE.AsString);
        ISSQN.cServico    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_SERV_MUNICIPAL.AsString;
        if (StrToIntDef(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_MUNICIPIO.AsString, 0) > 0) then
          ISSQN.cMun        := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_MUNICIPIO.AsInteger;
        ISSQN.cPais       := iif((StrToIntDef(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_PAIS.AsString, 0) > 0),
                                 FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_COD_PAIS.AsInteger, 1058);
        ISSQN.nProcesso    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_NR_PROCESSO.AsString;
        ISSQN.indIncentivo := iif(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ISS_IND_INCENTIVO.AsString = 'S', iiSim, iiNao);
      end;

      // PIS CONFINS
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString <> EmptyStr) then
      begin
        PIS.CST          := StrToCSTPIS(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString);
        PIS.vBC          := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat;
        PIS.pPIS         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat;
        PIS.vPIS         := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat;
      end;
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString <> EmptyStr) then
      begin
        COFINS.CST       := StrToCSTCOFINS(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString);
        COFINS.vBC       := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat;
        COFINS.pCOFINS   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat;
        COFINS.vCOFINS   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat;
      end;
    end;
  end;
end;

procedure TNFePreencher.ItemLotes;
begin
  // tirei da funcao porque eu ia precisar fazer o looping na tabela e para evitar fazer duas vezes joguei tudo
  // pra baixo. Eu nao cosegui jogar o componente pra dentro da funcao preencher e retornar ele preenchido.
  //vObsLote := RetornarLoteItem(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger);****
  // preencher o campo de rastreabilidade I80 se tiver ote e tiver validade no lote
  // porque o campo validade é obrigatorio
  // verificar o que o diego acha se tiver lote preencher a tag RASTRO ou se deve ser automatico
  // tem o lote preenche os dados pelo que eu li nao eh errado preencher se quiser
  // tem os obrigatorios mas nada fala dos que nao sao obrigatorios
  // 28/11/2022 tentei mais uma vez tratar aqui para ver se para de dar o acess violation
  // coloquei dentro da funcao montarqueryitens tambem o try pra ver se para
  // pq eh sempre de la que vem o erro

  // Armas não preenche grupo rastreio
  if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'O') then
    Exit;

  // Veiculos
  if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'V') then
    Exit;

  with vItemNF do
  begin
    try
      vObsLote := EmptyStr;
      //      Só precisa abrir uma vez
      //      FNFeLote.MontarQueryItemsLote;

      if (FDMNFe.fdmtbLOTES.Active) and (FDMNFe.fdmtbLOTES.RecordCount > 0)  then
      begin
        if (FDMNFe.fdqryTB_NOTA_FISCALNF_NAO_IMPRIMIR_LOTE_DETALHADO.AsString  = 'S') then
            FDMNFe.ACBrNFeDANFEFast.DetRastros := []
        else
            FDMNFe.ACBrNFeDANFEFast.DetRastros := [dr_nLote,dr_qLote,dr_dFab,dr_dVal,dr_cAgreg];
        try
          FDMNFe.fdmtbLOTES.Filtered := False;
          FDMNFe.fdmtbLOTES.Filter := 'ITEM = ' + IntToStr(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger);
          FDMNFe.fdmtbLOTES.Filtered := True;
          FDMNFe.fdmtbLOTES.First;

          while not FDMNFe.fdmtbLOTES.eof do
          begin
            with Prod.rastro.New do
                begin
                  nLote :=   FDMNFe.fdmtbLOTESLOTE.AsString;
                  qLote :=   FDMNFe.fdmtbLOTESQUANTIDADE.AsCurrency;
                  dFab  :=   FDMNFe.fdmtbLOTESFABRICACAO.AsDateTime;
                  if (not(FDMNFe.fdmtbLOTESLOT_VALIDADE.Isnull)
                      and (FDMNFe.fdmtbLOTESLOT_VALIDADE.asDateTime <> EncodeDate(1899,12,30) ))
                      and (FDMNFe.fdmtbLOTESLOT_VALIDADE.AsDateTime > FDMNFe.fdmtbLOTESFABRICACAO.AsDateTime) then
                         dVal  :=   FDMNFe.fdmtbLOTESLOT_VALIDADE.AsDateTime
                         else
                         dVal  :=   EndofTheMonth(date);
                end;
           FDMNFe.fdmtbLOTES.next;
          end;
        finally
          FDMNFe.fdmtbLOTES.Filtered := False;
        end;
      end;
    except
      vObsLote := EmptyStr;
    end;
  end;
end;

procedure TNFePreencher.ItemMedicamento;
begin
  if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'I') then
  begin
    with vItemNF.Prod.med.New do
    begin
      cProdANVISA := Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNMED_COD_ANVISA.AsString);
      xMotivoIsencao  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNMED_MOTIVO_ANVISA.AsString;
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNMED_PRECO_MAX_CONSUMIDOR.AsCurrency > 0) then
        vPMC := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNMED_PRECO_MAX_CONSUMIDOR.AsCurrency;
    end;
  end
end;

procedure TNFePreencher.ItemProduto;
var
  vDescontoDif: currency;
  CredPresumido: TCredPresumidoCollectionItem;
begin
  with vItemNF do
  begin
    Prod.nItem    := vSeqItens;
    // Validar e informar cod barras
    if (ValidarGTIN(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString) = EmptyStr) then
    begin
      Prod.cEAN     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString;
      Prod.cEANTrib := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString;
    end
    else
    begin
      Prod.cEAN     := 'SEM GTIN';
      Prod.cEANTrib := 'SEM GTIN';
    end;

    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_SABORES.AsString <> '') then
      Prod.cProd    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_FISCAL.AsString
                   + '.' + FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_SABORES.AsString
    else
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VARIACAO.AsInteger > 0) then
      Prod.cProd    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_FISCAL.AsString
                   + '.' + FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VARIACAO.AsString
    else
      Prod.cProd    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_FISCAL.AsString;

    Prod.xProd    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString;
    Prod.NCM      := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString;
    Prod.CFOP     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP.AsString;
    // Unidade
    Prod.uCom     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE_TRIB.AsString <> EmptyStr) then
      Prod.uTrib    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE_TRIB.AsString
    else
      Prod.uTrib    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
    // Quantidade
    Prod.qCom     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat;
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB.AsFloat > 0) then
      Prod.qTrib    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB.AsFloat
    else
      Prod.qTrib    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat;
    // Unitario
    Prod.vUnCom   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat;
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNIT_TRIB.AsFloat > 0) then
      Prod.vUnTrib  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNIT_TRIB.AsFloat
    else
      Prod.vUnTrib  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat;

    Prod.vProd    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;
    Prod.vDesc    := TGlobal.GetInstance.Arredondar(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat
                                                  + FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESC_RETIDO.AsFloat, 2);

    Prod.vOutro   := (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat +
                      FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsFloat);
    Prod.vFrete   := (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat);
    Prod.vSeg     := (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat);
    Prod.cBenef   := Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString);
     // Cest
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString <> EmptyStr) then
      Prod.CEST     := (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString);
    // Controlar Desconto
    vDesconto := vDesconto + Prod.vDesc;

    // Credito presumido
    if (Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_CRED_PRESUMIDO.AsString) <> EmptyStr) then
    begin
      CredPresumido := Prod.CredPresumido.New;
      CredPresumido.cCredPresumido := Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_CRED_PRESUMIDO.AsString);
      if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CRED_PRESUMIDO_ALIQ.AsFloat > 0) then
      begin
        CredPresumido.pCredPresumido := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CRED_PRESUMIDO_ALIQ.AsFloat;
        CredPresumido.vCredPresumido := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CRED_PRESUMIDO_VALOR.AsFloat;
      end;
    end;

    vObsFCP := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS.AsString;

    // se for SN e icms e fcp maior que zero mostra msg separando icms e fcp
    if (TGlobal.GetInstance.EmpCrt = 1) then
    begin
      if ((FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat > 0) and (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat > 0)) then
        vObsFCP := iif(vObsFCP <> EmptyStr, vObsFCP + ' ',  EmptyStr) +
                 'ICMS(BC: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat) +
                 ', Aliq: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat) +
                 ', Valor: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat) + ')';
    end;

    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat > 0) then
      vObsFCP := iif(vObsFCP <> EmptyStr, vObsFCP + ' ',  EmptyStr) +
                 'FCP(BC: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC.AsFloat) +
                 ', Aliq: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsFloat) +
                 ', Valor: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat) + ')';

    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat > 0) then
      vObsFCP := iif(vObsFCP <> EmptyStr, vObsFCP + ' ',  EmptyStr) +
                 'FCP ST(BC: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsFloat) +
                 ', Aliq: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat) +
                 ', Valor: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat) + ')';

    vObsDifal := '';
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat > 0) then
      vObsDifal := ' DIFAL(ICMS UF DEST.: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat) +
                 ', FCP UF DEST: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR_UF_DEST.AsFloat) + ')';

    vObsICMSDeson := '';
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsFloat > 0) then
      vObsICMSDeson := ' ICMS Desonerado(Valor.: ' + FormatFloat(',0.00', FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsFloat) + ')';


//    if (FDMNFe.fdqryTB_NOTA_FISCALNF_NAO_IMPRIMIR_LOTE_DETALHADO.AsString  = 'S') then
//       vObsLote := FNFeLote.RetornarLoteItem(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger)
//    else
       vObsLote := '';


    vObsVolume := '';
//    if vNaturezaOperacao.NopVolumeItemInfAdicional = 'S' then
//       begin
//          vObsVolume := '(Volume(s): ' + FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VOLUME_ITEM.asString + ')';
//       end;



    // Informações Adicionais do Produto
    infAdProd := Copy(vObsFCP + vObsDifal + vObsICMSDeson + iif(vObsLote <> EmptyStr, sLineBreak + vObsLote, EmptyStr) + vObsVolume, 1, 500) ;

    // Número pedido
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_COMPRA.AsString <> EmptyStr) then
    begin
      Prod.xPed := copy(Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_COMPRA.AsString), 1, 15);
      Prod.nItemPed := (Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_COMPRA_ITEM.AsString));
    end;
  end;
end;

procedure TNFePreencher.ItemVeiculo;
begin
  // Se o Produto for do Tipo Veiculo informa dados do Veículo
  //-----------------------------------------------------------------------------------------------------------------------
  if (FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'V') then
  begin
    with vItemNF.Prod.veicProd do
    begin
     tpOP    := StrTotpOP(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_OPERACAO.AsString);
     chassi  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CHASSI.AsString;
     cCor    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_COR_MONTADORA.AsString;
     xCor    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_COR_DESCRICAO.AsString;
     pot     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_POTENCIA.AsString;
     Cilin   := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CILINDRADAS.AsString;
     pesoL   := FormatFloat('0.0000',DMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_PESO_LIQUIDO.AsFloat);
     pesoB   := FormatFloat('0.0000',DMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_PESO_BRUTO.AsFloat);
     nSerie  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_SERIE.AsString;
     tpComb  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_COMBUSTIVEL.AsString;
     nMotor  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_NUMERO_MOTOR.AsString;
     CMT     := FormatFloat('0.0000',DMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CMT.AsFloat);
     dist    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_DIST_ENTRE_EIXOS.AsString;
     anoMod  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_ANO_MODELO.AsInteger;
     anoFab  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_ANO_FABRICACAO.AsInteger;
     tpPint  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_PINTURA.AsString;
     tpVeic  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_VEICULO.AsInteger;
     espVeic := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_ESPECIE_VEICULO.AsInteger;
     VIN     := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CONDICAO_CHASSI.AsString;
     condVeic := StrTocondVeic(ok, FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CONDICAO_VEICULO.AsString);
     cMod    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_MARCA_MODELO.AsString;
     cCorDENATRAN := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_COR_DENATRAN.AsString;
     lota    := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_LOTACAO.AsInteger;
     tpRest  := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEMNFIV_RESTRICAO.AsInteger;
    end;
  end;
end;

procedure TNFePreencher.Itens;
begin
  with vNF.NFe do
  begin
    // Ítens da NFe
    // -----------------------------------------------------------------------------------------------------------------
    vSeqItens := 0;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.FetchAll;
    vQtdeItens := FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount;
    FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.First;
    while not(FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
    begin
      vItemNF := Det.New;
      with vItemNF do
      begin
        Inc(vSeqItens);
        Self.ItemProduto;
        Self.ItemLotes;
        Self.ItemImportacao;
        Self.ItemImposto;
        Self.ItemCombustivel;
        Self.ItemMedicamento;
        Self.ItemArma;
        Self.ItemVeiculo;
      end;
      FDMNFe.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
    end;
  end;

end;

procedure TNFePreencher.LocalEntregaRetirada;
begin
  with vNF.NFe do
  begin
    if (FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_ID.AsInteger > 0) then
    begin
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_TIPO_LOCAL.AsString = 'R') then
      begin
        Retirada.CNPJCPF := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CNPJ_CPF.AsString;
        Retirada.xLgr    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_LOGRADOURO.AsString;
        Retirada.nro     := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NUMERO.AsString;
        Retirada.xCpl    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COMPLEMENTO.AsString;
        Retirada.xBairro := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_BAIRRO.AsString;
        Retirada.cMun    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COD_MUNICIPIO.AsInteger;
        Retirada.xMun    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE_NOME.AsString;
        Retirada.UF      := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_UF.AsString;
        Retirada.xNome   := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NOME.AsString;
        Retirada.fone    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString;
        Retirada.Email   := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_EMAIL.AsString;
        Retirada.cPais   := iif((FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS.AsInteger > 0), FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS.AsInteger, 1058);
        Retirada.xPais   := iif((FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS.AsInteger > 0), iif((TRIM(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS_NOME.AsString) = EmptyStr), 'BRASIL', TRIM(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS_NOME.AsString)), 'BRASIL');
      end
      else
      begin
        Entrega.CNPJCPF := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CNPJ_CPF.AsString;
        Entrega.xLgr    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_LOGRADOURO.AsString;
        Entrega.nro     := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NUMERO.AsString;
        Entrega.xCpl    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COMPLEMENTO.AsString;
        Entrega.xBairro := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_BAIRRO.AsString;
        Entrega.cMun    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COD_MUNICIPIO.AsInteger;
        Entrega.xMun    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE_NOME.AsString;
        Entrega.UF      := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_UF.AsString;
        Entrega.xNome   := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NOME.AsString;
        Entrega.fone    := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString;
        Entrega.Email   := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_EMAIL.AsString;
        Entrega.cPais   := iif((FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS.AsInteger > 0), FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS.AsInteger, 1058);
        Entrega.xPais   := iif((FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS.AsInteger > 0), iif((TRIM(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS_NOME.AsString) = EmptyStr), 'BRASIL', TRIM(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_PAIS_NOME.AsString)), 'BRASIL');
      end;
    end;
  end;
end;

procedure TNFePreencher.NotasReferenciadas;
begin
  with vNF.NFe do
  begin
      // Se a finalidade for de Devolução ou Complementar informar NFe referenciada
    if (FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.RecordCount > 0) then
    begin
      FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.First;
      while not(FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.EOF) do
      begin
        if (Trim(FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO.AsString) = '') then
        begin
          FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.Next;
          continue;
        end;
        with Ide.NFref.Add do
        begin
          if (FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO.AsString = 'NFE') or (FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO.AsString = 'NFC') then
            refNFe := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_CHAVE_ACESSO.AsString
          else
          if (FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO.AsString = 'CTE') then
            refCTe := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_CHAVE_ACESSO.AsString
          else
          if (FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO.AsString = 'ECF') then
          begin
            case AnsiIndexStr(FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_ECF_MODELO.AsString, ['2B', '2C', '2D', 'N']) of
              0 : RefECF.modelo := ECFModRef2B;
              1 : RefECF.modelo := ECFModRef2C;
              2 : RefECF.modelo := ECFModRef2D;
              3 : RefECF.modelo := ECFModRefVazio;
            end;
            RefECF.nECF  := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_ECF_NUMERO.AsString;
            RefECF.nCOO  := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_COO.AsString;
          end
          else
          if (FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO.AsString = 'NF') then
          begin
            RefNF.modelo := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_MODELO.AsInteger;
            RefNF.serie  := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_SERIE.AsInteger;
            RefNF.nNF    := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_NUMERO.AsInteger;
            RefNF.cUF    := UFtoCUF(FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_UF.AsString);
            RefNF.CNPJ   := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_CNPJ_CPF.AsString;
            RefNF.AAMM   := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_AAMM.AsString;
          end
          else
          if (FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_TIPO.AsString = 'NFP') then
          begin
            RefNFP.modelo  := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_MODELO.AsString;
            RefNFP.serie   := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_SERIE.AsInteger;
            RefNFP.nNF     := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_NUMERO.AsInteger;
            RefNFP.cUF     := UFtoCUF(FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_UF.AsString);
            RefNFP.CNPJCPF := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_CNPJ_CPF.AsString;
            RefNFP.IE      := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_IE.AsString;
            RefNFP.AAMM    := FDMNFe.fdqryLISTA_NOTA_FISCAL_REFNFR_AAMM.AsString;
            GeraFunrural := 'S';
          end
        end;
        FDMNFe.fdqryLISTA_NOTA_FISCAL_REF.Next;
      end;
    end;
  end;
end;

procedure TNFePreencher.Observacao;
var
  vNFeDadosAdcionais: TNFeDadosAdicionais;
  vDadosAdicionais: String;
begin
  with vNF.NFe do
  begin
   // Se origem da nota for bordero é nf de pagamento eletronico não precisa dados obrigatorios
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_PAG_ELETRONICO.AsString = 'S') then
      InfAdic.infCpl := FDMNFe.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString
    else
    begin
      vNFeDadosAdcionais := TNFeDadosAdicionais.Create(FDMNFe);
      try
        AbrirQueryListaRecebimentosEspecie(FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
        vDadosAdicionais := vNFeDadosAdcionais.RetornarDadosAdicionais(vTipoDest, (GeraFunrural = 'S'));
      finally
        FreeAndNil(vNFeDadosAdcionais);
      end;

      // LUCAS 06/05/2025 - ESCREVER NA OBSERVACAO QUE EH OFFLINE E TAMBEM QUANDO NAO ESTIVER TRANSMITIDO ESCREVER SEM VALOR FISCAL
      // PARA EVITAR CONFUSAO
//      if ((FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') and (FDMNFe.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T')) then
//       begin
//         if (FDMNFe.fdqryTB_NOTA_FISCALNFE_FORMA_EMISSAO.AsInteger = 9) then
//          InfAdic.infCpl := '***DOCUMENTO EMITIDO EM CONTIGENCIA OFFLINE***' + vDadosAdicionais
//         else
//          InfAdic.infCpl := '***DOCUMENTO SEM VALOR FISCAL***' + '***DOCUMENTO SEM VALOR FISCAL***' + '***DOCUMENTO SEM VALOR FISCAL***'
//       end
//       else
      InfAdic.infCpl := vDadosAdicionais;
    end;

//    if (TGlobal.GetInstance.EmpAutXMLContador = 'S') then
//    begin
//      if (TGlobal.GetInstance.EmpCpfContador <> EMptyStr)
//         and (TGlobal.GetInstance.EmpCpfContador <> FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF.asstring) then
//      begin
//        with autXML.Add do
//        begin
//          CNPJCPF := TGlobal.GetInstance.EconCNPJ;
//        end;
//      end;
//      if (TGlobal.GetInstance.EconCPF <> EMptyStr)
//         and (TGlobal.GetInstance.EconCPF <> FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF.asstring) then
//      begin
//        with autXML.Add do
//        begin
//          CNPJCPF := TGlobal.GetInstance.EconCPF;
//        end;
//      end;
//    end;

    if (TGlobal.GetInstance.EmpAutXMLContador = 'S') then
    begin
      with autXML.Add do
      begin
        CNPJCPF := TGlobal.GetInstance.EmpCpfContador;
      end;
    end;


    // incluir o cnpj do endereco de entrega se tiver CNPJ diferente
    if (FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CNPJ_CPF.AsString <> '')
        and (FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CNPJ_CPF.AsString <> TGlobal.GetInstance.EmpCnpj)
        and (FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CNPJ_CPF.AsString <> FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF.asstring)
    then
    begin
       with autXML.Add do
        begin
          CNPJCPF := FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CNPJ_CPF.AsString;
        end;
    end;
    // PAF-ECF SC REQUISITO IV - f / Requisição Externa
    if (TGlobal.GetInstance.EmpnWsUf = 'SC') then
    begin
      if (FDMNFe.fdqryTB_NOTA_FISCALNF_COD_INDENTIFICACAO_RE.AsString <> EmptyStr) then
      begin
        with InfAdic.obsFisco.Add do
        begin
          xCampo := 'RE';
          xTexto := FDMNFe.fdqryTB_NOTA_FISCALNF_COD_INDENTIFICACAO_RE.AsString;
        end;
      end;
    end;
  end;
end;

end.

