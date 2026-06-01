unit UManPedidoLocacaoItem;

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
  JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxMemo, Vcl.Graphics, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, dxSkinscxPCPainter, UClassGlobal,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus,
  dxDateRanges, dxScrollbarAnnotations, cxButtons, dxSkinWXI, dxUIAClasses;

type
  TFrmManPedidoLocacaoItem = class(TFrmManPadrao)
    pnlDescAcresc: TPanel;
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
    grpValores: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtPEVI_QUANTIDADE: TJvDBCalcEdit;
    dbedtPEVI_VALOR_UNITARIO: TJvDBCalcEdit;
    pnlObs: TPanel;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    lblExcedente: TLabel;
    lblDesconto: TLabel;
    grpTotais: TGroupBox;
    lbl8: TLabel;
    lbl12: TLabel;
    lbl16: TLabel;
    Label1: TLabel;
    dbedtPEVI_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtPEVI_SUB_TOTAL: TcxDBCurrencyEdit;
    dbedtPEVI_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    dbedtPEVI_VALOR_DESCONTO: TcxDBCurrencyEdit;
    dbedtPEVI_VALOR_TOTAL1: TJvDBCalcEdit;
    lbl61: TLabel;
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtPEVI_SEQUENCIA: TcxDBTextEdit;
    dbedtPEVI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtPEVI_REFERENCIA: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtPEVI_PRODUTOButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPEVI_PRODUTOExit(Sender: TObject);
    procedure dbedtPEVI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtPEVI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtPEVI_DESCONTOExit(Sender: TObject);
    procedure dbedtPEVI_ACRESCIMOExit(Sender: TObject);
    procedure dbedtPEVI_COMISSAOExit(Sender: TObject);
    procedure edtDescricaoProdutoExit(Sender: TObject);
    procedure dbedtPEVI_VALOR_UNITARIOExit(Sender: TObject);
    procedure btnExcluirGradeClick(Sender: TObject);
    procedure dbedtPEVI_COMISSAO_SUPERVISORExit(Sender: TObject);
    procedure dbcbbPEVI_TIPO_DESCONTOExit(Sender: TObject);
    procedure dbedtPEVI_REFERENCIAButtonClick(Sender: TObject);
    procedure dbedtPEVI_REFERENCIAExit(Sender: TObject);
    procedure dbedtPEVI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
    procedure CarregarDadosReferencia;
    procedure CarregarDadosProdutoUnitario;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure PedirLiberacaoDesconto();

  public
    { Public declarations }
  end;

var
  FrmManPedidoLocacaoItem: TFrmManPedidoLocacaoItem;
  vClientePermiteDesconto: string;
  vPrecoCustoProduto: Currency;
  vPerUsuario: TPermissao;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UntPesquisar, UClassProduto, UDMProduto,
  UClassFormaPagto, UClassGrade, UManProduto, UClassTabelaPreco, UDMTabelaPreco,
  UManTabelaPreco, UFrmPesquisarProduto, UDMUsuario, UManLiberacaoSenha, UDMSetorMov, UClassSetorMov;

//procedure TFrmManPedidoLocacaoItem.AjustarcontrolesTela(pSituacao: string);
//begin
//  if (pSituacao = 'SHOW') then
//  begin
//    pnlDados.Enabled := True;
//    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
//    grpItem.Enabled            := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    grpDesconto.Enabled        := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    grpAcrescimo.Enabled       := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    grpCalcularDollarNet.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S');
//    grpCalcularDollarNet.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    pnlControleGrade.Visible := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//
//    AjustarcontrolesTela('UN');
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//
//    if (Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
//      dbedtPEVI_PRODUTO.SetFocus;
//
//    dbedtPEVI_PRODUTO.Enabled := (Acao <> 'A');
//    dbedtPEVI_TABELA_PRECO.Enabled := (Acao <> 'A');
//    grpGrade.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G';
//
//    dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';
//    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
//    begin
//      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G') then
//        cxgrdGrade.SetFocus;
//      if (dbedtPEVI_QUANTIDADE.Enabled) then
//        dbedtPEVI_QUANTIDADE.SetFocus;
//    end;
//
//    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM.AsString = 'S') then
//    begin
//      dbedtPEVI_DESCRICAO.Enabled := True;
//    end;
//
//    // Antes pegava da configuração do Pedido de Venda, mas, na Unibelle eles precisavam que fosse uma censura mais ampla. Por isto
//    // eu Jorginho, troquei ideia e fizemos pegar do cadastro de Usuários, pois, aí ficaria mais acertada essa censura pelo que eles
//    // necessitavam.
//    //if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM.AsString = 'S') then
//    if (DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_VALOR_UNITARIO.AsString = 'S') then
//    begin
//      dbedtPEVI_VALOR_UNITARIO.Enabled := True;
//    end;
//
//    CarregarDadosProduto;
//    CarregarDadosTabelaPreco;
//
//    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
//    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > 0)
//        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0)
//    then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
//    end;
//
//    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
//    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency > 0)
//        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
//    end;
//
//  end
//  else
//  if (pSituacao = 'UN') then
//  begin
//    //lblConvUnidades.Visible       := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString <> EmptyStr;
//    //lblQtdeMovEstoque.Visible     := lblConvUnidades.Visible;
//    //edtDescricaoConversao.Visible := lblConvUnidades.Visible;
//    //dbedtPEVI_QTDE_ESTOQUE.Visible := lblConvUnidades.Visible;
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
//      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString
//    else
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
//      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString;
//  end;
//end;

procedure TFrmManPedidoLocacaoItem.AjustarcontrolesTela(pSituacao: string);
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
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      dbedtPEVI_REFERENCIA.Visible := True;
      dbedtPEVI_PRODUTO.Visible := False;
    end
    else
    begin
      dbedtPEVI_REFERENCIA.Visible := False;
      dbedtPEVI_PRODUTO.Visible := True;
    end;
    if (Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        dbedtPEVI_REFERENCIA.SetFocus
      else
        dbedtPEVI_PRODUTO.SetFocus;
    end;
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
    begin
      if (Acao = 'I') or (Acao = 'A') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
      end;
      dbcbbPEVI_TIPO_DESCONTO.Enabled := False;
      dbcbbPEVI_TIPO_ACRESCIMO.Enabled := False;
    end;
    dbedtPEVI_PRODUTO.Enabled := (Acao <> 'A');
    dbedtPEVI_REFERENCIA.Enabled := (Acao <> 'A');

    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      begin
        dbedtPEVI_REFERENCIA.Visible := True;
        dbedtPEVI_PRODUTO.Visible := False;
      end
      else
      begin
        dbedtPEVI_REFERENCIA.Visible := False;
        dbedtPEVI_PRODUTO.Visible := True;
      end;
      if (dbedtPEVI_QUANTIDADE.Enabled) then
        dbedtPEVI_QUANTIDADE.SetFocus;
    end;

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      CarregarDadosReferencia
    else
      CarregarDadosProduto;

    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') and
                        (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > 0)
                    and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0)
    then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;
    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency > 0)
        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0)
    then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;
    if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_PROMOCAO.AsString = 'N') then
    begin
      grpDesconto.Enabled := ((Acao = 'I') or (Acao = 'A')) and
                             not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0);
    end;

    grpAcrescimo.Enabled := ((Acao = 'I') or (Acao = 'A')) and
                            not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency > 0);

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_CAPA_ITEM.AsString <> 'S') then
    begin
      //vejo se tem desconto na capa
      if ((Acao = 'I') or (Acao = 'A')) and
         (UClassPedidoVenda.RetornarValorDesconto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'DR') > 0)
      then
      begin
        lblDesconto.Visible := True;
        lblDesconto.Caption := 'Pedido com desconto na capa. Impossível dar DESCONTO.';
        grpDesconto.Enabled := False;
      end;

      if ((Acao = 'I') or (Acao = 'A')) and
         (UClassPedidoVenda.RetornarValorDesconto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'AR') > 0)
      then
      begin
        lblDesconto.Visible := True;
        lblDesconto.Caption := 'Pedido com acréscimo na capa. Impossível dar ACRÉSCIMO.';
        grpAcrescimo.Enabled := False;
      end;
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.btnAlterarProdutoClick(Sender: TObject);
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
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally

  end;
end;

procedure TFrmManPedidoLocacaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastroItem('CAN',
                                            Acao,
                                            'L');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;

  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
  begin
    dbedtPEVI_DESCONTOExit(Self)
  end
  else
  begin

  end;

  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VENDA_MENOR_CUSTO.AsString = 'S') then
      begin
        if (vPrecoCustoProduto >
           (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency /
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency))
        then
          raise Exception.Create('PREÇO DE VENDA está menor que o PREÇO DE CUSTO. Verifique.');
      end;
    end;

    UClassPedidoVenda.FinalizarCadastroItem('CON',
                                            Acao,
                                            'L');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.btnExcluirGradeClick(Sender: TObject);
begin
  inherited;
  if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.RecordCount > 0) then
    exit;
  if (MessageDlg('Deseja excluir a Grade do Produto?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    exit;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Delete;
    UClassPedidoVenda.CalcularQtdeItem;
    btnCancelar.Enabled := False;
    btnCancelar.Visible := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    vAberturaProduto.pCurrency01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally

  end;
end;

procedure TFrmManPedidoLocacaoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Produto');
  btnIncluirProduto.Enabled := (vPerUsuario.pIncluir = 'S');
  btnAlterarProduto.Enabled := (vPerUsuario.pAlterar = 'S');

  if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0) then
    begin
      if (vProduto.PrdAplicaDesconto = 'N') or (vClientePermiteDesconto = 'N') then
      begin
        grpDesconto.Enabled := False;
        dbedtPEVI_DESCONTO.Enabled := False;
      end
      else
      begin
        grpDesconto.Enabled := True;
        dbedtPEVI_DESCONTO.Enabled := True;
      end;
    end;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        dbedtPEVI_PRODUTO.SetFocus;

        raise Exception.Create('Produto informado não existe.');
      end;

      if (TGlobal.GetInstance.EmpnVenderEstNegNFe <> 'S') then
      begin
        if (vProduto.PrdStatus = 'I') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_PRODUTO.SetFocus;

          raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
        end;
      end;

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE.AsString = 'S') then
      begin
        //SALDO ZERADO OU NEGATIVO
        if (vProduto.PrdEstoqueDeposito <= 0) then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_PRODUTO.SetFocus;

          if (vProduto.PrdEstoqueDeposito < 0) then
            raise Exception.Create('Produto com ESTOQUE NEGATIVO.');

          if (vProduto.PrdEstoqueDeposito = 0) then
            raise Exception.Create('Produto com ESTOQUE ZERADO.');
        end;
      end;

      if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
        vProduto.PrdPrecoVenda := vProduto.PrdValorProm;

      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);

      if (vValorPromQtde > 0) then
        vProduto.PrdPrecoVenda := vValorPromQtde;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger        := vProduto.PrdID;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := vProduto.PrdDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_CUSTO.AsFloat            := vProduto.PrdPrecoCusto;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := vProduto.PrdAplicaDesconto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_LIMITE_DESCONTO.AsFloat  := vProduto.PrdLimiteDesconto;
      dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency > 0) and (vProduto.PrdPercentualComissao > 0) and (vProduto.PrdCalculaComissao = 'S') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := vProduto.PrdPercentualComissao;

      if (vProduto.PrdCalculaComissao = 'N') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := 0;

      //Pego Acrescimo e desconto se existir e puder aplicar
      if (vProduto.PrdStatus <> 'P') then
      begin
        UClassPedidoVenda.CarregarDadosFormaPagtoItem();
        grpDesconto.Enabled := False;
      end
      else
        grpDesconto.Enabled := True;

      if (vProduto.PrdAplicaDesconto = 'N') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      end;

      dbedtPEVI_PRODUTO.Enabled := False
    end;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency   := vProduto.PrdPesoBruto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency     := vProduto.PrdMetragemCubica;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString   := vProduto.PrdFatorVolume;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger        := vProduto.PrdVolume;

      //armazeno para poder comparar no final
      vPrecoCustoProduto := vProduto.PrdPrecoCusto;

      //Pego Acrescimo e desconto se existir e puder aplicar
      if (vProduto.PrdStatus <> 'P') then
        grpDesconto.Enabled := True
      else
        grpDesconto.Enabled := False;

      //Calculo o total do produto
      if (dbedtPEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                                  'N',
                                                  True);
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoLocacaoItem.CarregarDadosProdutoUnitario;
var
  vProduto: TProduto;
  vObjBarra: TProdutoCodBarras;
  vValorPromQtde, vValorProdutoTabela: Currency;
begin

  if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
      Exit;

    vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  end
  else
  begin
    if (dbedtPEVI_REFERENCIA.Text = EmptyStr) then
      Exit;

    vObjBarra := UClassProduto.RetonarProdutoCodBarras(Trim(dbedtPEVI_REFERENCIA.Text));

    if (vObjBarra.PrdcProduto = 0) then
      Exit;

    vProduto := UClassProduto.RetornarDadosProduto(vObjBarra.PrdcProduto);
  end;

  try
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          dbedtPEVI_PRODUTO.SetFocus;
        end
        else
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;
        end;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        edtDescricaoProduto.Clear;
        if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          dbedtPEVI_PRODUTO.SetFocus;
        end
        else
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;
        end;

        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE.AsString = 'S') then
      begin
        //SALDO ZERADO OU NEGATIVO
        if Acao <> 'E' then
        begin
          if ((vProduto.PrdEstoqueDeposito - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency) < 0) then
          begin
            dbedtPEVI_QUANTIDADE.SetFocus;
            raise Exception.Create('Produto com ESTOQUE INSUFICIENTE.');
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.Clear;
          end;
        end;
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
          vProduto.PrdPrecoVenda := vValorPromQtde
        else
        if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
          vProduto.PrdPrecoVenda := vProduto.PrdValorProm
        else
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
        begin
          vValorProdutoTabela := UClassTabelaPreco.RetornarValorProdutoTabela(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
          if (vValorProdutoTabela > 0) then
            vProduto.PrdPrecoVenda := vValorProdutoTabela
          else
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
      end;

      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsString = EmptyStr)) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat := vProduto.PrdPrecoVenda -
                                                                              TGlobal.GetInstance.Arredondar((vProduto.PrdPrecoVenda * TGlobal.GetInstance.EmpcSemiJoiaAtacado) / 100, 2)
      else
      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (vProduto.PrdEspecial = 'S')) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoAtacado
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;

    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoLocacaoItem.CarregarDadosReferencia;
var
  vObjBarra: TProdutoCodBarras;
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Produto');
  btnIncluirProduto.Enabled := (vPerUsuario.pIncluir = 'S');
  btnAlterarProduto.Enabled := (vPerUsuario.pAlterar = 'S');

  // Fechar Grade
  UClassProduto.FecharQueryPesquisaGrade;

  if (dbedtPEVI_REFERENCIA.Text = EmptyStr) then
    Exit;

  vObjBarra := UClassProduto.RetonarProdutoCodBarras(Trim(dbedtPEVI_REFERENCIA.Text));

  if (vObjBarra.PrdcProduto = 0) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(vObjBarra.PrdcProduto);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0) then
    begin
      if (vProduto.PrdAplicaDesconto = 'N') or (vClientePermiteDesconto = 'N') then
        grpDesconto.Enabled := False
      else
        grpDesconto.Enabled := True;
    end;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
        dbedtPEVI_REFERENCIA.SetFocus;

        raise Exception.Create('Produto informado não existe.');
      end;

      if (TGlobal.GetInstance.EmpnVenderEstNegNFe <> 'S') then
      begin
        if (vProduto.PrdStatus = 'I') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;

          raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
        end;
      end;

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE.AsString = 'S') then
      begin
        //SALDO ZERADO OU NEGATIVO
        if (vProduto.PrdEstoqueDeposito <= 0) then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;

          raise Exception.Create('Produto com ESTOQUE NEGATIVO.');
        end;
      end;

      if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
        vProduto.PrdPrecoVenda := vProduto.PrdValorProm;

      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);

      if (vValorPromQtde > 0) then
        vProduto.PrdPrecoVenda := vValorPromQtde;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger        := vProduto.PrdID;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := vProduto.PrdDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;

      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsString = EmptyStr)) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat := vProduto.PrdPrecoVenda -
                                                                              TGlobal.GetInstance.Arredondar((vProduto.PrdPrecoVenda * TGlobal.GetInstance.EmpcSemiJoiaAtacado) / 100, 2)
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;

      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (vProduto.PrdEspecial = 'S')) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoAtacado;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := vProduto.PrdAplicaDesconto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_LIMITE_DESCONTO.AsFloat  := vProduto.PrdLimiteDesconto;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency > 0) and (vProduto.PrdPercentualComissao > 0) and (vProduto.PrdCalculaComissao = 'S') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := vProduto.PrdPercentualComissao;

      if (vProduto.PrdCalculaComissao = 'N') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := 0;

      //Pego Acrescimo e desconto se existir e puder aplicar
      UClassPedidoVenda.CarregarDadosFormaPagtoItem();

      if (vProduto.PrdAplicaDesconto = 'N') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      end;

      dbedtPEVI_REFERENCIA.Enabled := False
    end;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency   := vProduto.PrdPesoBruto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency     := vProduto.PrdMetragemCubica;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString   := vProduto.PrdFatorVolume;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger        := vProduto.PrdVolume;

      //armazeno para poder comparar no final
      vPrecoCustoProduto := vProduto.PrdPrecoCusto;

      //Calculo o total do produto
      if (dbedtPEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                                  'N',
                                                  True);
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_DESCONTOExit(Sender: TObject);
begin
  inherited;
//  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'P') then
  lblDesconto.Caption := EmptyStr;
  lblDesconto.Refresh;

  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
    PedirLiberacaoDesconto;

  UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                            DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                            'N',
                                            True);

  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
  begin
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency < 0) then
    begin
      MessageDlg('Valor de desconto não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency := 0;
      UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                                'N',
                                                True);
    end;
  end
  else
  begin
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency <
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency)
    then
    begin
      MessageDlg('Valor de desconto não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := 0;
      dbedtPEVI_DESCONTO.SetFocus;
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbcbbPEVI_TIPO_DESCONTOExit(Sender: TObject);
begin
  inherited;
  dbedtPEVI_DESCONTOExit(Self)
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                            DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                            'N',
                                            True);

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency < 0) then
  begin
    MessageDlg('Valor de acréscimo não pode ser menor que zero - VERIFIQUE', mtError, [mbOK], 0);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := 0;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                              'N',
                                              True);
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_COMISSAOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                              'N',
                                              True);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_COMISSAO_SUPERVISORExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                              'N',
                                              True);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        if (dbedtPEVI_VALOR_TOTAL1.Enabled) then
          dbedtPEVI_VALOR_TOTAL1.SetFocus;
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

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
    CarregarDadosProdutoUnitario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEVI_PRODUTO.text = EmptyStr) then
    dbedtPEVI_PRODUTOButtonClick(self);
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProdutoUnitario;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                              'N',
                                              True);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_REFERENCIAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 1030, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.AsString := DMProduto.fdqryPESQUISA_PRODUTOPRD_COD_BARRAS.AsString;
        CarregarDadosReferencia;
      end
      else
        dbedtPEVI_VALOR_TOTAL1.SetFocus;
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

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_REFERENCIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosReferencia();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Trim(dbedtPEVI_REFERENCIA.Text) = EmptyStr) and (key = VK_RETURN)) then
    dbedtPEVI_REFERENCIAButtonClick(Sender);
end;

procedure TFrmManPedidoLocacaoItem.dbedtPEVI_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString,
                                              'N',
                                              True);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.edtDescricaoProdutoExit(Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString := Copy(edtDescricaoProduto.Text, 1, 100);
end;

procedure TFrmManPedidoLocacaoItem.FormShow(Sender: TObject);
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
    end;
  end;
end;

procedure TFrmManPedidoLocacaoItem.PedirLiberacaoDesconto;
var
  vTabelaPreco : TTabelaPreco;
  vPedirLiberacao: Boolean;
  vPercDesconto, vValorDiferenca: Currency;
begin
  vPedirLiberacao := False;
  vValorDiferenca := 0;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
  begin
    vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger);

    if ((vTabelaPreco.TbpExcedente > 0) and (dbedtPEVI_DESCONTO.Value > 0)) then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'V') then
      begin
        vPercDesconto := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency * 100) /
                         (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency +
                          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency)) *
                          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
      end
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') then
      begin
        vValorDiferenca := Abs((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency +
                               DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency) -
                               dbedtPEVI_DESCONTO.Value);

        vPercDesconto := ((vValorDiferenca * 100) /
                         (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency +
                          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency));
      end
      else
        vPercDesconto := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency;

      if (vTabelaPreco.TbpExcedente > 0) then
      begin
        lblDesconto.Caption := 'Valor representa ' +
                                FormatCurr('##0.00', vPercDesconto) +
                                '(%) de desconto.' ;
        lblDesconto.Refresh;
      end;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
      begin
        if (vPercDesconto > vTabelaPreco.TbpExcedente) then
        begin
          dbcbbPEVI_TIPO_DESCONTO.SetFocus;
          raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
        end;
      end;
    end
    else
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > vTabelaPreco.TbpValor) then
        vPedirLiberacao := True;
    end;

    if vPedirLiberacao then
    begin
      if (Assigned(FrmManLiberacaoSenha)) then
        Exit;
      Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
      try
        if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency := 0;
          dbedtPEVI_DESCONTO.SetFocus;
        end;
      finally
        FreeAndNil(FrmManLiberacaoSenha);
      end
    end
  end;
end;

function TFrmManPedidoLocacaoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      dbedtPEVI_REFERENCIA.SetFocus
    else
      dbedtPEVI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_REPETIR_PRODUTO.AsString = 'S') then
  begin
    if ((Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G') and
       (UClassPedidoVenda.VerificaExistenciaProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                                    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger,
                                                    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString)))
    then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      begin
        dbedtPEVI_PRODUTO.Enabled := True;
        dbedtPEVI_PRODUTO.SetFocus;
        mensagem :=  'Produto já existe nesse Pedido.';
        Result := False;
        Exit;
      end;
    end;
  end;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (dbedtPEVI_QUANTIDADE.Enabled) then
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
