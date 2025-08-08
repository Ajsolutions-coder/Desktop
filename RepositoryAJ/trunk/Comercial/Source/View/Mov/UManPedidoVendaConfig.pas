unit UManPedidoVendaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.ExtDlgs;

type
  TFrmManPedidoVendaConfig = class(TFrmManPadrao)
    grpConfiguracoes: TGroupBox;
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
    Label1: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label11: TLabel;
    Label2: TLabel;
    dbedtPVC_PERCENTUAL_AJUSTE: TJvDBCalcEdit;
    dbcbbPVC_ENVIA_DESCONTO_NOTA: TJvDBComboBox;
    dbcbbPVC_DESTACA_TRANSPORTADOR_NF: TJvDBComboBox;
    dbcbbPVC_ALTERA_VALOR_ITEM: TJvDBComboBox;
    dbcbbPVC_RECALCULAR_FORMA_PAGTO: TJvDBComboBox;
    dbcbbPVC_TIPO_FRETE: TJvDBComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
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
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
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
