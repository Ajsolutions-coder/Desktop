unit UClassProdutoMed;

interface

  uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UDMProdutoMed;

type
  TProdutoMed = class
  Protected
    FPmedProduto: integer;
    FPmedCodAnvisa: string;
    FPmedMotivoIsencao: string;
    FPmedPrecoMaxConsumidor: Currency;

  Published
    property PmedProduto: integer read FPmedProduto write FPmedProduto;
    property PmedCodAnvisa: string read FPmedCodAnvisa write FPmedCodAnvisa;
    property PmedMotivoIsencao: string read FPmedMotivoIsencao write FPmedMotivoIsencao;
    property PmedPrecoMaxConsumidor: Currency read FPmedPrecoMaxConsumidor write FPmedPrecoMaxConsumidor;
    class procedure AbrirQueryMedicamento(pAbertura: TParametro);
    class function RetornarDadosProdutoMedicamento(pProdutoId: integer): TProdutoMed;
    class procedure ExcluirProdutoMedicamento(pProduto: integer);
    class procedure IncluirProdutoMedicamento(pAbertura: TParametro);
    class procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    class procedure FinalizarCadastro(Botao, Acao: string);
  End;
    var
      QryMedAnterior, QryMedNovo: TFDQuery;

implementation

{ TProdutoMed }

uses UDMProduto, UClassAuditoria;

class procedure TProdutoMed.AbrirQueryMedicamento(pAbertura: TParametro);
begin
  DMProdutoMed.fdqryTB_PRODUTO_MED.Close;
  DMProdutoMed.fdqryTB_PRODUTO_MED.ParamByName('pmed_produto').Asinteger := pAbertura.pInteger01;
  DMProdutoMed.fdqryTB_PRODUTO_MED.Open;
end;

class procedure TProdutoMed.ExcluirProdutoMedicamento(pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_MED           ');
    Query.SQL.Add(' where  (PMED_PRODUTO = :PMED_PRODUTO)  ');

    Query.ParamByName('PMED_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoMed.FinalizarCadastro(Botao, Acao: string);
var
  vProdutoID, vProdutoDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vProduto: integer; // Variavel pra deletar ID
begin
  vProduto := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vProdutoID := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
    vProdutoDescricao := 'Produto: ' + DMProduto.fdqryTB_PRODUTOPRD_ID.AsString + ' - ' +DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'DP') then
    begin
      if (DMProdutoMed.fdqryTB_PRODUTO_MED.State in [dsEdit, dsInsert]) then
        DMProdutoMed.fdqryTB_PRODUTO_MED.Post;
    end
    else if (Acao = 'E') then
    begin
      // Excluir Movimentações Produto
      DMProdutoMed.fdqryTB_PRODUTO_MED.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'A') then
      begin
        QryMedNovo := DMProdutoMed.fdqryTB_PRODUTO_MED;
        UClassAuditoria.AuditarQuery('TB_PRODUTO',
                                     'PRODUTOS MEDICAMENTO',
                                     vProdutoID,
                                     vProdutoDescricao,
                                     Acao,
                                     getNow,
                                     QryMedAnterior,
                                     QryMedNovo,
                                     DMProduto.fdtrnsProduto,
                                     TGlobal.GetInstance.UsuId,
                                     '0');
      end;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'DP') then
    begin
      // Deletar Tributos
      DMProdutoMed.fdqryTB_PRODUTO_MED.Delete;
    end
    else
    begin
      // Cancelar Tributos
      if (DMProdutoMed.fdqryTB_PRODUTO_MED.State in [dsEdit, dsInsert]) then
        DMProdutoMed.fdqryTB_PRODUTO_MED.Cancel;
    end;
  end;
  DMProdutoMed.fdqryTB_PRODUTO_MED.Close;
  if Assigned(QryMedAnterior) then
    FreeAndNil(QryMedAnterior);
end;

class procedure TProdutoMed.IncluirProdutoMedicamento(pAbertura: TParametro);
begin
  DMProdutoMed.fdqryTB_PRODUTO_MED.Close;

  // 1 - Abrir o dataset
  AbrirQueryMedicamento(pAbertura);

  // 2 - Incluir o novo registro
  DMProdutoMed.fdqryTB_PRODUTO_MED.Insert;

  // 3 - Buscar o ultimo sequencial
  DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_EMPRESA.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_EMPRESA.AsInteger;
  DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_PRODUTO.AsInteger := pAbertura.pInteger01;
  DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_COD_ANVISA.AsString := '';
  DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_MOTIVO_ISENCAO.AsString := '';
  DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_PRECO_MAX_CONSUMIDOR.AsCurrency := 0;
end;

class procedure TProdutoMed.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProdutoMed.fdqryTB_PRODUTO_MED.Close;
  if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
  begin
    AbrirQueryMedicamento(pAbertura);
    if (DMProdutoMed.fdqryTB_PRODUTO_MED.RecordCount = 0) then
    begin
      // 2 - Incluir o novo registro
      DMProdutoMed.fdqryTB_PRODUTO_MED.Insert;

      // 3 - Buscar o ultimo sequencial
      DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_EMPRESA.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_EMPRESA.AsInteger;
      DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_PRODUTO.AsInteger := pAbertura.pInteger01;

      DMProdutoMed.fdqryTB_PRODUTO_MED.post;
    end;
    DMProdutoMed.fdqryTB_PRODUTO_MED.Edit;
  end;
  if (Acao = 'A') then
  begin
    // Copiar Query para Auditar
    QryMedAnterior := TFDQuery.Create(nil);
    QryMedAnterior.Connection := DMBase.fdconBase;
    QryMedAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryMedAnterior.Close;
    QryMedAnterior.SQL.Clear;
    QryMedAnterior.SQL.Text := DMProdutoMed.fdqryTB_PRODUTO_MED.SQL.Text;
    QryMedAnterior.ParamByName('pmed_produto').AsInteger := pAbertura.pInteger01;
    QryMedAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryMedicamento(pAbertura);
  end;
end;

class function TProdutoMed.RetornarDadosProdutoMedicamento(
  pProdutoId: integer): TProdutoMed;
var
  Query: TFDQuery;
  vProdutoComb: TProdutoMed;
begin
  vProdutoComb := TProdutoMed.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                          ');
    Query.SQL.Add('     tb_produto_med.pmed_produto,                                ');
    Query.SQL.Add('     tb_produto_med.pmed_cod_anvisa,                             ');
    Query.SQL.Add('     tb_produto_med.pmed_motivo_isencao,                         ');
    Query.SQL.Add('     tb_produto_med.pmed_preco_max_consumidor                    ');
    Query.SQL.Add(' from tb_produto_med                                             ');
    Query.SQL.Add(' where                                                           ');
    Query.SQL.Add('    (                                                            ');
    Query.SQL.Add('       (tb_produto_med.pmed_produto = :pmed_produto)             ');
    Query.SQL.Add('    )                                                            ');

    Query.ParamByName('pmed_produto').AsInteger := pProdutoId;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      vProdutoComb.PmedProduto := Query.FieldByName('pmed_produto').AsInteger;
      vProdutoComb.PmedCodAnvisa := Query.FieldByName('pmed_cod_anvisa').AsString;
      vProdutoComb.PmedMotivoIsencao := Query.FieldByName('pmed_motivo_isencao').AsString;
      vProdutoComb.PmedPrecoMaxConsumidor := Query.FieldByName('pmed_preco_max_consumidor').AsCurrency;
    end
    else
    begin
      vProdutoComb.PmedProduto := 0;
      vProdutoComb.PmedCodAnvisa := '';
    end;

    Result := vProdutoComb;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

end.
