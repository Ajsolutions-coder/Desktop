unit UClassNCM;

interface

uses UClassGlobal, UDMNcm, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Forms,
     Vcl.Controls, Vcl.Dialogs;

type
  TNCM = Class
  Protected
    FNcmCodigo: string;
    FNcmExcecao: string;
    FNcmDescricao: string;
    FNcmTipo: string;
    FNcmAliqNac: Currency;
    FNcmAliqImp: Currency;
    FNcmAliqEst: Currency;
    FNcmAliqMun: Currency;
    FNcmStatus : string;
  Published
    property NcmCodigo    : string   read FNcmCodigo    write FNcmCodigo;
    property NcmExcecao   : string   read FNcmExcecao   write FNcmExcecao;
    property NcmDescricao : string   read FNcmDescricao write FNcmDescricao;
    property NcmTipo      : string   read FNcmTipo      write FNcmTipo;
    property NcmAliqNac   : Currency read FNcmAliqNac   write FNcmAliqNac;
    property NcmAliqImp   : Currency read FNcmAliqImp   write FNcmAliqImp;
    property NcmAliqEst   : Currency read FNcmAliqEst   write FNcmAliqEst;
    property NcmAliqMun   : Currency read FNcmAliqMun   write FNcmAliqMun;
    property NcmStatus    : string   read FNcmStatus    write FNcmStatus;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosNCM(pNCM: string): TNCM;

  procedure AtualizarTabelaIBPT();
  procedure MostrarProcesso(pMsg: string);
  procedure AtualizarStatusNCM;

  procedure AbrirQueryListaUsados();
  procedure FecharQueryListaUsados();
  procedure AlterarNCM(pAntigo, pNovo: string);

  procedure AbrirQueryPesquisa(pTipo: string = '');

  implementation

{ TCidade }

uses UCadNCM;

procedure AbrirQueryLista;
begin
  DMNCM.fdqryLISTA_NCM.Open();
end;

procedure FecharQueryLista;
begin
  DMNCM.fdqryLISTA_NCM.Close;
  if (DMNCM.fdtrnsNCM.Active) then
    DMNCM.fdtrnsNCM.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMNCM.fdqryLISTA_NCM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNCM.fdqryLISTA_NCM);
  DMNCM.fdqryLISTA_NCM.SQL.Clear;
  DMNCM.fdqryLISTA_NCM.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMNCM.fdqryLISTA_NCM.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMNCM.fdqryLISTA_NCM.SQL.Add(' order by tb_ncm.ncm_codigo');
  DMNCM.fdqryLISTA_NCM.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMNCM.fdqryTB_NCM.Close;
  DMNCM.fdqryTB_NCM.ParamByName('ncm_codigo').AsString := pAbertura.pString01;
  DMNCM.fdqryTB_NCM.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNCM.fdqryTB_NCM.State in [dsEdit, dsInsert]) then
        DMNCM.fdqryTB_NCM.Post;
      if (DMNCM.fdtrnsNCM.Active) then
        DMNCM.fdtrnsNCM.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMNCM.fdqryTB_NCM.Delete;
      if (DMNCM.fdtrnsNCM.Active) then
        DMNCM.fdtrnsNCM.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNCM.fdqryTB_NCM.State in [dsEdit]) then
      DMNCM.fdqryTB_NCM.Cancel;
    if (DMNCM.fdtrnsNCM.Active) then
      DMNCM.fdtrnsNCM.Rollback;
  end;
  DMNCM.fdqryTB_NCM.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNCM.fdqryTB_NCM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNCM.fdqryTB_NCM.Insert;
    DMNCM.fdqryTB_NCMNCM_ALIQ_NAC.AsFloat := 0;
    DMNCM.fdqryTB_NCMNCM_ALIQ_IMP.AsFloat := 0;
    DMNCM.fdqryTB_NCMNCM_STATUS.AsString := 'A';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNCM.fdqryTB_NCM.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  Result := DMNCM.fdqryPESQUISA_NCM;
end;

procedure FecharQueryPesquisa();
begin
  DMNCM.fdqryPESQUISA_NCM.Close;
end;

function RetornarDadosNCM(pNCM: string): TNCM;
var
  Query: TFDQuery;
  vNCM: TNCM;
begin
  vNCM := TNCM.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNCM.fdtrnsNCM;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('    tb_ncm.ncm_codigo,                        ');
    Query.SQL.Add('    tb_ncm.ncm_descricao,                     ');
    Query.SQL.Add('    tb_ncm.ncm_tipo,                          ');
    Query.SQL.Add('    tb_ncm.ncm_aliq_nac,                      ');
    Query.SQL.Add('    tb_ncm.ncm_aliq_imp,                      ');
    Query.SQL.Add('    tb_ncm.ncm_aliq_est,                      ');
    Query.SQL.Add('    tb_ncm.ncm_status,                        ');
    Query.SQL.Add('    tb_ncm.ncm_aliq_mun                       ');
    Query.SQL.Add('from tb_ncm                                   ');
    Query.SQL.Add('where                                         ');
    Query.SQL.Add('   (                                          ');
    Query.SQL.Add('      (tb_ncm.ncm_codigo = :ncm_codigo)       ');
    Query.SQL.Add('   )                                          ');
    Query.ParamByName('ncm_codigo').AsString := pNCM;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vNCM.NcmCodigo    := Query.FieldByName('ncm_codigo').AsString;
      vNCM.NcmDescricao := Query.FieldByName('ncm_descricao').AsString;
      vNCM.NcmTipo      := Query.FieldByName('ncm_tipo').AsString;
      vNCM.NcmAliqNac   := Query.FieldByName('ncm_aliq_nac').AsCurrency;
      vNCM.NcmAliqImp   := Query.FieldByName('ncm_aliq_imp').AsCurrency;
      vNCM.NcmAliqEst   := Query.FieldByName('ncm_aliq_Est').AsCurrency;
      vNCM.NcmAliqMun   := Query.FieldByName('ncm_aliq_Mun').AsCurrency;
      vNCM.NcmStatus    := Query.FieldByName('ncm_status').AsString;
    end
    else
      vNCM.NcmCodigo := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vNCM;
end;

procedure AtualizarTabelaIBPT();
var
  I: Integer;
  vDestinoArq, vOrigem, vArquivoArq, vDestinoVer, vArquivoVer, vTexto: string;
  Query: TFDQuery;
  TXT: TextFile;
  vNCM: TNCM;
begin
  Query       := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNCM.fdtrnsNCM;

  vOrigem     := '/IBPT';
  // Tabela
  vDestinoArq := ExtractFilePath(Application.ExeName) + 'TabelaIBPT.csv';
  vArquivoArq := 'TabelaIBPT.csv';
  // Versão
  vDestinoVer := ExtractFilePath(Application.ExeName) + 'VersaoIBPT.Txt';
  vArquivoVer := 'VersaoIBPT.Txt';

  // Se existir o arquivo deleto
  if FileExists(vDestinoArq) then
    DeleteFile(vDestinoArq);

  // Se existir o arquivo deleto
  if FileExists(vDestinoVer) then
    DeleteFile(vDestinoVer);

  UClassNCM.MostrarProcesso('Aguarde... Fazendo download do arquivo.');

  Try
    // Download tabela no ftp
    DMBase.FTPUpdate.Connect;
    DMBase.FTPUpdate.ChangeDir(vOrigem);
    DMBase.FTPUpdate.Get(vArquivoArq, vDestinoArq, False);
    DMBase.FTPUpdate.Get(vArquivoVer, vDestinoVer, False);
    DMBase.FTPUpdate.Disconnect;
  except
    //
  End;

  UClassNCM.MostrarProcesso('Aguarde... Gravando versão do arquivo IBPT.');

  if (FileExists(vDestinoVer)) then
  begin
    AssignFile(TXT, vDestinoVer);
    Reset(TXT);          //abre o arquivo para leitura;
    Read(TXT, vTexto);   //le do arquivo. O conteúdo lido é transferido para a variável vText
    Closefile(TXT);
    // Atualizo a versão da tabela IBPT
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_empresa                                                                                                                                   ');
    Query.SQL.Add(' SET tb_empresa.emp_versao_ibpt = :emp_versao                                           ');
    Query.SQL.Add(' where                                                                                                                                               ');
    Query.SQL.Add('     (tb_empresa.emp_id = :emp_id)                                                                                                   ');
    Query.ParamByName('emp_id').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('emp_versao').AsString := vTexto;
    Query.ExecSQL;
    // Comitar
    if (DMNCM.fdtrnsNCM.Active) then
      DMNCM.fdtrnsNCM.CommitRetaining;
  end;

  if not(FileExists(vDestinoArq)) then
    Exit;

  if DMNCM.AcBrIBPT.AbrirTabela(vArquivoArq) then
  begin
    try
      for I := 0 to (DMNCM.AcBrIBPT.Itens.Count - 1) do
      begin
        UClassNCM.MostrarProcesso('Aguarde... Atualizando dados do NCM ' + IntToStr(i) + ' de ' + IntToStr(DMNCM.AcBrIBPT.Itens.Count));
        vNCM := UClassNCM.RetornarDadosNCM(DMNCM.AcBrIBPT.Itens[I].NCM);
        if (vNCM.NcmCodigo <> EmptyStr) then
        begin
          Query.SQL.Clear;
          Query.SQL.Add(' UPDATE tb_ncm                                                                                                                                       ');
          Query.SQL.Add(' SET tb_ncm.ncm_codigo    = :ncm_codigo,                                                                                                             ');
          Query.SQL.Add('     tb_ncm.ncm_descricao = :ncm_descricao,                                                                                                          ');
          Query.SQL.Add('     tb_ncm.ncm_aliq_nac  = :ncm_aliq_nac,                                                                                                           ');
          Query.SQL.Add('     tb_ncm.ncm_aliq_imp  = :ncm_aliq_imp,                                                                                                           ');
          Query.SQL.Add('     tb_ncm.ncm_aliq_est  = :ncm_aliq_est,                                                                                                           ');
          Query.SQL.Add('     tb_ncm.ncm_aliq_mun  = :ncm_aliq_mun                                                                                                            ');
          Query.SQL.Add(' where                                                                                                                                               ');
          Query.SQL.Add('     (tb_ncm.ncm_codigo = :ncm_codigo)                                                                                                               ');
          Query.ParamByName('ncm_codigo').AsString    := DMNCM.AcBrIBPT.Itens[I].NCM;
          Query.ParamByName('ncm_descricao').AsString := UpperCase(Copy(DMNCM.AcBrIBPT.Itens[I].Descricao, 1, 100));
          Query.ParamByName('ncm_aliq_nac').AsString  := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].FederalNacional), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ParamByName('ncm_aliq_imp').AsString  := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].FederalImportado), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ParamByName('ncm_aliq_est').AsString  := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].Estadual), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ParamByName('ncm_aliq_mun').AsString  := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].Municipal), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ExecSQL;
        end;
      end;
      MessageDlg('Dados atualizados com sucesso.', mtInformation, [mbOK], 0);
    finally

      Query.Close;
      if (DMNCM.fdtrnsNCM.Active) then
        DMNCM.fdtrnsNCM.CommitRetaining;
    end;
  end;
  UClassNCM.MostrarProcesso('Cadastro de NCM');
end;

procedure MostrarProcesso(pMsg: string);
begin
  FrmCadNCM.pnlTitulo.Caption := PMsg;
  FrmCadNCM.pnlTitulo.Refresh;
end;

procedure AtualizarStatusNCM;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNCM.fdtrnsNCM;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_ncm                                    ');
    Query.SQL.Add('set tb_ncm.ncm_status = ''I''                    ');
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaUsados();
begin
  DMNCM.fdqryLISTA_NCM_USADOS.Close;
  DMNCM.fdqryLISTA_NCM_USADOS.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNCM.fdqryLISTA_NCM_USADOS.Open;
end;

procedure FecharQueryListaUsados();
begin
  DMNCM.fdqryLISTA_NCM_USADOS.Open();
end;

procedure AlterarNCM(pAntigo, pNovo: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNCM.fdtrnsNCM;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_produto                                              ');
    Query.SQL.Add(' set tb_produto.prd_ncm = :ncm_novo                             ');
    Query.SQL.Add(' where                                                          ');
    Query.SQL.Add('     (tb_produto.prd_empresa = :prd_empresa)                    ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('     (tb_produto.prd_ncm = :ncm_antigo)                         ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ncm_antigo').AsString := pAntigo;
    Query.ParamByName('ncm_novo').AsString := pNovo;
    Query.ExecSQL;
    MessageDlg('NCM atualizado com sucesso.', mtInformation, [mbOK], 0);
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisa(pTipo: string = '');
begin
  DMNCM.fdqryPESQUISA_NCM.Open;
  DMNCM.fdqryPESQUISA_NCM.Filtered := False;
  if (pTipo = 'S') or (pTipo = 'P')  then
  begin
    // Se for só Serviços
    if (pTipo = 'S') then
      DMNCM.fdqryPESQUISA_NCM.Filter := '(ncm_tipo = 1) or (ncm_tipo = 2) '
    else // Se for só produtos
    if (pTipo = 'P') then
      DMNCM.fdqryPESQUISA_NCM.Filter := '(ncm_tipo = 0)';

    DMNCM.fdqryPESQUISA_NCM.Filtered := True;
  end;
end;

end.


