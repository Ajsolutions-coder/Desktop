unit UFrmFinalizaOrcamentoPrazo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.ExtCtrls, cxContainer,
  cxTextEdit, JvDBControls, Vcl.Buttons, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxBarBuiltInMenu, cxCalc, cxPC, cxCheckBox, cxCurrencyEdit,
  dxGDIPlusClasses, Vcl.Imaging.jpeg, UManPadrao, UClassGlobal, System.ImageList, Vcl.ImgList,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxUIAClasses, dxSkinWXI;

type
  TFrmFinalizaOrcamentoPrazo = class(TForm)
    pnlFinalizarCupom: TPanel;
    pnlBotoes: TPanel;
    pnlPgtoMostra: TPanel;
    Panel2: TPanel;
    pnlCupom: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtParcelas: TJvCalcEdit;
    edtIntervalo: TJvCalcEdit;
    btnCadastraCliente: TSpeedButton;
    dbedtORC_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    ACBrEnterTab: TACBrEnterTab;
    btnConfirmar: TBitBtn;
    btnCancelar: TBitBtn;
    btnAlterarCliente: TSpeedButton;
    btnGerarRecebimento: TBitBtn;
    edtEntrada: TJvCalcEdit;
    lbl1: TLabel;
    pgcPrazo: TcxPageControl;
    tsParcelas: TcxTabSheet;
    tsNotasVencidas: TcxTabSheet;
    pnlParcelas: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbtblvwRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    cxgrdRecAbertos: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnGridDBTableViewSelecionado: TcxGridDBColumn;
    cxgrdbclmnRecAberto: TcxGridDBColumn;
    cxgrdbclmn10: TcxGridDBColumn;
    cxgrdbclmn11: TcxGridDBColumn;
    cxgrdbclmn12: TcxGridDBColumn;
    cxgrdbclmn13: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3DIAS_ATRASO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3REC_VALOR: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3VALOR_JUROS: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3FC_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3FC_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView3REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewGridDBTableView3REC_OBSERVACAO: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnl1: TPanel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl67: TLabel;
    edtRecAbertoDebito: TcxCurrencyEdit;
    edtRecAbertoJuros: TcxCurrencyEdit;
    edtRecAbertoCredito: TcxCurrencyEdit;
    edtRecAbertoTotal: TcxCurrencyEdit;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtTotalSelecionado: TcxCurrencyEdit;
    pnlLegendaRec: TPanel;
    btnBorderoRec: TBitBtn;
    grp2: TGroupBox;
    lbl12: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    img13: TImage;
    img14: TImage;
    img15: TImage;
    img17: TImage;
    img19: TImage;
    img11: TImage;
    lbl28: TLabel;
    img1: TImage;
    lbl2: TLabel;
    cxstyl1: TcxStyle;
    cxstyl2: TcxStyle;
    ilFinanceiro: TImageList;
    pnlAlterarParcelas: TPanel;
    btnAlterarParcelas: TBitBtn;
    lblAlterar: TLabel;
    grp1: TGroupBox;
    lbl13: TLabel;
    lbl22: TLabel;
    img12: TImage;
    img2: TImage;
    cxgrdbclmnRecebimentosDBTableView1REC_EDITADO: TcxGridDBColumn;
    btnDesfazerParcelas: TBitBtn;
    pnlMsgRecebimento: TPanel;
    lblMostrarParcela: TLabel;
    procedure dbedtORC_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtORC_CLIENTEExit(Sender: TObject);
    procedure btnCadastraClienteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtORC_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure dbedtORC_CLIENTEChange(Sender: TObject);
    procedure btnGerarRecebimentoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcPrazoChange(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnBorderoRecClick(Sender: TObject);
    procedure btnAlterarParcelasClick(Sender: TObject);
    procedure btnDesfazerParcelasClick(Sender: TObject);
    procedure cxgrdbtblvw1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    procedure LiberaParcelaIntervalo();
    procedure CarregarDadosCliente();
    procedure GerarRecebimentos();
    procedure GerarRecebimentosCartaoCredito();

    procedure CalcularTotalRecebimentosAbertos;
    procedure TotalizarSelecao();

    procedure DesfazerRecebimentos();
  public
    { Public declarations }
    vValorPrazo, vLimiteCredito, vTotalChequeInadiplente, vTotalRecVencidos: Currency;
    vTipoMoeda, vDescricaoMoeda: string;
    vQtdeParcela: Integer;
  end;

var
  FrmFinalizaOrcamentoPrazo: TFrmFinalizaOrcamentoPrazo;
  vPodeFechar: Boolean;
  vParcelaCli, vPrazoCli: Integer;
  ParametroAbertura: TParametro;

implementation

{$R *.dfm}

uses UDMOrcamento, UDMBase, UClassOrcamento, UFrmOrcamentoPesquisaCliente, UClassCliente,
  UManCliente, UManBorderoRecebimento, UClassBorderoRecebimento, UDMBorderoRecebimento, UClassCaixa,
  UManOrcamentoAlterarParcela, UDMCliente;

procedure TFrmFinalizaOrcamentoPrazo.AjustarControlesTela;
begin
  if ((vTipoMoeda = 'CC') and (vDescricaoMoeda = 'CARTAO CREDITO')) then
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger
  else
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger = DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
  end;

  vParcelaCli := 0;
  vPrazoCli := 0;
  vPodeFechar := False;
  pnlMsgRecebimento.Visible := False;
  CarregarDadosCliente;

  if (DMOrcamento.fdqryTB_ECFECF_LIBERAR_PARCELA.AsString = 'S') then
  begin
    edtParcelas.Value  := vQtdeParcela;
    edtParcelas.Enabled  := True;
    edtIntervalo.Enabled := True;
    lblAlterar.Visible := True;
  end
  else
  begin
    edtParcelas.Enabled  := False;
    edtIntervalo.Enabled := False;
    lblAlterar.Visible := False;
    edtParcelas.Value  := vQtdeParcela;
    edtIntervalo.Value := 30;
  end;

  if (DMOrcamento.fdqryTB_ECFECF_PERMITIR_ALTERAR_PARCELAS.AsString = 'S') then
    pnlAlterarParcelas.Visible  := True
  else
    pnlAlterarParcelas.Visible  := False;

  dbedtORC_CLIENTE.SetFocus;

  if (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount = 0) then
    btnConfirmar.Enabled := False;

  if (((vTipoMoeda = 'CC') or (vTipoMoeda = 'CC')) and (edtParcelas.Enabled)) then
    edtParcelas.SetFocus;

  if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_DEB_VCTO.AsString = 'S') then
    tsNotasVencidas.TabVisible := True
  else
    tsNotasVencidas.TabVisible := False;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbedtORC_CLIENTE.SetFocus;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnAlterarParcelasClick(Sender: TObject);
var
  vRegistro: TBookmark;
  vValorEditado, vValorOriginal, vValorDiferenca, vVlrParcEditado, vVlrParcDif, vValorAnterior: Currency;
  vQtdeParcEditada, vQtdeParcOriginal, vQtdeParcRestante, vUltId, vIdAlterdo: Integer;
  vDataAnterior: TDate;
begin
  vIdAlterdo := 0;
  vUltId     := 0;
  vValorAnterior := 0;
  vDataAnterior := 0;

  Application.CreateForm(TfrmManOrcamentoAlterarParcela, frmManOrcamentoAlterarParcela);
  try
    frmManOrcamentoAlterarParcela.edtRecId.Text := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_ID.AsString;
    frmManOrcamentoAlterarParcela.edtRecDocumento.Text := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString;
    frmManOrcamentoAlterarParcela.edtRecValorEditado.Value := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR_ORIGINAL.AsCurrency;
    frmManOrcamentoAlterarParcela.edtRecValor.Value := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency;
    frmManOrcamentoAlterarParcela.edtDtVencimento.Date := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;

    if (frmManOrcamentoAlterarParcela.ShowModal = mrOk) then
    begin
      if (DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency <>  frmManOrcamentoAlterarParcela.edtRecValor.Value) or
         (DMOrcamento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime <>  frmManOrcamentoAlterarParcela.edtDtVencimento.Date)
      then
      begin
        vIdAlterdo := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
        vValorAnterior := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency;
        vDataAnterior := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;

        DMOrcamento.fdqryLISTA_RECEBIMENTO.Edit;
          DMOrcamento.fdqryLISTA_RECEBIMENTOREC_EDITADO.AsString := 'S';
          DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency := frmManOrcamentoAlterarParcela.edtRecValor.Value;
          DMOrcamento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := frmManOrcamentoAlterarParcela.edtDtVencimento.Date;
        DMOrcamento.fdqryLISTA_RECEBIMENTO.Post;

        if (DMOrcamento.fdtrnsOrcamento.Active) then
          DMOrcamento.fdtrnsOrcamento.CommitRetaining;
      end;
    end;
  finally
    DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
    FreeAndNil(frmManOrcamentoAlterarParcela);
  end;

  vValorEditado     := 0;
  vValorOriginal    := 0;
  vQtdeParcEditada  := 0;
  vQtdeParcOriginal := 0;
  vVlrParcEditado   := 0;

  vRegistro := DMOrcamento.fdqryLISTA_RECEBIMENTO.GetBookmark;
  try
    DMOrcamento.fdqryLISTA_RECEBIMENTO.First;
    while not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      vQtdeParcOriginal := vQtdeParcOriginal + 1;
      vValorOriginal := vValorOriginal + DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR_ORIGINAL.AsCurrency ;

      if (DMOrcamento.fdqryLISTA_RECEBIMENTOREC_EDITADO.AsString = 'S') then
      begin
        vQtdeParcEditada := vQtdeParcEditada + 1;
        vValorEditado := vValorEditado + DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency ;
      end
      else
        vUltId := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;

      DMOrcamento.fdqryLISTA_RECEBIMENTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMOrcamento.fdqryLISTA_RECEBIMENTO.GotoBookmark(vRegistro);
      DMOrcamento.fdqryLISTA_RECEBIMENTO.FreeBookmark(vRegistro);
    end;
    DMOrcamento.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;

  vValorDiferenca := vValorOriginal - vValorEditado;
  vQtdeParcRestante := vQtdeParcOriginal - vQtdeParcEditada;
  vVlrParcEditado := (vValorDiferenca / vQtdeParcRestante);

  if (vValorDiferenca < 0) then
  begin
    vRegistro := DMOrcamento.fdqryLISTA_RECEBIMENTO.GetBookmark;
    try
      DMOrcamento.fdqryLISTA_RECEBIMENTO.First;
      while not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Eof) do
      begin
        if (DMOrcamento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger = vIdAlterdo) then
        begin
          DMOrcamento.fdqryLISTA_RECEBIMENTO.Edit;
            DMOrcamento.fdqryLISTA_RECEBIMENTOREC_EDITADO.AsString := 'N';
            DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency := vValorAnterior;
            DMOrcamento.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := vDataAnterior;
          DMOrcamento.fdqryLISTA_RECEBIMENTO.Post;
        end;
        DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
        DMOrcamento.fdqryLISTA_RECEBIMENTO.Next;
      end;
    finally
      if (vRegistro <> nil) and (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      begin
        DMOrcamento.fdqryLISTA_RECEBIMENTO.GotoBookmark(vRegistro);
        DMOrcamento.fdqryLISTA_RECEBIMENTO.FreeBookmark(vRegistro);
      end;
      DMOrcamento.fdqryLISTA_RECEBIMENTO.EnableControls;

      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.CommitRetaining;

      DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
    end;

    if (DMOrcamento.fdqryTB_ECFECF_LIBERAR_PARCELA.AsString = 'S') then
      lblAlterar.Visible := True
    else
      lblAlterar.Visible := False;

    pnlMsgRecebimento.Visible := False;

    MessageDlg('VALOR DIGITADO ULTRAPASSA O VALOR TOTAL DAS PARCELAS.', mtWarning, [mbOK], 0);

    //Mostrar notinhas vencidas
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_DEB_VCTO.AsString = 'S')Then
    begin
      UClassOrcamento.AbrirQueryNotasVencidas(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
      if (DMOrcamento.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
      begin
        pnlMsgRecebimento.Visible := True;
        lblMostrarParcela.Caption := 'Existe(m) notinha(s) em aberto para esse cliente.';
        lblMostrarParcela.Refresh;
        TotalizarSelecao;
      end;
    end;

    Exit;
  end
  else
  begin
    vRegistro := DMOrcamento.fdqryLISTA_RECEBIMENTO.GetBookmark;
    try
      DMOrcamento.fdqryLISTA_RECEBIMENTO.First;
      while not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Eof) do
      begin
        if (DMOrcamento.fdqryLISTA_RECEBIMENTOREC_EDITADO.AsString = 'N') then
        begin
          DMOrcamento.fdqryLISTA_RECEBIMENTO.Edit;
            DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency := vVlrParcEditado;
            DMOrcamento.fdqryLISTA_RECEBIMENTOREC_EDITADO.AsString := 'N';
          DMOrcamento.fdqryLISTA_RECEBIMENTO.Post;
        end;
        DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
        DMOrcamento.fdqryLISTA_RECEBIMENTO.Next;
      end;
    finally
      if (vRegistro <> nil) and (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      begin
        DMOrcamento.fdqryLISTA_RECEBIMENTO.GotoBookmark(vRegistro);
        DMOrcamento.fdqryLISTA_RECEBIMENTO.FreeBookmark(vRegistro);
      end;
      DMOrcamento.fdqryLISTA_RECEBIMENTO.EnableControls;

      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.CommitRetaining;
    end;

    DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;

    //Pego a diferença
    vValorEditado := 0;
    vRegistro := DMOrcamento.fdqryLISTA_RECEBIMENTO.GetBookmark;
    try
      DMOrcamento.fdqryLISTA_RECEBIMENTO.First;
      while not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Eof) do
      begin
        vValorEditado := vValorEditado + DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency ;
        DMOrcamento.fdqryLISTA_RECEBIMENTO.Next;
      end;
    finally
      if (vRegistro <> nil) and (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      begin
        DMOrcamento.fdqryLISTA_RECEBIMENTO.GotoBookmark(vRegistro);
        DMOrcamento.fdqryLISTA_RECEBIMENTO.FreeBookmark(vRegistro);
      end;
      DMOrcamento.fdqryLISTA_RECEBIMENTO.EnableControls;
    end;

    vValorDiferenca := vValorOriginal - vValorEditado;

    if (vValorDiferenca > 0) then
    begin
      vRegistro := DMOrcamento.fdqryLISTA_RECEBIMENTO.GetBookmark;
      try
        DMOrcamento.fdqryLISTA_RECEBIMENTO.First;
        while not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Eof) do
        begin
          if ((DMOrcamento.fdqryLISTA_RECEBIMENTOREC_EDITADO.AsString = 'N') and
             (DMOrcamento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger = vUltId))
          then
          begin
            DMOrcamento.fdqryLISTA_RECEBIMENTO.Edit;
              DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency := DMOrcamento.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency + vValorDiferenca;
            DMOrcamento.fdqryLISTA_RECEBIMENTO.Post;
          end;
          DMOrcamento.fdqryLISTA_RECEBIMENTO.Next;
        end;
      finally
        if (vRegistro <> nil) and (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
        begin
          DMOrcamento.fdqryLISTA_RECEBIMENTO.GotoBookmark(vRegistro);
          DMOrcamento.fdqryLISTA_RECEBIMENTO.FreeBookmark(vRegistro);
        end;
        DMOrcamento.fdqryLISTA_RECEBIMENTO.EnableControls;

        if (DMOrcamento.fdtrnsOrcamento.Active) then
          DMOrcamento.fdtrnsOrcamento.CommitRetaining;
      end;
    end;

    DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
  end;

  btnConfirmar.Enabled := (vValorDiferenca = 0);

  if (DMOrcamento.fdqryTB_ECFECF_LIBERAR_PARCELA.AsString = 'S') then
    lblAlterar.Visible := (vValorDiferenca = 0)
  else
    lblAlterar.Visible := False;

  if (vValorDiferenca > 0) then
  begin
    pnlMsgRecebimento.Visible := (vValorDiferenca > 0);
    lblMostrarParcela.Caption := 'Valor digitado é menor que o VALOR TOTAL DAS PARCELAS. Verifique!';
    lblMostrarParcela.Refresh;
  end
  else
  begin
    //Mostrar notinhas vencidas
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_DEB_VCTO.AsString = 'S')Then
    begin
      UClassOrcamento.AbrirQueryNotasVencidas(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
      if (DMOrcamento.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
      begin
        pnlMsgRecebimento.Visible := True;
        lblMostrarParcela.Caption := 'Existe(m) notinha(s) em aberto para esse cliente.';
        lblMostrarParcela.Refresh;
        TotalizarSelecao;
      end;
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnBorderoRecClick(Sender: TObject);
var
  vIdRec: Integer;
begin
  TotalizarSelecao;

  if (edtTotalSelecionado.Value = 0) then
  begin
    MessageDlg('Nenhum recebimento selecionado.', mtWarning, [mbOK], 0);
    Exit;
  end;
  try
    //Incluo o bordero
    vIdRec := UClassOrcamento.IncluirBorderoRecebimento;
    //Mostro o resultado na tela
    ParametroAbertura.pInteger01 := vIdRec;
    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(Self, 'A', ParametroAbertura);
    FrmManBorderoRecebimento.ShowModal;
  finally
    if (vIdRec > 0) then
    begin
      try
        try
          //Abrir Query Filtrando
          UClassBorderoRecebimento.AbrirQueryReciboPagamento(vIdRec,
                                                             DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
          //Gerar Relatório
          if (DMBorderoRecebimento.fdqryReciboPagamento.RecordCount > 0) then
          begin
            UClassBorderoRecebimento.ImprimirReciboPagamentoFast;
          end;
        finally
          UClassBorderoRecebimento.FecharQueryReciboPagamento;
          DMBorderoRecebimento.fdqryTB_ECF.Close;
        end;
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
        end;
      end;
    end;

    FrmManBorderoRecebimento.Release;
    DMOrcamento.fdqryLISTA_REC_ABERTO.Refresh;
    TotalizarSelecao;
    pgcPrazo.ActivePage := tsParcelas;
    dbedtORC_CLIENTE.SetFocus;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnCadastraClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnCancelarClick(Sender: TObject);
begin
  try
    UClassOrcamento.CancelarFinanceiroPrazo;
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsString = EmptyStr) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;
    vPodeFechar := True;
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnConfirmarClick(Sender: TObject);
begin
  try
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger < 1) then
      raise Exception.Create('NÃO É POSSÍVEL CONFIRMAR SEM SELECIONAR O CLIENTE!');

    if (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount < 1) then
      raise Exception.Create('NÃO É POSSÍVEL CONFIRMAR SEM GERAR AS PARCELAS!');

    vPodeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnDesfazerParcelasClick(Sender: TObject);
begin
  DesfazerRecebimentos;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnDesmarcarClick(Sender: TObject);
begin
  try
    UClassOrcamento.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnGerarRecebimentoClick(Sender: TObject);
begin
  if (((vTipoMoeda = 'CC') or (vTipoMoeda = 'CD')) and
     (DMOrcamento.fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO.AsString = 'S'))
  then
    GerarRecebimentosCartaoCredito
  else
    GerarRecebimentos;

  if (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    pgcPrazo.ActivePage := tsParcelas;

  if (btnConfirmar.Enabled) then
    cxgrdRecebimentos.SetFocus;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnMarcarClick(Sender: TObject);
begin
  try
    UClassOrcamento.MarcarRecebimentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.CalcularTotalRecebimentosAbertos;
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorTotal: Currency;
begin
  vValorDebito := 0;
  vValorCredito := 0;
  vValorJuros := 0;
  vValorTotal := 0;
  // Percorre Recebimentos Abertos e Calcula totais apenas se Query estiver ativa
  if (DMOrcamento.fdqryLISTA_REC_ABERTO.Active) then
  begin
    //  Recebimentos Abertos
    registro := DMOrcamento.fdqryLISTA_REC_ABERTO.GetBookmark;
    DMOrcamento.fdqryLISTA_REC_ABERTO.DisableControls;
    DMOrcamento.fdqryLISTA_REC_ABERTO.First;

    while not(DMOrcamento.fdqryLISTA_REC_ABERTO.Eof) do
    begin
      // Se for Debito
      if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'DP') then
      begin
        if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
        begin
          vValorDebito := (vValorDebito + DMOrcamento.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat -
                                          DMOrcamento.fdqryLISTA_REC_ABERTOVALOR_JUROS.AsFloat);
          vValorJuros := (vValorJuros + DMOrcamento.fdqryLISTA_REC_ABERTOVALOR_JUROS.AsFloat)
        end
        else
          vValorDebito := (vValorDebito + DMOrcamento.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat);
      end
      else // Se For Juros
      if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        vValorJuros := (vValorJuros + DMOrcamento.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat)
      else // Se For Crédito
      if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
        vValorCredito := (vValorCredito + DMOrcamento.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat);

      DMOrcamento.fdqryLISTA_REC_ABERTO.Next;
    end;
    DMOrcamento.fdqryLISTA_REC_ABERTO.EnableControls;
    if (Registro <> nil) and (DMOrcamento.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
      DMOrcamento.fdqryLISTA_REC_ABERTO.GotoBookmark(Registro);
      DMOrcamento.fdqryLISTA_REC_ABERTO.FreeBookmark(Registro);
    end;

    // Total Recebido = (Debito + Juros - Crédito)
    vValorTotal := (vValorDebito + vValorJuros - vValorCredito);
  end;
  edtRecAbertoDebito.Value   := vValorDebito;
  edtRecAbertoJuros.Value    := vValorJuros;
  edtRecAbertoCredito.Value  := vValorCredito;
  edtRecAbertoTotal.Value    := vValorTotal;
end;

procedure TFrmFinalizaOrcamentoPrazo.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtORC_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;

  vCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);

  //Mostrar notinhas vencidas
  if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_DEB_VCTO.AsString = 'S')Then
  begin
    UClassOrcamento.AbrirQueryNotasVencidas(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
    if (DMOrcamento.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
      pnlMsgRecebimento.Visible := True;
      lblMostrarParcela.Caption := 'Existe(m) notinha(s) em aberto para esse cliente.';
      lblMostrarParcela.Refresh;
      TotalizarSelecao;
    end;
  end;

  try
    edtRazaoSocial.Text     := vCliente.CliRSocialNome;

    if vCliente.CliNrParcelas > 0 then
    edtParcelas.Value       := vCliente.CliNrParcelas;

    edtIntervalo.Value      := vCliente.CliIntervalo;
    vLimiteCredito          := vCliente.CliLimiteDisponivel;
    vTotalChequeInadiplente := UClassCliente.TotalChequeInadiplente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
    vTotalRecVencidos       := UClassCliente.TotalRecebimentosVencidos(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);

    vParcelaCli             := vCliente.CliNrParcelas;
    vPrazoCli               := vCliente.CliIntervalo;

//    if not(edtParcelas.Value > 0) then
//      edtParcelas.Value := 1;

    if not(edtIntervalo.Value > 0) then
      edtIntervalo.Value := 30;

    if (vCliente.CliId = 0) then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
      dbedtORC_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
      edtRazaoSocial.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.cxgrdbtblvw1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if (AViewInfo.GridRecord.Values[cxgrdbclmnGridDBTableView3REC_DT_VENCIMENTO.Index] < getDate)then
    ACanvas.Canvas.Font.Color := $000000B9;

end;

procedure TFrmFinalizaOrcamentoPrazo.cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Post;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;

  UClassOrcamento.AbrirQueryPesquisaCliente;
  try
    FrmOrcamentoPesquisaCliente := TFrmOrcamentoPesquisaCliente.Create(Self);
    try
      if (FrmOrcamentoPesquisaCliente.ShowModal = mrOk) then
      begin
        if DMOrcamento.fdqryPESQUISA_CLIENTE.Active and
           not DMOrcamento.fdqryPESQUISA_CLIENTE.IsEmpty
        then
        begin
          if not (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
            DMOrcamento.fdqryTB_ORCAMENTO.Edit;

          DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger :=
            DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;

          CarregarDadosCliente;

          if not (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_DEB_VCTO.AsString = 'S') then
            pgcPrazo.ActivePage := tsParcelas
          else
            pgcPrazo.ActivePage := tsNotasVencidas;

          if btnGerarRecebimento.CanFocus then
            btnGerarRecebimento.SetFocus;

          if not (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_DEB_VCTO.AsString = 'S') then
          begin
            if ((vPrazoCli > 0) and (vParcelaCli > 0)) then
              btnGerarRecebimentoClick(Sender);
          end;
        end;
      end;
    finally
      FreeAndNil(FrmOrcamentoPesquisaCliente);
    end;
  finally
    UClassOrcamento.FecharQueryPesquisaCliente;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEChange(Sender: TObject);
begin
  UClassOrcamento.CancelarFinanceiroPrazo;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEExit(Sender: TObject);
begin
  try
    CarregarDadosCliente;

    //Aqui gero tudo se estiver configurado na conta do cliente
    if not(DMOrcamento.fdqryTB_ECFECF_MOSTRAR_DEB_VCTO.AsString = 'S')Then
    begin
      if ((vPrazoCli > 0) and (vParcelaCli > 0)) then
        btnGerarRecebimentoClick(Sender);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (dbedtORC_CLIENTE.text = EmptyStr) then
  begin
    UClassOrcamento.AbrirQueryNotasVencidas(StrToIntDef(dbedtORC_CLIENTE.Text, 0));
    dbedtORC_CLIENTEButtonClick(self);
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.DesfazerRecebimentos;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
  vPercComissaoRecebimento : Currency;
  vPodeParcelar: Boolean;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;
    vPodeParcelar := True;

    UClassOrcamento.CancelarFinanceiroPrazo;

    if (vLimiteCredito < vValorPrazo) then
    begin
      vMsgLimite := 'VALOR A PRAZO: ' + FormatFloat('R$ ,0.00', vValorPrazo) + sLineBreak +
                    'LIMITE DE CREDITO DISPONIVEL: ' + FormatFloat('R$ ,0.00', vLimiteCredito) + sLineBreak + sLineBreak;
    end;

    if (vTotalChequeInadiplente > 0) then
    begin
      vMsgCheque := 'Total em CHEQUES DEVOLVIDOS: ' + FormatFloat('R$ ,0.00', vTotalChequeInadiplente) + sLineBreak + sLineBreak;
    end;

    if (vTotalRecVencidos > 0) then
    begin
      vMsgRcbtoVcto := 'Total de RECEBIMENTOS VENCIDOS: ' + FormatFloat('R$ ,0.00', vTotalRecVencidos) + sLineBreak + sLineBreak;
    end;

    if ((vTotalChequeInadiplente > 0) or (vTotalRecVencidos > 0)) then
    begin
      if MessageDlg('Não é possível parcelar valor para o cliente informado.' + sLineBreak + sLineBreak + sLineBreak +
                     vMsgCheque +
                     vMsgRcbtoVcto +
                    'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
      then
      begin
        if (UClassOrcamento.VerificarPermissao('Liberar Venda')) then
          btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0)
        else
          raise Exception.Create('Venda não será concluída! Verifique!');
      end
      else
        vPodeParcelar := False;
    end;

    if (vLimiteCredito < vValorPrazo) then
    begin
      if MessageDlg('Não é possível parcelar valor para o cliente informado.' + sLineBreak + sLineBreak + sLineBreak +
                     vMsgLimite +
                    'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
      then
      begin
        if (UClassOrcamento.VerificarPermissao('Libera Limite')) then
          btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0)
        else
          raise Exception.Create('Venda não será concluída! Verifique!');
      end
      else
        vPodeParcelar := False;
    end;

    if (vPodeParcelar = True) then
    begin
      if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
      begin
        UClassOrcamento.GerarFinanceiroPrazo(edtParcelas.AsInteger,
                                             edtIntervalo.AsInteger,
                                             edtEntrada.AsInteger,
                                             vValorPrazo,
                                             DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency,
                                             DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency);

        UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end;
    end;

    btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DMOrcamento.fdqryLISTA_REC_ABERTO.Close;
end;

procedure TFrmFinalizaOrcamentoPrazo.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmFinalizaOrcamentoPrazo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) and (btnConfirmar.Enabled) then
    btnConfirmar.Click
  else
  if (Key = VK_F2) then
    btnGerarRecebimento.Click
  else
  if (Key = VK_ESCAPE) and (btnCancelar.Enabled) then
    btnCancelar.Click
  else
  if ((Key = VK_F4) and (btnCancelar.Enabled) and (lblAlterar.Visible = True)) then
  begin
    if (UClassOrcamento.VerificarPermissao('Liberar Venda')) then
      LiberaParcelaIntervalo;
    Exit;
  end;

  if ((Key = VK_F7) and (tsNotasVencidas.Visible = True)) then
  begin
    btnBorderoRec.Click;
  end;

  if (Key = VK_F3) then
  begin
    btnAlterarParcelas.Click;
    Exit;
  end;

  if (Key = VK_F9) then
  begin
    if (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      btnDesfazerParcelas.Click;
      Exit;
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.FormShow(Sender: TObject);
begin
  try
    Self.Height := 734;
    Self.Width := 1030;

    UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.GerarRecebimentos;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
  vPercComissaoRecebimento : Currency;
  vPodeParcelar: Boolean;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;
    vPodeParcelar := True;

    UClassOrcamento.CancelarFinanceiroPrazo;

    if (vLimiteCredito < vValorPrazo) then
    begin
      vMsgLimite := 'VALOR A PRAZO: ' + FormatFloat('R$ ,0.00', vValorPrazo) + sLineBreak +
                    'LIMITE DE CREDITO DISPONIVEL: ' + FormatFloat('R$ ,0.00', vLimiteCredito) + sLineBreak + sLineBreak;
    end;

    if (vTotalChequeInadiplente > 0) then
    begin
      vMsgCheque := 'Total em CHEQUES DEVOLVIDOS: ' + FormatFloat('R$ ,0.00', vTotalChequeInadiplente) + sLineBreak + sLineBreak;
    end;

    if (vTotalRecVencidos > 0) then
    begin
      vMsgRcbtoVcto := 'Total de RECEBIMENTOS VENCIDOS: ' + FormatFloat('R$ ,0.00', vTotalRecVencidos) + sLineBreak + sLineBreak;
    end;

    if ((vTotalChequeInadiplente > 0) or (vTotalRecVencidos > 0)) then
    begin
      if MessageDlg('Não é possível parcelar valor para o cliente informado.' + sLineBreak + sLineBreak + sLineBreak +
                     vMsgCheque +
                     vMsgRcbtoVcto +
                    'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
      then
      begin
        if (UClassOrcamento.VerificarPermissao('Liberar Venda')) then
          btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0)
        else
          raise Exception.Create('Venda não será concluída! Verifique!');
      end
      else
        vPodeParcelar := False;
    end;

    if (vLimiteCredito < vValorPrazo) then
    begin
      if MessageDlg('Não é possível parcelar valor para o cliente informado.' + sLineBreak + sLineBreak + sLineBreak +
                     vMsgLimite +
                    'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
      then
      begin
        if (UClassOrcamento.VerificarPermissao('Libera Limite')) then
          btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0)
        else
          raise Exception.Create('Venda não será concluída! Verifique!');
      end
      else
        vPodeParcelar := False;
    end;

    if (vPodeParcelar = True) then
    begin
      if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
      begin
        UClassOrcamento.GerarFinanceiroPrazo(edtParcelas.AsInteger,
                                             edtIntervalo.AsInteger,
                                             edtEntrada.AsInteger,
                                             vValorPrazo,
                                             DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency,
                                             DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency);

        UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end;
    end;

    btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.GerarRecebimentosCartaoCredito;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;
    UClassOrcamento.CancelarFinanceiroPrazo;

    if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
    begin
      UClassOrcamento.GerarFinanceiroCartaoCredito(edtParcelas.AsInteger,
                                                   edtIntervalo.AsInteger,
                                                   vValorPrazo,
                                                   DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency,
                                                   DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency);

      UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
    end;
    btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.LiberaParcelaIntervalo;
begin
  edtParcelas.Enabled  := True;
  edtIntervalo.Enabled := True;
  edtParcelas.SetFocus;
end;

procedure TFrmFinalizaOrcamentoPrazo.pgcPrazoChange(Sender: TObject);
begin
  if (pgcPrazo.ActivePage = tsNotasVencidas) and not(DMOrcamento.fdqryLISTA_REC_ABERTO.active) then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
      UClassCliente.AbrirQueryRecebimentosAbertos(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger)
    else
      DMCliente.fdqryLISTA_CONTATO.Close;

    CalcularTotalRecebimentosAbertos;
    TotalizarSelecao;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado, qtSel: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  //Aqui apelei
  CalcularTotalRecebimentosAbertos;

  if not(DMOrcamento.fdqryLISTA_REC_ABERTO.Active) then
    Exit;

  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtRecSelecionado := 0;
  qtJurosSelecionado := 0;
  qtSel := 0;
  vlCredSelecionado := 0;
  vlRecSelecionado := 0;
  vlJurosSelecionado := 0;
  reg := DMOrcamento.fdqryLISTA_REC_ABERTO.GetBookmark;
  DMOrcamento.fdqryLISTA_REC_ABERTO.DisableControls;
  try
    DMOrcamento.fdqryLISTA_REC_ABERTO.First;
    while (not (DMOrcamento.fdqryLISTA_REC_ABERTO.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString = 'S') then
      begin
        if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMOrcamento.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
        end
        else
        if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'DP') then
        begin
          if (DMOrcamento.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat > (DMOrcamento.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat +
                                                                          TGlobal.GetInstance.iif(DMOrcamento.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0,
                                                                                                  DMOrcamento.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0))) then
          begin
            inc(qtRecSelecionado);
            if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
              //vlRecSelecionado := vlRecSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat - DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat - TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0)
              vlRecSelecionado := vlRecSelecionado + DMOrcamento.fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO.AsFloat
            else
              vlRecSelecionado := vlRecSelecionado + DMOrcamento.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;

            if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') and (DMOrcamento.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat +  TGlobal.GetInstance.iif(DMOrcamento.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMOrcamento.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0) > 0) then
            begin
              inc(qtJurosSelecionado);
              vlJurosSelecionado := vlJurosSelecionado + DMOrcamento.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMOrcamento.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMOrcamento.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0);
            end
          end
          else
          begin
            inc(qtJurosSelecionado);
            vlJurosSelecionado := vlJurosSelecionado + DMOrcamento.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
          end;
        end
        else
        if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMOrcamento.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
        end;
        inc(qtSel);
      end;

      DMOrcamento.fdqryLISTA_REC_ABERTO.Next;
    end;
  finally
    if (reg <> nil) and (DMOrcamento.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
       DMOrcamento.fdqryLISTA_REC_ABERTO.GotoBookmark(reg);
       DMOrcamento.fdqryLISTA_REC_ABERTO.FreeBookmark(reg);
    end;
    DMOrcamento.fdqryLISTA_REC_ABERTO.EnableControls;
  end;

  // Atualizar Labels
  edtTotalSelecionado.Text := FormatFloat('#,###,##0.00', vlRecSelecionado);
  edtTotalSelecionado.Refresh;
end;

end.
