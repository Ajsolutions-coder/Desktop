unit UManFechamentoCaixaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ExtDlgs;

type
  TfrmManFechamentoCaixaConfig = class(TFrmManPadrao)
    grpImpressao: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    dbcbbFCG_TIPO_IMPRESSAO: TJvDBComboBox;
    dbedtFCG_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    lbl11: TLabel;
    dbcbbFCG_MOSTRAR_PREVIEW: TJvDBComboBox;
    dbcbbFCG_MOSTRAR_IMP: TJvDBComboBox;
    lbl12: TLabel;
    dlgOpenPicPicture: TOpenPictureDialog;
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
  frmManFechamentoCaixaConfig: TfrmManFechamentoCaixaConfig;

implementation

{$R *.dfm}

uses UDMBase, UClassGlobal, UDMFechamentoCaixa, UClassFechamentoCaixa;

procedure TfrmManFechamentoCaixaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManFechamentoCaixaConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassFechamentoCaixa.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassFechamentoCaixa.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFechamentoCaixa.IniciarCadastroConf();
    dbcbbFCG_TIPO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
