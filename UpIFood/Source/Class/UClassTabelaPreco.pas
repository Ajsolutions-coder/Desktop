unit UClassTabelaPreco;

interface

uses UClassGlobal, UDMTabelaPreco, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes, vcl.Controls, cxGridDBTableView, Forms;

Type
  TTabelaPreco = Class
  Protected
    FTbpId       : Integer;
    FTbpStatus   : string;
    FTbpDescricao: string;
    FTbpTipo     : string;
    FTbpValor    : Currency;

  Published
    property TbpId        : Integer  read FTbpId        write FTbpId;
    property TbpDescricao : string   read FTbpDescricao write FTbpDescricao;
    property TbpStatus    : string   read FTbpStatus    write FTbpStatus;
    property TbpTipo      : string   read FTbpTipo      write FTbpTipo;
    property TbpValor     : Currency read FTbpValor     write FTbpValor;
  End;

  TTabelaPrecoItem = Class
  Protected
    FTbpTabelaPreco  : Integer;
    FTbpSequencia    : Integer;
    FTbpProduto      : Integer;
    FTbpUnidade      : string;
    FTbpPrecoVenda   : Currency;

  Published
    property TbpTabelaPreco  : Integer  read FTbpTabelaPreco  write FTbpTabelaPreco;
    property TbpSequencia    : Integer  read FTbpSequencia    write FTbpSequencia;
    property TbpProduto      : Integer  read FTbpProduto      write FTbpProduto;
    property TbpUnidade      : string   read FTbpUnidade      write FTbpUnidade;
    property TbpPrecoVenda   : Currency read FTbpPrecoVenda   write FTbpPrecoVenda;
  End;

  procedure AbrirQueryPesquisa(pAcao: string = '');
  procedure FecharQueryPesquisa();
  function RetornaDadosTabelaPreco(pTabelaPreco: Integer): TTabelaPreco;


implementation

function RetornaDadosTabelaPreco(pTabelaPreco: Integer): TTabelaPreco;
var
  Query: TFDQuery;
  vTabelaPreco: TTabelaPreco;
begin
  vTabelaPreco := TTabelaPreco.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_tabela_preco.tbp_id,                               ');
    Query.SQL.Add('    tb_tabela_preco.tbp_status,                           ');
    Query.SQL.Add('    tb_tabela_preco.tbp_descricao,                        ');
    Query.SQL.Add('    tb_tabela_preco.tbp_tipo,                             ');
    Query.SQL.Add('    tb_tabela_preco.tbp_desconto_acrescimo                ');
    Query.SQL.Add('from tb_tabela_preco                                      ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('    (tb_tabela_preco.tbp_id = :tbp_id)                    ');
    Query.ParamByName('tbp_id').AsInteger      := pTabelaPreco;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTabelaPreco.TbpId        := Query.FieldByName('tbp_id').AsInteger;
      vTabelaPreco.TbpDescricao := Query.FieldByName('tbp_descricao').AsString;
      vTabelaPreco.TbpStatus    := Query.FieldByName('tbp_status').AsString;
      vTabelaPreco.TbpTipo      := Query.FieldByName('tbp_tipo').AsString;
      vTabelaPreco.TbpValor     := Query.FieldByName('tbp_desconto_acrescimo').AsCurrency;
    end
    else
      vTabelaPreco.TbpId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTabelaPreco;
end;

function RetornarValorProdutoTabela(pTabelaPreco, pProduto: integer; pUn: string ): Currency;
var
  Query: TFDQuery;
  vPreco: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                  ');
    Query.SQL.Add('    coalesce(tb_tabela_preco_item.tbp_preco_venda, 0) as tbp_preco_venda ');
    Query.SQL.Add('from tb_tabela_preco_item                                                ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('    (tb_tabela_preco_item.tbp_tabela_preco = :tbp_tabela_preco)                      ');
    Query.SQL.Add(' and                                                                     ');
    Query.SQL.Add('    (tb_tabela_preco_item.tbp_produto = :tbp_produto)                    ');
    Query.SQL.Add(' and                                                                     ');
    Query.SQL.Add('    (tb_tabela_preco_item.tbp_unidade = :tbp_unidade)                    ');
    Query.ParamByName('tbp_tabela_preco').AsInteger  := pTabelaPreco;
    Query.ParamByName('tbp_produto').AsInteger := pProduto;
    Query.ParamByName('tbp_unidade').AsString  := pUn;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vPreco := Query.FieldByName('tbp_preco_venda').AsCurrency;
    end
    else
      vPreco := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vPreco;
end;

procedure AbrirQueryPesquisa(pAcao: string = '');
begin
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Close;
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Open();
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Filtered := False;
  if (pAcao = 'A') or (pAcao = 'I') then
  begin
    DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Filter := 'tbp_status = ''A''';
    DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Filtered := True;
  end;
end;

procedure FecharQueryPesquisa;
begin
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Close;
end;

end.
