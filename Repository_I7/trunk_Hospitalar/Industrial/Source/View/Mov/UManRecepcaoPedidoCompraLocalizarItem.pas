unit UManRecepcaoPedidoCompraLocalizarItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvGradient, FireDAC.Comp.Client, JvExControls;

type
  TFrmManRecepcaoPedidoCompraLocalizarItem = class(TForm)
    jvgrdnt1: TJvGradient;
    pnl1: TPanel;
    lblDescricao: TLabel;
    edtCodBarras: TEdit;
    procedure edtCodBarrasKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure LocalizarItem();
  public
    { Public declarations }
  end;

var
  FrmManRecepcaoPedidoCompraLocalizarItem: TFrmManRecepcaoPedidoCompraLocalizarItem;

implementation

{$R *.dfm}

uses UClassGlobal, UClassRecepcaoPedidoCompra, UDMRecepcaoPedidoCompra,
  UManRecepcaoPedidoCompraGrade;

procedure TFrmManRecepcaoPedidoCompraLocalizarItem.edtCodBarrasKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (edtCodBarras.Text <> EmptyStr) then
    LocalizarItem
  else
  if (Key = VK_ESCAPE) then
    ModalResult := mrCancel;
end;

procedure TFrmManRecepcaoPedidoCompraLocalizarItem.LocalizarItem;
var
  vQuery: TFDQuery;
  vSequencia: Integer;
begin
  try
    // Buscar Item do Pedido que possui o codgio de barras informado e posiciona ponteiro da Query no item desejado
    vQuery := UClassRecepcaoPedidoCompra.LocalizarItemPedidoCompra(DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger, Trim(edtCodBarras.Text));
    try
      if (vQuery.RecordCount > 1) then
      begin
        // Abrir tela para escolher a grade
        UClassRecepcaoPedidoCompra.AbrirQueryPesquisaItemGrade(DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger,
                                                               vQuery.FieldByName('pdci_produto').AsInteger);
        FrmManRecepcaoPedidoCompraGrade := TFrmManRecepcaoPedidoCompraGrade.Create(nil);
        try
          if (FrmManRecepcaoPedidoCompraGrade.ShowModal = mrOk) then
            vSequencia := DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEMPDCI_SEQUENCIA.AsInteger
          else
            Exit;
        finally
          FrmManRecepcaoPedidoCompraGrade.Release;
          UClassRecepcaoPedidoCompra.FecharQueryPesquisaItemGrade;
        end;
      end
      else
        vSequencia := vQuery.FieldByName('pdci_sequencia').AsInteger;

      DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Locate('pdci_sequencia', vSequencia);   // Posicionar Query no Item Pedido

      if (vSequencia = 0) then
      begin
        edtCodBarras.SetFocus;
        raise Exception.Create('Não existe Produto no Pedido de Compra com o Código de Barras informado');
      end;
    finally
      FreeAndNil(vQuery);
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
