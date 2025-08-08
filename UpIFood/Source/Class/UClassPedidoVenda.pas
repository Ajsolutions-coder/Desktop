unit UClassPedidoVenda;

interface

uses iFood.Pedidos, SysUtils, db, FireDAC.Comp.Client, Forms, Controls, cxGridDBTableView, iFood.Types, iFood.Utils, iFood.Polling,
  iFoodManager, iFood.Restaurante,Dialogs, StrUtils, Variants, DateUtils, uFrmPrincipal  ;


type
  TPedidoVenda = Class
  Protected
    FPevEmpresa: Integer;
    FPevID: Integer;
    FPevDtEmissao: TDate;
    FPevCliente: Integer;
    FPevCaixa: Integer;
    FPevVendedor: Integer;
    FPevStatus: String;
    FPevStatusDelivery: String;
    FPevDtFaturamento: TDate;
    FPevNaturezaOperacao: Integer;
    FPevTipoData: String;
    FPevDtinicial: TDate;
    FPevDtFinal: TDate;
    FPevEspecieMoeda: Integer;
  Published
    property PevEmpresa: Integer read FPevEmpresa write FPevEmpresa;
    property PevID: Integer read FPevID write FPevID;
    property PevDtEmissao: TDate read FPevDtEmissao write FPevDtEmissao;
    property PevCliente: Integer read FPevCliente write FPevCliente;
    property PevCaixa: Integer read FPevCaixa write FPevCaixa;
    property PevVendedor: Integer read FPevVendedor write FPevVendedor;
    property PevStatus: String read FPevStatus write FPevStatus;
    property PevStatusDelivery: String read FPevStatusDelivery
      write FPevStatusDelivery;
    property PevDtFaturamento: TDate read FPevDtFaturamento
      write FPevDtFaturamento;
    property PevNaturezaOperacao: Integer read FPevNaturezaOperacao
      write FPevNaturezaOperacao;
    property PevTipoData: String read FPevTipoData write FPevTipoData;
    property PevDtinicial: TDate read FPevDtinicial write FPevDtinicial;
    property PevDtFinal: TDate read FPevDtFinal write FPevDtFinal;
    property PevEspecieMoeda: Integer read FPevEspecieMoeda
      write FPevEspecieMoeda;
  End;


procedure AbrirListaPedidos;
procedure AbrirQueryConfPedido;
procedure RatearTxServicoPedidoItem(pPedido: Integer; pValor: Currency);
procedure CorrigeRateioTxServico(pPedido: Integer);
procedure CorrigeRateioAcrescimo(pPedido: Integer);
procedure RatearAcrescimoPedidoItem(pPedido: Integer; pValor: Currency);
procedure CorrigeRateioDesconto(pPedido: Integer);
procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
procedure AtualizarItemImpresso(pPedido, pItem: Integer);
procedure ImprimirItensPedido(pPedido: Integer);
procedure ImprimirPedido(pPedido: Integer);
procedure ExcluirFomaPagtoIfood(pOrderId: String);
function RetornarIDEspecieMoeda(pMetodo, pTipo: String): Integer;
procedure IncluirFormaPagtoIfood(pIdPedido: Integer; Pedido: TiFoodPedido);
procedure SalvarFormasPagto(Pedido: TiFoodPedido);
procedure CarregarinformacaoNaturezaOperacao;
procedure CarregarinformacaoCliente(Pedido: TiFoodPedido);
procedure CarregarinformacaoProduto(pProduto: integer);
function RetornarPedidoIfood(pId: String): Integer;
procedure AbrirPedido(pPedido: Integer);
procedure AbrirQueryListaItens(pPedido: Integer);
procedure SomarItemAoTotal;
procedure OnCalcField();
procedure CalcularValorPedidoVenda();
function SalvarPedidoiFood(Pedido: TiFoodPedido): Integer;
procedure AtualizarPedidoIfood(pPedidoID: Integer; pPooling: TPolling; pPedido: TiFoodPedido = nil);
procedure AlterarStatusPedidoIfood(pPooling: TPolling; pCod: string = ''; pMotivo: string = '');
procedure RejeitarPedidoIfood(pCod, pMotivo: string);


// Pedidos Entrega
procedure FiltrarQueryEntrega(pObjPedidoVenda: TPedidoVenda; pFiltro: String = ''; pOrder: String = '');
procedure AlterarSituacaoPedido(pPedido: Integer; pSituacao: String; pDataHora: TDateTime;
                                pAttIfood: Boolean; pMotivoCancel: String = ''; pEntregador: Integer = 0);
procedure AlterarDadosEntregaSelecionados(pRegistros: TCxGridDBTableView; pAcao, pCodMotivo: String; pDataHora: TDateTime; pTransportador: Integer);
function ConsultarEntrega(pRegistros: TCxGridDBTableView): Boolean;
function SolicitarEntregador(pRegistros: TCxGridDBTableView): Boolean;
function SolicitarCancelamentoIfood(pRegistros: TCxGridDBTableView; pCodMotivo, pMotivo: String): Boolean;

implementation

uses UDMpedidoVenda, UClassGlobal, UDMBase, UGeradorRelatorio, UDMIFood,
  UFrmAlterarPedido, UClassIfood, UClassCidade;

procedure AbrirListaPedidos;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.ParamByName('pev_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Open;
end;

procedure AbrirQueryConfPedido;
begin
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.ParamByName('pvc_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Open;

  DMPedidoVenda.fdqryTB_MESA_CONF.Close;
  DMPedidoVenda.fdqryTB_MESA_CONF.ParamByName('msc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_MESA_CONF.Open;
end;

procedure RatearTxServicoPedidoItem(pPedido: Integer; pValor: Currency);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add(' update TB_PEDIDO_VENDA_ITEM set   ');
    Qry.SQL.Add
      (' pevi_valor_tx_servico = round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)                       ');
    Qry.SQL.Add
      ('                         + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_acresc_rateado, 0)) *  cast(:Acresc as numeric(15, 4))), 2), ');
    Qry.SQL.Add
      (' pevi_valor_total =    ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)                            ');
    Qry.SQL.Add
      ('                        + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_cover, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_acresc_rateado, 0)) +                                      ');
    Qry.SQL.Add
      ('                    round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)                         ');
    Qry.SQL.Add
      ('                        + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_acresc_rateado, 0)) *  cast(:Acresc as numeric(15, 4))), 2)) ');
    Qry.SQL.Add('where (PEVI_EMPRESA = :PEVI_EMPRESA) and          ');
    Qry.SQL.Add('      (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)    ');
    Qry.ParamByName('Acresc').AsCurrency := (pValor / 100);
    Qry.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    Qry.ExecSQL;
    Qry.Close;

  finally
    FreeAndNil(Qry);
  end;
end;

procedure CorrigeRateioTxServico(pPedido: Integer);
var
  Qry: TFDQuery;
  diferenca: Currency;
    procedure AplicarDiferencaTxServico(pValorAcresc: Currency);
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add
        ('  update TB_PEDIDO_VENDA_ITEM set                                                                                                         ');
      Query.SQL.Add
        ('    TB_PEDIDO_VENDA_ITEM.pevi_valor_tx_servico = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_valor_tx_servico, 0) + cast(:Valor as numeric(15, 4))),  ');
      Query.SQL.Add
        ('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total + cast(:Valor as numeric(15, 4)))                      ');
      Query.SQL.Add
        ('  where                                                                                                                                   ');
      Query.SQL.Add
        ('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                            ');
      Query.SQL.Add
        ('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                                  ');
      Query.SQL.Add
        ('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM             ');
      Query.SQL.Add
        ('                                                where                                                                                     ');
      Query.SQL.Add
        ('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                           ');
      Query.SQL.Add
        ('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                     ');
      Query.SQL.Add
        ('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                             ');
      Query.ParamByName('Valor').AsCurrency := pValorAcresc;
      Query.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;

    finally
      FreeAndNil(Query);
    end;
  end;
begin
  Qry := TFDQuery.Create(nil);
  Qry.Connection := DMBase.fdconBase;
  Qry.transaction := DMPedidoVenda.fdtrnsPedidoVenda;
  Qry.close;
  Qry.sql.clear;
  Qry.sql.add('select sum(PEVI_VALOR_TX_SERVICO) as total from tb_pedido_venda_item ' +
              ' where PEVI_EMPRESA = '+ IntToStr(TGlobal.GetInstance.EmpId) +
              ' and PEVI_PEDIDO_VENDA = ' + IntToStr(pPedido));
  Qry.open;
  if Qry.fieldByName('total').AsCurrency <> DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').AsCurrency then
  begin
    diferenca := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').AsCurrency - Qry.fieldByName('total').AsCurrency;
    AplicarDiferencaTxServico(diferenca);
  end;

end;

procedure CorrigeRateioAcrescimo(pPedido: Integer);
var
  Qry: TFDQuery;
  diferenca: Currency;
  procedure AplicarDiferencaAcrescimo(pValor: Currency);
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                     ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_acresc_rateado = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_acresc_rateado,0) + cast(:Valor as numeric(15, 2))),   ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total + cast(:Valor as numeric(15, 2)))                  ');
      Query.SQL.Add('  where                                                                                                                               ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                        ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                              ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM         ');
      Query.SQL.Add('                                                where                                                                                 ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                       ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                 ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                         ');

      Query.ParamByName('Valor').AsCurrency := pValor;
      Query.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Qry);
    end;
  end;
begin
  Qry := TFDQuery.Create(nil);
  Qry.Connection := DMBase.fdconBase;
  Qry.transaction := DMPedidoVenda.fdtrnsPedidoVenda;
  Qry.close;
  Qry.sql.clear;
  Qry.sql.add('select sum(PEVI_ACRESC_RATEADO) as total from tb_pedido_venda_item ' +
              ' where PEVI_EMPRESA = '+ IntToStr(TGlobal.GetInstance.EmpId) +
              ' and PEVI_PEDIDO_VENDA = '+ IntToStr(pPedido));
  Qry.open;
  if Qry.fieldByName('total').AsCurrency <> DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_ACRESCIMO').AsCurrency then
  begin
    diferenca := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_ACRESCIMO').AsCurrency - Qry.fieldByName('total').AsCurrency;
    AplicarDiferencaAcrescimo(diferenca);
  end;
end;

procedure RatearAcrescimoPedidoItem(pPedido: Integer; pValor: Currency);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add(' update TB_PEDIDO_VENDA_ITEM set                                                                                                                                      ');
    Qry.SQL.Add(' pevi_acresc_rateado = round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_valor_compl_ret, 0) - coalesce(pevi_desc_rateado, 0)                 ');
    Qry.SQL.Add('                            + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_cover, 0)                                   ');
    Qry.SQL.Add('                            + coalesce(pevi_valor_tx_servico, 0)) *  cast(:Acresc as numeric(15, 4))), 2),                                                            ');
    Qry.SQL.Add(' pevi_valor_total =    ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)                       ');
    Qry.SQL.Add('                       + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_valor_tx_servico, 0) + coalesce(pevi_valor_cover, 0))  ');
    Qry.SQL.Add('                       + round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)               ');
    Qry.SQL.Add('                       + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_valor_tx_servico, 0) + coalesce(pevi_valor_cover, 0)) *  cast(:Acresc as numeric(15, 4))), 2)) ');
    Qry.SQL.Add(' where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                             ');
    Qry.SQL.Add('       (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                                                                       ');
    Qry.ParamByName('Acresc').AsCurrency := (pValor / 100);
    Qry.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    Qry.ExecSQL;
    Qry.Close;
  finally
    FreeAndNil(Qry);
  end;
end;

procedure CorrigeRateioDesconto(pPedido: Integer);
var
  Qry: TFDQuery;
  diferenca: Currency;
    procedure AplicarDiferencaDesconto(pValorDesc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                     ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_desc_rateado = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_desc_rateado,0) + cast(:Valor as numeric(15, 2))),   ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total - cast(:Valor as numeric(15, 2)))                  ');
      Query.SQL.Add('  where                                                                                                                               ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                        ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                              ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM         ');
      Query.SQL.Add('                                                where                                                                                 ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                       ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                 ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                         ');

      Query.ParamByName('Valor').AsCurrency := pValorDesc;
      Query.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  Qry := TFDQuery.Create(nil);
  Qry.Connection := DMBase.fdconBase;
  Qry.transaction := DMPedidoVenda.fdtrnsPedidoVenda;
  Qry.close;
  Qry.sql.clear;
  Qry.sql.add('select sum(PEVI_DESC_RATEADO) as total from tb_pedido_venda_item ' +
              ' where PEVI_EMPRESA = '+ IntToStr(TGlobal.GetInstance.EmpId) +
              ' and PEVI_PEDIDO_VENDA = '+ IntToStr(pPedido));
  Qry.open;
  if Qry.fieldByName('total').AsCurrency <> DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('pev_valor_desconto').AsCurrency then
  begin
    diferenca := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('pev_valor_desconto').AsCurrency - Qry.fieldByName('total').AsCurrency;
    AplicarDiferencaDesconto(diferenca);
  end;
end;

procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
var
  QueryCalcular: TFDQuery;
begin
  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;

    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    QueryCalcular.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set ');
    QueryCalcular.SQL.Add('  pevi_desc_rateado = round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_valor_compl_ret, 0) + coalesce(pevi_valor_cover, 0) + coalesce(pevi_valor_tx_servico, 0) ');
    QueryCalcular.SQL.Add('                            + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_acresc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Desc as numeric(15, 4))), 2) , ');
    QueryCalcular.SQL.Add('  pevi_valor_total = ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_valor_compl_ret, 0) + coalesce(pevi_valor_compl_add, 0)                                ');
    QueryCalcular.SQL.Add('                     + coalesce(pevi_acresc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_valor_cover, 0) + coalesce(pevi_valor_tx_servico, 0))               ');
    QueryCalcular.SQL.Add('                    - round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_valor_compl_ret, 0) + coalesce(pevi_valor_compl_add, 0)                         ');
    QueryCalcular.SQL.Add('                    + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_acresc_rateado, 0) + coalesce(pevi_valor_cover, 0) + coalesce(pevi_valor_tx_servico, 0)) *  cast(:Desc as numeric(15, 4))), 2)) ');
    QueryCalcular.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                            ');
    QueryCalcular.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                                                                                  ');
    QueryCalcular.SQL.Add('        ((PEVI_APLICA_DESCONTO <> ''N'') or (PEVI_APLICA_DESCONTO is null))                                                                                           ');

    QueryCalcular.ParamByName('Desc').AsCurrency := (pValor / 100);
    QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;

    QueryCalcular.ExecSQL;
    QueryCalcular.Close;

  finally
    FreeAndNil(QueryCalcular);
  end;
end;

procedure AtualizarItemImpresso(pPedido, pItem: Integer);
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := DMBase.fdconBase;
    QueryAlterarItens.transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    QueryAlterarItens.close;
    QueryAlterarItens.sql.clear;
    QueryAlterarItens.sql.add(' update TB_PEDIDO_VENDA_ITEM set                       ');
    QueryAlterarItens.sql.add('     PEVI_IMPRESSO = ''S''                              ');
    QueryAlterarItens.sql.add(' where (PEVI_EMPRESA = :PEVI_EMPRESA) and              ');
    QueryAlterarItens.sql.add('       (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and    ');
    QueryAlterarItens.sql.add('       (PEVI_SEQUENCIA = :PEVI_SEQUENCIA)              ');

    QueryAlterarItens.paramByName('PEVI_EMPRESA').Asinteger := TGlobal.GetInstance.EmpId;
    QueryAlterarItens.paramByName('PEVI_PEDIDO_VENDA').Asinteger := pPedido;
    QueryAlterarItens.paramByName('PEVI_SEQUENCIA').Asinteger := pItem;
    QueryAlterarItens.execSQL;
    QueryAlterarItens.close;
  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

procedure ImprimirItensPedido(pPedido: Integer);
var
  Query: TFDQuery;
  vControleSetor, vControleImpressao: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.close;
    Query.sql.clear;
    Query.sql.add('  select                                                                                                                ');
    Query.sql.add('        tb_pedido_venda_item.pevi_pedido_venda,                                                                         ');
    Query.sql.add('        tb_pedido_venda_item.pevi_sequencia,                                                                            ');
    Query.sql.add('        tb_setor_impressoes.simp_setor,                                                                                 ');
    Query.sql.add('        tb_setor_impressoes.simp_arquivo,                                                                               ');
    Query.sql.add('        tb_setor_impressoes.simp_sequencia,                                                                             ');
    Query.sql.add('        tb_setor_impressoes.simp_impressora,                                                                            ');
    Query.sql.add('        tb_setor_impressoes.simp_impressora,                                                                            ');
    Query.sql.add('        tb_setor_impressoes.simp_preview,                                                                               ');
    Query.sql.add('        tb_setor_impressoes.simp_dialog,                                                                                ');
    Query.sql.add('        tb_setor_impressoes.simp_agrupar_itens,                                                                         ');
    Query.sql.add('        tb_setor_impressoes.simp_nr_vias,                                                                               ');
    Query.sql.add('        tb_impressora.imp_caminho                                                                                       ');
    Query.sql.add('    from tb_pedido_venda_item                                                                                           ');
    Query.sql.add('       left outer join tb_produto on (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                            ');
    Query.sql.add('       left outer join tb_setor on (tb_produto.prd_setor = tb_setor.set_id)                                             ');
    Query.sql.add('       left outer join tb_setor_impressoes on (tb_setor.set_id = tb_setor_impressoes.simp_setor)                        ');
    Query.sql.add('       left outer join tb_impressora on (tb_setor_impressoes.simp_impressora = tb_impressora.imp_id                  )  ');
    Query.sql.add('    where                                                                                                               ');
    Query.sql.add('          (tb_pedido_venda_item.pevi_empresa = :empresa)                                                                ');
    Query.sql.add('       and                                                                                                              ');
    Query.sql.add('          (tb_pedido_venda_item.pevi_pedido_venda = :pedido)                                                            ');
    Query.sql.add('       and                                                                                                              ');
    Query.sql.add('           (tb_produto.prd_imprimir_restaurante = ''S'')                                                                ');
    Query.sql.add('       and                                                                                                              ');
    Query.sql.add('          (tb_setor_impressoes.simp_impressora > 0)                                                                     ');
    Query.sql.add('       and  (coalesce(tb_pedido_venda_item.pevi_impresso, ''N'') <> ''S'')                                            ');
    Query.sql.add('    order by tb_setor_impressoes.simp_setor, tb_setor_impressoes.simp_sequencia, tb_pedido_venda_item.pevi_sequencia ');

    Query.paramByName('empresa').Asinteger := TGlobal.GetInstance.EmpId;
    Query.paramByName('pedido').Asinteger := pPedido;
    Query.open;
    if not(Query.RecordCount > 0) then
      Exit;
    vControleSetor := 0;
    vControleImpressao := 0;

    while not(Query.eof) do
    begin
      if (Query.fieldByName('simp_agrupar_itens').asstring = 'S') then
      begin
        if ((vControleSetor <> Query.fieldByName('simp_setor').Asinteger) or
          (vControleImpressao <> Query.fieldByName('simp_sequencia').Asinteger))
        then
          UGeradorRelatorio.PrepararRelatorio(Query.fieldByName('simp_arquivo').Asinteger, Query.fieldByName('pevi_pedido_venda').Asinteger,
            Query.fieldByName('simp_setor').Asinteger, true,
            (Query.fieldByName('simp_preview').asstring = 'S'),
            (Query.fieldByName('simp_dialog').asstring = 'S'), true,
            Query.fieldByName('imp_caminho').asstring,
            Query.fieldByName('simp_nr_vias').Asinteger);

        vControleSetor := Query.fieldByName('simp_setor').Asinteger;
        vControleImpressao := Query.fieldByName('simp_sequencia').Asinteger;

        // Att Item IMPRESSO = 'S'
        AtualizarItemImpresso(Query.fieldByName('pevi_pedido_venda').Asinteger,
          Query.fieldByName('pevi_sequencia').Asinteger);
      end
      else
      begin
        UGeradorRelatorio.PrepararRelatorio(Query.fieldByName('simp_arquivo')
          .Asinteger, Query.fieldByName('pevi_pedido_venda').Asinteger,
          Query.fieldByName('pevi_sequencia').Asinteger, true,
          (Query.fieldByName('simp_preview').asstring = 'S'),
          (Query.fieldByName('simp_dialog').asstring = 'S'), true,
          Query.fieldByName('imp_caminho').asstring,
          Query.fieldByName('simp_nr_vias').Asinteger);

        // Att Item IMPRESSO = 'S'
        AtualizarItemImpresso(Query.fieldByName('pevi_pedido_venda').Asinteger,
          Query.fieldByName('pevi_sequencia').Asinteger);

      end;
      Query.next;
    end;
  finally
    FreeAndNil(Query);
  end;

end;

procedure ImprimirPedido(pPedido: Integer);
begin
  if (StrToIntDef(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMP_PDV.AsString, 0) > 0) then
    UGeradorRelatorio.PrepararRelatorio(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_ARQUIVO_IMPRESSAO.AsInteger,
                                        pPedido, 0, true,
                                        DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VISUALIZAR_IMPRESSAO.AsString = 'S' ,
                                        DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VISUALIZAR_IMPRESSAO.AsString = 'S',
                                        true, '', 1);

end;

procedure ExcluirFomaPagtoIfood(pOrderId: String);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete                                                ');
    Query.SQL.Add(' from tb_pedido_ifood_pag                              ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('       (tb_pedido_ifood_pag.pfp_orderid = :id )        ');
    Query.ParamByName('id').AsString       := pOrderId;
    Query.ExecSQL;
  finally
  Query.Close;
    FreeAndNil(Query);
  end;
end;

function RetornarIDEspecieMoeda(pMetodo, pTipo: String): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                           ');
    Query.SQL.Add('    tb_especie_moeda.esp_id                               ');
    Query.SQL.Add('from tb_especie_moeda                                     ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('  (upper(tb_especie_moeda.esp_metodo_ifood) like :metodo) ');
    Query.SQL.Add(' and                                                      ');
    Query.SQL.Add('  (upper(tb_especie_moeda.esp_tipo_ifood) like :tipo)     ');
    Query.ParamByName('metodo').AsString := '%|' + TGlobal.GetInstance.SubstituirCaracterEspecial(UpperCase(Trim(pMetodo)), False) + '|%';
    Query.ParamByName('tipo').AsString := '%|' + TGlobal.GetInstance.SubstituirCaracterEspecial(UpperCase(Trim(pTipo)), False) + '|%';
    Query.Open;
    Result := Query.FieldByName('esp_id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirFormaPagtoIfood(pIdPedido: Integer; Pedido: TiFoodPedido);
var
  Query: TFDQuery;
  I, vEspecie: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.close;
    Query.sql.clear;
    Query.sql.add(' update or insert into TB_PEDIDO_IFOOD_PAG (PFP_ORDERID,       ');
    Query.sql.add('                                           PFP_SEQ,            ');
    Query.sql.add('                                           PFP_EMPRESA,        ');
    Query.sql.add('                                           PFP_PEDIDO,         ');
    Query.sql.add('                                           PFP_VALOR,          ');
    Query.sql.add('                                           PFP_MOEDA,          ');
    Query.sql.add('                                           PFP_TIPO,           ');
    Query.sql.add('                                           PFP_METODO,         ');
    Query.sql.add('                                           PFP_DESCRICAO,      ');
    Query.sql.add('                                           PFP_NOME_CARTEIRA,  ');
    Query.sql.add('                                           PFP_NOME_BANDEIRA,  ');
    Query.sql.add('                                           PFP_ESPECIE_MOEDA,  ');
    Query.sql.add('                                           PFP_TROCO_PARA)     ');
    Query.sql.add('                                  values (:PFP_ORDERID,        ');
    Query.sql.add('                                          :PFP_SEQ,            ');
    Query.sql.add('                                          :PFP_EMPRESA,        ');
    Query.sql.add('                                          :PFP_PEDIDO,         ');
    Query.sql.add('                                          :PFP_VALOR,          ');
    Query.sql.add('                                          :PFP_MOEDA,          ');
    Query.sql.add('                                          :PFP_TIPO,           ');
    Query.sql.add('                                          :PFP_METODO,         ');
    Query.sql.add('                                          :PFP_DESCRICAO,      ');
    Query.sql.add('                                          :PFP_NOME_CARTEIRA,  ');
    Query.sql.add('                                          :PFP_NOME_BANDEIRA,  ');
    Query.sql.add('                                          :PFP_ESPECIE_MOEDA,  ');
    Query.sql.add('                                          :PFP_TROCO_PARA)     ');
    Query.sql.add(' matching (PFP_ORDERID, PFP_SEQ)                               ');

    with Pedido.payments do
    begin
      for I := 0 to CountMethods - 1 do
      begin
        Query.ParamByName('PFP_ORDERID').AsString       := Pedido.Id;
        Query.ParamByName('PFP_SEQ').Asinteger          := I + 1;
        Query.ParamByName('PFP_EMPRESA').Asinteger      := TGlobal.GetInstance.EmpId;
        Query.ParamByName('PFP_PEDIDO').Asinteger       := pIdPedido;
        Query.ParamByName('PFP_VALOR').AsCurrency       := methods[I].value;
        Query.ParamByName('PFP_MOEDA').AsString         := methods[I].currency;
        Query.ParamByName('PFP_TIPO').AsString          := methods[I].atype;
        Query.ParamByName('PFP_METODO').AsString        := methods[I].method;

        if Assigned(methods[I].wallet) then
          Query.ParamByName('PFP_NOME_CARTEIRA').AsString := methods[I].wallet.name;
        if Assigned(methods[I].card) then
          Query.ParamByName('PFP_NOME_BANDEIRA').AsString := methods[I].card.brand;
        if Assigned(methods[I].cash) then
          Query.ParamByName('PFP_TROCO_PARA').AsCurrency  := methods[I].cash.changeFor;

        Query.ParamByName('PFP_DESCRICAO').AsString     := FormaPagamentoToStrDesc(methods[I].Name) + ' ' +
                                                           methods[I].atype +
                                                           iif(methods[I].atype = 'ONLINE',
                                                                                  ' (PAGO)',
                                                                                  ' (RECEBER NA ENTREGA)');

        vEspecie := RetornarIDEspecieMoeda(methods[I].method, methods[I].atype);
        if (vEspecie > 0) then
          Query.ParamByName('PFP_ESPECIE_MOEDA').Asinteger := vEspecie;

        Query.ExecSQL;
      end;
    end;

  finally
    FreeAndNil(Query);
  end;
end;

procedure SalvarFormasPagto(Pedido: TiFoodPedido);
var
  x: Integer;
begin
  ExcluirFomaPagtoIfood(Pedido.id);
  IncluirFormaPagtoIfood(DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_ID').Asinteger, Pedido);

//  with Pedido.payments do
//  begin
//    for x := 0 to CountMethods - 1 do
//    begin

//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_FORMA_PAGTO_APP').asstring := payments[x].ExternalCode;
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TIPO_PAGTO_APP').asstring := '';
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TROCO_APP').asfloat := payments[x].changeFor;
//      if DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring = ''
//      then
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring :=
//          'PAGAMENTO: ' + FormaPagamentoToStrDesc(payments[x].Name) + ' ' +
//          CurrToStrF(payments[x].value, ffCurrency, 2)
//      else
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring :=
//          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring +
//          ' / ' + FormaPagamentoToStrDesc(payments[x].Name) + ' ' +
//          CurrToStrF(payments[x].value, ffCurrency, 2);
//    end;
//  end;
end;

procedure CarregarinformacaoNaturezaOperacao;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                            ');
    Query.SQL.Add('      tb_natureza_operacao.*      ');
    Query.SQL.Add('  from tb_natureza_operacao       ');
    Query.SQL.Add('  where                           ');
    Query.SQL.Add('   (tb_natureza_operacao.nop_id = :id) ');
    Query.ParamByName('id').Asinteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_NATUREZA_OPERACAO').Asinteger;
    Query.Open;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_IND_PRESENCA').AsInteger   := Query.FieldByName('nop_ind_presenca').AsInteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_GERA_FINANCEIRO').AsString   := Query.FieldByName('nop_gera_financeiro').AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_GERAR_OP').AsString          := Query.FieldByName('nop_gerar_op').AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_MOV_ESTOQUE').AsString       := Query.FieldByName('nop_movimenta_estoque').AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_PLANO_CONTAS').AsInteger     := Query.FieldByName('nop_plano_contas').Asinteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_PRECO_VENDA_CUSTO').AsString := iif(Query.FieldByName('nop_preco_utilizar').AsString = 'U', 'C', Query.FieldByName('nop_preco_utilizar').AsString);

    if (Query.FieldByName('nop_valor_maximo').AsCurrency > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_VALOR_MAXIMO').AsCurrency    := Query.FieldByName('nop_valor_maximo').AsCurrency;

    if (Query.FieldByName('nop_max_itens').AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_MAX_ITENS').AsInteger     := Query.FieldByName('nop_max_itens').AsInteger;

    if (Query.FieldByName('nop_local_estoque').AsInteger > 0)  then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_LOCAL_ESTOQUE').AsInteger     := Query.FieldByName('nop_local_estoque').AsInteger;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_OBS_NOTA').AsString          := Query.FieldByName('nop_mensagem').AsString;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CarregarinformacaoCliente(Pedido: TiFoodPedido);
var
  Query: TFDQuery;
  vCidade: TCidade;

  procedure IncluirCliente(pCliente: Integer);
  var
    QueryCliente: TFDQuery;
  begin
    QueryCliente := TFDQuery.Create(nil);
    try
      QueryCliente.Connection := DMBase.fdconBase;
      QueryCliente.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      QueryCliente.Close;
      QueryCliente.SQL.Clear;
      QueryCliente.SQL.Add(' update or insert into TB_CLIENTE (CLI_PESSOA, CLI_EMPRESA) ');
      QueryCliente.SQL.Add(' values (:CLI_PESSOA, :CLI_EMPRESA)                         ');
      QueryCliente.ParamByName('CLI_PESSOA').AsInteger :=  pCliente;
      QueryCliente.ParamByName('CLI_EMPRESA').AsInteger :=  TGlobal.GetInstance.EmpId;
      QueryCliente.ExecSql;
    finally
      FreeAndNil(QueryCliente);
    end;
  end;

begin
  with Pedido do
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select  first 1                   ');
      Query.SQL.Add('      tb_pessoa.*,                ');
      Query.SQL.Add('      tb_cliente.*                 ');
      Query.SQL.Add('  from tb_pessoa                  ');
      Query.SQL.Add('     left outer join tb_cliente on (tb_pessoa.pes_id = tb_cliente.cli_pessoa) ');
      Query.SQL.Add('  where                           ');
      Query.SQL.Add('   (tb_pessoa.pes_celular = :tel) ');
      Query.ParamByName('tel').AsString :=  Trim(customer.phone.number);
      Query.Open;

      DMpedidoVenda.TB_PESSOA.Close;
      DMpedidoVenda.TB_PESSOA.ParamByName('pes_id').AsInteger := Query.FieldByName('pes_id').AsInteger;
      DMpedidoVenda.TB_PESSOA.open;

      if not(Query.FieldByName('pes_id').AsInteger >  0) then
      begin
        DMpedidoVenda.TB_PESSOA.Insert;
        DMPedidoVenda.TB_PESSOA.fieldByName('PES_ID').value := TGlobal.GetInstance.proximoID('TB_PESSOA', False);
        DMPedidoVenda.TB_PESSOA.fieldByName('PES_DT_CADASTRO').asDateTime := getNow;
      end
      else
        DMpedidoVenda.TB_PESSOA.Edit;


      DMPedidoVenda.TB_PESSOA.fieldByName('PES_RSOCIAL_NOME').value := customer.Name;
      DMPedidoVenda.TB_PESSOA.fieldByName('PES_FANTASIA_APELIDO').value :=
        customer.Name;

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_ENDERECO').value :=
        delivery.deliveryAddress.streetName;

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_BAIRRO').value :=
        delivery.deliveryAddress.neighborhood;

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_NUMERO').asstring :=
        delivery.deliveryAddress.streetNumber;

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_COMPLEMENTO').asstring :=
        delivery.deliveryAddress.complement;

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_REFERENCIA').asstring :=
        delivery.deliveryAddress.reference;

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_CEP').asstring :=
        delivery.deliveryAddress.postalCode;

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_EMAIL').value := customer.email;

      if Trim(customer.phone.number) <> '' then
        DMPedidoVenda.TB_PESSOA.fieldByName('PES_CELULAR').value := Trim(customer.phone.number);

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_CLIENTE').value := 'S';

      DMPedidoVenda.TB_PESSOA.fieldByName('PES_SELECIONADO').value := 'N';
      DMPedidoVenda.TB_PESSOA.fieldByName('PES_TIPO_PESSOA').value := 'C';
      DMPedidoVenda.TB_PESSOA.fieldByName('PES_STATUS').value := 'A';


      vCidade := UClassCidade.RetornarDadosCidade(0, delivery.deliveryAddress.city);
      try
        DMPedidoVenda.TB_PESSOA.fieldByName('PES_CIDADE').AsInteger := vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;

      DMpedidoVenda.TB_PESSOA.Post;

      if not(Query.FieldByName('cli_pessoa').AsInteger > 0) then
        IncluirCliente(DMpedidoVenda.TB_PESSOA.FieldByName('pes_id').AsInteger);

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_CLIENTE').AsInteger := DMpedidoVenda.TB_PESSOA.FieldByName('pes_id').AsInteger;

      DMpedidoVenda.TB_PESSOA.Close;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure CarregarinformacaoProduto(pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                            ');
    Query.SQL.Add('      tb_produto.*      ');
    Query.SQL.Add('  from tb_produto       ');
    Query.SQL.Add('  where                           ');
    Query.SQL.Add('   (tb_produto.prd_id = :id) ');
    Query.ParamByName('id').Asinteger := pProduto;
    Query.Open;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_TIPO_PRODUTO').asstring := Query.fieldByName('PRD_TIPO_PRODUTO').asstring;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCRICAO').asstring := Query.fieldByName('PRD_DESCRICAO').asstring;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_UN_VENDA').asstring := Query.fieldByName('PRD_UN_VENDA').asstring;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarPedidoIfood(pId: String): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                ');
    Query.SQL.Add('     coalesce(tb_pedido_ifood.pfd_pedido, 0) as pedido ');
    Query.SQL.Add(' from tb_pedido_ifood                                  ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('       (tb_pedido_ifood.pfd_empresa = :empresa)        ');
    Query.SQL.Add('    and                                                ');
    Query.SQL.Add('       (tb_pedido_ifood.pfd_correlatiorid = :id)       ');
    Query.ParamByName('empresa').AsInteger := TGLobal.GetInstance.EmpId;
    Query.ParamByName('id').AsString       := pId;
    Query.Open;
    Result := Query.FieldByName('pedido').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirPedido(pPedido: Integer);
begin
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('id').AsInteger := pPedido;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.open;
end;

// Itens do pedido
procedure AbrirQueryListaItens(pPedido: Integer);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();
end;

procedure SomarItemAoTotal;
begin
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESCARTE.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESCARTE.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCARTE.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO.AsFloat :=
    (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO.AsFloat + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsFloat);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FRETE.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FRETE.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_ADD.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_ADD.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMPL_ADD.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_RET.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_RET.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMPL_RET.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_TX_SERV.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_TX_SERV.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TX_SERVICO.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COVER.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COVER.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COVER.AsFloat;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO.AsFloat :=
    (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO.AsFloat + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsFloat);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO.AsFloat :=
    (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO.AsFloat + (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsFloat *
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat));
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO.AsFloat :=
    (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO.AsFloat + (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsFloat *
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat));
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA.AsFloat :=
    (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA.AsFloat + (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsFloat *
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat));
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VOLUME.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VOLUME.AsInteger +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsFloat;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_IMPOSTO.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_IMPOSTO.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_IPI.AsCurrency + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_ST.AsCurrency -
    iif(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ICMS_DESON_TOTAL.AsString = 'S',
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_ICMS_DESON.AsCurrency, 0);

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsFloat +
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF.AsFloat;
end;

procedure OnCalcField();
var
  registro: TBookmark;
begin
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsFloat := 0.0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO.AsFloat := 0.0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO.AsFloat := 0.0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO.AsFloat := 0.0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsFloat := 0.0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESCARTE.AsFloat := 0.0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VOLUME.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_ADD.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_RET.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_TX_SERV.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COVER.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FRETE.AsFloat := 0;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_IMPOSTO.AsFloat := 0;

  registro := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.GetBookmark;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.FetchAll;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      SomarItemAoTotal;

      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsFloat +
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency;
  finally
    if (registro <> nil) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.GotoBookmark(registro);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.FreeBookmark(registro);
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
  end;
end;

procedure CalcularValorPedidoVenda();
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsInsert, dsEdit]) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

  // Calcular Valor total do pedido.
  UClassPedidoVenda.OnCalcField();

  // Total
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO.AsCurrency +
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO.AsCurrency +
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCARTE.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESCARTE.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMPL_ADD.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_ADD.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMPL_RET.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_RET.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_TX_SERV.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_TX_SERV.AsCurrency, 2);
  // DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_COVER.AsCurrency     := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_COVER.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_PEDIDO.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_IMPOSTO.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_PEDIDO.AsCurrency, 2) +
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2);

  if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_COVER.AsCurrency;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_ACRESCIMO.AsCurrency := 0;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency > 0) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency > 0)
  then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_ACRESCIMO.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency * 100 /
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_DESCONTO.AsCurrency := 0;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency > 0) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency > 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_DESCONTO.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency * 100 /
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_DESCONTO.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency * 100 /
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_DESCONTO_MAX_USU.AsCurrency := 0;
  if (TGlobal.GetInstance.UsuDescMax > 0) then
  begin
    if (TGlobal.GetInstance.UsuTipoDescMax = 'P') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_DESCONTO_MAX_USU.AsCurrency :=
        TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency * TGlobal.GetInstance.UsuDescMax / 100), 2)
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_DESCONTO_MAX_USU.AsCurrency := TGlobal.GetInstance.UsuDescMax;
  end;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO.AsCurrency, 2);

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME.AsString <> 'S') then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO.AsCurrency :=
      TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO.AsCurrency, 3);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO.AsCurrency :=
      TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO.AsCurrency, 3);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_METRAGEM_CUBICA.AsCurrency :=
      TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA.AsCurrency, 4);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VOLUME.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VOLUME.AsInteger;
  end;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX.AsCurrency, 2);


  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency :=
    TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsCurrency, 2);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_QTDE_ITENS.AsInteger := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount;

end;

function SalvarPedidoiFood(Pedido: TiFoodPedido): Integer;
var
  idPedido, x, i, idProduto, idComplemento: Integer;
  itens, UN_PRINCIPAL, total_string, quantidade_string: string;
  Telefone: string;
  valortaxa, valorTotal, taxa, totalservico, acrescimos, descontos: real;
  vdescTotal, vDescTx, vDescItem, vDescProg , vPercentualTX: double;
  vPolling: TPolling;
begin
  try
    with Pedido do
    begin
      AbrirQueryConfPedido;
      DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
      idPedido := UclassPedidoVenda.RetornarPedidoIfood(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.asString);
      AbrirPedido(idPedido);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Insert;
      vdescTotal := 0;
      vDescTx := 0;
      vDescItem := 0;
      vDescProg := 0;

      if CountBenefits > 0 then
      begin
        // add('');
        // add('== DADOS DE BENEFICIOS ==');
        for x := 0 to CountBenefits - 1 do
        begin

          // CART = Desconto é aplicado sobre o subtotal do carrinho (somatório dos itens do pedido).
          // DELIVERY_FEE	Desconto é aplicado sobre a taxa de entrega.
          // ITEM	Desconto é aplicado sobre um item específico do carrinho. O campo targetId específica sobre qual item o desconto foi aplicado. Essa especificação é feita na configuração da campanha.
          // PROGRESSIVE_DISCOUNT_ITEM	Desconto progressivo em itens iguais do pedido, formando um combo.
//            if (name = 'DELIVERY_FEE') then
//              vDescTx := vDescTx + benefits[x].sponsorshipValues.value
//            else
//            if (name = 'ITEM') then
//              vDescItem := vDescItem + benefits[x].sponsorshipValues.value
//            else
//            if (name = 'PROGRESSIVE_DISCOUNT_ITEM') then
//              vDescProg := vDescProg + benefits[x].sponsorshipValues.value
//            else
          for I := 0 to Pred(benefits[x].CountSponsorshipValues) do
          begin
            vdescTotal := vdescTotal + benefits[x].sponsorshipValues[I].value;
          end;
        end;
      end;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_EMPRESA').value := TGlobal.GetInstance.EmpId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_ID').Asinteger :=  TGlobal.GetInstance.proximoID('TB_PEDIDO_VENDA');
      idPedido := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_ID').Asinteger;
       // Controle sequencial REQUISIÇÃO EXTERNA (PAF_NFCE)
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.FieldByName('PEV_NUMERO_RE').AsInteger := TGlobal.getInstance.proximoID('TB_PEDIDO_VENDA_RE', true);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_DT_EMISSAO').AsDateTime := createdAt;


//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_DT_ENTREGA').asDatetIME := createdAt;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_IFOOD').asstring := 'S';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_DELIVERY').asstring := 'S';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_STATUS_DELIVERY').asstring := 'A';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_STATUS').asstring := 'A';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_DT_LANCAMENTO').asDatetIME := getNow;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('pev_dt_hr_atedimento').asDatetIME := getNow;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_USUARIO').AsInteger := Tglobal.GetInstance.UsuId;

      if total.deliveryFee > 0 then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV').value := 'V';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value := total.deliveryFee;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value := total.deliveryFee;
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESP_FRETE').value := deliveryFee;
      end;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').asfloat := total.orderAmount;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_SUB_TOTAL').value := total.subTotal;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_NOTA').value := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_PARCELADO').value := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBIDO').value := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBER').asfloat := total.orderAmount;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESCONTO').value := vdescTotal;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_ACRESCIMO').value := total.additionalFees;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_STATUS').value := 'A';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TIPO_TELA').value := 'I';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMISSAO').value := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_COD_PED_CLIENTE').asstring := displayId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMPL_ADD').asfloat := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMPL_RET').asfloat := 0;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_ENDERECO_APP').asstring := delivery.deliveryAddress.formattedAddress + ', '
                                                                                   + iif(Trim(delivery.deliveryAddress.complement) <> EmptyStr, Trim(delivery.deliveryAddress.complement) + ', ', '')
                                                                                   + delivery.deliveryAddress.neighborhood + ', '
                                                                                   + delivery.deliveryAddress.city + ' - ' + delivery.deliveryAddress.city + '.'
                                                                                   + iif(Trim(delivery.deliveryAddress.reference) <> EmptyStr, 'Ref.: ' + Trim(delivery.deliveryAddress.reference) + '.', '');
      if (orderType = tpTakeOut) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TIPO_ENTREGA').asstring := 'B';
        if Assigned(takeout) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring := takeout.observations;
      end
      else
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_TIPO_ENTREGA').asstring := 'E';
        if Assigned(delivery) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring := delivery.observations;
      end;

      if Pedido.customer.phone.localizer <> '' then
         begin
         if DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring = '' then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring := 'Localizador: ' + Pedido.customer.phone.localizer
         else
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring + #13 +
            'Localizador: ' + Pedido.customer.phone.localizer;
         end;

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_NAT_OP_PDV.AsInteger > 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').AsInteger := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_NAT_OP_PDV.AsInteger;
        CarregarinformacaoNaturezaOperacao;
      end;


      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_CPF_CNPJ').asstring := customer.taxPayerIdentificationNumber;
      CarregarinformacaoCliente(pedido);


      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_QTDE_ITENS').Asinteger := CountItems;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.POST;


      // add('== MERCADORIAS ==');
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('empresa').Asinteger := TGlobal.GetInstance.EmpId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('pedido').Asinteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_ID').Asinteger;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Open;

      for x := 0 to CountItems - 1 do
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Insert;


        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_EMPRESA').value := Tglobal.GetInstance.EmpId;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PEDIDO_VENDA').value := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_ID').Asinteger;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').Asinteger := x + 1;
        idProduto := StrToIntDef(Items[x].ExternalCode, 0);
        if (idProduto = 0) then
        begin
          if isTest then
            idProduto := 1;
        end;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PRODUTO').value :=  idProduto;
        CarregarinformacaoProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PRODUTO').AsInteger);

        { if FrmServidor.JPedido.fieldByName('PEVI_MODO_PREPARO').asstring > ''
          then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_MODO_PREPARO').value :=
          FrmServidor.JPedido.fieldByName('PEVI_MODO_PREPARO').value; }

        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCRICAO').asstring := Items[x].name;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE').asfloat := Items[x].quantity;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SELECIONADO').value := 'S';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_IMPRESSO').value := 'N';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_UNITARIO').asfloat := Items[x].unitPrice;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_FATOR_CONVERSAO').value := 'M';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_CONVERSAO').value := 1;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_ESTOQUE').value := Items[x].quantity;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE_NF').asfloat := Items[x].quantity;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VOLUME_ITEM').value := Items[x].quantity;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_DESCONTO').value := Items[x].discount;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TOTAL').value := Items[x].totalPrice;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_ADD').value := Items[x].optionsPrice;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_RET').value := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_ACRESCIMO').value := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value := TGlobal.GetInstance.Arredondar((Items[x].unitPrice * Items[x].quantity), 2);
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_OBSERVACAO').value := Items[x].observations;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCONTO').value := Items[x].discount;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_ACRESCIMO').value := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DT_LANCAMENTO').asDateTime := getNow;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_STATUS_VALOR').value := 'N';

        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.POST;

        // complementos (subitens)
        if Items[x].CountOptions > 0 then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.Close;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.ParamByName('empresa').Asinteger := TGlobal.GetInstance.EmpId;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.ParamByName('pedido').Asinteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.fieldByName('PEV_ID').Asinteger;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.ParamByName('item').Asinteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').Asinteger;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.open;

          for i := 0 to Items[x].Countoptions - 1 do
          begin

            if copy(Items[x].options[i].ExternalCode, 1, 1) = 'M' then
            begin
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.EDIT;
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_MODO_PREPARO').value
                := strtoint(copy(Items[x].options[i].ExternalCode, 2, 30));
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.POST;
              // atualizar modo de preparo no produto vinculado

            end
            else
            begin
              idComplemento := StrToIntDef(copy(Items[x].options[i].ExternalCode, 2, 30), 0);
              if not(idComplemento > 0) then
                MessageDlg('Complemento: ' + Items[x].options[i].name + ' não cadastrado no sistema', TMsgDlgType.mtInformation, [mbOk], 0)
              else
              begin
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.Insert;
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_EMPRESA').Asinteger := Tglobal.GetInstance.EmpId;
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_PEDIDO_VENDA').Asinteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PEDIDO_VENDA').Asinteger;
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_ITEM').Asinteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').Asinteger;
                if (idComplemento > 0) then
                begin
                  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_COMPLEMENTO').Asinteger := strtoint(copy(Items[x].options[i].ExternalCode, 2, 30));
                  if copy(Items[x].options[i].ExternalCode, 1, 1) = 'A' then
                    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').AsString := 'A';
                  if copy(Items[x].options[i].ExternalCode, 1, 1) = 'R' then
                    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').AsString := 'R';
                end
                else
                  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').AsString := 'A';
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_QUANTIDADE').AsCurrency := Items[x].options[i].quantity;
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_VALOR').AsCurrency := Items[x].options[i].price;
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_VALOR_UNITARIO').AsCurrency := Items[x].options[i].unitPrice;
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.POST;
              end;
            end;
          end;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.close;
        end;
      end;

      vPercentualTX := TGlobal.GetInstance.Arredondar(((total.deliveryFee * 100) / (total.orderAmount)), 2);
      RatearTxServicoPedidoItem(idPedido, vPercentualTX);
      CorrigeRateioTxServico(idPedido);

      vPercentualTX := TGlobal.GetInstance.Arredondar(((total.additionalFees * 100) / (total.orderAmount)), 2);
      RatearAcrescimoPedidoItem(idPedido, vPercentualTX);
      CorrigeRateioAcrescimo(idPedido);

      vPercentualTX := TGlobal.GetInstance.Arredondar(((vdescTotal * 100) / (total.orderAmount)), 2);
      RatearDescontoPedidoItem(idPedido, vPercentualTX);
      CorrigeRateioDesconto(idPedido);

      SalvarFormasPagto(Pedido);

      UclassPedidoVenda.AbrirQueryListaItens(idPedido);
      try
        UclassPedidoVenda.CalcularValorPedidoVenda;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.POST;
      finally
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
      end;


      if (DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString <> EmptyStr) then
      begin
        if (UClassIfood.AlteraStatus(spConfirmado, DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString, '', '')) then
        begin
          vPolling := TPolling.Create;
          try
            vPolling.id := DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString;
            vPolling.status := spConfirmado;
            vPolling.orderId := DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString;
            vPolling.createdAt := DMIFOOD.fdqryIFOOD_EVENTOSIFE_CREATEDAT.AsDateTime;
            AtualizarPedidoIfood(idPedido, vPolling, Pedido);
            Result := idPedido;
          finally
            FreeAndNil(vPolling)
          end;
        end
        else
        begin
          if (DMPedidoVenda.fdtrnsPedidoVenda.active) then
            DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
          raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);
        end;
      end;

    end;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.close;
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;

    if (DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_IMPRIMIR_AUTOMATICO.AsString = 'S') then
    begin
      ImprimirItensPedido(idPedido);
      ImprimirPedido(idPedido);
    end;
  except
    On E: Exception do
    begin
      try
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.State in [dsEdit, dsInsert]) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.Cancel;
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.State in [dsEdit, dsInsert]) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Cancel;
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Cancel;

        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_COMP.Close;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;

        if (DMPedidoVenda.fdtrnsPedidoVenda.active) then
          DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
      finally
        raise Exception.Create(E.Message);
      end;
    end;
  end;
end;

procedure AtualizarPedidoIfood(pPedidoID: Integer; pPooling: TPolling; pPedido: TiFoodPedido = nil);
var
  Qry: TFDQuery;
  vDescIfood, vDescMerchant: Currency;
  I, J: Integer;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Qry.close;
    Qry.sql.clear;
    Qry.sql.add('  update or insert into TB_PEDIDO_IFOOD (PFD_ID, PFD_EMPRESA, ');
    Qry.sql.add('                                         PFD_CODE,            ');
    Qry.sql.add('                                         PFD_CORRELATIORID,   ');
    Qry.sql.add('                                         PFD_CREATEDAT,       ');
    Qry.sql.add('                                         PFD_METADATA,        ');
    Qry.sql.add('                                         PFD_PEDIDO,          ');
    if Assigned(pPedido) then
    begin
      Qry.sql.add('                                         PFD_NOME_RESTAURANTE, ');
      Qry.sql.add('                                         PFD_ORDER_TIMING,    ');
      Qry.sql.add('                                         PFD_ORDER_TYPE,      ');
      Qry.sql.add('                                         PFD_QTDE_PEDIDOS,    ');
      Qry.sql.add('                                         PFD_DESC_IFOOD,      ');
      Qry.sql.add('                                         PFD_DESC_LOJA,       ');
      Qry.sql.add('                                         PFD_INICIO_AGEND,    ');
      Qry.sql.add('                                         PFD_FIM_AGEND,       ');
      Qry.sql.add('                                         PFD_DISPLAY_ID,      ');
      Qry.sql.add('                                         PFD_VALOR_PAGO,      ');
      Qry.sql.add('                                         PFD_VALOR_PENDENTE,  ');
      Qry.sql.add('                                         PFD_TIPO_ENTREGA,    ');
      Qry.sql.add('                                         PFD_RESPONSAVEL_ENTREGA, ');
      Qry.sql.add('                                         PFD_OBS_ENTREGA,     ');
      Qry.sql.add('                                         PFD_MODO_RETIRADA,   ');
      Qry.sql.add('                                         PFD_NOME_CLIENTE,    ');
      Qry.sql.add('                                         PFD_TELEFONE,        ');
      Qry.sql.add('                                         PFD_CPF,             ');
      Qry.sql.add('                                         PFD_ENDERECO,        ');
      Qry.sql.add('                                         PFD_DT_HR_ENTREGA,   ');
      Qry.sql.add('                                         PFD_BAIRRO,          ');
      Qry.sql.add('                                         PFD_COMPLEMENTO,     ');
      Qry.sql.add('                                         PFD_REFERENCIA,      ');
      Qry.sql.add('                                         PFD_CEP,             ');
      Qry.sql.add('                                         PFD_CIDADE,          ');
      Qry.sql.add('                                         PFD_ESTADO,          ');
      Qry.sql.add('                                         PFD_PAIS,            ');
      Qry.sql.add('                                         PFD_LATITUDE,        ');
      Qry.sql.add('                                         PFD_LONGITUDE,       ');
    end;
    Qry.sql.add('                                         PFD_STATUS)          ');
    Qry.sql.add('                                values (:PFD_ID,              ');
    Qry.sql.add('                                        :PFD_EMPRESA,         ');
    Qry.sql.add('                                        :PFD_CODE,            ');
    Qry.sql.add('                                        :PFD_CORRELATIORID,   ');
    Qry.sql.add('                                        :PFD_CREATEDAT,       ');
    Qry.sql.add('                                        :PFD_METADATA,        ');
    Qry.sql.add('                                        :PFD_PEDIDO,          ');
    if Assigned(pPedido) then
    begin
      Qry.sql.add('                                        :PFD_NOME_RESTAURANTE, ');
      Qry.sql.add('                                        :PFD_ORDER_TIMING,    ');
      Qry.sql.add('                                        :PFD_ORDER_TYPE,      ');
      Qry.sql.add('                                        :PFD_QTDE_PEDIDOS,    ');
      Qry.sql.add('                                        :PFD_DESC_IFOOD,      ');
      Qry.sql.add('                                        :PFD_DESC_LOJA,       ');
      Qry.sql.add('                                        :PFD_INICIO_AGEND,    ');
      Qry.sql.add('                                        :PFD_FIM_AGEND,       ');
      Qry.sql.add('                                        :PFD_DISPLAY_ID,      ');
      Qry.sql.add('                                        :PFD_VALOR_PAGO,      ');
      Qry.sql.add('                                        :PFD_VALOR_PENDENTE,  ');
      Qry.sql.add('                                        :PFD_TIPO_ENTREGA,    ');
      Qry.sql.add('                                        :PFD_RESPONSAVEL_ENTREGA, ');
      Qry.sql.add('                                        :PFD_OBS_ENTREGA,     ');
      Qry.sql.add('                                        :PFD_MODO_RETIRADA,   ');
      Qry.sql.add('                                        :PFD_NOME_CLIENTE,    ');
      Qry.sql.add('                                        :PFD_TELEFONE,        ');
      Qry.sql.add('                                        :PFD_CPF,             ');
      Qry.sql.add('                                        :PFD_ENDERECO,        ');
      Qry.sql.add('                                        :PFD_DT_HR_ENTREGA,   ');
      Qry.sql.add('                                        :PFD_BAIRRO,          ');
      Qry.sql.add('                                        :PFD_COMPLEMENTO,     ');
      Qry.sql.add('                                        :PFD_REFERENCIA,      ');
      Qry.sql.add('                                        :PFD_CEP,             ');
      Qry.sql.add('                                        :PFD_CIDADE,          ');
      Qry.sql.add('                                        :PFD_ESTADO,          ');
      Qry.sql.add('                                        :PFD_PAIS,            ');
      Qry.sql.add('                                        :PFD_LATITUDE,        ');
      Qry.sql.add('                                        :PFD_LONGITUDE,       ');
    end;
    Qry.sql.add('                                         :PFD_STATUS)          ');
    Qry.sql.add('  matching (PFD_CORRELATIORID)                                ');
    Qry.paramByName('PFD_EMPRESA').Asinteger := TGlobal.GetInstance.EmpId;
    Qry.paramByName('PFD_PEDIDO').Asinteger := pPedidoID;
    Qry.paramByName('PFD_STATUS').AsString := StatusPedidoToStrDesc(pPooling.status);
    Qry.paramByName('PFD_ID').AsString := pPooling.id;
    Qry.paramByName('PFD_CODE').AsString := StatusPedidoToStrNome(pPooling.status);
    Qry.paramByName('PFD_CORRELATIORID').AsString := pPooling.orderId;
    Qry.paramByName('PFD_METADATA').AsString := pPooling.metaData.ToJsonString;
    Qry.paramByName('PFD_CREATEDAT').AsDateTime := GetNow;

    if Assigned(pPedido) then
    begin
      // se tiver o create do pedido coloca aqui se nao tiver pega la em cima a hora do computador
      Qry.paramByName('PFD_CREATEDAT').AsDateTime := pPedido.createdAt;
      Qry.paramByName('PFD_NOME_RESTAURANTE').AsString := pPedido.merchant.name;
      Qry.paramByName('PFD_DISPLAY_ID').AsString := pPedido.displayId;
      Qry.paramByName('PFD_ORDER_TIMING').AsString := UpperCase(TimingToStrDesc(pPedido.orderTiming));
      Qry.paramByName('PFD_ORDER_TYPE').AsString := UpperCase(TypePedidoToStrDesc(pPedido.orderType));

      if (Assigned(pPedido.schedule)) then
      begin
        Qry.paramByName('PFD_INICIO_AGEND').AsDateTime := pPedido.schedule.deliveryDateTimeStart;
        Qry.paramByName('PFD_FIM_AGEND').AsDateTime := pPedido.schedule.deliveryDateTimeEnd ;
      end
      else
      begin
        Qry.paramByName('PFD_INICIO_AGEND').Clear;
        Qry.paramByName('PFD_FIM_AGEND').Clear;
      end;

      Qry.paramByName('PFD_NOME_CLIENTE').AsString        := pPedido.customer.name;
      Qry.paramByName('PFD_TELEFONE').AsString        := pPedido.customer.phone.number;
      Qry.paramByName('PFD_CPF').AsString        := pPedido.customer.taxPayerIdentificationNumber;
      Qry.paramByName('PFD_QTDE_PEDIDOS').AsInteger := pPedido.customer.ordersCountOnMerchant;

      vDescIfood := 0;
      vDescMerchant := 0;
      for I := 0 to Pred(pPedido.CountBenefits) do
      begin
        for J := 0 to Pred(pPedido.benefits[I].CountSponsorshipValues) do
        begin
          if (pPedido.benefits[I].sponsorshipValues[J].name = 'IFOOD') then
            vDescIfood := vDescIfood + pPedido.benefits[I].sponsorshipValues[J].value
          else
            vDescMerchant := vDescMerchant + pPedido.benefits[I].sponsorshipValues[J].value;
        end;
      end;
      Qry.paramByName('PFD_DESC_IFOOD').AsCurrency := vDescIfood;
      Qry.paramByName('PFD_DESC_LOJA').AsCurrency := vDescMerchant;

      if Assigned(pPedido.payments) then
      begin
        Qry.paramByName('PFD_VALOR_PAGO').AsCurrency := pPedido.payments.prepaid;
        Qry.paramByName('PFD_VALOR_PENDENTE').AsCurrency := pPedido.payments.peding;
      end;


      if (pPedido.orderType = tpDelivery) and Assigned(pPedido.delivery) then
      begin
        with pPedido.delivery do
        begin
          Qry.paramByName('PFD_TIPO_ENTREGA').AsString        := mode;
          Qry.paramByName('PFD_RESPONSAVEL_ENTREGA').AsString := iif((deliveredBy = 'MERCHANT'), 'LOJA', 'PARCEIRO IFOOD');
          Qry.paramByName('PFD_OBS_ENTREGA').AsString         := observations;
          Qry.paramByName('PFD_DT_HR_ENTREGA').AsDateTime     := deliveryDateTime;
          Qry.paramByName('PFD_ENDERECO').AsString            := deliveryAddress.formattedAddress;
          Qry.paramByName('PFD_BAIRRO').AsString              := deliveryAddress.neighborhood;
          Qry.paramByName('PFD_COMPLEMENTO').AsString         := deliveryAddress.complement;
          Qry.paramByName('PFD_REFERENCIA').AsString          := deliveryAddress.reference;
          Qry.paramByName('PFD_CEP').AsString                 := deliveryAddress.postalCode;
          Qry.paramByName('PFD_CIDADE').AsString              := deliveryAddress.city;
          Qry.paramByName('PFD_ESTADO').AsString              := deliveryAddress.state;
          Qry.paramByName('PFD_PAIS').AsString                := deliveryAddress.country;
          Qry.paramByName('PFD_LATITUDE').AsFloat             := deliveryAddress.coordinates.latitude;
          Qry.paramByName('PFD_LONGITUDE').AsFloat            := deliveryAddress.coordinates.longitude;

        end;
      end
      else
      if (pPedido.orderType = tpTakeOut) and Assigned(pPedido.takeout) then
      begin
        with pPedido.takeout do
        begin
          Qry.paramByName('PFD_MODO_RETIRADA').AsString       := mode;
          Qry.paramByName('PFD_OBS_ENTREGA').AsString         := observations;
          Qry.paramByName('PFD_DT_HR_ENTREGA').AsDateTime     := takeoutDateTime;
        end;
      end;
    end;

    Qry.execSQL;
    Qry.close;
  finally
    FreeAndNil(Qry);
  end;
end;

procedure AlterarStatusPedidoIfood(pPooling: TPolling; pCod: string = ''; pMotivo: string = '');
var
  idPedido: Integer;
begin
  if (UclassIFood.AlteraStatus(pPooling.status, pPooling.orderId, pCod, pMotivo)) then
  begin
    idPedido := UclassPedidoVenda.RetornarPedidoIfood(pPooling.orderId);

    UClassPedidoVenda.AtualizarPedidoIfood(idPedido, pPooling);
  end
  else
  begin
    raise Exception.Create('Não foi possível alterar o status para ' + StatusPedidoToStrDesc(pPooling.status) + '.' + sLineBreak +
                           inttoStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
  end;
end;

procedure RejeitarPedidoIfood(pCod, pMotivo: string);
var
  idPedido: Integer;
  vPolling: TPolling;
begin
  vPolling := TPolling.Create;
  try
    vPolling.id := DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString;
    vPolling.status := spSolicitarCancelamento;
    vPolling.orderId := DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString;
    vPolling.createdAt := DMIFOOD.fdqryIFOOD_EVENTOSIFE_CREATEDAT.AsDateTime;

    AlterarStatusPedidoIfood(vPolling, pCod, pMotivo);
  finally
    FreeAndNil(vPolling)
  end;
end;

{$REGION ' Pedidos Entrega'}
procedure FiltrarQueryEntrega(pObjPedidoVenda: TPedidoVenda; pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR);
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa)');
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add('   and (tb_pedido_venda.pev_ifood = ''S'')');

    //Status venda
  if (pObjPedidoVenda.PevStatus <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_status = ' + QuotedStr(pObjPedidoVenda.PevStatus) + ')' )
  else
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_status <> ''D'')' );

  if (pObjPedidoVenda.PevStatusDelivery <> EmptyStr) and (pObjPedidoVenda.PevStatusDelivery <> 'TODOS') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_status_delivery = ' + QuotedStr(pObjPedidoVenda.PevStatusDelivery) + ')' )
  else
  if (pObjPedidoVenda.PevStatusDelivery = EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and not(tb_pedido_venda.pev_status_delivery in (''F'', ''C''))' );

   //Cliente
  if (pObjPedidoVenda.PevCliente > 0) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_cliente = ' + IntToStr(pObjPedidoVenda.PevCliente) + ')' );
  //Vendedor
  if (pObjPedidoVenda.PevVendedor > 0) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pObjPedidoVenda.PevVendedor) + ')' );
  //Natureza de operação
  if (pObjPedidoVenda.PevNaturezaOperacao > 0) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_natureza_operacao = ' + IntToStr(pObjPedidoVenda.PevNaturezaOperacao) + ')' );

  if ((pObjPedidoVenda.PevDtFinal  > 0) and (pObjPedidoVenda.PevDtFinal >= pObjPedidoVenda.PevDtInicial)) then
  begin
    //Data Emissao
    if (pObjPedidoVenda.PevTipoData = 'E') then
      DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjPedidoVenda.PevDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoVenda.PevDtFinal) + ')' );
    //Data Faturamento
    if (pObjPedidoVenda.PevTipoData = 'F') then
      DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pObjPedidoVenda.PevDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoVenda.PevDtFinal) + ')' );
    //Data Entrega
    if (pObjPedidoVenda.PevTipoData = 'T') then
      DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (tb_pedido_venda.pev_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pObjPedidoVenda.PevDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoVenda.PevDtFinal) + ')' );
  end;

  if (pFiltro <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(pOrder)
  else
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add(' order by ');
//    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add('          case when tb_pedido_venda.pev_status_delivery = ''A'' then 0 else 1 end, ');
//    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add('          case when tb_pedido_venda.pev_status_delivery = ''P'' then 0 else 1 end, ');
//    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add('          case when tb_pedido_venda.pev_status_delivery = ''R'' then 0 else 1 end, ');
//    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add('          case when tb_pedido_venda.pev_status_delivery = ''E'' then 0 else 1 end, ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.SQL.Add('          tb_pedido_venda.pev_id desc                                              ');

  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.ParamByName('pev_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Open();
end;

procedure AlterarSituacaoPedido(pPedido: Integer; pSituacao: String; pDataHora: TDateTime;
                                pAttIfood: Boolean; pMotivoCancel: String = ''; pEntregador: Integer = 0);
var
  vPolling: TPolling;
begin
  if (pAttIfood) then
  begin
    DMPedidoVenda.fdqryPEDIDO_IFOOD.Close;
    DMPedidoVenda.fdqryPEDIDO_IFOOD.ParamByName('pfd_empresa').Asinteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryPEDIDO_IFOOD.ParamByName('pfd_pedido').Asinteger := pPedido;
    DMPedidoVenda.fdqryPEDIDO_IFOOD.Open;


    vPolling := TPolling.Create;
    try
      vPolling.id := DMPedidoVenda.fdqryPEDIDO_IFOODPFD_ID.AsString;
      vPolling.orderId := DMPedidoVenda.fdqryPEDIDO_IFOODPFD_CORRELATIORID.AsString;
      vPolling.createdAt := getNow;

      if (pSituacao = 'I') then
        vPolling.status := spIniciarPreparacao
      else
      if (pSituacao = 'P') then
        vPolling.status := spProntoParaRetirar
      else
      if (pSituacao = 'S') then
        vPolling.status := spSolicitarEntregador
      else
      if (pSituacao = 'E') then
        vPolling.status := spEntregando
      else
      if (pSituacao = 'T') then
        vPolling.status := spEntregue
      else
      if (pSituacao = 'C') then
        vPolling.status := spSolicitarCancelamento;

      AlterarStatusPedidoIfood(vPolling, pMotivoCancel);
    finally
      FreeAndNil(vPolling)
    end;
  end;


  AbrirPedido(pPedido);
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
  try
    if (pSituacao = 'P') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_ENTREGA.AsString = 'R') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString := 'R'
    else
    if (pSituacao = 'C') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString := 'F';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'C';
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString := pSituacao;

    if (pEntregador > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger := pEntregador;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString = 'P') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_HR_PRONTO.AsDateTime := pDataHora
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString = 'T') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_HR_PRONTO.AsDateTime := pDataHora
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString = 'E') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_HR_ENTREGA.AsDateTime := pDataHora
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString = 'T') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_HR_ENTREGUE.AsDateTime := pDataHora
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY.AsString = 'F') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_HR_FINALIZADO.AsDateTime := pDataHora;


  finally
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
  end;
end;

procedure AlterarDadosEntregaSelecionados(pRegistros: TCxGridDBTableView; pAcao, pCodMotivo: String; pDataHora: TDateTime; pTransportador: Integer);
var
  I: Integer;
  vValue: Variant;
  vIfood: Boolean;
begin
  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PEV_ID').Index];

    vIfood := not(MatchStr(pAcao, ['T', 'F']));

    AlterarSituacaoPedido(Integer(vValue),
                                  pAcao,
                                  pDataHora,
                                  vIfood,
                                  pCodMotivo,
                                  pTransportador);

  end;
end;

function ConsultarEntrega(pRegistros: TCxGridDBTableView): Boolean;
var
  I: Integer;
  vValue: Variant;
begin
  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PEV_ID').Index];

    DMPedidoVenda.fdqryPEDIDO_IFOOD.Close;
    DMPedidoVenda.fdqryPEDIDO_IFOOD.ParamByName('pfd_empresa').Asinteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryPEDIDO_IFOOD.ParamByName('pfd_pedido').Asinteger := Integer(vValue);
    DMPedidoVenda.fdqryPEDIDO_IFOOD.Open;

    if (UclassIFood.ConsultarEntregar(DMPedidoVenda.fdqryPEDIDO_IFOODPFD_CORRELATIORID.AsString,
                                      DMPedidoVenda.fdqryPEDIDO_IFOODPFD_CODE.AsString)) then
    begin
    end
    else
    begin
      raise Exception.Create('Não foi possível consultar entrega: ' + sLineBreak +
                             inttoStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;


  end;
end;

function SolicitarEntregador(pRegistros: TCxGridDBTableView): Boolean;
var
  I: Integer;
  vValue: Variant;
begin
  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PEV_ID').Index];


    AlterarSituacaoPedido(Integer(vValue),
                                  'S',
                                  Now,
                                  true);

  end;
end;

function SolicitarCancelamentoIfood(pRegistros: TCxGridDBTableView; pCodMotivo, pMotivo: String): Boolean;
var
  vPedido, vID: String;
  I: Integer;
begin
  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vPedido    := VartoStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PEV_ID').Index]);
    vID    := VartoStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PFD_CORRELATIORID').Index]);

    if (Trim(vID) <> EmptyStr) then
    begin
      if not(UclassIFood.AlteraStatus(spSolicitarCancelamento, vID, pCodMotivo, pMotivo)) then
      begin
        raise Exception.Create('Não foi possível cancelar.' + sLineBreak +
                               inttoStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
      end;
    end;
  end;
  Result := True;
end;

{$ENDREGION}

end.
