unit UManCargaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ExtDlgs;

type
  TfrmManCargaConfig = class(TFrmManPadrao)
    grpImpressao: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    dbcbbCARGC_TIPO_IMPRESSAO: TJvDBComboBox;
    dbedtCARGC_ARQUIVO_IMPRESAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    dlgOpenPicPicture: TOpenPictureDialog;
    grpConfiguracoes: TGroupBox;
    Label9: TLabel;
    dbcbbCARGC_ENVIAR_EMAIL: TJvDBComboBox;
    Label1: TLabel;
    dbcbbCARGC_TIPO_CARGA: TJvDBComboBox;
    procedure btnArquivoClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManCargaConfig: TfrmManCargaConfig;

implementation

{$R *.dfm}

uses UClassGlobal, UDMCarga, UClassCarga;

procedure TfrmManCargaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMCarga.fdqryCARGA_CONFIGCARGC_ARQUIVO_IMPRESAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManCargaConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração da Carga?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCarga.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryCARGA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCargaConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração da Carga?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCarga.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryCARGA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCargaConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.IniciarCadastroConf();
    dbcbbCARGC_TIPO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryCARGA_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
