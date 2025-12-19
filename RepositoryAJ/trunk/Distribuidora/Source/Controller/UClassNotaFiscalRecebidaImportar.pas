unit UClassNotaFiscalRecebidaImportar;

interface

uses UClassGlobal, UDMBase, UDMNotaFiscalRecebida, UClassProduto, FireDAC.Comp.Client, DB, System.SysUtils, UClassCliente,
  UClassNaturezaOperacao, pcnConversao, pcnConversaoNFe, FileCtrl, windows, Vcl.Dialogs, pcteConversaoCTe, StrUtils, System.Variants,
  System.Math;

// Importar XML
procedure CarregarXML(pCaminhoXML: string; pXML: String = '');
procedure CarregarDadosCabecalhoXML(pCaminhoXML: string);
procedure CarregarDadosEmitenteXML();
procedure CarregarDadosDestinatarioXML();
procedure CarregarItensXML(pRetornarErro: Boolean = True);
procedure CarregarFinanceiro();
procedure ImportarCabecalhoXML();
procedure SalvarRelacionamentos;
procedure ImportarItensXML(pParametroAbertura: TParametro);
procedure ImportarDuplicatasXML();
procedure LimparDadosXML;
procedure CarregarDadosProdutoXML(pCampo: string = 'ID'; pRetornarErro: Boolean = True);
procedure CarregarConvUnXML(pRetornarErro: Boolean = True);
// procedure CarregarDadosProdutoXML;
procedure ListarXmlsImportacao();
procedure MoverXmlImportado(pCaminhoArquivo: string);
procedure FiltrarListaXMLs(pValor: string);

// Carregar XML CTe
procedure CarregarDadosCabecalhoXMLCTe(pCaminhoXML: string);
function BuscarFornecedor(pCNPJCPF: string): integer;
procedure CarregarDadosEmitenteXMLCTe();
procedure CarregarDadosTomadorXMLCTe();
procedure CarregarDadosDestinatarioXMLCTe();
procedure CarregarDadosRecebedorXMLCTe();
procedure CarregarDadosRemetenteXMLCTe();
procedure CarregarDadosExpedidorXMLCTe();
procedure CarregarItemCTe();
procedure ImportarRemetenteCTe();
procedure ImportarDestinatarioCTe();
procedure ImportarRecebedorCTe();
procedure ImportarExpedidorCTe();

procedure IncluirProduto;
procedure IncluirProdutosNaoRelacionados();
procedure LimparProdutosRelacionados();
procedure VerificarICMSDesonNoTotal();
procedure AtualizarNCMCEST;
procedure AtualizarCSTCSOSN;
procedure SalvarLoteItem;

procedure CarregarDadosVariacao;
procedure IncluirVariacao(pQtde: Currency; pProduto, pVariacao, pDescricao, pSeq: string);

var
  vControleProduto: integer;

implementation

// Importar XML

uses UClassConhecimentoTranspPessoa, UClassNotaFiscalRecebida,
  UClassPagamento, UClassCidade, UDMConhecimentoTranspPessoa, UClassNFe, UDMNFe,
  USplash, UDMProduto;

procedure CarregarXML(pCaminhoXML: string; pXML: String = '');
var
CNPJ_DEST: String;
begin
  // Limpar Dados dos Memory Table e do componente AcbrNFe
  UClassNotaFiscalRecebidaImportar.LimparDadosXML;
  // Carregar Arquivo
  if pCaminhoXML <> EmptyStr then
    DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.LoadFromFile(pCaminhoXML)
  else
    DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.LoadFromString(pXML);
  // Se For nota Fiscal
  if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
  begin
    // Carregar Dados Nota Fiscal
    UClassNotaFiscalRecebidaImportar.CarregarDadosCabecalhoXML(pCaminhoXML);
    // Carregar Dados Emitente
    UClassNotaFiscalRecebidaImportar.CarregarDadosEmitenteXML;
    // Carregar Dados Destinatário
    UClassNotaFiscalRecebidaImportar.CarregarDadosDestinatarioXML;

    // bloquear dar entrada em nota com cnpj diferente da empresa logada
    // fechar a tela caso a importação for de CNPJ diferente
    CNPJ_DEST := DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString;
    if (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString) then
         begin
           UClassNotaFiscalRecebidaImportar.LimparDadosXML;
           raise Exception.Create('CNPJ do Destinatário (' + CNPJ_DEST + ') não é igual o da empresa logada! (' + TGlobal.GetInstance.EmpCnpj + ') ' + sLineBreak + 'Não é possivel importar XML - VERIFIQUE');
         end;
    // Carregar Itens
    UClassNotaFiscalRecebidaImportar.CarregarItensXML(False);
    // Carregar Dados Financeiro
    UClassNotaFiscalRecebidaImportar.CarregarFinanceiro;
  end
  else // Se Não for verifica se é CTe
  begin
    if pCaminhoXML <> EmptyStr then
      DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.LoadFromFile(pCaminhoXML)
    else
      DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.LoadFromString(pXML);
    if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
    begin
      // Carregar Dados Nota Fiscal
      UClassNotaFiscalRecebidaImportar.CarregarDadosCabecalhoXMLCTe(pCaminhoXML);
      // Carregar Dados Emitente
      UClassNotaFiscalRecebidaImportar.CarregarDadosEmitenteXMLCTe;
      // Carregar Dados Tomador
      UClassNotaFiscalRecebidaImportar.CarregarDadosTomadorXMLCTe();
      // Carregar Dados Destinatário
      UClassNotaFiscalRecebidaImportar.CarregarDadosDestinatarioXMLCTe;
      // Carregar Dados Remetente
      UClassNotaFiscalRecebidaImportar.CarregarDadosRemetenteXMLCTe;
      // Carregar Dados Recebedor
      UClassNotaFiscalRecebidaImportar.CarregarDadosRecebedorXMLCTe;
      // Carregar Dados Expedidor
      UClassNotaFiscalRecebidaImportar.CarregarDadosExpedidorXMLCTe;
      // Carregar Itens
      UClassNotaFiscalRecebidaImportar.CarregarItemCTe;
    end
    else
      raise Exception.Create('XML não pertence a uma NF-e ou um CT-e válido - VERIFIQUE');
  end;
end;

procedure CarregarDadosCabecalhoXML(pCaminhoXML: string);
begin
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Insert;
  with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
  begin
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger > 0) then
      DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NAT_OP.AsInteger :=  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NAT_OP.AsString := Ide.natOp;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsInteger := Ide.modelo;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_SERIE.AsInteger := Ide.serie;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NUMERO.AsInteger := Ide.nNF;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_EMISSAO.AsDateTime := Ide.dEmi;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_SAIDA.AsDateTime := Ide.dSaiEnt;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_HR_SAIDA.AsDateTime := Ide.hSaiEnt;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString := procNFe.chNFe;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString := pCaminhoXML;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_XML.AsString := DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].XML;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_FRETE.AsString := modFreteToStr(Transp.modFrete);
    // if (Transp.Vol.Items[0].pesoL > 0) then DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_PESO_LIQ.AsCurrency        := Transp.Vol.Items[0].pesoL;
    // if (Transp.Vol.Items[0].pesoB > 0) then DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_PESO_BRUTO.AsCurrency      := Transp.Vol.Items[0].pesoB;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DESCONTO.AsCurrency := Total.ICMSTot.vDesc;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_OUTRAS_DESPEZAS.AsCurrency := Total.ICMSTot.vOutro;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_PRODUTOS.AsCurrency := Total.ICMSTot.vProd;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_TOTAL.AsCurrency := Total.ICMSTot.vNF;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON.AsCurrency := Total.ICMSTot.vICMSDeson;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_SEGURO.AsCurrency := Total.ICMSTot.vSeg;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FRETE.AsCurrency := Total.ICMSTot.vFrete;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency := Total.ICMSTot.vBC;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency := Total.ICMSTot.vICMS;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS_ST.AsCurrency := Total.ICMSTot.vBCST;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS_ST.AsCurrency := Total.ICMSTot.vST;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FCP_ST.AsCurrency := Total.ICMSTot.vFCPST;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_IPI.AsCurrency := Total.ICMSTot.vIPI;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString := InfAdic.infCpl;
  end;
  UClassNotaFiscalRecebidaImportar.VerificarICMSDesonNoTotal();
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Post;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Edit;
end;

procedure CarregarDadosEmitenteXML();
begin
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Insert;
  with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Emit) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString := xNome;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FANTASIA.AsString := xFant;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString := EnderEmit.xLgr;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString := Copy(EnderEmit.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString := Copy(EnderEmit.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString := Copy(EnderEmit.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CIDADE.AsString := EnderEmit.xMun;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString := EnderEmit.UF;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString := IntToStr(EnderEmit.CEP);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsInteger := EnderEmit.cMun;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_TELEFONE.AsString := EnderEmit.fone;
  end;
  DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger := BuscarFornecedor(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString);
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Post;
end;

procedure CarregarDadosDestinatarioXML();
begin
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Insert;
  with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Dest) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString := xNome;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := EnderDest.xLgr;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString := Copy(EnderDest.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString := Copy(EnderDest.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString := Copy(EnderDest.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString := EnderDest.xMun;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString := EnderDest.UF;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString := IntToStr(EnderDest.CEP);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString := IntToStr(EnderDest.cMun);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_TELEFONE.AsString := EnderDest.fone;
  end;
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
end;

procedure CarregarItensXML(pRetornarErro: Boolean = True);
var
  i, j: integer;
  vProdutoId: integer;
  vProdXML: TProdXMLImportado;
begin
  for i := 0 to DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det.Count - 1 do
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Insert;
    with DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det[i] do
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsInteger := Prod.nItem;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString := Prod.cProd;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString := Prod.xProd;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_INFADPROD.AsString := infAdProd;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString := Prod.cEANTrib;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS_DUN14.AsString := Prod.cEAN;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString := Prod.uCom;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency := Prod.qCom;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_ORIGINAL.AsCurrency  := Prod.qCom;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_TRIB.AsCurrency := Prod.qTrib;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency := Prod.vUnCom;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency := Prod.vProd;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency := Prod.vDesc;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency := Prod.vOutro;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency := Prod.vFrete;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency := Prod.vSeg;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString := Prod.NCM;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString := Prod.CEST;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BENEF.AsString := Prod.cBenef;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP_XML.AsString := Prod.CFOP;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM_XML.AsString := Prod.NCM;

      // Tributação
      with (Imposto) do
      begin
        // ICMS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM_XML.AsString := OrigToStr(ICMS.orig);
        // se Emitente for Simples Nacional
        if trim(CSOSNIcmsToStr(ICMS.CSOSN)) = '' then
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString := uClassNaturezaOperacao.RetornarNatCSOSN(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger, CSTIcmsToStr(ICMS.CST));
            if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString = '') then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CSOSN_XML.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := CSTICMSToStr(ICMS.CST);
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString := CSTICMSToStr(ICMS.CST);
          end
          else
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := uClassNaturezaOperacao.RetornarNatCST(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger, CSOSNIcmsToStr(ICMS.CSOSN));
            if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString = '') then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString := CSOSNIcmsToStr(ICMS.CSOSN);
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CSOSN_XML.AsString := CSOSNIcmsToStr(ICMS.CSOSN);
          end;

        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency := ICMS.vBC;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := ICMS.vICMS;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := ICMS.pICMS;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_RED_BC.AsCurrency := ICMS.pRedBC;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency := ICMS.vICMSDeson;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_MOT_DESON.AsInteger := StrToIntDef(motDesICMSToStr(ICMS.motDesICMS), 0);
        // FCP
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency := ICMS.vBCFCP;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ALIQ.AsCurrency := ICMS.pFCP;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency := ICMS.vFCP;
        // Credito ICMS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_ALIQ.AsCurrency := ICMS.pCredSN;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_VALOR.AsCurrency := ICMS.vCredICMSSN;
        // ICMS ST
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency := ICMS.vBCST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency := ICMS.vICMSST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_ALIQ.AsCurrency := ICMS.pICMSST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RED.AsCurrency := ICMS.pRedBCST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ST_MVA.AsCurrency := ICMS.pMVAST;
        // FCP ST
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency := ICMS.vBCFCPST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_ALIQ.AsCurrency := ICMS.pFCPST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency := ICMS.vFCPST;

        // ST Retido - Grupo Repasse
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_BC.AsCurrency := ICMS.vBCSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR.AsCurrency := ICMS.vICMSSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO.AsCurrency := ICMS.vICMSSubstituto;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_BC.AsCurrency := ICMS.vBCFCPSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_ALIQ.AsCurrency := ICMS.pFCPSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR.AsCurrency := ICMS.vFCPSTRet;
        // IPI
        // Transformar CST IPI de Sáida em Entrada
        if IPI.CST in [ipi49, ipi99] then
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString := '49'
        else if IPI.CST in [ipi50, ipi01, ipi02, ipi03, ipi04, ipi05, ipi51, ipi52, ipi53, ipi54, ipi55] then
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString := '0' + Copy(CSTIPIToStr(IPI.CST), 2, 1);

        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency := IPI.vIPI;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency := IPI.pIPI;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ENQ.AsString := IPI.cEnq;
        // PIS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_CST.AsString := CSTPISToStr(PIS.CST);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency := PIS.vBC;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency := PIS.vPIS;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_ALIQ.AsCurrency := PIS.pPIS;
        // COFINS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_CST.AsString := CSTCOFINSToStr(COFINS.CST);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency := COFINS.vBC;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency := COFINS.vCOFINS;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_ALIQ.AsCurrency := COFINS.pCOFINS;
      end;             

      // Veiculo - Se chassi for diferente de vazio
      with (Prod.veicProd) do
      begin
        if (chassi <> EmptyStr) then
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString := 'V';
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.Asinteger := tpVeic;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CHASSI.AsString := chassi;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_SERIE.AsString := nSerie;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_OPERACAO.AsString := tpOPToStr(tpOP);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COND_CHASSI.AsString := iif(VIN <> EmptyStr, VIN, 'N');
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_MONTADORA.AsString := cCor;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DESCRICAO.AsString := xCor;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_POTENCIA.AsString := pot;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CILINDRADA.AsString := Cilin;
          // verificar se Peso Liquido é um currency
          if (pesoL <> EmptyStr) and (UpperCase(pesoL) <> 'NAN') then
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_LIQ.AsCurrency := StrToCurrDef(pesoL, 0);
          // verificar se Peso Bruto é um currency
          if (pesoB <> EmptyStr) and (UpperCase(pesoB) <> 'NAN') then
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO.AsCurrency := StrToCurrDef(pesoB, 0);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_COMB.AsString := tpComb;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_NUMERO_MOTOR.AsString := nMotor;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CMT.AsCurrency := StrToCurrDef(CMT, 0);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS.AsString := dist;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_MOD.AsInteger := anoMod;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_FAB.AsInteger := anoFab;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_PINTURA.AsInteger := StrToIntDef(tpPint, 0);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.AsInteger := tpVeic;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ESPECIE.AsInteger := espVeic;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CONDICAO.AsString := condVeicToStr(condVeic);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_MARCA_MODELO.AsString := cMod;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DENATRAN.AsString := Copy(cCorDENATRAN, 01, 02);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_LOTACAO.AsInteger := lota;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_RESTRICAO.AsInteger := tpRest;
        end;
      end;
      vProdutoId := 0;
      // Primeiro busca o produto equivalente passando tb a UN do XML
      if TGlobal.GetInstance.EmpnVinculaCodigo <> 'N' then
      begin
        if (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0) then
        begin
          vProdXML := UClassProduto.RetornarProdutoEquivalente(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger,
                                                               DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString,
                                                               DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString,
                                                               DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida,
                                                               DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsString);
          if (vProdXML.PxiProduto > 0) then
          begin
            vProdutoId := vProdXML.PxiProduto;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := vProdXML.PxiUN;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger := vProdXML.PxiVariacao;
          end
          else
          begin
            // Não encontrou busca o produto equivalente sem a UN do XML
            vProdXML := UClassProduto.RetornarProdutoEquivalente(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger,
                                                                 DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString,
                                                                 EmptyStr,
                                                                 DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida,
                                                                 DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsString);
            if (vProdXML.PxiProduto > 0) then
            begin
              vProdutoId := vProdXML.PxiProduto;
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.AsString := 'M';
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.AsFloat := 1;
            end
          end;
        end;
      end;
      // Buscar por codigo barras
      if TGlobal.GetInstance.EmpnVinculaCodigoBarras <> 'N' then
        if not(vProdutoId > 0) and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> 'SEM GTIN') then
        begin
          vProdutoId := UClassProduto.RetonarProdutoCodBarras(Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString)).PrdcProduto;
        end;

      // vincula descricao
      if TGlobal.GetInstance.EmpnVinculaDescricao <> 'N' then
      begin
        if not(vProdutoId > 0) then
        begin
          vProdutoId := UClassProduto.RetornarProdutoMesmaDescricao(TGlobal.GetInstance.EmpId,
            Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString), DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
        end;
      end;
      if (vProdutoId > 0) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := vProdutoId;
        vControleProduto := vProdutoId;
        UClassNotaFiscalRecebidaImportar.CarregarDadosProdutoXML('ID', pRetornarErro);
        // UClassNotaFiscalRecebidaImportar.CarregarConvUnXML(pRetornarErro);
      end;

      // Medicamento
      with (Prod.med) do
      begin
        if (Count > 0) then
        begin
          if not (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
             DMNotaFiscalRecebida.fdmtbXML_ITENS.edit;

          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_ANVISA.AsString := Items[0].cProdANVISA;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_MOTIVO_ISENCAO.AsString := Items[0].xMotivoIsencao;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PRECO_MAX_CONSUMIDOR.AsCurrency := Items[0].vPMC;
        end;
      end;

      // alimentar lotes RASTRO

      for j := 0 to Prod.rastro.count - 1 do
      begin
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.insert;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEnLote.AsString :=  Prod.rastro[j].nLote;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEqLote.AsCurrency :=  Prod.rastro[j].qLote;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEdFab.AsDateTime :=  Prod.rastro[j].dFab;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEdVal.AsDateTime :=  Prod.rastro[j].dVal;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTESeq.AsInteger :=    Prod.nItem;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEid_produto.AsInteger :=  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEdescricao_xml.AsString := Prod.xProd;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.post;
      end;


      // alimentar dados do chassi
      with (Prod.veicProd) do
      begin
        if not (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
           DMNotaFiscalRecebida.fdmtbXML_ITENS.edit;

        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_OPERACAO.AsString := VeiculosTipoOperStr(tpOP);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CHASSI.AsString := chassi;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_MONTADORA.AsString := cCor;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DESCRICAO.AsString := xCor;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_POTENCIA.AsCurrency := StrToCurrDef(pot, 0);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CILINDRADA.AsString := Cilin;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_LIQ.AsCurrency := StrToCurrDef(StringReplace(pesoL, '.', ',', []), 0);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO.AsCurrency := StrToCurrDef(StringReplace(pesoB, '.', ',', []), 0);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_SERIE.AsString := nSerie;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_COMB.AsString := tpComb;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_NUMERO_MOTOR.AsString := nMotor;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CMT.AsCurrency := StrToCurrDef(StringReplace(CMT, '.', ',', []), 0);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS.AsString := dist;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_MOD.AsInteger := anoMod;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_FAB.AsInteger := anoFab;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_PINTURA.AsString := tpPint;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.AsInteger := tpVeic;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ESPECIE.AsInteger := espVeic;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CONDICAO.AsString := condVeicToStr(condVeic);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_MARCA_MODELO.AsString := cMod;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DENATRAN.AsString := cCorDENATRAN;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_LOTACAO.AsInteger := lota;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_RESTRICAO.AsInteger := tpRest;

        if (chassi <> '') then
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.insert;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEnLote.AsString :=  chassi;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEqLote.AsCurrency :=  1;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEvAnoFab.AsInteger := anoFab;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEvAnoMod.AsInteger := anoMod;;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTESeq.AsInteger := Prod.nItem;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEid_produto.AsInteger :=  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEpTipoProduto.AsString :=  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEdescricao_xml.AsString := Prod.xProd;
          DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.post;
        end;
      end;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
    end;
  end;
end;

procedure CarregarFinanceiro();
var
  i: integer;
begin
  for i := 0 to DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Cobr.Dup.Count - 1 do
  begin
    DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Insert;
    with DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Cobr.Dup[i] do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_DUP.AsString := Copy(nDup, 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VENCIMENTO.AsDateTime := dVenc;
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VALOR.AsCurrency := vDup;
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Post;
    end;
  end;
end;

procedure ImportarCabecalhoXML();
var
  objFornecedor: TPessoa;
begin
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_SERIE.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NUMERO.AsInteger;
  if DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger = 57 then
   DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_SAIDA.AsDateTime
  else
   DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_EMISSAO.AsDateTime;

  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_HR_SAIDA.AsDateTime;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString := TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\Importados\' +
                                                                                ExtractFileName(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString);
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_XML.AsString;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_FRETE.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_SEGURO.AsCurrency;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FRETE.AsCurrency;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CONTA_CREDITO.AsInteger;

  if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_DT_ENTRADA.AsString = 'E') then
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_EMISSAO.AsDateTime
  else
  if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_DT_ENTRADA.AsString = 'S') then
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_SAIDA.AsDateTime
  else
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := getDate;
end;

procedure SalvarRelacionamentos;
var
  vProdXML: TProdXMLImportado;
  vCodBarras: TProdutoCodBarras;
  vProdVariacao: TProdutoVariacao;
begin
  DMNotaFiscalRecebida.fdmtbXML_ITENS.First;
  while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do
  begin
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
    begin
      vProdXML := TProdXMLImportado.Create;
      try
        vProdXML.PxiProduto := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
        vProdXML.PxiEmitente := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger;
        vProdXML.PxiCodProdEmit := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString;
        vProdXML.PxiDescricaoEmit := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString;
        vProdXML.PxiUNEmit := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString;
        vProdXML.PxiUN := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;
        vProdXML.PxiFatorConversao := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.AsString;
        vProdXML.PxiQtdeConversao := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.AsFloat;
        vProdXML.PxiVariacao := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger;

        // Atualizar Tabela que Liga os Produtos dos Clientes/Fornecedores com os Produtos do sistema
        UClassProduto.AtualizarTabelaProdXMLImportado(vProdXML, TFDTransaction(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Transaction));
      finally
        FreeAndNil(vProdXML);
      end;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) and
        (Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString) <> 'SEM GTIN') then
      begin
        vCodBarras := UClassProduto.RetonarProdutoCodBarras(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString);
        try
          if not(vCodBarras.PrdcProduto > 0) then
          begin
            UClassProduto.IncluirCodigoBarrasProduto(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                                     DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString,
                                                     DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
          end;
        finally
          FreeAndNil(vCodBarras);
        end;
      end;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger > 0) then
      begin
        // preencher a referencia se ela estiver em branco com o codigo do fornecedor  09/10/2024 - lucas
        TProdutoVariacao.AtualizarReferenciaVariacao(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger,
                                                         DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString,
                                                         DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);


        if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) and
        (Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString) <> 'SEM GTIN') then
        begin

          vProdVariacao := TProdutoVariacao.RetornarDadosVariacao(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                                                  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger,
                                                                  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString);
          try
            if not(vProdVariacao.PrvProduto > 0) then
            begin
              TProdutoVariacao.IncluirCodigoBarrasVariacao(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger,
                                                           DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString,
                                                           DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
            end;
          finally
            FreeAndNil(vProdVariacao);
          end;
        end;
      end;
    end;

    DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
  end;
end;

procedure AtualizarNCMCEST;
var
  NCM, CEST: String;
  qry: TFDQuery;
begin
  try
      qry := TFDQuery.Create(DmNotaFiscalRecebida);
      qry.Connection := DMBase.fdconBase;
      qry.Transaction := DmNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;

      DMNotaFiscalRecebida.fdmtbXML_ITENS.First;
      while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do
      begin
        NCM := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
        CEST := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString;

        if DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString <> '' then
        begin
            if trim(NCM) <> '' then
            begin
                qry.sql.Clear;
                qry.sql.text := 'update tb_produto set PRD_NCM = ' + quotedstr(NCM) + ' where PRD_ID = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                qry.ExecSQL;

                qry.sql.Clear;
                qry.sql.text := 'update tb_produto_tributo set PRDT_CEST_NCM = ' + quotedstr(NCM) + ' where PRDT_PRODUTO = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                qry.ExecSQL;
            end;

            if trim(CEST) <> '' then
            begin
                qry.sql.Clear;
                qry.sql.text := 'update tb_produto_tributo set PRDT_CEST = ' + quotedstr(CEST) + ' where PRDT_PRODUTO = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                qry.ExecSQL;
            end;
        end;

        DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
      end;
  finally
    FreeAndNil(qry);
  end;
end;


procedure AtualizarCSTCSOSN;
var
  CST, CSOSN, ORIGEM: String;
  qry: TFDQuery;
  aliquotaicms: double;
begin
  try
      qry := TFDQuery.Create(DmNotaFiscalRecebida);
      qry.Connection := DMBase.fdconBase;
      qry.Transaction := DmNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;

      DMNotaFiscalRecebida.fdmtbXML_ITENS.First;
      while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do
      begin
        CSOSN := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CSOSN_XML.AsString;
        CST := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString;
        ORIGEM := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM_XML.AsString;

        if DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString <> '' then
        begin
            if trim(CSOSN) <> '' then
            begin
                if TGlobal.GetInstance.EmpCrtSN = 1 then
                begin
                  qry.sql.Clear;
                  qry.sql.text := 'update tb_produto_tributo set PRDT_ICMS_CSOSN = ' + quotedstr(CSOSN) + ' where PRDT_PRODUTO = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                  qry.ExecSQL;
                end
                else
                begin
                  Case StrToInt(CSOSN) of
                    101: CSOSN := '00';
                    102: CSOSN := '00';
                    103: CSOSN := '00';
                    201: CSOSN := '60';
                    202: CSOSN := '60';
                    203: CSOSN := '60';
                    300: CSOSN := '60';
                    400: CSOSN := '60';
                    500: CSOSN := '60';
                    900: CSOSN := '00';
                  end;

                  qry.sql.Clear;
                  qry.sql.text := 'update tb_produto_tributo set PRDT_ICMS_ORIGEM = ' + QUOTEDSTR(ORIGEM) + ',  PRDT_ICMS_CSOSN = ' + quotedstr(CSOSN) + ' where PRDT_PRODUTO = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                  qry.ExecSQL;
                end;
            end;

            if trim(CST) <> '' then
            begin
                if TGlobal.GetInstance.EmpCrtSN = 1 then
                begin
                  Case StrToInt(CST) of
                    0:   CST := '102';
                    10:  CST := '500';
                    20:  CST := '102';
                    30:  CST := '500';
                    40:  CST := '500';
                    41:  CST := '500';
                    50:  CST := '500';
                    51:  CST := '500';
                    60:  CST := '500';
                    70:  CST := '500';
                    90:  CST := '102';
                  end;

                  qry.sql.Clear;
                  qry.sql.text := 'update tb_produto_tributo set PRDT_ICMS_ORIGEM = ' + QUOTEDSTR(ORIGEM) + ', PRDT_ICMS_CSOSN = ' + quotedstr(CST) + ' where PRDT_PRODUTO = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                  qry.ExecSQL;
                end
                else
                begin
                  Case StrToInt(CST) of
                    0:   CST := '00';
                    10:  CST := '60';
                    20:  CST := '20';
                    30:  CST := '30';
                    40:  CST := '40';
                    41:  CST := '41';
                    50:  CST := '50';
                    51:  CST := '51';
                    60:  CST := '60';
                    70:  CST := '70';
                    90:  CST := '00';
                  end;

                  AliquotaIcms := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsFloat;

                  qry.sql.Clear;
                  qry.sql.text := 'update tb_produto_tributo set PRDT_ICMS_ORIGEM = ' + QUOTEDSTR(ORIGEM) + ', PRDT_ICMS_CST = ' + quotedstr(CST) + ' where PRDT_PRODUTO = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                  qry.ExecSQL;

                  if Cst = '00' then
                  begin
                    qry.sql.Clear;
                    qry.sql.text := 'update tb_produto_tributo set PRDT_ICMS_ALIQ = ' + Stringreplace(FloatToStr(AliquotaIcms), ',', '.', []) + ' where PRDT_PRODUTO = '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString;
                    qry.ExecSQL;
                  end;
                end;
            end;
        end;

        DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
      end;
  finally
    FreeAndNil(qry);
  end;
end;

procedure ImportarItensXML(pParametroAbertura: TParametro);
var
  vProduto: TProduto;
  vNatOp: TNaturezaOperacao;
  vNatOpCFOP: TNatOpCFOP;
  vProdXML: TProdXMLImportado;
  vCodBarras: TProdutoCodBarras;
  vProdVariacao: TProdutoVariacao;
  vQtdeProporcao: Currency;
  vContItem, i: Integer;
  vCalcDiferenca: Array [1..39] of Currency;
label
  IncluirVariacao;
begin
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Active) then
    TNotaFiscalRecebidaItem.AbrirQueryItem(pParametroAbertura);

  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbXML_ITENS.First;

  while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do
  begin
    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0)) then
    begin
      //Limpo as variaveis
      for i := 1 to 39 do
      begin
        vCalcDiferenca[i] := 0;
      end;

      //varro pra pegar a quantidade digita na variação e uso para proporção do imposto
      if (DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) then
      begin
        // Filtro a variação para saber quais foram usadas
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filtered := false;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filter := 'VAR_SEQ = ' +  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString + ' and ' +
                                                               'VAR_QTDE > 0';
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filtered := True;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.first;
      end;
    end;

    vContItem := 0;

    //Uso goto para repetir o item e só trocar a variação
    IncluirVariacao:

    if (DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') then
    begin
      if ((DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) and
         (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
         (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vQtdeProporcao := TGlobal.GetInstance.Arredondar((DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency * 100) /
                                                     DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat, 6);
        vContItem := vContItem + 1;
      end
      else
        vQtdeProporcao := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsCurrency;
    end
    else
    if ((DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vQtdeProporcao := TGlobal.GetInstance.Arredondar((DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency * 100) /
                                                          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat, 6);
      vContItem := vContItem + 1;
    end
    else
      vQtdeProporcao := 0;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Insert;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger := TNotaFiscalRecebidaItem.SequencialNotaFiscalItem(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.AsString;

    //Aqui pego a quantidade que vai pra nota agora depois da conversão
    if (DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') then
    begin
      if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat
      else
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat;
    end
    else
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.AsFloat;


    if ((DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsFloat
    else
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat;

     //Aqui levo em consideração se vai converter a unidade
     //Preciso dela pra fazer o calculo do preço unitário Adriano 02/01/2021
     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency := IfThen(not(DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S'),
                                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency,
                                                                                              TGlobal.GetInstance.Arredondar(((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency *
                                                                                                                               DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency) /
                                                                                                                               DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat),6));
     //Se não for grade eu zero a proporção daqui pra frente
     if (DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') and
        not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G')
     then
       vQtdeProporcao := 0;

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency,
                                                                              TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency * vQtdeProporcao) / 100,2));

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency,
                                                                              TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency * vQtdeProporcao) / 100,2));

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency,
                                                                              TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency * vQtdeProporcao) / 100,2));

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency,
                                                                              TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency * vQtdeProporcao) / 100,2));

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString;
     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP_XML.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP_XML.AsString;
     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString;
     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency *
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency;

     if (DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') then
     begin
       DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := IfThen(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G',
                                                                                             (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency *
                                                                                              DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency),
                                                                                             (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency *
                                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsCurrency));
     end;

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString;
     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BENEF.AsString;

     DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString;

     if (TGlobal.GetInstance.EmpCrtSN = 1) then
       DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString
     else
       DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString;


    // ICMMS Retido - Grupo Repasse ---------------------------------------------------------------------------------------------------------------------------------------------
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency > 0) and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency > 0)
    then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[1] := (vCalcDiferenca[1] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency - vCalcDiferenca[1]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency - vCalcDiferenca[1]));
      end;
    end
    else
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[1] := (vCalcDiferenca[1] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO.AsCurrency - vCalcDiferenca[1]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO.AsCurrency - vCalcDiferenca[1]));
      end;
    end;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency > 0) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[2] := (vCalcDiferenca[2] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency - vCalcDiferenca[2]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency - vCalcDiferenca[2]));
      end;
    end
    else
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_BC.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[2] := (vCalcDiferenca[2] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_BC.AsCurrency - vCalcDiferenca[2]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_BC.AsCurrency - vCalcDiferenca[2]));
      end;
    end;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency > 0) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[3] := (vCalcDiferenca[3] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency - vCalcDiferenca[3]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency - vCalcDiferenca[3]));
      end;
    end
    else
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[3] := (vCalcDiferenca[3] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR.AsCurrency - vCalcDiferenca[3]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR.AsCurrency - vCalcDiferenca[3]));
      end;
    end;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency > 0) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[4] := (vCalcDiferenca[4] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency - vCalcDiferenca[4]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency - vCalcDiferenca[4]));
      end;
    end
    else
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_BC.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[4] := (vCalcDiferenca[4] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_BC.AsCurrency - vCalcDiferenca[4]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_BC.AsCurrency - vCalcDiferenca[4]));
      end;
    end;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_ALIQ.AsCurrency > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_ALIQ.AsCurrency
    else
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_ALIQ.AsCurrency;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency > 0) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[5] := (vCalcDiferenca[5] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency - vCalcDiferenca[5]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency - vCalcDiferenca[5]));
      end;
    end
    else
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[5] := (vCalcDiferenca[5] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR.AsCurrency - vCalcDiferenca[5]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR.AsCurrency - vCalcDiferenca[5]));
      end;
    end;

    if ((TGlobal.GetInstance.EmpCrtSN = 1) and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '500')) or
      ((TGlobal.GetInstance.EmpCrtSN <> 1) and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '60')) then
    begin
      // ST -------------------------------------------------------------------------------------------------------------------------------------------
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := 0;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := 0;
      // FCP ST ---------------------------------------------------------------------------------------------------------------------------------------------
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency := 0;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency := 0;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := 0;

      // Jogar os valores de ST em outras despesas
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency * vQtdeProporcao) / 100,2)) +
                                                                                    IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2)) +
                                                                                    IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[6] := (vCalcDiferenca[6] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not(((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency +
                                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency +
                                                                                              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency) - vCalcDiferenca[6]) = 0))
        then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency := ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency +
                                                                                          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency +
                                                                                          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency) +
                                                                                         (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency - vCalcDiferenca[6]));
      end;
    end
    else
    begin
      // ST -------------------------------------------------------------------------------------------------------------------------------------------
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[6] := (vCalcDiferenca[6] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency - vCalcDiferenca[6]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency - vCalcDiferenca[6]));
      end;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[7] := (vCalcDiferenca[7] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency - vCalcDiferenca[7]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency - vCalcDiferenca[7]));
      end;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ST_MVA.AsCurrency;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_ALIQ.AsCurrency;

      // FCP ST ---------------------------------------------------------------------------------------------------------------------------------------------
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[8] := (vCalcDiferenca[8] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency - vCalcDiferenca[8]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency - vCalcDiferenca[8]));
      end;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_ALIQ.AsCurrency;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[9] := (vCalcDiferenca[9] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency - vCalcDiferenca[9]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency - vCalcDiferenca[9]));
      end;
    end;

    // ICMS --------------------------------------------------------------------------------------------------------------------------------------
    if (TGlobal.GetInstance.EmpCrt <> 1) and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString <> '900') then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency,
                                                                                    TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[10] := (vCalcDiferenca[10] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency - vCalcDiferenca[10]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency - vCalcDiferenca[10]));
      end;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_RED_BC.AsCurrency;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                       DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency,
                                                                                       TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[11] := (vCalcDiferenca[11] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency - vCalcDiferenca[11]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency - vCalcDiferenca[11]));
      end;


      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[12] := (vCalcDiferenca[12] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency - vCalcDiferenca[12]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency - vCalcDiferenca[12]));
      end;


      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_MOT_DESON.AsCurrency;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[13] := (vCalcDiferenca[13] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency - vCalcDiferenca[13]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency - vCalcDiferenca[13]));
      end;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ALIQ.AsCurrency;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

      if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
      then
      begin
        vCalcDiferenca[14] := (vCalcDiferenca[14] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency);

        //Verifico se tem diferença na variavel acumulada
        if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency - vCalcDiferenca[14]) = 0)) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency +
                                                                                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency - vCalcDiferenca[14]));
      end;
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[15] := (vCalcDiferenca[15] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_VALOR.AsCurrency - vCalcDiferenca[15]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_VALOR.AsCurrency - vCalcDiferenca[15]));
    end;

    // PIS --------------------------------------------------------------------------------------------------------------------------------------------------
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_CST.AsString;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[16] := (vCalcDiferenca[16] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency - vCalcDiferenca[16]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency - vCalcDiferenca[16]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[17] := (vCalcDiferenca[17] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency - vCalcDiferenca[17]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency - vCalcDiferenca[17]));
    end;

    // COFINS --------------------------------------------------------------------------------------------------------------------------------------------------
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_CST.AsString;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency * vQtdeProporcao) / 100, 2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[18] := (vCalcDiferenca[18] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency - vCalcDiferenca[18]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency - vCalcDiferenca[18]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency * vQtdeProporcao) / 100, 2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[19] := (vCalcDiferenca[19] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency - vCalcDiferenca[19]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency - vCalcDiferenca[19]));
    end;

    // IPI ------------------------------------------------------------------------------------------------------------------------------------------------------
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ENQ.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ENQ.AsString;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[20] := (vCalcDiferenca[20] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency - vCalcDiferenca[20]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency - vCalcDiferenca[20]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency;

    // salvando aliquotas originais se precisar fazer devolução
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_OUTRAS_DESP_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[21] := (vCalcDiferenca[21] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_OUTRAS_DESP_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency - vCalcDiferenca[21]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_OUTRAS_DESP_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_OUTRAS_DESP_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency - vCalcDiferenca[21]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCONTO_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[22] := (vCalcDiferenca[22] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCONTO_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency - vCalcDiferenca[22]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCONTO_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCONTO_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency - vCalcDiferenca[22]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FRETE_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[23] := (vCalcDiferenca[23] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FRETE_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency - vCalcDiferenca[23]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FRETE_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FRETE_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency - vCalcDiferenca[23]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEGURO_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[24] := (vCalcDiferenca[24] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEGURO_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency - vCalcDiferenca[24]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEGURO_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEGURO_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency - vCalcDiferenca[24]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_ORGI.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[25] := (vCalcDiferenca[25] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_ORGI.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency - vCalcDiferenca[25]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_ORGI.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_ORGI.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency - vCalcDiferenca[25]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[26] := (vCalcDiferenca[26] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency - vCalcDiferenca[26]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency - vCalcDiferenca[26]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_RED_BC.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[27] := (vCalcDiferenca[27] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency - vCalcDiferenca[27]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency - vCalcDiferenca[27]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[28] := (vCalcDiferenca[28] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency - vCalcDiferenca[28]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_BC.AsCurrency - vCalcDiferenca[28]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[29] := (vCalcDiferenca[29] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency - vCalcDiferenca[29]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_VALOR.AsCurrency - vCalcDiferenca[29]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[30] := (vCalcDiferenca[30] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency - vCalcDiferenca[30]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency - vCalcDiferenca[30]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[31] := (vCalcDiferenca[31] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency - vCalcDiferenca[31]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency - vCalcDiferenca[31]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_BC_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[32] := (vCalcDiferenca[32] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_BC_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency - vCalcDiferenca[32]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_BC_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_BC_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency - vCalcDiferenca[32]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_ALIQ_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_VALOR_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[33] := (vCalcDiferenca[33] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_VALOR_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency - vCalcDiferenca[33]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_VALOR_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_VALOR_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency - vCalcDiferenca[33]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_RED_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RED.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_MVA_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ST_MVA.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[34] := (vCalcDiferenca[34] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency - vCalcDiferenca[34]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency - vCalcDiferenca[34]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[35] := (vCalcDiferenca[35] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency - vCalcDiferenca[35]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency - vCalcDiferenca[35]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_BC_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[36] := (vCalcDiferenca[36] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_BC_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency - vCalcDiferenca[36]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_BC_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_BC_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency - vCalcDiferenca[36]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_ALIQ_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_VALOR_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[37] := (vCalcDiferenca[37] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_VALOR_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency - vCalcDiferenca[37]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_VALOR_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_COFINS_VALOR_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency - vCalcDiferenca[37]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_BC.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_BC.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[38] := (vCalcDiferenca[38] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_BC.AsCurrency - vCalcDiferenca[38]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_BC.AsCurrency - vCalcDiferenca[38]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ_ORIG.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR_ORIG.AsCurrency := IfThen(vQtdeProporcao = 0,
                                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency,
                                                                                   TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency * vQtdeProporcao) / 100,2));

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      vCalcDiferenca[39] := (vCalcDiferenca[39] + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR_ORIG.AsCurrency);

      //Verifico se tem diferença na variavel acumulada
      if ((vContItem =  DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount) and not((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency - vCalcDiferenca[39]) = 0)) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR_ORIG.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR_ORIG.AsCurrency +
                                                                                     (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency - vCalcDiferenca[39]));
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CST_ORIG.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CSOSN_ORIG.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CSOSN_XML.AsString;

    //Pego a variação Adriano 11/07/2024
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VARIACAO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger;

    // Total do ITEM = Total Item xml - Desc Item XML + Out Despezas Item XML + Valor ICMS ST item XML
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency
                                                                              - DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency
                                                                              - iif(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON_TOTAL.AsString = 'S',
                                                                                    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_DESON.AsCurrency, 0)
                                                                              + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency
                                                                              + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency
                                                                              + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency
                                                                              + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency
                                                                              + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency
                                                                              + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency);

    if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') and
        (DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsFloat > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0))
    then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VARIACAO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_VARIACAO.AsInteger;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat := DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsFloat;

     if (DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') then
       DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency *
                                                                                      DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency
     else
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency *
                                                                                     DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency);


      // Total do ITEM = Total Item xml - Desc Item XML + Out Despezas Item XML + Valor ICMS ST item XML
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                  - DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCONTO_ORIG.AsCurrency
                                                                                  - iif(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON_TOTAL.AsString = 'S',
                                                                                    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency, 0)
                                                                                  + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_OUTRAS_DESP_ORIG.AsCurrency
                                                                                  + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FRETE_ORIG.AsCurrency
                                                                                  + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEGURO_ORIG.AsCurrency
                                                                                  + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ST_VALOR_ORIG.AsCurrency
                                                                                  + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR_ORIG.AsCurrency
                                                                                  + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR_ORIG.AsCurrency);
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Post;

    // incluir lotes se tiver

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MOV_ESTOQUE.AsString = 'S') then
      begin
        DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.filtered := false;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.filter := 'seq = ' +  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.asstring;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.filtered := true;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.first;

        while not DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.eof do
        begin
          SalvarLoteItem;
          DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.next;
        end;

        DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.filtered := false;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.filter := '';
      end;


    //Varro a tabela para repetir o item mudando a variação
    if ((DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) and
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G'))
    then
//    if (DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) then
    begin
      repeat
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.next;

        if not(DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.eof) then
          goto IncluirVariacao;

      until (DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.eof = True);

      DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filtered := false;
      DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filter := '';
    end;

    vProdXML := TProdXMLImportado.Create;
    try
      vProdXML.PxiProduto := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
      vProdXML.PxiEmitente := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger;
      vProdXML.PxiCodProdEmit := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString;
      vProdXML.PxiDescricaoEmit := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString;
      vProdXML.PxiUNEmit := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString;
      vProdXML.PxiUN := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;
      vProdXML.PxiFatorConversao := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.AsString;
      vProdXML.PxiQtdeConversao := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.AsFloat;
      vProdXML.PxiVariacao := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger;
      // Atualizar Tabela que Liga os Produtos dos Clientes/Fornecedores com os Produtos do sistema
      UClassProduto.AtualizarTabelaProdXMLImportado(vProdXML, TFDTransaction(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Transaction));
    finally
      FreeAndNil(vProdXML);
    end;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) and
        (Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString) <> 'SEM GTIN') then
    begin
      vCodBarras := UClassProduto.RetonarProdutoCodBarras(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString);
      try
        if not(vCodBarras.PrdcProduto > 0) then
        begin
          UClassProduto.IncluirCodigoBarrasProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger,
                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString,
                                                   DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
        end;
      finally
        FreeAndNil(vCodBarras);
      end;

      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VARIACAO.AsInteger > 0) then
      begin
        vProdVariacao := TProdutoVariacao.RetornarDadosVariacao(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger,
                                                                DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VARIACAO.AsInteger,
                                                                DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString);
        try
          if not(vProdVariacao.PrvProduto > 0) then
          begin
            TProdutoVariacao.IncluirCodigoBarrasVariacao(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VARIACAO.AsInteger,
                                                         DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString,
                                                         DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
          end;
        finally
          FreeAndNil(vProdVariacao);
        end;
      end;
    end;

    //Limpo o filtro para pegar o proximo produto
    if not(DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) then
      DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filtered := False;

    DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
  end;

end;

procedure SalvarLoteItem;
var
  vLoteMov: TLoteMov;
  vAberturaLote: TParametro;
  vProduto: Tproduto;
begin
  vLoteMov := TLoteMov.Create;
  vLoteMov.LmovLote := 0;
  vLoteMov.LmovSequencia := 0;
  vLoteMov.LmovEmpresa := TGlobal.GetInstance.EmpId;
  vLoteMov.LmovTipo := 'ENT';
  vLoteMov.LmovDtMovimento := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
  vLoteMov.LmovUn := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
  vLoteMov.LmovFatorConversao := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString;
  vLoteMov.LmovQtdeConversao := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat;
  vLoteMov.LmovQuantidade := DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTEqLote.AsFloat;
  vLoteMov.LmovQtdeLancado := 0;
  vLoteMov.LmovQtdeTotal := DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTEqLote.AsFloat;
  vLoteMov.LmovQtdeEstoque := 0;
  vLoteMov.LmovOrigem := 'NF.REC';
  vLoteMov.LmovIdOrigem := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  vLoteMov.LmovOrigemItem := 0;
  vLoteMov.LmovDtLancamento := getNow;
  vLoteMov.LmovUsuario := TGlobal.GetInstance.UsuId;
  vLoteMov.LmovHistorico := 'ENTRADA LOTE REF A NOTA FISCAL RECEBIDA: '+ DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
  vLoteMov.LmovPessoa := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
  vLoteMov.Lote := TLote.Create;
  vLoteMov.Lote.LotId := 0;
  vLoteMov.Lote.LotEmpresa := TGlobal.GetInstance.EmpId;
  vLoteMov.Lote.LotProduto := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
  vLoteMov.Lote.LotFornecedor := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
  vLoteMov.Lote.LotOrigem := 'NF.REC';
  vLoteMov.Lote.LotIdOrigem := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  vLoteMov.Lote.LotUsuario := TGlobal.GetInstance.UsuId;
  vLoteMov.Lote.LotTipoProduto := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString;

  if DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTEdFab.AsDateTime > 0  then
    vLoteMov.Lote.LotDtLancamento := DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTEdFab.AsDateTime
  else
    vLoteMov.Lote.LotDtLancamento := getNow;

  vLoteMov.Lote.LotStatus := 'A';
  vLoteMov.Lote.LotQtdeEstoque := 0;
  vLoteMov.Lote.LotLote := DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTEnLote.AsSTRING;
  vLoteMov.Lote.LotValidade := DmNotaFiscalRecebida.fdmtbXML_ITENS_LOTEdVal.AsFloat;

  try
    vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
    if vProduto.prdQuarentena = 'S' then
       vLoteMov.Lote.LotQuarentenaAte := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime + vProduto.prdQuarentenaDias;
  finally
    FreeAndNil(vProduto);
  end;

  vLoteMov.Lote.LotChassi := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CHASSI.AsString;
  vLoteMov.Lote.LotStatusChassi := 'D';
  vLoteMov.Lote.LotCondChassi := 'N';
  vLoteMov.Lote.LotCorMontadora := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_MONTADORA.AsString;
  vLoteMov.Lote.LotCorDescricao := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DESCRICAO.AsString;
  vLoteMov.Lote.LotCorDetran := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DENATRAN.AsString;
  vLoteMov.Lote.LotTipoPintura := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_PINTURA.AsString;
  vLoteMov.Lote.LotSerieChassi := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_SERIE.AsString;
  vLoteMov.Lote.LotNumeroMotor := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_NUMERO_MOTOR.AsString;
  vLoteMov.Lote.LotAnoFab := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_FAB.AsInteger;
  vLoteMov.Lote.LotAnoMod := DmNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_MOD.AsInteger;

  try
    UclassProdutoLote.AdicionarLoteProduto(vLoteMov, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
  finally
    FreeAndNil(vLoteMov);
  end;
end;

procedure ImportarDuplicatasXML();
var
  objPagamento: TPagamento;
  vNatOp: TNaturezaOperacao;
  vPessoa: TPessoa;
begin
  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.First;
  while not(DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Eof) do
  begin
    objPagamento := TPagamento.Create;
    try
      objPagamento.PagTipo := 'DP';
      objPagamento.PagStatus := 'AB';
      objPagamento.PagPessoa := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
      objPagamento.PagDtEmissao := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
      objPagamento.PagDtVencimento := DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VENCIMENTO.AsDateTime;
      objPagamento.PagDtLancamento := getNow();
      objPagamento.PagDocumento := DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_DUP.AsString;
      objPagamento.PagParcela := DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.RecNo;
      objPagamento.PagNrParcela := DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.RecordCount;
      objPagamento.PagValor := DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VALOR.AsCurrency;
      objPagamento.PagAberto := 'S';
      objPagamento.PagSistema := 'S';
      objPagamento.PagUsuario := TGlobal.GetInstance.UsuId;
      objPagamento.PagOrigem := 'NF.REC';
      objPagamento.PagIdOrigem := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      objPagamento.PagObservacao := 'INCLUSÃO DO PAGAMENTO PELA IMP. DO XML NOTA FISCAL NÙMERO:' +
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
        objPagamento.PagContaDebito := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0) then
        objPagamento.PagContaDebito := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger;

      // primeiro pessoasegundo da natureza depois conta debito
      objPagamento.PagPlanoContas := 0;
      vPessoa := UClassPessoa.RetornarDadosPessoa(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger);
      try
        if (vPessoa.PesContaDespesas > 0) then
          objPagamento.PagPlanoContas := vPessoa.PesContaDespesas;
      finally
        FreeAndNil(vPessoa);
      end;
      vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
      try
        if (vNatOp.NopEspecieMoedaEnt > 0) then
          objPagamento.PagEspecieMoeda := vNatOp.NopEspecieMoedaEnt;
        if (objPagamento.PagPlanoContas = 0) and(vNatOp.NopPlanoContas > 0) then
          objPagamento.PagPlanoContas := vNatOp.NopPlanoContas;
      finally
        FreeAndNil(vNatOp);
      end;
      if (objPagamento.PagPlanoContas = 0) and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
        objPagamento.PagPlanoContas := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;

      UClassPagamento.IncluirPagamento(objPagamento, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
    finally
      FreeAndNil(objPagamento);
    end;
    DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Next;
  end;
end;

procedure LimparDadosXML;
begin
  DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Clear;
  DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Clear;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Open;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Open;
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Open;
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.Open;
  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.Open;
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.Open;
  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.Open;
  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbXML_ITENS.Open;
  DMNotaFiscalRecebida.fdmtbXML_ITENS.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Open;
  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.open;
  DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTE.EmptyDataSet;
  DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Open;
  DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.EmptyDataSet;
end;

procedure CarregarDadosProdutoXML(pCampo: string = 'ID'; pRetornarErro: Boolean = True);
var
  vProduto: TProduto;
  vNatOp: TNaturezaOperacao;
  vNatOpCFOP: TNatOpCFOP;
  vProdutoComb: TProdutoComb;
begin
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.Clear;
  DMNotaFiscalRecebida.fdmtbXML_ITENSPRD_REFERENCIA.clear;
  if (pCampo = 'CODIGO') and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString = EmptyStr) then
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
    Exit;
  end
  else if (pCampo = 'ID') and not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
  begin
    Exit;
  end;
  if (pCampo = 'CODIGO') then
  begin
       vProduto := UClassProduto.RetornarDadosProduto(0, DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString) ;
       if (vProduto.PrdID = 0) then
          vProduto := UClassProduto.RetornarDadosProduto(0, '', 0, 0, true, DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString);
  end
  else
    vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger);

  try
    if (vProduto.PrdID = 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSPRD_REFERENCIA.clear;
      if (pRetornarErro) then
        raise Exception.Create('Produto informado não cadastrado')
      else
        Exit;
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSPRD_REFERENCIA.clear;
      if (pRetornarErro) then
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.')
      else
        Exit;
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := vProduto.PrdID;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString := vProduto.PrdCodigo;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_BARRAS.AsString := vProduto.PrdCodBarras;

      DMNotaFiscalRecebida.fdmtbXML_ITENSPRD_ID.AsInteger := vProduto.PrdID;
      DMNotaFiscalRecebida.fdmtbXML_ITENSPRD_COD_BARRAS.AsString := vProduto.PrdCodBarras;
      DMNotaFiscalRecebida.fdmtbXML_ITENSPRD_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMNotaFiscalRecebida.fdmtbXML_ITENSPRD_REFERENCIA.AsString := vProduto.PrdReferencia;

      if TGlobal.GetInstance.EmpnAtualizaNcmCest = 'N' then
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString := vProduto.PrdNCM;

      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM_ATUAL.AsString := vProduto.PrdNCM;

      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_INCLUSAO_MASSA.AsString := vProduto.PrdInclusaoMassa;

      if (vControleProduto <> DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger) then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.Clear;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString = EmptyStr) then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := vProduto.PrdUNVenda;

      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UNID_ORIGINAL.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;

      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString := vProduto.PrdProdTributo.PrdtIcmsOrigem;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_CST_PIS.AsString := vProduto.PrdProdTributo.PrdtPisCstEntrada;
      vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger);
      try
        vNatOpCFOP := UClassNaturezaOperacao.RetornarNatCFOP(vNatOp,
                                                       vProduto.PrdProdTributo.PrdtIcmsOrigem,
                                                       vProduto.PrdProdTributo.PrdtIcmsCst,
                                                       vProduto.PrdProdTributo.PrdtIcmsCsosn,
                                                       vProduto.PrdProdTributo.PrdtTipoProduto,
                                                       DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := vNatOpCFOP.NopcCfopUtilizar;
        if (TGlobal.GetInstance.EmpCrtSN = 1) then
        begin
          if TGlobal.getInstance.EmpnManterDadosXMLProd <> 'S' then
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString := vProduto.PrdProdTributo.PrdtIcmsCsosn;
            if (vNatOpCFOP.NopcCsosnSubs <> EmptyStr) then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString := vNatOpCFOP.NopcCsosnSubs;
          end;
        end
        else
        begin
          if TGlobal.getInstance.EmpnManterDadosXMLProd <> 'S' then
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := vProduto.PrdProdTributo.PrdtIcmsCst;
            if (vNatOpCFOP.NopcCstSubs <> EmptyStr) then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := vNatOpCFOP.NopcCstSubs;
          end;
        end;
      finally
        FreeAndNil(vNatOp);
      end;
      // Se produto for do tipo Gás / Combustivel
      if (vProduto.PrdTipoProduto = 'C') then
      begin
        vProdutoComb := TProdutoComb.RetonarProdutoCombustivel(vProduto.PrdID);
        try
          if (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString <> TGlobal.GetInstance.EstSigla) then
          begin
            if (Trim(vProdutoComb.PrdcCFOPInterEnt) <> EmptyStr) then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := Trim(vProdutoComb.PrdcCFOPInterEnt);
          end
          else if (Trim(vProdutoComb.PrdcCFOPEnt) <> EmptyStr) then
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := Trim(vProdutoComb.PrdcCFOPEnt);
        finally
          FreeAndNil(vProdutoComb);
        end;
      end;
      UClassNotaFiscalRecebidaImportar.CarregarConvUnXML(pRetornarErro);
      UClassNotaFiscalRecebidaImportar.CarregarDadosVariacao();

    end;
  finally
    FreeAndNil(vProduto);
  end;
  if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure CarregarConvUnXML(pRetornarErro: Boolean = True);
var
  vProdutoUnidade: TProdutoUnidade;
begin
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ_UN_CONV.Clear;
  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.Clear;
  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.Clear;
  if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString = EmptyStr) then
    Exit;
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.Clear;
    if (pRetornarErro) then
      raise Exception.Create('Antes de escolher Unidade é necessario informar o Produto.')
    else
      Exit;
  end;
  vProdutoUnidade := UClassProduto.RetornarDadosProdutoUnidade(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
    UPPERCASE(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString), 'C');
  try
    if (vProdutoUnidade.PrduUtilizarCompra = 'N') then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.Clear;
      if (pRetornarErro) then
        raise Exception.Create('Unidade não utilizada para compra - Verifique!')
      else
        Exit;
    end;
    if not(vProdutoUnidade.PrduProduto > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.Clear;
      if (pRetornarErro) then
        raise Exception.Create('Unidade utilizada não pertence ao produto informado - Verifique!')
      else
        Exit;
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := UPPERCASE(vProdutoUnidade.PrduUnidade);
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ_UN_CONV.AsInteger := vProdutoUnidade.PrduSequencia;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.AsString := vProdutoUnidade.PrduFatorConversao;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.AsFloat := vProdutoUnidade.PrduQuantidade;
    // Se fator de conversão for Multiplicar
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.AsString = 'M') then
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat :=
        (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat * DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.AsString = 'D') then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat :=
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat / DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.AsFloat)
      else
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat);
    // Garantir quantidade a baixar no estoque
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat > 0) then
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat);

     DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO_CONV.asFloat := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsFloat / DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat;
  finally
    FreeAndNil(vProdutoUnidade);
  end;
  if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure ListarXmlsImportacao();
var
  SR: TSearchRec;
  i: integer;
begin
  DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Clear;
  DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Clear;
  i := FindFirst(TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\*.XML', faAnyFile, SR);
  while i = 0 do
  begin
    if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + SR.Name)) then
    begin
      if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
      begin
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Insert;
        with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
        begin
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString := TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + SR.Name;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_MODELO.AsInteger := Ide.modelo;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_SERIE.AsInteger := Ide.serie;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger := Ide.nNF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CHAVE_ACESSO.AsString := procNFe.chNFe;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_DT_SAIDA.AsDateTime := Ide.dSaiEnt;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_NOME.AsString := Emit.xNome;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CIDADE.AsString := Emit.EnderEmit.xMun;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_UF.AsString := Emit.EnderEmit.UF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.AsString := Emit.CNPJCPF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_VALOR_TOTAL.AsCurrency := Total.ICMSTot.vNF;
        end;
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Post;
      end;
    end
    else if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + SR.Name)) then
    begin
      if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
      begin
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Insert;
        with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe) do
        begin
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString := TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + SR.Name;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_MODELO.AsInteger := Ide.modelo;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_SERIE.AsInteger := Ide.serie;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger := Ide.nCT;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CHAVE_ACESSO.AsString := procCTe.chCTe;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_DT_SAIDA.AsDateTime := Ide.dhEmi;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_NOME.AsString := Emit.xNome;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CIDADE.AsString := Emit.EnderEmit.xMun;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_UF.AsString := Emit.EnderEmit.UF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.AsString := Emit.CNPJ;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_VALOR_TOTAL.AsCurrency := vPrest.vTPrest;
        end;
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Post;
      end;
    end;
    DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Clear;
    DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Clear;
    i := FindNext(SR);
  end;
end;

procedure MoverXmlImportado(pCaminhoArquivo: string);
var
  vCaminhoImportados: string;
begin
  vCaminhoImportados := ExtractFileDir(pCaminhoArquivo);
  // se o diretório não existe crio
  if not(DirectoryExists(vCaminhoImportados + '\Importados')) then
    CreateDir(vCaminhoImportados + '\Importados');
  // movo o arquivo original para a pasta de retorno lidos
  MoveFile(PChar(pCaminhoArquivo), PChar(vCaminhoImportados + '\Importados\' + ExtractFileName(pCaminhoArquivo)));
  // se depois de mover o arquivo ainda continuar na pasta de origem e o mesmo existir na pasta de retorno lidos deleto da pasta de origem
  if (FileExists(PChar(pCaminhoArquivo)) And FileExists(PChar(vCaminhoImportados + '\Importados\' + ExtractFileName(pCaminhoArquivo)))) then
    deletefile(PChar(pCaminhoArquivo));
end;

procedure FiltrarListaXMLs(pValor: string);
begin
  DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filtered := False;
  if pValor <> EmptyStr then
  begin
    DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filter := ' EMI_NOME like ' + QuotedStr(Trim('%' + pValor + '%')) + ' or XML_CHAVE_ACESSO like ' +
      QuotedStr(Trim('%' + pValor + '%')) + ' or EMI_CIDADE like ' + QuotedStr(Trim('%' + pValor + '%')) + ' or XML_NUMERO = ' +
      QuotedStr(Trim(pValor)) + ' or EMI_CNPJ_CPF like ' + QuotedStr(Trim('%' + pValor + '%'));
    if ((TGlobal.GetInstance.IsNumerico(pValor)) and (Length(pValor) < 15)) then
      DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filter := DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filter + ' or XML_VALOR_TOTAL = ' +
        QuotedStr(Trim(pValor));
    DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filtered := True;
  end;
end;

procedure CarregarDadosCabecalhoXMLCTe(pCaminhoXML: string);
begin
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe) do
  begin
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger > 0) then
      DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger :=
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NAT_OP.AsString := Ide.natOp;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsInteger := Ide.modelo;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_SERIE.AsInteger := Ide.serie;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NUMERO.AsInteger := Ide.nCT;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_SAIDA.AsDateTime := Ide.dhEmi;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_HR_SAIDA.AsDateTime := Ide.dhEmi;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString := procCTe.chCTe;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString := pCaminhoXML;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_XML.AsString := DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].XML;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DESCONTO.AsCurrency := 0; // Total.ICMSTot.vDesc;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_OUTRAS_DESPEZAS.AsCurrency := 0; // Total.ICMSTot.vOutro;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_PRODUTOS.AsCurrency := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_TOTAL.AsCurrency := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_SEGURO.AsCurrency := 0; // Total.ICMSTot.vSeg;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FRETE.AsCurrency := 0; // Total.ICMSTot.vFrete;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency := imp.ICMS.ICMS90.vBC;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency := imp.ICMS.ICMS90.vICMS;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS_ST.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS_ST.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_IPI.AsCurrency := 0;
    // DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString        := ide.infCpl;

    case imp.ICMS.SituTrib of
      cst00:
        begin
          DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency := imp.ICMS.ICMS00.vBC;
          DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency := imp.ICMS.ICMS00.vICMS;
        end;
      cst20:
        begin
          DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency := imp.ICMS.ICMS20.vBC;
          DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency := imp.ICMS.ICMS20.vICMS;
        end;
      cst90:
        begin
          DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency := imp.ICMS.ICMS90.vBC;
          DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency := imp.ICMS.ICMS90.vICMS;
        end;
    end;
  end;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Post;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Edit;
end;

function BuscarFornecedor(pCNPJCPF: string): integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce (tb_pessoa.pes_id, 0) as pes_id  ');
    Query.SQL.Add('from tb_pessoa                                    ');
    Query.SQL.Add('where                                                 ');
    Query.SQL.Add('   (tb_pessoa.pes_cnpj_cpf = :pes_cnpj_cpf)    ');
    Query.ParamByName('pes_cnpj_cpf').AsString := pCNPJCPF;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('pes_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CarregarDadosEmitenteXMLCTe();
begin
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.Emit) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString := CNPJ;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString := xNome;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString := IE;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString := EnderEmit.xLgr;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString := Copy(EnderEmit.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString := Copy(EnderEmit.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString := Copy(EnderEmit.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CIDADE.AsString := EnderEmit.xMun;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString := EnderEmit.UF;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString := IntToStr(EnderEmit.CEP);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsInteger := EnderEmit.cMun;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_TELEFONE.AsString := EnderEmit.fone;
  end;
  DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger := BuscarFornecedor(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString);

  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Post;
end;

procedure CarregarDadosTomadorXMLCTe();
begin
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Insert;
  if DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.Ide.toma03.Toma = tmDestinatario then
  begin
    with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.Dest) do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString := xNome;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString := IE;
      // ENDEREÇO
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := EnderDest.xLgr;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString := Copy(EnderDest.nro, 01, 10);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString := Copy(EnderDest.xCpl, 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString := Copy(EnderDest.xBairro, 01, 50);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString := EnderDest.xMun;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString := EnderDest.UF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString := IntToStr(EnderDest.CEP);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString := IntToStr(EnderDest.cMun);
    end;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
  end
  else if DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.Ide.toma03.Toma = tmExpedidor then
  begin
    with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.exped) do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString := xNome;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString := IE;
      // ENDEREÇO
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := enderExped.xLgr;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString := Copy(enderExped.nro, 01, 10);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString := Copy(enderExped.xCpl, 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString := Copy(enderExped.xBairro, 01, 50);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString := enderExped.xMun;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString := enderExped.UF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString := IntToStr(enderExped.CEP);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString := IntToStr(enderExped.cMun);
    end;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
  end
  else if DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.Ide.toma03.Toma = tmRecebedor then
  begin
    with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.receb) do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString := xNome;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString := IE;
      // ENDEREÇO
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := enderReceb.xLgr;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString := Copy(enderReceb.nro, 01, 10);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString := Copy(enderReceb.xCpl, 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString := Copy(enderReceb.xBairro, 01, 50);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString := enderReceb.xMun;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString := enderReceb.UF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString := IntToStr(enderReceb.CEP);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString := IntToStr(enderReceb.cMun);
    end;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
  end;
end;

procedure CarregarDadosDestinatarioXMLCTe();
begin
  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.Dest) do
  begin
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NOME.AsString := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_IE.AsString := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_ENDERECO.AsString := EnderDest.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NUMERO.AsString := Copy(EnderDest.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COMPL.AsString := Copy(EnderDest.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_BAIRRO.AsString := Copy(EnderDest.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CIDADE.AsString := EnderDest.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_UF.AsString := EnderDest.UF;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CEP.AsString := IntToStr(EnderDest.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COD_MUNICIPIO.AsString := IntToStr(EnderDest.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.Post;
end;

procedure CarregarDadosRemetenteXMLCTe();
begin
  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.rem) do
  begin
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NOME.AsString := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_IE.AsString := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_ENDERECO.AsString := enderReme.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NUMERO.AsString := Copy(enderReme.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COMPL.AsString := Copy(enderReme.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_BAIRRO.AsString := Copy(enderReme.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CIDADE.AsString := enderReme.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_UF.AsString := enderReme.UF;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CEP.AsString := IntToStr(enderReme.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COD_MUNICIPIO.AsString := IntToStr(enderReme.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.Post;
end;

procedure CarregarDadosRecebedorXMLCTe();
begin
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.receb) do
  begin
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NOME.AsString := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_IE.AsString := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_ENDERECO.AsString := enderReceb.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NUMERO.AsString := Copy(enderReceb.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COMPL.AsString := Copy(enderReceb.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_BAIRRO.AsString := Copy(enderReceb.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CIDADE.AsString := enderReceb.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_UF.AsString := enderReceb.UF;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CEP.AsString := IntToStr(enderReceb.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COD_MUNICIPIO.AsString := IntToStr(enderReceb.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.Post;
end;

procedure CarregarDadosExpedidorXMLCTe();
begin
  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.exped) do
  begin
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NOME.AsString := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_IE.AsString := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_ENDERECO.AsString := enderExped.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NUMERO.AsString := Copy(enderExped.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COMPL.AsString := Copy(enderExped.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_BAIRRO.AsString := Copy(enderExped.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CIDADE.AsString := enderExped.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_UF.AsString := enderExped.UF;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CEP.AsString := IntToStr(enderExped.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COD_MUNICIPIO.AsString := IntToStr(enderExped.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.Post;
end;

procedure CarregarItemCTe();
var
  vProdutoId: integer;
begin
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Insert;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsInteger := 1;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString := 'CTE';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString := 'CTE';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := 'UN';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency := 1;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString := '9999999';

    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString := '0';
    if (TGlobal.GetInstance.EmpCrtSN = 1) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString := '900';
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency := 0;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_RED_BC.AsCurrency := 0;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := 0;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := 0;
    end
    else
    begin
      case imp.ICMS.SituTrib of
        cst00:
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := '00';
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency := imp.ICMS.ICMS00.vBC;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := imp.ICMS.ICMS00.vICMS;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := imp.ICMS.ICMS00.pICMS;
          end;
        cst20:
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := '00';
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency := imp.ICMS.ICMS20.vBC;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := imp.ICMS.ICMS20.vICMS;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := imp.ICMS.ICMS20.pICMS;
          end;
        cst90:
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := '00';
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency := imp.ICMS.ICMS90.vBC;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := imp.ICMS.ICMS90.vICMS;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := imp.ICMS.ICMS90.pICMS;
          end;
      else
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := '90';
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency := 0;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := 0;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := 0;
        end;
      end;
    end;

    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString := '99';

    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency := 0;

    // PIS
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_CST.AsString := '99';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_ALIQ.AsCurrency := 0;

    // COFINS
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_CST.AsString := '99';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_ALIQ.AsCurrency := 0;
    vProdutoId := UClassProduto.RetornarProdutoCTe(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger,
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

    if (vProdutoId > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := vProdutoId;
      UClassNotaFiscalRecebidaImportar.CarregarDadosProdutoXML;
    end;
    if (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
  end;
end;

procedure ImportarRemetenteCTe();
var
  vObjPessoa: TConhecimentoTranspPessoa;
  vAbertura: TParametro;
  vCidade: TCidade;
begin
  if (DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString = EmptyStr) then
    Exit;
  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_REMETENTE.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_IE.AsString;
      // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_ENDERECO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NUMERO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COMPL.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_BAIRRO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_UF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger := vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CIDADE.AsString;
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_REMETENTE.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;
end;

procedure ImportarDestinatarioCTe();
var
  vObjPessoa: TConhecimentoTranspPessoa;
  vAbertura: TParametro;
  vCidade: TCidade;
begin
  if (DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString = EmptyStr) then
    Exit;
  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DESTINATARIO.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_IE.AsString;
      // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_ENDERECO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NUMERO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COMPL.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_BAIRRO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_UF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger := vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CIDADE.AsString;
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DESTINATARIO.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;
end;

procedure ImportarRecebedorCTe();
var
  vObjPessoa: TConhecimentoTranspPessoa;
  vAbertura: TParametro;
  vCidade: TCidade;
begin
  if (DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString = EmptyStr) then
    Exit;
  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEBEDOR.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_IE.AsString;
      // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_ENDERECO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NUMERO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString :=
        Copy(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COMPL.AsString, 01, 20);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_BAIRRO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_UF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger := vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CIDADE.AsString;
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEBEDOR.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;
end;

procedure ImportarExpedidorCTe();
var
  vObjPessoa: TConhecimentoTranspPessoa;
  vAbertura: TParametro;
  vCidade: TCidade;
begin
  if (DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString = EmptyStr) then
    Exit;
  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EXPEDIDOR.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NOME.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_IE.AsString;
      // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_ENDERECO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NUMERO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COMPL.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_BAIRRO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_UF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger := vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString :=
        DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CIDADE.AsString;
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EXPEDIDOR.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;
end;

procedure IncluirProduto;
var
  vAberturaProduto: TParametro;
  vUnConv, vCstCsosn: String;
  vNatOp: TNaturezaOperacao;
begin
  ConstruiSplash('Incluindo: ' + Copy(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString, 1, 25), 'V');
  try
    InitParametro(vAberturaProduto);
    vAberturaProduto.pInteger01 := 0;
    vAberturaProduto.pString01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString;
    vAberturaProduto.pString02 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
    vAberturaProduto.pString03 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;
    vAberturaProduto.pString06 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString;
    vAberturaProduto.pString08 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_INFADPROD.AsString;

   if (DMProdutoConf.fdqryTB_PRODUTO_CONFPC_TIPO_PADRAO.AsString <> '') then
      vAberturaProduto.pString05 := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_TIPO_PADRAO.AsString;

    try
    if DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Active then
      vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.asinteger)
    else
      vNatOp := UClassNaturezaOperacao.RetornarNatOpPadraoCompra ;

    vAberturaProduto.pString09 :=   vNatOp.NopTipoPadraoEnt;
  finally
    FreeAndNil(vNatOp);
  end;


    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat > 0) then
      vAberturaProduto.pCurrency01 := TGlobal.GetInstance.Arredondar
        (((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency +
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency +
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency) /
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat), 2);
    vAberturaProduto.pInteger02 := StrToIntDef(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString, 0);

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) and
      (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> 'SEM GTIN') then
      begin
        vAberturaProduto.pString04 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString;
        // tratar para nao jogar codigo de barras DUN14 para a unidade principal

        if Length(vAberturaProduto.pString04) = 14 then
           vAberturaProduto.pString04 := copy(vAberturaProduto.pString04, 2, 13);
      end
      else
        vAberturaProduto.pString04 := EmptyStr;

    UClassProduto.IniciarCadastro('I', vAberturaProduto);
    try
      vAberturaProduto.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
      DMProduto.fdqryTB_PRODUTOPRD_INCLUSAO_MASSA.AsString := 'S';

      {if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_PROD_EMIT.AsString <> EmptyStr) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_PROD_EMIT.AsString;

      case AnsiIndexStr(UpperCase(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString), ['00', '01','02','03','04','05','06']) of
        0 : DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N'  ;
        1 : DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'M'  ;
        2 : DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'E'  ;
        3 : DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'R'  ;
        4 : DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'P'  ;
        5 : DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'R'  ;
        6 : DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'R'  ;
      else
        DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N'  ;
      end;
      }
      // se for Medicamento
      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_ANVISA.AsString <> EmptyStr) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'I';
        TProdutoMed.ExcluirProdutoMedicamento(vAberturaProduto.pInteger01);
        TProdutoMed.IncluirProdutoMedicamento(vAberturaProduto);
        DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_COD_ANVISA.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_ANVISA.AsString;
        DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_MOTIVO_ISENCAO.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_MOTIVO_ISENCAO.AsString;
        DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_PRECO_MAX_CONSUMIDOR.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PRECO_MAX_CONSUMIDOR.AsCurrency;
      end;

      // se for Veiculo
      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CHASSI.AsString <> EmptyStr) then
      begin
          DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'V';
          TProdutoVeiculo.ExcluirProdutoVeiculo(vAberturaProduto.pInteger01);
          TProdutoVeiculo.IniciarCadastro('I', vAberturaProduto);
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_TIPO_VEICULO.asInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.asInteger;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_ESPECIE_VEICULO.asInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ESPECIE.asInteger;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_MARCA_MODELO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_MARCA_MODELO.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_TIPO_COMBUSTIVEL.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_COMB.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_POTENCIA.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_POTENCIA.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_CILINDRADAS.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CILINDRADA.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_CMT.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CMT.AsCurrency;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_DIST_ENTRE_EIXOS.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_PESO_LIQUIDO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_LIQ.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_PESO_BRUTO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_TIPO_OPERACAO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_OPERACAO.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_LOTACAO.asInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_LOTACAO.asInteger;
          TProdutoVeiculo.FinalizarCadastro('CON', 'I');
       end;

      if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MARKUP_PADRAO.AsCurrency > 0) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MARKUP_PADRAO.AsCurrency;
        DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := TProdutoPreco.CalcularPrecoVenda(DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsCurrency,
          DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency);
      end;

      if (Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString) <> EmptyStr) then
        vCstCsosn := UClassNaturezaOperacao.RetornarNatCSTCSOSN(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger,
          Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString))
      else
        vCstCsosn := UClassNaturezaOperacao.RetornarNatCSTCSOSN(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger,
          Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CSOSN_XML.AsString));

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString = '99') then
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := '49'
      else
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := '0' + Copy(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString, 1, 1);
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ_ENT.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency;
      if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_IPI_IMPORTAR.AsString = 'S') then
      begin
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ENQ.AsString
      end;
      if (TGlobal.GetInstance.EmpCrtSN = 1) then
      begin
        if (vCstCsosn <> EmptyStr) then
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := vCstCsosn
        else
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CSOSN_XML.AsString);
      end
      else
      begin
        if (vCstCsosn <> EmptyStr) then
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := vCstCsosn
        else
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString);
      end;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString;
      UClassProduto.FinalizarCadastro('CON', 'I');
      if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := vAberturaProduto.pInteger01;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
      UClassNotaFiscalRecebidaImportar.CarregarDadosProdutoXML();

      vUnConv := UClassProduto.RetornarUNCompraAposCadastro(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger);
      if (vUnConv <> '') then
      begin
        if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
          DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := vUnConv;
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
        CarregarConvUnXML;
      end;
    except
      on E: Exception do
      begin
        if (DMProduto.fdqryTB_PRODUTO.Active) then
          UClassProduto.FinalizarCadastro('CAN', 'I');
        raise Exception.Create('Erro ao incluir ' + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString + sLineBreak + E.Message);
      end;
    end;
  finally
    DestruirSplash();
  end;
end;

procedure IncluirProdutosNaoRelacionados();
var
  vRegistro: TBookmark;
begin
  DMNotaFiscalRecebida.fdmtbXML_ITENS.DisableControls;
  vRegistro := DMNotaFiscalRecebida.fdmtbXML_ITENS.Bookmark;
  try
    DMNotaFiscalRecebida.fdmtbXML_ITENS.First;
    while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do
    begin
      if (Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString) = EmptyStr) then
      begin
        UClassNotaFiscalRecebidaImportar.IncluirProduto;
      end;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMNotaFiscalRecebida.fdmtbXML_ITENS.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENS.GotoBookmark(vRegistro);
      DMNotaFiscalRecebida.fdmtbXML_ITENS.FreeBookmark(vRegistro);
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENS.EnableControls;
  end;
end;

procedure LimparProdutosRelacionados();
var
  vRegistro: TBookmark;
begin
  DMNotaFiscalRecebida.fdmtbXML_ITENS.DisableControls;
  vRegistro := DMNotaFiscalRecebida.fdmtbXML_ITENS.Bookmark;
  try
    DMNotaFiscalRecebida.fdmtbXML_ITENS.First;
    while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ_UN_CONV.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FATOR_CONVERSAO.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERSAO.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESC_VARIACAO.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMNotaFiscalRecebida.fdmtbXML_ITENS.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENS.GotoBookmark(vRegistro);
      DMNotaFiscalRecebida.fdmtbXML_ITENS.FreeBookmark(vRegistro);
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENS.EnableControls;
  end;
end;

procedure VerificarICMSDesonNoTotal();
var
  vValorTotal, vValorDiferenca: Currency;
begin
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON_TOTAL.AsString := 'S';

  if not(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON.AsCurrency > 0) then
    exit;

  // Valor com ICMS Desonerado
  vValorTotal := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_PRODUTOS.AsCurrency
          - DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DESCONTO.AsCurrency
          - DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON.AsCurrency
          + DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_OUTRAS_DESPEZAS.AsCurrency
          + DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_SEGURO.AsCurrency
          + DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FRETE.AsCurrency
          + DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS_ST.AsCurrency
          + DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FCP_ST.AsCurrency
          + DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_IPI.AsCurrency;

  // se valor diferente do total
  if (vValorTotal <> DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_TOTAL.AsCurrency) then
  begin
    vValorDiferenca := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_TOTAL.AsCurrency - vValorTotal;

    if (vValorDiferenca > 0) then
    begin
      vValorDiferenca := Abs(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON.AsCurrency - vValorDiferenca);
      if (vValorDiferenca >= 0) and (vValorDiferenca < 1) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_ICMS_DESON_TOTAL.AsString := 'N';
      end;
    end;
  end;
end;

procedure CarregarDadosVariacao;
var
  objVariacao: TProdutoVariacao;
begin

  if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESC_VARIACAO.Clear;

  if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger > 0) then
    Exit;

  objVariacao := TProdutoVariacao.RetornarDadosVariacao(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                                        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger,
                                                        EmptyStr);
  try
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

    if (objVariacao.Prvid > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESC_VARIACAO.AsString := Copy(objVariacao.PrvDescricao , 1, 100);
    end
    else
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.Clear;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESC_VARIACAO.Clear;
    end;
  finally
    FreeAndNil(objVariacao);
  end;

  if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure IncluirVariacao(pQtde: Currency; pProduto, pVariacao, pDescricao, pSeq: string);
begin
  DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Refresh;
  if DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Locate('VAR_SEQ; VAR_VARIACAO', VarArrayOf([pSeq, pVariacao]), []) then
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Edit;
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency := pQtde;
  end
  else
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Insert;
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency := pQtde;
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_PRODUTO.AsString := pProduto;
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_VARIACAO.AsString := pVariacao;
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_DESCRICAO.AsString := pDescricao;
    DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_SEQ.AsString := pSeq;
  end;

  DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Post;
  DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Refresh;
end;

end.
