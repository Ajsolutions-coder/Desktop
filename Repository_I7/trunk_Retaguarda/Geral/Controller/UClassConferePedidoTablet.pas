unit UClassConferePedidoTablet;

interface

procedure AbrirQueryLista();
procedure FecharQueryLista();

implementation

uses UClassGlobal, UDMConferePedidoTablet;

procedure AbrirQueryLista();
begin
  DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDO.Open();
end;

procedure FecharQueryLista();
begin
  DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDO.Close;
end;


end.
