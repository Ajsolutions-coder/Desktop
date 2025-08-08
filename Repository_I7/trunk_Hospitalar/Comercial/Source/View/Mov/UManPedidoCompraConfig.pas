unit UManPedidoCompraConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxMemo, cxDBEdit, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, JvBaseDlg, JvSelectDirectory;

type
  TfrmManPedidoCompraConfig = class(TFrmManPadrao)
    pnl1: TPanel;
    pnlConf: TPanel;
    grpHost: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl2: TLabel;
    dbedtPDCC_HOST: TcxDBTextEdit;
    dbedtPDCC_PORTA: TcxDBTextEdit;
    dbedtPDCC_TIMEOUT: TcxDBTextEdit;
    grpRemetente: TGroupBox;
    lbl8: TLabel;
    lbl10: TLabel;
    dbedtPDCC_EMAIL: TcxDBTextEdit;
    dbedtPDCC_SENHA: TcxDBTextEdit;
    pnlDireito: TPanel;
    grpEmail: TGroupBox;
    lbl7: TLabel;
    lbl6: TLabel;
    dbedtPDCC_ASSUNTO: TcxDBTextEdit;
    cxdbmPDCC_MENSAGEM: TcxDBMemo;
    grp1: TGroupBox;
    lbl11: TLabel;
    dbedtPDCC_CAMINHO_PEDIDO_ENVIADO: TJvDBComboEdit;
    dbcbbPDCC_TIPO_AUTENTICACAO: TJvDBComboBox;
    lbl4: TLabel;
    JvSelectDirectory: TJvSelectDirectory;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPDCC_CAMINHO_PEDIDO_ENVIADOButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela();
  public
    { Public declarations }
  end;

var
  frmManPedidoCompraConfig: TfrmManPedidoCompraConfig;

implementation

uses
  UDMPedidoCompra, UClassPedidoCompra, UClassGlobal;

{$R *.dfm}

{ TfrmManPedidoCompraConfig }

procedure TfrmManPedidoCompraConfig.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  dbedtPDCC_HOST.SetFocus;
end;

procedure TfrmManPedidoCompraConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoCompra.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoCompraConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if  (MessageDlg('Tem certeza que deseja gravar a Configuração de Pedido de Compra ?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassPedidoCompra.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoCompraConfig.dbedtPDCC_CAMINHO_PEDIDO_ENVIADOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString :=  JvSelectDirectory.Directory;
end;

procedure TfrmManPedidoCompraConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.IniciarCadastroConf();
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

function TfrmManPedidoCompraConfig.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'HOST', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_HOST.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCC_HOST.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PORTA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_PORTA.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCC_PORTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIME OUT', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_TIMEOUT.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCC_TIMEOUT.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'E_MAIL', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCC_EMAIL.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SENHA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SENHA.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCC_SENHA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PASTA PEDIDOS ENVIADOS', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCC_CAMINHO_PEDIDO_ENVIADO.SetFocus;
    Result := False;
    Exit;
  end;
  if (not (DirectoryExists(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString))) then
  begin
    mensagem := 'Pasta de Pedidos Enviados informada não existe - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCC_CAMINHO_PEDIDO_ENVIADO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
