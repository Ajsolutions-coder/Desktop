unit UClassNFCeConfig;

interface

uses UClassGlobal, UDMNFCeConfig, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, UClassAuditoria, Vcl.Controls, RDPrint,
     Vcl.Dialogs, Vcl.Forms, System.IniFiles;

  // Configuração NFCe
  procedure AbrirQueryListaConfNFCe;
  procedure FecharQueryListaConfNFCe;
  procedure FinalizarCadastroConfNFCe(Botao, Acao: string);
  procedure FiltrarQueryConfNFCe(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastroConfNFCe(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryConfNFCe(pAbertura: TParametro);
  procedure GravarConfigNFCe;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

//Configuracao
procedure AbrirQueryListaConfNFCe;
begin
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.Close;
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.ParamByName('nfcec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.Open();
end;

procedure FecharQueryListaConfNFCe;
begin
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.Close;
  if (DMNFCeConfig.fdtrnsNFCeConfig.Active) then
    DMNFCeConfig.fdtrnsNFCeConfig.Commit;
end;

procedure FiltrarQueryConfNFCe(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNFCeConfig.fdqryLISTA_NFCE_CONF);
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.SQL.Clear;
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.SQL.Add(SqlPadrao);
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.SQL.Add(' where (tb_nfce_conf.nfcec_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMNFCeConfig.fdqryLISTA_NFCE_CONF.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.SQL.Add(' order by tb_nfce_conf.nfcec_id ');
  DMNFCeConfig.fdqryLISTA_NFCE_CONF.Open();
end;

procedure IniciarCadastroConfNFCe(Acao: string; pAbertura: TParametro);
begin
  DMNFCeConfig.fdtrnsNFCeConfig.StartTransaction;
  DMNFCeConfig.fdqryTB_NFCE_CONF.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryConfNFCe(pAbertura);

    // 2 - Incluir o novo registro
    DMNFCeConfig.fdqryTB_NFCE_CONF.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NFCE_CONF');;
    DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_SERIE.AsInteger := SequencialNFCeSerie;

    // 4 - Preecher os campos chave
    DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_DATA_CADASTRO.AsDateTime := Date;
    DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_STATUS.AsString := 'A';


    // Gravo no banco de dados
    DMNFCeConfig.fdqryTB_NFCE_CONF.Post;
    if (DMNFCeConfig.fdtrnsNFCeConfig.Active) then
       DMNFCeConfig.fdtrnsNFCeConfig.CommitRetaining;

    // 2 - Colocar o dataset em modo de edição
    DMNFCeConfig.fdqryTB_NFCE_CONF.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConfNFCe(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNFCeConfig.fdtrnsNFCeConfig;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNFCeConfig.fdqryTB_NFCE_CONF.SQL.Text;
    QryAnterior.ParamByName('nfcec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('nfcec_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMNFCeConfig.fdqryTB_NFCE_CONF.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConfNFCe(pAbertura);
  end;
end;

procedure FinalizarCadastroConfNFCe(Botao, Acao: string);
var
  vNFCeSerie, vNFCeDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNFCeSerie := DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_SERIE.AsString;
    vNFCeDescricao := DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNFCeConfig.fdqryTB_NFCE_CONF.State in [dsEdit, dsInsert]) then
      begin
        UClassNFCeConfig.GravarConfigNFCe;
        DMNFCeConfig.fdqryTB_NFCE_CONF.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMNFCeConfig.fdqryTB_NFCE_CONF.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMNFCeConfig.fdqryTB_NFCE_CONF;
      UClassAuditoria.AuditarQuery('TB_NFCE_CONF', 'NFCE CONF', vNFCeSerie, vNFCeDescricao, Acao, Now, QryAnterior, QryNovo, DMNFCeConfig.fdtrnsNFCeConfig, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMNFCeConfig.fdtrnsNFCeConfig.Active) then
      DMNFCeConfig.fdtrnsNFCeConfig.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      DMNFCeConfig.fdqryTB_NFCE_CONF.Delete;
      if (DMNFCeConfig.fdtrnsNFCeConfig.Active) then
        DMNFCeConfig.fdtrnsNFCeConfig.Commit;
    end
    else
    begin
      if (DMNFCeConfig.fdqryTB_NFCE_CONF.State in [dsEdit]) then
        DMNFCeConfig.fdqryTB_NFCE_CONF.Cancel;
    end;
  end;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryConfNFCe(pAbertura: TParametro);
begin
  DMNFCeConfig.fdqryTB_NFCE_CONF.Close;
  DMNFCeConfig.fdqryTB_NFCE_CONF.ParamByName('nfcec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCeConfig.fdqryTB_NFCE_CONF.ParamByName('nfcec_id').AsInteger := pAbertura.pInteger01;
  DMNFCeConfig.fdqryTB_NFCE_CONF.Open;
end;


procedure GravarConfigNFCe;
Var ArqINI : String ;
    INI : TIniFile ;
begin
  ArqINI := (ExtractFilePath(Application.ExeName) + 'ECF\ConfiguraNFCE.ini');

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('NFCE','NFCE', DMNFCeConfig.fdqryTB_NFCE_CONFNFCEC_ID.AsInteger);
  finally
     INI.Free ;
  end ;
end;



end.
