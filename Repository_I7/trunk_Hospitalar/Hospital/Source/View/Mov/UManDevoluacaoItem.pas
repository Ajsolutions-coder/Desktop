unit UManDevoluacaoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, JvBaseEdits,
  JvDBControls, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, Vcl.Buttons,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmManDevolucaoItem = class(TFrmManPadrao)
    Panel1: TPanel;
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtDEVI_SEQUENCIA: TcxDBTextEdit;
    dbcbbDEVI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtDEVI_QUANTIDADE: TJvDBCalcEdit;
    dbedtDEVI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbcbbDEVI_UN_VENDA: TJvDBComboEdit;
    dbcbbDEVI_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    dbedtDEVI_VALOR_COMISSAO: TJvDBCalcEdit;
    lbl22: TLabel;
    Label1: TLabel;
    dbedtDEVI_COMISSAO: TJvDBCalcEdit;
    Label2: TLabel;
    dbedtDEVI_VALOR_TOTAL: TJvDBCalcEdit;
    grpEstoque: TGroupBox;
    lblConvUnidades: TLabel;
    lblQtdeMovEstoque: TLabel;
    edtDescricaoConversao: TcxTextEdit;
    dbedtDEVI_QTDE_ESTOQUE: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtDEVI_QUANTIDADEExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosPedidoVenda();
    procedure CarregarDadosOrcamento();
    procedure CarregarDadosGrade;

  public
    { Public declarations }
  end;

var
  frmManDevolucaoItem: TfrmManDevolucaoItem;
  vQtdePedidoOriginal, vQtdeOrcamentoOriginal: Currency;

implementation

{$R *.dfm}

uses UClassGlobal, UClassDevolucao, UDMDevolucao, UntPesquisar, UClassProduto,
  UClassGrade;

procedure TfrmManDevolucaoItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    vQtdePedidoOriginal := 0;
    vQtdeOrcamentoOriginal := 0;
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    grpItem.Enabled := (Acao = 'I') or (Acao = 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbDEVI_PRODUTO.Enabled := False;
    dbcbbDEVI_GRADE.Enabled := False;

    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'O') then
      CarregarDadosOrcamento
    else
      CarregarDadosPedidoVenda;

    CarregarDadosGrade;
    if (Acao = 'A') or (Acao = 'I') then
      dbedtDEVI_QUANTIDADE.SetFocus;
  end
  else
  if (pSituacao = 'UN') then
  begin
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString = 'M') then
      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsString
    else
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString = 'D') then
      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsString;
  end
end;

procedure TfrmManDevolucaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item da Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDevolucao.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucaoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item da Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDevolucao.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucaoItem.CarregarDadosGrade;
var
  vGrade: TGrade;
begin
  if (dbcbbDEVI_GRADE.Text = EmptyStr) then
    Exit;
  vGrade := UClassGrade.RetornarDadosGradeProduto(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger, DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
//      if (vGrade.GraID = 0) then
//      begin
//        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.Clear;
//        raise Exception.Create('GRADE informada não existe.');
//      end;
      edtDescricaoGrade.Text := vGrade.GraDescricao;
    end;
  finally
    FreeAndNil(vGrade);
  end;
end;

procedure TfrmManDevolucaoItem.CarregarDadosOrcamento;
begin
  if not(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger > 0) then
    Exit;
  //Filtro a query para importar os dados do pedido de venda
  UClassDevolucao.AbrirQueryImportarOrcamentoItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger, DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SEQUENCIAL_ORIGEM.AsInteger);
  edtDescricaoProduto.Text := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPRD_DESCRICAO.AsString;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    //Preencho os campos que preciso
    vQtdeOrcamentoOriginal                                        := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPEVI_QUANTIDADE.AsFloat;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA.AsString      := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPRD_UN_VENDA.AsString;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat := (DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsFloat
                                                                      / DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPEVI_QUANTIDADE.AsFloat);
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO.AsString  := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPRD_TIPO_PRODUTO.AsString;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat     := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPEVI_QUANTIDADE.AsFloat;

    if (DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMORCI_GRADE.AsString <> EmptyStr) then
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.AsInteger := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMORCI_GRADE.AsInteger;
  end;
  AjustarcontrolesTela('UN');
  //Carregar dados do grade
  CarregarDadosGrade;
end;

procedure TfrmManDevolucaoItem.CarregarDadosPedidoVenda;
begin
  if not(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger > 0) then
    Exit;
  //Filtro a query para importar os dados do pedido de venda
  UClassDevolucao.AbrirQueryImportarPedidoVendaItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger, DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger);
  edtDescricaoProduto.Text := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    //Preencho os campos que preciso
    vQtdePedidoOriginal                                             := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA.AsString        := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsFloat
                                                                       / DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat);
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO.AsString    := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat       := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMQUANTIDADE.AsFloat;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UNITARIO_FLEX.AsFloat    := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX.AsFloat;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SALDO_FLEX.AsFloat       := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsFloat;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsFloat   := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat     := (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat);

    if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_GRADE.AsString <> EmptyStr) then
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.AsInteger := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger;
  end;
  AjustarcontrolesTela('UN');
  //Carregar dados do grade
  CarregarDadosGrade;
end;

procedure TfrmManDevolucaoItem.dbedtDEVI_QUANTIDADEExit(Sender: TObject);
var
  vQtde : Currency;
begin
  inherited;
  vQtde := 0;

  if (ParametroAbertura.pString01 = 'O') then
    vQtde := vQtdeOrcamentoOriginal
  else
    vQtde := vQtdePedidoOriginal;

  if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency > vQtde) then
  begin
    MessageDlg('QUANTIDADE digitada maior que a quantidade vendida!', mtError, [mbOK], 0);
    dbedtDEVI_QUANTIDADE.SetFocus;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency := vQtde;
    Exit;
  end;
  if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency < 0) then
  begin
    MessageDlg('QUANTIDADE digita menor que zero.', mtError, [mbOK], 0);
    dbedtDEVI_QUANTIDADE.SetFocus;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency := vQtde;
    Exit;
  end;

  UClassDevolucao.CalcularValorDevolucaoItem(Acao);
end;

procedure TfrmManDevolucaoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucao.IniciarCadastroItem(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManDevolucaoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
