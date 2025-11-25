unit UClassInventario;

interface

uses UClassGlobal, System.SysUtils, UClassCliente, DB, FireDAC.Comp.Client, UDMBase, System.Variants,
     Vcl.Dialogs, frxClass, frxPrinter, System.StrUtils, Vcl.Controls, Vcl.Forms, ACBrDFeUtil;

type
  TH010Registro = record
    CodigoItem: string;
    Unidade: string;
    Quantidade: Double;
    ValorUnitario: Double;
    ValorTotal: Double;
    IndicadorPropriedade: string;
    ContaContabil: string;
  end;

type
  TInventario = Class
  Protected
    FPInvId: Integer;
    FPInvData: TDate;
    FUnFracionado: string;
    FPInvQtdeItens: Integer;
    FPInvNatOperacao: Integer;
    FPInvCliente: Integer;
    FPInvCFOP: string;

  Published
    property PInvId   : Integer read FPInvId write FPInvId;
    property PInvData : TDate read FPInvData write FPInvData;
    property UnFracionado : string read FUnFracionado write FUnFracionado;
    property InvQtdeItens : Integer read FPInvQtdeItens write FPInvQtdeItens;
    property InvNatOperacao : Integer read FPInvNatOperacao write FPInvNatOperacao;
    property InvCliente : Integer read FPInvCliente write FPInvCliente;
    property InvCFOP : string read FPInvCFOP write FPInvCFOP;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista;
  procedure AbrirQueryLivroRegistro(pInventario: integer; pZerados: string = 'N');
  procedure FecharQueryLivroRegistro;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornaDadosInventario(pInventario: Integer): TInventario;
  procedure AlterarStatusInventario(pInventario: Integer);

  procedure GerarCalculoInventario(pInventario: Integer; pValor, pPreco:Currency; pZerar: Boolean = False);
  //function CalcularValorInventario(pInventario: Integer): Currency;
  procedure CalcularValorInventario(Acao: string);

  // Selecionar Recebimentos
  procedure AbrirQuerySelecionarProdutos(pAbertura: TParametro);
  procedure FecharQuerySelecionarProdutos;
  procedure MarcarProdutos(str: string);
  procedure FiltrarQuerySelecionarProdutos(pStatus, pQualEstoque, pPosicao, pQualCusto, pTipoProduto: string; pGrupo, pMarca: Integer; pDataEstoque: TDate);

  // Itens
  procedure AbrirQueryItens(pAberturaItem: TParametro);
  procedure FecharQueryItens();
  procedure IncluirInventarioItem();
  function SequencialInventarioItem(pInventario: Integer; pProduto: Integer = 0): Integer;
  procedure ExcluirInventarioItem(pInventario: integer);

  //Verifica se pode gravar o inventário
  function PodeGravar(): Boolean;
  procedure GerarAcerto(pInventario, pQualEstoque, pAcao: string; pDataInventario: TDate);

  procedure ImportarRegistro74(pCaminho: string);
  procedure IncluirInventarioItem74(pProduto: Integer; pQtde, pValor: Currency);

  procedure ImportarRegistroH10(pCaminho: string);
  procedure IncluirInventarioItemH10(pProduto: Integer; pQtde, pValor: Currency);

  function SepararColunasSPED(ALinha: string): TArray<string>;

  procedure GerarNotaFiscal(objInventario: TInventario);

  function GerarCapaNotaFiscal(objInventario: TInventario): integer;

implementation

uses
  UDMInventario, UClassAuditoria, UClassProduto, UClassUnidadeMedida, UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassNCMGrupo, UClassNaturezaOperacao, USplash;

procedure AbrirQueryLista;
begin
  DMInventario.fdqryLISTA_INVENTARIO.ParamByName('inv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventario.fdqryLISTA_INVENTARIO.Open();
end;

procedure FecharQueryLista;
begin
  DMInventario.fdqryLISTA_INVENTARIO.Close;
  if (DMInventario.fdtrnsInventario.Active) then
    DMInventario.fdtrnsInventario.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassInventario.AbrirQueryItens(pAbertura);

  // Abrir Query para manutenção do Inventário
  DMInventario.fdqryTB_INVENTARIO.Close;
  DMInventario.fdqryTB_INVENTARIO.ParamByName('inv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventario.fdqryTB_INVENTARIO.ParamByName('inv_id').AsInteger := pAbertura.pInteger01;
  DMInventario.fdqryTB_INVENTARIO.Open;
end;

procedure AbrirQueryLivroRegistro(pInventario: integer; pZerados: string = 'N');
begin
  DMInventario.fdqryLIVRO_INVENTARIO.Close;
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Clear;
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add(' select                                                                                    ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('       tb_produto.prd_id,                                                                  ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                     ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('     tb_produto.prd_descricao,                                                             ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('     tb_inventario_item.invi_unidade,                                                      ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('     tb_inventario_item.invi_qtde_calculado,                                               ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('     tb_inventario_item.invi_valor_calculado,                                              ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('     tb_inventario_item.invi_unitario                                                      ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add(' from tb_inventario_item                                                                   ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('    left outer join tb_inventario on (tb_inventario_item.invi_empresa = tb_inventario.inv_empresa) and (tb_inventario_item.invi_inventario = tb_inventario.inv_id) ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('    left outer join tb_produto on (tb_inventario_item.invi_empresa = tb_produto.prd_empresa) and (tb_inventario_item.invi_produto = tb_produto.prd_id)             ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)     ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add(' where                                                                                     ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('    (                                                                                      ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('       (tb_inventario_item.invi_empresa = :invi_empresa)                                   ');

  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('    and                                                                                    ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('       (tb_inventario_item.invi_inventario = :invi_inventario)                             ');

  if (pZerados = 'N') then
  begin
    DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('    and                                                                                  ');
    DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('       (tb_inventario_item.invi_qtde_calculado > 0)                                      ');
  end;

  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add('    )                                                                                      ');
  DMInventario.fdqryLIVRO_INVENTARIO.SQL.Add(' order by tb_produto_tributo.prdt_icms_cst                                                 ');
  DMInventario.fdqryLIVRO_INVENTARIO.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventario.fdqryLIVRO_INVENTARIO.ParamByName('invi_inventario').AsInteger := pInventario;
  DMInventario.fdqryLIVRO_INVENTARIO.Open();

end;

procedure FecharQueryLivroRegistro;
begin
  DMInventario.fdqryLIVRO_INVENTARIO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMInventario.fdtrnsInventario.StartTransaction;
  DMInventario.fdqryTB_INVENTARIO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMInventario.fdqryTB_INVENTARIO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMInventario.fdqryTB_INVENTARIOINV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_INVENTARIO');

    // 4 - Preecher os campos chave
    DMInventario.fdqryTB_INVENTARIOINV_USUARIO.AsInteger               := TGlobal.GetInstance.UsuId;
    DMInventario.fdqryTB_INVENTARIOINV_PERC_ESTOQUE.AsCurrency         := 0;
    DMInventario.fdqryTB_INVENTARIOINV_PERC_PRECO.AsCurrency           := 0;
    DMInventario.fdqryTB_INVENTARIOINV_VALOR.AsCurrency                := 0;
    DMInventario.fdqryTB_INVENTARIOINV_DT_LANCAMENTO.AsDateTime        := getNow;
    DMInventario.fdqryTB_INVENTARIOINV_QUAL_PRECO.AsString             := 'C';
    DMInventario.fdqryTB_INVENTARIOINV_GERAR_ACERTO.AsString           := 'N';
    DMInventario.fdqryTB_INVENTARIOINV_IMPORTAR_ESTOQUE_ATUAL.AsString := 'S';
    DMInventario.fdqryTB_INVENTARIOINV_STATUS.AsString                 := 'D';

    // 5 - Aplicar um commit não cíclico
    DMInventario.fdqryTB_INVENTARIO.Post;
    if (DMInventario.fdtrnsInventario.Active) then
      DMInventario.fdtrnsInventario.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMInventario.fdqryTB_INVENTARIO.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMInventario.fdqryTB_INVENTARIO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vInventarioID, vInventarioDesc, vQualEstoque: string; // Variavel para armazenar ID e Nome para Auditoria
  vDataInvetario: TDate;
begin
  vInventarioID   := DMInventario.fdqryTB_INVENTARIOINV_ID.AsString;
  vInventarioDesc := 'INVENTÁRIO DO DIA: ' + DMInventario.fdqryLISTA_INVENTARIOINV_DATA.AsString;
  vQualEstoque    := DMInventario.fdqryTB_INVENTARIOINV_QUAL_ESTOQUE.AsString;;
  vDataInvetario  := DMInventario.fdqryTB_INVENTARIOINV_DATA.AsDateTime;;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Gravar Bordero Recebimento
      if (DMInventario.fdqryTB_INVENTARIO.State in [dsEdit, dsInsert]) then
      begin
        //DMInventario.fdqryTB_INVENTARIOINV_VALOR.AsCurrency := UClassInventario.CalcularValorInventario(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger);
        UClassInventario.CalcularValorInventario(Acao);
        //Salvo registro corrente
        DMInventario.fdqryTB_INVENTARIO.Post;
        //Gero o Acerto de estoque
        UClassInventario.GerarAcerto(vInventarioID, vQualEstoque, Acao, vDataInvetario);
      end;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMInventario.fdqryTB_INVENTARIO.State in [dsEdit, dsInsert]) then
        DMInventario.fdqryTB_INVENTARIO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Itens do Inventário
      UClassInventario.ExcluirInventarioItem(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger);
      //Gero o Acerto de estoque
      UClassInventario.GerarAcerto(vInventarioID, vQualEstoque, Acao, vDataInvetario);
      // Excluir Inventario
      DMInventario.fdqryTB_INVENTARIO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      // Excluir Itens do Inventário
      UClassInventario.ExcluirInventarioItem(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger);
      //Gero o Acerto de estoque
      UClassInventario.GerarAcerto(vInventarioID, vQualEstoque, Acao, vDataInvetario);
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_INVENTARIO', 'GERAR INVENTÁRIO', vInventarioID, vInventarioDesc, Acao, getNow, Nil, Nil, DMInventario.fdtrnsInventario, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMInventario.fdtrnsInventario.Active) then
      DMInventario.fdtrnsInventario.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMInventario.fdqryTB_INVENTARIO.Active)) then
        Exit;
      // Excluir Itens do Inventário
      UClassInventario.ExcluirInventarioItem(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger);
      // Deleto o registro corrente
      DMInventario.fdqryTB_INVENTARIO.Delete;
      if (DMInventario.fdtrnsInventario.Active) then
        DMInventario.fdtrnsInventario.Commit;
    end
    else
    begin
      if (DMInventario.fdqryTB_INVENTARIO.State in [dsEdit]) then
        DMInventario.fdqryTB_INVENTARIO.Cancel;
      if (DMInventario.fdtrnsInventario.Active) then
        DMInventario.fdtrnsInventario.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassInventario.FecharQueryItens;
  // Fechar Query Manutenção Recebimento
  DMInventario.fdqryTB_INVENTARIO.Close;
end;

// Selecionar Produtos
procedure AbrirQuerySelecionarProdutos(pAbertura: TParametro);
begin
  DMInventario.fdqrySEL_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventario.fdqrySEL_PRODUTO.ParamByName('invi_inventario').AsInteger := pAbertura.pInteger01;
  DMInventario.fdqrySEL_PRODUTO.ParamByName('data').AsDate := pAbertura.pData01;
  DMInventario.fdqrySEL_PRODUTO.ParamByName('QualEstoque').AsString := pAbertura.pString01;
  DMInventario.fdqrySEL_PRODUTO.Open();
end;

procedure FecharQuerySelecionarProdutos;
begin
  DMInventario.fdqrySEL_PRODUTO.Close;
end;

procedure MarcarProdutos(str: string);
var
  registro: TBookmark;
begin
  if not(DMInventario.fdqrySEL_PRODUTO.active) then
    exit;
  registro := DMInventario.fdqrySEL_PRODUTO.GetBookmark;
  DMInventario.fdqrySEL_PRODUTO.DisableControls;
  try
    DMInventario.fdqrySEL_PRODUTO.First;
    while not(DMInventario.fdqrySEL_PRODUTO.Eof) do
    begin
      DMInventario.fdqrySEL_PRODUTO.Edit;
      DMInventario.fdqrySEL_PRODUTOPRD_SELECIONADO.AsString := str;
      DMInventario.fdqrySEL_PRODUTO.Post;
      DMInventario.fdqrySEL_PRODUTO.Next
    end;
  finally
    if (Registro <> nil) and (DMInventario.fdqrySEL_PRODUTO.RecordCount > 0) then
    begin
      DMInventario.fdqrySEL_PRODUTO.GotoBookmark(Registro);
      DMInventario.fdqrySEL_PRODUTO.FreeBookmark(Registro);
    end;
    DMInventario.fdqrySEL_PRODUTO.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarProdutos(pStatus, pQualEstoque, pPosicao, pQualCusto, pTipoProduto: string; pGrupo, pMarca: Integer; pDataEstoque: TDate);
var
  SqlPadrao: String;
begin
  DMInventario.fdqrySEL_PRODUTO.Close;
  DMInventario.fdqrySEL_PRODUTO.SQL.Clear;
  DMInventario.fdqrySEL_PRODUTO.SQL.Add(' select                                                                                                                                         ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_empresa,                                                                                                                    ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_id,                                                                                                                         ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_status,                                                                                                                     ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_tipo_produto,                                                                                                               ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                           ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                              ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                        ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                                 ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('      ) as prd_cod_barras,                                                                                                                      ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_descricao,                                                                                                                  ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_un_venda,                                                                                                                   ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_preco_venda,                                                                                                                ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_selecionado,                                                                                                                ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_fracionado,                                                                                                                 ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_preco_custo,                                                                                                                ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_custo_prateleira,                                                                                                           ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     coalesce((select coalesce (custo_produto, 0) from sp_produto_custo_inventario (tb_produto.prd_empresa, tb_produto.prd_id, :data, :QualCusto)), 0) as prd_preco_custo_sp, ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     case :QualEstoque when ''L'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data))                ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('                        when ''D'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_produto.prd_id, :data)) ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     end as prd_custo_medio,                                                                                                                          ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     case :QualEstoque when ''L'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('                       when ''D'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     end as prd_estoque,                                                                                                                         ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('     tb_prod_sub_grupo.psgr_descricao                                                                                                            ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add(' from tb_produto                                                                                                                                 ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('    left outer join tb_prod_sub_grupo on (tb_prod_sub_grupo.psgr_empresa = tb_produto.prd_empresa) and (tb_prod_sub_grupo.psgr_id = tb_produto.prd_subgrupo) ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add(' where  (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('   and  (tb_produto.prd_controla_estoque <> ''N'')                             ');

  if (pStatus = 'A') then
    DMInventario.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_status <> ''I'')                                       ');

  if (pStatus = 'I') then
    DMInventario.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_status = ''I'')                                        ');

  if (pGrupo > 0) then
    DMInventario.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_grupo = ' + IntToStr(pGrupo) + ') ');

  if (pMarca > 0) then
    DMInventario.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_marca = ' + IntToStr(pMarca) + ') ');

  if (pDataEstoque > 0) then
  begin
    if (pQualEstoque = 'L') then
    begin
      if (pPosicao = 'P') then
        DMInventario.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) > 0) ')
      else
      if (pPosicao = 'Z') then
        DMInventario.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0) ')
      else
      if (pPosicao = 'N') then
        DMInventario.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0) ');
    end
    else
    begin
      if (pPosicao = 'P') then
        DMInventario.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) > 0) ')
      else
      if (pPosicao = 'Z') then
        DMInventario.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0) ')
      else
      if (pPosicao = 'N') then
        DMInventario.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0) ');
    end;
  end;

  if (pTipoProduto <> EmptyStr) then
    DMInventario.fdqrySEL_PRODUTO.SQL.Add(pTipoProduto);

  DMInventario.fdqrySEL_PRODUTO.SQL.Add(' and (                                                                                  ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('      not exists                                                                        ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('           (select '''' from tb_inventario_item                                         ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('            where (tb_inventario_item.invi_empresa = tb_produto.prd_empresa) and        ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('                  (tb_inventario_item.invi_inventario = :invi_inventario) and           ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('                  (tb_inventario_item.invi_produto = tb_produto.prd_id))                ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add('       )                                                                                ');
  DMInventario.fdqrySEL_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao                                                      ');

  DMInventario.fdqrySEL_PRODUTO.ParamByName('data').AsDate := pDataEstoque;
  DMInventario.fdqrySEL_PRODUTO.ParamByName('invi_inventario').AsInteger := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;
  DMInventario.fdqrySEL_PRODUTO.ParamByName('QualEstoque').AsString := DMInventario.fdqryTB_INVENTARIOINV_QUAL_ESTOQUE.AsString;
  DMInventario.fdqrySEL_PRODUTO.ParamByName('QualCusto').AsString := pQualCusto;

  DMInventario.fdqrySEL_PRODUTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlinventario.txt');

  DMInventario.fdqrySEL_PRODUTO.Open();
end;

// Inventario Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
begin
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Close;
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.ParamByName('invi_inventario').AsInteger := pAberturaItem.pInteger01;
  DMInventario.fdqryLISTA_INVENTARIO_ITEM.Open();
end;

procedure FecharQueryItens();
begin
   DMInventario.fdqryLISTA_INVENTARIO_ITEM.Close;
end;

procedure IncluirInventarioItem();
var
  Query: TFDQuery;
  registro: TBookmark;
  vPreco, vValor, vCalculado: Currency;
begin
  // Incluir Produtos no inventário
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMInventario.fdtrnsInventario;

    registro := DMInventario.fdqrySEL_PRODUTO.GetBookmark;
    DMInventario.fdqrySEL_PRODUTO.DisableControls;
    DMInventario.fdqrySEL_PRODUTO.First;

    while (not(DMInventario.fdqrySEL_PRODUTO.Eof)) do
    begin
      if (Trim(DMInventario.fdqrySEL_PRODUTOPRD_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_inventario_item (invi_empresa,             ');
        Query.SQL.Add('                                invi_inventario,          ');
        Query.SQL.Add('                                invi_sequencia,           ');
        Query.SQL.Add('                                invi_produto,             ');
        Query.SQL.Add('                                invi_unidade,             ');
        Query.SQL.Add('                                invi_unitario,            ');
        Query.SQL.Add('                                invi_unitario_produto,    ');
        Query.SQL.Add('                                invi_valor_inventario,    ');
        Query.SQL.Add('                                invi_valor_calculado,     ');
        Query.SQL.Add('                                invi_qtde_inventario,     ');
        Query.SQL.Add('                                invi_fracionado,          ');
        Query.SQL.Add('                                invi_qtde_calculado)      ');
        Query.SQL.Add('values (                        :invi_empresa,            ');
        Query.SQL.Add('                                :invi_inventario,         ');
        Query.SQL.Add('                                :invi_sequencia,          ');
        Query.SQL.Add('                                :invi_produto,            ');
        Query.SQL.Add('                                :invi_unidade,            ');
        Query.SQL.Add('                                :invi_unitario,           ');
        Query.SQL.Add('                                :invi_unitario_produto,   ');
        Query.SQL.Add('                                :invi_valor_inventario,   ');
        Query.SQL.Add('                                :invi_valor_calculado,    ');
        Query.SQL.Add('                                :invi_qtde_inventario,    ');
        Query.SQL.Add('                                :invi_fracionado,         ');
        Query.SQL.Add('                                :invi_qtde_calculado)     ');

        Query.ParamByName('invi_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
        Query.ParamByName('invi_inventario').AsInteger        := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;
        Query.ParamByName('invi_sequencia').AsInteger         := SequencialInventarioItem(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger);
        Query.ParamByName('invi_produto').AsInteger           := DMInventario.fdqrySEL_PRODUTOPRD_ID.AsInteger;
        Query.ParamByName('invi_unidade').AsString            := DMInventario.fdqrySEL_PRODUTOPRD_UN_VENDA.AsString;

        Query.ParamByName('invi_qtde_inventario').AsFloat  := DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat;
        Query.ParamByName('invi_fracionado').AsString := UClassUnidadeMedida.RetornarDadosUnidadeMedida(DMInventario.fdqrySEL_PRODUTOPRD_UN_VENDA.AsString).UnFracionado;

        //Verifico se vou importar o estoque atual
        if (DMInventario.fdqryTB_INVENTARIOINV_IMPORTAR_ESTOQUE_ATUAL.AsString = 'S') then
        begin
          //Faço o calculo da quantidade
          Query.ParamByName('invi_qtde_calculado').AsFloat := DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat;
        end;

        vPreco := 0;
        vValor := 0;
        vCalculado := 0;

        if (DMInventario.fdqryTB_INVENTARIOINV_QUAL_PRECO.AsString = 'C') then
        begin
          if not(DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO.AsCurrency > 0) then
            vPreco := (DMInventario.fdqrySEL_PRODUTOPRD_PRECO_VENDA.AsCurrency - DMInventario.fdqrySEL_PRODUTOPRD_PRECO_VENDA.AsCurrency * 0.3)
          else
            vPreco := DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO.AsCurrency;

          vValor := (DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat * vPreco);
          vCalculado := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);
        end
        else
        if (DMInventario.fdqryTB_INVENTARIOINV_QUAL_PRECO.AsString = 'D') then
        begin
          //Se o custo estiver zerado pego 30% do preço de venda
          if not(DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO_SP.AsCurrency > 0) then
          begin
            if not(DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO.AsCurrency > 0) then
              vPreco := (DMInventario.fdqrySEL_PRODUTOPRD_PRECO_VENDA.AsCurrency - DMInventario.fdqrySEL_PRODUTOPRD_PRECO_VENDA.AsCurrency * 0.3)
            else
              vPreco := DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO.AsCurrency;
          end
          else
            vPreco := DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO_SP.AsCurrency;

          vValor := (DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat * vPreco);
          vCalculado := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);
        end
        else
        if (DMInventario.fdqryTB_INVENTARIOINV_QUAL_PRECO.AsString = 'M') then
        begin
          vPreco := DMInventario.fdqrySEL_PRODUTOPRD_CUSTO_MEDIO.AsCurrency;
          vValor := (DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat * vPreco);
          Query.ParamByName('invi_valor_calculado').AsCurrency  := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);
        end
        else
        if (DMInventario.fdqryTB_INVENTARIOINV_QUAL_PRECO.AsString = 'V') then
        begin
          vPreco := DMInventario.fdqrySEL_PRODUTOPRD_PRECO_VENDA.AsCurrency;
          vValor := (DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat * vPreco);
          vCalculado := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);
        end
        else
        if (DMInventario.fdqryTB_INVENTARIOINV_QUAL_PRECO.AsString = 'P') then
        begin
          //Se o custo estiver zerado pego 30% do preço de venda
          if not(DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO_SP.AsCurrency > 0) then
          begin
            if not(DMInventario.fdqrySEL_PRODUTOPRD_CUSTO_PRATELEIRA.AsCurrency > 0) then
              vPreco := (DMInventario.fdqrySEL_PRODUTOPRD_PRECO_VENDA.AsCurrency - DMInventario.fdqrySEL_PRODUTOPRD_PRECO_VENDA.AsCurrency * 0.3)
            else
              vPreco := DMInventario.fdqrySEL_PRODUTOPRD_CUSTO_PRATELEIRA.AsCurrency;
          end
          else
            vPreco := DMInventario.fdqrySEL_PRODUTOPRD_PRECO_CUSTO_SP.AsCurrency;

          vValor := (DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat * vPreco);
          vCalculado := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);
        end;

        Query.ParamByName('invi_unitario').AsCurrency         := vPreco;
        Query.ParamByName('invi_unitario_produto').AsCurrency := vPreco;
        Query.ParamByName('invi_valor_inventario').AsCurrency := vValor;
        Query.ParamByName('invi_valor_calculado').AsCurrency  := vCalculado;

        Query.ExecSQL;
      end;
      DMInventario.fdqrySEL_PRODUTO.Next
    end;
    Query.Close;

    if (DMInventario.fdtrnsInventario.Active) then
      DMInventario.fdtrnsInventario.CommitRetaining;

  finally
    if (Registro <> nil) and (DMInventario.fdqrySEL_PRODUTO.RecordCount > 0) then
    begin
      DMInventario.fdqrySEL_PRODUTO.GotoBookmark(Registro);
      DMInventario.fdqrySEL_PRODUTO.FreeBookmark(Registro);
    end;
    DMInventario.fdqrySEL_PRODUTO.EnableControls;
    FreeAndNil(Query);
  end;
end;

function SequencialInventarioItem(pInventario: Integer; pProduto: Integer = 0): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMInventario.fdtrnsInventario;
    Query.Close;
    Query.SQL.Clear;

    if not(pProduto > 0) then
    begin
      Query.SQL.Add('select coalesce(max(tb_inventario_item.invi_sequencia), 0) + 1 sequencial ');
      Query.SQL.Add('from tb_inventario_item                                                   ');
      Query.SQL.Add('where                                                                     ');
      Query.SQL.Add('  (tb_inventario_item.invi_empresa = :invi_empresa) and                   ');
      Query.SQL.Add('  (tb_inventario_item.invi_inventario = :invi_inventario) ');
    end
    else
    begin
      Query.SQL.Add('SELECT                                                         ');
      Query.SQL.Add('    COALESCE(                                                  ');
      Query.SQL.Add('        (SELECT invi_sequencia                                 ');
      Query.SQL.Add('         FROM tb_inventario_item                               ');
      Query.SQL.Add('         WHERE invi_empresa = :invi_empresa                    ');
      Query.SQL.Add('           AND invi_inventario = :invi_inventario              ');
      Query.SQL.Add('           AND invi_produto = :invi_produto),                  ');
      Query.SQL.Add('        (SELECT COALESCE(MAX(invi_sequencia), 0) + 1           ');
      Query.SQL.Add('         FROM tb_inventario_item                               ');
      Query.SQL.Add('         WHERE invi_empresa = :invi_empresa                    ');
      Query.SQL.Add('           AND invi_inventario = :invi_inventario)             ');
      Query.SQL.Add('    ) AS sequencial                                            ');
      Query.SQL.Add('FROM RDB$DATABASE;                                             ');
      Query.ParamByName('invi_produto').AsInteger := pProduto;
    end;

    Query.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('invi_inventario').AsInteger := pInventario;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirInventarioItem(pInventario: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMInventario.fdtrnsInventario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_inventario_item               ');
    Query.SQL.Add(' where (invi_empresa = :invi_empresa) and     ');
    Query.SQL.Add('       (invi_inventario = :invi_inventario)   ');
    Query.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('invi_inventario').AsInteger := pInventario;
    Query.ExecSQL;
    if (DMInventario.fdtrnsInventario.Active) then
      DMInventario.fdtrnsInventario.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarCalculoInventario(pInventario: Integer; pValor, pPreco:Currency; pZerar: Boolean = False);
var
  Query: TFDQuery;
  vQtde, vValor, vPreco: Currency;
  registro: TBookmark;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMInventario.fdtrnsInventario;

    registro := DMInventario.fdqryLISTA_INVENTARIO_ITEM.GetBookmark;
    DMInventario.fdqryLISTA_INVENTARIO_ITEM.DisableControls;
    DMInventario.fdqryLISTA_INVENTARIO_ITEM.First;

    while (not(DMInventario.fdqryLISTA_INVENTARIO_ITEM.Eof)) do
    begin
      if (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNIDADE.AsString <> 'S') then
      begin
        vQtde  := Trunc((DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_INVENTARIO.AsCurrency -
                        ((DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_INVENTARIO.AsCurrency *
                          DMInventario.fdqryTB_INVENTARIOINV_PERC_ESTOQUE.AsCurrency) / 100)));


      end
      else
      begin
        vQtde  := (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_INVENTARIO.AsCurrency -
                  ((DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_INVENTARIO.AsCurrency *
                  DMInventario.fdqryTB_INVENTARIOINV_PERC_ESTOQUE.AsCurrency) / 100));
      end;

      if (pZerar = True) then
        vQtde := 0
      else
      begin
        if vQtde < 0 then
          vQtde := 0;
      end;

      if (pPreco > 0) then
      begin
        if (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO_PRODUTO.AsCurrency > 0) then
        begin
          vPreco := (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO_PRODUTO.AsCurrency -
                    ((DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO_PRODUTO.AsCurrency *
                    DMInventario.fdqryTB_INVENTARIOINV_PERC_PRECO.AsCurrency) / 100));
        end
        else
        begin
          vPreco := (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO.AsCurrency -
                    ((DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO.AsCurrency *
                    DMInventario.fdqryTB_INVENTARIOINV_PERC_PRECO.AsCurrency) / 100));
        end;
      end
      else
      begin
        if (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO_PRODUTO.AsCurrency > 0) then
          vPreco := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO_PRODUTO.AsCurrency
        else
          vPreco := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO.AsCurrency;
      end;

      vValor := (vQtde * vPreco);

      Query.SQL.Clear;
      Query.SQL.Add(' UPDATE tb_inventario_item                                                      ');
      Query.SQL.Add(' SET tb_inventario_item.invi_qtde_calculado = :pQtde,                           ');
      Query.SQL.Add('     tb_inventario_item.invi_valor_calculado = :pValor,                         ');
      Query.SQL.Add('     tb_inventario_item.invi_unitario = :pUnitario                              ');
      Query.SQL.Add(' where                                                                          ');
      Query.SQL.Add('     ((tb_inventario_item.invi_empresa = :invi_empresa)                         ');
      Query.SQL.Add('   and                                                                          ');
      Query.SQL.Add('     (tb_inventario_item.invi_inventario = :invi_inventario)                    ');
      Query.SQL.Add('   and                                                                          ');
      Query.SQL.Add('     (tb_inventario_item.invi_produto = :invi_produto))                         ');

      Query.ParamByName('invi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
      Query.ParamByName('invi_inventario').AsInteger := pInventario;
      Query.ParamByName('invi_produto').AsInteger := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_PRODUTO.AsInteger;
      Query.ParamByName('pQtde').AsFloat := vQtde;
      Query.ParamByName('pValor').AsFloat := vValor;
      Query.ParamByName('pUnitario').AsFloat := vPreco;
      Query.ExecSQL;
      Query.Close;

      DMInventario.fdqryLISTA_INVENTARIO_ITEM.Next;
    end;
    // Comitar
    if (DMInventario.fdtrnsInventario.Active) then
      DMInventario.fdtrnsInventario.CommitRetaining;
  finally
    if (Registro <> nil) and (DMInventario.fdqryLISTA_INVENTARIO_ITEM.RecordCount > 0) then
    begin
      DMInventario.fdqryLISTA_INVENTARIO_ITEM.GotoBookmark(Registro);
      DMInventario.fdqryLISTA_INVENTARIO_ITEM.FreeBookmark(Registro);
    end;
    DMInventario.fdqryLISTA_INVENTARIO_ITEM.EnableControls;
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorInventario(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor nOTA fISCAL
    DMInventario.fdqryTB_INVENTARIO.OnCalcFields(DMInventario.fdqryTB_INVENTARIO);
    // ICMS
    DMInventario.fdqryTB_INVENTARIOINV_VALOR.AsCurrency := DMInventario.fdqryTB_INVENTARIOFC_VALOR_CALCULADO.AsCurrency;
  end;
end;

//function CalcularValorInventario(pInventario: Integer): Currency;
//var
//  Query: TFDQuery;
//begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMInventario.fdtrnsInventario;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' Select                                                                            ');
//    Query.SQL.Add('    sum(coalesce(tb_inventario_item.invi_valor_calculado, 0)) as valor_inventario  ');
//    Query.SQL.Add(' from tb_inventario_item                                                           ');
//    Query.SQL.Add(' where (invi_empresa = :invi_empresa) and                                          ');
//    Query.SQL.Add('       (invi_inventario = :invi_inventario)                                        ');
//    Query.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('invi_inventario').AsInteger := pInventario;
//    Query.Open;
//      Result := Query.FieldByName('valor_inventario').AsCurrency;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
//end;

function PodeGravar(): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMInventario.fdtrnsInventario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Select                                                                            ');
    Query.SQL.Add('    Count(*) as vTotReg                                                            ');
    Query.SQL.Add(' from tb_inventario_item                                                           ');
    Query.SQL.Add(' where ((invi_empresa = :invi_empresa) and                                         ');
    Query.SQL.Add('       (invi_inventario = :invi_inventario) and                                    ');
    Query.SQL.Add('       (invi_unitario = 0))                                                        ');
    Query.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('invi_inventario').AsInteger := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;
    Query.Open();
      Result := not(Query.FieldByName('vTotReg').AsInteger > 0);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarAcerto(pInventario, pQualEstoque, pAcao: string; pDataInventario: TDate);
var
  objProdutoMov: TProdutoItem;
  registro: TBookmark;
begin
  //Deleto a movimentacao que já existe
  if (pQualEstoque = 'D') then
    UClassProduto.ExcluirMovimentacaoEstoque('INVENTARIO', StrToInt(pInventario), 0, DMInventario.fdtrnsInventario)
  else
  if (pQualEstoque = 'L') then
    UClassProduto.ExcluirMovimentacaoEstoqueNF('INVENTARIO',
                                               StrToInt(pInventario),
                                               0,
                                               DMInventario.fdtrnsInventario);

  if (DMInventario.fdqryTB_INVENTARIOINV_GERAR_ACERTO.AsString <> 'N') then
  begin
    if (pAcao = 'A') or (pAcao = 'I') then
    begin
      registro := DMInventario.fdqryLISTA_INVENTARIO_ITEM.GetBookmark;
      DMInventario.fdqryLISTA_INVENTARIO_ITEM.DisableControls;
      DMInventario.fdqryLISTA_INVENTARIO_ITEM.First;

      while (not(DMInventario.fdqryLISTA_INVENTARIO_ITEM.Eof)) do
      begin
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'INVENTARIO';
          objProdutoMov.PrdmOrigemNumero     := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_INVENTARIO.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_CALCULADO.AsCurrency;
          objProdutoMov.PrdmDtLancamento     := getNow();
          objProdutoMov.PrdmDtMovimento      := pDataInventario;
          objProdutoMov.PrdmTipo             := 'ACE';
          objProdutoMov.PrdmHistorico        := 'ACERTO DE ESTOQUE INVENTARIO: '+ DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_INVENTARIO.AsString;
          objProdutoMov.PrdmCustoUN          := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO.AsCurrency;
          objProdutoMov.PrdmCusto            := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO.AsCurrency;

          // Incluir Movimentação para o Produto
          if (pQualEstoque = 'D') then
            UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMInventario.fdtrnsInventario)
          else
          if (pQualEstoque = 'L') then
            UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMInventario.fdtrnsInventario);

        finally
          FreeAndNil(objProdutoMov);
        end;

        DMInventario.fdqryLISTA_INVENTARIO_ITEM.Next;
      end;

      if (Registro <> nil) and (DMInventario.fdqryLISTA_INVENTARIO_ITEM.RecordCount > 0) then
      begin
        DMInventario.fdqryLISTA_INVENTARIO_ITEM.GotoBookmark(Registro);
        DMInventario.fdqryLISTA_INVENTARIO_ITEM.FreeBookmark(Registro);
      end;

      DMInventario.fdqryLISTA_INVENTARIO_ITEM.EnableControls;
    end;
  end;
end;

function RetornaDadosInventario(pInventario: Integer): TInventario;
var
  Query: TFDQuery;
  vInv: TInventario;
begin
  vInv := TInventario.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMInventario.fdtrnsInventario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_inventario.inv_id,                                 ');
    Query.SQL.Add('    tb_inventario.inv_data                                ');
    Query.SQL.Add('from tb_inventario                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_inventario.inv_empresa = :inv_empresa)          ');
    Query.SQL.Add('   and (tb_inventario.inv_id = :inv_id)                   ');
    Query.ParamByName('inv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('inv_id').AsInteger      := pInventario;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vInv.PInvId := Query.FieldByName('inv_id').AsInteger;
      vInv.PInvData := Query.FieldByName('inv_data').AsDateTime;
    end
    else
      vInv.PInvId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vInv;
end;

procedure AlterarStatusInventario(pInventario: Integer);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMInventario.fdtrnsInventario;

    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_inventario                              ');
    Query.SQL.Add(' SET tb_inventario.inv_status = :inv_status        ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('     (tb_inventario.inv_empresa = :inv_empresa)    ');
    Query.SQL.Add('   and                                             ');
    Query.SQL.Add('     (tb_inventario.inv_id = :inv_id)              ');

    Query.ParamByName('inv_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('inv_id').AsInteger := pInventario;
    Query.ParamByName('inv_status').AsString := UpCase('F');
    Query.ExecSQL;
    Query.Close;

    // Comitar
    if (DMInventario.fdtrnsInventario.Active) then
      DMInventario.fdtrnsInventario.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ImportarRegistro74(pCaminho: string);
var
  vHint: THintWindow;
  vLinha: string;
  vCodigo: Integer;
  vQtde, vValor: Currency;
  var arq: TextFile;
begin
  try
    vCodigo := 0;
    vQtde := 0;
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE. IMPORTANDO REGISTRO 74...', 100);
    AssignFile(arq, pCaminho);
    Reset(arq); { abre o arquivo texto para leitura }
    while (not Eof(arq)) do { enquanto não atingir a marca de final de arquivo }
    begin
      Readln(arq, vLinha); { lê uma linha, com os dados de um aluno, do arquivo }

      if Trim(Copy(vLinha, 01, 02)) = '74' then
      begin
        vCodigo := StrToIntDef(Trim(Copy(vLinha, 11, 14)), 0);
        vQtde := StrToCurrDef(Trim(Copy(vLinha, 25, 13)), 0) / 1000;
        vValor := StrToCurrDef(Trim(Copy(vLinha, 38, 13)), 0) / 100;

        UClassInventario.IncluirInventarioItem74(vCodigo, vQtde, vValor);
      end;
    end;
  finally
    CloseFile(arq);
    FreeAndNil(vHint);
  end;
end;

procedure IncluirInventarioItem74(pProduto: Integer; pQtde, pValor: Currency);
var
  Query: TFDQuery;
  registro: TBookmark;
  vPreco, vValor, vCalculado: Currency;
  vProduto: TProduto;
begin
  vProduto := UClassProduto.RetornarDadosProduto(pProduto);
  try
    if (vProduto.PrdID > 0) then
    begin    
      // Incluir Produtos no inventário
      Query := TFDQuery.Create(nil);
      try
        Query.Connection := DmBase.fdconBase;
        Query.Transaction := DMInventario.fdtrnsInventario;

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_inventario_item (invi_empresa,             ');
        Query.SQL.Add('                                invi_inventario,          ');
        Query.SQL.Add('                                invi_sequencia,           ');
        Query.SQL.Add('                                invi_produto,             ');
        Query.SQL.Add('                                invi_unidade,             ');
        Query.SQL.Add('                                invi_unitario,            ');
        Query.SQL.Add('                                invi_unitario_produto,    ');
        Query.SQL.Add('                                invi_valor_inventario,    ');
        Query.SQL.Add('                                invi_valor_calculado,     ');
        Query.SQL.Add('                                invi_qtde_inventario,     ');
        Query.SQL.Add('                                invi_fracionado,          ');
        Query.SQL.Add('                                invi_qtde_calculado)      ');
        Query.SQL.Add('values (                        :invi_empresa,            ');
        Query.SQL.Add('                                :invi_inventario,         ');
        Query.SQL.Add('                                :invi_sequencia,          ');
        Query.SQL.Add('                                :invi_produto,            ');
        Query.SQL.Add('                                :invi_unidade,            ');
        Query.SQL.Add('                                :invi_unitario,           ');
        Query.SQL.Add('                                :invi_unitario_produto,   ');
        Query.SQL.Add('                                :invi_valor_inventario,   ');
        Query.SQL.Add('                                :invi_valor_calculado,    ');
        Query.SQL.Add('                                :invi_qtde_inventario,    ');
        Query.SQL.Add('                                :invi_fracionado,         ');
        Query.SQL.Add('                                :invi_qtde_calculado)     ');

        Query.ParamByName('invi_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
        Query.ParamByName('invi_inventario').AsInteger        := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;
        Query.ParamByName('invi_sequencia').AsInteger         := SequencialInventarioItem(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger);
        Query.ParamByName('invi_produto').AsInteger           := vProduto.PrdID;
        Query.ParamByName('invi_unidade').AsString            := vProduto.PrdUNVenda;

        Query.ParamByName('invi_qtde_inventario').AsFloat  := pQtde;
        Query.ParamByName('invi_fracionado').AsString := UClassUnidadeMedida.RetornarDadosUnidadeMedida(vProduto.PrdUNVenda).UnFracionado;

        //Verifico se vou importar o estoque atual
        if (DMInventario.fdqryTB_INVENTARIOINV_IMPORTAR_ESTOQUE_ATUAL.AsString = 'S') then
        begin
          //Faço o calculo da quantidade
          Query.ParamByName('invi_qtde_calculado').AsFloat := pQtde;
        end;

        vPreco := 0;
        vValor := 0;
        vCalculado := 0;

        vPreco := (pValor / pQtde);
        vValor := (pQtde * vPreco);
        vCalculado := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);

        Query.ParamByName('invi_unitario').AsCurrency         := vPreco;
        Query.ParamByName('invi_unitario_produto').AsCurrency := vPreco;
        Query.ParamByName('invi_valor_inventario').AsCurrency := vValor;
        Query.ParamByName('invi_valor_calculado').AsCurrency  := vCalculado;

        Query.ExecSQL;
        Query.Close;
      finally
        FreeAndNil(Query);
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure ImportarRegistroH10(pCaminho: string);
var
  vHint: THintWindow;
  vLinha: string;
  vCodigo: Integer;
  vQtde, vValor: Currency;
  arq: TextFile;
  LinhaSPED: string;
  Colunas: TArray<string>;
  i: Integer;
begin
  try
    vCodigo := 0;
    vQtde := 0;
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE. IMPORTANDO REGISTRO H10...', 100);
    AssignFile(arq, pCaminho);
    Reset(arq); { abre o arquivo texto para leitura }
    while (not Eof(arq)) do { enquanto não atingir a marca de final de arquivo }
    begin
      Readln(arq, vLinha); { lê uma linha, com os dados de um aluno, do arquivo }

      if Trim(Copy(vLinha, 02, 04)) = 'H010' then
      begin

        Colunas := SepararColunasSPED(vLinha);

        for i := Low(Colunas) to High(Colunas) do
         LinhaSPED := Colunas[i];

        vCodigo := StrToIntDef(Colunas[1], 0);
        vQtde := StrToFloatDef(Colunas[3], 0);
        vValor := StrToFloatDef(Colunas[5], 0);

        UClassInventario.IncluirInventarioItemh10(vCodigo, vQtde, vValor);
      end;
    end;
  finally
    CloseFile(arq);
    FreeAndNil(vHint);
  end;
end;

procedure IncluirInventarioItemH10(pProduto: Integer; pQtde, pValor: Currency);
var
  Query: TFDQuery;
  registro: TBookmark;
  vPreco, vValor, vCalculado: Currency;
  vProduto: TProduto;
begin
  vProduto := UClassProduto.RetornarDadosProduto(pProduto);
  try
    try
      if (vProduto.PrdID > 0) then
      begin
        // Incluir Produtos no inventário
        Query := TFDQuery.Create(nil);
        try
          Query.Connection := DmBase.fdconBase;
          Query.Transaction := DMInventario.fdtrnsInventario;

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('update or insert into TB_INVENTARIO_ITEM (INVI_EMPRESA, INVI_INVENTARIO, INVI_SEQUENCIA, INVI_PRODUTO, INVI_UNIDADE,  ');
          Query.SQL.Add('                                          INVI_UNITARIO, INVI_VALOR_INVENTARIO, INVI_VALOR_CALCULADO,                 ');
          Query.SQL.Add('                                          INVI_QTDE_INVENTARIO, INVI_QTDE_CALCULADO, INVI_FRACIONADO,                 ');
          Query.SQL.Add('                                          INVI_UNITARIO_PRODUTO)                                                      ');
          Query.SQL.Add('values (:INVI_EMPRESA, :INVI_INVENTARIO, :INVI_SEQUENCIA, :INVI_PRODUTO, :INVI_UNIDADE, :INVI_UNITARIO,               ');
          Query.SQL.Add('        :INVI_VALOR_INVENTARIO, :INVI_VALOR_CALCULADO, :INVI_QTDE_INVENTARIO, :INVI_QTDE_CALCULADO, :INVI_FRACIONADO, ');
          Query.SQL.Add('        :INVI_UNITARIO_PRODUTO)                                                                                       ');
          Query.SQL.Add('matching (INVI_EMPRESA, INVI_INVENTARIO, INVI_PRODUTO)                                                                ');

          Query.ParamByName('invi_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
          Query.ParamByName('invi_inventario').AsInteger        := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;

          Query.ParamByName('invi_sequencia').AsInteger         := SequencialInventarioItem(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger,
                                                                                            vProduto.PrdID);

          Query.ParamByName('invi_produto').AsInteger           := vProduto.PrdID;
          Query.ParamByName('invi_unidade').AsString            := vProduto.PrdUNVenda;

          Query.ParamByName('invi_qtde_inventario').AsFloat  := pQtde;
          Query.ParamByName('invi_fracionado').AsString := UClassUnidadeMedida.RetornarDadosUnidadeMedida(vProduto.PrdUNVenda).UnFracionado;

          //Verifico se vou importar o estoque atual
          if (DMInventario.fdqryTB_INVENTARIOINV_IMPORTAR_ESTOQUE_ATUAL.AsString = 'S') then
          begin
            //Faço o calculo da quantidade
            Query.ParamByName('invi_qtde_calculado').AsFloat := pQtde;
          end;

          vPreco := 0;
          vValor := 0;
          vCalculado := 0;

          vPreco := (pValor / pQtde);
          vValor := (pQtde * vPreco);
          vCalculado := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);

          Query.ParamByName('invi_unitario').AsCurrency         := vPreco;
          Query.ParamByName('invi_unitario_produto').AsCurrency := vPreco;
          Query.ParamByName('invi_valor_inventario').AsCurrency := vValor;
          Query.ParamByName('invi_valor_calculado').AsCurrency  := vCalculado;

          Query.ExecSQL;
          Query.Close;
        finally
          FreeAndNil(Query);
        end;
      end;
    except

    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

function SepararColunasSPED(ALinha: string): TArray<string>;
begin
  // Remove os pipes iniciais e finais e separa os dados pelo delimitador '|'
  Result := ALinha.Trim(['|']).Split(['|']);
end;

procedure GerarNotaFiscal(objInventario: TInventario);
var
  i, x, vNumNota: Integer;
  pAbertura, pAberturaNota: TParametro;
  pObjCliente: TCliente;
  pObjNCMTributacao: TNCMTributo;
  vProduto: TProduto;
begin
  // Abrir Query Lista Itens

  pAbertura.pInteger01 := DMInventario.fdqryLISTA_INVENTARIOINV_ID.AsInteger;
  UClassInventario.AbrirQueryItens(pAbertura);

  DMInventario.fdqryLISTA_INVENTARIO_ITEM.DisableControls;

  try
    if (DMInventario.fdqryLISTA_INVENTARIO_ITEM.RecordCount > 0) then
    begin
      DMInventario.fdqryLISTA_INVENTARIO_ITEM.FetchAll;
      DMInventario.fdqryLISTA_INVENTARIO_ITEM.First;
      i := 0;
      x := 0;

      ConstruiSplash('Gerando nota(s) Fiscal(is)', 'V', True);
      FrmSplash.pbProgresso.Position := 1;
      FrmSplash.pbProgresso.Properties.Min := 1;
      FrmSplash.pbProgresso.Properties.Max := DMInventario.fdqryLISTA_INVENTARIO_ITEM.RecordCount;


      while not(DMInventario.fdqryLISTA_INVENTARIO_ITEM.Eof) do
      begin
        vProduto := UClassProduto.RetornarDadosProduto(DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_PRODUTO.AsInteger);
        try
          Inc(i);
          Inc(x);
          FrmSplash.pbProgresso.Position := x;
          FrmSplash.pbProgresso.Refresh;

          if (i = 1) then
            pAberturaNota.pInteger01 := GerarCapaNotaFiscal(objInventario);

          // Inserir Nota Fiscal Item
          UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAberturaNota);
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := vProduto.PrdID;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := vProduto.PrdDescricao;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_CALCULADO.AsFloat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO.AsFloat /
                                                                                       DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_CALCULADO.AsFloat;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := vProduto.PrdFatorConv;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := vProduto.PrdQtdeConversao;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO.AsFloat             := UClassProduto.RetornarCustoDia(DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_PRODUTO.AsInteger); //Query.FieldByName('pevi_custo').AsFloat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString          := DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_UNIDADE.AsString;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := vProduto.PrdTipoProduto;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString              := vProduto.PrdNCM;

          // Tributação Produto
          UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto, objInventario.InvCFOP);
        finally
          FreeAndNil(vProduto);
        end;

        UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');

        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

        DMInventario.fdqryLISTA_INVENTARIO_ITEM.Next;

        if (objInventario.InvQtdeItens = i) then
        begin
          i := 0;
          if not(DMInventario.fdqryLISTA_INVENTARIO_ITEM.Eof) then
          begin
            UClassNotaFiscalEmitida.IniciarCadastro('A', pAberturaNota);
            UClassNotaFiscalEmitida.AtualizarQueryListaItens(pAberturaNota);
            UClassNotaFiscalEmitida.CalcularValorNotaFiscal('A');

              // Jogar valor da venda no total a receber para gerar financeiro
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency +
                                                                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency;
            UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'A');
          end;
        end;
      end;
    end;
  finally
    if (i < objInventario.InvQtdeItens) then
    begin
      i := 0;
      if (DMInventario.fdqryLISTA_INVENTARIO_ITEM.Eof) then
      begin
        UClassNotaFiscalEmitida.IniciarCadastro('A', pAberturaNota);
        UClassNotaFiscalEmitida.AtualizarQueryListaItens(pAberturaNota);
        UClassNotaFiscalEmitida.CalcularValorNotaFiscal('A');

          // Jogar valor da venda no total a receber para gerar financeiro
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency +
                                                                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency;
        UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'A');
      end;
    end;

    DMInventario.fdqryLISTA_INVENTARIO_ITEM.EnableControls;
    DestruirSplash;
  end;
end;

function GerarCapaNotaFiscal(objInventario: TInventario): integer;
var
  vAbertura: TParametro;
  vNatOp: TNaturezaOperacao;
begin
  try
    vAbertura.pString01 := 'INVENTARIO';
    UClassNotaFiscalEmitida.IniciarCadastro('I', vAbertura);
    Result := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    vAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '55';
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := TGlobal.GetInstance.EmpnSerieNFe;

    //aqui gero o número da nota mediante a configuração se vai tirar a nota depois do faturamento
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);

    vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(objInventario.InvNatOperacao);// UClassNaturezaOperacao.RetornarNatOpPadrao();
    try
      if (vNatOp.NopId <= 0) then
        raise Exception.Create('Não foi encontrado Natureza de Operaação Padrão - VERIFIQUE!');
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger     := vNatOp.NopId;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString          := vNatOp.NopTipo;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency        := vNatOp.NopAliqCreditoIcms;
    finally
      FreeAndNil(vNatOp);
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger               := objInventario.InvCliente;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime           := getNow;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString             := '9';

    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'I');

    UClassNotaFiscalEmitida.IniciarCadastro('A', vAbertura);
  except
    on E : Exception do
    begin
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Rollback;

//      UClassPedidoVenda.ExcluirNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      raise Exception.Create(e.Message);
    end;
  end;
end;

end.
