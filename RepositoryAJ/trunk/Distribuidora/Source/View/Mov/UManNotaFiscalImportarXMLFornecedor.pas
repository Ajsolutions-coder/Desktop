unit UManNotaFiscalImportarXMLFornecedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, JvBaseDlg,
  JvSelectDirectory, cxImageComboBox, cxMaskEdit, cxButtonEdit, Vcl.Buttons,
  pcnConversao, pcnConversaoNFe, UClassNaturezaOperacao, fireDAC.Comp.Client,
  UDMBase, ACBrNFe.Classes, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;


type
  TFrmManNotaFiscalImportarXMLFornecedor = class(TFrmManPadrao)
    Panel2: TPanel;
    lbl1: TLabel;
    Label11: TLabel;
    GroupBox2: TGroupBox;
    chkSelecionarXml: TcxCheckBox;
    edtPesquisa: TcxTextEdit;
    cxgrdXMLs: TcxGrid;
    cxgrdbtblvwXML: TcxGridDBTableView;
    cxgrdbtblvwXMLXML_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_MODELO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_SERIE: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CID_NOME: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_UF: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_VOLUME: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_DT_SAIDA: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_CAMINHO_XML: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_XML: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_TIPO_FRETE: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_IE: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_ENDERECO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_BAIRRO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CID_COD_MUNICIPIO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CEP: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_EMAIL: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_TELEFONE: TcxGridDBColumn;
    cxgrdbclmnXMLEMI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnXMLEMI_NOME: TcxGridDBColumn;
    cxgrdbtblvwXMLPROD_PREDOMINANTE: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    jvsdPastaXml: TJvSelectDirectory;
    cxgrdbtblvwXMLXML_NAT_OP: TcxGridDBColumn;
    cxgrdbtblvwXMLNAT_OP: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_AMBIENTE: TcxGridDBColumn;
    edtPastaXML: TcxButtonEdit;
    lbl2: TLabel;
    Label1: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    Label2: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure edtPastaXMLClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkSelecionarXmlPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    procedure AlterarSelecao(pSel: string);
    procedure ListarXmlsImportacaoFornecedor(pCaminho: String);
    procedure ListarXmlsImportacao(pCaminho: String);
    procedure ImportarXMLNotasFiscaisFornecedor();
    procedure VerificarSelecaoFornecedor;
    procedure IncluirNotaFiscalFornecedor();
    function VerificarNumeracaoExisteFornecedor(pModelo: string; pSerie, pNumero, pId: Integer): Integer;
    procedure CarregarDadosXMLFornecedor(pCFOP: string);
    function CarregarItensXMLFornecedor(): string;
    procedure IncluirProdutoFornecedor(pProd: TProd; pImposto: TImposto);
    procedure IncluirCodigoBarrasFornecedor(pProdId: integer; pCodBarras: string);
    function IncluirEmitenteFornecedor(pEmit: TEmit): Integer;

  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalImportarXMLFornecedor: TFrmManNotaFiscalImportarXMLFornecedor;

implementation

{$R *.dfm}

uses UDMNotaFiscalImportarXML, UClassGlobal, UClassNotaFiscalImportarXML,
  ULoadingNFe, UClassCidade, UDMNotaFiscalRecebida, UClassNotaFiscalRecebida, UClassCliente, UClassTransportador, UClassFornecedor, UClassProduto, UClassCFOP, UDMProduto, UDMNaturezaOperacao, UDMCfop;

procedure TFrmManNotaFiscalImportarXMLFornecedor.AlterarSelecao(pSel: string);
var
  registro: TBookmark;
  I: Integer;
begin
  if not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Active) then
    Exit;
  registro := DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.GetBookmark;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.DisableControls;
  try
    with cxgrdbtblvwXML.ViewData do
    begin
      for I := 0 to RowCount - 1 do
      begin
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Locate('XML_MODELO;XML_SERIE;XML_NUMERO;EMI_CNPJ_CPF',
                                                        VarArrayOf([Rows[I].Values[cxgrdbtblvwXMLXML_MODELO.Index],
                                                                    Rows[I].Values[cxgrdbtblvwXMLXML_SERIE.Index],
                                                                    Rows[I].Values[cxgrdbtblvwXMLXML_NUMERO.Index],
                                                                    Rows[I].Values[cxgrdbclmnXMLEMI_CNPJ_CPF.Index]]),
                                                                    [loCaseInsensitive]);
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Edit;
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SELECIONADO.AsString := pSel;
      end;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.RecordCount > 0) then
    begin
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.GotoBookmark(registro);
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.FreeBookmark(registro);
    end;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.EnableControls;
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.btnConfirmarClick(Sender: TObject);
begin
  try
    VerificarSelecaoFornecedor;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Importando nota fiscai', 'P')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Importando notas fiscais');

    try
      ImportarXMLNotasFiscaisFornecedor;
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.EmptyDataSet;
      ListarXmlsImportacaoFornecedor(edtPastaXML.Text);
    finally
      FreeAndNil(FrmLoadingNFe);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.btnFecharClick(Sender: TObject);
begin
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.CarregarDadosXMLFornecedor(pCFOP: string);
var
  vFornecedor: TFornecedor;
  vTransp: TTransportador;
  vNatOper: TNaturezaOperacao;
  ParametroAbertura: TParametro;
begin
  with (DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
  begin
    FrmLoadingNFe.mmoResposta.Lines.Add('Importanto Nota Fiscal... Número: ' +
                                        IntToStr(Ide.nNF) +
                                        ' Modelo: ' +
                                        IntToStr(Ide.modelo) +
                                        ' Série: ' +
                                        IntToStr(Ide.serie));


    vNatOper := UClassNaturezaOperacao.RetornarDadosNatOp(0, pCFOP);
    try
      if (vNatOper.NopId > 0) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOper.NopId
      else
      begin
        UClassNaturezaOperacao.IniciarCadastro('I', ParametroAbertura);
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESCRICAO.AsString := Trim(Copy(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NAT_OP.AsString, 1, 100));
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESCRICAO_NF.AsString := Trim(Copy(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NAT_OP.AsString, 1, 100));
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_TIPO.AsString := 'E';
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP.AsString := pCFOP;
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESTINATARIO_REMETENTE.AsString := 'F';
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_EMITIR_RECEBER.AsString := 'R';

          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsInteger;

        UClassNaturezaOperacao.FinalizarCadastro('CON', 'I');
      end;
    finally
      FreeAndNil(vNatOper);
    end;

//    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSNAT_OP.AsInteger;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger := Ide.modelo;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := Ide.serie;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := Ide.nNF;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := Ide.dEmi;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := Ide.dSaiEnt;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime := Ide.hSaiEnt;

    // Tipo NFe
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString := TGlobal.GetInstance.iif(Ide.tpNF = tnEntrada, 'E', 'S');
    // Tipo emissão 1 - teNormal, 2 - teContingencia, 3 - teSCAN, 4 - teDPEC, 5 - teFSDA  6 - teSVCAN, 7 - teSVCRS, 8 - teSVCSP, 9 - teOffLine
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsString := TpEmisToStr(Ide.tpEmis);
    // Ambiente
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsString :=  TpAmbToStr(Ide.tpAmb);
    // Finalidade
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString := FinNFeToStr(Ide.finNFe);

    if (Trim(Emit.CNPJCPF) <> EmptyStr) then
    begin
      // Buscar Destinatario pelo XMl e incluir se não encontrar
      vFornecedor := UClassFornecedor.RetornarDadosFornecedor(0, Emit.CNPJCPF);
      try
        if (vFornecedor.ForId > 0) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := vFornecedor.ForId
        else
        begin
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := IncluirEmitenteFornecedor(Emit);
          vFornecedor := UClassFornecedor.RetornarDadosFornecedor(0, Emit.CNPJCPF);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := vFornecedor.ForId
        end;
      finally
        FreeAndNil(vFornecedor);
      end;
    end;

//    // Transportadora - Dados Transportador
//    if (Trim(Transp.Transporta.CNPJCPF) <> EmptyStr) then
//    begin
//      // Buscar Destinatario pelo XMl e incluir se não encontrar
//      vTransp := UClassTransportador.RetornarDadosTransportador(0, Transp.Transporta.CNPJCPF);
//      try
//        if (vTransp.TranspId > 0) then
//          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := vTransp.TranspId
//        else
//          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := UClassNotaFiscalImportarXML.IncluirTransportador(Transp.Transporta);
//      finally
//        FreeAndNil(vTransp);
//      end;
//      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PLACA.AsString           := Transp.veicTransp.placa;
//      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString        := Transp.veicTransp.UF;
//    end;

    // Totais
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat :=  Total.ICMSTot.vBC;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat :=  Total.ICMSTot.vICMS;
      // Partilha ICMS e FCP
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM.AsFloat :=  Total.ICMSTot.vICMSUFRemet;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat :=  Total.ICMSTot.vICMSUFDest;
      // FCP
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsFloat :=  Total.ICMSTot.vFCP;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsFloat :=  Total.ICMSTot.vFCPST;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsFloat :=  Total.ICMSTot.vFCPSTRet;
      // ST
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat :=  Total.ICMSTot.vBCST;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat :=  Total.ICMSTot.vST;
      // Produtos
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat :=  Total.ICMSTot.vProd;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat :=  Total.ICMSTot.vFrete;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat :=  Total.ICMSTot.vSeg;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat :=  Total.ICMSTot.vDesc;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat :=  Total.ICMSTot.vOutro;
    // Imposto devolvido
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 4) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := Total.ICMSTot.vIPIDevol
    else
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := Total.ICMSTot.vIPI;

    // IPI PIS COFINS
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_PIS.AsFloat :=  Total.ICMSTot.vPIS;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_COFINS.AsFloat :=  Total.ICMSTot.vCOFINS;

    // TOTAL
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat := Total.ICMSTot.vNF;


    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := procNFe.chNFe;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := procNFe.nProt;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := procNFe.cStat;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString  := procNFe.xMotivo;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := procNFe.dhRecbto;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].XML;
  end;
end;

function TFrmManNotaFiscalImportarXMLFornecedor.CarregarItensXMLFornecedor(): string;
var
  i: Integer;
  vProduto: TProduto;
  vProdUn: TProdutoUnidade;
  vAberturaItem: TParametro;
  vobjProdCodBarras: TProdutoCodBarras;
  vNatOper: TNaturezaOperacao;
  vCFOP: TCFOP;
begin
  for i := 0 to DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det.Count - 1 do
  begin
    vAberturaItem.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    // Ítens da NFe
    with DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det[i] do
    begin
      UClassNotaFiscalRecebida.IniciarCadastroItem('I', vAberturaItem);
      try
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger :=  Prod.nItem;

        if not Assigned(FrmLoadingNFe) then
          FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Importando item ' + FormatFloat('0000', Prod.nItem), 'P')
        else
          FrmLoadingNFe.mmoResposta.Lines.Add('Importando item ' + FormatFloat('0000', Prod.nItem));


        vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Prod.cEANTrib, True);
        try
          if (vobjProdCodBarras.PrdcProduto > 0) then
          begin
            Prod.cProd := inttostr(vobjProdCodBarras.PrdcProduto);
          end
          else
          begin
            if (Length(Trim(Prod.cProd)) > 8) then
            begin
              vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Prod.cProd, True);
              if (vobjProdCodBarras.PrdcProduto > 0) then
                Prod.cProd := inttostr(vobjProdCodBarras.PrdcProduto);
            end;

            vProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(Prod.cProd, 0), 0, '', False);
            try
              if not(vProduto.PrdID > 0) then
              begin
                IncluirProdutoFornecedor(Prod, Imposto);

                vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Prod.cProd, True);
                try
                  if (vobjProdCodBarras.PrdcProduto > 0) then
                  begin
                    Prod.cProd := inttostr(vobjProdCodBarras.PrdcProduto);
                  end
                finally
                  FreeAndNil(vobjProdCodBarras);
                end;
              end
            finally
              FreeAndNil(vProduto);
            end;
          end;
        finally
          FreeAndNil(vobjProdCodBarras);
        end;

        vProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(Prod.cProd, 0), 0, '', False);
        try
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger := vProduto.PrdID
        finally
          FreeAndNil(vProduto);
        end;

        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString :=    Prod.xProd;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString       :=    Prod.NCM;

        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString      :=  Prod.CFOP;

        Result := Prod.CFOP;

        vNatOper := UClassNaturezaOperacao.RetornarDadosNatOp(0, Prod.CFOP);
        try
          if (vNatOper.NopId > 0) then
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOper.NopId
          else
          begin
            vCFOP := UClassCFOP.RetornarDadosCFOP(Prod.CFOP);
            try
              if (vCFOP.CfopCodigo = EmptyStr) then
              begin
                UClassCFOP.IniciarCadastro('I', ParametroAbertura);
                  DMCFOP.fdqryTB_CFOPCFOP_CODIGO.AsString := Prod.CFOP;
                UClassCFOP.FinalizarCadastro('CON', 'I');
              end;
            finally
              FreeAndNil(vCFOP);
            end;

            UClassNaturezaOperacao.IniciarCadastro('I', ParametroAbertura);
              DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESCRICAO.AsString := Trim(Copy(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NAT_OP.AsString, 1, 100));
              DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESCRICAO_NF.AsString := Trim(Copy(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NAT_OP.AsString, 1, 100));
              DMNaturezaOperacao.fdqryTB_NAT_OPNOP_TIPO.AsString := 'E';
              DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP.AsString := Prod.CFOP;
              DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESTINATARIO_REMETENTE.AsString := 'F';
              DMNaturezaOperacao.fdqryTB_NAT_OPNOP_EMITIR_RECEBER.AsString := 'R';

              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsInteger;

            UClassNaturezaOperacao.FinalizarCadastro('CON', 'I');
          end;
        finally
          FreeAndNil(vNatOper);
        end;

        // Unidade
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString :=  'UN';

        vProdUn := UClassProduto.RetornarDadosProdutoUnidade(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger,
                                                             'UN');
        try
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency  := vProdUn.PrduQuantidade;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString   := vProdUn.PrduFatorConversao;
        finally
          FreeAndNil(vProdUn);
        end;

        // Quantidade
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat := Prod.qCom;
          // Unitario
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat  := Prod.vUnCom;

        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat :=  Prod.vProd;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat :=  Prod.vDesc;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat :=  Prod.vOutro;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat :=  Prod.vFrete;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat :=  Prod.vSeg;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString :=    Prod.CEST;

        with Imposto do
        begin
          // ICMS
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString := OrigToStr(ICMS.orig);
          // Se CRT = 1 - SIMPLES NACIONAL
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString       := CSOSNIcmsToStr(ICMS.CSOSN);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsFloat := ICMS.pCredSN;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat := ICMS.vCredICMSSN;
          // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := CSTICMSToStr(ICMS.CST);

          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat := ICMS.vBC;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat := ICMS.pICMS;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat := ICMS.vICMS;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat := ICMS.pRedBC;

          // ICMS ST
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat := ICMS.vBCST;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := ICMS.pICMSST;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := ICMS.vICMSST;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat := ICMS.pMVAST;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat := ICMS.pRedBCST;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat := ICMS.vBCST;

          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsFloat := ICMS.vBCFCP;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsFloat := ICMS.pFCP;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat := ICMS.vFCP;

          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsFloat := ICMS.vBCFCPST;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat := ICMS.pFCPST;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat := ICMS.vFCPST;

          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsFloat := ICMS.vBCFCPSTRet;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsFloat := ICMS.pFCPSTRet;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat := ICMS.vFCPSTRet;

          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PERC_ST.AsFloat := ICMS.pST;

          // Partilha ICMS
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := ICMSUFDest.vBCUFDest;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat := ICMSUFDest.pICMSUFDest;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsFloat := ICMSUFDest.pICMSInter;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat := ICMSUFDest.vICMSUFDest;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat := ICMSUFDest.vICMSUFRemet;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsFloat := ICMSUFDest.pICMSInterPart;
          // IPI
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString := CSTIPIToStr(IPI.CST);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat := IPI.vBC;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat := IPI.pIPI;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat := IPI.vIPI;

          // PIS CONFINS
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := CSTPISToStr(PIS.CST);
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat := PIS.vBC;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat := PIS.pPIS;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat := PIS.vPIS;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := CSTCOFINSToStr(COFINS.CST);
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat := COFINS.vBC;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat := COFINS.pCOFINS;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat := COFINS.vCOFINS;
        end;
      finally
        UClassNotaFiscalRecebida.FinalizarCadastroItem('CON', 'I');
      end;
    end;
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.chkSelecionarXmlPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if chkSelecionarXml.Checked then
      AlterarSelecao('S')
    else
      AlterarSelecao('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.edtPastaXMLClick(Sender: TObject);
begin
  inherited;
  try
    if (jvsdPastaXml.Execute) then
    begin
      edtPastaXML.Text := jvsdPastaXml.Directory;

      //Tela de Aguarde
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Listando notas fiscais', 'P')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Listando notas fiscais');

      try
        ListarXmlsImportacaoFornecedor(jvsdPastaXml.Directory);
      finally
        FreeAndNil(FrmLoadingNFe);
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Close;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Caption := 'Importar [F12]';
  btnCancelar.Visible := False;
  btnConfirmar.Visible := True;
  btnFechar.Visible := True;
  edtDataInicial.SetFocus;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.ImportarXMLNotasFiscaisFornecedor;
var
  vAbertura: TParametro;
  vCNPJTomador: string;
  vRegistro: TBookmark;
  vObjNatOp: TNaturezaOperacao;
  vIDNota, vCodFor, vContador: Integer;
  vFornecedor: TFornecedor;
begin
  if not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Active) then
    Exit;

  vRegistro := DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.GetBookmark;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.DisableControls;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := False;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filter := 'xml_selecionado = ''S''';
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Filtered := True;
  try
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.First;
    vContador := 0;
    while not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Eof) do
    begin
      DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Clear;

      vContador := vContador + 1;

      FrmLoadingNFe.lblAguarde.Caption := 'Aguarde... ' +
                                          IntToStr(vContador) +
                                          ' de ' +
                                          IntToStr(cxgrdbtblvwXML.ViewData.RecordCount);

      if (Trim(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.AsString) <> EmptyStr) then
      begin
        // Buscar Destinatario pelo XMl e incluir se não encontrar
        vFornecedor := UClassFornecedor.RetornarDadosFornecedor(0, DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.AsString);
        try
          if (vFornecedor.ForId > 0) then
            vCodFor := vFornecedor.ForId;
        finally
          FreeAndNil(vFornecedor);
        end;
      end;

      vIDNota := VerificarNumeracaoExisteFornecedor(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsString,
                                                    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SERIE.AsInteger,
                                                    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger,
                                                    vCodFor);
      if not(vIDNota > 0) then
      begin
        DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.LoadFromString(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_XML.AsString);
        IncluirNotaFiscalFornecedor;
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

procedure TFrmManNotaFiscalImportarXMLFornecedor.IncluirCodigoBarrasFornecedor(pProdId: integer; pCodBarras: string);
begin
  UClassProduto.AbrirQueryCodBarras(pProdId);

  DMProduto.fdqryLISTA_CODIGO_BARRAS.Insert;
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_SEQUENCIA.AsInteger := SequencialProdutoCodBarras(pProdId,
                                                                                           DMProduto.fdtrnsProduto);
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRODUTO.AsInteger := pProdId;
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_COD_BARRAS.AsString := pCodBarras;

  if (DMProduto.fdqryLISTA_CODIGO_BARRAS.RecordCount = 0) then
    DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRINCIPAL.AsString := 'S'
  else
    DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRINCIPAL.AsString := 'N';

  DMProduto.fdqryLISTA_CODIGO_BARRAS.Post;
end;

function TFrmManNotaFiscalImportarXMLFornecedor.IncluirEmitenteFornecedor(pEmit: TEmit): Integer;
var
  vFornecedor: TFornecedor;
begin
  vFornecedor := TFornecedor.Create;
  try
    vFornecedor.ForRSocialNome     := pEmit.xNome;
    vFornecedor.ForCnpjCpf         := pEmit.CNPJCPF;
    vFornecedor.ForIeRg            := pEmit.IE;
    vFornecedor.ForEndereco        := pEmit.EnderEmit.xLgr;
    vFornecedor.ForNumero          := pEmit.EnderEmit.nro;
    vFornecedor.ForComplemento     := pEmit.EnderEmit.xCpl;
    vFornecedor.ForBairro          := pEmit.EnderEmit.xBairro;
    vFornecedor.ForCidade          := UClassCidade.RetornarDadosCidade(0, IntToStr(pEmit.EnderEmit.cMun));
    vFornecedor.ForCep             := IntToStr(pEmit.EnderEmit.CEP);
    vFornecedor.ForTelefone        := pEmit.EnderEmit.fone;
    vFornecedor.ForDtCadastro      := getDate;
    vFornecedor.ForStatus := 'A';
    if (Length(vFornecedor.ForCnpjCpf) = 11) then
      vFornecedor.ForTipoPessoa := 'F'
    else
      vFornecedor.ForTipoPessoa := 'J';

    UClassFornecedor.IncluirFornecedor(vFornecedor, DMBase.fdtrnsBase);
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.IncluirNotaFiscalFornecedor;
var
  vAbertura: TParametro;
begin
  UClassNotaFiscalRecebida.IniciarCadastro('I', vAbertura);
  try
    CarregarDadosXMLFornecedor(CarregarItensXMLFornecedor);

    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  finally
    UClassNotaFiscalRecebida.FinalizarCadastro('CON', 'I');
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.IncluirProdutoFornecedor(pProd: TProd; pImposto: TImposto);
var
  vAbertura: TParametro;
  vProdCodBarras: TProdutoCodBarras;
  vPordId: Integer;
begin
  vAbertura.pInteger01 := 0;//StrToInt(pProd.cProd);

  UClassProduto.IniciarCadastro('I', vAbertura);
  try
    // Produto
    vPordId := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;

    DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString := pProd.xProd;
    DMProduto.fdqryTB_PRODUTOPRD_UN_VENDA.AsString := UpperCase(pProd.uCom);
    DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := pProd.NCM;
    DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N';
    DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := pProd.vUnCom;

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
    UClassProduto.FinalizarCadastro('CON', 'I');
  end;

  try
    vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(pProd.cProd), True);
    try
      if (vProdCodBarras.PrdcProduto > 0) then
        Exit;
    finally
      FreeAndNil(vProdCodBarras);
    end;

    IncluirCodigoBarrasFornecedor(vPordId, Trim(pProd.cProd));
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.ListarXmlsImportacao(pCaminho: String);
begin

end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.ListarXmlsImportacaoFornecedor(pCaminho: String);
var
  SR: TSearchRec;
  I, j: integer;
  vCidade: TCidade;
  vDataXml: TDate;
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
        with (DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
        begin
          vDataXml := ide.dEmi;
          if ((vDataXml >= edtDataInicial.Date) and (vDataXml <= edtDataFinal.Date)) then
          begin
            DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Insert;

              FrmLoadingNFe.mmoResposta.Lines.Add('Abrindo Nota Fiscal... Número: ' +
                                                   IntToStr(Ide.nNF) +
                                                   ' Modelo: ' +
                                                   IntToStr(Ide.modelo) +
                                                   ' Série: ' +
                                                   IntToStr(Ide.serie));

              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString   := pCaminho + '\' +sr.Name;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_XML.AsString           := DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Items[0].XML;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_AMBIENTE.AsString      :=  TpAmbToStr(Ide.tpAmb);
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_MODELO.AsInteger       := Ide.modelo;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SERIE.AsInteger        := Ide.serie;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger       := Ide.nNF;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_NAT_OP.AsString        := Ide.natOp;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSNAT_OP.AsInteger           := UClassNotaFiscalImportarXML.BuscarNatOp(Ide.natOp);
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_CHAVE_ACESSO.AsString  := procNFe.chNFe;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_DT_SAIDA.AsDateTime    := Ide.dSaiEnt;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_VALOR_TOTAL.AsCurrency := Total.ICMSTot.vNF;

              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_TIPO_FRETE.AsString    := modFreteToStr(Transp.modFrete);
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSEMI_NOME.AsString          := Emit.xNome;
              vCidade := UClassCidade.RetornarDadosCidade(0, IntToStr(Emit.EnderEmit.cMun));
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
              vCidade := UClassCidade.RetornarDadosCidade(0, IntToStr(Dest.EnderDest.cMun));
              try
                DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CIDADE.AsInteger  := vCidade.CidId;
              finally
                FreeAndNil(vCidade);
              end;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_UF.AsString            := Dest.EnderDest.UF;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CNPJ_CPF.Asstring      := Dest.CNPJCPF;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_FANTASIA.AsString      := Dest.xNome;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_IE_RG.AsString         := Dest.IE;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_ENDERECO.AsString      := Dest.EnderDest.xLgr;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_NUMERO.AsString        := Dest.EnderDest.nro;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_COMPLEMENTO.AsString   := Dest.EnderDest.xCpl;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_BAIRRO.AsString        := Dest.EnderDest.xBairro;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CID_COD_MUNICIPIO.AsString := IntToStr(Dest.EnderDest.cMun);
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CEP.AsString           := IntToStr(Dest.EnderDest.CEP);
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_TELEFONE.AsString      := Dest.EnderDest.fone;
              DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSDEST_CID_NOME.AsString      := Dest.EnderDest.xMun;

            DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Post;
          end;
        end;
      end;
    end;
    DMNotaFiscalImportarXML.ACBrNFeNota.NotasFiscais.Clear;
    I := FindNext(SR);
  end;
end;

function TFrmManNotaFiscalImportarXMLFornecedor.VerificarNumeracaoExisteFornecedor(pModelo: string; pSerie, pNumero, pId: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('     coalesce(tb_nota_fiscal.nf_id, 0) as id     ');
    Query.SQL.Add(' from tb_nota_fiscal                                     ');
    Query.SQL.Add('    left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');
    Query.SQL.Add('    left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)  ');
    Query.SQL.Add(' where                                                   ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_empresa = :nf_empresa)         ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('      (                                                  ');
    Query.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber <> ''R'') ');
    Query.SQL.Add('        or                                                  ');
    Query.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber is null)  ');
    Query.SQL.Add('       )                                                    ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_fornecedor = :nf_id)           ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_modelo = :nf_modelo)           ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_serie = :nf_serie)             ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_numero = :nf_numero)           ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal_nfe.nfe_ambiente = :nfe_ambiente) ');


    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pID;
    Query.ParamByName('nf_modelo').AsString := pModelo;
    Query.ParamByName('nf_serie').AsInteger := pSerie;
    Query.ParamByName('nf_numero').AsInteger := pNumero;
    Query.ParamByName('nfe_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    Result := Query.FieldByName('id').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManNotaFiscalImportarXMLFornecedor.VerificarSelecaoFornecedor;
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

end.
