unit UManPedidoItemEntregue;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, cxTextEdit,
  cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmManPedidoItemEntregue = class(TFrmManPadrao)
    lbl50: TLabel;
    edtDescricao: TcxTextEdit;
    lbl5: TLabel;
    dbedtPEVE_QUANTIDADE: TJvDBCalcEdit;
    dbedtPEVE_DATA_ENTREGA: TJvDBDateEdit;
    lbl2: TLabel;
    edtCodigo: TcxTextEdit;
    lbl3: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManPedidoItemEntregue: TfrmManPedidoItemEntregue;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal;

procedure TfrmManPedidoItemEntregue.AjustarControlesTela;
begin
  edtCodigo.Text    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString;
  edtDescricao.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DESCRICAO.AsString;
  if (Acao = 'I') then
    dbedtPEVE_DATA_ENTREGA.SetFocus;
end;

procedure TfrmManPedidoItemEntregue.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Item para entrega?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastroItemEntrega('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoItemEntregue.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a entrega do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastroItemEntrega('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoItemEntregue.FormShow(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger03 := DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_SEQUENCIA.AsInteger;
    UClassPedidoVenda.IniciarCadastroItemEntrega(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManPedidoItemEntregue.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA ENTREGA', dbedtPEVE_DATA_ENTREGA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVE_DATA_ENTREGA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QTDE ENTREGUE', dbedtPEVE_QUANTIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVE_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
