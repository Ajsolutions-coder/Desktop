unit UClassProdutoServico;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Graphics, System.Classes, Vcl.Imaging.jpeg, Vcl.Dialogs, StrUtils,
  Controls, cxGridDBTableView, Forms, Variants, FireDAC.Stan.Option,
  ACBrValidador, System.Math, ClipBrd, UDMProduto, UClassAuditoria;

Type
  TProdutoServico = class
  
  protected
    FPrdsProduto: integer;
    FPrdsEmpresa: integer;
    FPrdsCodNacional: String;
    FPrdsCodMunicipal: String;
    FPrdsNbs: String;
    FPrdsCnae: String;
    FPrdsRespRetencao: integer;
    FPrdsExigenciaISS: integer;
    FPrdsNrProcesso: String;
    FPrdsAliqISS: Currency;
    FPrdsIssRetido: String;
    FPrdsAliqPIS: Currency;
    FPrdsPisRetido: String;
    FPrdsAliqCofins: Currency;
    FPrdsCofinsRetido: String;
    FPrdsAliqCSLL: Currency;
    FPrdsCsllRetido: String;
    FPrdsAliqIR: Currency;
    FPrdsIrRetido: String;
    FPrdsAliqINSS: Currency;
    FPrdsInssRetido: String;
    FPrdsIncentivadorCultural: String;
    FPrdsCstPisCofins: String;
    FPrdsCodSitTrib: String;
    FPrdsAliqDeducao: Currency;
    FPrdsTipoMarcador: String;
    FPrdsObrigarCodigoMarcador: String;
    FPrdsCalculaAutMarcador: String;
    FPrdsIndOperacao: String;
    FPrdtRegraTributaria: Integer;

  Published
    property PrdsProduto: integer read FPrdsProduto write FPrdsProduto;
    property PrdsEmpresa: integer read FPrdsEmpresa write FPrdsEmpresa;
    property PrdsCodNacional: String read FPrdsCodNacional write FPrdsCodNacional;
    property PrdsCodMunicipal: String read FPrdsCodMunicipal write FPrdsCodMunicipal;
    property PrdsNbs: String read FPrdsNbs write FPrdsNbs;
    property PrdsCnae: String read FPrdsCnae write FPrdsCnae;
    property PrdsRespRetencao: integer read FPrdsRespRetencao write FPrdsRespRetencao;
    property PrdsExigenciaISS: integer read FPrdsExigenciaISS write FPrdsExigenciaISS;
    property PrdsNrProcesso: String read FPrdsNrProcesso write FPrdsNrProcesso;
    property PrdsCodSitTrib: String read FPrdsCodSitTrib write FPrdsCodSitTrib;
    property PrdsAliqISS: Currency read FPrdsAliqISS write FPrdsAliqISS;
    property PrdsIssRetido: String read FPrdsIssRetido write FPrdsIssRetido;
    property PrdsAliqPIS: Currency read FPrdsAliqPIS write FPrdsAliqPIS;
    property PrdsPisRetido: String read FPrdsPisRetido write FPrdsPisRetido;
    property PrdsAliqCofins: Currency read FPrdsAliqCofins write FPrdsAliqCofins;
    property PrdsCofinsRetido: String read FPrdsCofinsRetido write FPrdsCofinsRetido;
    property PrdsAliqCSLL: Currency read FPrdsAliqCSLL write FPrdsAliqCSLL;
    property PrdsCsllRetido: String read FPrdsCsllRetido write FPrdsCsllRetido;
    property PrdsAliqIR: Currency read FPrdsAliqIR write FPrdsAliqIR;
    property PrdsIrRetido: String read FPrdsIrRetido write FPrdsIrRetido;
    property PrdsAliqINSS: Currency read FPrdsAliqINSS write FPrdsAliqINSS;
    property PrdsInssRetido: String read FPrdsInssRetido write FPrdsInssRetido;
    property PrdsIncentivadorCultural: String read FPrdsIncentivadorCultural write FPrdsIncentivadorCultural;
    property PrdsCstPisCofins: String read FPrdsCstPisCofins write FPrdsCstPisCofins;
    property PrdsAliqDeducao: Currency read FPrdsAliqDeducao write FPrdsAliqDeducao;
    property PrdsTipoMarcador: String read FPrdsTipoMarcador write FPrdsTipoMarcador;
    property PrdsObrigarCodigoMarcador: String read FPrdsObrigarCodigoMarcador write FPrdsObrigarCodigoMarcador;
    property PrdsCalculaAutMarcador: String read FPrdsCalculaAutMarcador write FPrdsCalculaAutMarcador;
    property PrdsIndOperacao: String read FPrdsIndOperacao write FPrdsIndOperacao;
    property PrdtRegraTributaria: Integer read FPrdtRegraTributaria write FPrdtRegraTributaria;

    // Serviço
    class procedure AbrirQueryServico(pAbertura: TParametro);
    class procedure IncluirProdutoServico(pAbertura: TParametro);
    class procedure ExcluirProdutoServico(pProduto: integer);
    class function RetonarProdutoServico(pProduto: integer): TProdutoServico;
    class procedure IniciarCadastro(Acao: string; pAbertura: TParametro; pEmpresa: integer);
    class procedure FinalizarCadastro(Botao, Acao: string);

  end;
  var
      QryTributosAnterior, QryTributosNovo: TFDQuery;

implementation

{ TProdutoServico }

class procedure TProdutoServico.AbrirQueryServico(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_SERVICO.Close;
  DMProduto.fdqryTB_PRODUTO_SERVICO.ParamByName('prds_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_SERVICO.ParamByName('prds_empresa').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PRODUTO_SERVICO.Open;
end;

class procedure TProdutoServico.ExcluirProdutoServico(pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_SERVICO           ');
    Query.SQL.Add(' where   (PRDS_PRODUTO = :PRDS_PRODUTO)  ');

    Query.ParamByName('PRDS_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoServico.IniciarCadastro(Acao: string;
  pAbertura: TParametro; pEmpresa: integer);
begin
  // se configuração não estiver aberta
  DMProduto.fdqryTB_PRODUTO_SERVICO.Close;
  if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
  begin
    pAbertura.pInteger02 := pEmpresa;
    AbrirQueryServico(pAbertura);

    if (DMProduto.fdqryTB_PRODUTO_SERVICO.RecordCount = 0) then
    begin
      // Incluir registro Produto Tributos
      DMProduto.fdqryTB_PRODUTO_SERVICO.insert;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_EMPRESA.AsInteger := pEmpresa;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_PRODUTO.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_ID.asInteger;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_ISS.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_PIS.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_COFINS.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_CSLL.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_IR.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_INSS.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_SERVICO.Post;
    end;

    DMProduto.fdqryTB_PRODUTO_SERVICO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // Copiar Query Tributos para Auditar
    QryTributosAnterior := TFDQuery.Create(nil);
    QryTributosAnterior.Connection := DMBase.fdconBase;
    QryTributosAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryTributosAnterior.Close;
    QryTributosAnterior.SQL.Clear;
    QryTributosAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_SERVICO.SQL.Text;
    QryTributosAnterior.ParamByName('prds_empresa').AsInteger := pEmpresa;
    QryTributosAnterior.ParamByName('prds_produto').AsInteger := pAbertura.pInteger01;
    QryTributosAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := pEmpresa;
    AbrirQueryServico(pAbertura);
  end;
end;

class procedure TProdutoServico.FinalizarCadastro(Botao, Acao: string);
var
  vProdutoID, vProdutoDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vProduto: integer; // Variavel pra deletar ID
begin
  vProduto := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vProdutoID := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
    vProdutoDescricao := 'Emp: ' + DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_EMPRESA.AsString +  ' Produto: ' + DMProduto.fdqryTB_PRODUTOPRD_CODIGO.AsString + ' - ' +DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'DP') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_SERVICO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_SERVICO.Post;
    end
    else if (Acao = 'E') then
    begin
      // Excluir Movimentações Produto
      TProdutoServico.ExcluirProdutoServico(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'A') then
      begin
        QryTributosNovo := DMProduto.fdqryTB_PRODUTO_SERVICO;
        UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS SERVICOS', vProdutoID, vProdutoDescricao, Acao, getNow, QryTributosAnterior,
          QryTributosNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId, 0, DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_EMPRESA.AsInteger);
      end;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'DP') then
    begin
      // Deletar Tributos
      TProdutoServico.ExcluirProdutoServico(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
    end
    else
    begin
      // Cancelar Tributos
      if (DMProduto.fdqryTB_PRODUTO_SERVICO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_SERVICO.Cancel;
    end;
  end;
  FreeAndNil(QryTributosAnterior);
end;




class procedure TProdutoServico.IncluirProdutoServico(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_SERVICO.Close;

  // 1 - Abrir o dataset
  //AbrirQueryServico(pAbertura);

  // 2 - Incluir o novo registro
  DMProduto.fdqryTB_PRODUTO_SERVICO.Insert;

  // 3 - Buscar o ultimo sequencial
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_EMPRESA.AsInteger := TGlobal.getInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_PRODUTO.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_ID.asInteger;
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_ISS.AsCurrency := 0;
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_PIS.AsCurrency := 0;
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_COFINS.AsCurrency := 0;
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_CSLL.AsCurrency := 0;
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_IR.AsCurrency := 0;
  DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_INSS.AsCurrency := 0;

end;

class function TProdutoServico.RetonarProdutoServico(
  pProduto: integer): TProdutoServico;
var
  Query: TFDQuery;
  vProdutoComb: TProdutoServico;
begin
  vProdutoComb := TProdutoServico.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                           ');
    Query.SQL.Add('    tb_produto_servico.prds_produto,                              ');
    Query.SQL.Add('    tb_produto_servico.prds_empresa,                              ');
    Query.SQL.Add('    tb_produto_servico.prds_cod_nacional,                         ');
    Query.SQL.Add('    tb_produto_servico.prds_cod_municipal,                        ');
    Query.SQL.Add('    coalesce(tb_produto_servico.prds_cod_sit_trib, ''N'') as prds_cod_sit_trib,');
    Query.SQL.Add('    tb_produto_servico.prds_nbs,                                  ');
    Query.SQL.Add('    tb_produto_servico.prds_cnae,                                 ');
    Query.SQL.Add('    tb_produto_servico.prds_resp_retencao,                        ');
    Query.SQL.Add('    tb_produto_servico.prds_exigencia_iss,                        ');
    Query.SQL.Add('    tb_produto_servico.prds_nr_processo,                          ');
    Query.SQL.Add('    tb_produto_servico.prds_aliq_iss,                             ');
    Query.SQL.Add('    tb_produto_servico.prds_iss_retido,                           ');
    Query.SQL.Add('    tb_produto_servico.prds_aliq_pis,                             ');
    Query.SQL.Add('    tb_produto_servico.prds_pis_retido,                           ');
    Query.SQL.Add('    tb_produto_servico.prds_aliq_cofins,                          ');
    Query.SQL.Add('    tb_produto_servico.prds_cofins_retido,                        ');
    Query.SQL.Add('    tb_produto_servico.prds_aliq_csll,                            ');
    Query.SQL.Add('    tb_produto_servico.prds_csll_retido,                          ');
    Query.SQL.Add('    tb_produto_servico.prds_aliq_ir,                              ');
    Query.SQL.Add('    tb_produto_servico.prds_ir_retido,                            ');
    Query.SQL.Add('    tb_produto_servico.prds_aliq_inss,                            ');
    Query.SQL.Add('    tb_produto_servico.prds_inss_retido,                          ');
    Query.SQL.Add('    tb_produto_servico.prds_incentivador_cultural,                ');
    Query.SQL.Add('    tb_produto_servico.prds_cst_pis_cofins,                       ');
    Query.SQL.Add('    tb_produto_servico.prds_ind_operacao,                        ');
    Query.SQL.Add('    t.prdt_regra_tributaria,                                     ');
    Query.SQL.Add('    COALESCE(tb_produto_servico.PRDS_TIPO_MARCADOR, ''0'') AS PRDS_TIPO_MARCADOR ,                      ');
    Query.SQL.Add('    COALESCE(tb_produto_servico.PRDS_CALCULA_AUT_MARCADOR, ''N'') AS PRDS_CALCULA_AUT_MARCADOR,                      ');
    Query.SQL.Add('    COALESCE(tb_produto_servico.PRDS_OBRIGA_CODIGO_MARCADOR, ''N'') AS PRDS_OBRIGA_CODIGO_MARCADOR ,                     ');
    Query.SQL.Add('    tb_produto_servico.prds_aliq_deducao                          ');
    Query.SQL.Add(' from tb_produto_servico                                          ');
    Query.SQL.Add('   left outer join tb_produto_tributo t on (tb_produto_servico.prds_empresa = t.prdt_empresa) ');
    Query.SQL.Add('                                       and (tb_produto_servico.prds_produto = t.prdt_produto) ');
    Query.SQL.Add(' where                                                            ');
    Query.SQL.Add('    (                                                             ');
    Query.SQL.Add('       (tb_produto_servico.prds_empresa = :prds_empresa)          ');
    Query.SQL.Add('     and                                                           ');
    Query.SQL.Add('       (tb_produto_servico.prds_produto = :prds_produto)          ');
    Query.SQL.Add('    )                                                             ');


    Query.ParamByName('prds_produto').AsInteger := pProduto;
    Query.ParamByName('prds_empresa').AsInteger := TGlobal.GetInstance.Empid;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      vProdutoComb.PrdsProduto := Query.FieldByName('prds_produto').AsInteger;
      vProdutoComb.PrdsCodSitTrib := Query.FieldByName('prds_cod_sit_trib').AsString;
      vProdutoComb.PrdsCodNacional := Query.FieldByName('prds_cod_nacional').AsString;
      vProdutoComb.PrdsCodMunicipal := Query.FieldByName('prds_cod_municipal').AsString;
      vProdutoComb.PrdsNbs := Query.FieldByName('prds_nbs').AsString;
      vProdutoComb.PrdsCnae := Query.FieldByName('prds_cnae').AsString;
      vProdutoComb.PrdsRespRetencao := Query.FieldByName('prds_resp_retencao').AsInteger;
      vProdutoComb.PrdsExigenciaISS := Query.FieldByName('prds_exigencia_iss').AsInteger;
      vProdutoComb.PrdsNrProcesso := Query.FieldByName('prds_nr_processo').AsString;
      vProdutoComb.PrdsAliqISS := Query.FieldByName('prds_aliq_iss').AsCurrency;
      vProdutoComb.PrdsIssRetido := Query.FieldByName('prds_iss_retido').AsString;
      vProdutoComb.PrdsAliqPIS := Query.FieldByName('prds_aliq_pis').AsCurrency;
      vProdutoComb.PrdsPisRetido := Query.FieldByName('prds_pis_retido').AsString;
      vProdutoComb.PrdsAliqCofins := Query.FieldByName('prds_aliq_cofins').AsCurrency;
      vProdutoComb.PrdsCofinsRetido := Query.FieldByName('prds_cofins_retido').AsString;
      vProdutoComb.PrdsAliqCSLL := Query.FieldByName('prds_aliq_csll').AsCurrency;
      vProdutoComb.PrdsCsllRetido := Query.FieldByName('prds_csll_retido').AsString;
      vProdutoComb.PrdsAliqIR := Query.FieldByName('prds_aliq_ir').AsCurrency;
      vProdutoComb.PrdsIrRetido := Query.FieldByName('prds_ir_retido').AsString;
      vProdutoComb.PrdsAliqINSS := Query.FieldByName('prds_aliq_inss').AsCurrency;
      vProdutoComb.PrdsInssRetido := Query.FieldByName('prds_inss_retido').AsString;
      vProdutoComb.PrdsIncentivadorCultural := Query.FieldByName('prds_incentivador_cultural').AsString;
      vProdutoComb.PrdsCstPisCofins := Query.FieldByName('prds_cst_pis_cofins').AsString;
      vProdutoComb.PrdsAliqDeducao := Query.FieldByName('prds_aliq_deducao').AsCurrency;
      vProdutoComb.PrdsTipoMarcador := Query.FieldByName('PRDS_TIPO_MARCADOR').AsString;
      vProdutoComb.PrdsCalculaAutMarcador := Query.FieldByName('PRDS_CALCULA_AUT_MARCADOR').AsString;
      vProdutoComb.PrdsObrigarCodigoMarcador := Query.FieldByName('PRDS_OBRIGA_CODIGO_MARCADOR').AsString;
      vProdutoComb.PrdsIndOperacao := Query.FieldByName('PRDS_IND_OPERACAO').AsString;
      vProdutoComb.PrdtRegraTributaria := Query.FieldByName('PRDT_REGRA_TRIBUTARIA').AsInteger;
    end
    else
    begin
      vProdutoComb.PrdsProduto := 0;
      vProdutoComb.PrdsRespRetencao := 0;
      vProdutoComb.PrdsCodNacional := EmptyStr;
    end;

    Result := vProdutoComb;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

end.
