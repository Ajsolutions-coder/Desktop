unit UClassSelecionarCupons;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, db, Vcl.Forms;

procedure AbrirQueryLista(pNumero: Integer);
procedure FecharQueryLista();

procedure AbrirQueryListaNFCe(pNumero: Integer);
procedure FecharQueryListaNFCe();

procedure IncluirCupom(pCOO, pModelo: string; pECF, pNumNFCe, pIdNFCe : Integer; pDataVenda: TDate);
procedure ExcluirCupom(pTipo: string);
procedure ProcurarCupom(pCOO, pECF: string; pDataVenda: TDate; pTipo: string);

procedure GerarNotaFiscal(pTipo: string);
procedure GerarItensNotaFiscalCupom();
procedure GerarItensNotaFiscalNFCe();
procedure ExcluirNotaFiscal(pNotaFiscal: Integer);

//Selecionar Cupons
procedure FecharQuerySelecionarCupons;
procedure MarcarCupons(str: string);
procedure IncluirCuponsSelecionados();
procedure FiltrarQuerySelecionarCupons(pNumero, pCliente: Integer; pDataInicial, pDataFinal: TDate);

implementation

uses UDMBase, UDMNotaFiscalEmitida, UClassNCM, UClassCFOP,
     UClassNCMGrupo, UClassProduto, UClassCliente, UClassNaturezaOperacao,
     UClassNotaFiscalEmitida;

procedure AbrirQueryLista(pNumero: Integer);
begin
  //CAPA
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Close;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS.ParamByName('nfc_nota_fiscal').AsInteger := pNumero;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Open();
  //ITENS
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Close;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.ParamByName('nfc_nota_fiscal').AsInteger := pNumero;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Open();
end;

procedure FecharQueryLista;
begin
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Close;
  DMNotaFiscalEmitida.fdqryLISTA_CUPONS_ITENS.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure AbrirQueryListaNFCe(pNumero: Integer);
begin
  //CAPA
  DMNotaFiscalEmitida.fdqryLISTA_NFCe.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NFCe.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NFCe.ParamByName('nfc_nota_fiscal').AsInteger := pNumero;
  DMNotaFiscalEmitida.fdqryLISTA_NFCe.Open();
  //ITENS
  DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.ParamByName('nfc_nota_fiscal').AsInteger := pNumero;
  DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.Open();
end;

procedure FecharQueryListaNFCe;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NFCe.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NFCe_ITENS.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure IncluirCupom(pCOO, pModelo: string; pECF, pNumNFCe, pIdNFCe : Integer; pDataVenda: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_NOTA_FISCAL_CUPOM (NFC_EMPRESA,           ');
    Query.SQL.Add('                                  NFC_NOTA_FISCAL,       ');
    Query.SQL.Add('                                  NFC_ID,                ');
    Query.SQL.Add('                                  NFC_ECF,               ');
    Query.SQL.Add('                                  NFC_DT_VENDA,          ');
    Query.SQL.Add('                                  NFC_MODELO,            ');
    Query.SQL.Add('                                  NFC_COO,               ');
    Query.SQL.Add('                                  NFC_NUM_NFCE,          ');
    Query.SQL.Add('                                  NFC_ID_NFCE)           ');
    Query.SQL.Add('                          values (:NFC_EMPRESA,          ');
    Query.SQL.Add('                                  :NFC_NUMERO,           ');
    Query.SQL.Add('                                  :NFC_ID,               ');
    Query.SQL.Add('                                  :NFC_ECF,              ');
    Query.SQL.Add('                                  :NFC_DT_VENDA,         ');
    Query.SQL.Add('                                  :NFC_MODELO,           ');
    Query.SQL.Add('                                  :NFC_COO,              ');
    Query.SQL.Add('                                  :NFC_NUM_NFCE,         ');
    Query.SQL.Add('                                  :NFC_ID_NFCE)          ');

    // Prencher Parametros
    Query.ParamByName('NFC_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFC_NUMERO').AsInteger   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('NFC_ID').AsInteger       := TGlobal.GetInstance.proximoID('TB_NOTA_FISCAL_CUPOM');
    Query.ParamByName('NFC_ECF').AsInteger      := pECF;
    Query.ParamByName('NFC_DT_VENDA').AsDate    := pDataVenda;
    Query.ParamByName('NFC_MODELO').AsString    := pModelo;
    Query.ParamByName('NFC_COO').AsString       := TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(pCOO, '.'), '0', 6);
    Query.ParamByName('NFC_NUM_NFCE').AsInteger := pNumNFCe;
    Query.ParamByName('NFC_ID_NFCE').AsInteger  := pIdNFCe;

    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    Query.ExecSQL;
    Query.Close;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
     DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirCupom(pTipo: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_cupom                                ');
    Query.SQL.Add(' where (tb_nota_fiscal_cupom.nfc_empresa = :nfc_empresa)    and  ');
    Query.SQL.Add('       (tb_nota_fiscal_cupom.nfc_nota_fiscal = :nfc_numero) and  ');
    Query.SQL.Add('       (tb_nota_fiscal_cupom.nfc_id = :nfc_id)                   ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    if (pTipo = 'ECF') then
    begin
      Query.ParamByName('nfc_numero').AsInteger  := DMNotaFiscalEmitida.fdqryLISTA_CUPONSNFC_NOTA_FISCAL.AsInteger;
      Query.ParamByName('nfc_id').AsInteger      := DMNotaFiscalEmitida.fdqryLISTA_CUPONSNFC_ID.AsInteger;
    end
    else
    begin
      Query.ParamByName('nfc_numero').AsInteger  := DMNotaFiscalEmitida.fdqryLISTA_NFCeNFC_NOTA_FISCAL.AsInteger;
      Query.ParamByName('nfc_id').AsInteger      := DMNotaFiscalEmitida.fdqryLISTA_NFCeNFC_ID.AsInteger;
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ProcurarCupom(pCOO, pECF: string; pDataVenda: TDate; pTipo: string);
var
  vSqlPadrao: String;
begin
  if (pTipo = 'ECF') then  //CUPOM FISCAL
  begin
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Close;
    vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL);
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Clear;
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(vSqlPadrao);
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('where (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)');

    if (pCOO <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_coo = ' + QuotedStr(pCOO) + ')');

    if (pECF <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + QuotedStr(pECF) + ')');

    if (pDataVenda > 0) then
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao = ' + TGlobal.GetInstance.DataSQL(pDataVenda) + ')' );

    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Open();
  end;

  if (pTipo = 'NFCe') then
  begin
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.Close;
    vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL);
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Clear;
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(vSqlPadrao);
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add('where (tb_nota_fiscal.nf_empresa = :nf_empresa)');
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + QuotedStr(pECF) + ')');

    if (pCOO <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + QuotedStr(pCOO) + ')');

    if (pDataVenda > 0) then
      DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao = ' + TGlobal.GetInstance.DataSQL(pDataVenda) + ')' );

    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.Open();
  end;
end;

// Gerar Nota Fiscal
procedure GerarNotaFiscal(pTipo: string);
var
  vAbertura: TParametro;
begin
  try
    // Incluir Itens
    if (pTipo = 'ECF') then
      UClassSelecionarCupons.GerarItensNotaFiscalCupom
    else
      UClassSelecionarCupons.GerarItensNotaFiscalNFCe;

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
  except
    on E : Exception do
    begin
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Rollback;

      UClassSelecionarCupons.ExcluirNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      raise Exception.Create(e.Message);
    end;
  end;
end;

procedure GerarItensNotaFiscalCupom();
var
  pAbertura: TParametro;
  vProduto: TProduto;
  vNatOper: TNaturezaOperacao;
  vTipoProd: string;
  Query: TFDQuery;
begin
  // Limpar itens já lançados na nota atual
  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;
  // Pego a cfop padrao
  vNatOper := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  pAbertura.pString01 := vNatOper.NopCfop;

  // Abrir Query e percorrer importando os itens
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('    select                                                                                                                                                     ');
    Query.SQL.Add('      tb_cupom_fiscal_item.cfii_produto,                                                                                                                       ');
    Query.SQL.Add('      sum(coalesce(tb_cupom_fiscal_item.cfii_quantidade, 0)) as cfii_quantidade,                                                                               ');
    Query.SQL.Add('      sum(coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0)) as cfii_sub_total,                                                                                 ');
    Query.SQL.Add('      sum(coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as cfii_valor_total,                                                                             ');
    Query.SQL.Add('      (cfii_sub_total / cfii_quantidade) as cfii_unitario,                                                                                                     ');
    Query.SQL.Add('      sum(coalesce(tb_cupom_fiscal_item.cfii_valor_desconto, 0)) as cfii_valor_desconto,                                                                       ');
    Query.SQL.Add('      sum(coalesce(tb_cupom_fiscal_item.cfii_valor_acrescimo, 0)) as cfii_valor_acrescimo,                                                                     ');
    Query.SQL.Add('      sum(coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) as cfii_desconto_rateado,                                                                   ');
    Query.SQL.Add('      sum(coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) as cfii_acrescimo_rateado,                                                                 ');
    Query.SQL.Add('      tb_produto.prd_descricao,                                                                                                                                ');
    Query.SQL.Add('      tb_produto.prd_un_venda,                                                                                                                                 ');
    Query.SQL.Add('      tb_produto.prd_ncm,                                                                                                                                      ');
    Query.SQL.Add('      tb_produto_tributo.prdt_tipo_produto,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_cst,                                                                                                                        ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_aliq,                                                                                                                       ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_mod_bc,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_st_mod_bc,                                                                                                                  ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_st_aliq,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_st_red_bc,                                                                                                                  ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_red_bc,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_ipi_cst,                                                                                                                         ');
    Query.SQL.Add('      tb_produto_tributo.prdt_ipi_aliq,                                                                                                                        ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_cst_sai,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_nat,                                                                                                                         ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_aliq_sai,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_cst_ent,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_aliq_ent,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_cst_sai,                                                                                                                 ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_nat,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_aliq_sai,                                                                                                                ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_cst_ent,                                                                                                                 ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_aliq_ent,                                                                                                                ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_origem,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_csosn,                                                                                                                      ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_mva,                                                                                                                        ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_aliq_cred                                                                                                                   ');
    Query.SQL.Add(' from tb_nota_fiscal_cupom                                                                                                                                     ');
    Query.SQL.Add('    left outer join tb_cupom_fiscal on (tb_nota_fiscal_cupom.nfc_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_nota_fiscal_cupom.nfc_ecf = tb_cupom_fiscal.cfi_ecf)  and (tb_nota_fiscal_cupom.nfc_dt_venda = tb_cupom_fiscal.cfi_dt_emissao) ');
    Query.SQL.Add('                                                                                                        and (tb_nota_fiscal_cupom.nfc_coo = tb_cupom_fiscal.cfi_coo) ');
    Query.SQL.Add('    left outer join tb_cupom_fiscal_item on (tb_cupom_fiscal.cfi_empresa = tb_cupom_fiscal_item.cfii_empresa) and (tb_cupom_fiscal.cfi_id = tb_cupom_fiscal_item.cfii_cupom_fiscal) ');
    Query.SQL.Add('    left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_produto = tb_produto.prd_id)                          ');
    Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
    Query.SQL.Add(' where                                                                                                                                                         ');
    Query.SQL.Add('    (                                                                                                                                                          ');
    Query.SQL.Add('       (tb_nota_fiscal_cupom.nfc_empresa = :nfc_empresa)                                                                                                       ');
    Query.SQL.Add('    and                                                                                                                                                        ');
    Query.SQL.Add('       (tb_nota_fiscal_cupom.nfc_nota_fiscal = :nfc_nota_fiscal)                                                                                               ');
    Query.SQL.Add('    )                                                                                                                                                          ');
    Query.SQL.Add(' group by tb_cupom_fiscal_item.cfii_produto,                                                                                                                   ');
    Query.SQL.Add('      tb_produto.prd_descricao,                                                                                                                         ');
    Query.SQL.Add('      tb_produto.prd_un_venda,                                                                                                                                 ');
    Query.SQL.Add('      tb_produto.prd_ncm,                                                                                                                                      ');
    Query.SQL.Add('      tb_produto_tributo.prdt_tipo_produto,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_cst,                                                                                                                        ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_aliq,                                                                                                                       ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_mod_bc,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_st_mod_bc,                                                                                                                  ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_st_aliq,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_st_red_bc,                                                                                                                  ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_red_bc,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_ipi_cst,                                                                                                                         ');
    Query.SQL.Add('      tb_produto_tributo.prdt_ipi_aliq,                                                                                                                        ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_cst_sai,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_nat,                                                                                                                         ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_aliq_sai,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_cst_ent,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_pis_aliq_ent,                                                                                                                    ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_cst_sai,                                                                                                                 ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_nat,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_aliq_sai,                                                                                                                ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_cst_ent,                                                                                                                 ');
    Query.SQL.Add('      tb_produto_tributo.prdt_confins_aliq_ent,                                                                                                                ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_origem,                                                                                                                     ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_csosn,                                                                                                                      ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_mva,                                                                                                                        ');
    Query.SQL.Add('      tb_produto_tributo.prdt_icms_aliq_cred,                                                                                                                  ');
    Query.SQL.Add('      cfii_unitario                                                                                                                                            ');
    Query.SQL.Add(' order by tb_cupom_fiscal_item.cfii_produto                                                                                                                    ');

    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.Open();
    Query.First;
    try
      while not(Query.Eof) do
      begin
        // Testando NCM
        if (Query.FieldByName('prdt_icms_csosn').AsString = EmptyStr) and ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
          raise Exception.Create('Produto: ' + Query.FieldByName('cfii_produto').AsString + ' - ' + Query.FieldByName('prd_descricao').AsString + sLineBreak +
                                 'não possui CSOSN cadastrada.');

        // Inserir Nota Fiscal Item
        UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('cfii_produto').AsInteger;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('cfii_quantidade').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := Query.FieldByName('cfii_sub_total').AsFloat / Query.FieldByName('cfii_quantidade').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('cfii_valor_desconto').AsFloat;

        if (Query.FieldByName('prd_un_venda').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('prd_un_venda').AsString;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;

        if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString            := Query.FieldByName('prd_ncm').AsString;

        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
        try
          // Tributação Produto
          UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);
        finally
          FreeAndNil(vProduto);
        end;

        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

        Query.Next;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create(e.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(vNatOper);
    FreeAndNil(Query);
  end;
end;

procedure GerarItensNotaFiscalNFCe();
var
  pAbertura: TParametro;
  vProduto: TProduto;
  vNatOper: TNaturezaOperacao;
  vTipoProd: string;
  Query: TFDQuery;
begin
  // Limpar itens já lançados na nota atual
  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;
  // Pego a cfop padrao
  vNatOper := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  pAbertura.pString01 := vNatOper.NopCfop;

  // Abrir Query e percorrer importando os itens
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                                    ');
    Query.SQL.Add('       tb_nota_fiscal_item.nfi_produto,                                                                    ');
    Query.SQL.Add('       tb_produto.prd_descricao,                                                                           ');
    Query.SQL.Add('       tb_produto.prd_un_venda,                                                                            ');
    Query.SQL.Add('       tb_produto.prd_ncm,                                                                                 ');
    Query.SQL.Add('       tb_produto_tributo.prdt_tipo_produto,                                                               ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_csosn,                                                                 ');
    Query.SQL.Add('       sum(coalesce(tb_nota_fiscal_item.nfi_quantidade, 0)) as nfi_quantidade,                             ');
    Query.SQL.Add('       sum(coalesce(tb_nota_fiscal_item.nfi_valor_sub_total, 0)) as nfi_valor_sub_total,                   ');
    Query.SQL.Add('       sum(coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)) as nfi_valor_total,                           ');
    Query.SQL.Add('       sum(coalesce(tb_nota_fiscal_item.nfi_valor_desconto, 0)) as nfi_valor_desconto,                     ');
    Query.SQL.Add('       sum(coalesce(tb_nota_fiscal_item.nfi_valor_despesas, 0)) as nfi_valor_acrescimo,                    ');
    Query.SQL.Add('       (nfi_valor_sub_total / nfi_quantidade) as nfi_unitario                                              ');
    Query.SQL.Add('  from tb_nota_fiscal_cupom                                                                                ');
    Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_cupom.nfc_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_cupom.nfc_id_nfce = tb_nota_fiscal.nf_id)        ');
    Query.SQL.Add('    left outer join tb_nota_fiscal_item on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add('    left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)                    ');
    Query.SQL.Add('     left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)           ');
    Query.SQL.Add('  where                                                                                                    ');
    Query.SQL.Add('     (                                                                                                     ');
    Query.SQL.Add('        (tb_nota_fiscal_cupom.nfc_empresa = :nfc_empresa)                                                  ');
    Query.SQL.Add('     and                                                                                                   ');
    Query.SQL.Add('        (tb_nota_fiscal_cupom.nfc_nota_fiscal = :nfc_nota_fiscal)                                          ');
    Query.SQL.Add('     )                                                                                                     ');
    Query.SQL.Add('  group by tb_nota_fiscal_item.nfi_produto,                                                                ');
    Query.SQL.Add('           tb_produto.prd_descricao,                                                                       ');
    Query.SQL.Add('           tb_produto.prd_un_venda,                                                                        ');
    Query.SQL.Add('           tb_produto.prd_ncm,                                                                             ');
    Query.SQL.Add('           tb_produto_tributo.prdt_tipo_produto,                                                           ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_csosn,                                                             ');
    Query.SQL.Add('           nfi_unitario                                                                                    ');
    Query.SQL.Add('  order by tb_nota_fiscal_item.nfi_produto                                                                 ');

    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    Query.Open();
    Query.First;
    try
      while not(Query.Eof) do
      begin
        // Testando NCM
        if (Query.FieldByName('prdt_icms_csosn').AsString = EmptyStr) and ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
          raise Exception.Create('Produto: ' + Query.FieldByName('nfi_produto').AsString + ' - ' + Query.FieldByName('prd_descricao').AsString + sLineBreak +
                                 'não possui CSOSN cadastrada.');

        // Inserir Nota Fiscal Item
        UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('nfi_produto').AsInteger;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('nfi_quantidade').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := Query.FieldByName('nfi_valor_sub_total').AsFloat / Query.FieldByName('nfi_quantidade').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('nfi_valor_desconto').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('nfi_valor_acrescimo').AsFloat;

        if (Query.FieldByName('prd_un_venda').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('prd_un_venda').AsString;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;

        if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString            := Query.FieldByName('prd_ncm').AsString;

        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
        try
          // Tributação Produto
          UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);
        finally
          FreeAndNil(vProduto);
        end;

        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

        Query.Next;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create(e.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(vNatOper);
    FreeAndNil(Query);
  end;
end;

procedure ExcluirNotaFiscal(pNotaFiscal: Integer);
var
  vAbertura: TParametro;
begin
  vAbertura.pInteger01 := pNotaFiscal;
  // Incluir cabeçalho Nota fiscal
  UClassNotaFiscalEmitida.IniciarCadastro('E', vAbertura);
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'D') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'G') then
    Exit;
  UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E');
end;

// Selecionar Cupons
//procedure AbrirQuerySelecionarCupons(pAbertura: TParametro);
//var
//  SqlPadrao: String;
//begin
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Close;
//  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL);
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Clear;
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(SqlPadrao);
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(' where  (tb_cupom_fiscal.cfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                 ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('    and (tb_cupom_fiscal.cfi_cliente = ' + IntToStr(pAbertura.pInteger02) + ')                                                                  ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('    and (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                                                     ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('    and(                                                                                                                            ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('         not exists                                                                                                                 ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('            (select '''' from tb_nota_fiscal_cupom                                                                                  ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('             where (tb_nota_fiscal_cupom.nfc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                             ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('                   (tb_nota_fiscal_cupom.nfc_nota_fiscal = ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString  + ') and      ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('                   (tb_nota_fiscal_cupom.nfc_dt_venda = tb_cupom_fiscal.cfi_dt_emissao) and                                         ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('                   (tb_nota_fiscal_cupom.nfc_coo = tb_cupom_fiscal.cfi_coo))                                                        ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('         )                                                                                                                          ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('   order by tb_cupom_fiscal.cfi_dt_emissao  ');
//  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Open();
//end;

procedure FecharQuerySelecionarCupons;
begin
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Close;
end;

procedure MarcarCupons(str: string);
var
  registro: TBookmark;
begin
  if not(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.active) then
    exit;
  registro := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.GetBookmark;
  try
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.First;
    while not(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Eof) do
    begin
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Edit;
        DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_SELECIONADO.AsString := str;
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Post;
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Next
    end;
  finally
    if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.GotoBookmark(Registro);
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.FreeBookmark(Registro);
    end;
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.EnableControls;
  end;
end;

procedure IncluirCuponsSelecionados();
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;

    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.First;
    while (not(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Eof)) do
    begin
      if (Trim(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into TB_NOTA_FISCAL_CUPOM ( NFC_EMPRESA,           ');
        Query.SQL.Add('                                   NFC_NOTA_FISCAL,       ');
        Query.SQL.Add('                                   NFC_ID,                ');
        Query.SQL.Add('                                   NFC_ECF,               ');
        Query.SQL.Add('                                   NFC_DT_VENDA,          ');
        Query.SQL.Add('                                   NFC_COO)               ');
        Query.SQL.Add('                                 values (:NFC_EMPRESA,    ');
        Query.SQL.Add('                                         :NFC_NUMERO,     ');
        Query.SQL.Add('                                         :NFC_ID,         ');
        Query.SQL.Add('                                         :NFC_ECF,        ');
        Query.SQL.Add('                                         :NFC_DT_VENDA,   ');
        Query.SQL.Add('                                         :NFC_COO)        ');
        // Prencher Parametros
        Query.ParamByName('NFC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('NFC_NUMERO').AsInteger  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
        Query.ParamByName('NFC_ID').AsInteger      := TGlobal.GetInstance.proximoID('TB_NOTA_FISCAL_CUPOM');
        Query.ParamByName('NFC_ECF').AsInteger     := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_ECF.AsInteger;;
        Query.ParamByName('NFC_DT_VENDA').AsDate   := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_DT_EMISSAO.AsDateTime;;
        Query.ParamByName('NFC_COO').AsString      := DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCALCFI_COO.AsString;;
        Query.ExecSQL;
        if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
          DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
      end;
      DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQuerySelecionarCupons(pNumero, pCliente: Integer; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL);
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Clear;
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(' where  (tb_cupom_fiscal.cfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                 ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('    and (tb_cupom_fiscal.cfi_cliente = ' + IntToStr(pCliente) + ')                                                                  ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('    and (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                                                     ');

  if (pDataFinal  >= pDataInicial) and (pDataFinal > 0) then
    DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add(' and ( tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('    and(                                                                                                                            ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('         not exists                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('            (select '''' from tb_nota_fiscal_cupom                                                                                  ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('             where (tb_nota_fiscal_cupom.nfc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                             ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('                   (tb_nota_fiscal_cupom.nfc_nota_fiscal = ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString  + ') and      ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('                   (tb_nota_fiscal_cupom.nfc_dt_venda = tb_cupom_fiscal.cfi_dt_emissao) and                                         ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('                   (tb_nota_fiscal_cupom.nfc_coo = tb_cupom_fiscal.cfi_coo))                                                        ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('         )                                                                                                                          ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.SQL.Add('   order by tb_cupom_fiscal.cfi_dt_emissao  ');
  DMNotaFiscalEmitida.fdqryPESQUISAR_CUPOM_FISCAL.Open();
end;

end.
