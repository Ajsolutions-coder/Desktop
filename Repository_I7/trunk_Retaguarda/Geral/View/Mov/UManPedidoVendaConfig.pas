unit UManPedidoVendaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  JvBaseDlg, JvSelectDirectory;

type
  TFrmManPedidoVendaConfig = class(TFrmManPadrao)
    grpConfiguracoes: TGroupBox;
    dbedtPVC_PERCENTUAL_AJUSTE: TJvDBCalcEdit;
    Label1: TLabel;
    dbcbbPVC_ENVIA_DESCONTO_NOTA: TJvDBComboBox;
    Label3: TLabel;
    Label5: TLabel;
    dbcbbPVC_DESTACA_TRANSPORTADOR_NF: TJvDBComboBox;
    Label6: TLabel;
    dbcbbPVC_ALTERA_VALOR_ITEM: TJvDBComboBox;
    Label7: TLabel;
    dbcbbPVC_ALTERA_DESCRICAO_ITEM: TJvDBComboBox;
    Label4: TLabel;
    Label8: TLabel;
    dbcbbPVC_TIPO_ACRESCIMO_ITEM: TJvDBComboBox;
    dbcbbPVC_TIPO_DESCONTO_ITEM: TJvDBComboBox;
    lbl1: TLabel;
    dbcbbPVC_GERAR_OP: TJvDBComboBox;
    lbl2: TLabel;
    dbcbbPVC_IMPORTAR_ITENS: TJvDBComboBox;
    lbl3: TLabel;
    dbcbbPVC_ENTREGAR_PARCIAL: TJvDBComboBox;
    Label9: TLabel;
    dbcbbPVC_BLOQUEAR_FINANCEIRO: TJvDBComboBox;
    Label10: TLabel;
    dbcbbPVC_BLOQUEAR_ESTOQUE: TJvDBComboBox;
    lbl4: TLabel;
    dbcbbPVC_MODELO_ETIQUETA: TJvDBComboBox;
    grpImpressao: TGroupBox;
    dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox;
    lbl5: TLabel;
    dbedtPVC_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    lbl6: TLabel;
    dlgOpenPicPicture: TOpenPictureDialog;
    Label11: TLabel;
    dbcbbPVC_RECALCULAR_FORMA_PAGTO: TJvDBComboBox;
    Label12: TLabel;
    dbcbbPVC_ORDEM_ITENS_IMP: TJvDBComboBox;
    Label13: TLabel;
    dbcbbPVC_RECALCULA_SUPERVISOR: TJvDBComboBox;
    Label2: TLabel;
    dbcbbPVC_TIPO_FRETE: TJvDBComboBox;
    grp1: TGroupBox;
    Label14: TLabel;
    dbedtPVC_ARQUIVO_ESPELHO: TcxDBTextEdit;
    btnEspelho: TBitBtn;
    dbedtPVC_ARQUIVO_COTACAO: TcxDBTextEdit;
    btnCotacao: TBitBtn;
    Label15: TLabel;
    dbedtPVC_CAMINHO_PDF: TcxDBTextEdit;
    Label16: TLabel;
    btnCaminhoPDF: TBitBtn;
    JvSelectDirectory1: TJvSelectDirectory;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure btnEspelhoClick(Sender: TObject);
    procedure btnCaminhoPDFClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaConfig: TFrmManPedidoVendaConfig;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal;

procedure TFrmManPedidoVendaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_COTACAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmManPedidoVendaConfig.btnCaminhoPDFClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF.AsString :=  JvSelectDirectory1.Directory;
end;

procedure TFrmManPedidoVendaConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoVenda.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoVenda.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.btnEspelhoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_ESPELHO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmManPedidoVendaConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.IniciarCadastroConf();
    dbcbbPVC_TIPO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
