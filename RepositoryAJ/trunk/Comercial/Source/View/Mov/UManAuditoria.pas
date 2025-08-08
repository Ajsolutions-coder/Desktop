unit UManAuditoria;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UManPadrao,
  Vcl.StdCtrls,

  JvDBCombobox,
  cxDBEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, cxTextEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TFrmManAuditoria = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtAUD_TABELA_DESC: TcxDBTextEdit;
    dbcbbAUD_ACAO: TJvDBComboBox;
    lbl3: TLabel;
    dbedtAUDI_ID_REGISTRO: TcxDBTextEdit;
    lbl4: TLabel;
    dbedtAUD_DESC_REGISTRO: TcxDBTextEdit;
    lbl5: TLabel;
    dbedtAUD_DT_LANCAMENTO: TcxDBTextEdit;
    lbl6: TLabel;
    dbedtAUD_USUARIO: TcxDBTextEdit;
    lbl7: TLabel;
    dbedtUSU_NOME: TcxDBTextEdit;
    lbl8: TLabel;
    dbedtAUDI_CAMPO_DESC: TcxDBTextEdit;
    lbl9: TLabel;
    dbedtAUDI_VALOR_ANTIGO: TcxDBTextEdit;
    dbedtAUDI_VALOR_NOVO: TcxDBTextEdit;
    lbl10: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManAuditoria: TFrmManAuditoria;

implementation

{$R *.dfm}



procedure TFrmManAuditoria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

end.
