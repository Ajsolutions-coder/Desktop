unit UClassRecepcaoPedido;

interface

uses UDMRecepcaoPedido, UClassGlobal, FireDAC.Comp.Client, UDMBase, db, System.SysUtils, Vcl.Controls, UClassProduto, RDPrint, System.Classes,
     UClassCliente, UClassVendedor, UClassAuditoria, UClassFormaPagto, UDMPedidoVenda, UClassPedidoVenda, UClassNaturezaOperacao, Vcl.Dialogs,
     SHDocVw, System.JSON, IdHTTP, Vcl.Forms;

type
  TLocalizacaoRec = Class
  Protected
    FArea : string;
    FEndereco : string;
    FNumero : string;
    FBairro : string;
    FCidade : string;
    FCep : string;
    FUF : string;
    FCodPais : string;
    FPais : string;

  Published
    property Area :     string read FArea     write FArea;
    property Endereco : string read FEndereco write FEndereco;
    property Numero :   string read FNumero   write FNumero;
    property Bairro :   string read FBairro   write FBairro;
    property Cidade :   string read FCidade   write FCidade;
    property Cep :      string read FCep      write FCep;
    property UF :       string read FUF       write FUF;
    property CodPais :  string read FCodPais  write FCodPais;
    property Pais :     string read FPais     write FPais;
  End;

  TProdutoPedido = Class
  Protected
    FPrdPProduto            : Integer;
    FPrdPSequencia          : Integer;
    FPrdPQtdPedida          : Currency;
    FPrdPQtdVendida         : Currency;
    FPrdPValorUnitario      : Real;
    FPrdPValorDesconto      : Real;
    FPrdPValorAcrescimo     : Real;
    FPrdPSubTotal           : Currency;
    FPrdPVendedor           : Integer;
    FPrdPStatus             : String;

  Published

    property PrdPProduto         :   Integer    read FPrdPProduto          write FPrdPProduto          ;
    property PrdPSequencia       :   Integer    read FPrdPSequencia        write FPrdPSequencia        ;
    property PrdPQtdPedida       :   Currency   read FPrdPQtdPedida        write FPrdPQtdPedida        ;
    property PrdPQtdVendida      :   Currency   read FPrdPQtdVendida       write FPrdPQtdVendida       ;
    property PrdPValorUnitario   :   Real       read FPrdPValorUnitario    write FPrdPValorUnitario    ;
    property PrdPValorDesconto   :   Real       read FPrdPValorDesconto    write FPrdPValorDesconto    ;
    property PrdPValorAcrescimo  :   Real       read FPrdPValorAcrescimo   write FPrdPValorAcrescimo   ;
    property PrdPSubTotal        :   Currency   read FPrdPSubTotal         write FPrdPSubTotal         ;
    property PrdPVendedor        :   Integer    read FPrdPVendedor         write FPrdPVendedor         ;
    property PrdPStatus          :   String     read FPrdPStatus           write FPrdPStatus           ;

  End;

procedure AbrirQueryConf();
procedure FecharQueryConf();
procedure AbrirQueryLista();
procedure FecharQueryLista();
procedure FiltrarQuery(pStatus, pImpresso, pCodigo, pCliente, pVendedor: string; pDataInicial, pDataFinal: TDateTime);
procedure AbrirQuery(pAbertura: TParametro);
procedure AbrirQueryLookups();
procedure FecharQueryLookups();
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
procedure VerificarBloqueio();
function ConsultarStatusRecepcaoPedido(pVendedor, pVenda: Integer): string;
procedure DesmarcarTodosPedidos();


// Exportação da recepção pedido para o pedido de venda.
procedure AbrirQuerySelPedidos(pVendedor, pCliente: Integer; pDataInicial, pDataFinal: TDate);
procedure FecharQuerySelPedidos();
procedure ExportaRecepcaoPedido;
procedure ExportaRecepcaoMestre(pIDPedido, pIdVendedor: integer; pTransacao: TFDTransaction; pSeparacao: string = 'N');
function ExportaRecepcaoDetalhe(pIDPedidoVenda, pIDRecepcaoPedido, pIdVendedor: integer; pTransacao: TFDTransaction; pSeparado: string) : Boolean;
function AtualizaStatusRecepcaoPedido(pIdRecepcao, pIdVendedor : integer; pTransacao : TFDTransaction) : Boolean;
procedure AlterarSelecaoPedidos(pValor: string);

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
procedure FecharQueryListaItens();
procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastroItem(Botao, Acao: string);
function RetornarItemPedido(Venda, Vendedor, Produto  : Integer) : TProdutoPedido;
procedure AtualizaConferenciaItem(Venda, Vendedor, Item_Venda : Integer; Qtd_Nova, Qtd_Pedida : Currency; Transacao : TFDTransaction; pQualAcao: string = 'N');
procedure AtualizaStatusPedido(Venda, Vendedor: integer; Transacao : TFDTransaction; pQualAcao: string = 'N');
procedure AtualizaPedidoImpresso(Vendedor, Venda: integer; pTransacao : TFDTransaction);
procedure AbrirQueryPesquisaItensPedido(pVendedor, pPedido : Integer);
procedure FecharQueryPesquisaItensPedido;
procedure FiltrarQueryConsultaItemPedido(pCampo, pValor: String);
procedure AbrirQueryListaItensConferidos(pAberturaItem: TParametro);
procedure AbrirQueryListaItensOriginal(pAberturaItem: TParametro);

// Bloquear - pSituacao = 'B'; Desbloquear - pSituacao = 'D'
procedure BloquearDesbloquearPedido(pSituacao: string);

// Pedido
procedure AbrirQueryListaPedido(pAbertura: TParametro);
procedure EstornaPedido(Venda, Vendedor : Integer; pTransacao: TFDTransaction);
function RetornaQueryPesquisaPedido : TFDQuery;
procedure FecharQueryPesquisaPedido;

//Recepção Pedidos
function SequencialPedidoItens(pVendedor, pPedido: Integer): Integer;
procedure AbrirQueryListaPedidoItens(pAbertura: TParametro);
procedure AbrirQueryProdutoPedidoItens(pAberturaItem: TParametro);
procedure FecharQueryListaPedidoItens;
function VerificaExistenciaProduto(pPedido, pProduto, pVendedor: Integer): Boolean;
procedure CalcularValorPedidoItem(Acao: string);
procedure CalcularValorPedidoRecepcao(Acao: string);

//Impressão
procedure AbrirQueryImpressaoPedidoMestre(pAbertura : TParametro);
procedure AbrirQueryImpressaoPedidoDetalhe(pAbertura : TParametro);
procedure FecharQueryImpressaoPedidoMestre;
procedure FecharQueryImpressaoPedidoDetalhe;
procedure ImprimePedidoTablet(pAbertura : TParametro);
procedure ImprimePedidoFast();

procedure AbrirQueryImpressaoPedidoMestreFast(pPedido, pVendedor: Integer);
procedure AbrirQueryImpressaoPedidoDetalheFast(pPedido, pVendedor: Integer);
procedure AbrirQueryImpressaoPedidoFinanceiroFast(pPedido: Integer);
procedure FecharQueryImpressaoPedidoMestreFast;
procedure FecharQueryImpressaoPedidoDetalheFast;
procedure FecharQueryImpressaoPedidoFinanceiroFast;

//Localização geográfica do pedido
function AtualizarLocalizacaoPedido(pIdRecepcao, pIdVendedor: Integer; pTransacao: TFDTransaction): Integer;
function ConsultaEnderecoAPIGoogle(pLatitude, pLongitude : string) : string;

//Relatório
procedure AbrirQueryRelGeolocalizacaoPedido(pDataInicial, pDataFinal: TDate; pStatus, pTipoData, pVendedor, pCliente, pQuebra: string);
procedure FecharQueryRelGeolocalizacaoPedido;

//Conferencia
procedure AbrirQueryListaConferencia();
procedure FecharQueryListaConferencia();

procedure ReajustaDescontoAcrescimo();

//Configuraçãoes padrão do pedido de venda
procedure AbrirQueryRecConf();
procedure FecharQueryRecConf();
procedure IniciarCadastroRecConf();
procedure FinalizarCadastroRecConf(Botao: string);

procedure RecalcularPedidoVenda();

var
  // Querys para Lançar a Auditoria
  QryAnterior, QryNovo: TFDQuery;
  QryRecepcaoItemAnterior, QryRecepcaoItemNovo: TFDQuery;
  vAcaoManutencao: string;
  vHint : THintWindow;

implementation

uses UClassUnidadeMedida, UDMProduto, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryConf();
begin
  DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIG.Close;
  DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIG.ParamByName('pvc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIG.Open;
end;

procedure FecharQueryConf();
begin
  DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIG.Close;
end;

procedure AbrirQuerySelPedidos(pVendedor, pCliente: Integer; pDataInicial, pDataFinal: TDate);
var
  vSqlPadrao: string;
begin
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO);
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Clear;
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add(vSqlPadrao);
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add(' where                                                                                        ');
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add('    (                                                                                         ');
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add('       (tb_recepcao_pedido.recp_empresa = :recp_empresa)                                      ');
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add('      and                                                                                     ');
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add('       ((tb_recepcao_pedido.recp_status = ''A'') or (tb_recepcao_pedido.recp_status = ''B'')) ');

  if (pCliente > 0)then
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_cliente = ' + IntToStr(pCliente) + ')');

  if (pVendedor > 0)then
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_vendedor = ' + IntToStr(pVendedor) + ')');

  if (pDataFinal > 0)then
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add('    )                                                                                       ');
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.SQL.Add(' order by tb_recepcao_pedido.recp_dt_lancamento desc                                        ');

  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Open();
end;

procedure FecharQuerySelPedidos();
begin
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Close;
end;

procedure ExportaRecepcaoPedido;
begin
  DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.DisableControls;
  try
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.First;
    while not(DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Eof) do
    begin
      if (DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_SELECIONADO.AsString = 'S') then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('EXPORTANDO PEDIDO Nº: ' + DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsString, 0);
        try
          UClassRecepcaoPedido.ExportarecepcaoMestre(DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_ID.AsInteger, DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger, DMRecepcaoPedido.fdtrnsRecepcaoPedido);
        finally
          FreeAndNil(vHint);
        end;
      end;
      DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Next;
    end;
  finally
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.EnableControls;
    DMRecepcaoPedido.fdqrySEL_RECEPCAO_PEDIDO.Refresh;
  end;

end;

procedure ExportaRecepcaoMestre(pIDPedido, pIdVendedor: integer; pTransacao: TFDTransaction; pSeparacao: string = 'N');
var
  qryRecepcao : TFDQuery;
  pAbertura : TParametro;
  objNaturezaOperacao : TNaturezaOperacao;
  objVendedor : TVendedor;
  objCliente : TCliente;
  objFormaPagto: TFormaPagto;
begin
  try
    qryRecepcao := TFDQuery.Create(nil);
    qryRecepcao.Connection := dmbase.fdconBase;
    qryRecepcao.Transaction := pTransacao;

    {Seleção dos campos da RECEPÇÃO DOS PEDIDOS.}
    with qryRecepcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                                    ');
      SQL.Add('    tb_recepcao_pedido.recp_empresa,                      ');
      SQL.Add('    tb_recepcao_pedido.recp_id,                           ');
      SQL.Add('    tb_recepcao_pedido.recp_cliente,                      ');
      SQL.Add('    tb_recepcao_pedido.recp_desconto,                     ');
      SQL.Add('    tb_recepcao_pedido.recp_acrescimo,                    ');
      SQL.Add('    tb_recepcao_pedido.recp_status,                       ');
      SQL.Add('    tb_recepcao_pedido.recp_total_venda,                  ');
      SQL.Add('    tb_recepcao_pedido.recp_sub_total,                    ');
      SQL.Add('    tb_recepcao_pedido.recp_volume,                       ');
      SQL.Add('    tb_recepcao_pedido.recp_dt_emissao,                   ');
      SQL.Add('    tb_recepcao_pedido.recp_dt_entrega,                   ');
      SQL.Add('    tb_recepcao_pedido.recp_dt_lancamento,                ');
      SQL.Add('    tb_recepcao_pedido.recp_ajuste,                       ');
      SQL.Add('    tb_recepcao_pedido.recp_vendedor,                     ');
      SQL.Add('    tb_recepcao_pedido.recp_impresso,                     ');
      SQL.Add('    tb_recepcao_pedido.recp_forma_pagto,                  ');
      SQL.Add('    tb_recepcao_pedido.recp_desconto_perc,                ');
      SQL.Add('    tb_recepcao_pedido.recp_venda_especial,               ');
      SQL.Add('    tb_recepcao_pedido.recp_observacao,                   ');
      SQL.Add('    tb_recepcao_pedido.recp_mensagem_bloqueio,            ');
      SQL.Add('    tb_recepcao_pedido.recp_limite_total,                 ');
      SQL.Add('    tb_recepcao_pedido.recp_limite_usado,                 ');
      SQL.Add('    tb_recepcao_pedido.recp_limite_disponivel,            ');
      SQL.Add('    tb_recepcao_pedido.recp_usuario_desbloqueio,          ');
      SQL.Add('    tb_recepcao_pedido.recp_dt_desbloqueio,               ');
      SQL.Add('    tb_recepcao_pedido.recp_usuario_impressao,            ');
      SQL.Add('    tb_recepcao_pedido.recp_dt_impressao,                 ');
      SQL.Add('    tb_recepcao_pedido.recp_natureza_operacao,            ');
//      SQL.Add('    tb_recepcao_pedido.recp_saldo_flex,                   ');
      SQL.Add('    tb_recepcao_pedido.recp_tabela_preco                  ');
      SQL.Add('from tb_recepcao_pedido                                   ');
      SQL.Add('where                                                     ');
      SQL.Add('   (                                                      ');
      SQL.Add('      (tb_recepcao_pedido.recp_empresa = :recp_empresa)   ');
      SQL.Add('and                                                       ');
      SQL.Add('      (tb_recepcao_pedido.recp_id = :recp_id)             ');
      SQL.Add('and                                                       ');
      SQL.Add('      (tb_recepcao_pedido.recp_vendedor = :recp_vendedor) ');
      SQL.Add('   )                                                      ');
      ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      ParamByName('recp_id').AsInteger := pIDPedido;
      ParamByName('recp_vendedor').AsInteger := pIdVendedor;
      Open();
    end;

    objNaturezaOperacao := RetornarDadosNatOp(qryRecepcao.FieldByName('recp_natureza_operacao').Asinteger);
    objVendedor := RetornarDadosVendedor(qryRecepcao.FieldByName('recp_vendedor').AsInteger);
    objCliente := RetornarDadosCliente(qryRecepcao.FieldByName('recp_cliente').AsInteger);

    // Alimentar os parâmetros de abertura aqui.
    pAbertura.pInteger01 := 0;
    pAbertura.pString01 := 'N';
    UClassPedidoVenda.IniciarCadastro('I', pAbertura);

    try
      {Preenchendo os campos da capa do pedido que não foram prenchidos no Inciar Cadastro.}
      with DMPedidoVenda do
      begin
        if (qryRecepcao.FieldByName('recp_cliente').AsInteger > 0) then
          fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger           := qryRecepcao.FieldByName('recp_cliente').AsInteger;

        if (qryRecepcao.FieldByName('recp_tabela_preco').AsInteger > 0) then
          fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger           := qryRecepcao.FieldByName('recp_tabela_preco').AsInteger;

        if (qryRecepcao.FieldByName('recp_vendedor').AsInteger > 0) then
          fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger          := qryRecepcao.FieldByName('recp_vendedor').AsInteger;

        fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO.AsString           := qryRecepcao.FieldByName('recp_observacao').AsString;
        fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime         := qryRecepcao.FieldByName('recp_dt_emissao').AsDateTime;
        if (qryRecepcao.FieldByName('recp_dt_entrega').AsDateTime > 0) then
          fdqryTB_PEDIDO_VENDAPEV_DT_ENTREGA.AsDateTime         := qryRecepcao.FieldByName('recp_dt_entrega').AsDateTime
        else
          fdqryTB_PEDIDO_VENDAPEV_DT_ENTREGA.Clear;
        if (qryRecepcao.FieldByName('recp_forma_pagto').Asinteger > 0) then
        begin
          fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger   := qryRecepcao.FieldByName('recp_forma_pagto').Asinteger;
          objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
          try
            if (objFormaPagto.FpgAjuste > -1) then
              fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := objFormaPagto.FpgAjuste;

            if (objFormaPagto.FpgAplicarDespesa = 'S') and (qryRecepcao.FieldByName('recp_total_venda').AsCurrency <= objFormaPagto.FpgValorPedidoDespesa) then
              fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency := objFormaPagto.FpgValorDespesa;

          finally
            FreeAndNil(objFormaPagto);
          end;
        end;
        fdqryTB_PEDIDO_VENDAPEV_COD_PED_VENDEDOR.AsInteger    := qryRecepcao.FieldByName('recp_id').AsInteger;
        fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO.AsCurrency     := objCliente.CliLimiteCredito; //qryRecepcao.FieldByName('recp_limite_total').AsCurrency;
        fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency  := objCliente.CliLimiteDisponivel; //qryRecepcao.FieldByName('recp_limite_disponivel').AsCurrency;

        if (qryRecepcao.FieldByName('recp_id').AsInteger > 0) then
          fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO.AsInteger   := qryRecepcao.FieldByName('recp_id').AsInteger;

        if (qryRecepcao.FieldByName('recp_natureza_operacao').AsInteger > 0) then
          fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger := qryRecepcao.FieldByName('recp_natureza_operacao').AsInteger;

        fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger       := qryRecepcao.FieldByName('recp_id').AsInteger;

        if (objNaturezaOperacao.NopGeraFinanceiro = 'S') then
          fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency := objVendedor.VdrComissao
        else
          fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency := 0;

//        fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsCurrency := qryRecepcao.FieldByName('recp_saldo_flex').AsCurrency;

        fdqryTB_PEDIDO_VENDA.Post;
        fdqryTB_PEDIDO_VENDA.Edit;
      end;
    except
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Delete;
    end;

    //Exportar os detalhes do pedido.
    ExportaRecepcaoDetalhe(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                           pIDPedido,
                           pIdVendedor,
                           DMRecepcaoPedido.fdtrnsRecepcaoPedido,
                           pSeparacao);

    {Para garantir que o pedido será calculado corretamente}
    pAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    UClassPedidoVenda.AbrirQueryListaItens(pAbertura);

    {Finalizando a inclusão do pedido de venda.}
    UClassPedidoVenda.FinalizarCadastro('CON', 'I');

    {Atualiza status do pedido na recepção exportado.}
    AtualizaStatusRecepcaoPedido(pIDPedido, pIdVendedor, DMRecepcaoPedido.fdtrnsRecepcaoPedido);

    if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
      DMRecepcaoPedido.fdtrnsRecepcaoPedido.Commit;

  finally
    FreeAndNil(qryRecepcao);
    FreeAndNil(objNaturezaOperacao);
    FreeAndNil(objVendedor);
    FreeAndNil(objCliente);
  end;
end;

function ExportaRecepcaoDetalhe(pIDPedidoVenda, pIDRecepcaoPedido, pIdVendedor : integer; pTransacao : TFDTransaction; pSeparado: string) : Boolean;
var
  qryRecepcaoDetalhe : TFDQuery;
  objProduto : TProduto;
  objPrdUnidade : TProdutoUnidade;
  pAbertura : TParametro;
  vQuantidadePedido: Currency;
begin
  qryRecepcaoDetalhe := TFDQuery.Create(nil);
  qryRecepcaoDetalhe.Connection := dmbase.fdconBase;
  qryRecepcaoDetalhe.Transaction := pTransacao;

  try
    {Seleção dos campos da RECEPÇÃO DOS ITENS PEDIDOS.}
    with qryRecepcaoDetalhe do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                                                       ');
      SQL.Add('    tb_recepcao_pedido_item.repi_empresa,                                    ');
      SQL.Add('    tb_recepcao_pedido_item.repi_recepcao_pedido,                            ');
      SQL.Add('    tb_recepcao_pedido_item.repi_sequencia,                                  ');
      SQL.Add('    tb_recepcao_pedido_item.repi_produto,                                    ');
      SQL.Add('    tb_recepcao_pedido_item.repi_quantidade,                                 ');
      SQL.Add('    tb_recepcao_pedido_item.repi_valor_unitario,                             ');
      SQL.Add('    tb_recepcao_pedido_item.repi_valor_desconto,                             ');
      SQL.Add('    tb_recepcao_pedido_item.repi_valor_acrescimo,                            ');
      SQL.Add('    tb_recepcao_pedido_item.repi_sub_total,                                  ');
      SQL.Add('    tb_recepcao_pedido_item.repi_valor_total,                                ');
      SQL.Add('    tb_recepcao_pedido_item.repi_vendedor,                                   ');
      SQL.Add('    tb_recepcao_pedido_item.repi_status,                                     ');
      SQL.Add('    tb_recepcao_pedido_item.repi_qtde_vendida,                               ');
//      SQL.Add('    tb_recepcao_pedido_item.repi_preco_cadastro,                             ');
//      SQL.Add('    tb_recepcao_pedido_item.repi_desconto_flex,                              ');
//      SQL.Add('    tb_recepcao_pedido_item.repi_acrescimo_flex,                             ');
//      SQL.Add('    tb_recepcao_pedido_item.repi_saldo_flex,                                 ');
      SQL.Add('    tb_recepcao_pedido_item.repi_un_venda                                    ');
//      SQL.Add('    tb_recepcao_pedido_item.repi_desconto_forma_pag,                         ');
//      SQL.Add('    tb_recepcao_pedido_item.repi_acrescimo_forma_pag                         ');
      SQL.Add('from tb_recepcao_pedido_item                                                 ');
      SQL.Add('where                                                                        ');
      SQL.Add('   (                                                                         ');
      SQL.Add('      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)                 ');
      SQL.Add('   and                                                                       ');
      SQL.Add('      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_recepcao_pedido) ');
      SQL.Add('   and                                                                       ');
      SQL.Add('      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)               ');
      SQL.Add('   )                                                                         ');
      ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      ParamByName('repi_recepcao_pedido').AsInteger := pIDRecepcaoPedido;
      ParamByName('repi_vendedor').AsInteger := pIdVendedor;
      Open();
    end;

    qryRecepcaoDetalhe.First;

    while not qryRecepcaoDetalhe.Eof do
    begin
      {Inserindo a capa da Recepção de Pedidos na Pedido de Venda}

      if (pSeparado = 'S') then
      begin
        if not(qryRecepcaoDetalhe.FieldByName('repi_qtde_vendida').AsCurrency > 0) then
        begin
          qryRecepcaoDetalhe.Next;
          Continue;
        end;
      end;

      pAbertura.pInteger01 := pIDPedidoVenda;
      UClassPedidoVenda.IniciarCadastroItem('I', pAbertura);
      with DMPedidoVenda do
      begin
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_EMPRESA.AsInteger         := tglobal.GetInstance.EmpId;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger         := qryRecepcaoDetalhe.FieldByName('repi_produto').AsInteger;
//        fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_preco_cadastro').AsCurrency;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_valor_unitario').AsCurrency;

        fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString    := 'V';
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString   := 'V';

        //Se tiver desconto no item, não vai deixar recalcular
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_DESC.AsString := 'S';
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_ACRE.AsString := 'S';

        if (qryRecepcaoDetalhe.FieldByName('repi_valor_desconto').AsCurrency > 0) then
          fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_DESC.AsString := 'N';

        if (qryRecepcaoDetalhe.FieldByName('repi_valor_acrescimo').AsCurrency > 0) then
          fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_ACRE.AsString := 'N';

//        if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
//        begin
//          fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency  := qryRecepcaoDetalhe.FieldByName('repi_valor_desconto').AsCurrency
//                                                                * qryRecepcaoDetalhe.FieldByName('repi_quantidade').AsCurrency;
//
//          fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_valor_acrescimo').AsCurrency
//                                                                * qryRecepcaoDetalhe.FieldByName('repi_quantidade').AsCurrency;
//
//          fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO_FORMA_PAG.AsCurrency  := qryRecepcaoDetalhe.FieldByName('repi_desconto_forma_pag').AsCurrency;
//          fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO_FORMA_PAG.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_acrescimo_forma_pag').AsCurrency;
//        end
//        else
//        begin

          if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
          begin
            if (qryRecepcaoDetalhe.FieldByName('repi_valor_desconto').AsCurrency > 0) then
              fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency  := qryRecepcaoDetalhe.FieldByName('repi_valor_unitario').AsCurrency -
                                                                    qryRecepcaoDetalhe.FieldByName('repi_valor_desconto').AsCurrency;

            if (qryRecepcaoDetalhe.FieldByName('repi_valor_acrescimo').AsCurrency > 0) then
              fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_valor_unitario').AsCurrency +
                                                                    qryRecepcaoDetalhe.FieldByName('repi_valor_acrescimo').AsCurrency;
          end
          else
          begin
            fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency  := qryRecepcaoDetalhe.FieldByName('repi_valor_desconto').AsCurrency;
            fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_valor_acrescimo').AsCurrency;
          end;

//          fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO_FORMA_PAG.AsCurrency  := qryRecepcaoDetalhe.FieldByName('repi_desconto_forma_pag').AsCurrency;
//          fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO_FORMA_PAG.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_acrescimo_forma_pag').AsCurrency;
//        end;

        fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency  := qryRecepcaoDetalhe.FieldByName('repi_quantidade').AsCurrency;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency   := qryRecepcaoDetalhe.FieldByName('repi_sub_total').AsCurrency;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_valor_total').AsCurrency;

//        //item.valorTotal = ((produto.preco - valorDesconto + valorAcrescimo) * quantidade);
//        fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_sub_total').AsCurrency
//                                                                - qryRecepcaoDetalhe.FieldByName('repi_valor_desconto').AsCurrency
//                                                                + qryRecepcaoDetalhe.FieldByName('repi_valor_acrescimo').AsCurrency;

        if (pSeparado = 'S') then
          fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_qtde_vendida').AsCurrency;

        objProduto := UClassProduto.RetornarDadosProduto(qryRecepcaoDetalhe.FieldByName('repi_produto').AsInteger);
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := objProduto.PrdDescricao;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := objProduto.PrdAplicaDesconto;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency    := objProduto.PrdPesoBruto;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency  := objProduto.PrdPesoLiquido;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency      := objProduto.PrdMetragemCubica;
        fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString        := qryRecepcaoDetalhe.FieldByName('repi_un_venda').AsString;

        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency > 0) and (objProduto.PrdPercentualComissao > 0) and (objProduto.PrdCalculaComissao = 'S') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := objProduto.PrdPercentualComissao;

        if (objProduto.PrdCalculaComissao = 'N') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := 0;

        objPrdUnidade := UClassProduto.RetornarDadosProdutoUnidade(qryRecepcaoDetalhe.FieldByName('repi_produto').AsInteger, qryRecepcaoDetalhe.FieldByName('repi_un_venda').AsString);
        if (objPrdUnidade.PrduProduto > 0) then
        begin
          fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat := objPrdUnidade.PrduQuantidade;
          fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString := objPrdUnidade.PrduFatorConversao;
        end;

        //Saldo Flex
//        fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_saldo_flex').AsCurrency;
//        fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX.AsCurrency := qryRecepcaoDetalhe.FieldByName('repi_saldo_flex').AsCurrency;
      end;

//      if (pSeparado = 'S') then
//        UClassPedidoVenda.CalcularValorPedidoItemExportacaoRecepcao('I');

      UClassPedidoVenda.FinalizarCadastroItem('CON', 'I', 'M');
      //Próximo pedido na recepção detalhe.
      qryRecepcaoDetalhe.Next;
    end;
  finally
    FreeAndNil(qryRecepcaoDetalhe);
    FreeAndNil(objProduto);
    FreeAndNil(objPrdUnidade);
  end;
end;

function AtualizaStatusRecepcaoPedido(pIdRecepcao, pIdVendedor : integer; pTransacao : TFDTransaction) : Boolean;
var
   qryAtualizaMestre : TFDQuery;

   function AtualizaStatusDetalhe(pIdRecepcao, pIdVendedor : integer) : Boolean;
   var
   qryAtualizaDetalhe : TFDQuery;
   begin
     qryAtualizaDetalhe := TFDQuery.Create(nil);
     qryAtualizaDetalhe.Connection := DMbase.fdconBase;
     qryAtualizaDetalhe.Transaction := pTransacao;
     Result := False;
     try
       try
         with qryAtualizaDetalhe do
         begin
           Close;
           SQL.Clear;
           SQL.Add('update TB_RECEPCAO_PEDIDO_ITEM set REPI_STATUS = :REPI_STATUS where (REPI_EMPRESA = :REPI_EMPRESA) ');
           SQL.Add('       and (REPI_RECEPCAO_PEDIDO = :REPI_RECEPCAO_PEDIDO) and (REPI_VENDEDOR = :REPI_VENDEDOR)');
           ParamByName('REPI_EMPRESA').AsInteger  := TGLOBAL.GetInstance.EmpId;
           ParamByName('REPI_RECEPCAO_PEDIDO').AsInteger  := pIdRecepcao;
           ParamByName('REPI_VENDEDOR').AsInteger  := pIdVendedor;
           ParamByName('REPI_STATUS').AsString := 'T';
           ExecSQL;
         end;
         Result := True;
       except
         Result := False;
       end;
     finally
       qryAtualizaDetalhe.Destroy;
     end;
   end;

begin
  qryAtualizaMestre := TFDQuery.Create(nil);
  qryAtualizaMestre.Connection := DMBase.fdconBase;
  qryAtualizaMestre.Transaction := pTransacao;
  Result := False;
  try
    try
      with qryAtualizaMestre do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update TB_RECEPCAO_PEDIDO set RECP_STATUS = :RECP_STATUS where (RECP_EMPRESA = :RECP_EMPRESA) and (RECP_ID = :RECP_ID)');
        SQL.Add('       and (RECP_VENDEDOR = :RECP_VENDEDOR)');
        ParamByName('RECP_EMPRESA').AsInteger := tglobal.GetInstance.EmpId;
        ParamByName('RECP_ID').AsInteger  := pIdRecepcao;
        ParamByName('RECP_VENDEDOR').AsInteger  := pIdVendedor;
        ParamByName('RECP_STATUS').AsString := 'T';
        ExecSQL;
      end;
      Result := True;
      if (Result = True) then
        AtualizaStatusDetalhe(pIdRecepcao, pIdVendedor)
      else
        Result := False;
    except
      Result := False;
    end;
  finally
    qryAtualizaMestre.Destroy;
  end;
end;

procedure AlterarSelecaoPedidos(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Active) then
    Exit;
  registro := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.GetBookmark;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.DisableControls;
  try
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.First;
    while not(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Eof) do
    begin
      if (pValor = 'S') and (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO.AsString <> 'S') then
      begin
        ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
        ParametroAbertura.pInteger02 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger;
        if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'A') then
        begin
          UClassRecepcaoPedido.IniciarCadastro('A', ParametroAbertura);
          try
            UClassRecepcaoPedido.VerificarBloqueio;
            DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Edit;
            DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO.AsString := pValor;
          finally
            UClassRecepcaoPedido.FinalizarCadastro('CON', 'A');
          end;
        end
        else
        begin
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Edit;
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO.AsString := pValor;
        end;
      end
      else
      begin
        if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO.AsString <> pValor)then
        begin
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Edit;
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO.AsString := pValor;
        end;
      end;
      if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.State in [dsEdit]) then
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Post;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Next;
    end;
  finally
    if (registro <> nil) and (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.RecordCount > 0) then
    begin
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.GotoBookmark(registro);
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.FreeBookmark(registro);
    end;
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.EnableControls;
  end;
end;

function RetornaQueryPesquisaPedido : TFDQuery;
begin
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO.ParamByName('recp_vendedor').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger;;
  Result := DMRecepcaoPedido.fdqryPESQUISA_PEDIDO;
end;

procedure FecharQueryPesquisaPedido;
begin
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO.Close;
end;

procedure AbrirQueryListaPedido(pAbertura: TParametro);
var
  vSqlPadrao: string;
begin
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO);
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Clear;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(vSqlPadrao);
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' where                                                                                        ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add('    (                                                                                         ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add('       (tb_recepcao_pedido.recp_empresa = :recp_empresa)                                      ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add('      and                                                                                     ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add('       ((tb_recepcao_pedido.recp_status = ''A'') or (tb_recepcao_pedido.recp_status = ''B'')) ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_id = ' + IntToStr(pAbertura.pInteger02) + ')                    ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_vendedor = ' + IntToStr(pAbertura.pInteger01) + ')              ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add('    )                                                                                         ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' order by tb_recepcao_pedido.recp_dt_lancamento desc                                          ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Open();
end;

procedure AbrirQueryLista();
begin
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Close();
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Open();
end;

procedure FecharQueryLista();
begin
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Close;
end;

procedure FiltrarQueryConsultaItemPedido(pCampo, pValor: String);
var
  SqlPadrao: String;
begin
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.Filtered := False;
  if pValor <> EmptyStr then
  begin
    DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.Filter :=  pCampo + ' like ' + QuotedStr(Trim('%'+pValor+ '%'));
    DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.Filtered := True;
  end;
end;

// Bloquear - pSituacao = 'B'; Desbloquear - pSituacao = 'D'
procedure BloquearDesbloquearPedido(pSituacao: string);
begin
 if (pSituacao = 'B') then
   DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString := 'B'
 else
 if (pSituacao = 'D') then
 begin
   UCLassRecepcaoPedido.AtualizaStatusPedido(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                             DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger,
                                             DMRecepcaoPedido.fdtrnsRecepcaoPedido);
   DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_DESBLOQUEIO.AsInteger := TGlobal.GetInstance.UsuId;
   DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_DT_DESBLOQUEIO.AsDateTime := getNow;
   DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Post;
   DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Refresh;
   DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Edit;
 end;
end;

procedure FiltrarQuery(pStatus, pImpresso, pCodigo, pCliente, pVendedor: string; pDataInicial, pDataFinal: TDateTime);
var
  SqlPadrao: String;
begin
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO);
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Clear;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(SqlPadrao);
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' where (tb_recepcao_pedido.recp_empresa = :recp_empresa )');

  if (pStatus <> EmptyStr) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_status = ' + QuotedStr(pStatus) + ')' );

  if (pImpresso <> EmptyStr) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_impresso = ' + QuotedStr(pImpresso) + ')' );

  if (pCodigo <> EmptyStr) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_id = ' + pCodigo + ')' );

  if (pCliente <> EmptyStr) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_cliente = ' + pCliente + ')' );

  if (pVendedor <> EmptyStr) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_vendedor = ' + pVendedor + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' and (tb_recepcao_pedido.recp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.SQL.Add(' order by tb_recepcao_pedido.recp_dt_lancamento desc ');
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir todas Querys Lookups Necessárias
  UClassRecepcaoPedido.AbrirQueryLookups();
  // Abrir Query Lista Itens
  UClassRecepcaoPedido.AbrirQueryListaItens(pAbertura);

  if (pAbertura.pString01 = 'S') then
  begin
    // Abrir Query Lista Itens Original para conferencia
    UClassRecepcaoPedido.AbrirQueryListaItensOriginal(pAbertura);
    // Abrir Query Lista Itens conferidas
    UClassRecepcaoPedido.AbrirQueryListaItensConferidos(pAbertura);
  end;

  // Abrir Query para manutenção da Pedido
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Close;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.ParamByName('recp_vendedor').AsInteger := pAbertura.pInteger01;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.ParamByName('recp_id').AsInteger := pAbertura.pInteger02;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Open;
end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup com Cliente
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query para Lookup com Vendedor
  UClassVendedor.AbrirQueryPesquisa;
end;

procedure FecharQueryLookups();
begin
  UClassCliente.FecharQueryPesquisa;
  UClassVendedor.FecharQueryPesquisa;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMRecepcaoPedido.fdtrnsRecepcaoPedido.StartTransaction;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassRecepcaoPedido.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_RECEPCAO_PEDIDO');

    // 4 - Preecher os campos chave
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString := 'A';
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_DT_EMISSAO.AsDateTime := getDate;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_SUB_TOTAL.AsFloat := 0;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ACRESCIMO.AsFloat := 0;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_DESCONTO.AsFloat := 0;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_TOTAL_VENDA.AsFloat := 0;

    // 6 - Colocar o dataset em modo de edição
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Edit;
  end;
  if (Acao = 'A') or (Acao = 'S')  then
  begin
    // 1 - Abrir o dataset
    UClassRecepcaoPedido.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.SQL.Text;
    QryAnterior.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('recp_vendedor').AsInteger := pAbertura.pInteger01;
    QryAnterior.ParamByName('recp_id').AsInteger := pAbertura.pInteger02;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassRecepcaoPedido.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vId   := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsString + DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsString;
    vDesc := 'Vendedor: ' + DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsString + '-' + UClassVendedor.RetornarDadosVendedor(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger).VdrRSocialNome + ', Pedido: ' + DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsString;
    if (Acao = 'C')  then
    begin
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Edit;
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString := 'CN';
    end;
    if (Acao = 'A') or (Acao = 'I') or (Acao = 'S') then
    begin
      // Calcular totais
      UClassRecepcaoPedido.CalcularValorPedidoRecepcao(Acao);

      if Acao = 'S' then

    end;
     // Gravar Pedido
    if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.State in [dsEdit, dsInsert]) then
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Post;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO;
      UClassAuditoria.AuditarQuery('TB_RECEPCAO_PEDIDO',
                                   'CONFERENCIA PEDIDOS',
                                   vId,
                                   vDesc,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMRecepcaoPedido.fdtrnsRecepcaoPedido,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
      DMRecepcaoPedido.fdtrnsRecepcaoPedido.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    begin
      if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.State in [dsEdit]) then
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Cancel;
      if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
        DMRecepcaoPedido.fdtrnsRecepcaoPedido.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassRecepcaoPedido.FecharQueryListaItens;
  // Fechar Query Manutenção Nota Fiscal
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Close;
  // Fechar Query Lookup
  UClassRecepcaoPedido.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure VerificarBloqueio();
var
  vCliente: TCliente;
  vMensagem: TStringList;
begin
  if not(DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO.AsString = 'S') then
    exit;
  // Se algum usuário já desbloqueou o pedido ou pedido cancelado então não verifica bloqueio
  if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'C') or (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_DESBLOQUEIO.AsInteger > 0) then
    Exit;

  vMensagem := TStringList.Create;
  vMensagem.Clear;

  vCliente := UClassCliente.RetornarDadosCliente(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE.AsInteger);
  try
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Edit;
    // Alimentar valores financeiros do cliente
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_TOTAL.AsCurrency      := vCliente.CliLimiteCredito;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_DISPONIVEL.AsCurrency := vCliente.CliLimiteDisponivel;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_USADO.AsCurrency      := vCliente.CliLimiteCredito - vCliente.CliLimiteDisponivel;
    // Monta mensagem de bloqueio
    vMensagem := UClassCliente.MensagemAlertaFinanceiro(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE.AsInteger);

    if (vCliente.CliAlterarFormaPagto = 'N') and (vCliente.CliFormaPagtoTablet <> DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_FORMA_PAGTO.AsInteger) then
      vMensagem.Add('FORMA DE PAGAMENTO NÃO AUTORIZADA PARA O CLIENTE');
  finally
    FreeAndNil(vCliente);
  end;

  // Se ouvi mensagem de bloqueio então bloqueia o pedido
  if (vMensagem.Text <> EmptyStr) then
  begin
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_MENSAGEM_BLOQUEIO.AsString := vMensagem.Text;
    if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_MENSAGEM_BLOQUEIO.AsString <> EmptyStr) then
      UClassRecepcaoPedido.BloquearDesbloquearPedido('B');
  end;
  // Grava e coloca novamente query em edição
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Post;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Refresh;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Edit;
end;

function ConsultarStatusRecepcaoPedido(pVendedor, pVenda: Integer): string;
var
  QueryConsultPedido: TFDQuery;
begin
  QueryConsultPedido := TFDQuery.Create(nil);
  try
    QueryConsultPedido.Connection := DMBase.fdconBase;
    QueryConsultPedido.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
    QueryConsultPedido.Close;
    QueryConsultPedido.SQL.Clear;
    QueryConsultPedido.SQL.Add(' select                                                                               ');
    QueryConsultPedido.SQL.Add('     coalesce (tb_recepcao_pedido.recp_status, '''') as recp_status                    ');
    QueryConsultPedido.SQL.Add(' from tb_recepcao_pedido                                                              ');
    QueryConsultPedido.SQL.Add(' where                                                                                ');
    QueryConsultPedido.SQL.Add('       (tb_recepcao_pedido.recp_empresa = :recp_empresa)                              ');
    QueryConsultPedido.SQL.Add('    and                                                                               ');
    QueryConsultPedido.SQL.Add('       (tb_recepcao_pedido.recp_vendedor = :recp_vendedor)                            ');
    QueryConsultPedido.SQL.Add('    and                                                                               ');
    QueryConsultPedido.SQL.Add('       (tb_recepcao_pedido.recp_id = :recp_id)                                        ');

    QueryConsultPedido.ParamByName('recp_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    QueryConsultPedido.ParamByName('recp_vendedor').AsInteger := pVendedor;
    QueryConsultPedido.ParamByName('recp_id').AsInteger := pVenda;
    QueryConsultPedido.Open();
    Result := QueryConsultPedido.FieldByName('recp_status').AsString;
  finally
    FreeAndNil(QueryConsultPedido);
  end;
end;

procedure DesmarcarTodosPedidos();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEPCAO_PEDIDO                  ');
    Query.SQL.Add(' set RECP_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (RECP_EMPRESA = :RECP_EMPRESA) and   ');
    Query.SQL.Add('       ((RECP_SELECIONADO = ''S'') or (RECP_SELECIONADO IS NULL)) ');

    Query.ParamByName('RECP_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Close();
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.ParamByName('repi_vendedor').AsInteger := pAberturaItem.pInteger01;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.ParamByName('repi_recepcao_pedido').AsInteger := pAberturaItem.pInteger02;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Open();
end;

procedure AbrirQueryPesquisaItensPedido(pVendedor, pPedido: Integer);
begin
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.Close();
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.ParamByName('repi_vendedor').AsInteger := pVendedor;
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.ParamByName('repi_recepcao_pedido').AsInteger := pPedido;
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.Open();
end;

procedure AbrirQueryImpressaoPedidoMestre(pAbertura : TParametro);
begin
  AbrirQueryImpressaoPedidoDetalhe(pAbertura);
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Close;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.ParamByName('recp_vendedor').AsInteger := pAbertura.pInteger01;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.ParamByName('recp_id').AsInteger := pAbertura.pInteger02;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Open;
end;

procedure AbrirQueryImpressaoPedidoDetalhe(pAbertura : TParametro);
begin
  if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
    DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.IndexFieldNames := 'PGRU_DESCRICAO; PRD_DESCRICAO'
  else
  if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
    DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.IndexFieldNames := 'REPI_SEQUENCIA'
  else
    DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.IndexFieldNames := 'PRD_DESCRICAO';
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Close;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.ParamByName('repi_vendedor').AsInteger := pAbertura.pInteger01;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.ParamByName('repi_recepcao_pedido').AsInteger := pAbertura.pInteger02;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Open;
end;

procedure FecharQueryImpressaoPedidoMestre;
begin
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Close;
end;

procedure FecharQueryImpressaoPedidoDetalhe;

begin
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Close;
end;

procedure FecharQueryPesquisaItensPedido;
begin
  DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEM.Close();
end;

procedure ImprimePedidoTablet(pAbertura : TParametro);
  procedure IncrementaLinha();
  begin
    if (DMRecepcaoPedido.Linha = 33) then
    begin
      DMRecepcaoPedido.Print_A4.Novapagina;
    end
    else
      DMRecepcaoPedido.Linha := DMRecepcaoPedido.Linha + 1;
  end;
begin
  AbrirQueryImpressaoPedidoMestre(pAbertura);
  try
    if not(DMRecepcaoPedido.Print_A4.EstaAberto) then
      DMRecepcaoPedido.Print_A4.Abrir
    else
      DMRecepcaoPedido.Print_A4.Novapagina;

    DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.First;
    while not (DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Eof) do
    begin
      with DMRecepcaoPedido.Print_A4 do
      begin
        Imp(DMRecepcaoPedido.Linha, 1, '|');
        Imp(DMRecepcaoPedido.Linha, 3, FormatFloat('0000000', DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_PRODUTO.AsInteger));
        Impf(DMRecepcaoPedido.Linha, 13, copy(DMRecepcaoPedido.fdqryImprime_Pedido_DetalhePRD_DESCRICAO.AsString, 1, 70), [comp20], 0);
        Imp(DMRecepcaoPedido.Linha, 57, copy(DMRecepcaoPedido.fdqryImprime_Pedido_DetalhePMAR_DESCRICAO.AsString, 1, 09)); // Descrição da marca do produto.
        ImpVal(DMRecepcaoPedido.Linha, 66, '##,##0.00', DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_QUANTIDADE.AsCurrency, []);
        ImpVal(DMRecepcaoPedido.Linha, 76, '#,##0.00', DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_VALOR_UNITARIO.AsCurrency, []);
        ImpVal(DMRecepcaoPedido.Linha, 86, '##,##0.00', DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_SUB_TOTAL.AsCurrency, []);
        Imp(DMRecepcaoPedido.Linha, 95, '|');
        IncrementaLinha();
      end;
      DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Next;
    end;
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '|---------------------------------------------------------------------------------------------|');
    IncrementaLinha();
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '| SUB TOTAL: ');
    DMRecepcaoPedido.Print_A4.ImpVal(DMRecepcaoPedido.Linha, 14, '###,##0.00', (DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_SUB_TOTAL.AsCurrency), []);
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 40, '  DESCONTO: ');
    DMRecepcaoPedido.Print_A4.ImpVal(DMRecepcaoPedido.Linha, 49, '###,##0.00', DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_DESCONTO.AsCurrency, []);
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 64, '  LIQUIDO: ');
    DMRecepcaoPedido.Print_A4.ImpVal(DMRecepcaoPedido.Linha, 78, '###,##0.00', DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_TOTAL_VENDA.AsCurrency, []);
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 95, '|');
    IncrementaLinha();
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '|---------------------------------------------------------------------------------------------|');
    IncrementaLinha();
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '| OBSERVACAO: ');
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 95, '|');
    IncrementaLinha();
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '| ' + Copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_OBSERVACAO.AsString, 01, 90));
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 95, '|');
    IncrementaLinha();
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '| ' + Copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_OBSERVACAO.AsString, 91, 180));
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 95, '|');
    IncrementaLinha();
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '| ' + Copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_OBSERVACAO.AsString, 181, 271));
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 95, '|');
    IncrementaLinha();
    DMRecepcaoPedido.Print_A4.Imp(DMRecepcaoPedido.Linha, 1, '+---------------------------------------------------------------------------------------------+');
    UClassRecepcaoPedido.AtualizaPedidoImpresso(DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_VENDEDOR.AsInteger, DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_ID.AsInteger, DMRecepcaoPedido.fdtrnsRecepcaoPedido);
  finally
    FecharQueryImpressaoPedidoMestre;
    FecharQueryImpressaoPedidoDetalhe;
  end;
end;

procedure FecharQueryListaItens();
begin
   DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    AbrirQueryProdutoPedidoItens(pAbertura);

    // 2 - Incluir o novo registro
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR.AsInteger := pAbertura.pInteger01;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO.AsInteger := pAbertura.pInteger02;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA.AsInteger := SequencialPedidoItens(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR.AsInteger, DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO.AsInteger);

    // 4 - Preecher os campos chave
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO.AsInteger := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR.AsInteger := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_STATUS.AsString := 'AB';
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO.AsCurrency := 0;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA.AsCurrency := 0;
  end;

  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdutoPedidoItens(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Edit;

    // Copiar Query para Auditar
    QryRecepcaoItemAnterior := TFDQuery.Create(nil);
    QryRecepcaoItemAnterior.Connection := DMBase.fdconBase;
    QryRecepcaoItemAnterior.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
    QryRecepcaoItemAnterior.Close;
    QryRecepcaoItemAnterior.SQL.Clear;
    QryRecepcaoItemAnterior.SQL.Text := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.SQL.Text;
    QryRecepcaoItemAnterior.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryRecepcaoItemAnterior.ParamByName('repi_vendedor').AsInteger := pAbertura.pInteger01;
    QryRecepcaoItemAnterior.ParamByName('repi_recepcao_pedido').AsInteger := pAbertura.pInteger02;
    QryRecepcaoItemAnterior.ParamByName('repi_sequencia').AsInteger := pAbertura.pInteger03;
    QryRecepcaoItemAnterior.Open();

  end;

  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdutoPedidoItens(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsString + DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsString;;
    vDescPedido := Copy('Item: ' + DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Calcular totais Bordero
      if (Acao <> 'V') then
        CalcularValorPedidoItem(Acao);
      if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.State in [dsEdit, dsInsert]) then
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryRecepcaoItemNovo := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM;
      UClassAuditoria.AuditarQuery('TB_RECEPCAO_PEDIDO', 'RECEPÇÃO PEDIDOS ITEM', vPedidoID, vDescPedido, Acao, getNow, QryRecepcaoItemAnterior, QryRecepcaoItemNovo, DMRecepcaoPedido.fdtrnsRecepcaoPedido, TGlobal.GetInstance.UsuId);
    end;
    if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
      DMRecepcaoPedido.fdtrnsRecepcaoPedido.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.State in [dsEdit, dsInsert]) then
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Cancel;
    if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
      DMRecepcaoPedido.fdtrnsRecepcaoPedido.Rollback;
  end;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Close;
end;

function RetornarItemPedido(Venda, Vendedor, Produto  : Integer) : TProdutoPedido;
var
  Query: TFDQuery;
  objProdutoItemPedido : TProdutoPedido;
begin
  begin
    objProdutoItemPedido := TProdutoPedido.Create;
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
      try
        Query.SQL.Clear;
        Query.SQL.Add(' select                                            ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_empresa,         ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_recepcao_pedido, ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_sequencia,       ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_produto,         ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_vendedor,        ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_quantidade,      ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_valor_unitario,  ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_valor_desconto,  ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_valor_acrescimo, ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_sub_total,       ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_valor_total,     ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_status,          ');
        Query.SQL.Add('     tb_recepcao_pedido_item.repi_qtde_vendida     ');
        Query.SQL.Add('from tb_recepcao_pedido_item                       ');
        Query.SQL.Add('where                                              ');
        Query.SQL.Add('    (                                              ');
        Query.SQL.Add('       (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)             ');
        Query.SQL.Add(' and                                                                      ');
        Query.SQL.Add('   (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_recepcao_pedido) ');
        Query.SQL.Add(' and                                                                      ');
        Query.SQL.Add('   (tb_recepcao_pedido_item.repi_produto = :repi_produto)                 ');
        Query.SQL.Add(' and                                                                      ');
        Query.SQL.Add('   (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)               ');
        Query.SQL.Add(' )                                                                        ');
        Query.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('repi_produto').AsInteger := Produto;
        Query.ParamByName('repi_vendedor').AsInteger := Vendedor;
        Query.ParamByName('repi_recepcao_pedido').AsInteger := Venda;
        Query.Open();

        if (Query.RecordCount > 0) then
        begin
          objProdutoItemPedido.PrdPProduto       :=   Query.FieldByName('repi_produto').AsInteger;
          objProdutoItemPedido.PrdPValorUnitario :=   Query.FieldByName('repi_valor_unitario').AsCurrency;
          objProdutoItemPedido.PrdPValorDesconto :=   Query.FieldByName('repi_valor_desconto').AsCurrency;
          objProdutoItemPedido.PrdPStatus        :=   Query.FieldByName('repi_status').AsString;
          objProdutoItemPedido.PrdPQtdVendida    :=   Query.FieldByName('repi_qtde_vendida').AsCurrency;
          objProdutoItemPedido.PrdPQtdPedida     :=   Query.FieldByName('repi_quantidade').AsCurrency;
        end
        else
        begin
          objProdutoItemPedido.PrdPProduto := 0;
        end;
        Query.Close;
      except
        on E : Exception do
        begin
          raise Exception.Create('Atenção! Não foi possível localizar o Produto');
        end;
      end;

    finally
      FreeAndNil(Query);
    end;
  end;
  Result := objProdutoItemPedido;
end;

procedure AtualizaConferenciaItem(Venda, Vendedor, Item_Venda: Integer; Qtd_Nova, Qtd_Pedida: Currency; Transacao: TFDTransaction; pQualAcao: string = 'N');
var
  Query: TFDQuery;
begin
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := Transacao;
      try
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('update TB_RECEPCAO_PEDIDO_ITEM                            ');
        Query.SQL.Add('       set REPI_STATUS = :REPI_STATUS,                    ');
        Query.SQL.Add('           REPI_QTDE_VENDIDA = :REPI_QTDE_VENDIDA         ');
        Query.SQL.Add(' where (REPI_EMPRESA = :REPI_EMPRESA) and                 ');
        Query.SQL.Add('       (REPI_VENDEDOR = :REPI_VENDEDOR) and               ');
        Query.SQL.Add('       (REPI_RECEPCAO_PEDIDO = :REPI_RECEPCAO_PEDIDO) and ');
        Query.SQL.Add('       (REPI_PRODUTO = :REPI_PRODUTO)                     ');
        Query.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('repi_produto').AsInteger := Item_Venda;
        Query.ParamByName('repi_vendedor').AsInteger := Vendedor;
        Query.ParamByName('repi_recepcao_pedido').AsInteger := Venda;

        if (Qtd_Nova = 0) then
        begin
          Query.ParamByName('repi_status').AsString := 'AB' //Item totalmente em aberto.
        end
        else
        if (Qtd_Pedida > Qtd_Nova) then
        begin
          Query.ParamByName('repi_status').AsString := 'PA'; //Item parcialmente atendido.
        end
        else
        if (Qtd_Pedida <= Qtd_Nova) then
        begin
          Query.ParamByName('repi_status').AsString := 'AT'; //Item totalmente atendido.
        end;

        Query.ParamByName('repi_qtde_vendida').AsCurrency := Qtd_Nova;

        Query.ExecSQL();
        Query.Close;

        UClassRecepcaoPedido.AtualizaStatusPedido(Venda, Vendedor, Transacao, pQualAcao);
      except
        on E : Exception do
        begin
          raise Exception.Create('Atenção! Não foi possível atualizar o Status de Conferência do Item.');
        end;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure AtualizaStatusPedido(Venda, Vendedor: integer; Transacao : TFDTransaction; pQualAcao: string = 'N');
var
  Query: TFDQuery;
  vStatus: string;
  function EncontrarStatusItem(pStatus: string): Integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := Transacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                                                                        ');
      Query.SQL.Add('     tb_recepcao_pedido_item.repi_sequencia                                    ');
      Query.SQL.Add(' from tb_recepcao_pedido_item                                                  ');
      Query.SQL.Add(' where                                                                         ');
      Query.SQL.Add('       (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)                  ');
      Query.SQL.Add('    and                                                                        ');
      Query.SQL.Add('       (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)                ');
      Query.SQL.Add('    and                                                                        ');
      Query.SQL.Add('       (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_recepcao_pedido)  ');
      Query.SQL.Add('    and                                                                        ');
      Query.SQL.Add('       (tb_recepcao_pedido_item.repi_status <> :Status)                    ');

      Query.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('repi_vendedor').AsInteger := Vendedor;
      Query.ParamByName('repi_recepcao_pedido').AsInteger := Venda;
      Query.ParamByName('status').AsString := pStatus;
      Query.Open();
      Result := Query.RecordCount;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  begin
    vStatus := EmptyStr;
    Query := TFDQuery.Create(nil);
    try

      if (EncontrarStatusItem('AB') = 0) then
        vStatus := 'A'
      else
      if (EncontrarStatusItem('AT') = 0) then
        vStatus := 'T'
      else
      if (vStatus = EmptyStr) then
      begin
        vStatus := 'P';
      end;

      //EM CONFERENCIA
      if pQualAcao = 'S' then
        vStatus := 'S';

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := Transacao;
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add(' update TB_RECEPCAO_PEDIDO                  ');
      Query.SQL.Add(' set RECP_STATUS = :REcP_STATUS             ');
      Query.SQL.Add(' where (RECP_EMPRESA = :RECP_EMPRESA) and   ');
      Query.SQL.Add('       (RECP_VENDEDOR = :RECP_VENDEDOR) and ');
      Query.SQL.Add('       (RECP_ID = :RECP_ID)                 ');

      Query.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('recp_vendedor').AsInteger := Vendedor;
      Query.ParamByName('recp_id').AsInteger := Venda;
      Query.ParamByName('recp_status').AsString := vStatus;
      Query.ExecSQL;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure AtualizaPedidoImpresso(Vendedor, Venda: integer; pTransacao : TFDTransaction);
var
  Query: TFDQuery;
begin
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      try
        Query.SQL.Clear;
        Query.SQL.Add(' update tb_recepcao_pedido                   ');
        Query.SQL.Add(' set recp_impresso = :recp_impresso,         ');
        Query.SQL.Add('     recp_usuario_impressao = :recp_usuario_impressao,');
        Query.SQL.Add('     recp_dt_impressao = :recp_dt_impressao  ');
        Query.SQL.Add(' where (recp_empresa = :recp_empresa) and    ');
        Query.SQL.Add('       (recp_vendedor = :recp_vendedor) and  ');
        Query.SQL.Add('       (recp_id = :recp_id)                  ');
        Query.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('recp_vendedor').AsInteger := Vendedor;
        Query.ParamByName('recp_id').AsInteger := Venda;
        Query.ParamByName('recp_impresso').AsString := 'S';
        Query.ParamByName('recp_usuario_impressao').AsInteger := TGlobal.GetInstance.UsuId;
        Query.ParamByName('recp_dt_impressao').AsDateTime := getNow;

        Query.ExecSQL();
        Query.Close;
      except
        on E : Exception do
        begin
          raise Exception.Create('Atenção! Não foi possível alterar o pedido!');
        end;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure EstornaPedido(Venda, Vendedor : Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      try
        Query.SQL.Clear;
        Query.SQL.Add('update TB_RECEPCAO_PEDIDO_ITEM                            ');
        Query.SQL.Add('       set REPI_STATUS = :REPI_STATUS,                    ');
        Query.SQL.Add('           REPI_QTDE_VENDIDA = :REPI_QTDE_VENDIDA         ');
        Query.SQL.Add(' where (REPI_EMPRESA = :REPI_EMPRESA) and                 ');
        Query.SQL.Add('       (REPI_VENDEDOR = :REPI_VENDEDOR) and               ');
        Query.SQL.Add('       (REPI_RECEPCAO_PEDIDO = :REPI_RECEPCAO_PEDIDO)     ');
        Query.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('repi_vendedor').AsInteger := Vendedor;
        Query.ParamByName('repi_recepcao_pedido').AsInteger := Venda;
        Query.ParamByName('repi_status').AsString := 'AB';
        Query.ParamByName('repi_qtde_vendida').AsCurrency := 0;

        Query.ExecSQL();
        Query.Close;

        UClassRecepcaoPedido.AtualizaStatusPedido(Venda, Vendedor, pTransacao);
      except
        on E : Exception do
        begin
          raise Exception.Create('Atenção! Não foi possível estornar o pedido!');
        end;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

//Recepção de Pedidos
procedure AbrirQueryListaPedidoItens(pAbertura: TParametro);
begin
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.ParamByName('recp_vendedor').AsInteger := pAbertura.pInteger01;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.ParamByName('recp_id').AsInteger := pAbertura.pInteger02;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Open;
end;

procedure AbrirQueryProdutoPedidoItens(pAberturaItem: TParametro);
begin
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Close();
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.ParamByName('repi_vendedor').AsInteger := pAberturaItem.pInteger01;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.ParamByName('repi_recepcao_pedido').AsInteger := pAberturaItem.pInteger02;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.ParamByName('repi_sequencia').AsInteger := pAberturaItem.pInteger03;
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Open();
end;

procedure FecharQueryListaPedidoItens;
begin
  DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEM.Close;
  if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
    DMRecepcaoPedido.fdtrnsRecepcaoPedido.Commit;
end;

function SequencialPedidoItens(pVendedor, pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_recepcao_pedido_item.repi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_recepcao_pedido_item                                                   ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('  (tb_recepcao_pedido_item.repi_empresa = :repi_empresa) and                   ');
    Query.SQL.Add('  (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor) and          ');
    Query.SQL.Add('  (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_recepcao_pedido)       ');
    Query.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('repi_vendedor').AsInteger := pVendedor;
    Query.ParamByName('repi_recepcao_pedido').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function VerificaExistenciaProduto(pPedido, pProduto, pVendedor: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1 tb_recepcao_pedido_item.repi_produto                           ');
    Query.SQL.Add('from tb_recepcao_pedido_item                                                  ');
    Query.SQL.Add('where                                                                         ');
    Query.SQL.Add('       (tb_recepcao_pedido_item.repi_empresa =         :repi_empresa)         ');
    Query.SQL.Add('   and (tb_recepcao_pedido_item.repi_vendedor =        :repi_vendedor)        ');
    Query.SQL.Add('   and (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_recepcao_pedido) ');
    Query.SQL.Add('   and (tb_recepcao_pedido_item.repi_produto =         :repi_produto)         ');

    Query.ParamByName('repi_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('repi_vendedor').AsInteger := pVendedor;
    Query.ParamByName('repi_recepcao_pedido').AsInteger := pPedido;
    Query.ParamByName('repi_produto').AsInteger  := pProduto;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorPedidoItem(Acao: string);
var
  vFormaPagto: TFormaPagto;
  vVlrUnit: Currency;
begin
  vVlrUnit := 0;
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    //Busco a forma de pagamento e calculo o desconto unitário
    vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_FORMA_PAGTO.AsInteger);
    try
      if (vFormaPagto.FpgAcrecDesc = 'D') And (vFormaPagto.FpgValorAcresDesc > 0) then
      begin
        vVlrUnit := ((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsFloat * vFormaPagto.FpgValorAcresDesc) / 100);

        if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
        begin
          DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO.AsCurrency := vVlrUnit;
        end
        else
          DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO.AsCurrency := vVlrUnit;
      end;

      if (vFormaPagto.FpgAcrecDesc = 'A') And (vFormaPagto.FpgValorAcresDesc > 0) then
      begin
        vVlrUnit := ((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsFloat * vFormaPagto.FpgValorAcresDesc) / 100);
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO.AsCurrency := vVlrUnit;
      end;

      if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL.AsCurrency > 0) then
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsFloat := TGlobal.GetInstance.Arredondar((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL.AsFloat /
                                                                                                                    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat), 4);
      // Calcular SubTotal (Qtde * Unitário)
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat
                                                                                                              * DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsFloat), 4);
      // Calcular Total
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL.AsFloat
                                                                                                                + ((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO.AsFloat
                                                                                                                + 0)
                                                                                                                * DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat)
                                                                                                                - ((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO.AsFloat
                                                                                                                + 0)
                                                                                                                * DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat)), 4);

    finally
      FreeAndNil(vFormaPagto);
    end;
  end;
end;

procedure CalcularValorPedidoRecepcao(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'S')) then
  begin
    // Calcular Valor Pedido
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.OnCalcFields(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO);
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_SUB_TOTAL.AsCurrency := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDOFC_SUB_TOTAL.AsCurrency;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ACRESCIMO.AsCurrency := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ACRESCIMO.AsCurrency;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_DESCONTO.AsCurrency := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_DESCONTO.AsCurrency;
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_TOTAL_VENDA.AsCurrency := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_VENDA.AsCurrency;
  end;
end;

//Impressão Fast
procedure AbrirQueryImpressaoPedidoMestreFast(pPedido, pVendedor: Integer);
begin
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Close;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.ParamByName('recp_id').AsInteger := pPedido;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.ParamByName('recp_vendedor').AsInteger := pVendedor;
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Open;
end;

procedure AbrirQueryImpressaoPedidoDetalheFast(pPedido, pVendedor: Integer);
begin
  if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
    DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.IndexFieldNames := 'PGRU_DESCRICAO; PRD_DESCRICAO'
  else
  if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
    DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.IndexFieldNames := 'REPI_SEQUENCIA'
  else
    DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.IndexFieldNames := 'PRD_DESCRICAO';

  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Close;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.ParamByName('repi_recepcao_pedido').AsInteger := pPedido;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.ParamByName('repi_vendedor').AsInteger := pVendedor;
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Open;
end;

procedure AbrirQueryImpressaoPedidoFinanceiroFast(pPedido: Integer);
begin
  DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.Close;
  DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.ParamByName('id_origem').AsInteger := pPedido;
  DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.Open;
end;

procedure FecharQueryImpressaoPedidoMestreFast;
begin
  DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Close;
  if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
    DMRecepcaoPedido.fdtrnsRecepcaoPedido.Commit;
end;

procedure FecharQueryImpressaoPedidoDetalheFast;
begin
  DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Close;
  if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
    DMRecepcaoPedido.fdtrnsRecepcaoPedido.Commit;
end;

procedure FecharQueryImpressaoPedidoFinanceiroFast;
begin
  DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.Close;
  if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
    DMRecepcaoPedido.fdtrnsRecepcaoPedido.Commit;
end;

procedure ImprimePedidoFast();
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  try
    registro := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.GetBookmark;
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.DisableControls;
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.First;
    try
      // Memory Table Capa
      DMPedidoVenda.fdmPedidoCapa.Open;
      DMPedidoVenda.fdmPedidoCapa.EmptyDataSet;
      // Memory Table Itens
      DMPedidoVenda.fdmPedidoItens.Open;
      DMPedidoVenda.fdmPedidoItens.EmptyDataSet;
      // Memory Table Financeiro
      DMPedidoVenda.fdmPedidoFinanceiro.Open;
      DMPedidoVenda.fdmPedidoFinanceiro.EmptyDataSet;

      while not(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Eof) do
      begin
        if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO.AsString <> 'S') then
        begin
          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Next;
          continue;
        end;

        AbrirQueryImpressaoPedidoMestreFast(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger, DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger);

        if (DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.RecordCount > 0) then
        begin
          while not(DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Eof) do
          begin
            DMPedidoVenda.fdmPedidoCapa.Insert;

              DMPedidoVenda.fdqryPedidoCapaPC_FILTRO.AsString             := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_EMPRESA.AsString + ' ' +
                                                                             DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_ID.AsString + ' ' +
                                                                             DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_VENDEDOR.AsString;

              DMPedidoVenda.fdqryPedidoCapaPC_NUMERO.AsInteger            := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_ID.AsInteger;
              DMPedidoVenda.fdqryPedidoCapaPC_DT_VENDA.AsDateTime         := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_DT_EMISSAO.AsDateTime;
              DMPedidoVenda.fdqryPedidoCapaPC_DT_FATURADO.AsDateTime      := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO.AsDateTime;
              DMPedidoVenda.fdqryPedidoCapaPC_DT_PEDIDO.AsDateTime        := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_DT_EMISSAO.AsDateTime;
              DMPedidoVenda.fdqryPedidoCapaPC_USUARIO.AsString            := DMRecepcaoPedido.fdqryImprime_Pedido_MestreUSU_NOME.AsString;

              DMPedidoVenda.fdqryPedidoCapaPC_CLIENTE.AsInteger           := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_CLIENTE.AsInteger;
              DMPedidoVenda.fdqryPedidoCapaPC_NOME_CLIENTE.AsString       := DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_TELEFONE.AsString           := DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_TELEFONE.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_ENDERECO.AsString           := DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_ENDERECO.AsString + ' ' +
                                                                             DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_NUMERO.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_BAIRRO.AsString             := DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_BAIRRO.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_CIDADE.AsString             := DMRecepcaoPedido.fdqryImprime_Pedido_MestreCID_NOME.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_ESTADO.AsString             := DMRecepcaoPedido.fdqryImprime_Pedido_MestreEST_SIGLA.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_CEP.AsString                := TGlobal.GetInstance.FormatarCampo('CEP', DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_CEP.AsString);

              if (DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA.AsString = 'F') then
                DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CPF', DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString)
              else
                DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CNPJ', DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString);

              DMPedidoVenda.fdqryPedidoCapaPC_IE_CI.AsString              := DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_IE_RG.AsString;

              DMPedidoVenda.fdqryPedidoCapaPC_VENDEDOR.AsInteger          := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_VENDEDOR.AsInteger;
              DMPedidoVenda.fdqryPedidoCapaPC_NOME_VENDEDOR.AsString      := DMRecepcaoPedido.fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_NUMERO_PED_VEND.AsInteger   := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_ID.AsInteger;
              DMPedidoVenda.fdqryPedidoCapaPC_CARGA.AsInteger             := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_CARGA.AsInteger;
              DMPedidoVenda.fdqryPedidoCapaPC_TRANSPORTADOR.AsInteger     := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR.AsInteger;
              DMPedidoVenda.fdqryPedidoCapaPC_NOME_TRANSPORTADOR.AsString := DMRecepcaoPedido.fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME.AsString;

              case DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_TIPO_FRETE.AsInteger of
                0 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'EMITENTE';
                1 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'DESTINATARIO';
                2 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'TERCEIROS';
                3 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'SEM FRETE';
              end;

              DMPedidoVenda.fdqryPedidoCapaPC_FORMA_PGTO.AsInteger        := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_FORMA_PAGTO.AsInteger;
              DMPedidoVenda.fdqryPedidoCapaPC_DESC_FORMA_PGTO.AsString    := DMRecepcaoPedido.fdqryImprime_Pedido_MestreFPG_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoCapaPC_AJUSTE.AsCurrency           := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_AJUSTE.AsCurrency;

              DMPedidoVenda.fdqryPedidoCapaPC_PESO.AsCurrency             := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_PESO_BRUTO.AsCurrency;
              DMPedidoVenda.fdqryPedidoCapaPC_QTDE_ITENS.AsCurrency       := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_QTDE_ITENS.AsCurrency;
              DMPedidoVenda.fdqryPedidoCapaPC_VOLUME.AsCurrency           := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_VOLUME.AsCurrency;
              //DMPedidoVenda.fdqryPedidoCapaPC_VLR_FRETE.AsCurrency        := DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_AJUSTE.AsCurrency;

              DMPedidoVenda.fdqryPedidoCapaPC_VLR_ACRESCIMO.AsCurrency    := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_ACRESCIMO.AsCurrency;
              DMPedidoVenda.fdqryPedidoCapaPC_VLR_DESCONTO.AsCurrency     := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_DESCONTO.AsCurrency;
              DMPedidoVenda.fdqryPedidoCapaPC_VLR_PRODUTOS.AsCurrency     := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_SUB_TOTAL.AsCurrency;
              DMPedidoVenda.fdqryPedidoCapaPC_VLR_TOTAL.AsCurrency        := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_TOTAL_VENDA.AsCurrency;

              DMPedidoVenda.fdqryPedidoCapaPC_OBSERVACAO.AsString         := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_OBSERVACAO.AsString;

            DMPedidoVenda.fdmPedidoCapa.Post;

            AbrirQueryImpressaoPedidoFinanceiroFast(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDOPEV_ID.AsInteger);
            if (DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.RecordCount > 0) then
            begin
              while not(DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.Eof) do
              begin
                DMPedidoVenda.fdmPedidoFinanceiro.Insert;
                DMPedidoVenda.fdqryPedidoFinanceiroPF_FILTRO.AsString          := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_EMPRESA.AsString + ' ' +
                                                                                  DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_ID.AsString + ' ' +
                                                                                  DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_VENDEDOR.AsString;
                DMPedidoVenda.fdqryPedidoFinanceiroPF_DOCUMENTO.AsString       := DMRecepcaoPedido.fdqryImprime_Pedido_FinanceiroREC_DOCUMENTO.AsString;
                DMPedidoVenda.fdqryPedidoFinanceiroPF_VLR_DOCUMENTO.AsCurrency := DMRecepcaoPedido.fdqryImprime_Pedido_FinanceiroVALOR_DOCUMENTO.AsCurrency;
                DMPedidoVenda.fdqryPedidoFinanceiroPF_DT_VENCIMENTO.AsDateTime := DMRecepcaoPedido.fdqryImprime_Pedido_FinanceiroREC_DT_VENCIMENTO.AsDateTime;

                DMPedidoVenda.fdmPedidoFinanceiro.Post;

                DMRecepcaoPedido.fdqryImprime_Pedido_Financeiro.Next;
              end;
            end;

            AbrirQueryImpressaoPedidoDetalheFast(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger, DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger);


            if (DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.RecordCount > 0) then
            begin
              DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.First;
              while not(DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Eof) do
              begin
                DMPedidoVenda.fdmPedidoItens.Insert;

                DMPedidoVenda.fdqryPedidoItensPI_FILTRO.AsString           := DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_EMPRESA.AsString + ' ' +
                                                                              DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_ID.AsString + ' ' +
                                                                              DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_VENDEDOR.AsString;
                DMPedidoVenda.fdqryPedidoItensPI_SEQUENCIA.AsInteger       := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_SEQUENCIA.AsInteger;
                DMPedidoVenda.fdqryPedidoItensPI_PRODUTO.AsInteger         := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_PRODUTO.AsInteger;
                DMPedidoVenda.fdqryPedidoItensPI_DESCRICAO.AsString        := DMRecepcaoPedido.fdqryImprime_Pedido_DetalhePRD_DESCRICAO.AsString;
                DMPedidoVenda.fdqryPedidoItensPI_UNIDADE.AsString          := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_UN_VENDA.AsString;
                DMPedidoVenda.fdqryPedidoItensPI_QTDE.AsCurrency           := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_QUANTIDADE.AsCurrency;
                DMPedidoVenda.fdqryPedidoItensPI_UNITARIO.AsCurrency       := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_VALOR_UNITARIO.AsCurrency;
                DMPedidoVenda.fdqryPedidoItensPI_VLR_ITEM.AsCurrency       := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_VALOR_TOTAL.AsCurrency;
                DMPedidoVenda.fdqryPedidoItensPI_SUB_TOTAL.AsCurrency      := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_SUB_TOTAL.AsCurrency;
                DMPedidoVenda.fdqryPedidoItensPI_VLR_DESCONTO.AsCurrency   := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_VALOR_DESCONTO.AsCurrency;
                DMPedidoVenda.fdqryPedidoItensPI_VLR_ACRESCIMO.AsCurrency  := DMRecepcaoPedido.fdqryImprime_Pedido_DetalheREPI_VALOR_ACRESCIMO.AsCurrency;
                DMPedidoVenda.fdqryPedidoItensPI_MARCA.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePMAR_DESCRICAO.AsString;
                DMPedidoVenda.fdqryPedidoItensPI_GRUPO.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePGRU_DESCRICAO.AsString;

                DMPedidoVenda.fdmPedidoItens.Post;

                DMRecepcaoPedido.fdqryImprime_Pedido_Detalhe.Next;
              end;
            end;
            DMRecepcaoPedido.fdqryImprime_Pedido_Mestre.Next;
          end;
        end;
        UClassRecepcaoPedido.AtualizaPedidoImpresso(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger, DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger, DMRecepcaoPedido.fdtrnsRecepcaoPedido);
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Next;
      end;

       // Ordenar conforme configuração
      if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
        DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_GRUPO; PI_DESCRICAO'
      else
      if (DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
        DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_SEQUENCIA'
      else
        DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_DESCRICAO';

      if FileExists(DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString) then
      begin
        if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
        begin
          DMPedidoVenda.fdmPedidoCapa.Refresh;
          DMPedidoVenda.fdmPedidoItens.Refresh;
          DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

          // Abro o arquivo para impressão
          DMPedidoVenda.frxPedido.Clear;
          DMPedidoVenda.frxPedido.LoadFromFile(DMRecepcaoPedido.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString);
          DMPedidoVenda.frxPedido.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
          DMPedidoVenda.frxPedido.variables['vEndereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
          DMPedidoVenda.frxPedido.variables['vCidade'] := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
          DMPedidoVenda.frxPedido.variables['vCep'] := QuotedStr(TGlobal.GetInstance.EmpCep);
          DMPedidoVenda.frxPedido.variables['vBairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
          DMPedidoVenda.frxPedido.variables['vTelefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
          DMPedidoVenda.frxPedido.ShowReport();
        end;
      end;
    finally
      FreeAndNil(vHint);
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := '';
//      DMPedidoVenda.fdmPedidoCapa.Close;
//      DMPedidoVenda.fdmPedidoItens.Close;
//      DMPedidoVenda.fdmPedidoFinanceiro.Close;
      if (registro <> nil) and (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.RecordCount > 0) then
      begin
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.GotoBookmark(registro);
        DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.FreeBookmark(registro);
      end;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.Refresh;
      DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO.EnableControls;
    end;
  except
    on E : Exception do
    begin
      if (DMRecepcaoPedido.Print_A4.EstaAberto) then
        DMRecepcaoPedido.Print_A4.Fechar;

      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

function AtualizarLocalizacaoPedido(pIdRecepcao, pIdVendedor: Integer; pTransacao: TFDTransaction): Integer;
var
  Query : TFDQuery;
  objLogradouro: TLocalizacaoRec;

begin
  try
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    Result := 0;

    with DMRecepcaoPedido.fdqryPESQUISA_LOCALIZACAO do
    begin
      Close;
      ParamByName('LOC_EMPRESA').AsInteger := tglobal.GetInstance.EmpId;
      ParamByName('LOC_PEDIDO').AsInteger  := pIdRecepcao;
      ParamByName('LOC_VENDEDOR').AsInteger  := pIdVendedor;
      Open;
    end;

    if (DMRecepcaoPedido.fdqryPESQUISA_LOCALIZACAOLOC_ENDERECO.AsString = EmptyStr) or
       (DMRecepcaoPedido.fdqryPESQUISA_LOCALIZACAOLOC_ENDERECO.AsString = 'FALHA AO CONSULTAR ENDERECO.') or
       (DMRecepcaoPedido.fdqryPESQUISA_LOCALIZACAOLOC_ENDERECO.AsString = 'SEM CONEXAO COM A INTERNET.') then
    begin
      //obter a localização
      objLogradouro := TLocalizacaoRec.Create;
      try
        objLogradouro.Endereco := ConsultaEnderecoAPIGoogle(DMRecepcaoPedido.fdqryPESQUISA_LOCALIZACAOLOC_LATITUDE.AsString,
                                                            DMRecepcaoPedido.fdqryPESQUISA_LOCALIZACAOLOC_LONGITUDE.AsString);
      except
        if (TGlobal.GetInstance.VerificaConexaoInternet = False) then
          objLogradouro.Endereco := 'SEM CONEXAO COM A INTERNET.'
        else
          objLogradouro.Endereco := 'FALHA AO CONSULTAR ENDERECO.';
      end;

      try
        with Query do
        begin
          Close;
          SQL.Clear;
          SQL.Add('update TB_LOCAL_PEDIDO                     ');
          SQL.Add('set LOC_DATA_HORA = :LOC_DATA_HORA,        ');
          SQL.Add('    LOC_ENDERECO = :LOC_ENDERECO,          ');
          SQL.Add('    LOC_NUMERO = :LOC_NUMERO,              ');
          SQL.Add('    LOC_BAIRRO = :LOC_BAIRRO,              ');
          SQL.Add('    LOC_CIDADE = :LOC_CIDADE,              ');
          SQL.Add('    LOC_CEP = :LOC_CEP                     ');
          SQL.Add('where (LOC_EMPRESA = :LOC_EMPRESA)         ');
          SQL.Add('  and (LOC_PEDIDO = :LOC_PEDIDO)           ');
          SQL.Add('  and (LOC_VENDEDOR = :LOC_VENDEDOR)       ');
          ParamByName('LOC_EMPRESA').AsInteger := tglobal.GetInstance.EmpId;
          ParamByName('LOC_PEDIDO').AsInteger  := pIdRecepcao;
          ParamByName('LOC_VENDEDOR').AsInteger  := pIdVendedor;
          ParamByName('LOC_DATA_HORA').AsDateTime := UClassGlobal.getNow;
          ParamByName('LOC_ENDERECO').AsString := objLogradouro.Endereco;
          ParamByName('LOC_NUMERO').AsString := objLogradouro.Numero;
          ParamByName('LOC_BAIRRO').AsString := objLogradouro.Bairro;
          ParamByName('LOC_CIDADE').AsString := objLogradouro.Cidade;
          ParamByName('LOC_CEP').AsString := objLogradouro.Cep;

          ExecSQL;
        end;
        Result := 0;
      except
        Result := -1;
      end;
      FreeAndNil(objLogradouro);
      FreeAndNil(Query);
    end;
  finally
    DMRecepcaoPedido.fdqryPESQUISA_LOCALIZACAO.Close;
  end;
end;

function ConsultaEnderecoAPIGoogle(pLatitude, pLongitude : string) : string;
var
  objHTTP: TIdHTTP;
  jsonObj, jSubObj: TJSONObject;
  ja: TJSONArray;
  jp, jSubPar: TJSONPair;
  i, j, x: Integer;
  vChave, vUrlGoogle, objJsonGoogle : string;

begin
  //Chave APIKey necessáira para consultar o WebService do Google para buscar o endereço pelas coordenadas. Obtida com o email parmadeveloper@gmail.com
  vChave := '&key=AIzaSyBRMcbNPi8oAANVR_gAzcQfDuxO-dCGEDI';

  //Trato as coordenadas recebidas para enviar o valor correto ao WebService do Google
  pLatitude := Trim(StringReplace(pLatitude, ',', '.', [rfReplaceAll]));
  pLongitude := Trim(StringReplace(pLongitude, ',', '.', [rfReplaceAll]));

  vUrlGoogle := 'https://maps.googleapis.com/maps/api/geocode/json?&latlng=' +
                pLatitude + ',' + pLongitude + vChave;

  objHTTP := TIdHTTP.Create;
  objJsonGoogle := objHTTP.Get(vUrlGoogle);

  jsonObj := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(objJsonGoogle), 0) as TJSONObject;

  jp := TJSONPair.Create;
  jp := jsonObj.Get(0);

  ja := TJSONArray.Create;
  ja := (jp.JsonValue as TJSONArray);

  jSubObj:= TJSONObject.Create;
  jSubPar := TJSONPair.Create;

  for i := 0 to ja.Size - 1 do //Itero o array para pegar cada elemento.
  begin
    jSubObj := (ja.Get(i) as TJSONObject); //Pego cada elemento do array, onde cada elemento é um objeto, neste caso, em função da string JSON montada acima.

    for j := 0 to jSubObj.Size - 1 do //Itero o objeto para pegar cada par.
    begin
      jSubPar := jSubObj.Get(j); //Pego o par no índice j do par pega separado a chave e o valor usando Value.
      if (i = 0) then
      begin
        if (jSubPar.JsonString.Value = 'formatted_address') then
        begin
          if (jSubPar.JsonValue.Value <> EmptyStr) then
            Result := UpperCase(jSubPar.JsonValue.Value)
          else
            Result := 'ENDERECO NAO ENCONTRADO';

          Exit;
        end;
      end;
    end;
  end;
  FreeAndNil(objHTTP);
  //matar os objetos json
end;

procedure AbrirQueryRelGeolocalizacaoPedido(pDataInicial, pDataFinal: TDate; pStatus, pTipoData, pVendedor, pCliente, pQuebra: string);
begin
  with DMRecepcaoPedido.fdqryREL_GEOLOCALIZACAO_PEDIDO do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                                                                                            ');
    SQL.Add('  tb_pedido_venda.pev_id,                                                                                                          ');
    SQL.Add('  tb_pedido_venda.pev_cliente,                                                                                                     ');
    SQL.Add('  tb_pedido_venda.pev_valor_total,                                                                                                 ');
    SQL.Add('  tb_pedido_venda.pev_dt_emissao,                                                                                                  ');
    SQL.Add('  tb_pedido_venda.pev_dt_faturamento,                                                                                              ');
    SQL.Add('  case tb_pedido_venda.pev_status when ''A'' then ''ABERTO''                                                                       ');
    SQL.Add('                                  when ''F'' then ''FATURADO''                                                                     ');
    SQL.Add('                                  when ''C'' then ''CANCELADO''                                                                    ');
    SQL.Add('  end as pev_status,                                                                                                               ');
    SQL.Add('  tb_local_pedido.loc_data_hora,                                                                                                   ');
    SQL.Add('  tb_local_pedido.loc_vendedor,                                                                                                    ');
    SQL.Add('  tb_local_pedido.loc_endereco,                                                                                                    ');
    SQL.Add('  tb_local_pedido.loc_longitude,                                                                                                   ');
    SQL.Add('  tb_local_pedido.loc_latitude,                                                                                                    ');
    SQL.Add('  tb_vendedor.vdr_rsocial_nome,                                                                                                    ');
    SQL.Add('  tb_cliente.cli_rsocial_nome,                                                                                                     ');
    SQL.Add('  tb_cliente.cli_endereco,                                                                                                         ');
    SQL.Add('  tb_cliente.cli_complemento,                                                                                                      ');
    SQL.Add('  tb_cliente.cli_numero,                                                                                                           ');
    SQL.Add('  tb_cliente.cli_bairro,                                                                                                           ');
    SQL.Add('  tb_cliente.cli_cep,                                                                                                              ');
    SQL.Add('  tb_cliente.cli_telefone,                                                                                                         ');
    SQL.Add('  tb_cliente.cli_fax,                                                                                                              ');
    SQL.Add('  tb_cidade.cid_nome,                                                                                                              ');
    SQL.Add('  tb_estado.est_sigla,                                                                                                             ');
    SQL.Add('  case :pQuebra when ''V'' then ''Vendedor: '' || tb_local_pedido.loc_vendedor || '' - '' || tb_vendedor.vdr_rsocial_nome          ');
    SQL.Add('                         else ''Cliente: '' || tb_pedido_venda.pev_cliente || '' - '' || tb_cliente.cli_rsocial_nome               ');
    SQL.Add('  end as pRelTitQuebra,                                                                                                            ');
    SQL.Add('  case :pQuebra when ''V'' then tb_vendedor.vdr_rsocial_nome                                                                       ');
    SQL.Add('                         else tb_cliente.cli_rsocial_nome                                                                          ');
    SQL.Add('  end as pRelQuebra,                                                                                                               ');
    SQL.Add('  case :pQuebra when ''V'' then tb_pedido_venda.pev_cliente || '' - '' || tb_cliente.cli_rsocial_nome                              ');
    SQL.Add('                         else tb_local_pedido.loc_vendedor || '' - '' || tb_vendedor.vdr_rsocial_nome                              ');
    SQL.Add('  end as pRelListaQuebra                                                                                                           ');
    SQL.Add(' from tb_pedido_venda                                                                                                              ');
    SQL.Add('   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)             ');
    SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                ');
    SQL.Add('   left outer join tb_estado on (tb_estado.est_id = tb_cidade.cid_estado)                                                                                 ');
    SQL.Add('   left outer join tb_local_pedido on (tb_pedido_venda.pev_recepcao_pedido = tb_local_pedido.loc_pedido)                                                  ');
    SQL.Add('   left outer join tb_vendedor on (tb_local_pedido.loc_empresa = tb_vendedor.vdr_empresa) and (tb_local_pedido.loc_vendedor = tb_vendedor.vdr_id)         ');
    SQL.Add(' where                                                                                                                      ');
    SQL.Add('  (                                                                                                                         ');
    SQL.Add('     (tb_pedido_venda.pev_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                            ');

    if (pStatus <> EmptyStr) then
      SQL.Add(' and (tb_pedido_venda.pev_status = ''' + pStatus + ''')' )
    else
      SQL.Add(' and (tb_pedido_venda.pev_status <> ''C'') and (tb_pedido_venda.pev_status <> ''O'')' );

    if (pVendedor <> EmptyStr) then
      SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + pVendedor + ')' );

    if (pCliente <> EmptyStr) then
      SQL.Add(' and (tb_pedido_venda.pev_cliente = ' + pCliente + ')' );

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Emissão')) then
      SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Previsão')) then
      SQL.Add(' and (tb_pedido_venda.pev_dt_prevista between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Entrega')) then
      SQL.Add(' and (tb_pedido_venda.pev_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Faturamento')) then
      SQL.Add(' and (tb_pedido_venda.pev_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    SQL.Add('  )                                                                                                                         ');
    SQL.Add(' order by pRelQuebra, tb_pedido_venda.pev_dt_emissao                                                                        ');
  //  raise Exception.Create(SQL.Text);
    ParamByName('pQuebra').AsString := pQuebra;
    Open();
  end;
end;

procedure FecharQueryRelGeolocalizacaoPedido;
begin
  DMRecepcaoPedido.fdqryREL_GEOLOCALIZACAO_PEDIDO.Close;
end;

//Conferencia
procedure AbrirQueryListaItensConferidos(pAberturaItem: TParametro);
begin
  DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDA.Close();
  DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDA.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDA.ParamByName('repi_vendedor').AsInteger := pAberturaItem.pInteger01;
  DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDA.ParamByName('repi_recepcao_pedido').AsInteger := pAberturaItem.pInteger02;
  DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDA.Open();
end;

procedure AbrirQueryListaItensOriginal(pAberturaItem: TParametro);
begin
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEM.Close();
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEM.ParamByName('repi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEM.ParamByName('repi_vendedor').AsInteger := pAberturaItem.pInteger01;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEM.ParamByName('repi_recepcao_pedido').AsInteger := pAberturaItem.pInteger02;
  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEM.Open();
end;

procedure AbrirQueryListaConferencia();
begin
  DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.Close();
  DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.Open();
end;

procedure FecharQueryListaConferencia();
begin
  DMRecepcaoPedido.fdqryLISTA_CONFERENCIA.Close;
end;

procedure ReajustaDescontoAcrescimo();
begin
  DMRecepcaoPedido.fdqryReajuste_Desconto.Close();
  DMRecepcaoPedido.fdqryReajuste_Desconto.ParamByName('recp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryReajuste_Desconto.Open();
end;

procedure AbrirQueryRecConf();
begin
  UClassEmpresa.AbrirQueryPesquisa(TGlobal.GetInstance.EmpId);

  DMRecepcaoPedido.fdqryPED_REC_CONFIG.Close;
  DMRecepcaoPedido.fdqryPED_REC_CONFIG.ParamByName('rpc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedido.fdqryPED_REC_CONFIG.Open;
end;

procedure FecharQueryRecConf();
begin
  DMRecepcaoPedido.fdqryPED_REC_CONFIG.Close;
  DMEmpresa.fdqryPESQUISA_EMPRESA.Close;
end;

procedure IniciarCadastroRecConf();
begin
  // Abrir Query Configuração
  UClassRecepcaoPedido.AbrirQueryRecConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMRecepcaoPedido.fdqryPED_REC_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMRecepcaoPedido.fdqryPED_REC_CONFIG.Insert;
    DMRecepcaoPedido.fdqryPED_REC_CONFIGRPC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMRecepcaoPedido.fdqryPED_REC_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMRecepcaoPedido.fdtrnsRecepcaoPedido;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMRecepcaoPedido.fdqryPED_REC_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('rpc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroRecConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMRecepcaoPedido.fdqryPED_REC_CONFIG;
    UClassAuditoria.AuditarQuery('TB_RECEPCAO_PEDIDO_CONFIG',
                                 'RECEPÇÃO PEDIDO CONFIG',
                                 DMRecepcaoPedido.fdqryPED_REC_CONFIGRPC_EMPRESA.AsString,
                                 'CONFIGURACAO RECEPÇÃO PEDIDO',
                                 vAcaoConf,
                                 getNow,
                                 QryAnteriorConf,
                                 QryNovoConf,
                                 DMRecepcaoPedido.fdtrnsRecepcaoPedido,
                                 TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMRecepcaoPedido.fdqryPED_REC_CONFIG.State in [dsEdit, dsInsert]) then
    DMRecepcaoPedido.fdqryPED_REC_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
      DMRecepcaoPedido.fdtrnsRecepcaoPedido.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMRecepcaoPedido.fdqryPED_REC_CONFIG.State in [dsEdit]) then
      DMRecepcaoPedido.fdqryPED_REC_CONFIG.Cancel;
    if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
      DMRecepcaoPedido.fdtrnsRecepcaoPedido.Rollback;
  end;
  DMRecepcaoPedido.fdqryPED_REC_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure RecalcularPedidoVenda();
var
  vAberturaRec: TParametro;
  vHint: THintWindow;
  i: Double;
  vDesconto: Currency;
begin
  UClassRecepcaoPedido.ReajustaDescontoAcrescimo;
  i := 0;
  vDesconto := 0;

  if (DMRecepcaoPedido.fdqryReajuste_Desconto.RecordCount > 0) then
  begin
    DMRecepcaoPedido.fdqryReajuste_Desconto.Last;
    DMRecepcaoPedido.fdqryReajuste_Desconto.First;
    while not(DMRecepcaoPedido.fdqryReajuste_Desconto.Eof) do
    begin
      i := i +1;
      vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE. ATUALIZANDO PEDIDOS DA RECEPÇÃO...' + ' ' +
                                                 FormatFloat('####0', i) + ' DE ' +
                                                 FormatFloat('####0', DMRecepcaoPedido.fdqryReajuste_Desconto.RecordCount), 0);

      vAberturaRec.pInteger01 := DMRecepcaoPedido.fdqryReajuste_DescontoRECP_VENDEDOR.AsInteger;
      vAberturaRec.pInteger02 := DMRecepcaoPedido.fdqryReajuste_DescontoRECP_ID.AsInteger;

      UClassRecepcaoPedido.IniciarCadastro('A', vAberturaRec);

        UClassRecepcaoPedido.AbrirQueryListaItens(vAberturaRec);

        while not(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Eof) do
        begin
          vAberturaRec.pInteger03 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA.AsInteger;

          UClassRecepcaoPedido.IniciarCadastroItem('A', vAberturaRec);
          UClassRecepcaoPedido.FinalizarCadastroItem('CON', 'A');

          DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Next;
        end;

      UClassRecepcaoPedido.FinalizarCadastro('CON', 'A');

      FreeAndNil(vHint);
      DMRecepcaoPedido.fdqryReajuste_Desconto.next;
    end;
  end;
  DMRecepcaoPedido.fdqryReajuste_Desconto.Close;
end;

end.







