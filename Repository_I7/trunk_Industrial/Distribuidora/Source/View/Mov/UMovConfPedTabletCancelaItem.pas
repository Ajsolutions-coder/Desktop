unit UMovConfPedTabletCancelaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmConfPedTabletEstornaItem = class(TForm)
    pnl1: TPanel;
    lblDescricao: TLabel;
    edtFiltroItem: TEdit;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConfPedTabletEstornaItem: TfrmConfPedTabletEstornaItem;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda;

procedure TfrmConfPedTabletEstornaItem.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  pValor : string;
  pNrVenda : Integer;
begin
  if (key = VK_ESCAPE) then
    ModalResult := mrCancel;

  if (edtFiltroItem.Text <> EmptyStr) then
  begin
    if (key = VK_RETURN) then
    begin
      pValor := edtFiltroItem.Text;
      pNrVenda := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
      try
//        UClassPedidoVenda.FiltrarQueryItem(pValor, pNrVenda);
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount <= 0) then
          raise Exception.Create('');
        ModalResult := mrOk;
      except
//        UClassPedidoVenda.LimparFiltroItem(sqlPadraoLista);
        MessageDlg('Item não encontrado na venda!',  mtWarning, [mbOK], 0);
        edtFiltroItem.Clear;
        edtFiltroItem.SetFocus;
      end;
    end;
  end;
end;
end.
