unit UManRecepcaoPedidoConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManRecepcaoPedidoConfig = class(TFrmManPadrao)
    grpVersao: TGroupBox;
    dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManRecepcaoPedidoConfig: TfrmManRecepcaoPedidoConfig;

implementation

uses
  UClassGlobal, UDMRecepcaoPedido, UClassRecepcaoPedido;

{$R *.dfm}

procedure TfrmManRecepcaoPedidoConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.IniciarCadastroConf();

    dbcbbPVC_TIPO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end

end;

end.
