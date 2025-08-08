unit UManClienteConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCheckBox,
  cxDBEdit, cxTextEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.ExtDlgs;

type
  TfrmManClienteConfig = class(TFrmManPadrao)
    pnlConfig1: TPanel;
    grpImpressaoConfig: TGroupBox;
    lbl5: TLabel;
    dbcbbCLIC_TIPO_IMPRESSAO: TJvDBComboBox;
    grpMostrar: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    dbcbbCLIC_MOSTRAR_PREVIEW: TJvDBComboBox;
    dbcbbCLIC_MOSTRAR_IMP: TJvDBComboBox;
    dlgOpenPicPicture: TOpenPictureDialog;
    grpFiltrar: TGroupBox;
    chckCLIC_IMP_CUPOM: TcxDBCheckBox;
    chckCLIC_IMP_ORCAMENTO: TcxDBCheckBox;
    chckCLIC_IMP_PEDIDO_VENDA: TcxDBCheckBox;
    pnlConfig2: TPanel;
    grpImpressao: TGroupBox;
    lbl6: TLabel;
    dbedtCLIC_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManClienteConfig: TfrmManClienteConfig;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UClassGlobal;

procedure TfrmManClienteConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMCliente.fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManClienteConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCliente.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryCLIENTE_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração de Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCliente.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryCLIENTE_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.IniciarCadastroConf();
    dbcbbCLIC_TIPO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryCLIENTE_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.

