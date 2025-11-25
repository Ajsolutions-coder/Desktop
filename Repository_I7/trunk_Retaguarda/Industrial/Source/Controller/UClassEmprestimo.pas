unit UClassEmprestimo;

interface
  uses UClassGlobal, UDMEmprestimo;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);

implementation

procedure AbrirQueryLista();
begin
  DMEmprestimo.fdqryLISTA_EMPRESTIMO.Close;
  DMEmprestimo.fdqryLISTA_EMPRESTIMO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEmprestimo.fdqryLISTA_EMPRESTIMO.Open();
end;

procedure FecharQueryLista();
begin
  DMEmprestimo.fdqryLISTA_EMPRESTIMO.Close;
  if (DMEmprestimo.fdtrnsEmprestimo.Active) then
    DMEmprestimo.fdtrnsEmprestimo.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
//  UClassEmprestimo.AbrirQueryListaItens(pAbertura);
//
//  // Abrir Query Recebimentos
//  UClassEmprestimo.AbrirQueryListaRecebimentos(pAbertura.pInteger01);
//
//  //Abrur a Query de Configuração
//  UClassEmprestimo.AbrirQueryConf;
//
//  // Abrir Query para manutenção da Pedido
//  DMEmprestimo.fdqryTB_PEDIDO_VENDA.Close;
//  DMEmprestimo.fdqryTB_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMEmprestimo.fdqryTB_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pAbertura.pInteger01;
//  DMEmprestimo.fdqryTB_PEDIDO_VENDA.Open;
//
//  // Abrir Query Lista OPs
//  UClassPedidoVenda.AbrirQueryOP(DMEmprestimo.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
end;


end.
