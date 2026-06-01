unit UClassIMendesApi;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, Controls, Classes, DTImendes,
     Vcl.Dialogs, cxGridDBTableView, USplash, System.SysUtils, System.Variants, ACBrDFe,
     ACBrDFeSSL, ACBrMDFe, ACBrMDFeDAMDFeClass, ACBrMail, ACBrBase,
     pcnConversao, pcnAuxiliar, StrUtils, ACBrUtil, System.Math, Vcl.Forms;

Type
  TIMendesApi = Class
  private

  protected

  Published
    class procedure AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro);
    class procedure ConectarIMendesApi();
    class function ConsultaProdutosIMendes(pListaProdutos: TStringList;
                                           pIndividual: Boolean;
                                           pDescricao: string): Integer;

    class procedure AbrirQueryProduto(pId: Integer);
    class procedure AtualizarProdutoTabelaTemporaria(pID: Integer);
    class procedure MontarTabelaTemporaria(pRegistros: TCxGridDBTableView);
    class procedure ConsultarTributacaoLoteIMendes(pRegistros: TCxGridDBTableView);
    class procedure AtualizarDadosRetornoIMendes();
    class function ConsultaDescProdutoIMendes(pListaProdutos: TStringList; pIndividual: Boolean; pIdMendes: integer): Integer;
//    class procedure AtualizarControleIMendesProduto(pProduto, pIdMendes: Integer; Transacao: TFdTransaction);
    class procedure RemoveDevolvidos(pListaProdutos: TStringList);
    class procedure AtualizarUltimaConsultaRetornoAlterados;
    class procedure SanearProdutos();
    class procedure AssociarProduto();

    class procedure AtualizaRetornoDadosConsulta();

  End;

implementation

{ TIMendesApi }

uses UManPainelIMendes, UClassProduto, UDMProduto, UDMImendes, UFrmPesquisarProduto;

class procedure TIMendesApi.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro);
begin
  FrmManPainelIMendes := TFrmManPainelIMendes.Create(AOwner, pAcao, pAbertura);
  try
    FrmManPainelIMendes.ShowModal;
  finally
    FreeAndNil(FrmManPainelIMendes);
  end;
end;

class procedure TIMendesApi.AtualizarDadosRetornoIMendes;
var
  i: Integer;
  idTemp, vRetorno, vFoiIMendes: string;
  vParametroAbertura: TParametro;
  vProduto: TProduto;
  vProdutoBarras: TProdutoCodBarras;
  pTotReg: Integer;
  vRetcodigo: Int64;
begin
  ConstruiSplash('Preparando os dados.', 'V', True);
  FrmSplash.pbProgresso.Position := 1;
  FrmSplash.pbProgresso.Properties.Min := 1;
  FrmSplash.pbProgresso.Properties.Max := DMBase.DTImendesApi.RetornoTributos.Count;

  try
    for i := 0 to Pred(DMBase.DTImendesApi.RetornoTributos.Count) do
    begin
      FrmSplash.pbProgresso.Position := I + 1;
      FrmSplash.pbProgresso.Refresh;

      idTemp := StringReplace(DMBase.DTImendesApi.RetornoTributos[i].Codigo, TGlobal.GetInstance.EmpimendesCNPJ, '', [rfIgnoreCase]);
      vFoiIMendes := DMBase.DTImendesApi.RetornoTributos[i].PesqPeloIMendes;

       if (idTemp <> '') and TryStrToInt64(idTemp, vRetcodigo) and (vRetcodigo > 0) then
      begin
        if (vFoiIMendes = 'S') then
          vProduto := UClassProduto.RetornarDadosProduto(0, 0, EmptyStr, False, vRetcodigo)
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
          if (DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Locate('prd_id', vProduto.PrdID)) then
          begin
            DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Edit;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_NCM_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].Ncm;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CEST_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].Cest;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstPisCofinsEnt;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstPisCofinsSai;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqPis;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqCofins;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqPis;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqCofins;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CodEFD;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstIPISai;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstIPIEnt;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqIPI;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CodEnqIPI;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO.AsString := Copy(DMBase.DTImendesApi.RetornoTributos[i].Cst,1,1);
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CST_NOVO.AsString := Copy(DMBase.DTImendesApi.RetornoTributos[i].Cst,2,2);
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqICMS;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CSOSN;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].pDifer;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].codBenef;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].pICMSEfet;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].Fcp;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].reducaobcicmsst;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].aliqicmsst;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].ampLegal;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString := 'S';

              //DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString := DMBase.DTImendesApi.RetornoTributos[i].Id;

            DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Post;
          end;
        end;
      end;
    end;
  finally
    DestruirSplash();
  end;
  if (DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount > 0) then
    DMImendes.fdmtbLISTA_CONSULTA_IMENDES.First;
end;

class procedure TIMendesApi.AtualizaRetornoDadosConsulta;
var
  i: Integer;
  idTemp, vRetorno, vFoiIMendes: string;
  vParametroAbertura: TParametro;
  vProduto: TProduto;
  vProdutoBarras: TProdutoCodBarras;
  pTotReg: Integer;
  vRetcodigo: Int64;
begin

  ConstruiSplash('Preparando os dados.', 'V', True);
  FrmSplash.pbProgresso.Position := 1;
  FrmSplash.pbProgresso.Properties.Min := 1;
  FrmSplash.pbProgresso.Properties.Max := DMBase.DTImendesApi.RetornoTributos.Count;

  try
    for i := 0 to Pred(DMBase.DTImendesApi.RetornoTributos.Count) do
    begin
      FrmSplash.pbProgresso.Position := I + 1;
      FrmSplash.pbProgresso.Refresh;

      idTemp := StringReplace(DMBase.DTImendesApi.RetornoTributos[i].Codigo, TGlobal.GetInstance.EmpimendesCNPJ, '', [rfIgnoreCase]);
      vFoiIMendes := DMBase.DTImendesApi.RetornoTributos[i].PesqPeloIMendes;

       if (idTemp <> '') and TryStrToInt64(idTemp, vRetcodigo) and (vRetcodigo > 0) then
      begin
        if (vFoiIMendes = 'S') then
          vProduto := UClassProduto.RetornarDadosProduto(0, 0, EmptyStr, False, vRetcodigo)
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
          if (DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Locate('prd_id', vProduto.PrdID)) then
          begin
            DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Edit;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_NCM_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].Ncm;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CEST_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].Cest;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstPisCofinsEnt;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstPisCofinsSai;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqPis;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqCofins;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqPis;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqCofins;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CodEFD;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstIPISai;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CstIPIEnt;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqIPI;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CodEnqIPI;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO.AsString := Copy(DMBase.DTImendesApi.RetornoTributos[i].Cst,1,1);
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CST_NOVO.AsString := Copy(DMBase.DTImendesApi.RetornoTributos[i].Cst,2,2);
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].AliqICMS;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].CSOSN;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].pDifer;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].codBenef;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].pICMSEfet;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].Fcp;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].reducaobcicmsst;
              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO.AsFloat := DMBase.DTImendesApi.RetornoTributos[i].aliqicmsst;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO.AsString := DMBase.DTImendesApi.RetornoTributos[i].ampLegal;

              DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString := 'S';

              //DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString := DMBase.DTImendesApi.RetornoTributos[i].Id;

            DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Post;
          end;
        end;
      end;
    end;
  finally
    DestruirSplash();
  end;
end;

class procedure TIMendesApi.AbrirQueryProduto(pId: Integer);
begin
  DMImendes.fdqryPRODUTO_IMENDES.Close;
  DMImendes.fdqryPRODUTO_IMENDES.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMImendes.fdqryPRODUTO_IMENDES.ParamByName('prd_id').AsInteger := pId;
  DMImendes.fdqryPRODUTO_IMENDES.Open();
end;

class procedure TIMendesApi.AssociarProduto;
var
  pAbertura: TParametro;
  vListaProdutos: TStringList;
  vCodProduto, vDescProduto,  vTipoCodigo, vCodIMendes: string;
begin

  UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
  Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
  try
    FrmPesquisarProdutos.vTipoEstoque := 'F';
    if (FrmPesquisarProdutos.ShowModal = mrOk) then
      pAbertura.pInteger01 := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger
    else
      exit;
  finally
    FrmPesquisarProdutos.Release;
    UClassProduto.FecharQueryPesquisa
  end;

  if (pAbertura.pInteger01 > 0) then
  begin
    ConstruiSplash('Associando produto', 'V', False);
    try
      pAbertura.pInteger01 := pAbertura.pInteger01;

      UClassProduto.IniciarCadastro('A', pAbertura);
      DMProduto.fdqryTB_PRODUTOPRD_CODIGO_IMENDES.AsInteger := DMImendes.fdmtbRETORNO_PRODUTOIMENDES_ID.AsInteger;
      DMProduto.fdqryTB_PRODUTOPRD_STATUS_CONSULTA_IMENDES.AsString := 'N';
      vCodProduto  := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
      vDescProduto := DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
      vCodIMendes  := DMProduto.fdqryTB_PRODUTOPRD_CODIGO_IMENDES.AsString;

      UClassProduto.FinalizarCadastro('CON', 'A');

      vListaProdutos := TStringList.Create;
      try
        if (vCodIMendes <> EmptyStr) then
          vTipoCodigo := '2';
        vListaProdutos.Add(vCodProduto + '|' +
                               vCodIMendes + '|' +
                               vDescProduto + '|' +
                               'N'  + '|' +
                               vTipoCodigo);
        TIMendesApi.ConsultaProdutosIMendes(vListaProdutos, True, EmptyStr);
      finally
        FreeAndNil(vListaProdutos);
      end;
      TIMendesApi.AtualizarProdutoTabelaTemporaria(pAbertura.pInteger01);
      TIMendesApi.AtualizaRetornoDadosConsulta();
    finally
      DestruirSplash();
    end;
  end;
end;

//class procedure TIMendesApi.AtualizarControleIMendesProduto(pProduto,
//  pIdMendes: Integer; Transacao: TFdTransaction);
//var
//  Query: TFDQuery;
//  vHospedagem: Integer;
//begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := Transacao;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' update TB_PRODUTO set                 ');
//    Query.SQL.Add('   prd_controle_imendes = :pIdIMendes, ');
//    Query.SQL.Add('   prd_status_consulta_imendes = ''N'' ');
//    Query.SQL.Add(' where                                 ');
//    Query.SQL.Add(' (prd_id = :prd_id)                    ');
//    Query.ParamByName('prd_id').AsInteger := pProduto;
//    Query.ParamByName('pIdIMendes').AsInteger := pIdMendes;
//    Query.ExecSQL;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
//end;

class procedure TIMendesApi.AtualizarProdutoTabelaTemporaria(pID: Integer);
  var
    J: Integer;
    vCampo : TField;
begin
  AbrirQueryProduto(pID);
  try
    if (DMImendes.fdqryPRODUTO_IMENDESPRD_ID.AsInteger > 0) then
    begin
      if DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Locate('PRD_ID', pID) then
      begin
        DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Edit;
        DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString := 'N';
      end
      else
      begin
        DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Insert;
        DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString := 'N';
      end;

      for J := 0 to DMImendes.fdmtbLISTA_CONSULTA_IMENDES.FieldCount - 1 do
      begin
        vCampo := DMImendes.fdqryPRODUTO_IMENDES.FindField(DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Fields[J].FieldName);
        if (vCampo <> nil)then
        begin
          DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Fields[J].value := vCampo.value;
        end;
      end;

      DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Post;
    end;
  finally
    DMImendes.fdqryPRODUTO_IMENDES.Close;
  end;
end;

class procedure TIMendesApi.ConsultarTributacaoLoteIMendes(pRegistros: TCxGridDBTableView);
var
  i, pTotReg: Integer;
  Resposta, vCodProduto, vDescProduto, vRefeicao, vTipoCodigo, vCodIMendes, vCodBarras: string;
  vListaProdutos: TStringList;
  ParametroAbertura: TParametro;
  vPagContar, vPagAtual: Double;
  CurrentBookmark: TBookmark;
begin
  pTotReg := 0;
  vListaProdutos := TStringList.Create;

  try
    try
      SetRoundMode(rmUp);
      vPagContar := Round((pRegistros.Controller.SelectedRecordCount / TGlobal.GetInstance.EmpiTotRegConsulta));

    finally
      SetRoundMode(rmNearest);
    end;
    vPagAtual := 1;

    MontarTabelaTemporaria(pRegistros);

    if not(DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount > 0) then
      Exit;

    DMImendes.fdmtbLISTA_CONSULTA_IMENDES.FetchAll;
    DMImendes.fdmtbLISTA_CONSULTA_IMENDES.First;

    ConstruiSplash('Criando lista consulta iMendes. Pág. 1 de '  + FormatFloat('###0', vPagContar), 'V', True);
    FrmSplash.pbProgresso.Position := 1;
    FrmSplash.pbProgresso.Properties.Min := 1;
    FrmSplash.pbProgresso.Properties.Max := DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount;

    i := 0;

    while not (DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Eof) do
    begin
      i := i + 1;

      CurrentBookmark := DMImendes.fdmtbLISTA_CONSULTA_IMENDES.GetBookmark;

      vCodBarras  := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_COD_BARRAS.AsString;
      vCodProduto := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_ID.AsString;
      vCodIMendes := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_CODIGO_IMENDES.AsString;

      FrmSplash.pbProgresso.Position := I + 1;
      FrmSplash.pbProgresso.Refresh;

      //Retiro cacacteres especiais
      vDescProduto := TGlobal.GetInstance.SubstituirCaracterEspecial(DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_DESCRICAO.AsString, True);
      //Retiro apostofo
      vDescProduto := StringReplace(vDescProduto, '''', '', [rfReplaceAll, rfIgnoreCase]);
      vDescProduto := StringReplace(vDescProduto, '\', '', [rfReplaceAll, rfIgnoreCase]);

      if not(vDescProduto = '') then
      begin
        if (vCodIMendes <> EmptyStr) then
          vTipoCodigo := '2'
        else
        if (vCodBarras = '') then
        begin
          vCodProduto := TGlobal.GetInstance.EmpimendesCNPJ + vCodProduto;
          vTipoCodigo := '1'
        end
        else
        if not(vCodBarras = '') then
        begin
          if ValidarGTIN(vCodBarras) then
          begin
            vCodProduto := vCodBarras;
            vTipoCodigo := '0'
          end
          else
          begin
            vCodProduto := TGlobal.GetInstance.EmpimendesCNPJ + vCodProduto;
            vTipoCodigo := '1';
          end;
        end
      end;

      if (vCodProduto = EmptyStr) then
        vTipoCodigo := '1';

      if (Trim(vDescProduto) = EmptyStr) then
      begin
        vCodProduto := TGlobal.GetInstance.EmpimendesCNPJ + vCodProduto;
        vTipoCodigo := '1';
        vDescProduto := 'SEM DESCRICAO';
      end;

      vRefeicao := 'N';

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

      if (vListaProdutos.Count >= TGlobal.GetInstance.EmpiTotRegConsulta) then
      begin
        ConstruiSplash('Aguarde consultando Tributação iMendes', 'V', False);
        TIMendesApi.ConsultaProdutosIMendes(vListaProdutos, False, EmptyStr);
        TIMendesApi.AtualizaRetornoDadosConsulta;

        vListaProdutos.Clear;
        vPagAtual := vPagAtual + 1;
        ConstruiSplash('Criando lista consulta iMendes. Pág. ' + FormatFloat('###0', vPagAtual) + ' de '  + FormatFloat('###0', vPagContar), 'V', True);
        FrmSplash.pbProgresso.Position := 1;
        FrmSplash.pbProgresso.Properties.Min := 1;
        FrmSplash.pbProgresso.Properties.Max := DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount;
        FrmSplash.pbProgresso.Position := I;
        FrmSplash.pbProgresso.Refresh;

        if DMImendes.fdmtbLISTA_CONSULTA_IMENDES.BookmarkValid(CurrentBookmark) then
          DMImendes.fdmtbLISTA_CONSULTA_IMENDES.GotoBookmark(CurrentBookmark);
      end;

      DMImendes.fdmtbLISTA_CONSULTA_IMENDES.next;
    end;

    if (vListaProdutos.Count > 0) then
    begin
      ConstruiSplash('Aguarde consultando Tributação iMendes', 'V', False);
      TIMendesApi.ConsultaProdutosIMendes(vListaProdutos, False, EmptyStr);
      TIMendesApi.AtualizaRetornoDadosConsulta;
    end;
  finally
    DMImendes.fdmtbLISTA_CONSULTA_IMENDES.FreeBookmark(CurrentBookmark);
    DestruirSplash();
    vListaProdutos.Free;
  end;
end;

class procedure TIMendesApi.AtualizarUltimaConsultaRetornoAlterados;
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

class procedure TIMendesApi.ConectarIMendesApi;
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

class function TIMendesApi.ConsultaDescProdutoIMendes(
  pListaProdutos: TStringList; pIndividual: Boolean; pIdMendes: integer): Integer;
begin

end;

class function TIMendesApi.ConsultaProdutosIMendes(pListaProdutos: TStringList;
                                                   pIndividual: Boolean;
                                                   pDescricao: string): integer;
var
  i: Integer;
  vRetorno: string;
  vParametroAbertura: TParametro;
begin
  try
    //Passo parametros de conexão
    TIMendesApi.ConectarIMendesApi;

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

class procedure TIMendesApi.MontarTabelaTemporaria(
  pRegistros: TCxGridDBTableView);
var
  I, pTotReg, vID: Integer;
begin
  ConstruiSplash('Preparando lista de pesquisa.', 'V', True);
  FrmSplash.pbProgresso.Position := 1;
  FrmSplash.pbProgresso.Properties.Min := 1;
  FrmSplash.pbProgresso.Properties.Max := pRegistros.Controller.SelectedRecordCount;
  try
    if not(DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Active) then
      DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Open;
    for I := 0 to (pRegistros.Controller.SelectedRecordCount - 1) do
    begin
      FrmSplash.pbProgresso.Position := I + 1;
      FrmSplash.pbProgresso.Refresh;

      vID := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_ID').Index]);
      AtualizarProdutoTabelaTemporaria(vID);
    end;
  finally
    DestruirSplash();
  end;
end;

class procedure TIMendesApi.RemoveDevolvidos(pListaProdutos: TStringList);
begin
  //Busco as tributações
  DMBase.DTImendesApi.RemoveDevolvidos(pListaProdutos);
end;

class procedure TIMendesApi.SanearProdutos;
var
  vParametroAbertura: TParametro;
  i: integer;
begin
  if (DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount > 0) then
  begin
    ConstruiSplash('Aguarde... Saneando os produtos.', 'V', True);
    FrmSplash.pbProgresso.Position := 1;
    FrmSplash.pbProgresso.Properties.Min := 1;
    FrmSplash.pbProgresso.Properties.Max := DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount;

    DMImendes.fdmtbLISTA_CONSULTA_IMENDES.First;

    try
      while not(DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Eof) do
      begin
        inc(i);

        FrmSplash.pbProgresso.Position := i;
        FrmSplash.pbProgresso.Refresh;

        if (DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString = 'S') and
           (DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_NCM_NOVO.AsString <> EmptyStr)
        then
        begin
          vParametroAbertura.pInteger01 := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_ID.AsInteger;
          UClassProduto.IniciarCadastro('A', vParametroAbertura);

          DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_NCM_NOVO.AsString;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CEST_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT_NOVO.AsString;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO.AsFloat;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO.AsFloat;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO.AsFloat;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO.AsFloat;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_NAT.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_NOVO.AsString;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO.AsFloat;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO.AsString;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CST_NOVO.AsString;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO.AsFloat;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_DIF_ALIQ.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO.AsFloat;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_COD_BENEF.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO.AsFloat;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO.AsFloat;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO.AsFloat;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsFloat := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO.AsFloat;

          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_AMPARO_LEGAL_IMENDES.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO.AsString;

          DMProduto.fdqryTB_PRODUTOPRD_DT_CONSULTA_IMENDES.AsDateTime := getDate;
          DMProduto.fdqryTB_PRODUTOPRD_HR_CONSULTA_IMENDES.AsDateTime := getTime;
          DMProduto.fdqryTB_PRODUTOPRD_STATUS_CONSULTA_IMENDES.AsString := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES.AsString;

          UClassProduto.FinalizarCadastro('CON', 'A');
        end;
        AtualizarProdutoTabelaTemporaria(DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_ID.AsInteger);
        DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Next;
      end;

    finally
      DestruirSplash;
    end;

  end;
end;

end.
