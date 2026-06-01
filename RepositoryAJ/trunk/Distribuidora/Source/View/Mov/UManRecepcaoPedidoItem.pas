unit UManRecepcaoPedidoItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  cxEdit, cxDBEdit,
  JvDBControls, cxTextEdit, Vcl.Mask, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxCurrencyEdit, JvBaseEdits, JvExMask,
  JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManRecepcaoPedidoItem = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtREPI_SEQUENCIA: TcxDBTextEdit;
    dbedtREPI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtREPI_QUANTIDADE: TJvDBCalcEdit;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl24: TLabel;
    dbedtREPI_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtREPI_SUB_TOTAL: TcxDBCurrencyEdit;
    edtUnidade: TcxTextEdit;
    dbedtREPI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtREPI_VALOR_ACRESCIMO: TJvDBCalcEdit;
    dbedtREPI_VALOR_DESCONTO: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtREPI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtREPI_PRODUTOExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtREPI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtREPI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtREPI_VALOR_ACRESCIMOExit(Sender: TObject);
    procedure dbedtNFI_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtREPI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto();
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManRecepcaoPedidoItem: TFrmManRecepcaoPedidoItem;

implementation

{$R *.dfm}

uses UClassRecepcaoPedido, UDMRecepcaoPedido, UClassGlobal, UntPesquisar,
  UClassProduto, UDMProduto;

{ TFrmManRecepcaoPedidoItem }

procedure TFrmManRecepcaoPedidoItem.AjustarcontrolesTela(pSituacao: string);
begin
 if (pSituacao = 'SHOW') then
  begin
    if (Acao = 'I') then
      dbedtREPI_PRODUTO.SetFocus
    else
    if (Acao = 'A') then
      dbedtREPI_QUANTIDADE.SetFocus;
  end;
  CarregarDadosProduto;
end;

procedure TFrmManRecepcaoPedidoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoPedido.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoPedido.FinalizarCadastroItem('CON', Acao);
    Self.Close;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  edtUnidade.Clear;
  if (dbedtREPI_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(dbedtREPI_PRODUTO.Text));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    edtUnidade.Text := vProduto.PrdUNVenda;
    if (Acao = 'A') or (Acao = 'I') then
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoVenda;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtUnidade.Clear;
      dbedtREPI_PRODUTO.Clear;
      dbedtREPI_PRODUTO.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManRecepcaoPedidoItem.dbedtNFI_VALOR_DESCONTOExit(
  Sender: TObject);
begin
  inherited;
  UClassRecepcaoPedido.CalcularValorPedidoItem(Acao);
end;

procedure TFrmManRecepcaoPedidoItem.dbedtREPI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtREPI_PRODUTO.SetFocus;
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

procedure TFrmManRecepcaoPedidoItem.dbedtREPI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  CarregarDadosProduto;
end;

procedure TFrmManRecepcaoPedidoItem.dbedtREPI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtREPI_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtREPI_PRODUTOButtonClick(Sender);
end;

procedure TFrmManRecepcaoPedidoItem.dbedtREPI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  UClassRecepcaoPedido.CalcularValorPedidoItem(Acao);
end;

procedure TFrmManRecepcaoPedidoItem.dbedtREPI_VALOR_ACRESCIMOExit(
  Sender: TObject);
begin
  inherited;
  UClassRecepcaoPedido.CalcularValorPedidoItem(Acao);
end;

procedure TFrmManRecepcaoPedidoItem.dbedtREPI_VALOR_UNITARIOExit(
  Sender: TObject);
begin
  inherited;
  UClassRecepcaoPedido.CalcularValorPedidoItem(Acao);
end;

procedure TFrmManRecepcaoPedidoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.IniciarCadastroItem(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;



function TFrmManRecepcaoPedidoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREPI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if (Acao = 'I') and (UClassRecepcaoPedido.VerificaExistenciaProduto(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                                                      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO.AsInteger,
                                                                      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR.AsInteger))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREPI_PRODUTO.SetFocus;
    mensagem :=  'Produto já existe nesse Pedido.';
    Result := False;
    Exit;
  end;
  if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREPI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsCurrency <= 0) then
  begin
    mensagem := 'VALOR UNITÁRIO não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsCurrency < 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREPI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
