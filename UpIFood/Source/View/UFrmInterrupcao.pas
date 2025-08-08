unit UFrmInterrupcao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, cxMaskEdit, cxSpinEdit, cxTimeEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, Vcl.ExtCtrls, Vcl.Menus, cxButtons, DateUtils;

type
  TFrmInterrupcao = class(TForm)
    pnlInterrupcao: TPanel;
    edtMotivo: TcxTextEdit;
    edtDtInicio: TJvDateEdit;
    edtDtFim: TJvDateEdit;
    cxtmdtHrInicio: TcxTimeEdit;
    cxtmdtHrFim: TcxTimeEdit;
    lbl1: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Panel7: TPanel;
    btnExcluirInterrupcoes: TcxButton;
    btnIncluirInterrupcao: TcxButton;
    procedure btnIncluirInterrupcaoClick(Sender: TObject);
    procedure btnExcluirInterrupcoesClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmInterrupcao: TFrmInterrupcao;

implementation

{$R *.dfm}

procedure TFrmInterrupcao.btnExcluirInterrupcoesClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmInterrupcao.btnIncluirInterrupcaoClick(Sender: TObject);
var
  vTemp: TDateTime;
begin
  try
    vTemp := edtDtFim.Date + cxtmdtHrFim.Time;

    if (Trim(edtMotivo.Text) = EmptyStr) then
    begin
      edtMotivo.SetFocus;
      raise Exception.Create('Motivo não informado');
    end;
    if (vTemp <= Now) then
    begin
      edtDtFim.SetFocus;
      raise Exception.Create('Data final deve ser maior que a atual');
    end;
    ModalResult := mrOk;
  except
    On E: Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmInterrupcao.FormShow(Sender: TObject);
var
  vTemp: TDateTime;
begin
  edtDtInicio.Date := Now;
  cxtmdtHrInicio.Time := Now;

  vTemp := IncHour(now, 1);
  edtDtFim.Date := vTemp;
  cxtmdtHrFim.Time := vTemp;
end;

end.
