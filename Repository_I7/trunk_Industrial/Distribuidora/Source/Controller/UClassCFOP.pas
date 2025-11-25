unit UClassCFOP;

interface

uses UClassGlobal, UDMCFOP, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassNaturezaOperacao, UClassProduto,
     UClassCliente, UDMNotaFiscalEmitida;

type
  TCFOP = Class
  Protected
    FCfopCodigo: string;
    FCfopDescricao: string;
    FCfopEntradaSaida: string;
    FCfopGrupo: Integer;

  Published
    property CfopCodigo : string read FCfopCodigo write FCfopCodigo;
    property CfopDescricao : string read FCfopDescricao write FCfopDescricao;
    property CfopEntradaSaida : string read FCfopEntradaSaida write FCfopEntradaSaida;
    property CfopGrupo : Integer read FCfopGrupo write FCfopGrupo;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(pEntradaSaida: String): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarQueryListaPesquisaCFOP(): TFDQuery;
  procedure FecharQueryListaPesquisaCFOP();
  function RetornarDadosCFOP(pCfop: string): TCFOP;
  function RetornarEntradaCFOP(pTipo, pCFOP: string): string;
  function RetornarCFOP(pObjNatOp: TNaturezaOperacao; pObjProduto: TProduto; pUFDest: String; pTipoNFe: string = ''): string;
  function RetornarCFOPDevolucao(pCFOPNatOp, pUFDestino, pCST: String; pOrigem: string = ''): String;


  implementation

{ TCidade }

procedure AbrirQueryLista;
begin
  DMCFOP.fdqryLISTA_CFOP.Open();
end;

procedure FecharQueryLista;
begin
  DMCFOP.fdqryLISTA_CFOP.Close;
  if (DMCFOP.fdtrnsCFOP.Active) then
    DMCFOP.fdtrnsCFOP.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCFOP.fdqryLISTA_CFOP.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCFOP.fdqryLISTA_CFOP);
  DMCFOP.fdqryLISTA_CFOP.SQL.Clear;
  DMCFOP.fdqryLISTA_CFOP.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMCFOP.fdqryLISTA_CFOP.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCFOP.fdqryLISTA_CFOP.SQL.Add(' order by tb_cfop.cfop_codigo');
  DMCFOP.fdqryLISTA_CFOP.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCFOP.fdqryTB_CFOP.Close;
  DMCFOP.fdqryTB_CFOP.ParamByName('cfop_codigo').AsString := pAbertura.pString01;
  DMCFOP.fdqryTB_CFOP.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCFOP.fdqryTB_CFOP.State in [dsEdit, dsInsert]) then
        DMCFOP.fdqryTB_CFOP.Post;
      if (DMCFOP.fdtrnsCFOP.Active) then
        DMCFOP.fdtrnsCFOP.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMCFOP.fdqryTB_CFOP.Delete;
      if (DMCFOP.fdtrnsCFOP.Active) then
        DMCFOP.fdtrnsCFOP.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCFOP.fdqryTB_CFOP.State in [dsEdit]) then
      DMCFOP.fdqryTB_CFOP.Cancel;
    if (DMCFOP.fdtrnsCFOP.Active) then
      DMCFOP.fdtrnsCFOP.Rollback;
  end;
  DMCFOP.fdqryTB_CFOP.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCFOP.fdqryTB_CFOP.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMCFOP.fdqryTB_CFOP.Insert;
    DMCFOP.fdqryTB_CFOPCFOP_ENTRADA_SAIDA.AsString := 'E';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCFOP.fdqryTB_CFOP.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarQueryPesquisa(pEntradaSaida: String): TFDQuery;
begin
  DMCFOP.fdqryPESQUISA_CFOP.ParamByName('cfop_entrada_saida').AsString := pEntradaSaida;
  Result := DMCFOP.fdqryPESQUISA_CFOP;
end;

procedure FecharQueryPesquisa();
begin
  DMCFOP.fdqryPESQUISA_CFOP.Close;
end;

function RetornarQueryListaPesquisaCFOP(): TFDQuery;
begin
  Result := DMCFOP.fdqryLISTA_PESQUISA_CFOP;
end;

procedure FecharQueryListaPesquisaCFOP();
begin
  DMCFOP.fdqryLISTA_PESQUISA_CFOP.Close;
end;

function RetornarDadosCFOP(pCfop: string): TCFOP;
var
  Query: TFDQuery;
  vCFOP: TCFOP;
begin
  vCFOP := TCFOP.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCFOP.fdtrnsCFOP;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('  tb_cfop.cfop_codigo,                        ');
    Query.SQL.Add('  tb_cfop.cfop_descricao,                     ');
    Query.SQL.Add('  tb_cfop.cfop_entrada_saida,                 ');
    Query.SQL.Add('  tb_cfop.cfop_grupo                          ');
    Query.SQL.Add('from tb_cfop                                  ');
    Query.SQL.Add('where                                         ');
    Query.SQL.Add('   (                                          ');
    Query.SQL.Add('      (tb_cfop.cfop_codigo = :cfop_codigo)    ');
    Query.SQL.Add('   )                                          ');
    Query.ParamByName('cfop_codigo').AsString := pCfop;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCFOP.CfopCodigo         := Query.FieldByName('cfop_codigo').AsString;
      vCFOP.CfopDescricao      := Query.FieldByName('cfop_descricao').AsString;
      vCFOP.CfopEntradaSaida   := Query.FieldByName('cfop_entrada_saida').AsString;
      vCFOP.CfopGrupo          := Query.FieldByName('cfop_grupo').AsInteger;
    end
    else
      vCFOP.CfopCodigo := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCFOP;
end;

function RetornarEntradaCFOP(pTipo, pCFOP: string): string;
var
  vCfop: string;
begin
  // Revenda
  if (pTipo = '00') then
  begin
    if ((pCFOP = '5401') or (pCFOP = '5402') or (pCFOP = '5403') or (pCFOP = '5404') or (pCFOP = '5405') or (pCFOP = '5107')) then
      vCfop := '1403'
    else
    if ((pCFOP = '6401') or (pCFOP = '6402') or (pCFOP = '6403')or (pCFOP = '6404') or (pCFOP = '6405') or (pCFOP = '6107')) then
      vCfop := '2403'
    else
    if (pCFOP = '5101') or (pCFOP = '5105')then
      vCfop := '1102'
    else
    if (pCFOP = '6101') or (pCFOP = '6105') then
      vCfop := '2102'
    else
    if (Copy(pCFOP, 01, 01) = '5') then
      vCfop := '1' + Copy(pCFOP, 02, 03)
    else
    if (Copy(pCFOP, 01, 01) = '6') then
      vCfop := '2' + Copy(pCFOP, 02, 03);
  end
  else // Produtos para Industrialização 01- Materia prima, 02 - Embalagem, 10 - outros insumos
  if (pTipo = '01') or (pTipo = '02') or (pTipo = '10') then
  begin
    if ((pCFOP = '5401') or (pCFOP = '5402') or (pCFOP = '5404') or (pCFOP = '5405') or (pCFOP = '5107')) then
      vCfop := '1401'
    else
    if ((pCFOP = '6401') or (pCFOP = '6402') or (pCFOP = '6403') or (pCFOP = '6404') or (pCFOP = '6405') or (pCFOP = '6107')) then
      vCfop := '2401'
    else
    if (pCFOP = '5101') or (pCFOP = '5105')then
      vCfop := '1101'
    else
    if (pCFOP = '6101') or (pCFOP = '6105') or (pCFOP = '6102') then
      vCfop := '2101'
    else
    if (Copy(pCFOP, 01, 01) = '5') then
      vCfop := '1' + Copy(pCFOP, 02, 03)
    else
    if (Copy(pCFOP, 01, 01) = '6') then
      vCfop := '2' + Copy(pCFOP, 02, 03);
  end
  else // Produtos para Industrialização 01- Materia prima, 02 - Embalagem, 10 - outros insumos
  if (pTipo = '04') then
  begin
    if (Copy(pCFOP, 01, 01) = '5') then
      vCfop := '1' + Copy(pCFOP, 02, 03)
    else
    if (Copy(pCFOP, 01, 01) = '6') then
      vCfop := '2' + Copy(pCFOP, 02, 03);
  end
  else // 07 - Uso Consumo
  if (pTipo = '07') then
  begin
    if ((pCFOP = '5401') or (pCFOP = '5402') or (pCFOP = '5404') or (pCFOP = '5405') or (pCFOP = '5107')) then
      vCfop := '1407'
    else
    if ((pCFOP = '6401') or (pCFOP = '6402') or (pCFOP = '6403') or (pCFOP = '6404') or (pCFOP = '6405') or (pCFOP = '6107')) then
      vCfop := '2407'
    else
    if (pCFOP = '5101') or (pCFOP = '5105')then
      vCfop := '1556'
    else
    if (pCFOP = '6101') or (pCFOP = '6105') then
      vCfop := '2556'
    else
    if (Copy(pCFOP, 01, 01) = '5') then
      vCfop := '1' + Copy(pCFOP, 02, 03)
    else
    if (Copy(pCFOP, 01, 01) = '6') then
      vCfop := '2' + Copy(pCFOP, 02, 03);
  end
  else // 07 - Ativo
  if (pTipo = '08') then
  begin
    if ((pCFOP = '5401') or (pCFOP = '5402') or (pCFOP = '5404') or (pCFOP = '5405') or (pCFOP = '5107')) then
      vCfop := '1406'
    else
    if ((pCFOP = '6401') or (pCFOP = '6402') or (pCFOP = '6403') or (pCFOP = '6404') or (pCFOP = '6405') or (pCFOP = '6107')) then
      vCfop := '2406'
    else
    if (pCFOP = '5101') or (pCFOP = '5105')then
      vCfop := '1551'
    else
    if (pCFOP = '6101') or (pCFOP = '6105') then
      vCfop := '2551'
    else
    if (Copy(pCFOP, 01, 01) = '5') then
      vCfop := '1' + Copy(pCFOP, 02, 03)
    else
    if (Copy(pCFOP, 01, 01) = '6') then
      vCfop := '2' + Copy(pCFOP, 02, 03);
  end;

  if (UClassCFOP.RetornarDadosCFOP(vCfop).CfopCodigo <> EmptyStr) then
    Result := vCfop
  else
    Result := EmptyStr;
end;

function RetornarCFOP(pObjNatOp: TNaturezaOperacao; pObjProduto: TProduto; pUFDest: String; pTipoNFe: string = ''): string;
var
  vObjCliente: TCliente;
  vCfop, vRegimeCli: string;
begin
  vObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                    EmptyStr,
                                                    pTipoNFe);
  try
    vObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                      EmptyStr,
                                                      pTipoNFe);
    vRegimeCli := vObjCliente.CliRegime;
  finally
    FreeAndNil(vObjCliente);
  end;

  if (pUFDest = TGlobal.GetInstance.EstSigla) then
  begin
    // BRINDE
    if (pObjNatOp.NopCfop = '5910') or (pObjNatOp.NopCfop = '6910') then
      vCfop := '5910'
    else // OUTRAS SAIDAS
    if (pObjNatOp.NopCfop = '5949') or (pObjNatOp.NopCfop = '6949') then
      vCfop := '5949'
    else // PeRDA
    if (pObjNatOp.NopCfop = '5927') or (pObjNatOp.NopCfop = '6927') then
      vCfop := '5927'
    else // devolucao
    if (pObjNatOp.NopCfop = '5411') or (pObjNatOp.NopCfop = '6411') or (pObjNatOp.NopCfop = '5201') or
       (pObjNatOp.NopCfop = '6201') or (pObjNatOp.NopCfop = '5202') or (pObjNatOp.NopCfop = '6202')
    then
    begin
      if (pObjProduto.PrdProdTributo.PrdtIcmsCst = '60') or (pObjProduto.PrdProdTributo.PrdtIcmsCst = '500') then
        vCfop := '5411'
      else
      if (pObjNatOp.NopCfop = '5201') or (pObjNatOp.NopCfop = '6201') then
        vCfop := '5201'
      else // devolucao
      if (pObjNatOp.NopCfop = '5202') or (pObjNatOp.NopCfop = '6202') then
        vCfop := '5202';
    end
    else // VENDAS
    if (pObjNatOp.NopCfop = '5405') or (pObjNatOp.NopCfop = '6404') or (pObjNatOp.NopCfop = '5403') or (pObjNatOp.NopCfop = '6403') or
       (pObjNatOp.NopCfop = '6401') or (pObjNatOp.NopCfop = '5401') or (pObjNatOp.NopCfop = '5101') or (pObjNatOp.NopCfop = '6101') or
       (pObjNatOp.NopCfop = '5102') or (pObjNatOp.NopCfop = '6102')
    then
    begin
      if ((((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4))) and (pObjProduto.PrdProdTributo.PrdtIcmsCsosn = '500')) then
      begin
        if (pObjNatOp.NopCfop = '5405') or (pObjNatOp.NopCfop = '6404') then
          vCfop := '5405'
        else
        if (TGlobal.GetInstance.EmpCnpj = '46727508000197') then
          vCfop := '5405'
        else
          vCfop := '5403';
      end
      else
      if (pObjProduto.PrdProdTributo.PrdtIcmsCst = '60') then
      begin
        if (pObjNatOp.NopCfop = '5405') or (pObjNatOp.NopCfop = '6404') then
          vCfop := '5405'
        else
        if (TGlobal.GetInstance.EmpCnpj = '46727508000197') then
          vCfop := '5405'
        else
          vCfop := '5403';
      end
      else
      if (pObjProduto.PrdProdTributo.PrdtIcmsCst = '10') or (pObjProduto.PrdProdTributo.PrdtIcmsCst = '70') then
      begin
        vCfop := '5401';
      end
      else
      begin
        if not(TGlobal.GetInstance.EmpTipoEmpresa = 'I') then
        begin
          // Se produto for 04 - PRODUTO ACABADO (de produção do estabelecimento)
          if (pObjProduto.PrdProdTributo.PrdtTipoProduto = '04') then
            vCfop := '5101'
          else
            vCfop := '5102'
        end
        else
          vCfop := pObjNatOp.NopCfop;
      end;
    end
    else
      vCfop := pObjNatOp.NopCfop;
  end
  else
  begin
    // Brinde
    if (pObjNatOp.NopCfop = '5910') or (pObjNatOp.NopCfop = '6910') then
      vCfop := '6910'
    else  // OUTRAS SAIDAS
    if (pObjNatOp.NopCfop = '5949') or (pObjNatOp.NopCfop = '6949') then
      vCfop := '6949'
    else  // PERDAS
    if (pObjNatOp.NopCfop = '5927') or (pObjNatOp.NopCfop = '6927') then
      vCfop := '6927'
    else // devolucao
    if (pObjNatOp.NopCfop = '5411') or (pObjNatOp.NopCfop = '6411') or (pObjNatOp.NopCfop = '5201') or
       (pObjNatOp.NopCfop = '6201') or (pObjNatOp.NopCfop = '5202') or (pObjNatOp.NopCfop = '6202')
    then
    begin
      if (pObjProduto.PrdProdTributo.PrdtIcmsCst = '60') or (pObjProduto.PrdProdTributo.PrdtIcmsCst = '500') then
        vCfop := '6411'
      else
      if (pObjNatOp.NopCfop = '5201') or (pObjNatOp.NopCfop = '6201') then
        vCfop := '6201'
      else // devolucao
      if (pObjNatOp.NopCfop = '5202') or (pObjNatOp.NopCfop = '6202') then
        vCfop := '6202';
    end
    else // VENDAS
    if (pObjNatOp.NopCfop = '5405') or (pObjNatOp.NopCfop = '6404') or (pObjNatOp.NopCfop = '5403') or (pObjNatOp.NopCfop = '6403') or
       (pObjNatOp.NopCfop = '6401') or (pObjNatOp.NopCfop = '5401') or (pObjNatOp.NopCfop = '5101') or (pObjNatOp.NopCfop = '6101') or
       (pObjNatOp.NopCfop = '5102') or (pObjNatOp.NopCfop = '6102')
    then
    begin
      begin
        if (pObjProduto.PrdProdTributo.PrdtIcmsCst = '60') or (pObjProduto.PrdProdTributo.PrdtIcmsCst = '500') then
        begin
          if (TGlobal.GetInstance.EmpCnpj = '46727508000197') then
          begin
            if (pObjNatOp.NopCfop = '5405') or (pObjNatOp.NopCfop = '6404') then
              vCfop := '6404'
            else
              vCfop := '6403';

            if vRegimeCli = 'C' then
              vCfop := '6108';

            if vRegimeCli = 'M' then
              vCfop := '6102';
          end
          else
          begin
            if (pObjNatOp.NopCfop = '5405') or (pObjNatOp.NopCfop = '6404') then
              vCfop := '6404'
            else
              vCfop := '6403';
          end;
        end
        else
        if (pObjProduto.PrdProdTributo.PrdtIcmsCst = '10') or (pObjProduto.PrdProdTributo.PrdtIcmsCst = '70') then
        begin
          if (TGlobal.GetInstance.EmpCnpj = '46727508000197') then
          begin
            vCfop := '6403';

            if vRegimeCli = 'C' then
              vCfop := '6108';
          end
          else
            vCfop := '6401';
        end
        else
        begin
          // Se produto for 04 - PRODUTO ACABADO (de produção do estabelecimento)
          if (TGlobal.GetInstance.EmpCnpj = '46727508000197') then
          begin
            if (pObjProduto.PrdProdTributo.PrdtTipoProduto = '04') then
              vCfop := '6101'
            else
              vCfop := '6102';

            if vRegimeCli = 'C' then
              vCfop := '6108';
          end
          else
          begin
            if not(TGlobal.GetInstance.EmpTipoEmpresa = 'I') then
            begin
              if (pObjProduto.PrdProdTributo.PrdtTipoProduto = '04') then
                vCfop := '6101'
              else
                vCfop := '6102';
            end
            else
              vCfop := pObjNatOp.NopCfop;
          end;
        end;
      end;
    end
    else
      vCfop := pObjNatOp.NopCfop;
  end;
  Result := vCfop;
end;

function RetornarCFOPDevolucao(pCFOPNatOp, pUFDestino, pCST: String; pOrigem: string = ''): String;
var
  vCFOP: String;
begin
  if (pCFOPNatOp = '5411') or (pCFOPNatOp = '6411') or (pCFOPNatOp = '5201') or
     (pCFOPNatOp = '6201') or (pCFOPNatOp = '5202') or (pCFOPNatOp = '6202')  then
  begin
    if (pCst = '60') or (pCst = '500') or (pCst = '10') then
    begin
      if (pUFDestino = TGlobal.GetInstance.EstSigla) then
        vCfop := '5411'
      else
        vCfop := '6411';
    end
    else
    if (pCFOPNatOp = '5201') or (pCFOPNatOp = '6201') then
    begin
      if (pUFDestino = TGlobal.GetInstance.EstSigla) then
        vCFOP := '5201'
      else
        vCfop := '6201';
    end
    else // devolucao
    begin
      if (pUFDestino = TGlobal.GetInstance.EstSigla) then
        vCfop := '5202'
      else
        vCfop := '6202';
    end;
  end
  else
  begin
    if (((pOrigem + pCST) = '000') or
       ((pOrigem + pCST) = '200') or
       ((pOrigem + pCST) = '241') or
       ((pOrigem + pCST) = '041'))
    then
    begin
      if (pUFDestino = TGlobal.GetInstance.EstSigla) then
        vCfop := '1202'
      else
        vCfop := '2202';
    end
    else
    if (((pOrigem + pCST) = '260') or
       ((pOrigem + pCST) = '060') or
       ((pOrigem + pCST) = '110'))
    then
    begin
      if (pUFDestino = TGlobal.GetInstance.EstSigla) then
        vCfop := '1411'
      else
        vCfop := '2411';
    end
    else
      vCfop := pCFOPNatOp;
  end;

  Result := vCfop;
end;

end.
