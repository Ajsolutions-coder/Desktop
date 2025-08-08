unit UManPedidoVendaItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, cxDBEdit,
  JvDBCombobox, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask,
  UClassPedidoVenda, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxCurrencyEdit, JvExStdCtrls, JvCombobox, JvExMask,
  JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxMemo, Vcl.Graphics,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TFrmManPedidoVendaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl10: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtPEVI_SEQUENCIA: TcxDBTextEdit;
    dbedtPEVI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtPEVI_QUANTIDADE: TJvDBCalcEdit;
    dbedtPEVI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtPEVI_DESCRICAO: TcxDBTextEdit;
    dbedtPEVI_UN_VENDA: TJvDBComboEdit;
    grpTotais: TGroupBox;
    lbl13: TLabel;
    dbedtPEVI_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl8: TLabel;
    dbedtPEVI_SUB_TOTAL: TcxDBCurrencyEdit;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtPEVI_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    lbl12: TLabel;
    dbedtPEVI_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    lbl16: TLabel;
    dbedtPEVI_VALOR_DESCONTO: TcxDBCurrencyEdit;
    pnlDescAcresc: TPanel;
    grpEstoque: TGroupBox;
    grpDesconto: TGroupBox;
    lbl17: TLabel;
    dbcbbPEVI_TIPO_DESCONTO: TJvDBComboBox;
    lbl18: TLabel;
    dbedtPEVI_DESCONTO: TJvDBCalcEdit;
    grpAcrescimo: TGroupBox;
    lbl9: TLabel;
    lbl11: TLabel;
    dbcbbPEVI_TIPO_ACRESCIMO: TJvDBComboBox;
    dbedtPEVI_ACRESCIMO: TJvDBCalcEdit;
    lblConvUnidades: TLabel;
    lblQtdeMovEstoque: TLabel;
    edtDescricaoConversao: TcxTextEdit;
    dbedtPEVI_QTDE_ESTOQUE: TJvDBCalcEdit;
    dbedtPEVI_TABELA_PRECO: TJvDBComboEdit;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    edtDescricaoTabelaPreco: TcxTextEdit;
    lbl50: TLabel;
    lbl49: TLabel;
    grpComissao: TGroupBox;
    dbedtPEVI_COMISSAO: TJvDBCalcEdit;
    lbl19: TLabel;
    lbl20: TLabel;
    dbedtPEVI_VALOR_COMISSAO: TcxDBCurrencyEdit;
    dbcbbPEVI_APLICA_DESCONTO: TJvDBComboBox;
    lbl21: TLabel;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    Label1: TLabel;
    dbedtPEVI_SALDO_FLEX: TcxDBCurrencyEdit;
    dbcbbPEVI_TIPO_PRODUTO: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure dbedtPEVI_PRODUTOButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPEVI_UN_VENDAButtonClick(Sender: TObject);
    procedure dbedtPEVI_PRODUTOExit(Sender: TObject);
    procedure dbedtPEVI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtPEVI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEVI_GRADEButtonClick(Sender: TObject);
    procedure dbedtPEVI_GRADEExit(Sender: TObject);
    procedure dbedtPEVI_GRADEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtPEVI_DESCONTOExit(Sender: TObject);
    procedure dbedtPEVI_ACRESCIMOExit(Sender: TObject);
    procedure dbedtPEVI_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbedtPEVI_TABELA_PRECOExit(Sender: TObject);
    procedure dbedtPEVI_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirTabelaPrecoClick(Sender: TObject);
    procedure btnAlterarTabelaPrecoClick(Sender: TObject);
    procedure dbedtPEVI_COMISSAOExit(Sender: TObject);
    procedure edtDescricaoProdutoExit(Sender: TObject);
    procedure dbedtPEVI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtPEVI_SALDO_FLEXPropertiesEditValueChanged(Sender: TObject);
    procedure dbedtPEVI_GRADEEnter(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
    procedure CarregarDadosProdutoUnitario;
//    procedure CarregarDadosFormaPgto;
    procedure CarregarDadosGrade;
    procedure CarregarDadosTabelaPreco;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure HabilitaDesabilitaCampo;
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaItem: TFrmManPedidoVendaItem;
  vClientePermiteDesconto: string;
  vGradePrd: integer;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UntPesquisar, UClassProduto, UDMProduto, UClassGlobal,
  UClassFormaPagto, UClassGrade, UManProduto, UClassTabelaPreco, UDMTabelaPreco,
  UManTabelaPreco, UFrmPesquisarProduto;

procedure TFrmManPedidoVendaItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    grpItem.Enabled            := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpDesconto.Enabled        := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpAcrescimo.Enabled       := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');

    AjustarcontrolesTela('UN');
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
      dbedtPEVI_PRODUTO.SetFocus;

    dbedtPEVI_PRODUTO.Enabled := (Acao <> 'A');
    dbedtPEVI_TABELA_PRECO.Enabled := (Acao <> 'A');
    dbedtPEVI_GRADE.Enabled := False;

    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
      dbedtPEVI_QUANTIDADE.SetFocus;

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM.AsString = 'S') then
    begin
      dbedtPEVI_DESCRICAO.Enabled := True;
    end;

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM.AsString = 'S') then
    begin
      dbedtPEVI_VALOR_UNITARIO.Enabled := True;
    end;

    vGradePrd := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger;

    CarregarDadosProduto;
    CarregarDadosGrade;
    CarregarDadosTabelaPreco;

    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > 0)
        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;

    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency > 0)
        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;

  end
  else
  if (pSituacao = 'UN') then
  begin
    //lblConvUnidades.Visible       := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString <> EmptyStr;
    //lblQtdeMovEstoque.Visible     := lblConvUnidades.Visible;
    //edtDescricaoConversao.Visible := lblConvUnidades.Visible;
    //dbedtPEVI_QTDE_ESTOQUE.Visible := lblConvUnidades.Visible;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString;
  end;
end;

procedure TFrmManPedidoVendaItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      if (FrmManProduto.ShowModal = mrOk) then
      begin
        CarregarDadosProdutoUnitario;
      end;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtPEVI_UN_VENDA.SetFocus
  end;
end;

procedure TFrmManPedidoVendaItem.btnAlterarTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsInteger > 0))then
    Exit;
  vAberturaTabelaPreco.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsInteger;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'A', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbedtPEVI_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManPedidoVendaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtPEVI_UN_VENDA.SetFocus
  end;
end;

procedure TFrmManPedidoVendaItem.btnIncluirTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  vAberturaTabelaPreco.pInteger01 := 0;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'I', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbedtPEVI_TABELA_PRECO.SetFocus;
  end;
  // Comita Transação Vendedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMTabelaPreco.fdtrnsctnTABELA_PRECO.Active) then
    DMTabelaPreco.fdtrnsctnTABELA_PRECO.CommitRetaining;
end;

//procedure TFrmManPedidoVendaItem.CarregarDadosFormaPgto;
//var
//  objFormaPagto: TFormaPagto;
//begin
//  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
//    Exit;
//
//  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
//  try
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat = 0) And (objFormaPagto.FpgAcrecDesc = 'A') then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat := objFormaPagto.FpgValorAcresDesc;
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'P';
//    end;
//
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat = 0) And (objFormaPagto.FpgAcrecDesc = 'D') then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := objFormaPagto.FpgValorAcresDesc;
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'P';
//    end;
//  finally
//    FreeAndNil(objFormaPagto);
//  end;
//  //HabilitaDesabilitaCampo;
//end;

procedure TFrmManPedidoVendaItem.CarregarDadosGrade;
var
  vGrade: TGrade;
  vDescricaoProduto: string;
begin
  if (dbedtPEVI_GRADE.Text = EmptyStr) then
    Exit;
  vGrade := UClassGrade.RetornarDadosGradeProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger);
  try
    if (vGrade.GraID = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.Clear;
      dbedtPEVI_GRADE.SetFocus;
      raise Exception.Create('GRADE informada não existe.');
    end;
    if (vGradePrd <>  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger) then
    begin
      vDescricaoProduto := edtDescricaoProduto.Text + ' - ' + vGrade.GraDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString := vDescricaoProduto;
      vGradePrd := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger;
    end;

    edtDescricaoGrade.Text := vGrade.GraDescricao;
  finally
    FreeAndNil(vGrade);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if ((vProduto.PrdAplicaDesconto = 'N') or
        (vProduto.PrdStatus = 'P') or
        (vProduto.PrdStatus = 'Q') or
        (vClientePermiteDesconto = 'N'))
    then
    begin
      grpDesconto.Enabled := False;
      dbedtPEVI_DESCONTO.Enabled := False;
    end
    else
    begin
      grpDesconto.Enabled := True;
      dbedtPEVI_DESCONTO.Enabled := True;
    end;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
      if (vProduto.PrdTipoProduto <> 'G') then
      begin
        dbedtPEVI_GRADE.Enabled := False;
        edtDescricaoGrade.Enabled := False;
      end
      else
      begin
        dbedtPEVI_GRADE.Enabled := True;
        edtDescricaoGrade.Enabled := True;
      end;

      if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
      begin
        vProduto.PrdPrecoVenda := vProduto.PrdValorProm;
        vProduto.PrdAplicaDesconto := 'N';
      end;

      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);
      if (vValorPromQtde > 0) then
      begin
        vProduto.PrdPrecoVenda := vValorPromQtde;
        vProduto.PrdAplicaDesconto := 'N';
      end;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := vProduto.PrdDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := vProduto.PrdAplicaDesconto;

      //Pego Acrescimo e desconto se existir e puder aplicar
      UClassPedidoVenda.CarregarDadosFormaPagtoItem();

      if (vProduto.PrdAplicaDesconto = 'N') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      end;

      //Calculo o total do produto
      if (dbedtPEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassPedidoVenda.CalcularValorPedidoItem(Acao);

      dbedtPEVI_PRODUTO.Enabled := False;
    end;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency   := vProduto.PrdPesoBruto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency     := vProduto.PrdMetragemCubica;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosProdutoUnitario;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  try
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString = 'C') then
        vProduto.PrdPrecoVenda := vProduto.PrdPrecoCusto
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsCurrency > 0) then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
        begin
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsString = 'A') then
            vProduto.PrdPrecoVenda := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      + (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)))
          else
            vProduto.PrdPrecoVenda := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      - (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)));

        end
        else
          vProduto.PrdPrecoVenda := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency;
      end
      else
      begin
        vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);
        if (vValorPromQtde > 0) then
        begin
          vProduto.PrdPrecoVenda := vValorPromQtde;
          vProduto.PrdAplicaDesconto := 'N';
        end
        else
        if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
        begin
          vProduto.PrdPrecoVenda := vProduto.PrdValorProm;
          vProduto.PrdAplicaDesconto := 'N';
        end
        else
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
        begin
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsString = 'A') then
            vProduto.PrdPrecoVenda := (vProduto.PrdPrecoVenda
                                      + (vProduto.PrdPrecoVenda
                                      * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)))
          else
            vProduto.PrdPrecoVenda := (vProduto.PrdPrecoVenda
                                      - (vProduto.PrdPrecoVenda
                                      * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)));
        end;
      end;
      if (vProduto.PrdAplicaDesconto = 'N') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      end
      else
        UClassPedidoVenda.CarregarDadosFormaPagtoItem();

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := vProduto.PrdAplicaDesconto;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  if (dbedtPEVI_TABELA_PRECO.Text = EmptyStr) then
  begin
    dbedtPEVI_TABELA_PRECO.Clear;
    Exit;
  end;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger);
  if (vTabelaPreco.TbpId <> 0)then
    edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
  else
    edtDescricaoTabelaPreco.Clear;
  if (Acao = 'I') then
  begin
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.Clear;
      dbedtPEVI_TABELA_PRECO.SetFocus;
      raise Exception.Create('TABELA DE PREÇO INATIVA não pode ser informada.');
    end;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsString := vTabelaPreco.TbpTipo;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsCurrency := vTabelaPreco.TbpValor;
    CalcularValorPedidoItem(Acao);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_DESCONTOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency < 0) then
  begin
    MessageDlg('Valor de desconto não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency := 0;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_TABELA_PRECOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
        CarregarDadosTabelaPreco;
        if (Acao = 'I') then
        begin
          if (dbedtPEVI_PRODUTO.Enabled = False) then
            dbedtPEVI_UN_VENDA.SetFocus
          else
            dbedtPEVI_PRODUTO.SetFocus;
        end
        else
          dbedtPEVI_TABELA_PRECO.SetFocus;
      end
      else
      begin
        if (dbedtPEVI_PRODUTO.Enabled = False) then
          dbedtPEVI_UN_VENDA.SetFocus
        else
          dbedtPEVI_PRODUTO.SetFocus;
      end
    finally
      FrmPesquisar.Release;
      UClassTabelaPreco.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_TABELA_PRECOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEVI_TABELA_PRECO.text = EmptyStr) then
    dbedtPEVI_TABELA_PRECOButtonClick(self);
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency < 0) then
  begin
    MessageDlg('Valor de acréscimo não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := 0;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_COMISSAOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_GRADEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassGrade.RetornarQueryPesquisaProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
        CarregarDadosGrade;
        dbedtPEVI_GRADE.SetFocus;
      end
      else
        dbedtPEVI_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassGrade.FecharQueryPesquisaProduto
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_GRADEEnter(Sender: TObject);
begin
  inherited;
  //vGradePrd := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_GRADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_GRADEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEVI_GRADE.text = EmptyStr) then
    dbedtPEVI_GRADEButtonClick(self);
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtPEVI_QUANTIDADE.SetFocus;
      end
      else
        dbedtPEVI_PRODUTO.SetFocus;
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

procedure TFrmManPedidoVendaItem.dbedtPEVI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEVI_PRODUTO.text = EmptyStr) then
    dbedtPEVI_PRODUTOButtonClick(self);
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProdutoUnitario;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_SALDO_FLEXPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsCurrency > 0) then
    dbedtPEVI_SALDO_FLEX.Style.Font.Color := clGreen
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsCurrency < 0) then
    dbedtPEVI_SALDO_FLEX.Style.Font.Color := clRed
  else
    dbedtPEVI_SALDO_FLEX.Style.Font.Color := clBlue;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_UN_VENDAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisaUnidade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Unidades de Medidas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsCurrency;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.AsString;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_PRECO_VENDA.AsCurrency;
        UClassPedidoVenda.CalcularValorPedidoItem(Acao);
        AjustarcontrolesTela('UN');
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisaUnidade
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.edtDescricaoProdutoExit(Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString := Copy(edtDescricaoProduto.Text, 1, 100);
end;

procedure TFrmManPedidoVendaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.IniciarCadastroItem(Acao, ParametroAbertura);
    vClientePermiteDesconto := ParametroAbertura.pString01;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.HabilitaDesabilitaCampo;
begin
//  //Inibir se o desconto vir da forma de pagamento
//  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat > 0) then
//    dbedtPEVI_VALOR_DESCONTO.Enabled := False
//  else
//    dbedtPEVI_VALOR_DESCONTO.Enabled := True;
//  //Inibir se o acrescimo vir da forma de pagamento
//  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat > 0) then
//    dbedtPEVI_VALOR_ACRESCIMO.Enabled := False
//  else
//    dbedtPEVI_VALOR_ACRESCIMO.Enabled := True;
end;

function TFrmManPedidoVendaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;

  // Por causa da DNA em 24/06/2019 alterei para que possa duplicar itens dentro de um pedido. (Ass. Jorginho).
  // Caso haja necessidade futuramente, colocaremos uma configuração na Empresa para controlar isto. Por enquanto não vimos necessidade.
  // Apenas inibimos a censura.
//  if ((Acao = 'I')  and (UClassPedidoVenda.VerificaExistenciaProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
//                         DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger,
//                         DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger)))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtPEVI_PRODUTO.Enabled := True;
//    dbedtPEVI_PRODUTO.SetFocus;
//    mensagem :=  'Produto já existe nesse Pedido.';
//    Result := False;
//    Exit;
//  end;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency <= 0) then
  begin
    mensagem := 'VALOR UNITÁRIO não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVI_VALOR_UNITARIO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;


end.
