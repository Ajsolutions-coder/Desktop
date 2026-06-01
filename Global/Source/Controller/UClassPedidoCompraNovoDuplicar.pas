unit UClassPedidoCompraNovoDuplicar;

interface

uses UClassGlobal, UDMPedidoCompraNovo, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, System.Classes,
     Messages, Variants, Dialogs, ComObj, Vcl.Controls, System.Math, Forms, CxGridDBTableView, UClassPedidoCompra, UParametro;

type
  TPedidoCompraNovoDuplicar = class
  private
    class procedure AbrirQueryDuplicar(pAbertura: TParametro);
    class procedure AbrirQueryDuplicarItem(pAbertura: TParametro);
    class procedure AtualizarDadosDuplicado(pNovoId, pAntigoId, pEmpDestino: Integer);
    class procedure AtualizarDadosItensDuplicado(pNovoId, pAntigoId, pEmpDestino: Integer);
  public
    class procedure DuplicarPedidoCompra(pEmpDestino, pPedido: Integer);
end;

implementation

{ TPedidoCompraNovoDuplicar }

uses UClassAuditoria;

class procedure TPedidoCompraNovoDuplicar.AbrirQueryDuplicar(pAbertura: TParametro);
begin
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_TRANSF.Close;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_TRANSF.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_TRANSF.ParamByName('pdc_id').AsInteger := pAbertura.pInteger01;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_TRANSF.Open;
end;

class procedure TPedidoCompraNovoDuplicar.AbrirQueryDuplicarItem(pAbertura: TParametro);
begin
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.Close;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.ParamByName('pdci_pedido_compra').AsInteger := pAbertura.pInteger01;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.Open;
end;

class procedure TPedidoCompraNovoDuplicar.AtualizarDadosDuplicado(pNovoId, pAntigoId,
  pEmpDestino: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_COMPRA                     ');
    Query.SQL.Add(' set                                         ');
    Query.SQL.Add('     PDC_STATUS = ''A'',                     ');
    Query.SQL.Add('     PDC_USUARIO = :PDC_USUARIO              ');
    Query.SQL.Add(' where (PDC_ID = :PDC_ID)                    ');
    Query.ParamByName('PDC_ID').AsInteger := pNovoId;
    Query.ParamByName('PDC_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TPedidoCompraNovoDuplicar.AtualizarDadosItensDuplicado(pNovoId, pAntigoId,
  pEmpDestino: Integer);
begin

end;

class procedure TPedidoCompraNovoDuplicar.DuplicarPedidoCompra(pEmpDestino,
  pPedido: integer);
var
  vParametro: TParametro;
  vIDNovo: Integer;
  Query: TFDQuery;
begin
  DMPedidoCompraNovo.fdtrnsPedidoCompra.StartTransaction;
  try
    vParametro.pInteger01 := pPedido;
    TPedidoCompraNovoDuplicar.AbrirQueryDuplicar(vParametro);
    vIDNovo := TGlobal.GetInstance.proximoID('TB_PEDIDO_COMPRA', False);
    ConstruiSplash('Transferindo Pedido de Compra: ' + IntToStr(pPedido) , 'V');
    try
      // Duplicar Pedido
      TGlobal.GetInstance.DuplicarQuery(DMPedidoCompraNovo.fdqryTB_PED_COMPRA_TRANSF,
                                        'PDC_ID',
                                        vIDNovo,
                                        DMPedidoCompraNovo.fdtrnsPedidoCompra,
                                        'PDC_EMPRESA',
                                        pEmpDestino);

      TPedidoCompraNovoDuplicar.AtualizarDadosDuplicado(vIDNovo, pPedido, pEmpDestino);

      if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
        DMPedidoCompraNovo.fdtrnsPedidoCompra.CommitRetaining;

      // Duplicar Itens
      TPedidoCompraNovoDuplicar.AbrirQueryDuplicarItem(vParametro);
      DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.First;
      while not(DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.Eof) do
      begin
        TGlobal.GetInstance.DuplicarQuery(DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF,
                                         'PDCI_PEDIDO_COMPRA',
                                         vIDNovo,
                                         DMPedidoCompraNovo.fdtrnsPedidoCompra,
                                         'PDCI_EMPRESA',
                                         pEmpDestino);

        //Deixei pronto se precisar no futuro
        //TPedidoCompraNovoDuplicar.AtualizarDadosItensDuplicado(vIDNovo, pPedido, pEmpDestino);

        if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
          DMPedidoCompraNovo.fdtrnsPedidoCompra.CommitRetaining;

        DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.Next;
      end;

    finally
      DestruirSplash();
      DMPedidoCompraNovo.fdqryTB_PED_COMPRA_TRANSF.Close;
      DMPedidoCompraNovo.fdqryTB_PED_COMPRA_ITEM_TRANSF.Close;
    end;

    UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA',
                                 'PEDIDO COMPRA',
                                 IntToStr(vIDNovo),
                                 'INCLUSAO POR TRANSFERÊNCIA PEDIDO DE COMPRA : ' + IntToStr(pPedido),
                                 'I',
                                 getNow,
                                 QryAnterior,
                                 QryNovo,
                                 DMPedidoCompraNovo.fdtrnsPedidoCompra,
                                 TGlobal.GetInstance.UsuId,
                                 0,
                                 pEmpDestino);

    DMPedidoCompraNovo.fdtrnsPedidoCompra.Commit;
  except
    on E: Exception do
    begin
      DMPedidoCompraNovo.fdtrnsPedidoCompra.Rollback;
      raise Exception.Create(E.Message);
    end;
  end;
end;

end.

