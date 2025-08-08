unit UPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ExtCtrls, Vcl.Imaging.jpeg,
  cxImage, cxDBEdit, cxListBox, dxGDIPlusClasses, Vcl.StdCtrls, db, UClassGlobal, UClassProduto,
  cxTextEdit, cxCurrencyEdit, Vcl.ComCtrls, UClassECF, ACBrDevice,
  ACBrBase, ACBrLCB, MMSystem, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, ACBrTEFD, ACBrECF,
  ACBrAAC, ACBrPAF, ACBrEAD,  ACBrBAL,
  ACBrTEFDClass, ACBrUtil, Vcl.DBCGrids, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxImageComboBox;

type
  TFrmPrincipal = class(TForm)
    tmrDataHora: TTimer;
    pnlPrincipal: TPanel;
    lblMensagem: TLabel;
    pnlCupom: TPanel;
    pnlFundo: TPanel;
    pnlFotoProduto: TPanel;
    imgProduto: TImage;
    pnlInformacaoProduto: TPanel;
    imgProdutoDescricao: TImage;
    lblProduto: TLabel;
    pnlMensagem: TPanel;
    pnlVendaItem: TPanel;
    lbl1: TLabel;
    statPrincipal: TStatusBar;
    listaCupomProdutos: TcxListBox;
    pnlTotais: TPanel;
    pnlMenuAjuda: TPanel;
    pnlAbrirGaveta: TPanel;
    imgAbrirGaveta: TImage;
    lblAbrirGaveta: TLabel;
    pnlAcrescimoItem: TPanel;
    imgAcrescimoItem: TImage;
    lblAcrescimoItem: TLabel;
    pnlCancelaItem: TPanel;
    imgCancelarItem: TImage;
    lblCancelarItem: TLabel;
    pnlCancelaCupom: TPanel;
    imgCancelarCupom: TImage;
    lblCancelarCupom: TLabel;
    pnlDescontoItem: TPanel;
    imgDescontoItem: TImage;
    lblDescontoItem: TLabel;
    pnlFechaCaixa: TPanel;
    imgFechaCaixa: TImage;
    lblFechaCaixa: TLabel;
    pnlLeituraX: TPanel;
    imgLeituraX: TImage;
    lblLeituraX: TLabel;
    pnlReducaoZ: TPanel;
    Image1: TImage;
    lblReducaoZ: TLabel;
    pnlSangria: TPanel;
    Image2: TImage;
    lblSangria: TLabel;
    pnlSuprimento: TPanel;
    Image3: TImage;
    lblSuprimento: TLabel;
    pnlSair: TPanel;
    Image4: TImage;
    pnlPesoBalanca: TPanel;
    Image5: TImage;
    lblPesoBalanca: TLabel;
    pnlProcuraProduto: TPanel;
    Image6: TImage;
    lblProcuraProduto: TLabel;
    edtProdutoID: TEdit;
    edtQtd: TEdit;
    tmrVendeItem: TTimer;
    AcBrFilaCodBarrasFila: TACBrLCB;
    lblMenuFiscal: TLabel;
    Label1: TLabel;
    lblSintegraSped: TLabel;
    lblNotaSerieD: TLabel;
    pnlSairSistema: TPanel;
    img1: TImage;
    lbl6: TLabel;
    lbl7: TLabel;
    imgLogo: TImage;
    lblCabecalho2: TLabel;
    lblCabecalho3: TLabel;
    lblCabecalho4: TLabel;
    pnlVolumes: TPanel;
    lbl2: TLabel;
    cxdbcrncydtFC_VOLUME: TcxDBCurrencyEdit;
    pnl2: TPanel;
    lbl3: TLabel;
    cxdbcrncydtFC_TOTAL_CUPOM: TcxDBCurrencyEdit;
    pnlTEFAdm: TPanel;
    img2: TImage;
    lbl4: TLabel;
    cxstylrpstry1: TcxStyleRepository;
    cxstyl1: TcxStyle;
    procedure edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure listaCupomProdutosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tmrDataHoraTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure AcBrFilaCodBarrasFilaLeCodigo(Sender: TObject);
    procedure tmrVendeItemTimer(Sender: TObject);
    procedure FormShortCut(var Msg: TWMKey; var Handled: Boolean);
    procedure dbedtFC_TOTAL_CUPOMPropertiesChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtProdutoIDKeyPress(Sender: TObject; var Key: Char);
    procedure statPrincipalDrawPanel(StatusBar: TStatusBar; Panel: TStatusPanel;
      const [Ref] Rect: TRect);
  private
    { Private declarations }
    procedure AbrirloginSistema();
    procedure ImprimirItemNaTela(pObjProduto: TProduto);
    procedure ImprimirCabecalhoCupomNaTela();
    procedure ImprimirAcrescimoItem();
    procedure CarregarCupom();
    procedure LiberarCaixa();
    procedure MostraDadosProduto(pObjProduto: Tproduto);
    procedure FinalizarCupom();
    procedure FecharSistema();
    procedure CancelaItemCupom();
    procedure AlterarQuantidade();
    procedure DescontoItem(pValorItem, pQtde, pUnitario: Currency);
    procedure AcrescimoItem(pValorItem, pQtde, pUnitario: Currency);
    procedure VerificarUltimoCupomDigitando() ;
    procedure ReducaoZ();
    procedure VerificarUltimoReducaoZ();
    procedure AbrirTelaPesquisaProduto;
    procedure CancelarOperacao;
    function LerPesoBalanca(): Boolean;
    procedure ImprimirSuprimento();
    procedure ImprimirSangria();
    procedure MostrarMensagemErro();
    procedure VerificaInicioDia();
    procedure PreparaMenuAjuda();
    procedure VenderOrcamento();
    procedure FechamentoCaixa();
    procedure AtualizarGT();
    procedure SintegraSpedFiscal();
    procedure NotaFiscalVendaConsumidor();
    procedure AbrirTEF();
    procedure AbrirTEF_ADM();
    procedure AbrirTelaMesa();
    procedure VerificarEstadoECF();
    var
      vPodeFechar, fCancelado: Boolean;
      vTempoStatus: Integer;

  public
    { Public declarations }
    procedure CarregarParametrosSistema();
    procedure CarregarLogomarca();
    procedure CancelarCupomFiscal(pRestaurante: Boolean = False);
    function VerificarPermissao(pPermissao: string): Boolean;
    procedure AbrirCupomFiscal();
    procedure VenderProduto(pAcao, pCodigo, pImportado: string; vQtdeVendida: Currency; pApenasCodBarras: Boolean; pSeqConv: Integer = 0; pComanda: Integer = 0; pVendedor: Integer = 0);
    procedure ImprimirDescontoItem();
    procedure DescontoItemOrcamento(pValor: Currency; pSeq: Integer = 0);
    procedure AcrescimoItemOrcamento(pValor: Currency; pSeq: Integer = 0);
    procedure ImprimirItemCanceladoNaTela(pItem: integer);

    var
      vECFStatus, vIndAcreDescOrcamento: string;
      vStatusECF: TACBrECFEstado;
      vNotaSerieD, vNumeroOrcamento, vNumeroComanda: Integer;
      vVlrAcreDescOrcamento: Currency;
      vDataSerieD: TDate;
      vTEFConectado: Boolean;

  end;

var
  FrmPrincipal: TFrmPrincipal;
  vAbertura: TParametro;
  vIDCupomFiscalDig, vECF: Integer; // Variavel que vai receber id do ultimo cupom caso esteja aberto;
  vECFConfigurada, vPediSuprimento, vECFFiscal, vVendendo, vCancelandoItem: Boolean;
  ParametroAbertura: TParametro;
  vEstoqueNegativo: string;

implementation

{$R *.dfm}

uses UDMCupomFiscal, ULogin, UClassCupomFiscal,
  UFrmPesquisaCupomItem, UFrmFinalizarCupom, UDMBase,
  UFrmPesquisaCliente, UFrmManLiberaAcao, UClassConfiguracao,
  UFrmSuprimentoSangria, UFrmMensagemSistema,
  UFrmManVendaOrcamento,  UManFechamentoCaixa,
  UFrmDescontoAcrescimo, UManSintegraSpedFiscal,
  UManNotaSerieD, UClassNotaSerieD, UDMNotaSerieD, UFrmFinalizarCupomTEF,
  UFrmCupomPesquisaProduto, UManExibeMenu, UManObtemCampo, UFrmManMapaMesaTouch, UManCancelaItem;

procedure TFrmPrincipal.AbrirCupomFiscal;
begin
  //Se estiver tudo certo abre o cupom
  vAbertura.pInteger01 := vECF;
  vAbertura.pInteger04 := vNotaSerieD;
  vAbertura.pData01    := vDataSerieD;
  //Se query não estiver em inserção ou edição é necessario iniciar novo cupom
  if not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL.State in [dsInsert, dsEdit]) then
  begin
    if not(DMCupomFiscal.ECFImpressora.ECF.AguardandoResposta) then
    begin
      VerificarEstadoECF;
      lblMensagem.Caption := 'Abrindo Cupom Fiscal.';
      UClassCupomFiscal.IniciarCupom('I', vAbertura);
      ImprimirCabecalhoCupomNaTela;
      lblMenuFiscal.Enabled := False;
      lblSintegraSped.Enabled := False;
      if (vNotaSerieD > 0) then
      begin
        lblNotaSerieD.Visible := True;
        lblNotaSerieD.Caption := '    Emitindo Nota Fiscal de Venda a Consumidor: ' + FormatFloat('000,000', vNotaSerieD);
        vAbertura.pInteger01 := vNotaSerieD;
        vAbertura.pData01    := vDataSerieD;
        UClassNotaSerieD.IniciarCadastro('I', vAbertura);
      end;
    end;
  end;
end;

procedure TFrmPrincipal.AbrirloginSistema;
begin
  FrmLogin := TFrmLogin.Create(Self);
  try
    try
      if (FrmLogin.ShowModal <> mrOk) then
      begin
        Application.Terminate;
      end
      else
      begin
        CarregarParametrosSistema;
      end;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
        Self.Close;
      end;
    end;
  finally
    FreeAndNil(FrmLogin);
  end;
end;

procedure TFrmPrincipal.AbrirTEF;
var
  vRetorno: Integer;
  vLinha1, vLinha2: AnsiString;
begin
  //Ativa o TEF
  if (TConfiguracaoECF.GetInstance.ECFTemTEF = 'S') then
  begin
    frmMensagemSistema.lblMensagem.Caption := 'Aguarde. Inicializando o TEF.';
    frmMensagemSistema.lblMensagem.Refresh;
    if not (UClassECF.ConfiguraTEF) then
    begin
      vTEFConectado := False;
      UClassCupomFiscal.MostrarMensagem('Problema ao inicializar o TEF. Tecle ESC.');
    end
    else
    begin
      vTEFConectado := True;
      //Mensagem do visor pinpad
      if (TConfiguracaoECF.GetInstance.ECFTEF_Porta_PinPad > 0)  then
      begin
        vLinha1 := TGlobal.GetInstance.PosPrinterCentralizar(TConfiguracaoECF.GetInstance.ECFTEF_Visor_Linha_1, 16);
        vLinha2 := TGlobal.GetInstance.PosPrinterCentralizar(TConfiguracaoECF.GetInstance.ECFTEF_Visor_Linha_2, 16);
        vRetorno := DMCupomFiscal.ECFTransacaoTEF.TEFCliSiTef.DefineMensagemPermanentePinPad(sLineBreak +
                                                                                             vLinha1 +
                                                                                             sLineBreak +
                                                                                             vlinha2);
      end;
    end;
  end;
end;

procedure TFrmPrincipal.AbrirTEF_ADM;
var
  vClisitef: Integer;
begin
  vClisitef := 4;
  if not(DMCupomFiscal.ECFTransacaoTEF.ADM(TACBrTEFDTipo(vClisitef))) then
    UClassCupomFiscal.MostrarMensagem('Falha ao executar ADM');
end;

procedure TFrmPrincipal.AbrirTelaMesa;
begin
  if (vECFStatus = 'LIBERADO') then
  begin
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsString = EmptyStr) then
    begin
      if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
      begin
        Application.CreateForm(TfrmManMapaMesaTouch, frmManMapaMesaTouch);
        try
          if (frmManMapaMesaTouch.ShowModal = mrOk) then
            FreeAndNil(frmManMapaMesaTouch);
        finally
          FreeAndNil(frmManMapaMesaTouch);
        end;
      end;
    end;
  end;
end;

procedure TFrmPrincipal.AbrirTelaPesquisaProduto;
var
  vSqlPadraoPesquisa: string;
begin
  try
    try
      vSqlPadraoPesquisa := DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Text;
      //Application.CreateForm(TFrmCupomPesquisaProduto, FrmCupomPesquisaProduto);
      if (FrmCupomPesquisaProduto.ShowModal = mrOk) then
      begin
        // Vende o item pesquisado
        if (vCancelandoItem) then
        begin
          if (edtQtd.Text = '-') and (DMCupomFiscal.fdqryPESQUISAR_PRODUTOPRD_ID.AsString <> EmptyStr) then
          begin
            edtProdutoID.Text := DMCupomFiscal.fdqryPESQUISAR_PRODUTOPRD_ID.AsString;
            CancelaItemCupom();
          end;
        end
        else
          VenderProduto('ID', DMCupomFiscal.fdqryPESQUISAR_PRODUTOPRD_ID.AsString, 'N', StrToCurr(edtQtd.text), False)
      end;
    finally
      UClassCupomFiscal.FecharQueryPesquisaProduto;
      DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Text := vSqlPadraoPesquisa;
      UClassCupomFiscal.AbrirQueryListaItemVendidos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TFrmPrincipal.AcBrFilaCodBarrasFilaLeCodigo(Sender: TObject);
begin
  TmrVendeItem.Enabled := True;
end;

procedure TFrmPrincipal.AcrescimoItem(pValorItem, pQtde, pUnitario: Currency);
begin
  try
    ParametroAbertura.pString01 := 'Acréscimo no Item';
    ParametroAbertura.pString02 := CurrToStr(pValorItem);
    ParametroAbertura.pString03 := 'Item';
    ParametroAbertura.pString04 := CurrToStr(pQtde);
    ParametroAbertura.pString05 := CurrToStr(pUnitario);
    FrmDescontoAcrescimo := TFrmDescontoAcrescimo.Create(Self, '', ParametroAbertura);
    if (FrmDescontoAcrescimo.ShowModal = mrOk) then
    begin
      // Aplicar Desconto
      UClassCupomFiscal.AcrescimoDescontoCupomFiscalItem('A',
                                                         FrmDescontoAcrescimo.vIndicador,
                                                         FrmDescontoAcrescimo.vValor,
                                                         (UClassCupomFiscal.SequencialCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger,
                                                                                                     DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) - 1));

      // Calcular Total Cupom
      UClassCupomFiscal.CalcularCupomFiscal;
      // Imprimir Acréscimo
      ImprimirAcrescimoItem();
    end;
  finally
    FreeAndNil(FrmDescontoAcrescimo);
  end;
end;

procedure TFrmPrincipal.AcrescimoItemOrcamento(pValor: Currency; pSeq: Integer = 0);
begin
  try
    // Aplicar Desconto
    UClassCupomFiscal.AcrescimoDescontoCupomFiscalItem('A',
                                                       '$',
                                                       pValor,
                                                       pSeq);
    // Calcular Total Cupom
    UClassCupomFiscal.CalcularCupomFiscal;
    // Imprimir Acréscimo
    ImprimirAcrescimoItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmPrincipal.AlterarQuantidade;
var
  vNovaQtd: string;
begin
  //if Key = #42 then begin {* pressionado}
  if (Trim(edtProdutoID.Text) = '') then
  begin
    edtProdutoID.Text := '';
    edtProdutoID.SetFocus;
    Exit;
  end;

  vNovaQtd := FormatFloat('0.000',strtoFloat(edtProdutoID.Text));
  edtQtd.Text :=  vNovaQtd;

  if StrToFloat(edtQtd.Text) <= 0 then
    edtQtd.Text := '1,000';

  edtProdutoID.Clear;
  keybd_event(VK_BACK, 0, 0, 0);
end;

procedure TFrmPrincipal.AtualizarGT;
begin
  DMCupomFiscal.ECFAAC.SalvarArquivo;
end;

procedure TFrmPrincipal.CancelaItemCupom();
var
  vObjProduto: TProduto;
  vObjCodBarras : TProdutoCodBarras;
  pSeqItem, vProdutoId: Integer;
  vProdutoDigitado: string;
begin
  vProdutoId       := 0;
  vProdutoDigitado := Trim(edtProdutoID.Text);
  if not((vProdutoDigitado <> EmptyStr)) then
    Exit;
  try
    try
      //Limpo a variavel
      pSeqItem := 0;
      //Verifico se o produto é de balança
      if (Length(vProdutoDigitado) >= 13) then
        vProdutoId := UClassCupomFiscal.VerificaSeProdutoBalanca(vProdutoDigitado);

      //Buscar Id do produto pelo Codigo de barras
      if (vProdutoId = 0) then
      begin
        vObjCodBarras := UClassProduto.RetonarProdutoCodBarras(vProdutoDigitado);
        vProdutoId := vObjCodBarras.PrdcProduto;
      end;

      //Se não encontrar pelo cod barras busca pelo ID
      if (vProdutoId = 0) then
        vProdutoId := StrToIntDef(vProdutoDigitado, 0);

      //Abrir Query Filtrando
      UClassCupomFiscal.AbrirQueryPesquisaCupomItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger, vProdutoId);

      //Se encontrar algo faz o processo
      if (DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.RecordCount > 0) then
      begin
        //if (MessageDlg('Tem certeza que deseja cancelar item do Cupom Fiscal?', mtConfirmation, mbYesNo,0) = mrYes) then
        //begin
          if (DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.RecordCount > 1) then
          begin
            try
              //Abre tela para finalizar Cupom
              if (frmPesquisaCupomItem.ShowModal = mrOk) then
              begin
               //Guardar item escolhido para o cancelamento
               pSeqItem := DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEMCFII_SEQUENCIAL.AsInteger;
               //Mostra Mensagem
               lblMensagem.Caption := 'Cancelando Item do Cupom';
              end;
            finally
              FreeAndNil(FrmFinalizarCupom);
            end;
          end
          else
          begin
            lblMensagem.Caption := 'Cancelando Item do Cupom';
            pSeqItem := DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEMCFII_SEQUENCIAL.AsInteger;
          end;
          if (pSeqItem > 0) then
          begin
            //Cancelo o item digitado
            UClassCupomFiscal.CancelarCupomFiscalItem(pSeqItem);
            if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
              UClassNotaSerieD.CancelarSerieDItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger, pSeqItem);
            ImprimirItemCanceladoNaTela(pSeqItem);
            UClassCupomFiscal.CalcularCupomFiscal;
          end;
        //end;
      end
      else
        MessageDlg('Produto não encontrado. Tente Novamente.   ', mtWarning, [mbOK], 0);
    finally
      UClassCupomFiscal.FecharQueryPesquisaCupomItem;
      vCancelandoItem := False;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
  //Limpo a tela
  CancelarOperacao;
  AbrirTelaMesa;
end;

procedure TFrmPrincipal.CancelarCupomFiscal(pRestaurante: Boolean);
begin
  try
    UClassCupomFiscal.CancelarCupomFiscal(vECF);
    lblMensagem.Caption := 'Último Cupom Cancelado!';
    lblNotaSerieD.Visible := False;
    vNotaSerieD := 0;
    vDataSerieD := 0;

    //Cancelo as transações que ficaram pendentes
    if (TConfiguracaoECF.GetInstance.ECFTemTEF = 'S') then
      DMCupomFiscal.ECFTransacaoTEF.CancelarTransacoesPendentes;

    // Liberar caixa
    LiberarCaixa();
    // Quando for restaurante
    if (pRestaurante = False) then
      AbrirTelaMesa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCupomFiscal.fdqryTB_CUPOM_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmPrincipal.CancelarOperacao;
begin
  edtQtd.Text := '1,000';
  edtProdutoID.Clear;
  lblProduto.Caption := '';
  edtProdutoID.SetFocus;
  vVendendo := False;
  CarregarLogomarca;
  imgProduto.Visible := False;
  imgLogo.Visible    := True;
  vCancelandoItem    := False;
  vTipoAcao.pString01 := EmptyStr;
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency = 0) then
    lblProduto.Caption := 'Caixa Livre'
  else
    lblProduto.Caption := 'Próximo Produto';
  if (vECFStatus = 'DESLIGADO') then
  begin
    lblProduto.Caption := 'Frente Fiscal Inoperante';
    lblMensagem.Caption := 'Impressora desligada ou sem comunicação.';
  end;
end;

procedure TFrmPrincipal.CarregarCupom;
var
  vObjProduto: TProduto;
begin
  // Abrir Querys
  vAbertura.pInteger01 := vECF;
  vAbertura.pInteger02 := vIDCupomFiscalDig;
  UClassCupomFiscal.AbrirQuery(vAbertura);
  // Colocar Query Cupom em Edição
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Edit;
  // Carrego os dados da Série D
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
  begin
    // Abrir Querys
    vNotaSerieD := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger;
    vAbertura.pInteger01 := vNotaSerieD;
    vAbertura.pData01    := vDataSerieD;
    UClassNotaSerieD.AbrirQuery(vAbertura);
    //Carrega dados da Nota Fiscal de venda (Série D)
    lblNotaSerieD.Visible := True;
    lblNotaSerieD.Caption := '    Emitindo Nota Fiscal de Venda a Consumidor: ' + FormatFloat('000,000', vNotaSerieD);
    vAbertura.pInteger01 := DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_ID.AsInteger;
    vAbertura.pData01    := DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_DT_VENDA.AsDateTime;
    // Colocar Query Cupom em Edição
    UClassNotaSerieD.IniciarCadastro('A', vAbertura);
  end;
  // Imprimir Cupom
  ImprimirCabecalhoCupomNaTela;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.First;
  while not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Eof) do
  begin
    vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO.AsInteger);
    ImprimirItemnaTela(vObjProduto);
    // Imprime linha de desconto
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency > 0) then
      ImprimirDescontoItem;
    // Imprime linha de acrescimento
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency > 0) then
      ImprimirAcrescimoItem;
    // Imprime linha de cancelamento
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SITUACAO.AsString = 'C') then
      ImprimirItemCanceladoNaTela(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL.AsInteger);
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Next;
  end;
  // Mostrar Dados Ultimo Produto
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.RecordCount > 0) then
  begin
    MostraDadosProduto(vObjProduto);
    FreeAndNil(vObjProduto);
    UClassCupomFiscal.CalcularCupomFiscal;
  end;
  // Se Cupom Já Sub Totalizado abre tela de Finalizar Cupom
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString = 'S')  then
    FinalizarCupom;
end;

procedure TFrmPrincipal.CarregarLogomarca();
var
  vCaminhoLogo: string;
begin
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\parmasoft.png';
  if FilesExists(vCaminhoLogo) then
    imgLogo.Picture.LoadFromFile(vCaminhoLogo)
  else
  begin
    vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\parmasoft.jpg';
    if FilesExists(vCaminhoLogo) then
    begin
      imgLogo.Picture.LoadFromFile(vCaminhoLogo);
    end;
  end;
end;

procedure TFrmPrincipal.CarregarParametrosSistema;
begin
  Self.Caption := 'Empresa Logada: ' + TGlobal.GetInstance.EmpFantasia;
  statPrincipal.Panels[2].Text := 'Usuário: ' + TGlobal.GetInstance.UsuNome;
  statPrincipal.Panels[3].Text := 'Versão: ' + TGlobal.GetInstance.VersaoExe; //'V1.0A';
  statPrincipal.Panels[4].Text := 'Servidor: ' + dmbase.fdconBase.Params.Values['Server'];
end;

procedure TFrmPrincipal.dbedtFC_TOTAL_CUPOMPropertiesChange(Sender: TObject);
begin
   if (cxdbcrncydtFC_TOTAL_CUPOM.Text <> EmptyStr) then
   begin
     lblMenuFiscal.Enabled := False;
     lblSintegraSped.Enabled := False;
   end
   else
   begin
     lblMenuFiscal.Enabled := True;
     lblSintegraSped.Enabled := True;
   end;
end;

procedure TFrmPrincipal.DescontoItem(pValorItem, pQtde, pUnitario: Currency);
begin
  try
    ParametroAbertura.pString01 := 'Desconto no Item';
    ParametroAbertura.pString02 := CurrToStr(pValorItem);
    ParametroAbertura.pString03 := 'Item';
    ParametroAbertura.pString04 := CurrToStr(pQtde);
    ParametroAbertura.pString05 := CurrToStr(pUnitario);
    FrmDescontoAcrescimo := TFrmDescontoAcrescimo.Create(Self, '', ParametroAbertura);
    if (FrmDescontoAcrescimo.ShowModal = mrOk) then
    begin
      // Aplicar Desconto
      UClassCupomFiscal.AcrescimoDescontoCupomFiscalItem('D',
                                                         FrmDescontoAcrescimo.vIndicador,
                                                         FrmDescontoAcrescimo.vValor,
                                                         (UClassCupomFiscal.SequencialCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger,
                                                                                                     DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) - 1));
      // Calcular Total Cupom
      UClassCupomFiscal.CalcularCupomFiscal;
      // Imprimir Acréscimo
      ImprimirDescontoItem();
    end;
  finally
    FreeAndNil(FrmDescontoAcrescimo);
  end;
end;

procedure TFrmPrincipal.DescontoItemOrcamento(pValor: Currency; pSeq: Integer = 0);
begin
  try
    // Aplicar Desconto
    UClassCupomFiscal.AcrescimoDescontoCupomFiscalItem('D', '$', pValor, pSeq);
    // Calcular Total Cupom
    UClassCupomFiscal.CalcularCupomFiscal;
    // Imprimir Acréscimo
    ImprimirDescontoItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmPrincipal.edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  vPreparaProduto: string;
  vobjUltimoItem: TCupomFiscalUltimoItem;
  vobjDesconto, vobjPromocao: TProduto;
  vValorPromQtde: Currency;
begin
  // Se pressionar Enter vende Produto ou cancela item cupom
  if (Key = VK_RETURN) then
  begin
    if (Trim(edtQtd.Text) = EmptyStr) Then
      exit;
    if (Trim(edtProdutoID.Text) = EmptyStr) Then
      exit;
    if (edtQtd.Text = '-') and (edtProdutoID.Text <> EmptyStr) then
      CancelaItemCupom()
    else
    if (StrToCurr(edtQtd.Text) > 0) and (edtProdutoID.Text <> EmptyStr) then
    begin
      vPreparaProduto := '';
      vPreparaProduto := 'EAN' + TGlobal.GetInstance.PreencherEspacoEsquerda(Trim(edtProdutoID.Text), ' ', 14) + TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('0.000', StringToFloat(edtQtd.Text)), ' ', 12);
      AcBrFilaCodBarrasFila.Fila.Add(vPreparaProduto);
      edtProdutoID.Text := '';                // Zera o Edit, preparando para uma nova venda rapidamente
      edtProdutoID.SetFocus;
      TmrVendeItem.Enabled := True;           // Liga o Timer responsável por efetuar as vendas
    end;
  end
  else
  // Se pressionar a tecla(*) altera quantidade
  if (Key = VK_MULTIPLY)  then
    AlterarQuantidade()
  else
  // Tecla F7 - Desconto no item
  if (Key = VK_F7)  then
  begin
    try
      //if ((edtProdutoID.Enabled) And (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency > 0) and (vNotaSerieD = 0)) then
      if ((edtProdutoID.Enabled) And (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency > 0)) then
      begin
        //Retorna dados do ultimo produto vendido
        vobjUltimoItem :=  UClassCupomFiscal.RetornarUltimoItemVendido(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger);
        //Se o ultimo foi cancelado
        if (vobjUltimoItem.CfiiUltimoSituacao = 'C') then
        begin
          UClassCupomFiscal.MostrarMensagem('Item Cancelado.');
          Exit;
        end;
        //Se já teve desconto aplicado
        if (vobjUltimoItem.CfiiUltimoIndicadorDesconto <> EmptyStr) then
        begin
          UClassCupomFiscal.MostrarMensagem('Item já possui Desconto.');
          Exit;
        end;
        //Se já teve acréscimo aplicado
        if (vobjUltimoItem.CfiiUltimoIndicadorAcrescimo <> EmptyStr) then
        begin
          UClassCupomFiscal.MostrarMensagem('Item já possui Acréscimo.');
          Exit;
        end;
        //Verifico se pode dar desconto
        vobjDesconto := UClassProduto.RetornarDadosProduto(vobjUltimoItem.CfiiUltimoCodProduto);
        if (vobjDesconto.PrdAplicaDesconto = 'N') then
        begin
          UClassCupomFiscal.MostrarMensagem('Não é possível aplicar desconto no Produto.');
          Exit;
        end;
        //Verifico se tem promoção no período
        vobjPromocao := UClassProduto.RetornarDadosProdutoFrenteFiscal(vobjUltimoItem.CfiiUltimoCodProduto);
        if (vobjPromocao.PrdDtIniProm <= getDate) and (getDate <= vobjPromocao.PrdDtFimProm) then
        begin
          UClassCupomFiscal.MostrarMensagem('Não é possível aplicar desconto no Produto de Promoção.');
          Exit;
        end;
        //Verifico se tem promoção por qtde
        vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vobjDesconto.PrdID, vobjUltimoItem.CfiiUltimoQtde);
        if (vValorPromQtde > 0) then
        begin
          UClassCupomFiscal.MostrarMensagem('Não é possível aplicar desconto no Produto de Promoção por Quantidade.');
          Exit;
        end;
        //Aplico o desconto se tiver tudo certo
        if (VerificarPermissao('Desconto Item')) then
          DescontoItem(vobjUltimoItem.CfiiUltimoValorTotal, vobjUltimoItem.CfiiUltimoQtde, vobjUltimoItem.CfiiUltimoUnitario)
      end;
    finally
      FreeAndNil(vobjUltimoItem);
      FreeAndNil(vobjDesconto);
      FreeAndNil(vobjPromocao);
      UClassCupomFiscal.AbrirQueryListaItemVendidos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    end;
  end
  else
  // Tecla F11 - Acrescimo no item
  if (Key = VK_F11)  then
  begin
    //if ((edtProdutoID.Enabled) And (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency > 0) And (vNotaSerieD = 0)) then
    if ((edtProdutoID.Enabled) And (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency > 0)) then
    begin
      //Retorna dados do ultimo produto vendido
      vobjUltimoItem :=  UClassCupomFiscal.RetornarUltimoItemVendido(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger);
      //Se o ultimo foi cancelado
      if (vobjUltimoItem.CfiiUltimoSituacao = 'C') then
      begin
        UClassCupomFiscal.MostrarMensagem('Item Cancelado.');
        Exit;
      end;
      //Se já teve desconto aplicado
      if (vobjUltimoItem.CfiiUltimoIndicadorDesconto <> EmptyStr) then
      begin
        UClassCupomFiscal.MostrarMensagem('Item já possui Desconto.');
        Exit;
      end;
      //Se já teve acrescimo aplicado
      if (vobjUltimoItem.CfiiUltimoIndicadorAcrescimo <> EmptyStr) then
      begin
        UClassCupomFiscal.MostrarMensagem('Item já possui Acréscimo.');
        Exit;
      end;
      AcrescimoItem(vobjUltimoItem.CfiiUltimoValorTotal, vobjUltimoItem.CfiiUltimoQtde, vobjUltimoItem.CfiiUltimoUnitario);
      UClassCupomFiscal.AbrirQueryListaItemVendidos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    end;
  end
  else
  // Tecla F3 - Preparar pra Cancelar
  if (Key = VK_F3) then
  begin
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency > 0) then
    begin
      if ((edtProdutoID.Enabled) And (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency > 0)) then
      begin
        if (VerificarPermissao('Cancelar Item')) then
        begin
          try
            ParametroAbertura.pInteger01 := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
            frmManCancelaItem := TfrmManCancelaItem.Create(Self, 'A', ParametroAbertura);
            frmManCancelaItem.ShowModal;
          finally
            frmManCancelaItem.Release;
            vTipoAcao.pString01 := EmptyStr;
          end;
        end;
      end;

      UClassCupomFiscal.AbrirQueryListaItemVendidos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    end;
  end
  else
  // Tecla F4 - Pesquisar produto
  if (Key = VK_F4) then
  begin
    if (edtProdutoID.Enabled) then
      AbrirTelaPesquisaProduto;
  end;
end;

procedure TFrmPrincipal.edtProdutoIDKeyPress(Sender: TObject; var Key: Char);
begin
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmPrincipal.FechamentoCaixa;
var
  vParametroFechamento: TParametro;
  vFechamento: Integer;
begin
  inherited;
  try
    vParametroFechamento.pInteger01 := 0;
    vParametroFechamento.pInteger02 := TConfiguracaoECF.GetInstance.ECF_ID;
    vParametroFechamento.pString01 := 'S';
    FrmManFechamentoCaixa := TFrmManFechamentoCaixa.Create(Self, 'I', vParametroFechamento);
    FrmManFechamentoCaixa.ShowModal;
    if (FrmManFechamentoCaixa.vCodigoFechamento > 0) then
      ImprimirFechamentoCaixaCupomFiscal(FrmManFechamentoCaixa.vCodigoFechamento);
  finally
    FreeAndNil(FrmManFechamentoCaixa);
  end;
end;

procedure TFrmPrincipal.FecharSistema;
begin
  vPodeFechar := True;
  UClassCupomFiscal.GravarFecharTabelas();
  Application.Terminate;
end;

procedure TFrmPrincipal.FinalizarCupom;
var
  vTroco: Currency; // Guardar valor do troco para mostrar na tela
begin
  Application.CreateForm(TfrmFinalizarCupomTEF, FrmFinalizarCupomTEF);
  try
    // Abre tela para finalizar Cupom
    if (FrmFinalizarCupomTEF.ShowModal = mrOk) then
    begin
      // Caixa Livre
      LiberarCaixa;
      AbrirTelaMesa;
    end;
  finally
    FreeAndNil(FrmFinalizarCupomTEF);
  end;
end;

procedure TFrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //Destroi a pesquisa do produto
  FreeAndNil(FrmCupomPesquisaProduto);
  //Destroi a pesquisa do cliente
  FreeAndNil(frmPesquisaCliente);
end;

procedure TFrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
begin
  AbrirloginSistema();
end;

procedure TFrmPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+C] - Venda de orcamento
  if ((Shift = [ssCtrl]) and (Key = Ord('C'))) then
  begin
    VenderOrcamento;
    exit
  end;
  //Tecla [CTRL+S] - Suprimento
  if ((Shift = [ssCtrl]) and (Key = Ord('S'))) then
  begin
    if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0) and (vECFStatus <> 'DESLIGADO')) then
    begin
      if (VerificarPermissao('Suprimento')) then
        ImprimirSuprimento;
    end;
    Exit;
  end;
  //Tecla [CTRL+R] - Sangria
  if ((Shift = [ssCtrl]) and (Key = Ord('R'))) then
  begin
    if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0) and (vECFStatus <> 'DESLIGADO')) then
    begin
      if (VerificarPermissao('Sangria')) then
        ImprimirSangria;
    end;
    Exit;
  end;
  //Tecla [CTRL+G] - Abrir Gaveta
  if ((Shift = [ssCtrl]) and (Key = Ord('G'))) then
  begin
    if (VerificarPermissao('Abrir Gaveta')) then
      DMCupomFiscal.ECFImpressora.AbreGaveta;;
    Exit;
  end;
  //Tecla CTRL+F9 - Atualizar GT
  if ((Shift = [ssCtrl]) and (Key = VK_F6)) then
  begin
    AbrirTEF_ADM;
    Key := 0;
    Exit;
  end;
  //Tecla [CTRL+F8] - Fechamento do caixa
  if ((Shift = [ssCtrl]) and (Key = VK_F8)) then
  begin
    if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0) and (vECFStatus <> 'DESLIGADO')) then
    begin
      if (VerificarPermissao('Fechar o Caixa')) then
        FechamentoCaixa;
    end;
    Exit;
  end;
  //Tecla [CTRL+F11] - Nota Fiscal de Venda a Consumidor
  if ((Shift = [ssCtrl]) and (Key = VK_F11)) then
  begin
    if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0) and (vECFStatus <> 'DESLIGADO')) then
      NotaFiscalVendaConsumidor;
    Exit;
  end;
  //Tecla CTRL+F9 - Atualizar GT
  if ((Shift = [ssCtrl]) and (Key = VK_F9)) then
  begin
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency > 0) then
    begin
      if (VerificarPermissao('Liberar Venda')) then
        AtualizarGT;
    end
    else
      Key := 0;
    Exit;
  end;
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    VerificarEstadoECF;
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, lblMenuFiscal.Enabled);
    Exit;
  end;
  // Tecla END Finaliza Cupom
  if (Key = VK_END) then
  begin
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency > 0) then
      FinalizarCupom;
    Exit;
  end;
  // Tecla F1 - Menu de Ajuda
  if (Key = VK_F1) then
  begin
    PreparaMenuAjuda;
    exit;
  end;
  //Tecla F2 - Cancela o cupom
  if (Key = VK_F2) then
  begin
    if (vECFStatus <> 'DESLIGADO') then
      if (VerificarPermissao('Cancelar Cupom')) then
         CancelarCupomFiscal();
    Exit;
  end;
  //Tecla F5 - Leitura X
  if (Key = VK_F5) then
  begin
    if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0) and (vECFStatus <> 'DESLIGADO')) then
    begin
      if (VerificarPermissao('Leitura X')) then
        EmitirLeituraX();
    end;
    Exit;
  end;
  //Tecla F6 - Busca Peso Balança
  if (Key = VK_F6) then
  begin
    if (edtProdutoID.Enabled) then
    begin
      if not(LerPesoBalanca) then
      begin
        Exit;
      end;
    end;
    Exit;
  end;
  //Tecla F8 - Redução Z
  if (Key = VK_F8) then
  begin
    if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0) and (vECFStatus <> 'DESLIGADO')) then
    begin
      if (VerificarPermissao('Redução Z')) then
        ReducaoZ();
      lblProduto.Caption := 'Caixa Livre';
      Exit;
    end;
    if (DMCupomFiscal.ECFImpressora.Estado = estRequerZ) then
    begin
      if (VerificarPermissao('Redução Z')) then
      begin
        CancelarCupomFiscal();
        ReducaoZ();
        lblProduto.Caption := 'Caixa Livre';
      end;
      Exit;
    end;

  end;
  //Tecla F9 - Sintegra/Sped
  if (Key = VK_F9) then
  begin
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0) then
      SintegraSpedFiscal;
    Exit;
  end;
  // Tecla Insert - Fecha Frente
  if (Key = VK_INSERT) then
  begin
    if (edtProdutoID.Enabled) then
    begin
      if (VerificarPermissao('Sair do Sistema')) then
        FecharSistema();
      if (vStatusECF = estDesconhecido) then
        FecharSistema();
      if (vStatusECF = estBloqueada) then
        if (MessageDlg('Deseja realmente Sair do Sistema?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          FecharSistema();
    end;
    Exit;
  end;
  // Cancelar operação
  if (Key = VK_ESCAPE) then
  begin
    if (edtProdutoID.Enabled) then
    BEGIN
      CancelarOperacao();
      AbrirTelaMesa;
    END;
    Exit;
  end;
end;

procedure TFrmPrincipal.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TFrmPrincipal.FormResize(Sender: TObject);
begin
  //Verifica se é inicio do dia
  VerificaInicioDia;
  AbrirTelaMesa;
end;

procedure TFrmPrincipal.FormShortCut(var Msg: TWMKey; var Handled: Boolean);
var
  vPreparaProduto: string;
begin
  if (Msg.CharCode = VK_TAB) and (edtProdutoID.Focused) and (edtProdutoID.Text <> EmptyStr) then
  begin
    try
      if (Length(edtProdutoID.Text) >= 8) then
      begin
        if (StrToCurr(edtQtd.Text) > 0) and (edtProdutoID.Text <> EmptyStr) then
        begin
          vPreparaProduto := '';
          vPreparaProduto := 'EAN' + TGlobal.GetInstance.PreencherEspacoEsquerda(Trim(edtProdutoID.Text), ' ', 14) + TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.000', StringToFloat(edtQtd.Text)), ' ', 12);
          AcBrFilaCodBarrasFila.Fila.Add(vPreparaProduto);
          edtProdutoID.Text := '';                                        // Zera o Edit, preparando para uma nova venda rapidamente
          edtProdutoID.SetFocus;
          TmrVendeItem.Enabled := True;           // Liga o Timer responsável por efetuar as vendas
        end;
      end
      else
      begin
        UClassCupomFiscal.MostrarMensagem('Código de Barras não encontrado!');
        // Limpar campos para incluir novo item
        edtQtd.Text := '1,000';
        edtProdutoID.Text := '';                                        // Zera o Edit, preparando para uma nova venda rapidamente
        edtProdutoID.SetFocus;
        edtProdutoID.Enabled := True;
        Exit;
      end;
    finally
      Msg.CharCode := 0;
    end;
  end;
end;

procedure TFrmPrincipal.FormShow(Sender: TObject);
begin
  //Mensagem ECF desligado
  vMensagemECFDesligado := 'Impressora ' + UClassCupomFiscal.PegaModeloECF(TConfiguracaoECF.GetInstance.ECFModelo) + ' não está em linha';

  //Verifico se deu tudo certo no login
  if (TGlobal.GetInstance.UsuId = 0) then
    Exit;
  vPediSuprimento := False;

  //Mostro a mensagem de abertura do sistema
  Application.CreateForm(TfrmMensagemSistema, frmMensagemSistema);
  try
    try
      frmMensagemSistema.Show;
      frmMensagemSistema.lblMensagem.Caption := 'Aguarde. Verificando conexão com o ECF.';
      frmMensagemSistema.lblMensagem.Refresh;
      pnlMenuAjuda.Visible := False;
      vPodeFechar := False;
      vECFFiscal := True;
      tmrDataHora.OnTimer(sender);

      //Abrir tela pesquisa cliente
      Application.CreateForm(TfrmPesquisaCliente, frmPesquisaCliente);

      //Abrir tela pesquisa produto
      Application.CreateForm(TFrmCupomPesquisaProduto, FrmCupomPesquisaProduto);

      //Abrir tela pesquisa produto
      Application.CreateForm(TfrmPesquisaCupomItem, frmPesquisaCupomItem);

      //Configurar ECF
      if (vECFFiscal) then
      begin
        frmMensagemSistema.lblMensagem.Caption := 'Aguarde. Carregando configuração do ECF.';
        frmMensagemSistema.lblMensagem.Refresh;
        vECFConfigurada := UClassECF.ConfigurarEcf;
      end;

      //Configuro a balança
      frmMensagemSistema.lblMensagem.Caption := 'Aguarde. Carregando configuração da Balança.';
      frmMensagemSistema.lblMensagem.Refresh;
      UClassECF.ConfigurarBalanca;

      //Buscar ID ECF
      vECF := TConfiguracaoECF.GetInstance.ECF_ID;

      //Carregar Logomarca
      CarregarLogomarca;

      //Verifica estado do ECF
      VerificarEstadoECF;

      try
        TmrVendeItem.Enabled := False;
        AcBrFilaCodBarrasFila.Ativar;
      except
        //coloco o except somente para não dar o erro do acbr de porta não encontrada
      end;

      //Verificar se a última redução foi gravada
      frmMensagemSistema.lblMensagem.Caption := 'Aguarde. Verificando se última Redução Z foi gravada.';
      frmMensagemSistema.lblMensagem.Refresh;
      VerificarUltimoReducaoZ();

      //Abri Tef
      AbrirTEF;

      //Verificar se Existe Cupom Não Finalizado
      frmMensagemSistema.lblMensagem.Caption := 'Aguarde. Verificando se tem cupom aberto.';
      frmMensagemSistema.lblMensagem.Refresh;
      VerificarUltimoCupomDigitando();

      //Finaliza processo de abertura
      frmMensagemSistema.lblMensagem.Caption := 'Pronto. Todas as configurações do ECF carregada com sucesso.';
      frmMensagemSistema.lblMensagem.Refresh;

      TConfiguracaoECF.GetInstance.ECFNomeAplicacao := 'FrenteFiscal.exe';

      //Libera os dados para digitação
      if not(DMCupomfiscal.fdqryTB_CUPOM_FISCAL.State in [dsEdit, dsInsert]) then
      begin
        LiberarCaixa;
      end
      else
      begin
        lblProduto.Font.Color := clGreen;
        lblProduto.Caption := 'Caixa Livre';
        CarregarLogomarca;
        imgProduto.Visible    := False;
        imgLogo.Visible       := True;
        // Qtde
        edtQtd.Text := '1,000';
        edtProdutoID.Clear;
        edtProdutoID.SetFocus;
      end;

      //Visible false
      if (vNotaSerieD = 0) then
        lblNotaSerieD.Visible := False;
    except
      //Abri Tef
      AbrirTEF;
      //Demais funções
      lblProduto.Font.Color := clRed;
      lblProduto.Caption := 'Frente Fiscal Inoperante';
      lblMensagem.Caption := 'Impressora desligada ou sem comunicação.';
      CarregarLogomarca;
      imgProduto.Visible    := False;
      imgLogo.Visible       := True;
      VerificarEstadoECF;
      edtQtd.Text := '1,000';
      UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
    end;
  finally
    if not(vNotaSerieD > 0) then
    begin
      vNotaSerieD := 0;
      vDataSerieD := 0;
    end
    else
      lblNotaSerieD.Visible := True;
    FreeAndNil(frmMensagemSistema);
  end;
end;

procedure TFrmPrincipal.ImprimirDescontoItem();
var
  vLinha: string;
  vValorDesc: Currency;
begin
  vValorDesc := 0;
  vLinha := '   Desconto no item de   ';
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_DESCONTO.AsString = '%') then
  begin
    vValorDesc := (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency - DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL.AsCurrency);
    vLinha := vLinha  + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency, ffNumber, 2) + '%        ' + CurrToStrF(vValorDesc, ffNumber, 2);
  end
  else
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_DESCONTO.AsString = '$') then
    vLinha := vLinha + 'R$ ' + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency, ffNumber, 2);

  listaCupomProdutos.Items.Add(vLinha);
  listaCupomProdutos.ItemIndex := listaCupomProdutos.Items.Count-1;
end;

procedure TFrmPrincipal.ImprimirAcrescimoItem;
var
  vLinha: string;
  vValorAcres: Currency;
begin
  vLinha := '   Acréscimo no item de   ';
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_ACRESCIMO.AsString = '%') then
  begin
    vValorAcres := (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL.AsCurrency - DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency);
    vLinha := vLinha  + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency, ffNumber, 2) + '%        ' + CurrToStrF(vValorAcres, ffNumber, 2);
  end
  else
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_ACRESCIMO.AsString = '$') then
    vLinha := vLinha + 'R$ ' + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency, ffNumber, 2);

  listaCupomProdutos.Items.Add(vLinha);
  listaCupomProdutos.ItemIndex := listaCupomProdutos.Items.Count-1;
end;

procedure TFrmPrincipal.ImprimirCabecalhoCupomNaTela;
begin
    lblCabecalho3.Caption := 'C U P O M   F I S C A L';
    lblCabecalho4.Caption := ' ITEM  ' +
                             TGlobal.GetInstance.PreencherEspacoDireita('CÓDIGO', ' ', 20) +
                             'DESCRIÇÃO' + sLineBreak +
                             TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 11) +
                             TGlobal.GetInstance.PreencherEspacoEsquerda('QTDE', ' ', 8) +
                             TGlobal.GetInstance.PreencherEspacoEsquerda('UN.', ' ', 5) +
                             ' x  ' +
                             TGlobal.GetInstance.PreencherEspacoEsquerda('VL.UNIT(R$)', ' ', 10) +
                             TGlobal.GetInstance.PreencherEspacoEsquerda('TRIB.', ' ', 18) +
                             TGlobal.GetInstance.PreencherEspacoEsquerda('VL. ITEM (R$)', ' ', 17);
  Application.ProcessMessages;
end;

procedure TFrmPrincipal.ImprimirItemCanceladoNaTela(pItem: integer);
var
  vLinha: string;
  vObjProduto: TProduto;
begin

  // Localiza Item
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Filtered := False;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Filter := 'CFII_SEQUENCIAL = ' + IntToStr(pItem);
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Filtered := True;

  // Busca produto
  vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO.AsInteger);
  try
    // Imprimi item Cancelado
    vLinha := 'Cancela item: ' + FormatFloat('0000', pItem) + ' ' +
            TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO.AsString, '0', 14)  + ' ' +
            Copy(Trim(vObjProduto.PrdDescricao),01, 40);

    listaCupomProdutos.Items.Add(vLinha);
    listaCupomProdutos.ItemIndex := listaCupomProdutos.Items.Count-1;

    vLinha := '    ' + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_QUANTIDADE.AsFloat, ffNumber, 3)   + ' x ' +
                       CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO.AsCurrency, ffNumber, 2);

    // Imprime Desconto
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency > 0) then
    begin
      vLinha := vLinha + ' - ' + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency, ffNumber, 2);
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_DESCONTO.AsString = 'P') then
        vLinha := vLinha + '%';
    end;

    // Imprime Acrescimo
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency > 0) then
    begin
      vLinha := vLinha + ' +  ' + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency, ffNumber, 2);
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_ACRESCIMO.AsString = 'P') then
        vLinha := vLinha + '%';
    end;

    vLinha := vLinha + ' = ' + CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL.AsCurrency, ffNumber, 2);

    listaCupomProdutos.Items.Add(vLinha);
    listaCupomProdutos.ItemIndex := listaCupomProdutos.Items.Count-1;

  finally
    FreeAndNil(vObjProduto);
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Filtered := False;
  end;
end;

procedure TFrmPrincipal.ImprimirItemnaTela(pObjProduto: TProduto);
var
  vLinha: string;
begin
  vLinha := FormatFloat('0000', DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL.AsInteger) + ' ' +
            TGlobal.GetInstance.PreencherEspacoEsquerda(Trim(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO.AsString), '0', 14) + ' ' +
            (pObjProduto.PrdDescricao);

  listaCupomProdutos.Items.Add(vLinha);
  listaCupomProdutos.ItemIndex := listaCupomProdutos.Items.Count-1;

  vLinha := '      ' +
            TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('#,0.000', DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_QUANTIDADE.AsFloat), ' ', 8) + ' ' +
            TGlobal.GetInstance.PreencherEspacoEsquerda(Copy(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_UNIDADE.AsString, 1, 3), ' ', 3) + ' x ' +
            TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('#,0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO.AsCurrency), ' ', 12) + ' ' +
            '      ' +
            TGlobal.GetInstance.PreencherEspacoEsquerda(pObjProduto.PrdProdTributo.PrdtTributacaoECF, ' ', 6) + '  ' +
            TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('#,0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency), ' ', 13);

  listaCupomProdutos.Items.Add(vLinha);
  listaCupomProdutos.ItemIndex := listaCupomProdutos.Items.Count-1;

  lblMensagem.Caption := EmptyStr;
end;

procedure TFrmPrincipal.ImprimirSangria;
begin
  try
    ParametroAbertura.pString01 := 'Sangria';
    frmSuprimentoSangria := TfrmSuprimentoSangria.Create(Self, '', ParametroAbertura);
    if (frmSuprimentoSangria.ShowModal = mrOk) then
    begin
      lblProduto.Caption := 'Sangria emitida com sucesso.';
      // Caixa Livre
      LiberarCaixa;
    end;
  finally
    FreeAndNil(frmSuprimentoSangria);
  end;
end;

procedure TFrmPrincipal.ImprimirSuprimento;
begin
  try
    //Abre tela para digitar o suprimento
    ParametroAbertura.pString01 := 'Suprimento';
    frmSuprimentoSangria := TfrmSuprimentoSangria.Create(Self, '', ParametroAbertura);
    if (frmSuprimentoSangria.ShowModal = mrOk) then
    begin
      lblProduto.Caption := 'Suprimento emitido com sucesso.';
      // Caixa Livre
      LiberarCaixa;
    end;
  finally
    FreeAndNil(frmSuprimentoSangria);
  end;
end;

function TFrmPrincipal.LerPesoBalanca(): Boolean;
var
  vRetornoBal, vTimeOut: Integer;
  cRetorno : String;
  Peso: Double;
begin
  //Se houver conexão aberta, Fecha a conexão
  if DMCupomFiscal.ECFBuscaPeso.Ativo then
    DMCupomFiscal.ECFBuscaPeso.Desativar;
  {Conecta com a balança}
  try
    Result := False;
    DMCupomFiscal.ECFBuscaPeso.Ativar;
    vTimeOut := 200;
    Peso := DMCupomFiscal.ECFBuscaPeso.LePeso(vTimeOut);
    cRetorno := FormatFloat('##0.000', Peso);
    vRetornoBal := Trunc(DMCupomFiscal.ECFBuscaPeso.UltimoPesoLido);
    case vRetornoBal of
      -1 : lblMensagem.Caption := 'Peso Instável! Tente Nova Leitura' ;
      -2 : lblMensagem.Caption := 'Peso Negativo!' ;
     -10 : lblMensagem.Caption := 'Sobrepeso!' ;
    end;
    if (Peso > 0) then
    begin
      Result := True;
      edtQtd.Text := cRetorno;
      edtProdutoID.Enabled := True;
      edtProdutoID.SetFocus;
    end;
    DMCupomFiscal.ECFBuscaPeso.Desativar;
  except
    on E : Exception do begin
      lblMensagem.Caption := 'Erro ao ler o peso da balança. Tente novamente.';
      Exit;
    end;
  end;

end;

procedure TFrmPrincipal.LiberarCaixa;
begin
  //Verifico o estado do ECF
  VerificarEstadoECF;
  // Limpar Cupom
  lblCabecalho2.Caption := EmptyStr;
  lblCabecalho3.Caption := EmptyStr;
  lblCabecalho4.Caption := EmptyStr;
  listaCupomProdutos.Clear;
  imgProduto.Picture := nil;
  edtProdutoID.Enabled := True;
  // Caixa Livre - Se for Impressora Fiscal ela deve ter sido configurada
  if  (vECFConfigurada) then
  begin
    lblProduto.Font.Color := clGreen;
    lblProduto.Caption := 'Caixa Livre';
    CarregarLogomarca;
    imgProduto.Visible    := False;
    imgLogo.Visible       := True;
    // Qtde
    edtQtd.Text := '1,000';
    edtProdutoID.Clear;
    edtProdutoID.SetFocus;
  end
  else
  begin
    lblProduto.Font.Color := clRed;
    lblProduto.Caption := 'Frente Fiscal Inoperante';
    lblMensagem.Caption := 'Impressora desligada ou sem comunicação.';
    CarregarLogomarca;
    imgProduto.Visible    := False;
    imgLogo.Visible       := True;
    // Qtde
    edtQtd.Text := '1,000';
    edtProdutoID.Clear;
    edtProdutoID.SetFocus;
  end;
end;

procedure TFrmPrincipal.listaCupomProdutosKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  vItem, vIndice : Integer;
  vLinha : String;
begin
  if (key = vk_F3) then
  begin
    vIndice  := listaCupomProdutos.ItemIndex;
    vLinha   := listaCupomProdutos.Items[vIndice];
    vItem    := StrToIntDef(Copy(vLinha, 01, 04), 0);
    CancelaItemCupom()
  end;
end;

procedure TFrmPrincipal.MostraDadosProduto(pObjProduto: Tproduto);
begin
  imgProduto.Visible    := False;
  imgLogo.Visible       := True;
  lblProduto.Font.Color := clBlack;
  lblProduto.Caption    := pObjProduto.PrdDescricao;
  if FilesExists(TConfiguracaoECF.GetInstance.ECFCaminho_Imagem + '\' + pObjProduto.PrdFoto) then
  begin
    imgProduto.Visible := True;
    imgLogo.Visible    := False;
    imgProduto.Picture.LoadFromFile(TConfiguracaoECF.GetInstance.ECFCaminho_Imagem + '\' + pObjProduto.PrdFoto);
  end
  else
  begin
    CarregarLogomarca;
  end;
end;

procedure TFrmPrincipal.MostrarMensagemErro;
begin
  if (DMCupomFiscal.ECFImpressora.PoucoPapel = True)   then
    lblMensagem.Caption := 'Detectado pouco papel.';
end;

procedure TFrmPrincipal.NotaFiscalVendaConsumidor;
begin
  try
    frmManNotaSerieD := TfrmManNotaSerieD.Create(Self, '', ParametroAbertura);
    frmManNotaSerieD.ShowModal;
  finally
    FreeAndNil(frmManNotaSerieD);
  end;
end;

procedure TFrmPrincipal.PreparaMenuAjuda;
begin
  pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible;
  pnlMenuAjuda.Top    := (pnlInformacaoProduto.Top + 22);
  if (TConfiguracaoECF.GetInstance.ECFTemTEF = 'S') then
  begin
    pnlTEFAdm.Visible   := True;
    pnlMenuAjuda.Height := 603;
  end
  else
  begin
    pnlTEFAdm.Visible   := False;
    pnlMenuAjuda.Height := 564;
  end;
  pnlMenuAjuda.Width  := 500;
  pnlMenuAjuda.Left   := pnlCupom.Left;
end;

procedure TFrmPrincipal.ReducaoZ;
var
  vImprimirMesasAbertas, vCancelarMesas: Boolean;
begin
  try
    try
      vImprimirMesasAbertas := True;
      vCancelarMesas := True;
      //Mudo timeout para não dar mensagem de ACBR bloqueado
      DMCupomFiscal.ECFImpressora.TimeOut := 3600; // 60 minutos
      //Bloqueio para não digitar e dar problema
      edtProdutoID.Enabled := False;
      //Imprimo a listagem das mesas em aberto
      if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
      begin
        if ((vStatusECF = estLivre) and (vStatusECF <> estRequerZ)) then
        begin
          vImprimirMesasAbertas := False;
          vCancelarMesas := False;
          UClassCupomFiscal.ImprimirMesasEmAberto;
        end;
      end;
      //Mostro a mensagem do momento
      lblMensagem.Caption := 'Aguarde... Emitindo Redução Z, isso pode levar alguns minutos.';
      lblMensagem.Refresh;
      //Gravo os dados da Redução Z
      Application.CreateForm(TfrmMensagemSistema, frmMensagemSistema);
      frmMensagemSistema.Show;
      frmMensagemSistema.lblMensagem.Caption := 'Aguarde... Lendo dados da Redução Z. Esta operação pode demorar um pouco.';
      frmMensagemSistema.lblMensagem.Refresh;
      UClassECF.LerDadosReducaoZ;
      frmMensagemSistema.lblMensagem.Caption := 'Aguarde... Imprimindo Redução Z.';
      frmMensagemSistema.lblMensagem.Refresh;
      //Emite a Redução Z
      UClassCupomFiscal.EmitirReducaoZ;
      FreeAndNil(frmMensagemSistema);
      //Libero o caixa para vender
      Application.ProcessMessages;
      MessageDlg('Redução Z Emitida com Sucesso!', mtInformation, [mbOK], 0);
      lblMensagem.Caption := 'Redução Z Emitida com Sucesso.';
      //Mostro redução z restante
//      if (StrToInt(DMCupomFiscal.ECFImpressora.ECF.NumReducoesZRestantes) <= 30) then
//      begin
//        UClassCupomFiscal.MostrarMensagem('A Parmasoft identificou que sua impressora está esgotando o Total de Redução Z.' + sLineBreak +
//                                          'Renove consco seu ECF e continue atendendo ' + sLineBreak +
//                                          'a Legislação Fiscal. Ligue (32) 3532-7797.' + sLineBreak +
//                                          'Total de Redução Z restante: ' + DMCupomFiscal.ECFImpressora.ECF.NumReducoesZRestantes, 320);
//      end;
      //Imprimo a listagem das mesas em aberto
      if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
      begin
        if (vImprimirMesasAbertas = True) then
          UClassCupomFiscal.ImprimirMesasEmAberto;
      end;
      //Verifica estado do ECF
      VerificarEstadoECF;
      //Verifico se vai abrir o dia
      VerificaInicioDia;
      //Libero para poder vender
      edtProdutoID.Enabled := True;
    except
      on E: Exception do

      begin
        DMCupomFiscal.ECFImpressora.TimeOut := TConfiguracaoECF.GetInstance.ECFTimeOut;
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
        Self.Close;
      end;
    end;
  finally
    DMCupomFiscal.ECFImpressora.TimeOut := TConfiguracaoECF.GetInstance.ECFTimeOut;
    FreeAndNil(frmMensagemSistema);
    lblNotaSerieD.Visible := False;
    AbrirTelaMesa;
  end;
end;

procedure TFrmPrincipal.SintegraSpedFiscal;
begin
  try
    frmManSintegraSpedFiscal := TfrmManSintegraSpedFiscal.Create(Self, '', ParametroAbertura);
    frmManSintegraSpedFiscal.ShowModal;
  finally
    FreeAndNil(frmManSintegraSpedFiscal);
  end;
end;

procedure TFrmPrincipal.statPrincipalDrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const [Ref] Rect: TRect);
begin
  with statPrincipal.Canvas do
  begin
    //FillRect(Rect);
    //Escreve o texto em cada panel
    if Panel.Index = 0 then
    begin
      TextOut(Rect.Left, Rect.Top, 'ECF ');
      if (vECFStatus <> 'DESLIGADO') then
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 0)
      else
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 2);
    end;

    if Panel.Index = 1 then
    begin
      TextOut(Rect.Left, Rect.Top, 'TEF ');
      if (vTEFConectado) then
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 0)
      else
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 2);
    end;
  end;
end;

procedure TFrmPrincipal.tmrDataHoraTimer(Sender: TObject);
begin
  statPrincipal.Panels[5].Text := 'Data: ' + DateToStr(getDate) + '  -  Hora: ' + TimeToStr(getNow);
  //Verifica se o ECF está Conectado ou não
  vTempoStatus := vTempoStatus + 1;
  //Espero 30 segundos e vejo se o ecf está desligado
  if ((vECFStatus = 'DESLIGADO') and (vTempoStatus = 30)) then
    VerificarEstadoECF;
  //A cada 30 segundos zero o contador
  if (vTempoStatus = 30) then
    vTempoStatus := 0;
end;

procedure TFrmPrincipal.tmrVendeItemTimer(Sender: TObject);
var
  vLerFila, vTipoAcao, vCodBarras, vQtde: string;
begin
  TmrVendeItem.Enabled := False;
  try
    // Verifica se o ACBrECF está ocupado, Se estiver não vende, tentará novamente no próximo evento do Timer //
    // vVendendo é liga no inicio de VendeItem e desligada no Final
    if not (vVendendo or DMCupomFiscal.ECFImpressora.AguardandoResposta) then
    begin
      vLerFila    := AcBrFilaCodBarrasFila.LerFila;
      vTipoAcao   := Trim(Copy(vLerFila, 01, 03));
      vCodBarras  := Trim(Copy(vLerFila, 04, 14));
      vQtde       := Trim(Copy(vLerFila, 18, 12));
      if (vTipoAcao <> EmptyStr) then
        VenderProduto(vTipoAcao, vCodBarras, 'N', StrToCurr(vQtde), False);
    end;
  finally
    TmrVendeItem.Enabled := (AcBrFilaCodBarrasFila.Fila.Count > 0);
  end;
end;

procedure TFrmPrincipal.VenderOrcamento;
var
  vStatusOrc: string;
begin
  try
    try
      //Abre tela para digitar o número do orcamento
      vVlrAcreDescOrcamento       := 0;
      vIndAcreDescOrcamento       := EmptyStr;
      ParametroAbertura.pString01 := EmptyStr;
      frmManVendaOrcamento := TfrmManVendaOrcamento.Create(Self, '', ParametroAbertura);
      if (frmManVendaOrcamento.ShowModal = mrOk) then
      begin
        if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_STATUS.AsString <> 'I') then
        begin
          if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.RecordCount > 0) then
          begin
            //Pego número do orçamento
            vNumeroOrcamento := frmManVendaOrcamento.vIDOrcamento;
            vNumeroComanda := frmManVendaOrcamento.vIDComanda;
            vStatusOrc := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_STATUS.AsString;

            //Pego valor de acrescimo ou desconto
            if ((DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_INDICADOR_DESCONTO.AsString <> EmptyStr) and
               (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency > 0))
            then
            begin
              vIndAcreDescOrcamento := 'D';
              vVlrAcreDescOrcamento := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency;
            end;

            if ((DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_INDICADOR_ACRESCIMO.AsString <> EmptyStr) and
               (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency > 0))
            then
            begin
              vIndAcreDescOrcamento := 'A';
              vVlrAcreDescOrcamento := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency;
            end;

            DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.First; //Posiciona no primeiro registro da tabela filtrada
            while not(DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.Eof) do
            begin
              if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
              begin
                VenderProduto('',
                              DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_PRODUTO.AsString,
                               'S',
                              DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE.AsCurrency,
                              False,
                              0,
                              DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_COMANDA.AsInteger,
                              DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VENDEDOR.AsInteger);
              end
              else
              begin

                if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_FATOR_CONVERSAO.AsString = EmptyStr) then
                begin
                  FrmPrincipal.VenderProduto('EAN',
                                             DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_PRODUTO_DIGITADO.AsString,
                                             'S',
                                             DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE.AsCurrency,
                                             False,
                                             0,
                                             DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_COMANDA.AsInteger,
                                             DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VENDEDOR.AsInteger);
                end
                else
                begin
                  FrmPrincipal.VenderProduto('CONV.UN',
                                             DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_PRODUTO_DIGITADO.AsString,
                                             'S',
                                             DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE.AsCurrency,
                                             False,
                                             0,
                                             -1,
                                             DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VENDEDOR.AsInteger);
                end;
              end;

              //Aplica Desconto item
              if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_DESCONTO.AsCurrency > 0) then
                DescontoItemOrcamento(DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_DESCONTO.AsCurrency,
                                     (UClassCupomFiscal.SequencialCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger,
                                                                                  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) - 1));

              //Aplica Acrescimo item
              if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_ACRESCIMO.AsCurrency > 0) then
                AcrescimoItemOrcamento(DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_ACRESCIMO.AsCurrency,
                                      (UClassCupomFiscal.SequencialCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger,
                                       DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) - 1));

              DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.Next; //Proximo registro
            end;

            //Aplica Desconto cupom
            if (vIndAcreDescOrcamento = 'D') then
              UClassCupomFiscal.AcrescimoDescontoCupomFiscal('D', '$', vVlrAcreDescOrcamento);

            //Aplica Acrescimo cupom
            if (vIndAcreDescOrcamento = 'A') then
              UClassCupomFiscal.AcrescimoDescontoCupomFiscal('A', '$', vVlrAcreDescOrcamento);

            //Incluir orcamentos na tabela de cupom
          end;

          //Incluir comanda
          UClassCupomFiscal.IncluirCupomComanda(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                                                vNumeroOrcamento,
                                                vNumeroComanda,
                                                vStatusOrc);
        end
        else
        begin
          if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
            UClassCupomFiscal.MostrarMensagem('Mesa/Comanda já foi importada.')
          else
            UClassCupomFiscal.MostrarMensagem('Venda já foi importada.');
        end;
      end;
    finally
      UClassCupomFiscal.FecharQueryPesquisaOrcamento();
      FreeAndNil(frmManVendaOrcamento);
    end;
  except
    UClassCupomFiscal.MostrarMensagem('Erro ao importar a venda.');
  end;
end;

procedure TFrmPrincipal.VenderProduto(pAcao, pCodigo, pImportado: string; vQtdeVendida: Currency; pApenasCodBarras: Boolean; pSeqConv: Integer = 0; pComanda: Integer = 0; pVendedor: Integer = 0);
var
  vObjProduto: TProduto;
  vObjCodBarras: TProdutoCodBarras;
  vObjProdConvUN: TProdutoUnidade;
  vQtde, vValorBalanca, vFracionado, vValorPromQtde: Currency;
  vProdutoId, vProdFracao: Integer;
  vProdutoDigitado, vQtdeBalanca, vStatus: string;
  vAchouAliquota: Boolean;
begin
  //Só gero o arquivo se o ecf não estiver bloqueado
  if (vECFStatus = 'LIBERADO') then
  begin
    try
      vVendendo        := True;
      vProdFracao      := 0;
      vProdutoId       := 0;
      vQtde            := vQtdeVendida;
      vValorBalanca    := 0;
      vFracionado      := 0;
      vQtdeBalanca     := EmptyStr;
      vProdutoDigitado := Trim(pCodigo);
      vStatus          := 'A';

      // Verifica se EAN é de Etiqueta de balança
      if (Length(vProdutoDigitado) >= 13) and (Copy(vProdutoDigitado, 01, 01) = IntToStr(TConfiguracaoECF.GetInstance.BALVerificador)) then
      begin
        pAcao := 'BALANCA';
        pCodigo := Copy(vProdutoDigitado, TConfiguracaoECF.GetInstance.BALInicioCodigo, TConfiguracaoECF.GetInstance.BALTamanhoCodigo);
        vValorBalanca := (StrToCurr(Copy(vProdutoDigitado, 8, 5)) / 100);
        vProdutoId := UClassProduto.RetonarProdutoCodBalanca(pCodigo);
      end;

      // Buscar Id do produto pelo Codigo de barras
      if (pAcao = 'EAN') then
      begin
        vObjCodBarras := UClassProduto.RetonarProdutoCodBarras(pCodigo);
        try
          vProdutoId := vObjCodBarras.PrdcProduto;
          if (vObjCodBarras.PrdcConversao = 'S') then
            pAcao := 'CONV.UN';
        finally
          FreeAndNil(vObjCodBarras);
        end;
      end;

      // Se não encontrar pelo cod barras busca pelo ID
      if (not(pApenasCodBarras)) and (vProdutoId = 0) then
        vProdutoId := StrToIntDef(pCodigo, 0);

      //Retorna os dados do produto
      vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(vProdutoId);

      //Vejo qual preço é o padrão
      if (TConfiguracaoECF.GetInstance.ECFPrecoPadrao = 'C') then
        vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoCusto;

      //Verifico se tem promoção no período
      if (vObjProduto.PrdDtIniProm <= getDate) and (getDate <= vObjProduto.PrdDtFimProm) then
      begin
        vObjProduto.PrdPrecoVenda := vObjProduto.PrdValorProm;
        vStatus := 'P';
        vObjProduto.PrdStatus := vStatus;
      end;

      //Verifico se tem promoção por qtde
      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vObjProduto.PrdID, vQtde);
      if (vValorPromQtde > 0) then
      begin
        vObjProduto.PrdPrecoVenda := vValorPromQtde;
        vStatus := 'P';
        vObjProduto.PrdStatus := vStatus;
      end;

      //Aqui pego a quantidade que veio da etiqueta da balança
      if (pAcao = 'BALANCA') then
      begin
        //Calculo a quantidade mediante a promoção
        if (TConfiguracaoECF.GetInstance.ECFArredendarQtdeBalanca = 'S') then
          vQtde := StrToFloat(FormatFloat('###,##0.000', ((vValorBalanca / vObjProduto.PrdPrecoVenda) + 0.0005)))
        else
          vQtde := StrToFloat(FormatFloat('###,##0.000', (vValorBalanca / vObjProduto.PrdPrecoVenda)));
      end;

      //Exibe descrição do Produto no cabeçalho da tela
      MostraDadosProduto(vObjProduto);

      if (vObjProduto.PrdUtilizarGrade <> 'S') then
      begin
        //Verifico se posso vender fracionado
        vProdFracao := UClassCupomFiscal.VerificaSeProdutoFracionado(TConfiguracaoECF.GetInstance.ECF_ID, vObjProduto.PrdUNVenda);
        if ((vProdFracao = 0) and (Frac(vQtde) > 0)) then
        begin
          UClassCupomFiscal.MostrarMensagem('Produto não pode ser fracionado.');
          CancelarOperacao;
          Exit;
        end;
      end;

      //Mostro mensagem de quantidade máxima excedida
      if (vProdFracao = 0) then
      begin
        if ((TConfiguracaoECF.GetInstance.ECFQtdeMax <> 0) and not VarIsNull(TConfiguracaoECF.GetInstance.ECFQtdeMax)) then
        begin
          if (vQtde > TConfiguracaoECF.GetInstance.ECFQtdeMax) then
          begin
            UClassCupomFiscal.MostrarMensagem('Quantidade máxima por item excedido.');
            CancelarOperacao;
            Exit;
          end;
        end
        else
        begin
          if ((TConfiguracaoECF.GetInstance.ECFQtdeMaxFracao <> 0) and not VarIsNull(TConfiguracaoECF.GetInstance.ECFQtdeMaxFracao)) then
          begin
            if (vQtde > TConfiguracaoECF.GetInstance.ECFQtdeMax) then
            begin
              UClassCupomFiscal.MostrarMensagem('Quantidade máxima por item excedido.');
              CancelarOperacao;
              Exit;
            end;
          end;
        end;
      end;

      try
        if (vObjProduto.PrdID = 0) then
        begin
          try
            PlaySound('ProdutoNaoCadastrado.wav', 1, SND_ASYNC);
          except
            //Except Silencioso
          end;
          UClassCupomFiscal.MostrarMensagem('Produto não cadastrado.');
          CancelarOperacao;
          Exit;
        end;

        if (vObjProduto.PrdStatus = 'I') then
        begin
          UClassCupomFiscal.MostrarMensagem('Produto Inativo.');
          CancelarOperacao;
          Exit;
        end;

        if (vObjProduto.PrdUtilizarGrade <> 'S') then
        begin
          if (vObjProduto.PrdPrecoVenda <= 0) then
          begin
            UClassCupomFiscal.MostrarMensagem('Produto sem preço de venda.');
            CancelarOperacao;
            Exit;
          end;
        end
        else
        begin
          if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
            vObjProduto.PrdPrecoVenda := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_UNITARIO.AsCurrency
          else
          begin
            UClassCupomFiscal.MostrarMensagem('Produto sem preço de venda.');
            CancelarOperacao;
            Exit;
          end;
        end;

        if (vObjProduto.PrdProdTributo.PrdtTributacaoECF = EmptyStr) then
        begin
          UClassCupomFiscal.MostrarMensagem('Tributação do ECF no Produto não foi informada.');
          CancelarOperacao;
          Exit;
        end;

        if ((vObjProduto.PrdProdTributo.PrdtTributacaoECF = 'T') and
           (vObjProduto.PrdProdTributo.PrdtIcmsAliq = 0))
        then
        begin
          UClassCupomFiscal.MostrarMensagem('Produto Tributado com Alíquota não informada.');
          CancelarOperacao;
          Exit;
        end;

        if (pAcao = 'BALANCA') and (vObjProduto.PrdTipoProduto <> 'B') then
        begin
          UClassCupomFiscal.MostrarMensagem('Produto encontrado não é de Balança.');
          CancelarOperacao;
          Exit;
        end;

        if (pAcao = 'CONV.UN') then
        begin
          if (pComanda = 0) then
          begin
            vObjProdConvUN := UClassProduto.RetornarDadosConvUN(vObjProduto.PrdID, pSeqConv, pCodigo);
            try
              vObjProduto.PrdCodBarras  := vObjProdConvUN.PrduCodBarras;
              vObjProduto.PrdPrecoVenda := vObjProdConvUN.PrduPrecoVenda;
              vObjProduto.PrdUNVenda    := vObjProdConvUN.PrduUnidade;
              vObjProduto.PrdFatorConv  := vObjProdConvUN.PrduFatorConversao;
              vObjProduto.PrdQtdeConversao  := vObjProdConvUN.PrduQuantidade;
              vObjProduto.PrdFatorConv  := vObjProdConvUN.PrduFatorConversao;

              if (vObjProduto.PrdFatorConv = 'M') then
                vObjProduto.PrdQtdeEstoque := (vQtde * vObjProduto.PrdQtdeConversao)
              else // Se for Dividir
              if (vObjProduto.PrdFatorConv = 'D') then
                vObjProduto.PrdQtdeEstoque := (vQtde / vObjProduto.PrdQtdeConversao)
              else
                vObjProduto.PrdQtdeEstoque := (vQtde);
            finally
              FreeAndNil(vObjProdConvUN);
            end;
          end
          else
          begin
            vObjProduto.PrdPrecoVenda := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_UNITARIO.AsCurrency;
            vObjProduto.PrdUNVenda    := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_UNIDADE.AsString;
            vObjProduto.PrdFatorConv  := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_FATOR_CONVERSAO.AsString;;
            vObjProduto.PrdQtdeConversao  := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_QTDE_CONVERSAO.AsCurrency;;

            if (vObjProduto.PrdFatorConv = 'M') then
              vObjProduto.PrdQtdeEstoque := (vQtde * vObjProduto.PrdQtdeConversao)
            else // Se for Dividir
            if (vObjProduto.PrdFatorConv = 'D') then
              vObjProduto.PrdQtdeEstoque := (vQtde / vObjProduto.PrdQtdeConversao)
            else
              vObjProduto.PrdQtdeEstoque := (vQtde);
          end;
        end
        else
          vObjProduto.PrdQtdeEstoque := vQtde;

        //Buscar peso automático
        if ((vObjProduto.PrdTipoProduto = 'B') and (pAcao <> 'BALANCA')) then
        begin
          if (TConfiguracaoECF.GetInstance.BALBuscaPeso = 'A') then
          begin
            lblMensagem.Caption := 'Lendo peso da balança. Aguarde...';
            lblMensagem.Refresh;
            if not(LerPesoBalanca) then
            begin
              lblMensagem.Caption := 'Erro ao ler o peso da balança.';
              lblMensagem.Refresh;
              UClassCupomFiscal.MostrarMensagem('Erro ao ler o peso da balança.');
              Exit;
            end;
            vQtde := StrToFloat(edtQtd.Text);;
            vObjProduto.PrdQtdeEstoque := vQtde;
            lblMensagem.Caption := EmptyStr;
            lblMensagem.Refresh;
          end;
        end;

        if ((TConfiguracaoECF.GetInstance.ECFVenderEstoqueNegativo = 'N') and (vObjProduto.PrdControlaEstoque <> 'N')) then
        begin
          //Estoque zerado
          if (vObjProduto.PrdEstoque = 0) then
          begin
            UClassCupomFiscal.MostrarMensagem('Produto com estoque zerado.');
            CancelarOperacao;
            Exit;
          end;
          //Estoque menor que zero
          if (vObjProduto.PrdEstoque < 0) then
          begin
            UClassCupomFiscal.MostrarMensagem('Produto com estoque negativo.');
            CancelarOperacao;
            Exit;
          end;
          //Estoque insuficiente
          if ((vObjProduto.PrdEstoque - vQtde) < 0) then
          begin
            UClassCupomFiscal.MostrarMensagem('Produto com estoque insuficiente.' + sLineBreak + 'Estoque Atual: ' + FormatFloat('###,##0.000', vObjProduto.PrdEstoque));
            CancelarOperacao;
            Exit;
          end;
        end;

        //Não aplica desconto
        if (vStatus = 'A') then
        begin
          if (vObjProduto.PrdAplicaDesconto = 'N') then
            vStatus := 'N';
        end;

        // Se estiver tudo certo Abre o cupom
        AbrirCupomFiscal;

        // Vender o Produto
        if not(DMCupomFiscal.ECFImpressora.ECF.AguardandoResposta) then
        begin
          try
            //Envio comando para o ECF
            UClassCupomFiscal.IncluirCupomFiscalItem(vObjProduto, vQtde, vProdutoDigitado, vStatus, pImportado);
            // Calcular Total
            UClassCupomFiscal.CalcularCupomFiscal;
            // Imprimir Item do Cupom na Tela
            ImprimirItemnaTela(vObjProduto);
          except
            vAchouAliquota := UClassECF.VerificarSeExisteAliquota(vObjProduto.PrdProdTributo.PrdtTributacaoECF);
            if (vAchouAliquota = False) then
              UClassCupomFiscal.MostrarMensagem('Alíquota de ' +
                                                vObjProduto.PrdProdTributo.PrdtTributacaoECF +
                                                '% não programada no ECF.');
            CancelarOperacao;
          end;
        end;
      finally
        //edtProdutoID.Enabled := True;
        FreeAndNil(vObjProduto);
        vVendendo := False;
      end;

      //Atualiza Grid
      UClassCupomFiscal.AbrirQueryListaItemVendidos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

      // Limpar campos para incluir novo item
      edtQtd.Text := '1,000';
      edtProdutoID.SetFocus;
      MostrarMensagemErro;
      edtProdutoID.Enabled := True;
      vCancelandoItem := False;
    except
      on E : Exception do
      begin
        if ((E.Message = vMensagemECFDesligado) or (vStatusECF = estDesconhecido)) then
          UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.')
        else
          MessageDlg(e.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end
  else
  begin
    //lblMensagem.Caption := vECFStatus;
    UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.')
  end;
end;

procedure TFrmPrincipal.VerificaInicioDia;
var
  vDataMovimento: TDate;
begin
  vStatusECF := DMCupomFiscal.ECFImpressora.Estado;
  //Busco data do movimento
  vDataMovimento := DMCupomFiscal.ECFImpressora.DataMovimento;
  //Se o acbr não trouxe a data do movimento, pego a data do ecf
  if (vDataMovimento = 0) then
    vDataMovimento := DMCupomFiscal.ECFImpressora.DataHora;
  if (vECFConfigurada) then
  begin
    //Só gero o arquivo se o ecf não estiver bloqueado
    if ((vStatusECF <> estBloqueada) and (vStatusECF <> estRequerZ)) then
    begin
      //Verifico se posso iniciar o dia
      if not VerificaSeDiaIniciado(TConfiguracaoECF.GetInstance.ECF_ID, vDataMovimento) then
      begin
        if (VerificarPermissao('Suprimento')) then
        begin
          ImprimirSuprimento;
          EmitirLeituraX();
          UClassECF.IncluirInicioDia(TConfiguracaoECF.GetInstance.ECF_ID, DMCupomFiscal.ECFImpressora.DataMovimento);
        end;
      end;
    end;
  end;
end;

procedure TFrmPrincipal.VerificarEstadoECF;
var
  vDataMovimento, vDataImpressora: string;
begin
  //estNaoInicializada, { Porta Serial ainda nao foi aberta }
  //estDesconhecido,    { Porta aberta, mas estado ainda nao definido}
  //estLivre,           { Impressora Livre, sem nenhum cupom aberto, pronta para nova venda, Reducao Z e Leitura X ok,
  //                       pode ou nao já ter ocorrido 1ª venda no dia...}
  //estVenda,           { Cupom de Venda Aberto com ou sem venda do 1º Item}
  //estPagamento,       { Iniciado Fechamento de Cupom com Formas Pagto pode ou nao ter efetuado o 1º pagto. Nao pode
  //                      mais vender itens, ou alterar Subtotal}
  //estRelatorio,       { Imprimindo Cupom Fiscal Vinculado ou Relatorio Gerencial }
  //estBloqueada,       { Reduçao Z já emitida, bloqueada até as 00:00 }
  //estRequerZ,         {Reducao Z dia anterior nao emitida. Emita agora }
  //estRequerX,         {Esta impressora requer Leitura X todo inicio de dia. Imprima uma Leitura X para poder vender}
  //estNaoFiscal        { Comprovante Nao Fiscal Aberto }
  vDataMovimento  := EmptyStr;
  vDataImpressora := EmptyStr;
  vStatusECF := estDesconhecido;
  try
    vStatusECF := DMCupomFiscal.ECFImpressora.Estado;
    vECFStatus := 'LIBERADO';
    if (vStatusECF = estBloqueada) then
    begin
      lblMensagem.Caption := 'Reduçao Z já emitida, ECF bloqueado até as 00:00.';
      vPediSuprimento := False;
      vECFStatus      := 'BLOQUEADO';
    end
    else
    if (vStatusECF = estRequerZ) then
    begin
      lblMensagem.Caption := 'Reducao Z pendente. Tecle F8 para emitir e liberar o ECF para vender.';
      vPediSuprimento := True;
      vECFStatus      := 'BLOQUEADO';
    end
    else
    if (vStatusECF = estRequerX) then
    begin
      lblMensagem.Caption := 'Esta impressora requer Leitura X todo inicio de dia. Imprima uma Leitura X para poder vender.';
      vPediSuprimento := True;
      vECFStatus := 'LIBERADO';
    end
    else
    if (vStatusECF = estNaoInicializada) then
    begin
      lblMensagem.Caption := 'Impressora desligada ou sem comunicação.';
      vPediSuprimento := False;
      vECFStatus      := 'DESLIGADO';
    end
    else
    if (vStatusECF = estVenda) then
    begin
      vDataMovimento  := FormatDateTime('dd/mm/yyyy', DMCupomFiscal.ECFImpressora.DataMovimento);
      vDataImpressora := FormatDateTime('dd/mm/yyyy', DMCupomFiscal.ECFImpressora.DataHora);
      if (vDataMovimento <> vDataImpressora) then
      begin
        lblMensagem.Caption := 'Existe cupom em aberto. Cancele o mesmo para continuar.';
        vPediSuprimento := False;
        vECFStatus      := 'CUPOM ABERTO';
      end;
    end;
    statPrincipal.Refresh;
  except
    on E : Exception do
    begin
      if ((E.Message = vMensagemECFDesligado) or (vStatusECF = estDesconhecido)) then
      begin
        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
        vECFStatus      := 'DESLIGADO';
        statPrincipal.Refresh;
      end
      else
        vECFStatus      := 'BLOQUEADO';
    end;
  end;
end;

procedure TFrmPrincipal.VerificarUltimoCupomDigitando;
var
  vobjCupomFiscal: TCupomFiscal;
begin
  vobjCupomFiscal := UClassCupomFiscal.RetornarUltimoCupom(vECF, DMCupomFiscal.ECFImpressora.NumCOO);
  // Verificar se Existe Cupom Não Finalizado
  vIDCupomFiscalDig := vobjCupomFiscal.CfiId;

  if (vIDCupomFiscalDig > 0) and ((vobjCupomFiscal.CfiSituacao = 'D') or (vobjCupomFiscal.CfiSituacao = 'S')) then
    CarregarCupom;
end;

procedure TFrmPrincipal.VerificarUltimoReducaoZ;
begin
  UClassCupomFiscal.AbrirQueryVerificaReducaoZ(TConfiguracaoECF.GetInstance.ECF_ID);
  if (DMCupomFiscal.fdqryVerificaUltimoZCFI_DT_EMISSAO.AsDateTime <> DMCupomFiscal.ECFImpressora.DataMovimento) then
  begin
    if (DMCupomFiscal.fdqryVerificaUltimoZCFI_ULTIMO_Z.AsInteger = 0) then
    begin
      try
        try
          //Mudo timeout para não dar mensagem de ACBR bloqueado
          DMCupomFiscal.ECFImpressora.TimeOut := 3600; // 60 minutos
          UClassECF.LerDadosUltimaReducaoZ;
        except
          on E: Exception do
          begin
            DMCupomFiscal.ECFImpressora.TimeOut := TConfiguracaoECF.GetInstance.ECFTimeOut;
            MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
            Self.Close;
          end;
        end;
      finally
        DMCupomFiscal.ECFImpressora.TimeOut := TConfiguracaoECF.GetInstance.ECFTimeOut;
      end;
    end;
  end;
  UClassCupomFiscal.FecharQueryVerificaReducaoZ();
end;

function TFrmPrincipal.VerificarPermissao(pPermissao: string): Boolean;
begin
  VerificarEstadoECF;
  if ((vStatusECF <> estBloqueada) or (pPermissao = 'Abrir Gaveta')) then
  begin
    if (TConfiguracaoECF.GetInstance.ECFPedirLiberacao = 'S') then
    begin
      Application.CreateForm(TFrmManLiberaAcao, FrmManLiberaAcao);
      try
        vTipoAcao.pString01 := pPermissao;

        if (pPermissao = 'Redução Z') then
          lblProduto.Caption := 'MOVIMENTO DO DIA: ' + DateToStr(DMCupomFiscal.ECFImpressora.DataMovimento);

        if (FrmManLiberaAcao.ShowModal = mrOk) then
          Result := True
        else
          Result := False;

      finally
        FreeAndNil(FrmManLiberaAcao);
        vTipoAcao.pString01 := EmptyStr;
      end;
    end
    else
    begin
      if (pPermissao = 'Liberar Venda') then
      begin
        if (MessageDlg('Deseja realmente Liberar a Venda?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Abrir Gaveta') then
      begin
        if (MessageDlg('Deseja realmente Abrir a Gaveta?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Cancelar Item') then
      begin
        if (MessageDlg('Deseja realmente Cancelar o Item do Cupom?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Cancelar Cupom') then
      begin
        if (MessageDlg('Deseja realmente Cancelar o Cupom?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Desconto Item') then
      begin
        if (MessageDlg('Deseja realmente aplicar Desconto no Item?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Desconto Cupom') then
      begin
        if (MessageDlg('Deseja realmente aplicar Desconto no Cupom?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Fechar o Caixa') then
      begin
        if (MessageDlg('Deseja realmente Fechar o Caixa?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Leitura X') then
      begin
        if (MessageDlg('Deseja realmente emitir uma Leitura X?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Memoria Fiscal') then
      begin
        if (MessageDlg('Deseja realmente emitir um Relatório de Memória Fiscal?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Redução Z') then
      begin
        lblProduto.Caption := 'MOVIMENTO DO DIA: ' + DateToStr(DMCupomFiscal.ECFImpressora.DataMovimento);
        if (MessageDlg('Deseja realmente emitir a Redução Z?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Sangria') then
      begin
        if (MessageDlg('Deseja realmente fazer uma Sangria?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end
      else
      if (pPermissao = 'Suprimento') then
      begin
        if (MessageDlg('Deseja realmente fazer um Suprimento?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
        begin
          Result := False;
          //Gero o arquivo para saber se inicei o dia
          if (not(FileExists(ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT'))) then
            FileCreate(ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT');
        end;
      end
      else
      if (pPermissao = 'Sair do Sistema') then
      begin
        if (MessageDlg('Deseja realmente Sair do Sistema?', mtConfirmation, [mbNo, mbYes], 0) = mrYes) then
          Result := True
        else
          Result := False;
      end;
    end;
  end
  else
  begin
    if (vStatusECF = estBloqueada) then
      lblMensagem.Caption := 'Reduçao Z já emitida, ECF bloqueado até as 00:00.';
  end;
end;

end.
