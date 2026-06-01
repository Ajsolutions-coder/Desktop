unit UClassProdutoComposicao;

interface

uses UClassGlobal, UDMProdutoComposicao, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Graphics, System.Classes, Vcl.Imaging.jpeg, Vcl.Dialogs, StrUtils,
  Controls, cxGridDBTableView, Forms, Variants, FireDAC.Stan.Option, ACBrValidador, System.Math;

Type
  TProdutoComposicao = Class
  Protected
    QryAnterior, QryNovo: TFDQuery;
  Published
    class procedure AbrirQueryListaComposicao(pProduto: Integer; pTipoProduto: string = '');
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
    class procedure ExcluirComposicoes(pProduto: integer; pSabor: Integer = 0);
    class function VerificarTemComposicao(pProduto: integer; pTransacao: TFDTransaction): Boolean;
    class function VerificarComposicaoLooping(var Msg: String; pProduto, pProdutoComposicao: Integer): Boolean;
    class function RetornarSeMovimentaMateriaPrima(pProduto, pMateriaPrima: integer;
      pTransacao: TFDTransaction): Boolean;
    class function RetornarValorComposicao(pProduto: integer; pTransacao: TFDTransaction): Currency;
    procedure AbrirQuery(pAbertura: TParametro);
    procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    procedure FinalizarCadastro(Botao, Acao: string);
    destructor Destroy; override;
  End;

implementation

{ TProdutoComposicao }

uses UManProdutoComposicao, UDMProduto, UClassAuditoria;

class function TProdutoComposicao.AbrirManutencao(AOwner: TComponent;
  pAcao: String; pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  FrmManProdutoComposicao := TFrmManProdutoComposicao.Create(AOwner, pAcao, pAbertura);
  try
    if (FrmManProdutoComposicao.ShowModal = mrok) then
      result := FrmManProdutoComposicao.ParametroAbertura.pInteger01;
  finally
    FreeAndNil(FrmManProdutoComposicao);
  end;
end;

procedure TProdutoComposicao.AbrirQuery(pAbertura: TParametro);
begin
  DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Close;
  DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.ParamByName('prdc_id').AsInteger := pAbertura.pInteger01;
  DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Open;
end;

class procedure TProdutoComposicao.AbrirQueryListaComposicao(pProduto: Integer; pTipoProduto: string = '');
begin
  DMProdutoComposicao.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  DMProdutoComposicao.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProdutoComposicao.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('TipoProduto').AsString := pTipoProduto;
  DMProdutoComposicao.fdqryLISTA_PRODUTO_COMPOSICAO.Open;
end;

destructor TProdutoComposicao.Destroy;
begin
  if (Assigned(QryAnterior)) then
    FreeAndNil(QryAnterior);
  inherited;
end;

class procedure TProdutoComposicao.ExcluirComposicoes(pProduto: integer; pSabor: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_COMPOSICAO       ');
    Query.SQL.Add(' where  (PRDC_PRODUTO = :PRDC_PRODUTO)  ');

    if (pSabor > 0) then
    begin
      Query.SQL.Add(' and (PRDC_SABOR = :PRDC_SABOR)  ');
      Query.ParamByName('PRDC_SABOR').AsInteger := pSabor;
    end;

    Query.ParamByName('PRDC_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TProdutoComposicao.FinalizarCadastro(Botao, Acao: string);
var
  vComposicao: string;
begin
  vComposicao := 'Materia Prima: ' + DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.State in [dsInsert, dsEdit]) then
        DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Post;
    end
    else if (Acao = 'E') then
    begin
      // Deletar  Unidade
      if (DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Active) then
        DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Delete;
    end;
    if (Acao <> 'V') then
    begin
      if (Acao = 'DP') then
        Acao := 'I';
      QryNovo := DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS COMPOSICAO', DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsString, vComposicao, Acao,
        getNow, QryAnterior, QryNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.State in [dsEdit, dsInsert]) then
      DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Cancel;
  end;
  DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Close;
end;

procedure TProdutoComposicao.IniciarCadastro(Acao: string;
  pAbertura: TParametro);
begin
  DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PRODUTO_COMPOSICAO', False);
    DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsInteger := pAbertura.pInteger02;
    DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_DT_INICIO.AsDateTime := getDate;

    if (pAbertura.pString01 = 'S') then   //Tipo Serviço
      DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_QUANTIDADE.AsInteger := 1;

    if (pAbertura.pInteger03 > 0) then
      DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAOPRDC_SABOR.AsInteger := pAbertura.pInteger03;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProdutoComposicao.fdqryTB_PRODUTO_COMPOSICAO.SQL.Text;
    QryAnterior.ParamByName('prdc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

class function TProdutoComposicao.RetornarValorComposicao(pProduto: integer;
  pTransacao: TFDTransaction): Currency;
var
  Query: TFDQuery;
  TotalProdutos: Currency;
  TotalServicos: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                       ');
    Query.SQL.Add('        coalesce(sum(tb_produto_composicao.prdc_quantidade * tb_produto.prd_preco_custo), 0) as valor_total   ');
    Query.SQL.Add(' from tb_produto_composicao                                                                                   ');
    Query.SQL.Add('   left outer join tb_produto on (tb_produto_composicao.prdc_materia_prima = tb_produto.prd_id)               ');
    Query.SQL.Add(' where                                                                                                        ');
    Query.SQL.Add('       (tb_produto_composicao.prdc_produto = :prdc_produto)  and (tb_produto.prd_tipo_produto <> ''S'')       ');
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open();
    TotalProdutos := Query.FieldByName('valor_total').AsCurrency;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                       ');
    Query.SQL.Add('        coalesce(sum(iif(tb_produto_composicao.PRDC_TIPO_VALOR = ''P'', (tb_produto_composicao.prdc_valor_servico * :valor /100), tb_produto_composicao.prdc_valor_servico)), 0) as valor_total   ');
    Query.SQL.Add(' from tb_produto_composicao                                                                                   ');
    Query.SQL.Add('   left outer join tb_produto on (tb_produto_composicao.prdc_materia_prima = tb_produto.prd_id)               ');
    Query.SQL.Add(' where                                                                                                        ');
    Query.SQL.Add('       (tb_produto_composicao.prdc_produto = :prdc_produto)  and (tb_produto.prd_tipo_produto = ''S'')       ');
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.ParamByName('valor').Asfloat := TotalProdutos;
    Query.Open();


    TotalServicos := Query.FieldByName('valor_total').AsCurrency;

    Result := TotalProdutos + TotalServicos;

  finally
    FreeAndNil(Query);
  end;
end;

class function TProdutoComposicao.RetornarSeMovimentaMateriaPrima(pProduto, pMateriaPrima: integer;
  pTransacao: TFDTransaction): Boolean;
var
  Query: TFDQuery;
  TotalProdutos: Currency;
  TotalServicos: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                       ');
    Query.SQL.Add('        first 1 coalesce(tb_produto_composicao.prdc_nao_produzir_lote, ''N'') as prdc_nao_produzir_lote   ');
    Query.SQL.Add(' from tb_produto_composicao                                                                                   ');
    Query.SQL.Add(' where                                                                                                        ');
    Query.SQL.Add('       (tb_produto_composicao.prdc_produto = :prdc_produto) and (tb_produto_composicao.prdc_materia_prima = :prdc_materia_prima)       ');
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.ParamByName('prdc_materia_prima').AsInteger := pMateriaPrima;
    Query.Open();
    Result := (Query.FieldByName('prdc_nao_produzir_lote').AsString <> 'S');
  finally
    FreeAndNil(Query);
  end;
end;

class function TProdutoComposicao.VerificarComposicaoLooping(var Msg: String;
  pProduto, pProdutoComposicao: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('    tb_produto_composicao.*,                               ');
    Query.SQL.Add('    tb_produto.prd_codigo,                                 ');
    Query.SQL.Add('    tb_produto.prd_descricao                               ');
    Query.SQL.Add('from tb_produto_composicao                                 ');
    Query.SQL.Add(' inner join tb_produto on (tb_produto.prd_id = tb_produto_composicao.prdc_produto) ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_produto_composicao.prdc_produto = :prdc_produto) ');
    Query.SQL.Add('   )                                                       ');

    Query.ParamByName('prdc_produto').AsInteger := pProdutoComposicao;
    Query.Open();
    if not(Query.RecordCount > 0) then
      exit;

    Query.First;
    Result := True;
    while not(Query.Eof) do
    begin
      if (pProduto = Query.FieldByName('prdc_materia_prima').AsInteger) then
      begin
        Msg := 'Código: ' + Query.FieldByName('prd_codigo').AsString + sLineBreak +
               'Descrição: ' + Query.FieldByName('prd_descricao').AsString;
        Result := False;
        Exit;
        Break;
      end;

      if (TProdutoComposicao.VerificarTemComposicao(Query.FieldByName('prdc_materia_prima').AsInteger, DMProduto.fdtrnsProduto)) then
      begin
        if not(VerificarComposicaoLooping(Msg, pProduto, Query.FieldByName('prdc_materia_prima').AsInteger)) then
        begin
          Result := False;
          Exit;
          Break;
        end;
      end;

      Query.Next;
    end;

  finally
    FreeAndNil(Query);
  end;
end;

class function TProdutoComposicao.VerificarTemComposicao(pProduto: integer;
  pTransacao: TFDTransaction): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select count(*) qtde                                      ');
    Query.SQL.Add('from tb_produto_composicao                                 ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_produto_composicao.prdc_produto = :prdc_produto) ');
    Query.SQL.Add('   )                                                       ');
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open();
    Result := (Query.FieldByName('qtde').AsInteger > 0)
  finally
    FreeAndNil(Query);
  end;
end;

end.

