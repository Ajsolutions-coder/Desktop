unit UClassNFeDadosAdicionais;

interface

uses MidasLib, StrUtils, UDMNFe, UClassGlobal, System.SysUtils, UDMBase, DB, FireDAC.Comp.Client, MaskUtils;


type
  TValorTributos = record
    vTribNacionais: Currency;
    vTribEstaduais: Currency;
    vTribMunicipal: Currency;
  end;
  TNFeDadosAdicionais = class
    private
      FDMNFe: TDMNFe;
      function CalcularTributosAprox(pNotaId: Integer): TValorTributos;
      function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pNatOp: Integer; pValorTotal, pAliqCredIcms, pValorCredICMS: Currency; pTipoDest, pUF: string): string;
      function MontarDadosAdicionaisObrigatoriosNFCe(pNotaFiscal: Integer; pValorTotal: Currency): string;
      function MontarFormasPagtoObs(pNotaFiscal: Integer): String;
      function MontarVendedorObs(pVendedor: Integer): String;
      function MontarPedidosObs(pNotaFiscal: Integer): String;
    public
      constructor Create(pDMNFe: TDMNFe); reintroduce;
      destructor Destroy; override;
      function RetornarDadosAdicionais(pTipoDest: String; pGeraFunRural: Boolean): String;
  end;

implementation

{ TNFeDadosAdicionais }

uses UClassCliente, UClassFornecedor, UClassVendedor;

function TNFeDadosAdicionais.CalcularTributosAprox(
  pNotaId: Integer): TValorTributos;
var
  vValorTributos: TValorTributos;
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := FDMNFe.fdtransNFE;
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

constructor TNFeDadosAdicionais.Create(pDMNFe: TDMNFe);
begin
  FDMNFe := pDmNFe;
end;

destructor TNFeDadosAdicionais.Destroy;
begin

  inherited;
end;

function TNFeDadosAdicionais.MontarDadosAdicionaisObrigatorios(pNotaFiscal,
  pNatOp: Integer; pValorTotal, pAliqCredIcms, pValorCredICMS: Currency;
  pTipoDest, pUF: string): string;
var
  Query: TFDQuery;
  vValorTributos : TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
  vValorCreditoIcms: Currency;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal);
    if (TGlobal.GetInstance.EmpCrt = 1) then
      vDadosAdicionais := 'DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

    if (TGlobal.GetInstance.EmpCrt = 1) and (pValorCredIcms > 0) then
    vDadosAdicionais := vDadosAdicionais + #13 + 'PERMITE O APROVEITAMENTO DO CRÉDITO DE ICMS NO VALOR DE R$' + FormatCurr(',0.00', pValorCredIcms) + ' CORRESPONDENTE À ALÍQUOTA DE ' + FormatCurr(',0.00', pAliqCredIcms) + '%, NOS TERMOS DO ART. 23 DA LEI COMPLEMENTAR 123.';



    vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                                 ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                                 ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' ;

  // Valores Agrupados por CFOP
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := FDMNFe.fdtransNFE;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_nota_fiscal_item.nfi_cfop,                            ');
    Query.SQL.Add('       sum (tb_nota_fiscal_item.nfi_valor_total) as Total_Cfop  ');
    Query.SQL.Add('from tb_nota_fiscal_item                                        ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add(' ( tb_nota_fiscal_item.nfi_empresa = :nfi_empresa )             ');
    Query.SQL.Add(' and ( tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal ) ');
    Query.SQL.Add('  group by tb_nota_fiscal_item.nfi_cfop                         ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL CFOP ' + Query.FieldByName('nfi_cfop').AsString +': '
                         +FormatCurr(',0.00', Query.FieldByName('Total_Cfop').AsCurrency) + '.';

      if (pAliqCredIcms > 0) and ((Query.FieldByName('nfi_cfop').AsString = '5102') or (Query.FieldByName('nfi_cfop').AsString = '6102')) then
        vValorCreditoIcms := vValorCreditoIcms + (Query.FieldByName('Total_Cfop').AsCurrency * pAliqCredIcms / 100);

      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vDadosAdicionais;
end;


function TNFeDadosAdicionais.MontarDadosAdicionaisObrigatoriosNFCe(
  pNotaFiscal: Integer; pValorTotal: Currency): string;
var
  Query: TFDQuery;
  vValorTributos : TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
  vValorCreditoIcms: Currency;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal);
    if (TGlobal.GetInstance.EmpCrt = 1) then
      vDadosAdicionais := ' DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

    vDadosAdicionais := vDadosAdicionais + #13 + ' TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                                 ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                                 ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' ;


  Result := vDadosAdicionais;
end;

function TNFeDadosAdicionais.MontarFormasPagtoObs(pNotaFiscal: Integer): String;
var
  vDescricao: String;
begin
  vDescricao := EmptyStr;
  try
    if not(FDMNFe.fdqryRECEBIMENTO_ESPECIE.RecordCount > 0) then
      exit;
    FDMNFe.fdqryRECEBIMENTO_ESPECIE.FetchAll;
    FDMNFe.fdqryRECEBIMENTO_ESPECIE.First;

    while not(FDMNFe.fdqryRECEBIMENTO_ESPECIE.Eof) do
    begin
      if (vDescricao <> EmptyStr) then
        vDescricao := vDescricao + ', ';
      vDescricao := vDescricao + FDMNFe.fdqryRECEBIMENTO_ESPECIEESP_DESCRICAO.AsString + ': ' + FormatCurr(',0.00', FDMNFe.fdqryRECEBIMENTO_ESPECIEVALOR_DOCUMENTO.AsCurrency);
      FDMNFe.fdqryRECEBIMENTO_ESPECIE.Next;
    end;
    vDescricao := ' Pagamentos: (' + vDescricao  + ')';
  finally
    FDMNFe.fdqryRECEBIMENTO_ESPECIE.Close;
    Result := vDescricao;
  end;
end;

function TNFeDadosAdicionais.MontarPedidosObs(pNotaFiscal: Integer): String;
var
  vDescricao: String;
  Query: TFDQuery;
begin
  vDescricao := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select distinct                                              ');
    Query.SQL.Add('      tb_nota_fiscal_item.nfi_pedido_venda                     ');
    Query.SQL.Add('  from tb_nota_fiscal_item                                     ');
    Query.SQL.Add('  where                                                        ');
    Query.SQL.Add('   (                                                           ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)         ');
    Query.SQL.Add('   and                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal) ');
    Query.SQL.Add('   and                                                         ');
    Query.SQL.Add('      (coalesce(tb_nota_fiscal_item.nfi_pedido_venda, 0) > 0)  ');
    Query.SQL.Add('   )                                                           ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open();
    while not(Query.Eof) do
    begin
      if (vDescricao = EmptyStr) then
        vDescricao := Query.FieldByName('nfi_pedido_venda').AsString
      else
        vDescricao := vDescricao + ', ' + Query.FieldByName('nfi_pedido_venda').AsString;
      Query.Next;
    end;
    if (vDescricao <> EmptyStr) then
    begin
      if (Query.RecordCount > 1) then
        vDescricao := ' Pedidos: ' + vDescricao + '.'
      else
        vDescricao := ' Pedido: ' + vDescricao + '.';
    end;
  finally
    FreeAndNil(Query);
    Result := vDescricao;
  end;
end;


function TNFeDadosAdicionais.MontarVendedorObs(pVendedor: Integer): String;
var
  vPessoa: TVendedor;
begin
  Result := '';
  vPessoa := UClassVendedor.RetornarDadosVendedor(pVendedor);
  try
    if (vPessoa.VdrId > 0) then
    begin
      Result := ' Vendedor: ' + IntToStr(vPessoa.VdrId) + ' - ' + vPessoa.VdrRSocialNome;
    end;
  finally
    FreeAndNil(vPessoa);
  end;
end;

function TNFeDadosAdicionais.RetornarDadosAdicionais(pTipoDest: String;
  pGeraFunRural: Boolean): String;
var
  vDadosAdicionais: String;
  vDescFormaPagto, vVendedorObs, vPedidoObs: String;
  vFornecedor: TFornecedor;
begin
  vDadosAdicionais := '';
  // Montar Dados Adicionais com informações de tributos obrigátoria se não for NFC-e (modelo 65) finalidade da NF for 1 - NORMAL
  if (FDMNFe.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger = 65) then
  begin



    vDadosAdicionais := MontarDadosAdicionaisObrigatoriosNFCe(FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                                    FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency);
    if (FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_ID.Asinteger > 0) then
      vDadosAdicionais := vDadosAdicionais + #13 +
      iif(FDMNFe.fdqryTB_NOTA_FISCALNF_TIPO_LOCAL.AsString = 'R', 'Local Retirada: ', 'Local Entrega: ')
      + FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_LOGRADOURO.AsString + ', ' + iif(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NUMERO.AsString <> EmptyStr, FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NUMERO.AsString, 'S/N')
      + iif(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COMPLEMENTO.AsString <> EmptyStr, ', ' + FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_COMPLEMENTO.AsString, '')
      + iif(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_BAIRRO.AsString <> EmptyStr, ', ' + FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_BAIRRO.AsString, '')
      + iif(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE.AsInteger > 0, ', ' + FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_CIDADE_NOME.AsString + '-' + FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_UF.AsString, '')
      + iif(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NOME.AsString <> EmptyStr, ', ' + iif(FDMNFe.fdqryTB_NOTA_FISCALNF_TIPO_LOCAL.AsString = 'R', 'Expedidor: ', 'Recebedor: ') + FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_NOME.AsString, '')
      + iif(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString <> EmptyStr, ' Tel: ' + FormatMaskText(Tglobal.GetInstance.RetornarMascaraTelefone(FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString),
                                                                                                        FDMNFe.fdqryTB_NOTA_FISCAL_LOCALNFL_TELEFONE.AsString), '');

    if (FDMNFe.fdqryTB_NOTA_FISCALNF_NUMERO_DAV.AsInteger > 0) then
      vDadosAdicionais := vDadosAdicionais + '#DAV ' + FDMNFe.fdqryTB_NOTA_FISCALNF_NUMERO_DAV.AsString;

  end
  else
  if (FDMNFe.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) then
  begin
    vDadosAdicionais := MontarDadosAdicionaisObrigatorios(FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                                    FDMNFe.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger,
                                                                    FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency,
                                                                    FDMNFe.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency,
                                                                    FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS.AsCurrency,
                                                                    pTipoDest,
                                                                    FDMNFe.fdqryTB_NOTA_FISCALNF_DEST_UF.AsString);
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat > 0) then
      vDadosAdicionais := vDadosAdicionais + #13 + ' ICMS UF DEST. R$' + FormatCurr(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat);

    if (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP_UF_DEST.AsFloat > 0) then
      vDadosAdicionais := vDadosAdicionais + ' FCP UF DEST. R$' + FormatCurr(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_FCP_UF_DEST.AsFloat);

    if (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat > 0) then
      vDadosAdicionais := vDadosAdicionais + ' ICMS Desonerado R$ ' + FormatCurr(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat);

    // preencher os dados do FUNRURAL se no fornecedor tiver preenchido e a referencia for de produtor rural

    if (FDMNFe.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.Asstring = 'E' )then
    begin
        vFornecedor := UClassFornecedor.RetornarDadosFornecedor(FDMNFe.fdqryTB_NOTA_FISCALNF_PESSOA.asinteger);
        if vFornecedor.ForFunrural > 0 then
        begin
         vDadosAdicionais := vDadosAdicionais +  #13 +
                       'Desconto de ' + FormatFloat(',0.00',vFornecedor.ForFunrural ) + '% '
                       + '(' + FormatFloat(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat * (vFornecedor.ForFunrural / 100)) + ')'
                       + ' referente ao FUNRURAL, base de cálculo R$' + FormatFloat(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat) ;
        end;
    end;

    if (TGlobal.GetInstance.EmpnFunrural > 0) and (FDMNFe.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.asString = 'S' )then
    begin

         vDadosAdicionais := vDadosAdicionais +  #13 +
                       'Desconto de ' + FormatFloat(',0.00',TGlobal.GetInstance.EmpnFunrural ) + '% '
                       + '(' + FormatFloat(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat * (TGlobal.GetInstance.EmpnFunrural / 100)) + ')'
                       + ' referente ao FUNRURAL, base de cálculo R$' + FormatFloat(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.asfloat) ;

    end;


  end
  else
  begin
    if (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEV.AsFloat > 0) then
      vDadosAdicionais := 'IPI DEVOLVIDO NO VALOR DE R$' + FormatCurr(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEV.AsFloat) + '.';
  end;

  if ((FDMNFe.fdqryTB_NOTA_FISCALNF_ICMS_DESON_TOTAL.AsString = 'S') and (FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat > 0)) then
      vDadosAdicionais := vDadosAdicionais + ' ICMS DESONERADO R$' + FormatCurr(',0.00', FDMNFe.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat);

  if (FDMNFe.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString <> EmptyStr) then
    vDadosAdicionais := vDadosAdicionais + #13 + FDMNFe.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString;

  if (FDMNFe.fdqryTB_NOTA_FISCALNF_PEDIDO_OBS.AsString = 'S') then
  begin
    vPedidoObs := MontarPedidosObs(FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    if (vPedidoObs <> EmptyStr) then
      vDadosAdicionais := vDadosAdicionais + #13 + vPedidoObs;
  end;

  if (FDMNFe.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO_OBS.AsString = 'S') then
  begin
    vDescFormaPagto := MontarFormasPagtoObs(FDMNFe.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    if (vDescFormaPagto <> EmptyStr) then
      vDadosAdicionais := vDadosAdicionais + #13 + vDescFormaPagto;
  end;

  if (FDMNFe.fdqryTB_NOTA_FISCALNF_VENDEDOR_OBS.AsString = 'S') and (FDMNFe.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger > 0) then
  begin
    vVendedorObs := MontarVendedorObs(FDMNFe.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger);
    if (vVendedorObs <> EmptyStr) then
      vDadosAdicionais := vDadosAdicionais + #13 + vVendedorObs;
  end;

  Result := vDadosAdicionais;
end;

end.
