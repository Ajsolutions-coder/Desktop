unit UFrmManNotaFiscalSerieDItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Buttons,
  JvDBControls, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TFrmManNotaFiscalSerieDItem = class(TFrmManPadrao)
    grpDadosItem: TGroupBox;
    lbl9: TLabel;
    lbl8: TLabel;
    lbl7: TLabel;
    lbl1: TLabel;
    lbl13: TLabel;
    lbl10: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtNFCI_SEQUENCIA: TcxDBTextEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtNFCI_UNIDADE: TcxDBTextEdit;
    dbedtNFCI_QUANTIDADE: TJvDBCalcEdit;
    dbedtNFCI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtNFCI_VALOR_DESCONTO: TJvDBCalcEdit;
    dbedtNFCI_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtNFCI_PRODUTO: TJvDBComboEdit;
    btnIncluirNCM: TSpeedButton;
    btnAlterarNCM: TSpeedButton;
    edtNFCI_ALIQUOTA: TJvDBCalcEdit;
    lbl2: TLabel;
    dbedtNFCI_VALOR_ACRESCIMO: TJvDBCalcEdit;
    lbl4: TLabel;
    dbcbbNFCI_TRIBUTACAO: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure dbedtNFCI_PRODUTOExit(Sender: TObject);
    procedure dbedtNFCI_PRODUTOButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtNFCI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtNFCI_VALOR_UNITARIOExit(Sender: TObject);
    procedure edtNFCI_ALIQUOTAExit(Sender: TObject);
    procedure dbedtNFCI_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtNFCI_VALOR_ACRESCIMOExit(Sender: TObject);
    procedure btnIncluirNCMClick(Sender: TObject);
    procedure btnAlterarNCMClick(Sender: TObject);
    procedure dbedtNFCI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalSerieDItem: TFrmManNotaFiscalSerieDItem;

implementation

uses
  UClassGlobal, UDMNotaSerieD, UClassNotaSerieD, UClassProduto, UDMProduto, UntPesquisar, UManProduto;

{$R *.dfm}

procedure TFrmManNotaFiscalSerieDItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    dbedtNFCI_PRODUTO.Enabled := (Acao = 'I');

    if (Acao = 'I') then
      dbedtNFCI_PRODUTO.SetFocus;

    if (Acao = 'A') then
      dbedtNFCI_UNIDADE.SetFocus;

    CarregarDadosProduto;
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.btnAlterarNCMClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtNFCI_PRODUTO.Enabled) then
      dbedtNFCI_PRODUTO.SetFocus
    else
      dbedtNFCI_UNIDADE.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Série D?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaSerieD.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaSerieD.fdqryTB_SERIE_D_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
//    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
//      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaSerieD.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaSerieD.fdqryTB_SERIE_D_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.btnIncluirNCMClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (dbedtNFCI_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(dbedtNFCI_PRODUTO.Text, 0));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_PRODUTO.Clear;
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_UNIDADE.Clear;
        edtDescricaoProduto.Clear;
        dbedtNFCI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_PRODUTO.Clear;
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_UNIDADE.Clear;
        edtDescricaoProduto.Clear;
        dbedtNFCI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser incluído na Cotação.');
      end;

      edtDescricaoProduto.Text := vProduto.PrdDescricao;
      DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_UNIDADE.AsString          := vProduto.PrdUNVenda;
      DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoVenda;

      if ((vProduto.PrdProdTributo.PrdtIcmsCst = '10') or
         (vProduto.PrdProdTributo.PrdtIcmsCst = '60') or
         (vProduto.PrdProdTributo.PrdtIcmsCst = '70'))
      then
      begin
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_TRIBUTACAO.AsString       := 'F';
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ALIQUOTA.AsCurrency       := 0;
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency     := 0;
      end;

      if vProduto.PrdProdTributo.PrdtIcmsCst = '40' then
      begin
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_TRIBUTACAO.AsString       := 'I';
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ALIQUOTA.AsCurrency       := 0;
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency     := 0;
      end;

      if vProduto.PrdProdTributo.PrdtIcmsCst = '00' then
      begin
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_TRIBUTACAO.AsString       := 'T';
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ALIQUOTA.AsCurrency       := vProduto.PrdProdTributo.PrdtIcmsAliq;
        DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency     := TGlobal.GetInstance.Arredondar(DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency *
                                                                                                         (vProduto.PrdProdTributo.PrdtIcmsAliq / 100), 2);
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.dbedtNFCI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 960, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtNFCI_PRODUTO.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        dbedtNFCI_PRODUTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.dbedtNFCI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaSerieD.fdqryTB_SERIE_D_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalSerieDItem.dbedtNFCI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNFCI_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFCI_PRODUTOButtonClick(Sender);
end;

procedure TFrmManNotaFiscalSerieDItem.dbedtNFCI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  UClassNotaSerieD.CalcularValorSerieDItem(Acao);
end;

procedure TFrmManNotaFiscalSerieDItem.dbedtNFCI_VALOR_ACRESCIMOExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaSerieD.CalcularValorSerieDItem(Acao);
end;

procedure TFrmManNotaFiscalSerieDItem.dbedtNFCI_VALOR_DESCONTOExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaSerieD.CalcularValorSerieDItem(Acao);
end;

procedure TFrmManNotaFiscalSerieDItem.dbedtNFCI_VALOR_UNITARIOExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaSerieD.CalcularValorSerieDItem(Acao);
end;

procedure TFrmManNotaFiscalSerieDItem.edtNFCI_ALIQUOTAExit(Sender: TObject);
begin
  inherited;
  UClassNotaSerieD.CalcularValorSerieDItem(Acao);
end;

procedure TFrmManNotaFiscalSerieDItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaSerieD.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaSerieD.fdqryTB_SERIE_D_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
