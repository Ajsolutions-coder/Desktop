unit UManCargaItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Mask, JvDBControls,
  cxDBEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvToolEdit, JvExMask, cxTextEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxCurrencyEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxCheckBox,
  cxGridCustomPopupMenu, cxGridPopupMenu, System.Variants, cxCalc, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManCargaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    dbedtCARGI_SEQUENCIA: TcxDBTextEdit;
    dbedtCARGI_PEDIDO: TJvDBComboEdit;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtPEV_CLIENTE: TcxDBTextEdit;
    lbl8: TLabel;
    dbedtCID_NOME: TcxDBTextEdit;
    dbedtEST_SIGLA: TcxDBTextEdit;
    dbedtPEV_VENDEDOR: TcxDBTextEdit;
    dbedtPEV_DT_EMISSAO: TJvDBDateEdit;
    dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit;
    lbl9: TLabel;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    lbl10: TLabel;
    lbl11: TLabel;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    lbl12: TLabel;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    lbl13: TLabel;
    dbedtPEV_VALOR_TOTAL: TJvDBCalcEdit;
    cxstylCor4: TcxStyle;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtCARGI_PEDIDOButtonClick(Sender: TObject);
    procedure dbedtCARGI_PEDIDOExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCARGI_PEDIDOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosPedidoVenda();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManCargaItem: TFrmManCargaItem;
  vRegiao, vCidade, vVendedor: Integer;
  vDataInicial, vDataFinal: TDate;
  vOrdemVelha, vOrdemNova, vPedidoAlterado: Integer;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassGlobal, UntPesquisar, UDMPedidoVenda,
  UClassPedidoVenda, UDMCidade;

procedure TFrmManCargaItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    grpItem.Enabled := (Acao = 'I');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') then
      dbedtCARGI_PEDIDO.SetFocus;
    CarregarDadosPedidoVenda;
  end
end;

procedure TFrmManCargaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Pedido na Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Pedido da Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaItem.CarregarDadosPedidoVenda;
begin
  if not(DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger > 0) then
    Exit;
  try
    UClassCarga.AbrirQueryPedido(DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger);

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if not(DMCarga.fdqryTB_PEDIDO_VENDA.RecordCount > 0) then
      begin
        DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.Clear;
        dbedtCARGI_PEDIDO.SetFocus;
        raise Exception.Create('Pedido Não Existe - VERIFIQUE');
      end;

      if (DMCarga.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'C') then
      begin
        DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.Clear;
        dbedtCARGI_PEDIDO.SetFocus;
        raise Exception.Create('Pedido cancelado não pode ser informado - VERIFIQUE');
      end;

      if (DMCarga.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'B') then
      begin
        DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.Clear;
        dbedtCARGI_PEDIDO.SetFocus;
        raise Exception.Create('Pedido bloqueado não pode ser informado - VERIFIQUE');
      end;

      if (DMCarga.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger > 0) then
      begin
        DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.Clear;
        dbedtCARGI_PEDIDO.SetFocus;
        raise Exception.Create('Pedido já esta em carga e não pode ser informado - VERIFIQUE');
      end;

      if ((DMCarga.fdqryCARGA_CONFIGCARGC_STATUS_PEDIDO.AsString <> 'T') and
         (DMCarga.fdqryCARGA_CONFIGCARGC_STATUS_PEDIDO.AsString <> EmptyStr))
      then
      begin
        if (DMCarga.fdqryCARGA_CONFIGCARGC_STATUS_PEDIDO.AsString <> DMCarga.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString) then
        begin
          DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.Clear;
          dbedtCARGI_PEDIDO.SetFocus;
          raise Exception.Create('Status do pedido não permitido.');
        end;
      end;
    end;
  except
    on E : Exception do
    begin
      UClassCarga.FecharQueryPedido;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaItem.dbedtCARGI_PEDIDOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AbrirQueryPesquisaPedidoVenda;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCarga.fdqryPESQUISA_PEDIDO_VENDA, 1200, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pedidos de Vendas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger := DMCarga.fdqryPESQUISA_PEDIDO_VENDAPEV_ID.AsInteger;
        CarregarDadosPedidoVenda;
      end
      else
        dbedtCARGI_PEDIDO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCarga.FecharQueryPesquisaPedidoVenda
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaItem.dbedtCARGI_PEDIDOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPedidoVenda;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManCargaItem.dbedtCARGI_PEDIDOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtCARGI_PEDIDO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtCARGI_PEDIDOButtonClick(Sender);
end;

procedure TFrmManCargaItem.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  UClassCarga.FecharQueryPedido;
end;

procedure TFrmManCargaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryLISTA_CARGA_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCargaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if ((Acao = 'I')  and (UClassCarga.VerificaExistenciaPedidoCarga(DMCarga.fdqryTB_CARGA_ITEMCARGI_CARGA.AsInteger,
                         DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger)))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCARGI_PEDIDO.SetFocus;
    mensagem :=  'Pedido já existe nessa Carga.';
    Result := False;
    Exit;
  end;
  if (DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsFloat <= 0) then
  begin
    mensagem := 'PEDIDO não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCARGI_PEDIDO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
