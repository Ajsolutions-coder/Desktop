unit UManMovimentoProdutoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit, JvExStdCtrls, JvCombobox,
  JvDBCombobox, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask, JvExMask,
  JvToolEdit, cxMemo, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, StrUtils;

type
  TFrmManMovimentoProdutoItem = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl10: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtMVPI_SEQUENCIA: TcxDBTextEdit;
    dbedtMVPI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtMVPI_QUANTIDADE: TJvDBCalcEdit;
    dbedtMVPI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbcbbMVPI_TIPO_MOV: TJvDBComboBox;
    dbedtMVPI_UNIDADE: TJvDBComboEdit;
    Label1: TLabel;
    dbedtMVPI_VALOR_TOTAL: TcxDBCurrencyEdit;
    grpObservacao: TGroupBox;
    dbmmoMVPI_OBSERVACAO: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtMVPI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtMVPI_PRODUTOExit(Sender: TObject);
    procedure dbedtMVPI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtMVPI_VALOR_UNITARIOExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManMovimentoProdutoItem: TFrmManMovimentoProdutoItem;
  vEstoqueProduto: Currency;

implementation

{$R *.dfm}

uses UDMMovProduto, UClassMovimentoProduto, UClassGlobal, UClassProduto,
  UFrmPesquisarProduto, UDMProduto;

procedure TFrmManMovimentoProdutoItem.AjustarcontrolesTela(pSituacao: string);
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDados.Enabled := True;
  CarregarDadosProduto;
end;

procedure TFrmManMovimentoProdutoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassMovimentoProduto.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProdutoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassMovimentoProduto.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProdutoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  if (dbedtMVPI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO.Clear;
        dbedtMVPI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtMVPI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
        vProduto.PrdPrecoVenda := vProduto.PrdValorProm;

      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_QUANTIDADE.AsCurrency);

      if (vValorPromQtde > 0) then
        vProduto.PrdPrecoVenda := vValorPromQtde;

      DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_UNIDADE.AsString          := vProduto.PrdUNVenda;

      if (DMMovProduto.fdqryTB_MOV_PROD_CONFMVPC_QUAL_PRECO.AsString = 'C') then
        DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoCusto
      else
        DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoVenda;

      vEstoqueProduto := vProduto.PrdEstoqueDeposito;
    end;
  finally
    FreeAndNil(vProduto);
  end;

end;

procedure TFrmManMovimentoProdutoItem.dbedtMVPI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbcbbMVPI_TIPO_MOV.SetFocus;
      end
      else
        dbedtMVPI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProdutoItem.dbedtMVPI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProdutoItem.dbedtMVPI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    UClassMovimentoProduto.CalcularValorMovProdutoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProdutoItem.dbedtMVPI_VALOR_UNITARIOExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassMovimentoProduto.CalcularValorMovProdutoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProdutoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassMovimentoProduto.IniciarCadastroItem(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManMovimentoProdutoItem.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMVPI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO MOVIMENTO', DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbMVPI_TIPO_MOV.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_QUANTIDADE.AsCurrency <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero. VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMVPI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  if (IfThen(DMMovProduto.fdqryTB_MOV_PROD_CONFMVPC_VALIDAR_ESTOQUE.AsString = 'S', 'S', 'N') = 'S') then
  begin
    if (DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString = 'S') then
    begin
      if (DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_QUANTIDADE.AsCurrency > vEstoqueProduto) then
      begin
        mensagem := 'QUANTIDADE maior que o estoque do produto. VERIFIQUE!';
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtMVPI_QUANTIDADE.SetFocus;
        Result := False;
        Exit;
      end;
    end;
  end;

  Result := True;
end;

end.
