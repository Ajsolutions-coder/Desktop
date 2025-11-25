unit URelPadrao;

interface

uses
  Winapi.Windows, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxStyles, Vcl.AppEvnts, ACBrEnterTab,
  RDprint, cxClasses, ACBrBase, System.DateUtils;

type
  TFrmRelPadrao = class(TForm)
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    pnlControles: TPanel;
    btnCancelar: TBitBtn;
    btnConfirmar: TBitBtn;
    pnlDados: TPanel;
    pgcManutencao: TPageControl;
    tsFiltros: TTabSheet;
    pnlFiltros: TPanel;
    tsConfRDPrint: TTabSheet;
    pnlConfRDPrint: TPanel;
    RDprint: TRDprint;
    chkVisualizar: TCheckBox;
    chkZebrado: TCheckBox;
    chkRemalina: TCheckBox;
    procedure chkVisualizarClick(Sender: TObject);
    procedure chkZebradoClick(Sender: TObject);
    procedure chkRemalinaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ConfigurarImpressao;
  end;

var
  FrmRelPadrao: TFrmRelPadrao;

implementation

{$R *.dfm}

procedure TFrmRelPadrao.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmRelPadrao.chkRemalinaClick(Sender: TObject);
begin
  ConfigurarImpressao;
end;

procedure TFrmRelPadrao.chkVisualizarClick(Sender: TObject);
begin
  ConfigurarImpressao;
end;

procedure TFrmRelPadrao.chkZebradoClick(Sender: TObject);
begin
  ConfigurarImpressao;
end;

procedure TFrmRelPadrao.ConfigurarImpressao;
begin
  RDprint.OpcoesPreview.Remalina := chkRemalina.Checked;
  RDprint.OpcoesPreview.Preview := chkVisualizar.Checked;
  RDprint.OpcoesPreview.PaginaZebrada := chkZebrado.Checked;
  RDprint.OpcoesPreview.CaptionPreview := Self.Caption;
  RDprint.TitulodoRelatorio := Self.Caption;

end;

procedure TFrmRelPadrao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12)and(btnConfirmar.Visible)and(btnConfirmar.Enabled) then
  begin
    btnConfirmar.SetFocus;
    btnConfirmar.Click
  end
end;

procedure TFrmRelPadrao.FormShow(Sender: TObject);
begin
  ConfigurarImpressao;
  pgcManutencao.ActivePage := tsFiltros;
  Self.BringToFront;
end;

end.
