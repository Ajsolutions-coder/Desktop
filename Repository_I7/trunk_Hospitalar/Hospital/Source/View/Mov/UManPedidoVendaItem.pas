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
  cxGridCustomView, cxGrid, dxSkinscxPCPainter, Vcl.Menus, cxButtons;

type
  TFrmManPedidoVendaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    dbedtPEVI_SEQUENCIA: TcxDBTextEdit;
    dbedtPEVI_PROCEDIMENTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    lblExcedente: TLabel;
    lblDesconto: TLabel;
    lbl5: TLabel;
    dbedtPEVI_QUANTIDADE: TJvDBCalcEdit;
    dbedtPEVI_VALOR_UNITARIO: TJvDBCalcEdit;
    lbl6: TLabel;
    btnTipoGuia: TcxButton;
    dbedtPEVI_VALOR_TOTAL: TJvDBCalcEdit;
    lbl61: TLabel;
    pmProcedimento: TPopupMenu;
    mniNovoPlano: TMenuItem;
    mniEditarPlano: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure dbedtPEVI_PROCEDIMENTOButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPEVI_PROCEDIMENTOExit(Sender: TObject);
    procedure dbedtPEVI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtPEVI_PROCEDIMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEVI_ACRESCIMOExit(Sender: TObject);
    procedure dbedtPEVI_COMISSAOExit(Sender: TObject);
    procedure dbedtPEVI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtPEVI_VALOR_DOLLAR_UNExit(Sender: TObject);
    procedure mniEditarPlanoClick(Sender: TObject);
    procedure mniNovoPlanoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaItem: TFrmManPedidoVendaItem;
  vClientePermiteDesconto: string;
  vPrecoCustoProduto: Currency;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UntPesquisar, UClassProcedimento, UDMProcedimento, UClassGlobal,
  UClassFormaPagto, UManProcedimento, UClassTabelaPreco, UDMTabelaPreco,
  UManTabelaPreco, UDMUsuario, UManLiberacaoSenha;

procedure TFrmManPedidoVendaItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
//    grpItem.Enabled            := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    AjustarcontrolesTela('UN');
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao = 'I') then
      dbedtPEVI_PROCEDIMENTO.SetFocus;

    dbedtPEVI_PROCEDIMENTO.Enabled := (Acao <> 'A');

    dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';

    if (Acao = 'A') then
    begin
      if (dbedtPEVI_QUANTIDADE.Enabled) then
        dbedtPEVI_QUANTIDADE.SetFocus;
    end;

    CarregarDadosProduto;
  end;
end;

procedure TFrmManPedidoVendaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Procedimento na Guia?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastroItem('CAN', Acao, 'P');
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
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Procedimento na Guia?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPedidoVenda.FinalizarCadastroItem('CON', Acao, 'P');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosProduto;
var
  vProduto: TProcedimento;
  vValorPromQtde: Currency;
begin
  if (dbedtPEVI_PROCEDIMENTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProcedimento.RetornaDadosProcedimento(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.AsString);
  try
    edtDescricaoProduto.Text := vProduto.PProDescricao;

    if (Acao = 'I') then
    begin
      if (vProduto.PProCodigo = EmptyStr) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.Clear;
        dbedtPEVI_PROCEDIMENTO.SetFocus;
        raise Exception.Create('Procedimento informado não existe.');
      end;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := vProduto.PProDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PProVl_SH;
    end;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      //Calculo o total do produto
      if (dbedtPEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassPedidoVenda.CalcularValorPedidoItem(Acao, 'P');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorPedidoItem(Acao, 'P');
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency < 0) then
  begin
    MessageDlg('Valor de acréscimo não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := 0;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao, 'P');
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_COMISSAOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao, 'P');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_PROCEDIMENTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProcedimento.RetornaQueryPesquisa, 900, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Procedimentos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.AsString := DMProcedimento.fdqryPESQUISA_PROCEDIMENTOPRO_CO_PROCEDIMENTO.AsString;
        CarregarDadosProduto;
        if (dbedtPEVI_QUANTIDADE.Enabled) then
          dbedtPEVI_QUANTIDADE.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_PROCEDIMENTOExit(Sender: TObject);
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

procedure TFrmManPedidoVendaItem.dbedtPEVI_PROCEDIMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEVI_PROCEDIMENTO.text = EmptyStr) then
    dbedtPEVI_PROCEDIMENTOButtonClick(self);
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao, 'P');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_VALOR_DOLLAR_UNExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao, 'P');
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
    UClassPedidoVenda.CalcularValorPedidoItem(Acao, 'P');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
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
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.mniEditarPlanoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.AsString = EmptyStr)then
      Exit;
    vAberturaProduto.pString01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.AsAnsiString;
    try
      FrmManProcedimento := TFrmManProcedimento.Create(Self, 'A', vAberturaProduto);
      frmManProcedimento.ShowModal;
    finally
      frmManProcedimento.Release;
    end;
  finally
    dbedtPEVI_QUANTIDADE.SetFocus
  end;
end;

procedure TFrmManPedidoVendaItem.mniNovoPlanoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    vAberturaProduto.pCurrency01 := 0;
    try
      frmManProcedimento := TfrmManProcedimento.Create(Self, 'I', vAberturaProduto);
      frmManProcedimento.ShowModal;
    finally
      frmManProcedimento.Release;
    end;
  finally
    dbedtPEVI_QUANTIDADE.SetFocus
  end;

end;

function TFrmManPedidoVendaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PROCEDIMENTO', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVI_PROCEDIMENTO.SetFocus;
    Result := False;
    Exit;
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
