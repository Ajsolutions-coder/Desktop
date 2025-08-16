unit UClassCotacao;

interface

uses UClassGlobal, UDMBase, SysUtils, Classes, StrUtils, db, FireDAC.Comp.Client, Controls, ComObj, Clipbrd, Graphics, System.Variants, Excel2000, Forms, ShellApi, Windows;

type
  TCotacao = Class
  Protected
    FCotEmpresa: Integer;
    FCotID: Integer;
    FCotDtEmissao: TDate;
    FCotFornecedor: Integer;
    FCotStatus: String;
    FCotTipoData: String;
    FCotDtinicial: TDate;
    FCotDtFinal: TDate;
  Published
    property CotEmpresa          : Integer   read FCotEmpresa           write FCotEmpresa;
    property CotID               : Integer   read FCotID                write FCotID;
    property CotDtEmissao        : TDate     read FCotDtEmissao         write FCotDtEmissao;
    property CotFornecedor       : Integer   read FCotFornecedor        write FCotFornecedor;
    property CotStatus           : String    read FCotStatus            write FCotStatus;
    property CotTipoData         : String    read FCotTipoData          write FCotTipoData;
    property CotDtinicial        : TDate     read FCotDtinicial         write FCotDtinicial;
    property CotDtFinal          : TDate     read FCotDtFinal           write FCotDtFinal;

   class procedure AbrirQueryLista;
   class procedure FecharQueryLista();
   class procedure FiltrarQuery(pObjCotacao: TCotacao; pFiltro: String = ''; pOrder: String = '');
   class procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
   class procedure FinalizarCadastro(Botao, Acao: string);
   class procedure AbrirQuery(pAbertura: TParametro);
   class procedure AbrirQueryLookups(pAcao: String);
   class procedure FecharQueryLookups();
   class procedure OnCalcFields();
   class procedure CalcularValor(Acao: string);
   class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
   class function GerarPedidosCompras(pCotacao: Integer): Boolean;
   class procedure AbrirPedidoCompra(pCotacao: Integer);
   class function GerarPlanilhaExcel(): Boolean;
   class procedure AbrirPlanilhaExcel(pPlanilha: String);

  End;

  var
    QryAnterior, QryNovo: TFDQuery;
     vAcaoManutencao: String;


implementation

{ TCotacao }

uses UDMCotacao, UClassAuditoria, UManCotacao, UClassCotacaoItem,
  UClassCotacaoProposta, UClassRegistroUtilizado, UClassPedidoCompra,
  UDMPedidoCompra, UClassCotacaoConf, UClassCotacaoFornecedor;

class function TCotacao.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Cotacao');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');

  if not(UClassRegistroUtilizado.VerificarRegistro('COTACAO', IntToStr(pAbertura.pInteger01), pAcao)) then
    Exit;

  TCotacaoConf.AbrirQuery;
  if not(DMCotacao.fdqryTB_COTACAO_CONFCOTC_ID.AsInteger > 0) then
    raise Exception.Create('Cotação não configurada.' + sLineBreak + 'É necessário configurar a cotação.');

  try
    FrmManCotacao := TFrmManCotacao.Create(AOwner, pAcao, pAbertura);
    if (FrmManCotacao.ShowModal = mrOk) then
      result := FrmManCotacao.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManCotacao);
  end;
end;

class procedure TCotacao.AbrirPedidoCompra(pCotacao: Integer);
begin
  DMCotacao.fdqryLISTA_PEDIDO_COMPRA.Close;
  DMCotacao.fdqryLISTA_PEDIDO_COMPRA.ParamByName('PDC_EMPRESA').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_PEDIDO_COMPRA.ParamByName('PDC_COTACAO').Asinteger := pCotacao;
  DMCotacao.fdqryLISTA_PEDIDO_COMPRA.Open();
end;

class procedure TCotacao.AbrirPlanilhaExcel(pPlanilha: String);
var
  Pdir: PChar;
begin
  if not(FileExists(pPlanilha)) then
    raise Exception.Create('Planilha não encontrada: ' + sLineBreak + pPlanilha);
  GetMem(pDir, 256);
  StrPCopy(pDir, pPlanilha);
  ShellExecute(0, nil, Pchar(pPlanilha), nil, Pdir, SW_SHOWMAXIMIZED);
  FreeMem(pdir, 256);
end;

class procedure TCotacao.AbrirQuery(pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO.Close;
  DMCotacao.fdqryTB_COTACAO.ParamByName('cot_empresa').AsInteger := TGlobal.GetInstance.EmpId;;
  DMCotacao.fdqryTB_COTACAO.ParamByName('cot_id').AsInteger := pAbertura.pInteger01;
  DMCotacao.fdqryTB_COTACAO.Open;
  TCotacaoItem.AbrirQueryLista(pAbertura);
  pAbertura.pInteger02 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_ID.AsInteger;
  TCotacaoProposta.AbrirQueryLista(pAbertura);
end;

class procedure TCotacao.AbrirQueryLista;
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
  DMCotacao.fdqryLISTA_COTACAO.ParamByName('cot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO.Open();
end;

class procedure TCotacao.AbrirQueryLookups(pAcao: String);
begin

end;

class procedure TCotacao.CalcularValor(Acao: string);
var
  Query: TFDQuery;
begin
  if (Acao <> 'I') and (Acao <> 'A') then
    exit;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select count(tb_cotacao_item.coti_id) as qtde_itens,   ');
    Query.SQL.Add('        sum(tb_cotacao_item.coti_valor_total_atual) as valor_custo   ');
    Query.SQL.Add(' from tb_cotacao_item          ');
    Query.SQL.Add(' where                                ');
    Query.SQL.Add('      (coti_cotacao = :coti_cotacao)  ');
    Query.ParamByName('coti_cotacao').AsInteger := DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger;
    Query.Open;
    DMCotacao.fdqryTB_COTACAOCOT_QTDE_PRODUTOS.AsInteger := Query.FieldByName('qtde_itens').AsInteger;
    DMCotacao.fdqryTB_COTACAOCOT_VALOR_CUSTO.AsCurrency  := Query.FieldByName('valor_custo').AsCurrency;
    Query.Close;

    Query.SQL.Clear;
    Query.SQL.Add(' select count(tb_cotacao_proposta.cotp_id) as qtde_propostas   ');
    Query.SQL.Add(' from tb_cotacao_proposta          ');
    Query.SQL.Add(' where                                ');
    Query.SQL.Add('      (cotp_cotacao = :cotp_cotacao)  ');
    Query.ParamByName('cotp_cotacao').AsInteger := DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger;
    Query.Open;
    DMCotacao.fdqryTB_COTACAOCOT_QTDE_PROPOSTAS.AsInteger := Query.FieldByName('qtde_propostas').AsInteger;

    Query.SQL.Clear;
    Query.SQL.Add(' select count(tb_pedido_compra.pdc_valor_pedido) as valor_pedido   ');
    Query.SQL.Add(' from tb_pedido_compra                                             ');
    Query.SQL.Add(' where                                                            ');
    Query.SQL.Add('      (pdc_cotacao = :pdc_cotacao)                               ');
    Query.ParamByName('pdc_cotacao').AsInteger := DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger;
    Query.Open;
    DMCotacao.fdqryTB_COTACAOCOT_VALOR_PEDIDO.AsCurrency := Query.FieldByName('valor_pedido').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TCotacao.FecharQueryLista;
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
end;

class procedure TCotacao.FecharQueryLookups;
begin

end;

class procedure TCotacao.FiltrarQuery(pObjCotacao: TCotacao; pFiltro,
  pOrder: String);
var
  SqlPadrao: String;
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCotacao.fdqryLISTA_COTACAO);
  DMCotacao.fdqryLISTA_COTACAO.SQL.Clear;
  DMCotacao.fdqryLISTA_COTACAO.SQL.Add(SqlPadrao);
  DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' where (tb_cotacao.cot_empresa = :cot_empresa) ');

  DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and  (tb_cotacao.cot_id > 0)');

  if (pObjCotacao.CotStatus <> EmptyStr) then
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and (tb_cotacao.cot_status = ' + QuotedStr(pObjCotacao.CotStatus) + ')' );

  if (pObjCotacao.CotFornecedor > 0) then
  begin
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and (tb_cotacao.cot_id in( select       ');
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add('     tb_cotacao_fornecedor.cotf_cotacao  ');
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' from tb_cotacao_fornecedor              ');
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' where                                   ');
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add('    (tb_cotacao_fornecedor.cotf_fornecedor = ' + IntToStr(pObjCotacao.CotFornecedor) + ')');
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add('                           ) ');
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add('     ) ');
  end;


  if ((pObjCotacao.CotDtFinal  > 0) and (pObjCotacao.CotDtFinal >= pObjCotacao.CotDtInicial)) then
  begin
    //Data Emissao
    if (pObjCotacao.CotTipoData = 'E') then
      DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and (tb_cotacao.cot_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjCotacao.CotDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjCotacao.CotDtFinal) + ')' );
    //Data Faturamento
    if (pObjCotacao.CotTipoData = 'L') then
      DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and (tb_cotacao.cot_dt_limite between ' + TGlobal.GetInstance.DataSQL(pObjCotacao.CotDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjCotacao.CotDtFinal) + ')' );
    //Data Entrega
    if (pObjCotacao.CotTipoData = 'F') then
      DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and (tb_cotacao.cot_dt_fechamento between ' + TGlobal.GetInstance.DataSQL(pObjCotacao.CotDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjCotacao.CotDtFinal) + ')' );
  end;

  if (pFiltro <> EmptyStr) then
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(pOrder)
  else
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' order by tb_cotacao.cot_id desc');
  DMCotacao.fdqryLISTA_COTACAO.ParamByName('cot_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO.Open();
end;

class procedure TCotacao.FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  vPedido: Integer;
begin
  vPedido := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMCotacao.fdqryTB_COTACAOCOT_ID.AsString;
    vDesc := 'COTAÇÃO: ' + DMCotacao.fdqryTB_COTACAOCOT_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais
      Self.CalcularValor(Acao);
    end
    else
    if (Acao = 'C') then
    begin
        // Coloca Query em Edição e muda Status para CANCELADO
        DMCotacao.fdqryTB_COTACAO.Edit;
        DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString := 'C';
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Itens
      TCotacaoProposta.ExcluirCotacaoPropostas(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger);
      TCotacaoItem.ExcluirCotacaoItem(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger);
      TCotacaoFornecedor.ExcluirCotacaoFornecedores(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger);
      // Excluir Nota Fiscal
      DMCotacao.fdqryTB_COTACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if ((Acao = 'R') or (Acao = 'N')) then  Acao := 'A';
      QryNovo := DMCotacao.fdqryTB_COTACAO;
      UClassAuditoria.AuditarQuery('TB_COTACAO', 'COTACAO', vPedidoId, vDesc, Acao, getNow, QryAnterior, QryNovo, DMCotacao.fdtrnsCotacao, TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO.Post;
    // Comitar e fechar Transação
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'N') then
    begin
      if (not(DMCotacao.fdqryTB_COTACAO.Active)) then
        Exit;
      // Excluir Itens
      TCotacaoFornecedor.ExcluirCotacaoFornecedores(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger);
      TCotacaoProposta.ExcluirCotacaoPropostas(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger);
      TCotacaoItem.ExcluirCotacaoItem(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger);


      // Excluir Demonstrativo
      DMCotacao.fdqryTB_COTACAO.Delete;
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.Commit;

      TGlobal.GetInstance.DeletarID('TB_COTACAO', vPedido, False);
    end
    else
    begin
      if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit]) then
        DMCotacao.fdqryTB_COTACAO.Cancel;
      if (DMCotacao.fdtrnsCotacao.Active) then
        DMCotacao.fdtrnsCotacao.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
//  UClassPedidoCompra.FecharQueryListaItens;
  // Fechar Query Manutenção
  DMCotacao.fdqryTB_COTACAO.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

class function TCotacao.GerarPedidosCompras(pCotacao: Integer): Boolean;
var
  QueryItens: TFDQuery;
  vFornecedor: Integer;
  vAberturaCompra: TParametro;
  vTotalItem: Currency;
begin
  vFornecedor := 0;
  QueryItens := TFDQuery.Create(nil);
  try
    QueryItens.Connection := DMBase.fdconBase;
    QueryItens.Transaction := DMCotacao.fdtrnsCotacao;
    QueryItens.Close;
    // Exclui todos os itens
    QueryItens.Close;
    QueryItens.SQL.Clear;
    QueryItens.SQL.Add(' select                                                    ');
    QueryItens.SQL.Add('     tb_cotacao_proposta.*,                                ');
    QueryItens.SQL.Add('     tb_produto.prd_descricao,                             ');
    QueryItens.SQL.Add('     tb_produto.prd_tipo_produto,                          ');
    QueryItens.SQL.Add('     tb_produto.prd_referencia                             ');
    QueryItens.SQL.Add(' from tb_cotacao_proposta                                  ');
    QueryItens.SQL.Add(' left outer join tb_produto on (tb_cotacao_proposta.cotp_produto = tb_produto.prd_id) ');
    QueryItens.SQL.Add(' where (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)  ');
    QueryItens.SQL.Add('   and (tb_cotacao_proposta.cotp_vencedor = ''S'')         ');
    QueryItens.SQL.Add(' order by tb_cotacao_proposta.cotp_fornecedor              ');
    QueryItens.ParamByName('cotp_cotacao').AsInteger := pCotacao;
    QueryItens.Open;
    QueryItens.FetchAll;
    QueryItens.First;

    while not(QueryItens.Eof) do
    begin
      // se alterou fornecedor inclui compra
      if (QueryItens.FieldByName('cotp_fornecedor').Asinteger <> vFornecedor) then
      begin
        vFornecedor := QueryItens.FieldByName('cotp_fornecedor').Asinteger;
        InitParametro(vAberturaCompra);
        vAberturaCompra.pTransacao := DMCotacao.fdtrnsCotacao;
        UClassPedidoCompra.IniciarCadastro('I', vAberturaCompra);
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.Asinteger := vFornecedor;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_COTACAO.Asinteger := pCotacao;
      end;
      vAberturaCompra.pTransacao := DMCotacao.fdtrnsCotacao;
      vAberturaCompra.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.Asinteger;
      UClassPedidoCompra.IniciarCadastroItem('I', vAberturaCompra);
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger         := QueryItens.FieldByName('cotp_produto').AsInteger;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := QueryItens.FieldByName('cotp_quantidade').AsFloat;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := QueryItens.FieldByName('cotp_valor_unitario').AsCurrency;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := QueryItens.FieldByName('prd_descricao').AsString;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString       := QueryItens.FieldByName('prd_referencia').AsString;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString     := QueryItens.FieldByName('prd_tipo_produto').AsString;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString          := QueryItens.FieldByName('cotp_un').AsString;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString  := QueryItens.FieldByName('cotp_fator_conversao').AsString;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat    := QueryItens.FieldByName('cotp_qtde_conversao').AsFloat;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat      := QueryItens.FieldByName('cotp_qtde_convertido').AsFloat;
      vTotalItem := TGlobal.GetInstance.Arredondar((DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat
                                                  * DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsFloat), 2);
      TCotacaoItem.AtualizarDadosVencedor(pCotacao,
                                          QueryItens.FieldByName('cotp_item').Asinteger,
                                          vFornecedor,
                                          QueryItens.FieldByName('cotp_qtde_convertido').AsFloat,
                                          QueryItens.FieldByName('cotp_valor_unit_convertido').AsFloat,
                                          vTotalItem);

      UClassPedidoCompra.FinalizarCadastroItem('CON', 'I');

      QueryItens.Next;

      // se alterou fornecedor Finaliza
      if (QueryItens.Eof) or (QueryItens.FieldByName('cotp_fornecedor').Asinteger <> vFornecedor) then
      begin
        DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
        UClassPedidoCompra.FinalizarCadastro('CON', 'I');
      end;

    end;
    // Alterar Status da cotação
    DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString := 'F';
    DMCotacao.fdqryTB_COTACAOCOT_DT_FECHAMENTO.AsDateTime := getDate;
  finally
    FreeAndNil(QueryItens);
  end;
end;

class function TCotacao.GerarPlanilhaExcel: Boolean;
var
  objExcel,Sheet,Chart,s : Variant;
  cTitulo : string;
  i : integer;

begin
  //OBS: Voce deve usar a Clausula ComObj no USES para usar o EXCEL
  // Utilize também a Clausula Clipbrd pois neste exemplo faremos uso da memória

  // Cria uma instancia para utilizar o Excel
  cTitulo := 'Cotação';
  objExcel := CreateOleObject('Excel.Application');
  objExcel.Visible := True;
  objExcel.Caption := cTitulo;

  // Caso queria abrir uma planilha ao invéz de gera-la use os comandos abaixo
  //objExcel.Workbooks.Open('c:\teste.xls');
  //Sheet := objExcel.Workbooks[1].WorkSheets[cTitulo];
  // Daqui em diante os comandos na Planilha são os mesmos do resto do Exemplo
  //Sheet.Range['A1','Z70'].Replace('Nome','Alterado');

  // Adiciona planilha(sheet)
  objExcel.Workbooks.Add;
  objExcel.Workbooks[1].Sheets.Add;
  objExcel.Workbooks[1].WorkSheets[1].Name := cTitulo;
  objExcel.Cells.Select; // Seleciona a planilha
  objExcel.Cells.Locked := True; // Retira a proteção
  objExcel.Cells.FormulaHidden := True; // Retira a proteção

  Sheet := objExcel.Workbooks[1].WorkSheets[cTitulo];

  objExcel.Cells.Select;
  objExcel.Cells.Interior.Color := $00F4F4F4;
  objExcel.Cells.Interior.Pattern := xlSolid;
  objExcel.Cells.Interior.PatternColorIndex := xlAutomatic;

  // É possivel copiar um valor da memória diretamente para a planilha
  // mas como não se tem controle de onde ele será colado, este processo pode
  // ser meio inconveniente
  //Clipboard.AsText := 'Linha Copiada para Memória';
  //Sheet.paste;

  // Nota:
  // Pode-se preencher as linhas usando o comando abaixo, desta forma vc usaria
  // a planilha como se ela fosse uma Array, em alguns casos pode ser interessante
  // mas no geral considero bem mais trabalhoso, abaixo demonstro outra forma de trabalho
  // usando o RANGE que torna o trabalho bem mais simples
  //Sheet.Cells[1,1] := 'Coluna[1,1]';

  // Preenchendo as Colunas
  // Usando o RANGE vc pode preencher várias colunas ao mesmo tempo usando ['A1','A10']
  // Ou preencher apenas uma usando ['A1'], isso torna o processo ágil e simples

    // Define o tamanho das Colunas (basta fazer em uma delas e as demais serão alteradas)
//  Sheet.Range['B1','C1' ].ColumnWidth := 27;
//  Sheet.Range['B1','C1' ].RowHeight := 25;
//  Sheet.Range['D1'].ColumnWidth := 16;

  // CABEÇALHO  ..................................................................................
  Sheet.Range['A2'] := 'Cotação:';
  Sheet.Range['B2'] := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  Sheet.Range['A3'] := 'Data Emissão:';
  Sheet.Range['B3'] := DMCotacao.fdqryTB_COTACAOCOT_DT_EMISSAO.AsDateTime;
  Sheet.Range['A4'] := 'Data Limite:';
  Sheet.Range['B4'] := DMCotacao.fdqryTB_COTACAOCOT_DT_LIMITE.AsDateTime;
  Sheet.Range['A5'] := 'Fornecedor:';
  Sheet.Range['B5'] := '00001';
  Sheet.Range['C5'] := 'Nome do Fornecedor 123456 123456 123456 123456 123456 132456';

//  Sheet.Range['A2','C5'].font.name := 'Verdana'; // Fonte
  Sheet.Range['A2','C5'].font.size := 12; // Tamanho da Fonte
  Sheet.Range['A2','A5'].font.bold := true; // Negrito
  Sheet.Range['A2','A5'].font.italic := true; // Italico
  Sheet.Range['A2','C5'].Interior.Color := $00FEFEFE; // Cor da Célula
  Sheet.Range['A2','A5'].Interior.Color := $00ffcf9c; // Cor da Célula

  // Adiciona Grade nas Colunas
  Sheet.Range['A2','C5'].Borders.LineStyle := 1;
  Sheet.Range['A2','C5'].Borders.Weight := 2;
  Sheet.Range['A2','C5'].Borders.ColorIndex := 1;


  Sheet.Range['B2'].HorizontalAlignment := 3;
  Sheet.Range['B3'].HorizontalAlignment := 3;
  Sheet.Range['B4'].HorizontalAlignment := 3;
  Sheet.Range['B5'].HorizontalAlignment := 3;

  // PRENCHIMENTO USUARIO  ..................................................................................
  Sheet.Range['A7'] := 'Responsável:';
  Sheet.Range['B7'].Select;
  Sheet.Range['B7'].Locked := False;

  Sheet.Range['A8'] := 'Dias para entrega:';
  Sheet.Range['A9'] := 'Prazo pagamento:';
  Sheet.Range['B8','B9'].Select;
  Sheet.Range['B8','B9'].Locked := False;

  Sheet.Range['B7:C7'].Mergecells := True;
  Sheet.Range['A7','C7'].Borders.LineStyle := 1;
  Sheet.Range['A7','C7'].Borders.Weight := 2;
  Sheet.Range['A7','C7'].Borders.ColorIndex := 1;

  Sheet.Range['A7','B9'].Borders.LineStyle := 1;
  Sheet.Range['A7','B9'].Borders.Weight := 2;
  Sheet.Range['A7','B9'].Borders.ColorIndex := 1;

//  Sheet.Range['A7','C9'].font.name := 'Verdana'; // Fonte
  Sheet.Range['A7','C9'].font.size := 12; // Tamanho da Fonte
  Sheet.Range['A7','B9'].font.bold := true; // Negrito
  Sheet.Range['A7','B9'].font.italic := true; // Italico
  Sheet.Range['B7','B9'].Interior.Color := $00A4E9FF; // Cor da Célula
  Sheet.Range['A7','A9'].Interior.Color := $0000CC00; // Cor da Célula

  // CABEÇALHO ITENS ...................................................................................
  Sheet.Range['A11'] := 'Itens Desejados';
  Sheet.Range['A11:F11'].Mergecells := True;
  Sheet.Range['A11:F11'].HorizontalAlignment := 3;
  Sheet.Range['A12'] := 'ID';
  Sheet.Range['B12'] := 'Código';
  Sheet.Range['C12'] := 'Descrição';
  Sheet.Range['D12'] := 'Marca';
  Sheet.Range['E12'] := 'Unid.';
  Sheet.Range['F12'] := 'Quantidade';
  Sheet.Range['A11','F12'].Interior.Color := $00ffcf9c; // Cor da Célula

  Sheet.Range['G11'] := 'Propostas';
  Sheet.Range['G11:J11'].Mergecells := True;
  Sheet.Range['G11:J11'].HorizontalAlignment := 3;
  Sheet.Range['G12'] := 'Unid.';
  Sheet.Range['H12'] := 'Quantidade';
  Sheet.Range['I12'] := 'Preço Unitário';
  Sheet.Range['J12'] := 'Valor Total';

  Sheet.Range['K11'] := 'Conversão Unidade';
  Sheet.Range['K11:N11'].Mergecells := True;
  Sheet.Range['K11:N11'].HorizontalAlignment := 3;
  Sheet.Range['K12'] := 'Fator';
  Sheet.Range['L12'] := 'Qtde';
  Sheet.Range['M12'] := 'Qtde Final';
  Sheet.Range['N12'] := 'Preço por Unid.';
  Sheet.Range['G11','N12'].Interior.Color := $0000CC00; // Cor da Célula

  Sheet.Range['A11','N12'].font.name := 'Verdana'; // Fonte
  Sheet.Range['A11','N12'].font.size := 12; // Tamanho da Fonte
  Sheet.Range['A11','N12'].font.bold := true; // Negrito
  Sheet.Range['A11','N12'].font.italic := true; // Italico

  // GRID COM ITENS ................................................................................

  DMCotacao.fdqryLISTA_COTACAO_ITEM.DisableControls;
  try
    i := 13;
    DMCotacao.fdqryLISTA_COTACAO_ITEM.First;
    while not(DMCotacao.fdqryLISTA_COTACAO_ITEM.Eof) do
    begin
      Sheet.Cells[i,1] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO.AsInteger;
      Sheet.Cells[i,2] := DMCotacao.fdqryLISTA_COTACAO_ITEMPRD_CODIGO.AsString;
      Sheet.Cells[i,3] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_DESCRICAO.AsString;
      Sheet.Cells[i,4] := DMCotacao.fdqryLISTA_COTACAO_ITEMPMAR_DESCRICAO.AsString;
      Sheet.Cells[i,5] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_UN.AsString;
      Sheet.Cells[i,6] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat;
      Sheet.Cells[i,7] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_UN.AsString;
      Sheet.Cells[i,8] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat;
      Sheet.Cells[i,9].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
      Sheet.Cells[i,10].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
      Sheet.Cells[i,10].FormulaR1C1 := '=RC[-2]*RC[-1]';
      Sheet.Cells[i,11] := 'MULTIPLICAR';
      Sheet.Cells[i,11].HorizontalAlignment := 3;
      Sheet.Cells[i,12] := 1;
      Sheet.Cells[i,13].FormulaR1C1 := '=RC[-5]*RC[-1]';
      Sheet.Cells[i,14].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
      Sheet.Cells[i,14].FormulaR1C1 := '=RC[-4]/RC[-1]';
      i := i + 1;
      DMCotacao.fdqryLISTA_COTACAO_ITEM.next;
    end;
  finally
    DMCotacao.fdqryLISTA_COTACAO_ITEM.EnableControls;
  end;
  Sheet.Cells[i,1] := 'Itens:';
  Sheet.Cells[i,2] := i - 13;
  Sheet.Cells[i,2].HorizontalAlignment := 3;

  Sheet.Cells[i,9] := 'Total:';
  Sheet.Cells[i,10].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
  Sheet.Cells[i,10].Formula := '=SUM(J13:J' + IntToStr(i-1) + ')';

  Sheet.Range['A' + IntToStr(i),'N' + IntToStr(i)].font.name := 'Verdana'; // Fonte
  Sheet.Range['A' + IntToStr(i),'N' + IntToStr(i)].font.size := 12; // Tamanho da Fonte
  Sheet.Range['A' + IntToStr(i),'N' + IntToStr(i)].font.bold := true; // Negrito
  Sheet.Range['A' + IntToStr(i),'N' + IntToStr(i)].font.italic := true; // Italico

  i := i - 1;


  Sheet.Range['A13','N' + IntToStr(i)].Interior.Color := $00FEFEFE; // Cor da Célula
  Sheet.Range['G13','I' + IntToStr(i)].Interior.Color := $00A4E9FF; // Cor da Célula
  Sheet.Range['G13','I' + IntToStr(i)].Select;
  Sheet.Range['G13','I' + IntToStr(i)].Locked := False;

  Sheet.Range['L13','L' + IntToStr(i)].Interior.Color := $00A4E9FF; // Cor da Célula
  Sheet.Range['L13','L' + IntToStr(i)].Select;
  Sheet.Range['L13','L' + IntToStr(i)].Locked := False;

  Sheet.Range['A11','N' + IntToStr(i + 1)].Borders.LineStyle := 1;
  Sheet.Range['A11','N' + IntToStr(i + 1)].Borders.Weight := 2;
  Sheet.Range['A11','N' + IntToStr(i + 1)].Borders.ColorIndex := 1;
  Sheet.Columns.Autofit;


  Sheet.Range['B7'].Select;
  Sheet.Protect('UP123456', True, True, True, True, True, True, True, True, True, True, True, True, True, True, True);



  // por aqui tu limparias a planilha


  // No caso do FOR se torna interessante usar o SHEET.CELLS (veja como)
  // Atente que usei o FOR a partir do numero 2 desta forma pularemos a
  // primeira linha que ja contem um cabeçalho preenchido acima
//  for i := 4 to 10 do begin
//  Sheet.Cells[i,1] := i;
//  Sheet.Cells[i,2] := 'Nome Cliente '+inttostr(i);
//  Sheet.Cells[i,3] := 'Fone Cliente '+inttostr(i);
//  // Formata o Numero para se tornar MOEDA
//  Sheet.Cells[i,4].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
//  Sheet.Cells[i,4] := 1000*i;
//  end;

  // Formatando o Cabeçalho
//  Sheet.Range['A1','D1'].font.name := 'Verdana'; // Fonte
//  Sheet.Range['A1','D1'].font.size := 12; // Tamanho da Fonte
//  Sheet.Range['A1','D1'].font.bold := true; // Negrito
//  Sheet.Range['A1','D1'].font.italic := true; // Italico
////  Sheet.Range['A1','D1'].font.color := clYellow; // Cor da Fonte
//  Sheet.Range['A1','D1'].Interior.Color := $00ffcf9c; // Cor da Célula
//  // Define o tamanho das Colunas (basta fazer em uma delas e as demais serão alteradas)
//  Sheet.Range['B1','C1' ].ColumnWidth := 27;
//  Sheet.Range['B1','C1' ].RowHeight := 25;
//  Sheet.Range['D1'] .ColumnWidth := 16;

  // Outras formas de Formatar
//  Sheet.Range['E1'] := 'Subscrito';
//  Sheet.Range['E2'] := 'Superescrito';
//  Sheet.Range['E3'] := 'Sublinhado';
//  Sheet.Range['E4'] := 'Strike';
//  Sheet.Range['E1'].font.Subscript := true; // Subscrito
//  Sheet.Range['E2'].font.Superscript := true; // Superescrito
//  Sheet.Range['E3'].font.Underline := true; // Sublinhado
//  Sheet.Range['E4'].font.Strikethrough := true; // Strike

  // Colocando a Borda em um unico lado da Célula
//  Sheet.Range['E5'].Font.size := 7;
//  Sheet.Range['E5'].ColumnWidth := 20;
//  Sheet.Range['E5'] := 'Só um lado da Celula com Borda';
//  Sheet.Range['E5'].Borders.Item[$00000009].Weight := $FFFFEFD6;
//  Sheet.Range['E5'].Borders.Item[$00000009].Color := clRed;
  //-- Espessura da Linha
  //========================
  {xlHairline = $00000001;
  xlMedium = $FFFFEFD6;
  xlThick = $00000004;
  xlThin = $00000002;}
  //-- Posição da Celula que se deseja colocar a Borda
  //=====================================================
  {xlInsideHorizontal = $0000000C;
  xlInsideVertical = $0000000B;
  xlDiagonalDown = $00000005;
  xlDiagonalUp = $00000006;
  xlEdgeBottom = $00000009;
  xlEdgeLeft = $00000007;
  xlEdgeRight = $0000000A;
  xlEdgeTop = $00000008;}

  // Incluindo Formulas (a formula deve ser incluida com seu nome original em Inglês
  // caso contrário podera ocorrer problemas)
//  Sheet.Cells[i,3] := 'Total R$';
//  // Na linha abaixo inclui uma soma e converti para Moeda atravez do NUMBERFORMAT
//  Sheet.Cells[i,4].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
//  Sheet.Cells[i,4].formula := '=SUM(D210)';

  // Alinhando as Células
//  Sheet.Range['A1'].VerticalAlignment := 1; // 1=Top - 2=Center - 3=Bottom
//  Sheet.Range['B1'].VerticalAlignment := 2;
//  Sheet.Range['C1'].VerticalAlignment := 3;
//
//  Sheet.Range['B1'].HorizontalAlignment := 3; // 3=Center - 4=Right
//  Sheet.Range['C1'].HorizontalAlignment := 3;
//  Sheet.Range['D1'].HorizontalAlignment := 4;
//
////  // Adiciona Grade nas Colunas
//  Sheet.Range['A1','D11'].Borders.LineStyle := 1;
//  Sheet.Range['A1','D11'].Borders.Weight := 2;
//  Sheet.Range['A1','D11'].Borders.ColorIndex := 1;

  // Excecuta um Replace na Celula localizada
  // Lembre-se que ele alterara todas as celulas localizadas dentro
  // do RANGE escolhido, ou seja, se ouverem 10 Colunas com o texto
  // desejado este comando alterara as 10
//  Sheet.Range['A1','Z70'].Replace('Fone Cliente 10','Repassou o Texto');

  // Cria Grafico
//  Sheet.ChartObjects.Add(10,160,450,130); // Coordenadas (Left,Top,Width,Height)
//  Chart := Sheet.ChartObjects[1]; // Cria o Grafico
//  Chart.Chart.ChartType := $FFFFEFFA; // Tipo do Grafico (veja tabela abaixo)
//  Chart.Chart.SeriesCollection.Add(Sheet.Range['D210']);

  // Pode-se dar um PrintPreview apenas no Gráfico, use o comando abaixo
  //Chart.Chart.PrintPreview;

  //--TIPOS DE GRAFICOS
  //======================
  {xlColumnClustered = $00000033;
  xlColumnStacked = $00000034;
  xlColumnStacked100 = $00000035;
  xl3DColumnClustered = $00000036;
  xl3DColumnStacked = $00000037;
  xl3DColumnStacked100 = $00000038;
  xlBarClustered = $00000039;
  xlBarStacked = $0000003A;
  xlBarStacked100 = $0000003B;
  xl3DBarClustered = $0000003C;
  xl3DBarStacked = $0000003D;
  xl3DBarStacked100 = $0000003E;
  xlLineStacked = $0000003F;
  xlLineStacked100 = $00000040;
  xlLineMarkers = $00000041;
  xlLineMarkersStacked = $00000042;
  xlLineMarkersStacked100 = $00000043;
  xlPieOfPie = $00000044;
  xlPieExploded = $00000045;
  xl3DPieExploded = $00000046;
  xlBarOfPie = $00000047;
  xlXYScatterSmooth = $00000048;
  xlXYScatterSmoothNoMarkers = $00000049;
  xlXYScatterLines = $0000004A;
  xlXYScatterLinesNoMarkers = $0000004B;
  xlAreaStacked = $0000004C;
  xlAreaStacked100 = $0000004D;
  xl3DAreaStacked = $0000004E;
  xl3DAreaStacked100 = $0000004F;
  xlDoughnutExploded = $00000050;
  xlRadarMarkers = $00000051;
  xlRadarFilled = $00000052;
  xlSurface = $00000053;
  xlSurfaceWireframe = $00000054;
  xlSurfaceTopView = $00000055;
  xlSurfaceTopViewWireframe = $00000056;
  xlBubble = $0000000F;
  xlBubble3DEffect = $00000057;
  xlStockHLC = $00000058;
  xlStockOHLC = $00000059;
  xlStockVHLC = $0000005A;
  xlStockVOHLC = $0000005B;
  xlCylinderColClustered = $0000005C;
  xlCylinderColStacked = $0000005D;
  xlCylinderColStacked100 = $0000005E;
  xlCylinderBarClustered = $0000005F;
  xlCylinderBarStacked = $00000060;
  xlCylinderBarStacked100 = $00000061;
  xlCylinderCol = $00000062;
  xlConeColClustered = $00000063;
  xlConeColStacked = $00000064;
  xlConeColStacked100 = $00000065;
  xlConeBarClustered = $00000066;
  xlConeBarStacked = $00000067;
  xlConeBarStacked100 = $00000068;
  xlConeCol = $00000069;
  xlPyramidColClustered = $0000006A;
  xlPyramidColStacked = $0000006B;
  xlPyramidColStacked100 = $0000006C;
  xlPyramidBarClustered = $0000006D;
  xlPyramidBarStacked = $0000006E;
  xlPyramidBarStacked100 = $0000006F;
  xlPyramidCol = $00000070;
  xl3DColumn = $FFFFEFFC;
  xlLine = $00000004;
  xl3DLine = $FFFFEFFB;
  xl3DPie = $FFFFEFFA;
  xlPie = $00000005;
  xlXYScatter = $FFFFEFB7;
  xl3DArea = $FFFFEFFE;
  xlArea = $00000001;
  xlDoughnut = $FFFFEFE8;
  xlRadar = $FFFFEFC9; }

  // O PrintPreview abre a tela de visualização do Excel
  // e o PrintOut imprime na impressora padrão do Windows
//  Sheet.PrintPreview;
  //Sheet.PrintOut;

  // o SaveAs permite que vc salve automáticamente o relatório gerado


  Sheet.SaveAs(ExtractFilePath(Application.ExeName) + 'cotacao-' + DMCotacao.fdqryTB_COTACAOCOT_ID.AsString + '.xlsx');
end;

class procedure TCotacao.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCotacao.fdtrnsCotacao.StartTransaction;
  DMCotacao.fdqryTB_COTACAO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    Self.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCotacao.fdqryTB_COTACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCotacao.fdqryTB_COTACAOCOT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COTACAO', False);
    pAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString := 'A';
    DMCotacao.fdqryTB_COTACAOCOT_DT_LANCAMENTO.AsDateTime := getNow;
    DMCotacao.fdqryTB_COTACAOCOT_DT_EMISSAO.AsDateTime := getDate;
    DMCotacao.fdqryTB_COTACAOCOT_DT_LIMITE.AsDateTime := getDate + DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIAS_LIMITE.AsInteger;
    DMCotacao.fdqryTB_COTACAOCOT_VALOR_CUSTO.AsCurrency := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO.Post;

    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.CommitRetaining;

    Self.AbrirQuery(pAbertura);
    // 6 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO.Edit;

  end;
  if (Acao = 'A') or (Acao = 'F') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCotacao.fdtrnsCotacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCotacao.fdqryTB_COTACAO.SQL.Text;
    QryAnterior.ParamByName('cot_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
  end;
end;

class procedure TCotacao.OnCalcFields;
begin

end;

end.
