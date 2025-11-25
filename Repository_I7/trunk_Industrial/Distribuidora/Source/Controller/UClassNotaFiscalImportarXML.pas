unit UClassNotaFiscalImportarXML;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, pcnConversao, pcnConversaoNFe, UClassNaturezaOperacao, Dialogs, Winapi.Windows,
     System.StrUtils, System.Character, ACBrNFe.Classes;

procedure ListarXmlsImportacao(pCaminho: String);
procedure MoverXmlNFe(pArquivo: string);
//function IncluirNatureza(pNat: TNaturezaOperacao): Integer;
function IncluirTransportador(pTransp: TTransporta): Integer;
function IncluirDestinatario(pDest: TDest): Integer;
procedure IncluirProduto(pProd: TProd; pImposto: TImposto);
procedure CarregarDadosXML();
procedure CarregarItensXML(pGerarNovo: Boolean = False);
procedure IncluirNotaFiscal(pGerarNovo: Boolean = False);
procedure VerificarSelecao;
procedure ImportarXMLNotasFiscais(pGerarNovo: Boolean = False);
function BuscarNatOp(pNatOp: string): integer;
function SomenteNumeros(AString: string): Integer;
function ContemLetras(const Codigo: string): Boolean;

 // Configuração
procedure AbrirQueryConf();

var
  vCodCliente, vCodItem: Integer;
  vRefItem: string;

implementation

uses UClassCidade, UDMNotaFiscalImportarXML, UClassTransportador, UClassCliente, UClassFornecedor,
  UClassNotaFiscalEmitida, UDMNotaFiscalEmitida, UClassProduto, UDMProduto,
  UClassUnidadeMedida, ULoadingNFe, UClassOrcamento, UDMOrcamento, UDMNFCe, UDMNaturezaOperacao, UDMUnidadeMedida;

function BuscarNatOp(pNatOp: string): integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select coalesce (tb_natureza_operacao.nop_id, 0) as nop_id       ');
      Query.SQL.Add('from tb_natureza_operacao                                         ');
      Query.SQL.Add('where                                                             ');
      Query.SQL.Add('   (tb_natureza_operacao.nop_empresa = :nop_empresa) and          ');
      Query.SQL.Add('   (tb_natureza_operacao.nop_descricao_nf = :nop_descricao_nf)    ');
      Query.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('nop_descricao_nf').AsString := pNatOp;
      Query.Open;
      Query.FetchAll;
      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('nop_id').AsInteger
      else
        Result := 0;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;

procedure ListarXmlsImportacao(pCaminho: String);
var
  SR: TSearchRec;
  I, j: integer;
  vCidade: TCidade;
begin
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Close;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Open;
  DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Clear;
  I := FindFirst(pCaminho + '\*.XML', faAnyFile, SR);
  while I = 0 do
  begin
    if (DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.LoadFromFile(pCaminho + '\' + sr.Name)) then
    begin
      if (DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Count > 0) then
      begin
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Insert;
        with (DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add('Abrindo Nota Fiscal... Número: ' + IntToStr(Ide.nNF) + ' Modelo: ' + IntToStr(Ide.modelo) + ' Série: ' + IntToStr(Ide.serie));
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString   := pCaminho + '\' +sr.Name;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_XML.AsString           := DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].XML;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_AMBIENTE.AsString      :=  TpAmbToStr(Ide.tpAmb);
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsInteger       := Ide.modelo;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SERIE.AsInteger        := Ide.serie;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger       := Ide.nNF;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NAT_OP.AsString        := Ide.natOp;

          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSNAT_OP.AsInteger           := UClassNotaFiscalImportarXML.BuscarNatOp(UpperCase(Ide.natOp));

          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_CHAVE_ACESSO.AsString  := procNFe.chNFe;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_DT_SAIDA.AsDateTime    := Ide.dSaiEnt;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_VALOR_TOTAL.AsCurrency := Total.ICMSTot.vNF;

          if (Ide.modelo <> 65) then
          begin
            try
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_PESO_BRUTO.AsCurrency  := Transp.Vol.Items[0].pesoB;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_VOLUME.AsInteger       := Transp.Vol.Items[0].qVol;
            except

            end;
          end;

          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_TIPO_FRETE.AsString    := modFreteToStr(Transp.modFrete);
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_NOME.AsString          := Emit.xNome;
          vCidade := UClassCidade.RetornarDadosCidade(0,
                                                      IntToStr(Emit.EnderEmit.cMun),
                                                      Emit.EnderEmit.xMun,
                                                      Emit.EnderEmit.UF);
          try
            DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CIDADE.AsInteger  := vCidade.CidId;
          finally
            FreeAndNil(vCidade);
          end;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_UF.AsString            := Emit.EnderEmit.UF;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.Asstring      := Emit.CNPJCPF;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_FANTASIA.AsString      := Emit.xFant;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_IE.AsString            := Emit.IE;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_ENDERECO.AsString      := Emit.EnderEmit.xLgr;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_NUMERO.AsString        := Emit.EnderEmit.nro;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_COMPLEMENTO.AsString   := Emit.EnderEmit.xCpl;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_BAIRRO.AsString        := Emit.EnderEmit.xBairro;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CID_COD_MUNICIPIO.AsString := IntToStr(Emit.EnderEmit.cMun);
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CEP.AsString           := IntToStr(Emit.EnderEmit.CEP);
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_TELEFONE.AsString      := Emit.EnderEmit.fone;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CID_NOME.AsString      := Emit.EnderEmit.xMun;

          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_NOME.AsString          := Dest.xNome;

          vCidade := UClassCidade.RetornarDadosCidade(0,
                                                      IntToStr(Dest.EnderDest.cMun),
                                                      Dest.EnderDest.xMun,
                                                      Dest.EnderDest.UF);

          try
            DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CIDADE.AsInteger  := vCidade.CidId;
          finally
            FreeAndNil(vCidade);
          end;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_UF.AsString            := Dest.EnderDest.UF;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CNPJ_CPF.Asstring      := Dest.CNPJCPF;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_FANTASIA.AsString      := Dest.xNome;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_IE_RG.AsString            := Dest.IE;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_ENDERECO.AsString      := Dest.EnderDest.xLgr;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_NUMERO.AsString        := Dest.EnderDest.nro;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_COMPLEMENTO.AsString   := Dest.EnderDest.xCpl;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_BAIRRO.AsString        := Dest.EnderDest.xBairro;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CID_COD_MUNICIPIO.AsString := IntToStr(Dest.EnderDest.cMun);
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CEP.AsString           := IntToStr(Dest.EnderDest.CEP);
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_TELEFONE.AsString      := Dest.EnderDest.fone;
          DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CID_NOME.AsString      := Dest.EnderDest.xMun;
        end;
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Post;
      end;
    end;
    DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Clear;
    I := FindNext(SR);
  end;
end;

procedure MoverXmlNFe(pArquivo: string);
var
  vCaminhoImportados: string;
begin
  vCaminhoImportados := ExtractFileDir(pArquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(vCaminhoImportados + '\Processados')) then
    CreateDir(vCaminhoImportados+ '\Processados');
  //movo o arquivo original para a pasta de retorno lidos
  MoveFile(PChar(pArquivo),PChar(vCaminhoImportados + '\Processados\' + ExtractFileName(pArquivo)));
  //se depois de mover o arquivo ainda continuar na pasta de origem e o mesmo existir na pasta de retorno lidos deleto da pasta de origem
  if (FileExists(PChar(pArquivo)) And FileExists(PChar(vCaminhoImportados + '\Processados\' + ExtractFileName(pArquivo)))) then
    deletefile(PChar(pArquivo));
end;

function IncluirTransportador(pTransp: TTransporta): Integer;
var
  vTransportador: TTransportador;
begin
  vTransportador := TTransportador.Create;
  try
    vTransportador.TranspRSocialNome     := UpperCase(pTransp.xNome);
    vTransportador.TranspCnpjCpf         := pTransp.CNPJCPF;
    vTransportador.TranspIeRg            := pTransp.IE;
    vTransportador.TranspEndereco        := UpperCase(pTransp.xEnder);
    vTransportador.TranspDtCadastro      := getDate;
    vTransportador.TranspStatus := 'A';
    if (Length(vTransportador.TranspCnpjCpf) = 11) then
      vTransportador.TranspTipoPessoa := 'F'
    else
      vTransportador.TranspTipoPessoa := 'J';

    Result := UClassTransportador.IncluirTransportador(vTransportador, DMBase.fdtrnsBase);
  finally
    FreeAndNil(vTransportador);
  end;
end;

function IncluirDestinatario(pDest: TDest): Integer;
var
  vCliente: TCliente;
begin
  vCliente := TCliente.Create;
  try
    vCliente.CliRSocialNome     := Copy(UpperCase(pDest.xNome),1,100);
    vCliente.CliCnpjCpf         := pDest.CNPJCPF;
    vCliente.CliIeRg            := pDest.IE;
    vCliente.CliEndereco        := Copy(UpperCase(pDest.EnderDest.xLgr),1,10);
    vCliente.CliNumero          := Copy(pDest.EnderDest.nro,1,10);
    vCliente.CliComplemento     := Copy(UpperCase(pDest.EnderDest.xCpl),1,80);
    vCliente.CliBairro          := Copy(UpperCase(pDest.EnderDest.xBairro),1,50);
    vCliente.CliCidade          := UClassCidade.RetornarDadosCidade(0,
                                                                    IntToStr(pDest.EnderDest.cMun),
                                                                    pDest.EnderDest.xMun,
                                                                    pDest.EnderDest.UF);
    vCliente.CliCep             := IntToStr(pDest.EnderDest.CEP);
    vCliente.CliTelefone        := pDest.EnderDest.fone;
    vCliente.CliEmail           := pDest.Email;
    vCliente.CliDtCadastro      := getDate;
    vCliente.CliStatus := 'A';

    if (Length(vCliente.CliCnpjCpf) = 11) then
      vCliente.CliTipoPessoa := 'F'
    else
      vCliente.CliTipoPessoa := 'J';

    Result := UClassCliente.IncluirCliente(vCliente);
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure IncluirProduto(pProd: TProd; pImposto: TImposto);
var
  vAbertura: TParametro;
begin
  vAbertura.pInteger01 := vCodItem;

  UClassProduto.IniciarCadastro('I', vAbertura, vAbertura.pInteger01);

  try
    DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString := UpperCase(pProd.xProd);
    DMProduto.fdqryTB_PRODUTOPRD_UN_VENDA.AsString := UpperCase(pProd.uCom);
    DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := pProd.NCM;
    DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N';
    DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := pProd.vUnCom;
    DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsCurrency := 0;

    if not(vRefItem = EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_REFERENCIA.AsString := vRefItem;

    // Cod Barras
    if (pProd.cEAN <> EmptyStr) then
      UClassProduto.IncluirCodigoBarras(pProd.cEAN);

    // Imposto
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '00';
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := pProd.CEST;
    // ICMS
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := CSTICMSToStr(pImposto.ICMS.CST);
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsCurrency := pImposto.ICMS.pICMS;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := OrigToStr(pImposto.ICMS.orig);
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ.AsCurrency := pImposto.ICMS.pFCP;
    // IPI
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := CSTIPIToStr(pImposto.IPI.CST);
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsCurrency := pImposto.IPI.pIPI;
    // PIS
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString := CSTPISToStr(pImposto.PIS.CST);
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI.AsCurrency := pImposto.PIS.pPIS;
    // COFINS
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_SAI.AsString := CSTCOFINSToStr(pImposto.COFINS.CST);
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI.AsCurrency := pImposto.COFINS.pCOFINS;
    // ST
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency := pImposto.ICMS.pICMSST;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsCurrency := pImposto.ICMS.pRedBCST;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MVA.AsCurrency := pImposto.ICMS.pMVAST;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ.AsCurrency := pImposto.ICMS.pFCPST;
  finally
    UClassProduto.FinalizarCadastro('CON', 'I', 0, 0, True);
  end;
end;

procedure CarregarDadosXML();
var
  vCliente: TCliente;
  vTransp: TTransportador;
  i, vNatOper: Integer;
  vCFOP: string;
  pNatAbertura: TParametro;
label
  GotoPodeIncluir;
begin
  with (DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
  begin
    FrmLoadingNFe.mmoResposta.Lines.Add('Importanto Nota Fiscal... Número: ' + IntToStr(Ide.nNF) + ' Modelo: ' + IntToStr(Ide.modelo) + ' Série: ' + IntToStr(Ide.serie));

    vNatOper := UClassNotaFiscalImportarXML.BuscarNatOp(UpperCase(Ide.natOp));

    if (vNatOper = 0) then
    begin
      for i := 0 to DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det.Count - 1 do
      begin
        // Ítens da NFe
        with DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det[i] do
        begin
          vCFOP := Prod.CFOP;
          goto GotoPodeIncluir;
        end;
      end;
      //Já peguei tudo então pode incluir
      GotoPodeIncluir:

      pNatAbertura.pInteger01 := 0;
      UClassNaturezaOperacao.IniciarCadastro('I', pNatAbertura);
        vNatOper := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsInteger;
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESCRICAO.AsString := UpperCase(Ide.natOp);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESCRICAO_NF.AsString := UpperCase(Ide.natOp);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_TIPO.AsString := 'S';
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESTINATARIO_REMETENTE.AsString := 'C';
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_EMITIR_RECEBER.AsString := 'E';
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP.AsString := vCFOP;
      UClassNaturezaOperacao.FinalizarCadastro('CON', 'I');
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOper; //DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSNAT_OP.AsInteger;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger := Ide.modelo;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := Ide.serie;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := Ide.nNF;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := Ide.dEmi;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := Ide.dSaiEnt;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime := Ide.hSaiEnt;

    // Tipo NFe
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString := TGlobal.GetInstance.iif(Ide.tpNF = tnEntrada, 'E', 'S');
    // Tipo emissão 1 - teNormal, 2 - teContingencia, 3 - teSCAN, 4 - teDPEC, 5 - teFSDA  6 - teSVCAN, 7 - teSVCRS, 8 - teSVCSP, 9 - teOffLine
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsString := TpEmisToStr(Ide.tpEmis);
    // Ambiente
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsString :=  TpAmbToStr(Ide.tpAmb);
    // Finalidade
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString := FinNFeToStr(Ide.finNFe);

    if (Trim(Dest.CNPJCPF) <> EmptyStr) then
    begin
      // Buscar Destinatario pelo XMl e incluir se não encontrar
      vCliente := UClassCliente.RetornarDadosCliente(0, Dest.CNPJCPF);
      try
        if (vCliente.CliId > 0) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := vCliente.CliId
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := UClassNotaFiscalImportarXML.IncluirDestinatario(Dest);
      finally
        FreeAndNil(vCliente);
      end;
    end;

    if (Ide.modelo = 65) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := TGlobal.GetInstance.EmpnCodNatOperNFCe;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := Ide.dEmi;

      if (Trim(Dest.CNPJCPF) <> EmptyStr) then
      begin
        // Buscar Destinatario pelo XMl e incluir se não encontrar
        vCliente := UClassCliente.RetornarDadosCliente(0, Dest.CNPJCPF);
        try
          if (vCliente.CliId > 0) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := vCliente.CliId
        finally
          FreeAndNil(vCliente);
        end;
      end
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := vCodCliente;

    end;

    if (Ide.modelo = 57) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := TGlobal.GetInstance.EmpnCodNatOperNFCe;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := Ide.dEmi;

      if (Trim(Dest.CNPJCPF) <> EmptyStr) then
      begin
        // Buscar Destinatario pelo XMl e incluir se não encontrar
        vCliente := UClassCliente.RetornarDadosCliente(0, Dest.CNPJCPF);
        try
          if (vCliente.CliId > 0) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := vCliente.CliId
        finally
          FreeAndNil(vCliente);
        end;
      end
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := vCodCliente;

    end;


    // Transporte
    try
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString := modFreteToStr(Transp.modFrete);
    except

    end;

    // Volume
    if (Ide.modelo <> 65) then
    begin
      try
        with Transp.Vol.Items[0] do
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VOLUME.AsInteger := qVol;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ESPECIE.AsString := esp;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MARCA.AsString := marca;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERACAO.AsString := nVol;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsFloat := pesoL;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsFloat := pesoB;
        end;
      except

      end;
    end;

    // Transportadora - Dados Transportador
    if (Trim(Transp.Transporta.CNPJCPF) <> EmptyStr) then
    begin
      // Buscar Destinatario pelo XMl e incluir se não encontrar
      vTransp := UClassTransportador.RetornarDadosTransportador(0, Transp.Transporta.CNPJCPF);
      try
        if (vTransp.TranspId > 0) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := vTransp.TranspId
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := UClassNotaFiscalImportarXML.IncluirTransportador(Transp.Transporta);
      finally
        FreeAndNil(vCliente);
      end;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString           := Transp.veicTransp.placa;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString        := Transp.veicTransp.UF;
    end;

    // Totais
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat :=  Total.ICMSTot.vBC;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat :=  Total.ICMSTot.vICMS;
      // Partilha ICMS e FCP
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM.AsFloat :=  Total.ICMSTot.vICMSUFRemet;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat :=  Total.ICMSTot.vICMSUFDest;
      // FCP
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsFloat :=  Total.ICMSTot.vFCP;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsFloat :=  Total.ICMSTot.vFCPST;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsFloat :=  Total.ICMSTot.vFCPSTRet;
      // ST
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat :=  Total.ICMSTot.vBCST;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat :=  Total.ICMSTot.vST;
      // Produtos
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat :=  Total.ICMSTot.vProd;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat :=  Total.ICMSTot.vFrete;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat :=  Total.ICMSTot.vSeg;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat :=  Total.ICMSTot.vDesc;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat :=  Total.ICMSTot.vOutro;
    // Imposto devolvido
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 4) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := Total.ICMSTot.vIPIDevol
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := Total.ICMSTot.vIPI;

    // IPI PIS COFINS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PIS.AsFloat :=  Total.ICMSTot.vPIS;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_COFINS.AsFloat :=  Total.ICMSTot.vCOFINS;

    // TOTAL
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat := Total.ICMSTot.vNF;


    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := procNFe.chNFe;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := procNFe.nProt;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := procNFe.cStat;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString  := procNFe.xMotivo;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := procNFe.dhRecbto;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].XML;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := Ide.cNF;

//    if (procNFe.cStat = 100) then //Passo pra transmitida
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'T';
  end;
end;

procedure CarregarItensXML(pGerarNovo: Boolean = False);
var
  i: Integer;
  vProduto: TProduto;
  vProdUn: TProdutoUnidade;
  vUnidProd: TUnidadeMedida;
  vAberturaItem: TParametro;
begin
  for i := 0 to DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det.Count - 1 do
  begin
    vAberturaItem.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    // Ítens da NFe
    with DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det[i] do
    begin
      vRefItem := EmptyStr;

      UClassNotaFiscalEmitida.IniciarCadastroItem('I', vAberturaItem);

//      if (pGerarNovo = False) then
//      vCodItem := UClassNotaFiscalImportarXML.SomenteNumeros(Prod.cProd);

      if (ContemLetras(Prod.cProd) or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_CONFIGNFC_PRODUTO_JOGAR_REFERENCIA.AsString = 'S')) then
        vProduto := UClassProduto.RetornarDadosProduto(0,0,Prod.cProd, False)
      else
        vProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(Prod.cProd, 0),0,EmptyStr,False);

      vCodItem := vProduto.PrdID;

      try
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger := Prod.nItem;

        try
          if (vProduto.PrdID = 0) then
          begin
            vRefItem := Prod.cProd;
            vCodItem := TGlobal.GetInstance.proximoID('TB_PRODUTO');
            UClassNotaFiscalImportarXML.IncluirProduto(Prod, Imposto);
            vProduto := UClassProduto.RetornarDadosProduto(vCodItem);
          end
          else
          begin
            vProduto := UClassProduto.RetornarDadosProduto(vCodItem);

            if not(vProduto.PrdID > 0) then
            begin
              UClassNotaFiscalImportarXML.IncluirProduto(Prod, Imposto);
            end;
          end;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger := vProduto.PrdID
        finally
          FreeAndNil(vProduto);
        end;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString := UpperCase(Prod.xProd);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString := Prod.NCM;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := Prod.CFOP;

        // Unidade
        try
          vUnidProd := UClassUnidadeMedida.RetornarDadosUnidadeMedida(Trim(UpperCase(Prod.uCom)));

          if not(vUnidProd.UnSigla = EmptyStr) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString := vUnidProd.UnSigla
          else
          begin
            UClassUnidadeMedida.IniciarCadastro('I', vAberturaItem);
              DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDAUN_SIGLA.AsString := Trim( Copy(UpperCase(Prod.uCom), 1,4));
              DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDAUN_DESCRICAO.AsString := Prod.uCom;
            UClassUnidadeMedida.FinalizarCadastro('CON', 'I');

            vUnidProd := UClassUnidadeMedida.RetornarDadosUnidadeMedida(UpperCase(Prod.uCom));

            if not(vUnidProd.UnSigla = EmptyStr) then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString := vUnidProd.UnSigla;

          end;
        finally
          FreeAndNil(vUnidProd);
        end;

        vProdUn := UClassProduto.RetornarDadosProdutoUnidade(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger,
                                                             DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString);
        try
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency  := vProdUn.PrduQuantidade;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString   := vProdUn.PrduFatorConversao;
        finally
          FreeAndNil(vProdUn);
        end;
        // Quantidade
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat := Prod.qCom;
          // Unitario
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat  := Prod.vUnCom;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat :=  Prod.vProd;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat :=  Prod.vDesc;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat :=  Prod.vOutro;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat :=  Prod.vFrete;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat :=  Prod.vSeg;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString :=    Prod.CEST;

        with Imposto do
        begin
          // ICMS
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString := OrigToStr(ICMS.orig);
          // Se CRT = 1 - SIMPLES NACIONAL
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString       := CSOSNIcmsToStr(ICMS.CSOSN);
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsFloat := ICMS.pCredSN;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat := ICMS.vCredICMSSN;
          // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL

          if (CSOSNIcmsToStr(ICMS.CSOSN) <> EmptyStr) then
          begin
            if (CSOSNIcmsToStr(ICMS.CSOSN) <> '500') then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := '00'
            else
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := '60';
          end
          else
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := CSTICMSToStr(ICMS.CST);

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat := ICMS.vBC;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat := ICMS.pICMS;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat := ICMS.vICMS;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat := ICMS.pRedBC;

          // ICMS ST
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat := ICMS.vBCST;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := ICMS.pICMSST;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := ICMS.vICMSST;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat := ICMS.pMVAST;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat := ICMS.pRedBCST;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat := ICMS.vBCST;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsFloat := ICMS.vBCFCP;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsFloat := ICMS.pFCP;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat := ICMS.vFCP;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsFloat := ICMS.vBCFCPST;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat := ICMS.pFCPST;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat := ICMS.vFCPST;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsFloat := ICMS.vBCFCPSTRet;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsFloat := ICMS.pFCPSTRet;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat := ICMS.vFCPSTRet;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PERC_ST.AsFloat := ICMS.pST;

          // Partilha ICMS
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := ICMSUFDest.vBCUFDest;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat := ICMSUFDest.pICMSUFDest;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsFloat := ICMSUFDest.pICMSInter;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat := ICMSUFDest.vICMSUFDest;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat := ICMSUFDest.vICMSUFRemet;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsFloat := ICMSUFDest.pICMSInterPart;
          // IPI
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString := CSTIPIToStr(IPI.CST);
          // Imposto devolvido
//          pDevol   := 100; // Tem que criar campo pra informar percentual devolvido
//          vIPIDevol := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat := IPI.vBC;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat := IPI.pIPI;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat := IPI.vIPI;

          // PIS CONFINS
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := CSTPISToStr(PIS.CST);
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat := PIS.vBC;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat := PIS.pPIS;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat := PIS.vPIS;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := CSTCOFINSToStr(COFINS.CST);
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat := COFINS.vBC;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat := COFINS.pCOFINS;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat := COFINS.vCOFINS;
        end;
       

          // Se o Produto for do Tipo Veiculo informa dados do Veículo
          //-----------------------------------------------------------------------------------------------------------------------
          // if (DMNFe.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'V') then
          // begin
          //   // Abrir Query Nota Item Veiculo
          //   vAberturaVeiculo.pInteger01 := DMNFe.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
          //   vAberturaVeiculo.pInteger02 := DMNFe.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
          //   UClassNotaFiscalEmitida.AbrirQueryItemVeic(vAberturaVeiculo);
          //   with Prod.veicProd do
          //   begin
          //     tpOP    := StrTotpOP(ok, DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_OPERACAO.AsString);
          //     chassi  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CHASSI.AsString;
          //     cCor    := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_MONTADORA.AsString;
          //     xCor    := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DESCRICAO.AsString;
          //     pot     := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_POTENCIA.AsString;
          //     Cilin   := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CILINDRADAS.AsString;
          //     pesoL   := FormatFloat(',0.0000',DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_LIQUIDO.AsFloat);
          //     pesoB   := FormatFloat(',0.0000',DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_BRUTO.AsFloat);
          //     nSerie  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SERIE.AsString;
          //     tpComb  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_COMBUSTIVEL.AsString;
          //     nMotor  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NUMERO_MOTOR.AsString;
          //     CMT     := FormatFloat(',0.0000',DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CMT.AsFloat);
          //     dist    := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_DIST_ENTRE_EIXOS.AsString;
          //     anoMod  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_MODELO.AsInteger;
          //     anoFab  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_FABRICACAO.AsInteger;
          //     tpPint  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_PINTURA.AsString;
          //     tpVeic  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_VEICULO.AsInteger;
          //     espVeic := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ESPECIE_VEICULO.AsInteger;
          //     VIN     := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_CHASSI.AsString;
          //     condVeic := StrTocondVeic(ok, DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_VEICULO.AsString);
          //     cMod    := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_MARCA_MODELO.AsString;
          //     cCorDENATRAN := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DENATRAN.AsString;
          //     lota    := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_LOTACAO.AsInteger;
          //     tpRest  := DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_RESTRICAO.AsInteger;
          //   end;
          //   // Fechar Query Nota Item Veiculo
          //   DMNFe.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Close;
          //end;

          // IMPORTAÇÃO
//          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
//          begin
//            vAberturaDI.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
//            vAberturaDI.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
//            UClassNotaFiscalEmitida.AbrirQueryDI(vAberturaDI);
//            with Prod.DI.Add do
//            begin
//              // Numero DI
//              nDi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NUMERO.AsString;
//              // Data DI
//              dDi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DI.AsDateTime;
//              // Local Desembarque
//              xLocDesemb := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_LOCAL_DESEMB.AsString;
//              // UF Desmbarque
//              UFDesemb := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_DESEMB.AsString;
//              // Data DI
//              dDesemb := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DESEMB.AsDateTime;
//              // Via de transporte 1 - Marítima; 2 - Fluvial; 3 - Lacustre; 4 - Aérea; 5 - Postal 6 - Ferroviária; 7 - Rodoviária; 8 - Conduto / Rede Transmissão; 9 - Meios Próprios; 10 - Entrada / Saída ficta.
//              tpViaTransp := StrToTipoViaTransp(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VIA_TRANSP.AsString);
//              // valor da AFRMM - Adicional ao Frete para Renovação da Marinha Mercante no caso da via de transporte marítima.
//              vAFRMM := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_AFRMM.AsCurrency;
//              // Forma de importação quanto a intermediação: 1 - Importação por conta própria; 2 - Importação por conta e ordem; 3 - Importação por encomenda;
//              tpIntermedio := StrToTipoIntermedio(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_INTERMEDIO.AsString);
//              // CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
//              CNPJ := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_CNPJ_ADQ.AsString;
//              // Sigla da UF do CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
//              UFTerceiro := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_ADQ.AsString;
//              // informar o código do exportador, usado nos sistemas internos de informação do emitente da NF-e
//              cExportador := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EXPORTADOR.AsString;
//
//              with adi.Add do
//              begin
//                // Número Adição
//                nAdicao := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ADICAO.AsInteger;
//                // Sequencia Adição
//                nSeqAdi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM.AsInteger;
//                // Código fabricante estrangeiro
//                cFabricante := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_COD_FABRICANTE.AsString;
//                // Valor desconto DI
//                vDescDI := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_DESC.AsCurrency;
//                // Número do ato concessório de Drawback quando aplicáve
//                nDraw := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DRAWBACK.AsString;
//              end;
//            end;
//            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
//          end;

      finally
        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');
      end;
    end;
  end;
end;

procedure IncluirNotaFiscal(pGerarNovo: Boolean = False);
var
  vAbertura: TParametro;
begin
  UClassNotaFiscalEmitida.IniciarCadastro('I', vAbertura);
  try
    CarregarDadosXML();
    CarregarItensXML(True);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'T';
  finally
    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'I');
  end;
end;

procedure VerificarSelecao;
var
  vPessoa: Integer;
  vFiltro: String;
  vRegistro: String;
  vIDNota: integer;
begin
  vFiltro := DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filter;
  vRegistro := DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_CHAVE_ACESSO.AsString;
  try
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.DisableControls;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := False;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filter := 'xml_selecionado = ''S''';
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := True;
    if not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.RecordCount > 0) then
      raise Exception.Create('Nenhuma Nota Fiscal foi selecionada.');

    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.First;
    while not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Eof) do
    begin
//      if (DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsString <> '65') then
//      begin
//        if (DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.AsString <> TGlobal.GetInstance.EmpCnpj) then
//          raise Exception.Create('Não é possível importar Notas Fiscais emitidas por outras Empresas.' + sLineBreak +
//                               ' Número: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NUMERO.AsString +
//                               ' Modelo: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsString + ' Série: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SERIE.AsString);
//      end;

      if (DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_AMBIENTE.AsInteger <> TGlobal.getInstance.EmpnWsAmbiente) then
        raise Exception.Create('Não é possível selecionar Notas Fiscais de Ambientes diferente do configurado na empresa.' + sLineBreak +
                             ' Número: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NUMERO.AsString +
                             ' Modelo: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsString + ' Série: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SERIE.AsString);

//      if not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSNAT_OP.AsInteger > 0)then
//        raise Exception.Create('Natureza de operação da nota abaixo não foi informada.' + sLineBreak +
//                             ' Número: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NUMERO.AsString +
//                             ' Modelo: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsString + ' Série: ' + DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SERIE.AsString);

      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Next;
    end;
  finally
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := False;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filter := vFiltro;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := True;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.EnableControls;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Refresh;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Locate('XML_CHAVE_ACESSO', vRegistro);
  end;
end;

procedure ImportarXMLNotasFiscais(pGerarNovo: Boolean = False);
var
  vAbertura: TParametro;
  vCNPJTomador: string;
  vRegistro: TBookmark;
  vObjNatOp: TNaturezaOperacao;
  vIDNota: Integer;
begin
  //Carrega configuração pré-venda
  UClassOrcamento.CarregarConfiguracaoECF;

  if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
  begin
    vCodCliente := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger
  end
  else
  begin
    //Carrega configuração nfc-E
    UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;
    vCodCliente := DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger;
  end;

  if not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Active) then
    Exit;
  vRegistro := DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.GetBookmark;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.DisableControls;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := False;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filter := 'xml_selecionado = ''S''';
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := True;
  try
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.First;
    while not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Eof) do
    begin
      DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Clear;
      vIDNota := UClassNotaFiscalEmitida.VerificarNumeracaoExiste(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsString,
                                                       DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SERIE.AsInteger,
                                                       DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger,
                                                      0);
      if not(vIDNota > 0) then
      begin
        DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.LoadFromString(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_XML.AsString);
        UClassNotaFiscalImportarXML.IncluirNotaFiscal(True);
      end;

      UClassNotaFiscalImportarXML.MoverXmlNFe(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString);
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Next;
    end;
  finally
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.filtered := False;
    if (vRegistro <> nil) and (DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.RecordCount > 0) then
    begin
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.GotoBookmark(vRegistro);
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.FreeBookmark(vRegistro);
    end;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.EnableControls;
  end;
end;

function SomenteNumeros(AString: string): Integer;
var
  i : Integer;
  vCod: string;
begin
  vCod := '';
  for i := 1 to Length(AString) do
    if AString[i] in ['0'..'9'] then
      vCod := vCod + AString[i];

  Result := StrToIntDef(vCod, 0);
end;

function ContemLetras(const Codigo: string): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to Length(Codigo) do
  begin
    if Codigo[I] in ['A'..'Z', 'a'..'z'] then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

 // Configuração
procedure AbrirQueryConf();
begin
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_CONFIG.Close;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_CONFIG.ParamByName('NFC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_CONFIG.Open;
end;

end.

