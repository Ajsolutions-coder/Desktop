unit UFrmFinalizaOrcamento;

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
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  cxMaskEdit, cxDropDownEdit, cxCalc,  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, cxCurrencyEdit, cxDBEdit, cxImageComboBox, Vcl.Buttons,
  dxGDIPlusClasses, System.StrUtils, Vcl.ComCtrls, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, cxImage,
  cxLabel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxDBLabel, JvExExtCtrls, JvShape,
  JvExControls, JvAnimatedImage, JvGIFCtrl, dxUIAClasses, dxSkinWXI;


type
  TFrmFinalizarOrcamento = class(TForm)
    pnlFinalizarCupom: TPanel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    pnlPgtoMostra: TPanel;
    pnlFormaPagto: TPanel;
    lbl1: TLabel;
    pnlResumo: TPanel;
    pFooterItens: TPanel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    edtValorFPG: TJvCalcEdit;
    dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit;
    grpTopo: TGroupBox;
    jvshp1: TJvShape;
    lblFooterItensTitVolume: TLabel;
    jvshp2: TJvShape;
    jvshp3: TJvShape;
    lblFooterItensTitAcrescimo: TLabel;
    jvshp4: TJvShape;
    lblFooterItensTitValorTotal: TLabel;
    lblFooterItensTitDesconto: TLabel;
    dblbl1: TcxDBLabel;
    cxDBLabel1: TcxDBLabel;
    cxDBLabel2: TcxDBLabel;
    cxDBLabel3: TcxDBLabel;
    JvShape1: TJvShape;
    JvShape2: TJvShape;
    JvShape3: TJvShape;
    JvShape4: TJvShape;
    cxstylrpstry: TcxStyleRepository;
    cxstyl: TcxStyle;
    cxstyl2: TcxStyle;
    cxgrdFormasPgto: TcxGrid;
    cxgrdblytvwFormasPgto: TcxGridDBLayoutView;
    cxgrdblytvwtmFormasPgtoFPG_IMAGEM: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmFormasPgtoFPG_DESCRICAO: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmFormasPgtoFPG_ID: TcxGridDBLayoutViewItem;
    dxLayoutGroup1: TdxLayoutGroup;
    cxgrdlytmFormasPgtoLayoutItem2: TcxGridLayoutItem;
    cxgrdlytmFormasPgtoLayoutItem5: TcxGridLayoutItem;
    cxgrdlytmFormasPgtoLayoutItem1: TcxGridLayoutItem;
    cxgrdlvl2: TcxGridLevel;
    pnlPagmento: TPanel;
    pnlRecebidos: TPanel;
    lblRecebimentos: TLabel;
    cxgrdPagamentos: TcxGrid;
    cxgrdblytvwPgtoEfetuados: TcxGridDBLayoutView;
    cxgrdblytvwtmPgtoEfetuadosFPG_IMAGEM: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosORCP_PARCELA: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosORCP_DESCRICAO: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosORCP_VALOR: TcxGridDBLayoutViewItem;
    dxlytgrp2: TdxLayoutGroup;
    cxgrdlytmPgtoEfetuadosLayoutItem3: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem5: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem9: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem11: TcxGridLayoutItem;
    cxgrdlvl1: TcxGridLevel;
    dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1: TdxLayoutAutoCreatedGroup;
    dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup2: TdxLayoutAutoCreatedGroup;
    procedure FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtValorFPGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcParcelasChange(Sender: TObject);
    procedure edtValorFPGExit(Sender: TObject);
    procedure cxgrdbtblvw1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure FormResize(Sender: TObject);
    procedure cxgrdblytvwFormasPgtoEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdblytvwFormasPgtoCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxgrdblytvwFormasPgtoCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxgrdblytvwFormasPgtoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure EfetuarPagamento();
    procedure HabilitarDigitacao(pValor: Boolean);
    procedure MontaComprovanteCliente();
    procedure AbrirTelaFinalizarPrazo();
    procedure AbrirTelaAcrescimoDesconto(pAcao: string);
    procedure AbrirTelaChequeRecebido();
    procedure FinalizaOrcamento();
    procedure CarregarDadosVendedor();

    procedure SelecionarFormaPgto(var Key: Word; Shift: TShiftState);
    procedure AjustarQuadradosPagamento(AColunas, ALinhas: Integer);
    procedure AjustarQuadradosRecebimentos();

    var
      vPodeFechar: Boolean;
  public
    { Public declarations }
    var
      vAcaoForm: string;
  end;

var
  FrmFinalizarOrcamento: TFrmFinalizarOrcamento;
  vClienteCodigo: Integer;
  vMensagemRodape: string;
  vComprovanteCliente: TStrings;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UFrmOrcamentoPesquisaCliente, UClassRecebimento, UDMBase,
  UFrmFinalizaOrcamentoPrazo, UManOrcamentoChequeRecebido, UClassVendedor,
  UManOrcamentoInformarVendedor, UDMVendedor, UClassComissionado, UManOrcamento,
  UManOrcamentoInformarComissionario, UDMComissionado, UManOrcamentoDescontoAcrescimo,
  UFrmManClienteAvulso, UMovOrcamento, UFrmManMapaMesaTouch;

procedure TFrmFinalizarOrcamento.AbrirTelaAcrescimoDesconto(pAcao: string);
begin
  try
    HabilitarDigitacao(False);
    //Validar Desconto
    if (UClassOrcamento.RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger) <= 0) then
    begin
      MessageDlg('OPERAÇÃO NÃO PERMITIDA - ITENS DO ORÇAMENTO NÃO PERMITEM DESCONTO!' + #13#10,  mtError, [mbOK], 0);
      Exit;
    end;

    Application.CreateForm(TfrmManOrcamentoDescontoAcrescimo, frmManOrcamentoDescontoAcrescimo);

    if (pAcao = 'D') then
      frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString01 := 'Desconto Venda'
    else
      frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString01 := 'Acréscimo Venda';

    frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString03 := 'Cupom';
    try
      frmManOrcamentoDescontoAcrescimo.lblDescricao.Caption := ifthen(pAcao = 'D', 'Desconto no Total', 'Acréscimo no Total');

      if not(FrmManOrcamento = nil) then
      begin
        if (FrmManOrcamento.vDescontoExcedente > 0) then
          frmManOrcamentoDescontoAcrescimo.vExcedente := FrmManOrcamento.vDescontoExcedente
        else
          frmManOrcamentoDescontoAcrescimo.vExcedente := 0;
      end;

      if (frmManOrcamentoDescontoAcrescimo.ShowModal = mrOk) then
      begin
         if (pAcao = 'D') then
        begin
          if (frmManOrcamentoDescontoAcrescimo.vIndicador = '%') and (frmManOrcamentoDescontoAcrescimo.vValor >= 100) then
            raise Exception.Create('Não é possível aplicar 100% de desconto.')
          else
          if (frmManOrcamentoDescontoAcrescimo.vIndicador = '$') and (frmManOrcamentoDescontoAcrescimo.vValor >= DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
            raise Exception.Create('Não é possível aplicar desconto maior que o Valor Total.')
          else
          if (frmManOrcamentoDescontoAcrescimo.vIndicador = '$') and (frmManOrcamentoDescontoAcrescimo.vValor >= (UClassOrcamento.RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger))) then
            raise Exception.Create('Não é possível aplicar desconto maior que o valor dos itens que permitem desconto.');

        end;
        // Aplicar Desconto
        UClassOrcamento.AcrescimoDescontoOrcamento(pAcao,
                                                   frmManOrcamentoDescontoAcrescimo.vIndicador,
                                                   frmManOrcamentoDescontoAcrescimo.vValor);
      end;
    finally
      //edtDescAcresc.Value := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);

      //edtPercDiferenca.Value := 0;

//      edtPercDiferenca.Value :=  ((DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency -
//                                   DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency)
//                                   * 100 /
//                                   DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);

      FreeAndNil(frmManOrcamentoDescontoAcrescimo);

      edtValorFPG.Value := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(True);
      if (pnlResumo.enabled) then
        edtValorFPG.SetFocus;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.AbrirTelaChequeRecebido;
var
  vAberturaCheque: TParametro;
begin
  vAberturaCheque.pInteger01 := 0;
  vAberturaCheque.pInteger02 := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'ORCAMENTO';
  vAberturaCheque.pInteger03 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
  vAberturaCheque.pInteger04 := 0; // Caixa
  try
    FrmManOrcamentoChequeRecebido := TFrmManOrcamentoChequeRecebido.Create(Self, 'I', vAberturaCheque);
    FrmManOrcamentoChequeRecebido.vValor := edtValorFPG.Value;
    if (FrmManOrcamentoChequeRecebido.ShowModal = mrok)then
      EfetuarPagamento;
    //Habilitar e desabilitar digitacao
    HabilitarDigitacao(True);
    if (pnlResumo.Enabled) then
      edtValorFPG.SetFocus;
  finally
    FrmManOrcamentoChequeRecebido.Release;
  end;
end;

procedure TFrmFinalizarOrcamento.AbrirTelaFinalizarPrazo;
begin
  Application.CreateForm(TFrmFinalizaOrcamentoPrazo, FrmFinalizaOrcamentoPrazo);
  try
    FrmFinalizaOrcamentoPrazo.vValorPrazo     := edtValorFPG.Value;
    FrmFinalizaOrcamentoPrazo.vQtdeParcela    := DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_NR_PARCELAS.AsInteger;
    FrmFinalizaOrcamentoPrazo.vTipoMoeda      := DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
    FrmFinalizaOrcamentoPrazo.vDescricaoMoeda := DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString;

    if (FrmFinalizaOrcamentoPrazo.ShowModal = mrOk) then
    begin
      EfetuarPagamento();
    end
    else
    begin
      HabilitarDigitacao(True);
      if (pnlResumo.Enabled) then
        edtValorFPG.SetFocus;
    end;
  finally
    FreeAndNil(FrmFinalizaOrcamentoPrazo);
  end;
end;

procedure TFrmFinalizarOrcamento.AjustarQuadradosPagamento(AColunas, ALinhas: Integer);
var
  W, H: Integer;
  LarguraItem, AlturaItem: Integer;
begin
  if (cxgrdFormasPgto.ClientWidth <= 0) or (cxgrdFormasPgto.ClientHeight <= 0) then
    Exit;

  if AColunas < 1 then
    AColunas := 3;

  if ALinhas < 1 then
    ALinhas := 3;

  W := cxgrdFormasPgto.ClientWidth - 40;
  H := cxgrdFormasPgto.ClientHeight - 40;

//  if W < 100 then
//    W := 100;
//
//  if H < 100 then
//    H := 100;

  LarguraItem := W div AColunas;
  AlturaItem  := H div ALinhas;

//  if LarguraItem < 90 then
//    LarguraItem := 90;
//
//  if AlturaItem < 50 then
//    AlturaItem := 50;

  cxgrdblytvwFormasPgto.BeginUpdate;
  try
    cxgrdblytvwFormasPgto.OptionsView.MaxColumnCount := AColunas;
    cxgrdblytvwFormasPgto.OptionsView.MaxRowCount := ALinhas;

    cxgrdblytvwFormasPgto.OptionsView.RecordSize.Width := LarguraItem;
    cxgrdblytvwFormasPgto.OptionsView.RecordSize.Height := AlturaItem;
  finally
    cxgrdblytvwFormasPgto.EndUpdate;
  end;
end;

procedure TFrmFinalizarOrcamento.AjustarQuadradosRecebimentos;
var
  W, H: Integer;
  LarguraItem, AlturaItem: Integer;
begin
  if (pnlPagmento.ClientWidth <= 0) or (pnlPagmento.ClientHeight <= 0) then
    Exit;

  W := pnlPagmento.ClientWidth - 40;
  H := pnlPagmento.ClientHeight - 60;

  if W < 95 then
    W := 95;

  if H < 56 then
    H := 56;

  LarguraItem := W div 4;
  AlturaItem  := H div 2;

  if LarguraItem < 95 then
    LarguraItem := 95;

  if AlturaItem < 56 then
    AlturaItem := 56;

  cxgrdblytvwPgtoEfetuados.BeginUpdate;
  try
    cxgrdblytvwPgtoEfetuados.OptionsView.MaxColumnCount := 4;
    cxgrdblytvwPgtoEfetuados.OptionsView.MaxRowCount := 2;

    cxgrdblytvwPgtoEfetuados.OptionsView.RecordSize.Width := LarguraItem;
    cxgrdblytvwPgtoEfetuados.OptionsView.RecordSize.Height := AlturaItem;
  finally
    cxgrdblytvwPgtoEfetuados.EndUpdate;
  end;

end;

procedure TFrmFinalizarOrcamento.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  //lblVendedor.Caption := EmptyStr;
  if (DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger = 0) then
  begin
//    lblVendedor.Caption := 'SEM VENDEDOR';
//    lblVendedor.Refresh;
    Exit;
  end;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger);

  try
    if (vVendedor.VdrId = 0) then
    begin
//      lblVendedor.Caption := 'SEM VENDEDOR';
//      lblVendedor.Refresh;
      Exit;
    end;

    if (not(DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') and ((vAcaoForm = 'I') or (vAcaoForm = 'A'))) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency := vVendedor.VdrComissao;

//    lblVendedor.Caption := IntToStr(vVendedor.VdrId) +
//                           ' - ' +
//                           vVendedor.VdrApelido;
//    lblVendedor.Refresh;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmFinalizarOrcamento.cxgrdblytvwFormasPgtoCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  K: Word;
begin
  AHandled := True;
  K := VK_RETURN;
  SelecionarFormaPgto(K, []);
end;

procedure TFrmFinalizarOrcamento.cxgrdblytvwFormasPgtoCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  K: Word;
begin
  AHandled := True;
  K := VK_RETURN;
  SelecionarFormaPgto(K, []);
end;

procedure TFrmFinalizarOrcamento.cxgrdblytvwFormasPgtoEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  SelecionarFormaPgto(Key, Shift);
end;

procedure TFrmFinalizarOrcamento.cxgrdblytvwFormasPgtoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  AView: TcxGridDBLayoutView;
begin
  SelecionarFormaPgto(Key, Shift);

  AView := cxgrdFormasPgto.FocusedView as TcxGridDBLayoutView;

  if AView = nil then
    Exit;

  if AView.Controller.FocusedItemIndex < 0 then
    Exit;

  case Key of
    VK_RIGHT:
      begin
        if AView.Controller.FocusedItemIndex < AView.ItemCount - 1 then
          AView.Controller.FocusedItemIndex :=
            AView.Controller.FocusedItemIndex + 1;
        //Key := 0;
      end;

    VK_LEFT:
      begin
        if AView.Controller.FocusedItemIndex > 0 then
          AView.Controller.FocusedItemIndex :=
            AView.Controller.FocusedItemIndex - 1;
        //Key := 0;
      end;
  end;
end;

procedure TFrmFinalizarOrcamento.cxgrdbtblvw1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
var
  MeuKey: word;
begin
  AHandled := True;
  MeuKey := VK_RETURN;
//  cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(cxgrdFormaPgto ,
//                                                MeuKey,
//                                                []);
end;

procedure TFrmFinalizarOrcamento.edtValorFPGExit(Sender: TObject);
var
  vTroco: Currency;
begin
  vTroco := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency + edtValorFPG.Value, 2) - TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency ,2);
  if  (vTroco > 0) then
    dbedtFC_VALOR_TROCO.Value := vTroco
  else
    dbedtFC_VALOR_TROCO.Value := 0;

  if (DMOrcamento.fdqryTB_ECFECF_INFORMAR_COMISSIONADO.AsString = 'S') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_COMISSIONADO.AsInteger < 1) then
    begin
      // Abrir query
      UClassComissionado.AbrirQueryPesquisa();
      Application.CreateForm(TFrmManorcamentoInformarComissionario, FrmManOrcamentoInformarComissionario);
      try
        // Abre tela para finalizar Cupom
        if (FrmManOrcamentoInformarComissionario.ShowModal = mrOk) then
          DMOrcamento.fdqryTB_ORCAMENTOORC_COMISSIONADO.AsInteger := DMComissionado.fdqryPESQUISA_COMISSIONADOCOM_ID.AsInteger;
      finally
        FreeAndNil(FrmManOrcamentoInformarComissionario);
        UClassComissionado.FecharQueryPesquisa;
      end;
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.edtValorFPGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Tecla Enter = se não informou valor joga valor total
  if (Key = VK_RETURN) then
  begin
    cxgrdFormasPgto.SetFocus;
  end;
end;

procedure TFrmFinalizarOrcamento.EfetuarPagamento;
begin
  try
    // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency < DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
    begin
      //UClassOrcamento.IncluirOrcamentoParcela(DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString, edtValorFPG.Value);
      UClassOrcamento.IncluirOrcamentoParcela(DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE.AsString,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS.AsString,
                                              edtValorFPG.Value,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ID.AsInteger);

      // Mudar status para sub Totalizado
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'D') then
        UClassOrcamento.MudarStatusOrcamento('S');

      UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
//      // Calcular Total
      UClassOrcamento.CalcularOrcamento;

      edtValorFPG.Value := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(True);

      edtValorFPG.SetFocus;

      // Posicionar Forma de Pagamento no primeiro registro (Registro Padrão)
      //DMOrcamento.fdmtbFormasPagto.First;
      DMOrcamento.fdqryLISTA_FORMA_PGTO.First;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

  try

    // Verificar se Valor Pago igual ou maior que Valor Total Finaliza Cupom
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency >= DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
    begin
      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      // Gerar Financeiro
      UClassOrcamento.GerarFinanceiro(DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency,
                                      DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency);


      // Alterar Status Cupom para
      UClassOrcamento.MudarStatusOrcamento('F');

      //Baixar o estoque quando for ORÇAMENTO
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString = 'O') then
      begin
        UClassOrcamento.BaixaEstoqueOrcamento(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end;

      //Pode fechar que deu tudo certo
      FinalizaOrcamento;
    end
    else
      vPodeFechar := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.FinalizaOrcamento;
begin
  try
    vPodeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //DMOrcamento.fdmtbFormasPagto.Close;
  DMOrcamento.fdqryLISTA_FORMA_PGTO.Close;
end;

procedure TFrmFinalizarOrcamento.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmFinalizarOrcamento.FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+S] - Suprimento
  if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
  begin
    Application.CreateForm(TfrmManClienteAvulso, frmManClienteAvulso);
    try
      if (frmManClienteAvulso.ShowModal = mrOk) then
        Key := VK_RETURN;
    finally
      FreeAndNil(frmManClienteAvulso);
    end;
    Exit;
  end
  else
  // F1 - Mostra painel com ajusa para atalho
//  if (Key = VK_F1) then
//    pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible
//  // ESC - Voltar pra tela de Cupom
//  else
  if (Key = VK_F7) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    if (UClassOrcamento.VerificarPermissao('Desconto Venda')) then
      AbrirTelaAcrescimoDesconto('D');
  end
  else
  if (Key = VK_F11) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    AbrirTelaAcrescimoDesconto('A');
  end
  else
  if (Key = VK_F5) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    //Abrir tela pesquisa cliente
    UClassOrcamento.AbrirQueryPesquisaCliente;
    try
      // Abre tela para finalizar Cupom
      if (FrmOrcamentoPesquisaCliente.ShowModal = mrOk) then
        DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;

    finally
      UClassOrcamento.FecharQueryPesquisaCliente;
    end;
  end
  else
  if (Key = VK_F6) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      // Abrir query
      UClassVendedor.AbrirQueryPesquisa();
      Application.CreateForm(TFrmManOrcamentoInformarVendedor, FrmManOrcamentoInformarVendedor);
      try
        // Abre tela para finalizar Cupom
        if (FrmManOrcamentoInformarVendedor.ShowModal = mrOk) then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
          DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_COD_SUPERVISOR.AsInteger;
          UClassOrcamento.CalcularOrcamento;
        end;
      finally
        FreeAndNil(FrmManOrcamentoInformarVendedor);
        UClassVendedor.FecharQueryPesquisa;
      end;
    end
    else
    if not(DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger > 0) then
    begin
      // Abrir query
      UClassVendedor.AbrirQueryPesquisa();
      Application.CreateForm(TFrmManOrcamentoInformarVendedor, FrmManOrcamentoInformarVendedor);
      try
        // Abre tela para finalizar Cupom
        if (FrmManOrcamentoInformarVendedor.ShowModal = mrOk) then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
          DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_COD_SUPERVISOR.AsInteger;
          UClassOrcamento.CalcularOrcamento;
        end;
      finally
        FreeAndNil(FrmManOrcamentoInformarVendedor);
        UClassVendedor.FecharQueryPesquisa;
      end;
    end
    else
    begin
      UClassOrcamento.MostrarMensagem('Vendedor já foi informado.');
      Exit;
    end;
  end
  else
//  if (Key = VK_F8) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
//  begin
//    // Abrir query
//    UClassComissionado.AbrirQueryPesquisa();
//    Application.CreateForm(TFrmManorcamentoInformarComissionario, FrmManOrcamentoInformarComissionario);
//    try
//      // Abre tela para finalizar Cupom
//      if (FrmManOrcamentoInformarComissionario.ShowModal = mrOk) then
//        DMOrcamento.fdqryTB_ORCAMENTOORC_COMISSIONADO.AsInteger := DMComissionado.fdqryPESQUISA_COMISSIONADOCOM_ID.AsInteger;
//    finally
//      FreeAndNil(FrmManOrcamentoInformarComissionario);
//      UClassComissionado.FecharQueryPesquisa;
//    end;
//  end//
//  else
  //F12 - Gravar sem finalizar.
  if (Key = VK_F12) then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString <> 'S') then
      begin
        if (DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency = 0) then
          FinalizaOrcamento()
        else
        begin
          if (pnlResumo.Enabled) then
            edtValorFPG.SetFocus;
          raise Exception.Create('ORÇAMENTO SUBTOTALIZADO.');
        end;
      end
      else
      begin
        FinalizaOrcamento()
      end;
    end
    else
    begin
      if ((DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString = 'S') or (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S')) then
        FinalizaOrcamento();
    end;
  end
  // ESC - Voltar pra tela de Cupom
  else
  if (key = VK_ESCAPE) then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString <> 'S') then
    begin
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'F') or (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'I')  then
      begin
        vPodeFechar := True;
        ModalResult := mrCancel;
        Exit;
      end;
      if (MessageDlg('Deseja Cancelar Finalização do Orçamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
         UClassOrcamento.CancelarFinalizacao;
         vPodeFechar := True;
         ModalResult := mrCancel;
         Exit;
      end;
    end
    else
    begin
      if (MessageDlg('Deseja fechar a Finalização do Orçamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        vPodeFechar := True;
        ModalResult := mrCancel;
        Exit;
      end;
    end;
  end
  else
  if (Key = VK_F9) then
  begin
    if (MessageDlg('Deseja cancelar o(s) PAGAMENTO(S) realizado(s) no Orçamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
       UClassOrcamento.CancelarFinalizacao;
       vPodeFechar := True;
       ModalResult := mrCancel;
       Exit;
    end;
  end
  else //Tecla [CTRL+G] - Abrir Gaveta
  if ((Shift = [ssCtrl]) and (Key = Ord('G'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Abrir Gaveta')) then
      UClassOrcamento.AbrirGaveta(True);

    Exit;
  end;
end;

procedure TFrmFinalizarOrcamento.FormResize(Sender: TObject);
begin
  pnlFinalizarCupom.Left := (ClientWidth - pnlFinalizarCupom.Width) div 2;
  pnlFinalizarCupom.Top  := (ClientHeight - pnlFinalizarCupom.Height) div 2;

  //Aqui eu passo os parametros pra poder configurar o tamanho dos quadrados da forma de pagamento
  //Adriano 18/03/2026
  AjustarQuadradosPagamento(DMOrcamento.fdqryTB_ECFECF_PGTO_TOUCH_COLUNA.AsInteger,
                            DMOrcamento.fdqryTB_ECFECF_PGTO_TOUCH_LINHA.AsInteger);

  //AjustarQuadradosRecebimentos;
end;

procedure TFrmFinalizarOrcamento.FormShow(Sender: TObject);
begin
  vPodeFechar := False;

//  Self.Height := 753;
//  Self.Width := 1030;

  if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'I') then
  begin
    //UClassOrcamento.CalculaComissao(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
    UClassOrcamento.CalcularOrcamento;

    edtValorFPG.Text := FormatCurr(',0.00', DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency);
    if (pnlResumo.Enabled) then
      edtValorFPG.SetFocus;
  end;

  // Abrir Opções de Forma de Pagto
  if (TGlobal.GetInstance.UsuFinalizarOrcamento <> 'N') then
  begin
    UClassOrcamento.AbrirListaFormaPagto;
    UClassOrcamento.AbrirFormasPagto;

    if (DMOrcamento.fdqryLISTA_FORMA_PGTO.RecordCount = 0) then
    begin
      UClassOrcamento.MostrarMensagem('Nenhuma forma de pagamento configurada. Verifique|');
    end;
  end
  else
  begin
    edtValorFPG.clear;
    pnlResumo.Enabled := False;
    pnlFormaPagto.Enabled := False;
  end;

  UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

  HabilitarDigitacao(DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F');

  edtValorFPG.Value := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

  CarregarDadosVendedor;

  Self.WindowState := wsMaximized;
end;

procedure TFrmFinalizarOrcamento.HabilitarDigitacao(pValor: Boolean);
begin
  //Desabilito os componentes para não ocorrer o problema de o usuário apertar alguma tecla durante o fechamento
  //e assim travar o sistema
  cxgrdFormasPgto.Enabled   := pValor;
  //pnlAnimacao.Visible := not(DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.RecordCount > 0);
  //pnlRecebidos.Visible := (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.RecordCount > 0);
end;

procedure TFrmFinalizarOrcamento.MontaComprovanteCliente;
begin
  vComprovanteCliente := TStringList.Create;
  vComprovanteCliente.Add('Cliente: '  + DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsString + ' - ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString);
  vComprovanteCliente.Add('Endereço: ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_ENDERECO.AsString + ', '  + DMOrcamento.fdqryPESQUISA_CLIENTECLI_NUMERO.AsString);
  vComprovanteCliente.Add('          ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_BAIRRO.AsString   + ' - ' + DMOrcamento.fdqryPESQUISA_CLIENTECID_NOME.AsString + ' - ' + DMOrcamento.fdqryPESQUISA_CLIENTEEST_SIGLA.AsString);

  if (DMOrcamento.fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
  begin
    vComprovanteCliente.Add('CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', DMOrcamento.fdqryPESQUISA_CLIENTECLI_CNPJ_CPF.AsString));
    vComprovanteCliente.Add('Insc. Estadual: ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_IE_RG.AsString);
  end
  else
  begin
    vComprovanteCliente.Add('CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', DMOrcamento.fdqryPESQUISA_CLIENTECLI_CNPJ_CPF.AsString));
    vComprovanteCliente.Add('Cart. Identidade: ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_IE_RG.AsString);
  end;

  vComprovanteCliente.Add('   ');

//    if (FrmOrcamentoPesquisaCliente.edtValorEntrada.EditValue <> 0) then begin
//      vComprovanteCliente.Add('Valor da Entrada: ' + CurrToStrF((FrmOrcamentoPesquisaCliente.edtValorEntrada.EditValue), ffCurrency, 2));
//      vComprovanteCliente.Add('   ');



  vComprovanteCliente.Add('Reconheco a divida representada pelo');
  vComprovanteCliente.Add('cupom fiscal de numero ' + DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
  vComprovanteCliente.Add('no valor a prazo de R$' + FormatFloat('##,###,0.00', edtValorFPG.Value) + '.');
//  vComprovanteCliente.Add('dividido em ' + IntToStr(FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue) + ' parcela(s) de ' + CurrToStrF(FrmOrcamentoPesquisaCliente.edtValorParcelas.EditingValue, ffCurrency, 2));
  vComprovanteCliente.Add('   ');
  vComprovanteCliente.Add('   ');

//    pPrazo := ((FrmOrcamentoPesquisaCliente.edtPrazo.EditValue * FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue) + FrmOrcamentoPesquisaCliente.edtPrazo.EditValue);

//    for pk := FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue downto 1 do begin
//      pPrazo := pPrazo - FrmOrcamentoPesquisaCliente.edtPrazo.EditValue;
//      vComprovanteCliente.Add('Parcela ' + IntToStr(pk) + ' de ' + IntToStr(FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue));
//      vComprovanteCliente.Add('com vencimento em ' + DateToStr(IncDay(Date, pPrazo)));
//      vComprovanteCliente.Add('no valor de ' + CurrToStrF(FrmOrcamentoPesquisaCliente.edtValorParcelas.EditValue, ffCurrency, 2));
//      vComprovanteCliente.Add('   ');

//      vComprovanteCliente.Add('Cliente: ' + dm.sqlBuscaClienteCLI_ID.AsString + ' - ' + dm.sqlBuscaClienteCLI_NOME.AsString);
//      vComprovanteCliente.Add('Endereço: ' + dm.sqlBuscaClienteCLI_ENDERECO.AsString + ', ' + dm.sqlBuscaClienteCLI_NUMERO.AsString);
//      vComprovanteCliente.Add('          ' + dm.sqlBuscaClienteCLI_BAIRRO.AsString + ' - ' + dm.sqlBuscaClienteCLI_CIDADE.AsString + ' - ' + dm.sqlBuscaClienteCLI_UF.AsString);
//      vComprovanteCliente.Add('CPF/CNPJ: ' + pCPF_CNPJ_Consumidor);

//      if not StringVazio(dm.sqlBuscaClienteCLI_IE.AsString) then begin
//        vComprovanteCliente.Add('Insc. Estadual: ' + dm.sqlBuscaClienteCLI_IE.AsString);
//      end;

//      if (dm.sqlConfiguracaoCFG_IMPRIME_VENDEDOR.AsInteger = 1) then begin
//        if not StringVazio(frmVendedor.edtNomeVendedor.Text) then begin
//          vComprovanteCliente.Add('Vendedor: ' + frmVendedor.edtNomeVendedor.Text);
//        end;
//      end;

      vComprovanteCliente.Add('   ');
      vComprovanteCliente.Add('Ass: ________________________________________');
      vComprovanteCliente.Add('   ');
//    end;

end;

procedure TFrmFinalizarOrcamento.pgcParcelasChange(Sender: TObject);
begin
//  if (pgcParcelas.ActivePage = tsRecebimentos) then
//  begin
//    if not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Active) then
//      UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)
//    else
//      DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
//  end
//  else
//  if (pgcParcelas.ActivePage = tsCheques) then
//  begin
//    if not(DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
//      UClassOrcamento.AbrirQueryListaCheques(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)
//    else
//      DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
//  end;
end;

procedure TFrmFinalizarOrcamento.SelecionarFormaPgto;
begin
  try
    //Tecla [CTRL+S] - Suprimento
    if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
    begin
      Application.CreateForm(TfrmManClienteAvulso, frmManClienteAvulso);
      try
        if (frmManClienteAvulso.ShowModal = mrOk) then
          Key := VK_RETURN;
      finally
        FreeAndNil(frmManClienteAvulso);
      end;
      Exit;
    end;

    // Tecla Enter = incluir parcela no ECF e Recebimento no Sitema
    if (Key = VK_RETURN) then
    begin
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = EmptyStr) then
        Exit;

      if not(edtValorFPG.Value > 0) then
      begin
        if (pnlResumo.Enabled) then
          edtValorFPG.SetFocus;
        Exit;
      end;
      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      //Verifico se teve pagamento com cartão
//      if (DMOrcamento.fdqryTB_ECFECF_NFCE_EMITIR_CARTAO.AsString = 'S') then
//      begin
        if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_EMITIR_FINALIZAR.AsString = 'S') then
        begin
          if TGlobal.GetInstance.VerificaFormularioAberto(TFrmMovOrcamento) then
            TGlobal.GetInstance.vTirarNFCe := True;

          if TGlobal.GetInstance.VerificaFormularioAberto(TfrmManMapaMesaTouch) then
            TGlobal.GetInstance.vTirarNFCe := True;
        end;
//      end;

      //Verifica se a forma de pagamento vai ter cliente
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'PZ') then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) = TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor à Prazo deve ser igual ao Valor Restante - VERIFIQUE');
        end;
        AbrirTelaFinalizarPrazo;
      end
      else
      if ((DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CH') and (DMOrcamento.fdqryTB_ECFECF_LANCAR_CHEQUE.AsString = 'S')) then
      begin
        AbrirTelaChequeRecebido;
        UClassOrcamento.AbrirQueryListaCheques(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end
      else
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) <= TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor do Cartão deve ser menor/igual ao Valor Restante - VERIFIQUE');
        end;

        if (DMOrcamento.fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO.AsString <> 'S') then
          EfetuarPagamento()
        else
          AbrirTelaFinalizarPrazo
      end
      else
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CD') then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) <= TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor do Cartão deve ser menor/igual ao Valor Restante - VERIFIQUE');
        end;

        EfetuarPagamento();
      end
      else
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'IN') then
        keybd_event(VK_F12, 0, 0, 0)
      else
      begin
        if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO.AsString = 'N') then
        begin
          if (TGlobal.GetInstance.Arredondar(dbedtFC_VALOR_TROCO.Value, 2) > 0) then
          begin
            HabilitarDigitacao(True);
            edtValorFPG.SetFocus;
            raise Exception.Create('Forma de pagamento não permite TROCO.');
          end;
        end;

        EfetuarPagamento();
      end;

      DMOrcamento.fdqryTB_ORCAMENTOORC_DT_FATURAMENTO.AsDateTime := getDate;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

end.


