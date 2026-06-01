unit UClassIMendesApiNovo;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, Controls, Classes, DTImendes,
     Vcl.Dialogs, cxGridDBTableView, USplash, System.SysUtils, System.Variants, ACBrDFe,
     ACBrDFeSSL, ACBrMDFe, ACBrMDFeDAMDFeClass, ACBrMail, ACBrBase,
     pcnConversao, pcnAuxiliar, StrUtils, ACBrUtil, System.Math,
     System.Generics.Collections, System.Generics.Defaults, Vcl.Forms,
     FireDAC.Stan.Option, UClassProduto, cxGrid, cxGridLevel, cxGridCustomView,
     cxGridCustomTableView, cxGridTableView, cxClasses, cxControls,
     Winapi.Windows, Winapi.Messages;

Type
  TIMendesApiNovo = Class
  private

  protected

  Published
    class procedure AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro);
    class procedure ConectarIMendesApi();
    class function ConsultaProdutosIMendes(pListaProdutos: TStringList;
                                           pIndividual: Boolean;
                                           pDescricao: string): Integer;

    class procedure AbrirQueryProduto(pId: Integer);


    class procedure ConsultarTributacaoLoteIMendes(pRegistros: TCxGridDBTableView);
    class procedure AtualizarDadosRetornoIMendes(pLote: Boolean = True);
    class function ConsultaDescProdutoIMendes(pListaProdutos: TStringList; pIndividual: Boolean; pIdMendes: integer): Integer;
    class procedure RemoveDevolvidos(pListaProdutos: TStringList);
    class procedure AtualizarUltimaConsultaRetornoAlterados;

    class procedure SanearProdutos(pRegistros: TCxGridDBTableView);
    class procedure SanearProdutosAutomatico();

    class procedure AssociarProduto();

    class function FindByCodigo(const ACodigo: string): TRetornoTributos;

    class procedure ExcluirDadosDaConsulta();
    class procedure AbrirTabelaTemporaria();
    class procedure FecharTabelaTemporaria();
    class procedure AbrirListaTemporaria(pData: TDate = 0);
    class procedure AbrirProgresso();
    class procedure FecharProgresso();
    class procedure MostrarProgresso(vMsg: string; AEditarUltimaLinha: Boolean = False);
    class function EscapeJson(const S: string): string;

    class procedure AtualizarProdutoConsultado(pId: Integer);

    class procedure MontarTabelaTemporariaNovo(pRegistros: TCxGridDBTableView;
                                               pId: integer = 0;
                                               pLote: Boolean = True);

    class procedure FiltrarQuery(pObjProduto: TProduto; pValor: String = ''; pFiltro: String = ''; pCampo: String = '');
    class procedure AbrirListaSelecionarItens();

    class function GridValueAsString(const V: Variant): string;
    class function GridValueAsInt(const V: Variant): Integer;
    class function GridValueAsFloat(const V: Variant): Double;

  End;

var
  SqlProdConsulta: String;
  FProcessandoLote: Boolean = False;  // <<< NOVO: flag de reentrância

implementation

{ TIMendesApiNovo }

uses UManPainelIMendesNovo, UDMProduto, UDMImendesNovo, ULoadingiMendes;
  //UClassRegraTributaria, ULoadingiMendes;

class procedure TIMendesApiNovo.AbrirListaSelecionarItens;
begin
  TThread.CreateAnonymousThread(
  procedure
  begin
    TThread.Synchronize(TThread.CurrentThread,
                       procedure
                       begin
                         ConstruiSplash('Aguarde... Atualizando os dados!', 'V', False);
                         try
                           DMImendesNovo.fdqryLISTA_PRODUTO.DisableControls;
                           DMImendesNovo.fdqryLISTA_PRODUTO.Close;
                           DMImendesNovo.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
                           DMImendesNovo.fdqryLISTA_PRODUTO.Open;
                           DMImendesNovo.fdqryLISTA_PRODUTO.EnableControls;
                         finally
                           DestruirSplash;
                         end;
                       end);
  end).Start;
end;

class procedure TIMendesApiNovo.AbrirListaTemporaria(pData: TDate);
begin
  TThread.CreateAnonymousThread(
  procedure
  begin
    TThread.Synchronize(TThread.CurrentThread,
                       procedure
                       begin
                         ConstruiSplash('Aguarde... Atualizando os dados!', 'V', False);
                         try
                           DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.DisableControls;
                           DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.Close;
                           DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

                           if pData > 0 then
                             DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.ParamByName('pdate').AsDate := pData
                           else
                             DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.ParamByName('pdata').Clear;

                           DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.Open;
                         finally
                           DestruirSplash;
                           DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.EnableControls;

                           if (DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESTOTAL_REGISTROS.AsInteger > 0) then
                           begin
                             DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.FetchAll;
                             DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.First;
                           end;
                         end;
                       end);
  end).Start;
end;


class procedure TIMendesApiNovo.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro);
begin
  FrmManPainelIMendesNovo := TFrmManPainelIMendesNovo.Create(AOwner, pAcao, pAbertura);
  try
    FrmManPainelIMendesNovo.ShowModal;
  finally
    FreeAndNil(FrmManPainelIMendesNovo);
  end;
end;

class procedure TIMendesApiNovo.AtualizarDadosRetornoIMendes(pLote: Boolean);
var
  i: Integer;
  idTemp, vRetorno, vFoiIMendes: string;
  vParametroAbertura: TParametro;
  vProduto: TProduto;
  vProdutoBarras: TProdutoCodBarras;
  pTotReg: Integer;
  vRetcodigo: Int64;
  Query: TFDQuery;
begin
  if pLote then
  begin
    if (DMBase.DTImendesApi.RetornoTributos.Count > 0) then
      MostrarProgresso('Atualizando ' + FormatFloat('###0', DMBase.DTImendesApi.RetornoTributos.Count) + ' itens retornados da Zyon Sync.');
  end;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMProduto.fdtrnsProduto;
  try
    for i := 0 to Pred(DMBase.DTImendesApi.RetornoTributos.Count) do
    begin
      Application.ProcessMessages;
      if pLote then
      begin
        if (DMBase.DTImendesApi.RetornoTributos.Count > 0) then
          MostrarProgresso('Atualizando ' +  IntToStr(i + 1) + ' de ' + FormatFloat('###0', DMBase.DTImendesApi.RetornoTributos.Count) + ' itens retornados da Zyon Sync.', True);
      end;

      idTemp := StringReplace(DMBase.DTImendesApi.RetornoTributos[i].Codigo, TGlobal.GetInstance.EmpCNPJ, '', [rfIgnoreCase]);
      vFoiIMendes := DMBase.DTImendesApi.RetornoTributos[i].PesqPeloIMendes;

       if (idTemp <> '') and TryStrToInt64(idTemp, vRetcodigo) and (vRetcodigo > 0) then
      begin
        if (vFoiIMendes = 'S') then
          vProduto := UClassProduto.RetornarDadosProduto(0, 0, '', False, vRetcodigo)
        else
          vProduto := UClassProduto.RetornarDadosProduto(vRetcodigo);

        if (vProduto.PrdID = 0) then
        begin

          //Procuro pelo código de barras que vem puro com 14 caracteres
          vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(IntToStr(vRetcodigo));

          if (vProdutoBarras.PrdcProduto = 0) then
          begin
            vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(Copy(DMBase.DTImendesApi.RetornoTributos[i].Codigo, 2, 13));

            if (vProdutoBarras.PrdcProduto = 0) then
              vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(Copy(DMBase.DTImendesApi.RetornoTributos[i].Codigo, 3, 12));

            if (vProdutoBarras.PrdcProduto = 0) then
              vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(Copy(DMBase.DTImendesApi.RetornoTributos[i].Codigo, 6, 8));

            vProduto := UClassProduto.RetornarDadosProduto(vProdutoBarras.PrdcProduto);
          end;

          //Procuro pelo código de barras que vem puro com 14 caracteres
          vProduto := UClassProduto.RetornarDadosProduto(vProdutoBarras.PrdcProduto);
        end;

        if (vProduto.PrdID > 0) then
        begin
          with Query do
          begin
            Close;
            SQL.Clear;
            SQL.Add('  UPDATE OR INSERT INTO TB_CONSULTA_IMENDES (   ');
            SQL.Add('       PRD_EMPRESA,                             ');
            SQL.Add('       PRD_ID,                                  ');
            SQL.Add('       PRD_NCM_NOVO,                            ');
            SQL.Add('       PRDT_CEST_NOVO,                          ');
            SQL.Add('       PRDT_PIS_CST_ENT_NOVO,                   ');
            SQL.Add('       PRDT_PIS_CST_SAI_NOVO,                   ');
            SQL.Add('       PRDT_PIS_ALIQ_SAI_NOVO,                  ');
            SQL.Add('       PRDT_CONFINS_ALIQ_SAI_NOVO,              ');
            SQL.Add('       PRDT_PIS_ALIQ_ENT_NOVO,                  ');
            SQL.Add('       PRDT_CONFINS_ALIQ_ENT_NOVO,              ');
            SQL.Add('       PRDT_PIS_NAT_NOVO,                       ');
            SQL.Add('       PRDT_IPI_CST_NOVO,                       ');
            SQL.Add('       PRDT_IPI_CST_ENT_NOVO,                   ');
            SQL.Add('       PRDT_IPI_ALIQ_NOVO,                      ');
            SQL.Add('       PRDT_IPI_ENQ_NOVO,                       ');
            SQL.Add('       PRDT_ICMS_ORIGEM_NOVO,                   ');
            SQL.Add('       PRDT_ICMS_CST_NOVO,                      ');
            SQL.Add('       PRDT_ICMS_ALIQ_NOVO,                     ');
            SQL.Add('       PRDT_ICMS_CSOSN_NOVO,                    ');
            SQL.Add('       PRDT_DIF_ALIQ_NOVO,                      ');
            SQL.Add('       PRDT_COD_BENEF_NOVO,                     ');
            SQL.Add('       PRDT_ICMS_RED_BC_NOVO,                   ');
            SQL.Add('       PRDT_FCP_ALIQ_NOVO,                      ');
            SQL.Add('       PRDT_ICMS_ST_RED_BC_NOVO,                ');
            SQL.Add('       PRDT_ICMS_ST_ALIQ_NOVO,                  ');
            SQL.Add('       PRDT_AMPARO_LEGAL_IMENDES_NOVO,          ');
            SQL.Add('       PRD_DT_CONSULTA_IMENDES,                 ');
            SQL.Add('       PRD_HR_CONSULTA_IMENDES,                 ');
            SQL.Add('       PRD_STATUS_CONSULTA_IMENDES)             ');
            SQL.Add('   VALUES (:PRD_EMPRESA,                        ');
            SQL.Add('       :PRD_ID,                                 ');
            SQL.Add('       :PRD_NCM_NOVO,                           ');
            SQL.Add('       :PRDT_CEST_NOVO,                         ');
            SQL.Add('       :PRDT_PIS_CST_ENT_NOVO,                  ');
            SQL.Add('       :PRDT_PIS_CST_SAI_NOVO,                  ');
            SQL.Add('       :PRDT_PIS_ALIQ_SAI_NOVO,                 ');
            SQL.Add('       :PRDT_CONFINS_ALIQ_SAI_NOVO,             ');
            SQL.Add('       :PRDT_PIS_ALIQ_ENT_NOVO,                 ');
            SQL.Add('       :PRDT_CONFINS_ALIQ_ENT_NOVO,             ');
            SQL.Add('       :PRDT_PIS_NAT_NOVO,                      ');
            SQL.Add('       :PRDT_IPI_CST_NOVO,                      ');
            SQL.Add('       :PRDT_IPI_CST_ENT_NOVO,                  ');
            SQL.Add('       :PRDT_IPI_ALIQ_NOVO,                     ');
            SQL.Add('       :PRDT_IPI_ENQ_NOVO,                      ');
            SQL.Add('       :PRDT_ICMS_ORIGEM_NOVO,                  ');
            SQL.Add('       :PRDT_ICMS_CST_NOVO,                     ');
            SQL.Add('       :PRDT_ICMS_ALIQ_NOVO,                    ');
            SQL.Add('       :PRDT_ICMS_CSOSN_NOVO,                   ');
            SQL.Add('       :PRDT_DIF_ALIQ_NOVO,                     ');
            SQL.Add('       :PRDT_COD_BENEF_NOVO,                    ');
            SQL.Add('       :PRDT_ICMS_RED_BC_NOVO,                  ');
            SQL.Add('       :PRDT_FCP_ALIQ_NOVO,                     ');
            SQL.Add('       :PRDT_ICMS_ST_RED_BC_NOVO,               ');
            SQL.Add('       :PRDT_ICMS_ST_ALIQ_NOVO,                 ');
            SQL.Add('       :PRDT_AMPARO_LEGAL_IMENDES_NOVO,         ');
            SQL.Add('       CURRENT_DATE,                            ');
            SQL.Add('       CURRENT_TIME,                            ');
            SQL.Add('       ''S'')                                   ');
            SQL.Add('   MATCHING (PRD_EMPRESA, PRD_ID);              ');

            ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            ParamByName('PRD_ID').AsInteger      := vProduto.PrdID;

            ParamByName('PRD_NCM_NOVO').AsString  := DMBase.DTImendesApi.RetornoTributos[i].Ncm;
            ParamByName('PRDT_CEST_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].Cest;

            ParamByName('PRDT_PIS_CST_ENT_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].CstPisCofinsEnt;
            ParamByName('PRDT_PIS_CST_SAI_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].CstPisCofinsSai;

            ParamByName('PRDT_PIS_ALIQ_SAI_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqPis;
            ParamByName('PRDT_CONFINS_ALIQ_SAI_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqCofins;

            ParamByName('PRDT_PIS_ALIQ_ENT_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqPis;
            ParamByName('PRDT_CONFINS_ALIQ_ENT_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqCofins;

            ParamByName('PRDT_PIS_NAT_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].CodEFD;

            if TGlobal.GetInstance.EmpTipoEmpresa = 'I' then
            begin
              ParamByName('PRDT_IPI_CST_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].CstIPISai;
              ParamByName('PRDT_IPI_CST_ENT_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].CstIPIEnt;
              ParamByName('PRDT_IPI_ALIQ_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqIPI;
              ParamByName('PRDT_IPI_ENQ_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].CodEnqIPI;
            end
            else
            begin
              ParamByName('PRDT_IPI_CST_NOVO').AsString := '99';
              ParamByName('PRDT_IPI_CST_ENT_NOVO').AsString := '49';
              ParamByName('PRDT_IPI_ALIQ_NOVO').AsFloat := 0;
              ParamByName('PRDT_IPI_ENQ_NOVO').AsString := '';
            end;

            ParamByName('PRDT_ICMS_ORIGEM_NOVO').AsString := Copy(DMBase.DTImendesApi.RetornoTributos[i].Cst,1,1);
            ParamByName('PRDT_ICMS_CST_NOVO').AsString    := Copy(DMBase.DTImendesApi.RetornoTributos[i].Cst,2,2);
            ParamByName('PRDT_ICMS_ALIQ_NOVO').AsFloat    := DMBase.DTImendesApi.RetornoTributos[i].AliqICMS - DMBase.DTImendesApi.RetornoTributos[i].Fcp;
            ParamByName('PRDT_ICMS_CSOSN_NOVO').AsString  := DMBase.DTImendesApi.RetornoTributos[i].CSOSN;

            if ParamByName('PRDT_ICMS_CST_NOVO').AsString = '60' then
              ParamByName('PRDT_ICMS_ALIQ_NOVO').AsFloat := 0;

            ParamByName('PRDT_DIF_ALIQ_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].pDifer;
            ParamByName('PRDT_COD_BENEF_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].codBeneficio;

            ParamByName('PRDT_ICMS_RED_BC_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].reducaobcicms;
            ParamByName('PRDT_FCP_ALIQ_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].Fcp;

            ParamByName('PRDT_ICMS_ST_RED_BC_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].reducaobcicmsst;
            ParamByName('PRDT_ICMS_ST_ALIQ_NOVO').AsFloat := DMBase.DTImendesApi.RetornoTributos[i].aliqicmsst;

            ParamByName('PRDT_AMPARO_LEGAL_IMENDES_NOVO').AsString := DMBase.DTImendesApi.RetornoTributos[i].ampLegal;

            ExecSQL;
          end;
        end;
      end;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TIMendesApiNovo.AbrirProgresso;
begin
  FrmLoadingiMendes := TFrmLoadingiMendes.Create(Nil, '', 'A');
end;

class procedure TIMendesApiNovo.AbrirQueryProduto(pId: Integer);
begin
  DMImendesNovo.fdqryPRODUTO_IMENDES.Close;
  DMImendesNovo.fdqryPRODUTO_IMENDES.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMImendesNovo.fdqryPRODUTO_IMENDES.ParamByName('prd_id').AsInteger := pId;
  DMImendesNovo.fdqryPRODUTO_IMENDES.Open();
end;

class procedure TIMendesApiNovo.AbrirTabelaTemporaria;
begin
  DMImendesNovo.fdqryTB_CONSULTA_IMENDES.Close;
  DMImendesNovo.fdqryTB_CONSULTA_IMENDES.Open;
end;

class procedure TIMendesApiNovo.AssociarProduto;
var
  pAbertura: TParametro;
  vListaProdutos: TStringList;
  vCodProduto, vDescProduto,  vTipoCodigo, vCodIMendes, vRefeicao: string;
begin
  pAbertura.pInteger01 := uClassProduto.AbrirPesquisaProduto('F', '', 0);

  if (pAbertura.pInteger01 > 0) then
  begin
    ConstruiSplash('Associando produto', 'V', False);
    try
      pAbertura.pInteger01 := pAbertura.pInteger01;

      UClassProduto.IniciarCadastro('A', pAbertura);
      DMProduto.fdqryTB_PRODUTOPRD_CODIGO_IMENDES.AsInteger := DMImendesNovo.fdmtbRETORNO_PRODUTOIMENDES_ID.AsInteger;
      DMProduto.fdqryTB_PRODUTOPRD_STATUS_CONSULTA_IMENDES.AsString := 'N';
      vCodProduto  := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
      vDescProduto := DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
      vCodIMendes  := DMProduto.fdqryTB_PRODUTOPRD_CODIGO_IMENDES.AsString;
      vRefeicao := iif(DMProduto.fdqryTB_PRODUTOPRD_REFEICAO.AsString = 'S', 'S', 'N');

      UClassProduto.FinalizarCadastro('CON', 'A');

      vListaProdutos := TStringList.Create;
      try
        if (vCodIMendes <> EmptyStr) then
          vTipoCodigo := '2';

        vListaProdutos.Add(vCodProduto + '|' +
                               vCodIMendes + '|' +
                               vDescProduto + '|' +
                               vRefeicao  + '|' +
                               vTipoCodigo);

        TIMendesApiNovo.ConsultaProdutosIMendes(vListaProdutos, True, EmptyStr);
      finally
        FreeAndNil(vListaProdutos);
      end;
      TIMendesApiNovo.MontarTabelaTemporariaNovo(nil, pAbertura.pInteger01, False);
      TIMendesApiNovo.AtualizarDadosRetornoIMendes(False);

    finally
      DestruirSplash();
      FecharProgresso;
    end;
  end;
end;

class procedure TIMendesApiNovo.AtualizarProdutoConsultado(pId: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMProduto.fdtrnsProduto;
  try
    with Query do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' UPDATE TB_CONSULTA_IMENDES                 ');
      SQL.Add(' SET                                        ');
      SQL.Add('     PRD_DT_CONSULTA_IMENDES = CURRENT_DATE,');
      SQL.Add('     PRD_HR_CONSULTA_IMENDES = CURRENT_TIME ');
      SQL.Add(' WHERE PRD_EMPRESA = :PRD_EMPRESA           ');
      SQL.Add('   AND PRD_ID = :PRD_ID                     ');
      ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      ParamByName('PRD_ID').AsInteger := pId;

      ExecSQL;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TIMendesApiNovo.ConsultarTributacaoLoteIMendes(pRegistros: TCxGridDBTableView);
var
  i: Integer;
  Resposta, vCodProduto, vDescProduto, vRefeicao, vTipoCodigo, vCodIMendes, vCodBarras: string;
  vListaProdutos: TStringList;
  ParametroAbertura: TParametro;
  vPagContar, vPagAtual: Double;
  CurrentBookmark: TBookmark;
begin
  // ---------------------------------------------------------------
  // Proteção contra reentrância:
  // Application.ProcessMessages dentro do loop pode despachar um
  // segundo clique do usuário no mesmo botão, chamando esta procedure
  // novamente "por cima" da execução atual. Esta flag impede isso.
  // ---------------------------------------------------------------
  if FProcessandoLote then
    Exit;

  FProcessandoLote := True;
  try
    if not (pRegistros.Controller.SelectedRecordCount > 0) then
    begin
      MessageDlg('Nenhum produto selecionado.', mtError, [mbOK], 0);
      Exit;
    end;

    vListaProdutos := TStringList.Create;
    try
      vPagAtual := 1;

      try
        SetRoundMode(rmUp);
        vPagContar := Round((pRegistros.Controller.SelectedRecordCount / TGlobal.GetInstance.EmpiTotRegConsulta));
      finally
        SetRoundMode(rmNearest);
      end;

      DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.DisableControls;

      // Abro a tela de progresso
      AbrirProgresso;
      MostrarProgresso(SlineBreak + 'Enviado(s) 1 de '  + FormatFloat('###0', pRegistros.Controller.SelectedRecordCount));
      MostrarProgresso('Criando lista consulta Zyon Sync.');

      for I := 0 to (pRegistros.Controller.SelectedRecordCount - 1) do
      begin
        // ProcessMessages só a cada 50 iterações, para reduzir
        // a janela em que reentrâncias podem ocorrer e melhorar
        // o desempenho do loop.
        if (I mod 50) = 0 then
          Application.ProcessMessages;

        vCodBarras := VarToStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_COD_BARRAS').Index]);

        vCodProduto :=  Trim(Copy(VarToStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_ID').Index]), 1, 20));

        vCodIMendes := VarToStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_CODIGO_IMENDES').Index]);

        // Retiro caracteres especiais
        vDescProduto := EscapeJson(TGlobal.GetInstance.SubstituirCaracterEspecial(String(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_DESCRICAO').Index]), True));
        vDescProduto := StringReplace(vDescProduto, '''', '', [rfReplaceAll, rfIgnoreCase]);
        vDescProduto := Copy(Trim(StringReplace(vDescProduto, '\', '', [rfReplaceAll, rfIgnoreCase])), 1, 60);

        if not (vDescProduto = '') then
        begin
          if (vCodIMendes <> EmptyStr) then
            vTipoCodigo := '2'
          else
          if (vCodBarras = '') then
          begin
            vCodProduto := TGlobal.GetInstance.EmpCNPJ + vCodProduto;
            vTipoCodigo := '1'
          end
          else
          if not (vCodBarras = '') then
          begin
            if ValidarGTIN(vCodBarras) then
            begin
              vCodProduto := vCodBarras;
              vTipoCodigo := '0'
            end
            else
            begin
              vCodProduto := TGlobal.GetInstance.EmpCNPJ + vCodProduto;
              vTipoCodigo := '1';
            end;
          end
        end;

        if (vCodProduto = EmptyStr) then
          vTipoCodigo := '1';

        if (Trim(vDescProduto) = EmptyStr) then
        begin
          vCodProduto := TGlobal.GetInstance.EmpCNPJ + vCodProduto;
          vTipoCodigo := '1';
          vDescProduto := 'SEM DESCRICAO';
        end;

        vRefeicao := iif(VarToStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_REFEICAO').Index]) = 'S', 'S', 'N');

        if (vCodIMendes <> EmptyStr) then
        begin
          vListaProdutos.Add(vCodProduto + '|' +
                             vCodIMendes + '|' +
                             vDescProduto + '|' +
                             vRefeicao  + '|' +
                             vTipoCodigo);
        end
        else
        begin
          vListaProdutos.Add(vCodProduto + '|' +
                           vDescProduto + '|' +
                           vRefeicao  + '|' +
                           vTipoCodigo);
        end;

        // Coloco data e hora da consulta
        TIMendesApiNovo.AtualizarProdutoConsultado(Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_ID').Index]));

        if (vListaProdutos.Count >= TGlobal.GetInstance.EmpiTotRegConsulta) then
        begin
          MostrarProgresso('Farejando Tributação na Zyon Sync');
          TIMendesApiNovo.ConsultaProdutosIMendes(vListaProdutos, False, EmptyStr);
          TIMendesApiNovo.AtualizarDadosRetornoIMendes;

          vPagAtual := vPagAtual + 1;

          MostrarProgresso(SlineBreak + 'Enviado(s) ' + FormatFloat('###0', vPagAtual) + ' de '  + FormatFloat('###0', vPagContar));
          MostrarProgresso('Criando lista Zyon Sync.');

          vListaProdutos.Clear;
        end;

        DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.Next;
      end;

      if (vListaProdutos.Count > 0) then
      begin
        MostrarProgresso('Farejando Tributação na Zyon Sync');
        TIMendesApiNovo.ConsultaProdutosIMendes(vListaProdutos, False, EmptyStr);
        TIMendesApiNovo.AtualizarDadosRetornoIMendes;
      end;
    finally
      DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.EnableControls;
      TIMendesApiNovo.AbrirListaTemporaria;
      TIMendesApiNovo.FecharProgresso;
      // Correção: liberar sempre que o objeto existir, não só quando Count > 0
      if Assigned(vListaProdutos) then
        FreeAndNil(vListaProdutos);
    end;

  finally
    // Libera a flag, permitindo nova execução em chamadas futuras
    FProcessandoLote := False;
  end;
end;

class function TIMendesApiNovo.EscapeJson(const S: string): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do
  begin
    // Mantém somente caracteres válidos para JSON
    if Ord(S[I]) >= 32 then
      Result := Result + S[I]
    else
      Result := Result + ' '; // substitui controle por espaço
  end;

  // Remove espaços duplicados
  while Pos('  ', Result) > 0 do
    Result := StringReplace(Result, '  ', ' ', [rfReplaceAll]);

  Result := Trim(Result);
end;

class procedure TIMendesApiNovo.ExcluirDadosDaConsulta;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Delete from tb_consulta_imendes ');
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
    TIMendesApiNovo.AbrirListaTemporaria;
  end;
end;

class procedure TIMendesApiNovo.FecharProgresso;
begin
  if Assigned(FrmLoadingiMendes) then
  begin
    FrmLoadingiMendes.Close;
    FreeAndNil(FrmLoadingiMendes);
  end;
end;

class procedure TIMendesApiNovo.FecharTabelaTemporaria;
begin
  DMImendesNovo.fdqryTB_CONSULTA_IMENDES.Close;
end;

class procedure TIMendesApiNovo.FiltrarQuery(pObjProduto: TProduto; pValor, pFiltro, pCampo: String);
begin
  if (SqlProdConsulta = EmptyStr) then
    SqlProdConsulta := TGlobal.GetInstance.RetornarCorpoSqlNovo(DMImendesNovo.fdqryLISTA_PRODUTO);

  DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Clear;
  DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(SqlProdConsulta);

  DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' where  not exists ( ' +
                                       '   select 1 from tb_consulta_imendes ci ' +
                                       '   where ci.prd_empresa = :prd_empresa ' +
                                       '     and ci.prd_id = tb_produto.prd_id ' +
                                       ' ) ');

  if (pObjProduto.PrdID > 0) then
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto.prd_id = ' + IntToStr(pObjProduto.PrdID) + ')');

  DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_empresa = ' + IntToStr(Tglobal.GetInstance.EmpId) + ')');

  if (pObjProduto.PrdStatus <> EmptyStr) then
  begin
    if (pObjProduto.PrdStatus = 'A') then
      DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto.prd_status <> ''I'') ')
    else
      DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto.prd_status = ' + QuotedStr(pObjProduto.PrdStatus) + ')');
  end;


  if (pObjProduto.PrdTipoProduto <> EmptyStr) then
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto.prd_tipo_produto = ' + QuotedStr(pObjProduto.PrdTipoProduto) + ')');

  if (pObjProduto.PrdGrupo > 0) then
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto.prd_grupo = ' + IntToStr(pObjProduto.PrdGrupo) + ')');

  if (pObjProduto.PrdSubGrupo > 0) then
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto.prd_subgrupo = ' + IntToStr(pObjProduto.PrdSubGrupo) + ')');

  if (pObjProduto.PrdMarca > 0) then
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto.prd_marca = ' + IntToStr(pObjProduto.PrdMarca) + ')');

//  if (pObjProduto.PrdProdTributo.PrdtGrupoTrib > 0) then
//    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and ( tb_produto_tributo.prdt_grupo_trib = ' + IntToStr(pObjProduto.PrdProdTributo.PrdtGrupoTrib) + ')');

  if (pObjProduto.PrdCodBarras <> EmptyStr) then
  begin
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and(                                                                                              ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('       ( tb_produto.prd_codigo = ' + QuotedStr(pObjProduto.PrdCodBarras) + ')                      ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('     or (tb_produto.prd_id  in                                                                     ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('         (select                                                                                  ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('           tb_prod_codigo_barras.prdc_produto                                                    ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('          from tb_prod_codigo_barras                                                              ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('          where                                                                                   ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('           (tb_prod_codigo_barras.prdc_cod_barras = ' + QuotedStr(pObjProduto.PrdCodBarras) + ') ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('         )                                                                                        ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('        )                                                                                        ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('  )                                                                                          ');
  end;

  if (pCampo <> EmptyStr) then
  begin
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and(' + pCampo + ')'                                                                            );
  end
  else
  if (pValor <> EmptyStr) and (pCampo = EmptyStr) then
  begin
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' and((tb_produto.prd_id  in                                                                   ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('    (select                                                                                  ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('       tb_prod_codigo_barras.prdc_produto                                                    ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                              ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('     where                                                                                   ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('       (tb_prod_codigo_barras.prdc_cod_barras like ' + QuotedStr('%' + pValor + '%') + ')    ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('    )                                                                                        ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add('  )                                                                                         ');
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' or ' + pFiltro + ')');
  end;

  DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMImendesNovo.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMImendesNovo.fdqryLISTA_PRODUTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  TThread.CreateAnonymousThread(
  procedure
  begin
    TThread.Synchronize(TThread.CurrentThread,
                        procedure
                       begin
                         ConstruiSplash('Aguarde... Filtrando os dados!', 'V', False);
                         try
                           DMImendesNovo.fdqryLISTA_PRODUTO.DisableControls;
                           DMImendesNovo.fdqryLISTA_PRODUTO.Close;
                           DMImendesNovo.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
                           DMImendesNovo.fdqryLISTA_PRODUTO.Open;
                         finally
                           DMImendesNovo.fdqryLISTA_PRODUTO.EnableControls;
                           DestruirSplash;
                         end;
                       end);
  end).Start;

end;

class function TIMendesApiNovo.FindByCodigo(
  const ACodigo: string): TRetornoTributos;
var
  i: Integer;
begin
  Result := nil;
  if DMBase.DTImendesApi.RetornoTributos = nil then Exit;
  for i := 0 to DMBase.DTImendesApi.RetornoTributos.Count - 1 do
    if DMBase.DTImendesApi.RetornoTributos[i].Codigo = ACodigo then
      Exit(DMBase.DTImendesApi.RetornoTributos[i]);
end;

class procedure TIMendesApiNovo.AtualizarUltimaConsultaRetornoAlterados;
var
  Query: TFDQuery;
  vHospedagem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE TB_EMP_CONF_IMENDES                                  ');
    Query.SQL.Add(' SET                                                         ');
    Query.SQL.Add('     EMPI_ULT_CONSULTA = :EMPI_ULT_CONSULTA                  ');
    Query.SQL.Add(' WHERE                                                       ');
    Query.SQL.Add('     (TB_EMP_CONF_IMENDES.EMPI_EMPRESA = :EMPI_EMPRESA)      ');
    Query.ParamByName('EMPI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('EMPI_ULT_CONSULTA').AsDate := getnow;;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TIMendesApiNovo.ConectarIMendesApi;
begin
  if (TGlobal.GetInstance.EmpCNAE = EmptyStr) then
  begin
    DestruirSplash();
    raise Exception.Create('CNAE não pode ser vazio. Preencha e tente novamente.');
  end;

  DMBase.DTImendesApi.CNPJ             := TGlobal.GetInstance.EmpimendesCNPJ;
  DMBase.DTImendesApi.CNAE             := TGlobal.GetInstance.EmpCNAE;
  DMBase.DTImendesApi.UF               := TGlobal.GetInstance.EstSigla;

  case TGlobal.GetInstance.EmpCRT of
    1: DMBase.DTImendesApi.RegimeTributario := SimplesNacional;
    2: DMBase.DTImendesApi.RegimeTributario := LucroPresumido;
    3: DMBase.DTImendesApi.RegimeTributario := iif(TGlobal.GetInstance.EmpiMendesTpRegNormal = '98', LucroPresumido, LucroReal);
    4: DMBase.DTImendesApi.RegimeTributario := SimplesNacional;
  end;  
    
  case TGlobal.GetInstance.EmpimendesAMBIENTE of
    0: DMBase.DTImendesApi.Ambiente :=  Producao;
    1: DMBase.DTImendesApi.Ambiente :=  Homologacao;
  end;

  DMBase.DTImendesApi.Login            := TGlobal.GetInstance.EmpiMendesLOGIN;
  DMBase.DTImendesApi.Senha            := TGlobal.GetInstance.EmpiMendesSENHA;

  case TGlobal.GetInstance.EmpCRT of
    1: DMBase.DTImendesApi.CRT := '1';
    2: DMBase.DTImendesApi.CRT := '2';
    3: DMBase.DTImendesApi.CRT := '3';
    4: DMBase.DTImendesApi.CRT := '4';
  end;

  case TGlobal.GetInstance.EmpCRT of
    1: DMBase.DTImendesApi.CodFaixa := '102';
    2: DMBase.DTImendesApi.CodFaixa := '98';
    3: DMBase.DTImendesApi.CodFaixa := TGlobal.GetInstance.EmpiMendesTpRegNormal;
    4: DMBase.DTImendesApi.CodFaixa := '102';
  end;

  if DMBase.DTImendesApi.CodFaixa = '102' then
    DMBase.DTImendesApi.RegimeTrib := 'S'
  else
  if DMBase.DTImendesApi.CodFaixa = '98' then
    DMBase.DTImendesApi.RegimeTrib := 'P'
  else
  if DMBase.DTImendesApi.CodFaixa = '99' then
    DMBase.DTImendesApi.RegimeTrib := 'R';

  DMBase.DTImendesApi.RegimeEspecial := TGlobal.GetInstance.EmpiRegimeEspecial;

//  if not(TGlobal.GetInstance.EmpIE = EmptyStr) then
//    DMBase.DTImendesApi.Contribuinte := '1'
//  else
  DMBase.DTImendesApi.TipoContribuinte := '0';
end;

class function TIMendesApiNovo.ConsultaDescProdutoIMendes(
  pListaProdutos: TStringList; pIndividual: Boolean; pIdMendes: integer): Integer;
begin

end;

class function TIMendesApiNovo.ConsultaProdutosIMendes(pListaProdutos: TStringList;
                                                   pIndividual: Boolean;
                                                   pDescricao: string): integer;
var
  i: Integer;
  vRetorno: string;
  vParametroAbertura: TParametro;
begin
  try
    //Passo parametros de conexão
    TIMendesApiNovo.ConectarIMendesApi;

    if pIndividual then
      DMBase.DTImendesApi.ConsultaTributos(pListaProdutos)
    else
      DMBase.DTImendesApi.ConsultaTributosemlote(pListaProdutos);

    Result := DMBase.DTImendesApi.RetornoTributos.Count;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

class procedure TIMendesApiNovo.MontarTabelaTemporariaNovo(
  pRegistros: TCxGridDBTableView;
  pId: integer;
  pLote: Boolean);
var
  I,C, pTotReg, vID, vEmpresa: Integer;
  Col: TcxGridDBColumn;
  Dst: TField;
  Valor: Variant;
  Query: TFDQuery;
begin

  if pLote then
    c := pRegistros.Controller.SelectedRecordCount
  else
  begin
    c := 1;
    vID := pId;
  end;

  vEmpresa := TGlobal.GetInstance.EmpId;
  Query := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMProduto.fdtrnsProduto;

  MostrarProgresso('Preparando registros Zyon Sync.');
  MostrarProgresso('Incluindo ' +  IntToStr(0) + ' de ' + IntToStr(c));
  try
    for I := 0 to (c - 1) do
    begin

      if pLote then
      begin
        MostrarProgresso('Incluindo ' +  IntToStr(I + 1) + ' de ' + IntToStr(c), True);

        vID := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_ID').Index]);
      end;

      with Query do
      begin
        Close;
        SQL.Clear;
        SQL.Add(' UPDATE OR INSERT INTO TB_CONSULTA_IMENDES ( ');
        SQL.Add('   PRD_EMPRESA,                              ');
        SQL.Add('   PRD_ID,                                   ');
        SQL.Add('   PRD_STATUS_CONSULTA_IMENDES               ');
        SQL.Add(' ) VALUES (                                  ');
        SQL.Add('   :PRD_EMPRESA,                             ');
        SQL.Add('   :PRD_ID,                                  ');
        SQL.Add('   ''N''                                     ');
        SQL.Add(' ) MATCHING (PRD_EMPRESA, PRD_ID);           ');
        ParamByName('PRD_EMPRESA').AsInteger := vEmpresa;
        ParamByName('PRD_ID').AsInteger      := vID;
        ExecSQL;
      end;

      //Atualizo no produto
      with Query do
      begin
        Close;
        SQL.Clear;
        SQL.Add(' update TB_PRODUTO                                       ');
        SQL.Add(' set                                                     ');
        SQL.Add('     PRD_DT_CONSULTA_IMENDES = :PRD_DT_CONSULTA_IMENDES, ');
        SQL.Add('     PRD_HR_CONSULTA_IMENDES = :PRD_HR_CONSULTA_IMENDES, ');
        SQL.Add('     PRD_STATUS_CONSULTA_IMENDES = ''N''                 ');
        SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and                  ');
        SQL.Add('       (PRD_ID = :PRD_ID)                                ');
        ParamByName('PRD_ID').AsInteger      := vID;
        ParamByName('PRD_EMPRESA').AsInteger := vEmpresa;
        ExecSQL;
      end;
    end;
  finally
    FreeAndNil(Query);
    if pLote then
    begin
      MostrarProgresso('Dados preparados com sucesso.');
      FecharProgresso;
    end;
  end;
end;

class procedure TIMendesApiNovo.MostrarProgresso(vMsg: string; AEditarUltimaLinha: Boolean = False);
begin
  if not Assigned(FrmLoadingiMendes) then
    AbrirProgresso;

  with FrmLoadingiMendes.mmoResposta.Lines do
  begin
    if AEditarUltimaLinha and (Count > 0) then
      Strings[Count - 1] := vMsg   // Edita última linha
    else
      Add(vMsg);                   // Adiciona nova linha
  end;

  FrmLoadingiMendes.mmoResposta.Perform(WM_VSCROLL, SB_BOTTOM, 0); // Rola pro final
end;


class procedure TIMendesApiNovo.RemoveDevolvidos(pListaProdutos: TStringList);
begin
  //Busco as tributações
  DMBase.DTImendesApi.RemoveDevolvidos(pListaProdutos);
end;

class procedure TIMendesApiNovo.SanearProdutos(pRegistros: TCxGridDBTableView);
const
  C_COMMIT_LOTE = 200; // pode ser 50, 100, 200... conforme desempenho

var
  vParametroAbertura: TParametro;
  i, vTotReg: integer;
begin
  vTotReg := pRegistros.Controller.SelectedRecordCount;

  if (vTotReg > 0) then
  begin

    MostrarProgresso('Aguarde... Atualizando cadastro dos produtos.');
    MostrarProgresso('Lidos ' + '0 de ' + IntToStr(vTotReg));

    try
      for I := 0 to (vTotReg - 1) do
      begin
        try
          Application.ProcessMessages;

          MostrarProgresso('Produtos atualizados ' +  IntToStr(I + 1) + ' de ' + IntToStr(vTotReg), True);

          if (GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_STATUS_CONSULTA_IMENDES').Index]) = 'S')  and
             (GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_NCM_NOVO').Index]) <> '')
          then
          begin
            vParametroAbertura.pInteger01 := GridValueAsInt(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_ID').Index]);

            UClassProduto.IniciarCadastro('A', vParametroAbertura);

            if (GridValueAsInt(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_REGRA_TRIBUTARIA_NOVO').Index]) > 0) then
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_REGRA_TRIBUTARIA.AsInteger := GridValueAsInt(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_REGRA_TRIBUTARIA_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_NCM_NOVO').Index]);

            //if (GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_CEST_NOVO').Index]) <> EMptyStr) then
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_CEST_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_PIS_CST_ENT_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_PIS_CST_SAI_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_PIS_ALIQ_SAI_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_CONFINS_ALIQ_SAI_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_PIS_ALIQ_ENT_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_CONFINS_ALIQ_ENT_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_NAT.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_PIS_NAT_NOVO').Index]);

            if (Tglobal.GetInstance.EmpTipoEmpresa = 'I') then
            begin
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_IPI_CST_NOVO').Index]);
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_IPI_CST_ENT_NOVO').Index]);
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_IPI_ALIQ_NOVO').Index]);
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_IPI_ENQ_NOVO').Index]);
            end
            else
            begin
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := '99';
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := '49';
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.Clear;
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ.Clear;
            end;

            if (Trim(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString) = EmptyStr) then
            begin
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_ICMS_ORIGEM_NOVO').Index]);
            end;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_ICMS_CST_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_ICMS_CSOSN_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_ICMS_ALIQ_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_DIF_ALIQ.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_DIF_ALIQ_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_COD_BENEF.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_COD_BENEF_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_ICMS_RED_BC_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_FCP_ALIQ_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_ICMS_ST_RED_BC_NOVO').Index]);
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsFloat := GridValueAsFloat(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_ICMS_ST_ALIQ_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_AMPARO_LEGAL_IMENDES.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDT_AMPARO_LEGAL_IMENDES_NOVO').Index]);

            DMProduto.fdqryTB_PRODUTOPRD_DT_CONSULTA_IMENDES.AsDateTime := getDate;
            DMProduto.fdqryTB_PRODUTOPRD_HR_CONSULTA_IMENDES.AsDateTime := getTime;
            DMProduto.fdqryTB_PRODUTOPRD_STATUS_CONSULTA_IMENDES.AsString := GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_STATUS_CONSULTA_IMENDES').Index]);

            UClassProduto.FinalizarCadastro('CON', 'A');

            // >>>>>> AQUI É O PONTO CERTO DO COMMIT EM LOTE <<<<<<
            if (I > 0) and ((I mod C_COMMIT_LOTE) = 0) then
            begin
              if DMProduto.fdtrnsProduto.Active then
                DMProduto.fdtrnsProduto.CommitRetaining;
            end;
          end;

        except
          on E : Exception do
          begin
            raise Exception.Create('Erro ao sanear produto: ' + GridValueAsString(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_CODIGO').Index]) + SlineBreak + E.Message);
          end;
        end;
      end;

    finally
      MostrarProgresso('Produtos saneados com sucesso.');
      FecharProgresso;
      TIMendesApiNovo.AbrirListaTemporaria();
    end;

  end;
end;

class procedure TIMendesApiNovo.SanearProdutosAutomatico;
var
  vParametroAbertura: TParametro;
  i, vTotReg: integer;
begin

  TIMendesApiNovo.AbrirListaTemporaria(Now);

  vTotReg := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESTOTAL_REGISTROS.AsInteger;

  if (vTotReg > 0) then
  begin
    i := 0;
    MostrarProgresso('Aguarde... Atualizando o cadastro dos produtos.');
    MostrarProgresso('Retornados ' +  IntToStr(I) + ' de ' + IntToStr(vTotReg));

    try
      while not(DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.Eof) do
      begin
        try
          inc(i);
          MostrarProgresso('Retornados ' +  IntToStr(I) + ' de ' + IntToStr(vTotReg), True);

          if (DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString = 'S')  and
             (DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_NCM_NOVO.AsString <> '')
          then
          begin
            vParametroAbertura.pInteger01 := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_ID.AsInteger;

            UClassProduto.IniciarCadastro('A', vParametroAbertura);

            if (DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_REGRA_TRIBUTARIA_NOVO.AsInteger > 0) then
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_REGRA_TRIBUTARIA.AsInteger := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_REGRA_TRIBUTARIA_NOVO.AsInteger;

            DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_NCM_NOVO.AsString;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_CEST_NOVO.AsString;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT_NOVO.AsString;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO.AsString;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO.AsCurrency;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO.AsCurrency;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO.AsCurrency;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO.AsCurrency;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_NAT.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO.AsString;

            if (Tglobal.GetInstance.EmpTipoEmpresa = 'I') then
            begin
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_NOVO.AsString;
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO.AsString;
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO.AsCurrency;
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO.AsString;
            end
            else
            begin
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := '99';
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := '49';
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.Clear;
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ.Clear;
            end;

            if (Trim(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString) = EmptyStr) then
            begin
              DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO.AsString;
            end;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CST_NOVO.AsString;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO.AsString;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO.AsCurrency;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_DIF_ALIQ.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO.AsCurrency;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_COD_BENEF.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO.AsString;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO.AsCurrency;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO.AsCurrency;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO.AsCurrency;
            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsFloat := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO.AsCurrency;

            DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_AMPARO_LEGAL_IMENDES.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO.AsString;

            DMProduto.fdqryTB_PRODUTOPRD_DT_CONSULTA_IMENDES.AsDateTime := getDate;
            DMProduto.fdqryTB_PRODUTOPRD_HR_CONSULTA_IMENDES.AsDateTime := getTime;
            DMProduto.fdqryTB_PRODUTOPRD_STATUS_CONSULTA_IMENDES.AsString := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString;

            UClassProduto.FinalizarCadastro('CON', 'A');


          end;

        except
          on E : Exception do
          begin
            raise Exception.Create('Erro ao sanear produto: ' + DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_CODIGO.AsString + SlineBreak + E.Message);
          end;
        end;

        DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.Next;
      end;

    finally
      FecharProgresso;
      TIMendesApiNovo.AbrirListaTemporaria();
    end;
  end;
end;

class function TIMendesApiNovo.GridValueAsString(const V: Variant): string;
begin
  if VarIsNull(V) or VarIsEmpty(V) then
    Result := ''
  else
    Result := VarToStr(V);
end;

class function TIMendesApiNovo.GridValueAsInt(const V: Variant): Integer;
begin
  if VarIsNull(V) or VarIsEmpty(V) then
    Result := 0
  else
    Result := VarAsType(V, varInteger);
end;

class function TIMendesApiNovo.GridValueAsFloat(const V: Variant): Double;
begin
  if VarIsNull(V) or VarIsEmpty(V) then
    Result := 0
  else
    Result := VarAsType(V, varDouble);
end;


end.
