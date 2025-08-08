unit UFrmAlterarPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, Vcl.Menus, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvDBControls, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxButtons,
  cxTextEdit, cxMaskEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
  Vcl.ExtCtrls;

type
  TFrmAlterarPedido = class(TForm)
    pnlDadosPrincipais: TPanel;
    Label71: TLabel;
    Label126: TLabel;
    dbcbbPEV_STATUS_DELIVERY: TJvDBComboBox;
    dbmskPEV_DT_HR_ATEDIMENTO: TcxDBMaskEdit;
    pnlControles: TPanel;
    btnCancelar: TcxButton;
    btnConfirmar: TcxButton;
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    Label88: TLabel;
    Label89: TLabel;
    dbedtPEV_TRANSPORTADOR: TJvDBComboEdit;
    dbcbbPEV_TRANSPORTADOR: TcxDBLookupComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAlterarPedido: TFrmAlterarPedido;

implementation

{$R *.dfm}

uses UDMPedidoVenda;

procedure TFrmAlterarPedido.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmAlterarPedido.btnConfirmarClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

end.
