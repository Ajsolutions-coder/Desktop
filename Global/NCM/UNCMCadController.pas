unit UNCMCadController;

interface

uses
  Classes, Controls, FireDAC.Comp.Client, ACBrUtil, UClassGlobal,
  UBaseCadController, UBaseCadastroTypes, UNCMModel, UNCMRepository;

type
  TNCMCadController = class(TBaseCadController)
  private
    class function CriarRepositorio: TNCMRepository;
    class procedure InativarNCMJsonVersaoAnterior(pVersaoAtual: string);
    class procedure IncluirSeNaoExistir(pNCM: TNCM);
  public
    class procedure AbrirLista;
    class procedure FecharLista;
    class procedure AbrirPesquisa(const ATipo: string = '');
    class procedure FecharPesquisa;
    class function ExecutarManutencao(AOwner: TComponent; const AAcao: TAcaoCadastro; var AParametro: TParametro): Boolean;
    class function RetornarDados(const ACodigo: string): TNCM;
    class function ExecutarPesquisa(AOwner: TComponent): string;
    class function RetornarVersaoAtual: string;
    class procedure FiltrarLista(pObjNCM: TNCM; pFiltro: string = ''; pOrder: string = '');
    class procedure AtualizarNCM(pNCM: TNCM);
    class procedure InativarNCMVersaoAnterior(pVersaoAtual: string);
    class procedure AbrirListaProduto(pNCM: string);
    class procedure FecharListaProduto;
    class function AlterarProdutosSelecionados(pNCMNovo: string): Integer;
    class procedure AbrirJson(pCaminho: string);
    class procedure AtualizarNCMJson;
    class procedure RenomearPastaIBPT;
  end;

implementation

uses
  SysUtils, StrUtils, Vcl.Forms, Vcl.Dialogs, DB,
  UDMNcm, UDMBase, UManNCM, UntPesquisar, UClassProduto, UDMProduto,
  UClassAuditoria, UClassUtil;

{ TNCMCadController }

class function TNCMCadController.CriarRepositorio: TNCMRepository;
begin
  Result := TNCMRepository.Create(DMBase.fdconBase, DMNCM.fdtrnsNCM);
end;

class procedure TNCMCadController.AbrirLista;
begin
  DMNCM.fdqryLISTA_NCM.Close;
  DMNCM.fdqryLISTA_NCM.Open;
end;

class procedure TNCMCadController.FecharLista;
begin
  DMNCM.fdqryLISTA_NCM.Close;
end;

class procedure TNCMCadController.AbrirPesquisa(const ATipo: string);
begin
  DMNCM.fdqryPESQUISA_NCM.Close;
  DMNCM.fdqryPESQUISA_NCM.Open;
  DMNCM.fdqryPESQUISA_NCM.Filtered := False;
  if (ATipo = 'S') or (ATipo = 'P') then
  begin
    if ATipo = 'S' then
      DMNCM.fdqryPESQUISA_NCM.Filter := '(ncm_tipo = 1) or (ncm_tipo = 2)'
    else
      DMNCM.fdqryPESQUISA_NCM.Filter := '(ncm_tipo = 0)';
    DMNCM.fdqryPESQUISA_NCM.Filtered := True;
  end;
end;

class procedure TNCMCadController.FecharPesquisa;
begin
  DMNCM.fdqryPESQUISA_NCM.Close;
end;

class function TNCMCadController.ExecutarManutencao(AOwner: TComponent;
  const AAcao: TAcaoCadastro; var AParametro: TParametro): Boolean;
var
  Frm: TFrmManNCM;
begin
  GarantirPermissao('act_Cad_NCM', AAcao);
  Frm := TFrmManNCM.Create(AOwner, AcaoCadastroToLegacy(AAcao), AParametro);
  try
    Result := Frm.ShowModal = mrOk;
    if Result then
      AParametro.pString01 := DMNCM.fdqryTB_NCMNCM_CODIGO.AsString;
  finally
    Frm.Free;
  end;
end;

class function TNCMCadController.RetornarDados(const ACodigo: string): TNCM;
var
  LRepo: TNCMRepository;
begin
  LRepo := CriarRepositorio;
  try
    Result := LRepo.RetornarDados(ACodigo);
  finally
    LRepo.Free;
  end;
end;

class function TNCMCadController.RetornarVersaoAtual: string;
var
  LRepo: TNCMRepository;
begin
  LRepo := CriarRepositorio;
  try
    Result := LRepo.RetornarVersaoAtual;
  finally
    LRepo.Free;
  end;
end;

class function TNCMCadController.ExecutarPesquisa(AOwner: TComponent): string;
var
  Frm: TFrmPesquisar;
begin
  Result := '';
  AbrirPesquisa;
  Frm := TFrmPesquisar.Create(AOwner, DMNCM.fdqryPESQUISA_NCM, 600, 900);
  try
    if Frm.ShowModal = mrOk then
      Result := DMNCM.fdqryPESQUISA_NCMNCM_CODIGO.AsString;
  finally
    Frm.Free;
    FecharPesquisa;
  end;
end;

class procedure TNCMCadController.FiltrarLista(pObjNCM: TNCM; pFiltro: string; pOrder: string);
var
  SqlPadrao: string;
begin
  DMNCM.fdqryLISTA_NCM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNCM.fdqryLISTA_NCM);
  DMNCM.fdqryLISTA_NCM.SQL.Clear;
  DMNCM.fdqryLISTA_NCM.SQL.Add(SqlPadrao);
  DMNCM.fdqryLISTA_NCM.SQL.Add(' where (tb_ncm.ncm_codigo <> '''')');

  if pObjNCM.NcmStatus <> EmptyStr then
    DMNCM.fdqryLISTA_NCM.SQL.Add(' and (tb_ncm.ncm_status = ' + QuotedStr(pObjNCM.NcmStatus) + ')');

  if pObjNCM.NcmTipo <> EmptyStr then
    DMNCM.fdqryLISTA_NCM.SQL.Add(' and (tb_ncm.ncm_tipo = ' + QuotedStr(pObjNCM.NcmTipo) + ')');

  if pFiltro <> EmptyStr then
    DMNCM.fdqryLISTA_NCM.SQL.Add(' and (' + pFiltro + ')');

  if pOrder <> EmptyStr then
    DMNCM.fdqryLISTA_NCM.SQL.Add(pOrder)
  else
    DMNCM.fdqryLISTA_NCM.SQL.Add(' order by tb_ncm.ncm_tipo, tb_ncm.ncm_codigo ');

  DMNCM.fdqryLISTA_NCM.Open;
  DMNCM.fdqryLISTA_NCM.Filtered := False;
  if pObjNCM.NcmSituacao <> EmptyStr then
  begin
    if pObjNCM.NcmSituacao = 'U' then
      DMNCM.fdqryLISTA_NCM.Filter := '(qtde_produtos > 0)'
    else
    if pObjNCM.NcmSituacao = 'I' then
      DMNCM.fdqryLISTA_NCM.Filter := '(ncm_status = ''I'' and qtde_produtos > 0)'
    else
    if pObjNCM.NcmSituacao = 'N' then
      DMNCM.fdqryLISTA_NCM.Filter := 'qtde_produtos = 0';
    DMNCM.fdqryLISTA_NCM.Filtered := True;
  end;
end;

class procedure TNCMCadController.AtualizarNCM(pNCM: TNCM);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNCM.fdtrnsNCM;
  try
    Query.SQL.Add(' UPDATE OR INSERT INTO tb_ncm');
    Query.SQL.Add('            (ncm_codigo,');
    Query.SQL.Add('             ncm_status,');
    Query.SQL.Add('             ncm_descricao,');
    Query.SQL.Add('             ncm_tipo,');
    Query.SQL.Add('             ncm_versao,');
    Query.SQL.Add('             ncm_dt_inicio,');
    Query.SQL.Add('             ncm_dt_fim,');
    Query.SQL.Add('             ncm_aliq_nac,');
    Query.SQL.Add('             ncm_aliq_imp,');
    Query.SQL.Add('             ncm_aliq_est,');
    Query.SQL.Add('             ncm_aliq_mun)');
    Query.SQL.Add('     VALUES (:ncm_codigo,');
    Query.SQL.Add('             :ncm_status,');
    Query.SQL.Add('             :ncm_descricao,');
    Query.SQL.Add('             :ncm_tipo,');
    Query.SQL.Add('             :ncm_versao,');
    Query.SQL.Add('             :ncm_dt_inicio,');
    Query.SQL.Add('             :ncm_dt_fim,');
    Query.SQL.Add('             :ncm_aliq_nac,');
    Query.SQL.Add('             :ncm_aliq_imp,');
    Query.SQL.Add('             :ncm_aliq_est,');
    Query.SQL.Add('             :ncm_aliq_mun)');
    Query.SQL.Add('     MATCHING (ncm_codigo)');

    Query.ParamByName('ncm_codigo').AsString      := pNCM.NcmCodigo;
    Query.ParamByName('ncm_status').AsString      := pNCM.NcmStatus;
    Query.ParamByName('ncm_descricao').AsString   := pNCM.NcmDescricao;
    Query.ParamByName('ncm_tipo').AsString        := pNCM.NcmTipo;
    Query.ParamByName('ncm_versao').AsString      := pNCM.NcmVersao;
    Query.ParamByName('ncm_dt_inicio').AsDateTime := pNCM.NcmDtInicio;
    Query.ParamByName('ncm_dt_fim').AsDateTime    := pNCM.NcmDtFim;
    Query.ParamByName('ncm_aliq_nac').AsCurrency  := pNCM.NcmAliqNac;
    Query.ParamByName('ncm_aliq_imp').AsCurrency  := pNCM.NcmAliqImp;
    Query.ParamByName('ncm_aliq_est').AsCurrency  := pNCM.NcmAliqEst;
    Query.ParamByName('ncm_aliq_mun').AsCurrency  := pNCM.NcmAliqMun;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TNCMCadController.InativarNCMVersaoAnterior(pVersaoAtual: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNCM.fdtrnsNCM;
  try
    Query.SQL.Add(' UPDATE tb_ncm set');
    Query.SQL.Add('             ncm_status = ''I''');
    Query.SQL.Add(' where (coalesce(tb_ncm.ncm_versao, '''') <> :versao)');
    Query.ParamByName('versao').AsString := pVersaoAtual;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TNCMCadController.InativarNCMJsonVersaoAnterior(pVersaoAtual: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNCM.fdtrnsNCM;
  try
    Query.SQL.Add(' UPDATE tb_ncm set ncm_status = ''I''');
    Query.SQL.Add(' where (coalesce(tb_ncm.ncm_versao, '''') <> :versao)');
    Query.SQL.Add(' and (tb_ncm.ncm_tipo = 0)');
    Query.SQL.Add(' and (tb_ncm.ncm_codigo <> ''00000000'')');
    Query.ParamByName('versao').AsString := pVersaoAtual;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TNCMCadController.AbrirListaProduto(pNCM: string);
begin
  DMNCM.fdqryLISTA_PRODUTO.Close;
  DMNCM.fdqryLISTA_PRODUTO.ParamByName('prd_ncm').AsString := pNCM;
  DMNCM.fdqryLISTA_PRODUTO.Open;
end;

class procedure TNCMCadController.FecharListaProduto;
begin
  UClassProduto.DesmarcarTodosProdutos(DMNCM.fdtrnsNCM);
  DMNCM.fdqryLISTA_PRODUTO.Close;
end;

class function TNCMCadController.AlterarProdutosSelecionados(pNCMNovo: string): Integer;
var
  registro: TBookmark;
  vHint: THintWindow;
  vNumeroAlterados: Integer;
  vQueryAnterior, vQueryNova: TFDQuery;
  vProdutoID, vProdutoDescricao: string;
  vLogou: Boolean;

  function RetornarPrimeiroUsuario: Integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    try
      Query.SQL.Add('select first 1 tb_usuario.usu_id from tb_usuario order by tb_usuario.usu_id');
      Query.Open;
      Result := Query.FieldByName('usu_id').AsInteger;
    finally
      FreeAndNil(Query);
    end;
  end;

  function RetornarPrimeiraEmpresa: Integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    try
      Query.SQL.Add('select first 1 tb_empresa.emp_id from tb_empresa order by tb_empresa.emp_id');
      Query.Open;
      Result := Query.FieldByName('emp_id').AsInteger;
    finally
      FreeAndNil(Query);
    end;
  end;

begin
  Result := 0;
  if not DMNCM.fdqryLISTA_PRODUTO.Active then
    Exit;

  registro := DMNCM.fdqryLISTA_PRODUTO.GetBookmark;
  DMNCM.fdqryLISTA_PRODUTO.DisableControls;
  try
    vLogou := (TGlobal.GetInstance.UsuId > 0);
    if not vLogou then
      TGlobal.GetInstance.UsuId := RetornarPrimeiroUsuario;

    vNumeroAlterados := 0;
    DMNCM.fdqryLISTA_PRODUTO.First;
    while not DMNCM.fdqryLISTA_PRODUTO.Eof do
    begin
      if DMNCM.fdqryLISTA_PRODUTOPRD_SELECIONADO.AsString = 'S' then
      begin
        if not vLogou then
          TGlobal.GetInstance.EmpId := RetornarPrimeiraEmpresa;

        vHint := TGlobal.GetInstance.MensagemAviso('Alterando Produto: ' +
          DMNCM.fdqryLISTA_PRODUTOPRD_ID.AsString + ' - ' +
          DMNCM.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString, 500);
        try
          Inc(vNumeroAlterados);
          DMProduto.fdtrnsProduto.StartTransaction;
          try
            DMProduto.fdqryTB_PRODUTO.Close;
            DMProduto.fdqryTB_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
            DMProduto.fdqryTB_PRODUTO.ParamByName('prd_id').AsInteger := DMNCM.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
            DMProduto.fdqryTB_PRODUTO.Open;

            vProdutoID        := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
            vProdutoDescricao := DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;

            vQueryAnterior := TFDQuery.Create(nil);
            vQueryAnterior.Connection := DMBase.fdconBase;
            vQueryAnterior.Transaction := DMProduto.fdtrnsProduto;
            vQueryAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO.SQL.Text;
            vQueryAnterior.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
            vQueryAnterior.ParamByName('prd_id').AsInteger := DMNCM.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
            vQueryAnterior.Open;

            DMProduto.fdqryTB_PRODUTO.Edit;
            DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := pNCMNovo;
            DMProduto.fdqryTB_PRODUTO.Post;

            vQueryNova := DMProduto.fdqryTB_PRODUTO;
            UClassAuditoria.AuditarQuery('TB_PRODUTO',
              iif(vLogou, 'PRODUTOS ALTERANDO NCM', 'NCM DURANTE ATUALIZACAO'),
              vProdutoID, vProdutoDescricao, 'A', getNow,
              vQueryAnterior, vQueryNova, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);

            DMProduto.fdtrnsProduto.Commit;
          except
            on E: Exception do
            begin
              DMProduto.fdtrnsProduto.Rollback;
              raise Exception.Create('Erro ao alterar Produto: ' +
                DMNCM.fdqryLISTA_PRODUTOPRD_ID.AsString + ' - ' +
                DMNCM.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString + sLineBreak + E.Message);
            end;
          end;
        finally
          FreeAndNil(vHint);
          if not vLogou then
          begin
            TGlobal.GetInstance.EmpId := 0;
            TGlobal.GetInstance.UsuId := 0;
          end;
        end;
      end;
      DMNCM.fdqryLISTA_PRODUTO.Next;
    end;
    Result := vNumeroAlterados;
  finally
    if (registro <> nil) and (DMNCM.fdqryLISTA_PRODUTO.RecordCount > 0) then
    begin
      DMNCM.fdqryLISTA_PRODUTO.GotoBookmark(registro);
      DMNCM.fdqryLISTA_PRODUTO.FreeBookmark(registro);
    end;
    DMNCM.fdqryLISTA_PRODUTO.Refresh;
    DMNCM.fdqryLISTA_PRODUTO.EnableControls;
  end;
end;

class procedure TNCMCadController.AbrirJson(pCaminho: string);
var
  StringList: TStringList;
  vJson: string;
  vUtil: TUtil;
begin
//  vUtil := TUtil.Create;
//  StringList := TStringList.Create;
//  try
//    StringList.LoadFromFile(pCaminho, TEncoding.UTF8);
//    vUtil.JsonToDataset(TDataSet(DMNCM.fdmtbJsonTemp),
//      '[' + TGlobal.GetInstance.SubstituirCaracterEspecial(StringList.Text, False) + ']');
//
//    vJson := TGlobal.GetInstance.SubstituirCaracterEspecial(
//      DMNCM.fdmtbJsonTemp.FieldByName('Nomenclaturas').AsString, False);
//    vUtil.JsonToDataset(TDataSet(DMNCM.fdmtbNCM), vJson);
//    DMNCM.fdmtbNCM.Open;
//  finally
//    FreeAndNil(StringList);
//    FreeAndNil(vUtil);
//  end;
end;

class procedure TNCMCadController.IncluirSeNaoExistir(pNCM: TNCM);
var
  Query: TFDQuery;
  vNCM: TNCM;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNCM.fdtrnsNCM;
  try
    vNCM := RetornarDados(pNCM.NcmCodigo);
    try
      if vNCM.NcmCodigo <> EmptyStr then
      begin
        pNCM.NcmDescricao := vNCM.NcmDescricao;
        pNCM.NcmAliqNac   := vNCM.NcmAliqNac;
        pNCM.NcmAliqImp   := vNCM.NcmAliqImp;
        pNCM.NcmAliqEst   := vNCM.NcmAliqEst;
        pNCM.NcmAliqMun   := vNCM.NcmAliqMun;
      end;
    finally
      FreeAndNil(vNCM);
    end;

    Query.SQL.Add(' UPDATE OR INSERT INTO tb_ncm');
    Query.SQL.Add('            (ncm_codigo,');
    Query.SQL.Add('             ncm_status,');
    Query.SQL.Add('             ncm_descricao,');
    Query.SQL.Add('             ncm_tipo,');
    Query.SQL.Add('             ncm_versao,');
    Query.SQL.Add('             ncm_dt_inicio,');
    Query.SQL.Add('             ncm_dt_fim,');
    Query.SQL.Add('             ncm_aliq_nac,');
    Query.SQL.Add('             ncm_aliq_imp,');
    Query.SQL.Add('             ncm_aliq_est,');
    Query.SQL.Add('             ncm_aliq_mun)');
    Query.SQL.Add('     VALUES (:ncm_codigo,');
    Query.SQL.Add('             :ncm_status,');
    Query.SQL.Add('             :ncm_descricao,');
    Query.SQL.Add('             :ncm_tipo,');
    Query.SQL.Add('             :ncm_versao,');
    Query.SQL.Add('             :ncm_dt_inicio,');
    Query.SQL.Add('             :ncm_dt_fim,');
    Query.SQL.Add('             :ncm_aliq_nac,');
    Query.SQL.Add('             :ncm_aliq_imp,');
    Query.SQL.Add('             :ncm_aliq_est,');
    Query.SQL.Add('             :ncm_aliq_mun)');
    Query.SQL.Add('     MATCHING (ncm_codigo)');

    Query.ParamByName('ncm_codigo').AsString      := pNCM.NcmCodigo;
    Query.ParamByName('ncm_status').AsString      := pNCM.NcmStatus;
    Query.ParamByName('ncm_descricao').AsString   := pNCM.NcmDescricao;
    Query.ParamByName('ncm_tipo').AsString        := pNCM.NcmTipo;
    Query.ParamByName('ncm_versao').AsString      := pNCM.NcmVersao;
    Query.ParamByName('ncm_dt_inicio').AsDateTime := pNCM.NcmDtInicio;
    Query.ParamByName('ncm_dt_fim').AsDateTime    := pNCM.NcmDtFim;
    Query.ParamByName('ncm_aliq_nac').AsCurrency  := pNCM.NcmAliqNac;
    Query.ParamByName('ncm_aliq_imp').AsCurrency  := pNCM.NcmAliqImp;
    Query.ParamByName('ncm_aliq_est').AsCurrency  := pNCM.NcmAliqEst;
    Query.ParamByName('ncm_aliq_mun').AsCurrency  := pNCM.NcmAliqMun;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TNCMCadController.AtualizarNCMJson;
var
  vNCM: TNCM;
  vCodigo, vVersao: string;
  vNCMAliq: TNCM;
begin
//  DMNCM.fdtrnsNCM.StartTransaction;
//  try
//    DMNCM.fdmtbNCM.DisableControls;
//    vNCMAliq := RetornarDados('00000000');
//    try
//      FrmManImportarJsonNCM.pbStatus.Position := 1;
//      FrmManImportarJsonNCM.pbStatus.Properties.Min := 1;
//      FrmManImportarJsonNCM.pbStatus.Properties.Max := DMNCM.fdmtbNCM.RecordCount;
//
//      DMNCM.fdmtbNCM.First;
//      while not DMNCM.fdmtbNCM.Eof do
//      begin
//        vCodigo := ReplaceStr(DMNCM.fdmtbNCM.FieldByName('codigo').AsString, '.', '');
//        if Length(vCodigo) = 8 then
//        begin
//          vNCM := TNCM.Create;
//          try
//            vNCM.NcmCodigo    := vCodigo;
//            vNCM.NcmStatus    := 'A';
//            vNCM.NcmTipo      := '0';
//            vNCM.NcmDescricao := UpperCase(DMNCM.fdmtbNCM.FieldByName('descricao').AsString);
//            vNCM.NcmVersao    := UpperCase(DMNCM.fdmtbNCM.FieldByName('Numero_Ato').AsString);
//            vNCM.NcmDtInicio  := StringToDateTimeDef(DMNCM.fdmtbNCM.FieldByName('Data_Inicio').AsString, 0.0, 'dd/mm/yyyy');
//            vNCM.NcmDtFim     := StringToDateTimeDef(DMNCM.fdmtbNCM.FieldByName('Data_Fim').AsString, 0.0, 'dd/mm/yyyy');
//            vNCM.NcmAliqNac   := vNCMAliq.NcmAliqNac;
//            vNCM.NcmAliqEst   := vNCMAliq.NcmAliqEst;
//            vNCM.NcmAliqMun   := vNCMAliq.NcmAliqMun;
//            vNCM.NcmAliqImp   := vNCMAliq.NcmAliqImp;
//            IncluirSeNaoExistir(vNCM);
//            vVersao := vNCM.NcmVersao;
//          finally
//            FreeAndNil(vNCM);
//          end;
//        end;
//        FrmManImportarJsonNCM.pbStatus.Position := DMNCM.fdmtbNCM.RecNo;
//        FrmManImportarJsonNCM.pbStatus.Refresh;
//        if DMNCM.fdmtbNCM.RecNo mod 20 = 0 then
//          Application.ProcessMessages;
//        DMNCM.fdmtbNCM.Next;
//      end;
//    finally
//      FreeAndNil(vNCMAliq);
//      DMNCM.fdmtbNCM.EnableControls;
//    end;
//
//    InativarNCMJsonVersaoAnterior(vVersao);
//
//    if DMNCM.fdtrnsNCM.Active then
//      DMNCM.fdtrnsNCM.Commit;
//    if DMNCM.fdqryLISTA_NCM.Active then
//      DMNCM.fdqryLISTA_NCM.Refresh;
//  except
//    on E: Exception do
//    begin
//      if DMNCM.fdtrnsNCM.Active then
//        DMNCM.fdtrnsNCM.Rollback;
//      raise Exception.Create('Erro ao atualizar NCM:' + E.Message);
//    end;
//  end;
end;

class procedure TNCMCadController.RenomearPastaIBPT;
begin
  if DirectoryExists(ExtractFilePath(Application.ExeName) + 'IBPT') then
    RenameFile(ExtractFilePath(Application.ExeName) + 'IBPT',
               ExtractFilePath(Application.ExeName) + 'oldIBPT');

  if FileExists(ExtractFilePath(Application.ExeName) + 'Tabela_NCM.json') then
    RenameFile(ExtractFilePath(Application.ExeName) + 'Tabela_NCM.json',
               ExtractFilePath(Application.ExeName) + 'Tabela_NCM_' +
               FormatDateTime('ddmmyyyy', getDate) + '.json');
end;

end.

