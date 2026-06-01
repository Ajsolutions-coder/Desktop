unit UClassPedidoCompraDuplicar;

interface

uses UClassGlobal, UDMPedidoCompra, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, System.Classes,
     Messages, Variants, Dialogs, ComObj, Vcl.Controls, System.Math, Forms, CxGridDBTableView, UClassPedidoCompra, UParametro;

type
  TPedidoCompraDuplicar = class
  private
    class procedure AbrirQueryDuplicar(pAbertura: TParametro);
    class procedure AbrirQueryDuplicarItem(pAbertura: TParametro);
    class procedure AtualizarDadosDuplicado(pNovoId, pAntigoId, pEmpDestino: Integer);
    class procedure AtualizarDadosItensDuplicado(pNovoId, pAntigoId, pEmpDestino: Integer);
  public
    class procedure DuplicarPedidoCompra(pEmpDestino, pPedido: Integer);
end;

implementation

{ TPedidoCompraDuplicar }

uses UClassAuditoria;

class procedure TPedidoCompraDuplicar.AbrirQueryDuplicar(pAbertura: TParametro);
begin
  DMPedidoCompra.fdqryTB_PED_COMPRA_TRANSF.Close;
  DMPedidoCompra.fdqryTB_PED_COMPRA_TRANSF.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryTB_PED_COMPRA_TRANSF.ParamByName('pdc_id').AsInteger := pAbertura.pInteger01;
  DMPedidoCompra.fdqryTB_PED_COMPRA_TRANSF.Open;
end;

class procedure TPedidoCompraDuplicar.AbrirQueryDuplicarItem(pAbertura: TParametro);
begin
  DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.Close;
  DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.ParamByName('pdci_pedido_compra').AsInteger := pAbertura.pInteger01;
  DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.Open;
end;

class procedure TPedidoCompraDuplicar.AtualizarDadosDuplicado(pNovoId, pAntigoId,
  pEmpDestino: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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

class procedure TPedidoCompraDuplicar.AtualizarDadosItensDuplicado(pNovoId, pAntigoId,
  pEmpDestino: Integer);
begin

end;

class procedure TPedidoCompraDuplicar.DuplicarPedidoCompra(pEmpDestino,
  pPedido: integer);
var
  vParametro: TParametro;
  vIDNovo: Integer;
  Query: TFDQuery;
begin
  DMPedidoCompra.fdtrnsPedidoCompra.StartTransaction;
  try
    vParametro.pInteger01 := pPedido;
    TPedidoCompraDuplicar.AbrirQueryDuplicar(vParametro);
    vIDNovo := TGlobal.GetInstance.proximoID('TB_PEDIDO_COMPRA', False);
    ConstruiSplash('Transferindo Pedido de Compra: ' + IntToStr(pPedido) , 'V');
    try
      // Duplicar Pedido
      TGlobal.GetInstance.DuplicarQuery(DMPedidoCompra.fdqryTB_PED_COMPRA_TRANSF,
                                        'PDC_ID',
                                        vIDNovo,
                                        DMPedidoCompra.fdtrnsPedidoCompra,
                                        'PDC_EMPRESA',
                                        pEmpDestino);

      TPedidoCompraDuplicar.AtualizarDadosDuplicado(vIDNovo, pPedido, pEmpDestino);

      if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
        DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;

      // Duplicar Itens
      TPedidoCompraDuplicar.AbrirQueryDuplicarItem(vParametro);
      DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.First;
      while not(DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.Eof) do
      begin
        TGlobal.GetInstance.DuplicarQuery(DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF,
                                         'PDCI_PEDIDO_COMPRA',
                                         vIDNovo,
                                         DMPedidoCompra.fdtrnsPedidoCompra,
                                         'PDCI_EMPRESA',
                                         pEmpDestino);

        //Deixei pronto se precisar no futuro
        //TPedidoCompraDuplicar.AtualizarDadosItensDuplicado(vIDNovo, pPedido, pEmpDestino);

        if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
          DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;

        DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.Next;
      end;

    finally
      DestruirSplash();
      DMPedidoCompra.fdqryTB_PED_COMPRA_TRANSF.Close;
      DMPedidoCompra.fdqryTB_PED_COMPRA_ITEM_TRANSF.Close;
    end;

    UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA',
                                 'PEDIDO COMPRA',
                                 IntToStr(vIDNovo),
                                 'INCLUSAO POR TRANSFERÊNCIA PEDIDO DE COMPRA : ' + IntToStr(pPedido),
                                 'I',
                                 getNow,
                                 QryAnterior,
                                 QryNovo,
                                 DMPedidoCompra.fdtrnsPedidoCompra,
                                 TGlobal.GetInstance.UsuId,
                                 0,
                                 pEmpDestino);

    DMPedidoCompra.fdtrnsPedidoCompra.Commit;
  except
    on E: Exception do
    begin
      DMPedidoCompra.fdtrnsPedidoCompra.Rollback;
      raise Exception.Create(E.Message);
    end;
  end;
end;

end.

