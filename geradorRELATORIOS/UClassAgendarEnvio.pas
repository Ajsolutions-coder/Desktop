unit UClassAgendarEnvio;

interface

uses UClassGlobal, UDMBase, UDMAgendarEnvio, DB, FireDAC.Comp.Client, SysUtils, Vcl.Controls,
  UClassAuditoria, StrUtils, Classes, UGeradorRelatorio, UDMGeradorRelatorios, Vcl.Forms, Vcl.Dialogs,
  USplash, DateUtils, System.Zip, UClassEmpresa, ClientClassesUnit1, Wpp.Manager, Wpp.Types, Wpp.Utils;

procedure AbrirQueryLista();
procedure FecharQueryLista();
procedure FinalizarCadastro(Botao, Acao: string);
procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure AbrirQuery(pAbertura: TParametro);

procedure AbrirListaRelatorios(pAgenda: integer);
function SequencialAgendaRel(pAgenda: Integer): Integer;
procedure ExcluirRelatorio;
procedure IncluirRelatorio(pRelatorio, pNome: String);
function RetornarRelatoriosAnexo(): TStringList;
function RetornarZipXMLsMesAnterios(pEmpresa: Integer = 0; DiaAnterior: String = 'N'): String;
function RetornarSintegra(var pEmpresa: Integer): String;
function RetornarSpedFiscal(var pEmpresa: Integer): String;
function RetornarSpedPisCofins(var pEmpresa: Integer): String;
function EnviarEmail(var pEmpresa: Integer): Boolean;
procedure EnviarArquivoWhats(pTelefone, pMsg, Arquivo: String);

procedure AbrirListaEnvios(pAgendar: Integer);
procedure IncluirEnvio(pAgendar: Integer; pDestinatarios, pRelatorios: TStringList; pEmpresa:Integer = 0);

function RetornarEnvioPendenteMensal(var mensagem: string; pEmpresa: Integer = 0): Integer;
function RetornarEnvioPendenteSemanal(var mensagem: string; pEmpresa: Integer = 0): Integer;
function RetornarEnvioPendenteDiario(var mensagem: string; pEmpresa: Integer = 0): Integer;
function RetornarEnvioPendenteAnual(var mensagem: string; pEmpresa: Integer = 0): Integer;
function CompactarArquivo(pArquivo: String): String;
Function ExtractName(const Filename: String): String;

function VerificaSeTemNFePendentes(): boolean;

    // Querys para Lançar a Auditoria
Var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UMsgAlerta;

procedure AbrirQueryLista;
begin
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.Close();
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.Open();
end;

procedure FecharQueryLista;
begin
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.Close;
  if (DMAgendarEnvio.fdtrnsAgendarEnvio.Active) then
    DMAgendarEnvio.fdtrnsAgendarEnvio.Commit;
end;

procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO);
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Clear;
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Add(SqlPadrao);
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Add(' where (tb_agendar_envio.agd_id > -1)');

  if (pFiltro <> EmptyStr) then
    DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Add(pOrder)
  else
    DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Add(' order by tb_agendar_envio.agd_id desc ');

  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Close;
  DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.ParamByName('agd_id').AsInteger := pAbertura.pInteger01;
  DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Open;

  UClassAgendarEnvio.AbrirListaRelatorios(pAbertura.pInteger01);

  UClassAgendarEnvio.AbrirListaEnvios(pAbertura.pInteger01);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vGrupoID := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsString;
    vGrupoNome := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.State in [dsEdit, dsInsert]) then
        DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO;
      UClassAuditoria.AuditarQuery('TB_AGENDAR_ENVIO', 'AGENDAR ENVIO', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMAgendarEnvio.fdtrnsAgendarEnvio, TGlobal.GetInstance.UsuId);
    end;
    if (DMAgendarEnvio.fdtrnsAgendarEnvio.Active) then
      DMAgendarEnvio.fdtrnsAgendarEnvio.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.State in [dsEdit, dsInsert]) then
      DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Cancel;
    if (DMAgendarEnvio.fdtrnsAgendarEnvio.Active) then
      DMAgendarEnvio.fdtrnsAgendarEnvio.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_AGENDAR_ENVIO', vId, False);
  end;
  DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMAgendarEnvio.fdtrnsAgendarEnvio.StartTransaction;
  DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_AGENDAR_ENVIO', false);
    pAbertura.pInteger01 := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsInteger;
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_STATUS.AsString := 'A';
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString := 'M';
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_XML_MES_ANTERIOR.AsString := 'N';
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_USUARIO.AsInteger := TGLobal.GetInstance.UsuId;
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_DT_LANCAMENTO.AsDateTime := getNow;

    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Post;
    AbrirQuery(pAbertura);
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO.SQL.Text;
    QryAnterior.ParamByName('agd_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirListaRelatorios(pAgenda: integer);
begin
  DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Close();
  DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.ParamByName('agdr_agendar_envio').AsInteger := pAgenda;
  DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Open();
end;

function SequencialAgendaRel(pAgenda: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_agendar_relatorios.agdr_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_agendar_relatorios                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_agendar_relatorios.agdr_agendar_envio = :agdr_agendar_envio)             ');
    Query.ParamByName('agdr_agendar_envio').AsInteger := pAgenda;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirRelatorio;
begin
  if (MessageDlg('Tem certeza que deseja excluir Relatório ?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    exit;
  UClassAuditoria.AuditarQuery('TB_AGENDAR_ENVIO', 'AGENDAR RELATORIO', DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsString, DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString, 'E', getDate, nil, nil, DMAgendarEnvio.fdtrnsAgendarEnvio, TGlobal.GetInstance.UsuId);
  DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Delete;
end;

procedure IncluirRelatorio(pRelatorio, pNome: String);
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_AGENDAR_RELATORIOS (AGDR_AGENDAR_ENVIO,    ');
    Query.SQL.Add('                                    AGDR_SEQUENCIA,        ');
    Query.SQL.Add('                                    AGDR_EMPRESA,          ');
    Query.SQL.Add('                                    AGDR_RELATORIOARQUIVO) ');
    Query.SQL.Add('                           values (:AGDR_AGENDAR_ENVIO,    ');
    Query.SQL.Add('                                   :AGDR_SEQUENCIA,        ');
    Query.SQL.Add('                                   :AGDR_EMPRESA,          ');
    Query.SQL.Add('                                   :AGDR_RELATORIOARQUIVO) ');
    Query.ParamByName('agdr_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('agdr_agendar_envio').AsInteger    := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsInteger;
    Query.ParamByName('agdr_sequencia').AsInteger        := UClassAgendarEnvio.SequencialAgendaRel(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsInteger);
    Query.ParamByName('agdr_relatorioarquivo').AsString := pRelatorio;
    Query.ExecSQL;

    UClassAuditoria.AuditarQuery('TB_AGENDAR_ENVIO', 'AGENDAR RELATORIO', DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsString, pNome, 'I', getDate, nil, nil, DMAgendarEnvio.fdtrnsAgendarEnvio, TGlobal.GetInstance.UsuId);
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarRelatoriosAnexo(): TStringList;
var
  vAnexos: TStringList;
  registro: TBookmark;
  vDiretorio: string;
  vAno, vMes, vDia, vDiaTemp: Word;
begin
  DecodeDate(getDate, vAno, vMes, vDia);
  // Subtrair dia atual da data para pegar o Mês anterior
  DecodeDate((getDate - vDia - 1), vAno, vMes, vDiaTemp);

  if trim(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.asstring) <> '' then
    vDiretorio := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.asstring
  else
    vDiretorio := ExtractFilePath(Application.ExeName) + 'Rel Temp';

  if (not (DirectoryExists(vDiretorio))) then
    CreateDir(vDiretorio);

  DMGeradorRelatorios.frxPDFExport1.DefaultPath := vDiretorio;

  DMGeradorRelatorios.frxPDFExport1.ShowDialog := False;
  DMGeradorRelatorios.frxPDFExport1.ShowProgress := False;
  DMGeradorRelatorios.frxPDFExport1.OverwritePrompt := False;

  vAnexos := TStringList.Create;
  vAnexos.Clear;
  registro := DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.GetBookmark;
  try
    DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.DisableControls;
    DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.First;
    while not(DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Eof) do
    begin
      UGeradorRelatorio.PrepararRelatorio(DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSAGDR_RELATORIOARQUIVO.AsInteger, 0, 0, '', True, False, False, False);

      if trim(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.asstring) <> '' then
        DMGeradorRelatorios.frxPDFExport1.FileName :=  vDiretorio + '\' + TGlobal.GetInstance.EmpCnpj + '-' + FormatFloat('0000', vAno) + '-' + FormatFloat('00', vMes) + '-' + DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString + '.pdf'
      else
        DMGeradorRelatorios.frxPDFExport1.FileName :=  vDiretorio + '\' + DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString + '.pdf';


      DMGeradorRelatorios.frxPreview.Export(DMGeradorRelatorios.frxPDFExport1);
      vAnexos.Add(vDiretorio + '\' + DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString + '.pdf');

      if trim(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_DESTINATARIOS_WHATSAPP.asstring) <> '' then
      begin
          if fileExists(TGlobal.getInstance.EmpcWhatsUpPasta + '\' + DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString + '.pdf') then
             DeleteFile(TGlobal.getInstance.EmpcWhatsUpPasta + '\' + DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString + '.pdf');
          DMGeradorRelatorios.frxPDFExport1.FileName :=  TGlobal.getInstance.EmpcWhatsUpPasta + '\' + DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString + '.pdf';
          DMGeradorRelatorios.frxPreview.Export(DMGeradorRelatorios.frxPDFExport1);
      end;

      DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Next;
    end;
  finally
    DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.EnableControls;
  end;
  Result := vAnexos;
end;

function RetornarRelatorios(): TStringList;
var
  vRel: TStringList;
  registro: TBookmark;
begin
  vRel := TStringList.Create;
  vRel.Clear;
  registro := DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.GetBookmark;
  try
    DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.DisableControls;
    DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.First;
    while not(DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Eof) do
    begin
      vRel.Add(DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSNOME.AsString);
      DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Next;
    end;
  finally
    DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.EnableControls;
  end;
  Result := vRel;
end;

function RetornarZipXMLsMesAnterios(pEmpresa: Integer = 0; DiaAnterior: String = 'N'): String;
var
  vDir, vDirZip, vDirT, vDirCanc, vDirDen, vDirInu, vDirEnt, vDirNFe, vDirNFCe, vDirCFeSAT, vDirMDFe, vDirCte, vDirNFSe: string;
  vMes, vAno, vDia, vDiaTemp: Word;
  ZipFile: TZipFile;
  vEmpresa: TEmpresa;
  procedure SalvarXML(pAcao, pDir: string; pModelo: Integer);
  begin
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.Close;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.ParamByName('nfe_empresa').AsInteger   := vEmpresa.EmpId;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_status').AsString      := pAcao;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_modelo').AsInteger      := pModelo;
    If DiaAnterior <> 'S' then
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
      end
    else
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.ParamByName('data_inicial').AsDateTime := (getDate - 1);
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.ParamByName('data_final').AsDateTime   := (getDate - 1);
    end;

    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.Open;
    try
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.First;
      while not(DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.EOF) do
      begin
        if (not (DirectoryExists(pDir))) then
          CreateDir(pDir);
        if (pModelo = 59) then
        begin
          DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_XML.SaveToFile(pDir + '\' + 'AD' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString + '.xml');
          if (DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C') and (DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_XML_CANC.AsString <> EmptyStr) then
            DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_XML_CANC.SaveToFile(pDir + '\' + 'ADC' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString + '.xml');
        end
        else
        begin
          DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_XML.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString + '-nfe.xml');
          if (DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C') and (DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_XML_CANC.AsString <> EmptyStr) then
            DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_XML_CANC.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString + '-Canc.xml');
        end;
        DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.Next;
      end;
    finally
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL.Close;
    end;
  end;

  procedure SalvaXMLInutilizadas(pDir: string; pModelo: Integer);
  begin
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Close;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('nfein_empresa').AsInteger   := vEmpresa.EmpId;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('nfein_modelo').AsInteger   := pModelo;
    If DiaAnterior <> 'S' then
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
    end
    else
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('data_inicial').AsDateTime := (getDate -  1);
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('data_final').AsDateTime   := (getDate -  1);
    end;

    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Open;
    try
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.First;
      while not(DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.EOF) do
      begin
        if (not (DirectoryExists(pDir))) then
          CreateDir(pDir);
        DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_XML.SaveToFile(vDirInu + '\' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_INICIAL.AsString + '-' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_FINAL.AsString + '-Inut.xml');
        DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Next;
      end;
    finally
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Close;
    end;

  end;

    procedure SalvarXMLRec(pDir: string);
  begin
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.Close;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.ParamByName('nfe_empresa').AsInteger   := vEmpresa.EmpId;
    If DiaAnterior <> 'S' then
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
    end
    else
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.ParamByName('data_inicial').AsDateTime := (getDate - 1);
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.ParamByName('data_final').AsDateTime   := (getDate - 1);
    end;

    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.Open;
    try
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.First;
      while not(DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.EOF) do
      begin
        if (not (DirectoryExists(pDir))) then
          CreateDir(pDir);
        DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_RECNFE_XML.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_RECNFE_CHAVE_ACESSO.AsString + '-nfe.xml');
        DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.Next;
      end;
    finally
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_REC.Close;
    end;
  end;

  procedure SalvarXMLCTe(pAcao, pDir: string);
  begin
    DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.Close;
    DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('cte_empresa').AsInteger   := vEmpresa.EmpId;
    DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('cte_status').AsString      := pAcao;
    If DiaAnterior <> 'S' then
    begin
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
    end
    else
    begin
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('data_inicial').AsDateTime := (getDate - 1);
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('data_final').AsDateTime   := (getDate - 1);
    end;

    DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.Open;
    try
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.First;
      while not(DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.EOF) do
      begin
        if (not (DirectoryExists(pDir))) then
          CreateDir(pDir);
        DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSPCTE_XML.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO.AsString + '-CTe.xml');
        if (DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'C') and (DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSPCTE_XML_CANC.AsString <> EmptyStr) then
          DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSPCTE_XML_CANC.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO.AsString + '-Canc.xml');
        DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.Next;
      end;
    finally
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP.Close;
    end;
  end;

  procedure SalvaXMLCteInutilizadas(pDir: string);
  begin
    DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.Close;
    DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.ParamByName('ctin_empresa').AsInteger  := vEmpresa.EmpId;
    If DiaAnterior <> 'S' then
    begin
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
    end
    else
    begin
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.ParamByName('data_inicial').AsDateTime := (getDate - 1);
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.ParamByName('data_final').AsDateTime   := (getDate - 1);
    end;

    DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.Open;

    try
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.First;
      while not(DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.EOF) do
      begin
        if (not (DirectoryExists(pDir))) then
          CreateDir(pDir);
        DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_XML.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_NR_INICIAL.AsString + '-' + DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_NR_FINAL.AsString + '-Inut.xml');
        DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.Next;
      end;
    finally
      DMAgendarEnvio.fdqryLISTA_CONHECIMENTO_TRANSP_INUT.Close;
    end;
  end;

  procedure SalvarXMLMDFe(pAcao, pDir: string);
  begin
    DMAgendarEnvio.fdqryLISTA_MANIFESTO.Close;
    DMAgendarEnvio.fdqryLISTA_MANIFESTO.ParamByName('man_empresa').AsInteger   := vEmpresa.EmpId;
    DMAgendarEnvio.fdqryLISTA_MANIFESTO.ParamByName('man_status').AsString      := pAcao;
    If DiaAnterior <> 'S' then
    begin
      DMAgendarEnvio.fdqryLISTA_MANIFESTO.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
      DMAgendarEnvio.fdqryLISTA_MANIFESTO.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
    end
    else
    begin
      DMAgendarEnvio.fdqryLISTA_MANIFESTO.ParamByName('data_inicial').AsDateTime := (getDate - 1);
      DMAgendarEnvio.fdqryLISTA_MANIFESTO.ParamByName('data_final').AsDateTime   := (getDate - 1);
    end ;

    DMAgendarEnvio.fdqryLISTA_MANIFESTO.Open;
    try
      DMAgendarEnvio.fdqryLISTA_MANIFESTO.First;
      while not(DMAgendarEnvio.fdqryLISTA_MANIFESTO.EOF) do
      begin
        if (not (DirectoryExists(pDir))) then
          CreateDir(pDir);
        DMAgendarEnvio.fdqryLISTA_MANIFESTOMEM_XML.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_MANIFESTOMEM_CHAVE_ACESSO.AsString + '-mdfe.xml');
        if (DMAgendarEnvio.fdqryLISTA_MANIFESTOMAN_STATUS.AsString = 'C') and (DMAgendarEnvio.fdqryLISTA_MANIFESTOMEM_XML_CANC.AsString <> EmptyStr) then
          DMAgendarEnvio.fdqryLISTA_MANIFESTOMEM_XML_CANC.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_MANIFESTOMEM_CHAVE_ACESSO.AsString + '-Canc.xml');
        DMAgendarEnvio.fdqryLISTA_MANIFESTO.Next;
      end;
    finally
      DMAgendarEnvio.fdqryLISTA_MANIFESTO.Close;
    end;
  end;


  procedure SalvarXMLNFSe(pAcao, pDir: string);
  begin
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.Close;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('nfse_empresa').AsInteger  := vEmpresa.EmpId;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('ns_status').AsString      := pAcao;
    If DiaAnterior <> 'S' then
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
    end
    else
    begin
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('data_inicial').AsDateTime := (getDate - 1);
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.ParamByName('data_final').AsDateTime   := (getDate - 1);
    end;
    DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.Open;

    try
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.First;
      while not(DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.EOF) do
      begin
        if (not (DirectoryExists(pDir))) then
          CreateDir(pDir);
        DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICONFSE_XML.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICONS_NUMERO.AsString + '-nfse.xml');
        if (DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C') and (DMAgendarEnvio.fdqryLISTA_NOTA_FISCALNFE_XML_CANC.AsString <> EmptyStr) then
          DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICONFSE_XML_CANC.SaveToFile(pDir + '\' + DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICONS_NUMERO.AsString + '-Canc.xml');
        DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.Next;
      end;
    finally
      DMAgendarEnvio.fdqryLISTA_NOTA_FISCAL_SERVICO.Close;
    end;
  end;

begin
  if pEmpresa = 0 then
     vEmpresa := UClassEmpresa.RetornarDadosEmpresa(TGlobal.GetInstance.EmpId)
  else
     vEmpresa := UClassEmpresa.RetornarDadosEmpresa(pEmpresa);

  DecodeDate(getDate, vAno, vMes, vDia);
  // Subtrair dia atual da data para pegar o Mês anterior
  DecodeDate((getDate - vDia - 1), vAno, vMes, vDiaTemp);

  // Gerar e Salvar PDF
  // se tiver com a pasta selecionada salvar nela

  vDir := ExtractFilePath(Application.ExeName) + 'XML Temp - ' + vEmpresa.EmpCPFCNPJ;
  if (not (DirectoryExists(vDir))) then
    CreateDir(vDir);
  vDir := vDir + '\' + FormatFloat('0000', vAno) + '-' + FormatFloat('00', vMes);
  if (not (DirectoryExists(vDir))) then
    CreateDir(vDir);

  vDirNFe := vDir + '\NF-e';
  if (not (DirectoryExists(vDirNFe))) then
    CreateDir(vDirNFe);

  vDirT := vDirNFe + '\Transmitidos';

  SalvarXML('T', vDirT, 55);

  vDirCanc := vDirNFe + '\Cancelados';
  SalvarXML('C', vDirCanc, 55);

  vDirDen := vDirNFe + '\Denegados';
  SalvarXML('D', vDirDen, 55);

  vDirInu := vDirNFe + '\Inutilizados';
  SalvaXMLInutilizadas(vDirInu, 55);


  vDirNFCe := vDir + '\NFC-e';
  if (not (DirectoryExists(vDirNFCe))) then
    CreateDir(vDirNFCe);

  vDirT := vDirNFCe + '\Transmitidos';
  SalvarXML('T', vDirT, 65);

  vDirCanc := vDirNFCe + '\Cancelados';
  SalvarXML('C', vDirCanc, 65);

  vDirDen := vDirNFCe + '\Denegados';
  SalvarXML('D', vDirDen, 65);

  vDirInu := vDirNFCe + '\Inutilizados';
  SalvaXMLInutilizadas(vDirInu, 65);

  vDirCFeSAT := vDir + '\CF-e-SAT';
  if (not (DirectoryExists(vDirCFeSAT))) then
    CreateDir(vDirCFeSAT);

  vDirT := vDirCFeSAT + '\Transmitidos';
  SalvarXML('T', vDirT, 59);

  vDirCanc := vDirCFeSAT + '\Cancelados';
  SalvarXML('C', vDirCanc, 59);

  vDirEnt := vDir + '\Docs Recebidos';
  SalvarXMLRec(vDirEnt);

  vDirCTe := vDir + '\CT-e';
  if (not (DirectoryExists(vDirCTe))) then
    CreateDir(vDirCTe);

  vDirT := vDirCTe + '\Transmitidos';
  SalvarXMLCTe('T', vDirT);

  vDirCanc := vDirCTe + '\Cancelados';
  SalvarXMLCTe('C', vDirCanc);

  vDirDen := vDirCTe + '\Denegados';
  SalvarXMLCTe('D', vDirDen);

  vDirInu := vDirCTe + '\Inutilizados';
  SalvaXMLCteInutilizadas(vDirInu);

  vDirMDFe := vDir + '\MDF-e';
  if (not (DirectoryExists(vDirMDFe))) then
    CreateDir(vDirMDFe);

  vDirT := vDirMDFe + '\Transmitidos';
  SalvarXMLMDFe('T', vDirT);

  vDirCanc := vDirMDFe + '\Cancelados';
  SalvarXMLMDFe('C', vDirCanc);

  vDirDen := vDirMDFe + '\Denegados';
  SalvarXMLMDFe('D', vDirDen);

  vDirInu := vDirMDFe + '\Inutilizados';
  SalvarXMLMDFe('I', vDirInu);

  vDirNFSe := vDir + '\NFS-e';
  if (not (DirectoryExists(vDirNFSe))) then
    CreateDir(vDirNFSe);

  vDirT := vDirNFSe + '\Transmitidos';
  SalvarXMLNFSe('T', vDirT);

  vDirCanc := vDirNFSe + '\Cancelados';
  SalvarXMLNFSe('C', vDirCanc);

   // Cria uma instância da classe TZipFile
  ZipFile := TZipFile.Create;
  try
    // Indica o diretório e nome do arquivo Zip que será criado
    //se tiver preenchido na configuracao salvar nessa pasta
    if DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString <> '' then
    begin
      if (not (DirectoryExists(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString))) then
        CreateDir(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString);

      if FileExists(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString   + '\XML' + TGlobal.GetInstance.EmpCnpj +'-'+  FormatFloat('0000', vAno) + '-' + FormatFloat('00', vMes) +'.zip') then
        DeleteFile(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString  + '\XML ' + TGlobal.GetInstance.EmpCnpj +'-'+  FormatFloat('0000', vAno) + '-' + FormatFloat('00', vMes) +'.zip');

      vDirZip := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString  + '\XML'+ TGlobal.GetInstance.EmpCnpj +'-'+  FormatFloat('0000', vAno) + '-' + FormatFloat('00', vMes) +'.zip';
    end
    else
      vDirZip := ExtractFilePath(Application.ExeName) + 'XML Temp - ' + TGlobal.GetInstance.EmpCnpj + '\XML ' + FormatFloat('0000', vAno) + '-' + FormatFloat('00', vMes) +'.zip';
    // Compacta os arquivos
    ZipFile.ZipDirectoryContents(vDirZip, vDir);

  finally
    // Libera o objeto da memória
    ZipFile.Free;
  end;
  Result := vDirZip;
end;

function CompactarArquivo(pArquivo:String): String;
var ZipFile: TZipFile;
begin
  ZipFile := TZipFile.Create;
  try
    // Indica o diretório e nome do arquivo Zip que será criado
    //se tiver preenchido na configuracao salvar nessa pasta
    if fileExists(GetCurrentDir + '\' +  ExtractName(pArquivo) + '.zip') then
       DeleteFile(GetCurrentDir + '\' +  ExtractName(pArquivo) + '.zip');
    ZipFile.Open(GetCurrentDir + '\' +  ExtractName(pArquivo) + '.zip', zmWrite);
       // Compacta os arquivos
    ZipFile.Add(pArquivo);
  finally
    // Libera o objeto da memória
    ZipFile.Free;
  end;
  Result := GetCurrentDir + '\' + ExtractName(pArquivo) + '.zip';
end;

Function ExtractName(const Filename: String): String;
{Retorna o nome do Arquivo sem extensão}
var
aExt : String;
aPos : Integer;
begin
aExt := ExtractFileExt(Filename);
Result := ExtractFileName(Filename);
if aExt <> '' then
   begin
   aPos := Pos(aExt,Result);
   if aPos > 0 then
      begin
      Delete(Result,aPos,Length(aExt));
      end;
   end;
end;


function RetornarSintegra(var pEmpresa: Integer): String;
var
  vAno, vMes, vDia, vDiaTemp: Word;
  Query: TFDQuery;
  vAnoMes: String;
begin
  DecodeDate(getDate, vAno, vMes, vDia);
  // Subtrair dia atual da data para pegar o Mês anterior
  DecodeDate((getDate - vDia - 1), vAno, vMes, vDiaTemp);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  first 1                                                              ');
    Query.SQL.Add('     tb_sintegra.sin_caminho_arquivo                                          ');
    Query.SQL.Add(' from tb_sintegra                                                             ');
    Query.SQL.Add(' where                                                                        ');
    Query.SQL.Add('       (tb_sintegra.sin_empresa = :empresa)                                   ');
    Query.SQL.Add('    and                                                                       ');
    Query.SQL.Add('       (tb_sintegra.sin_dt_inicio = :dt_inicio)                               ');
    Query.SQL.Add('       order by tb_sintegra.sin_dt_inicio desc                               ');


    if pEmpresa = 0 then
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId
    else
    Query.ParamByName('empresa').AsInteger := pEmpresa;


    Query.ParamByName('dt_inicio').AsDate := StartOfTheMonth((getDate - vDia - 1));

    vAnoMes := FormatDateTime('YYYYMM', Query.ParamByName('dt_inicio').AsDateTime);

    Query.Open;
    Result := vAnoMes + '\' + Query.FieldByName('sin_caminho_arquivo').AsString;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarSpedFiscal(var pEmpresa: Integer): String;
var
  vAno, vMes, vDia, vDiaTemp: Word;
  Query: TFDQuery;
begin
  DecodeDate(getDate, vAno, vMes, vDia);
  // Subtrair dia atual da data para pegar o Mês anterior
  DecodeDate((getDate - vDia - 1), vAno, vMes, vDiaTemp);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  first 1                                                              ');
    Query.SQL.Add('     tb_sped_fiscal.spf_caminho_arquivo                                          ');
    Query.SQL.Add(' from tb_sped_fiscal                                                             ');
    Query.SQL.Add(' where                                                                        ');
    Query.SQL.Add('       (tb_sped_fiscal.spf_empresa = :empresa)                                   ');
    Query.SQL.Add('    and                                                                       ');
    Query.SQL.Add('       (tb_sped_fiscal.spf_dt_inicio = :dt_inicio)                               ');
    Query.SQL.Add('       order by tb_sped_fiscal.spf_dt_inicio desc                               ');

    if pEmpresa = 0  then
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId
    else
    Query.ParamByName('empresa').AsInteger := pEmpresa;

    Query.ParamByName('dt_inicio').AsDate := StartOfTheMonth((getDate - vDia - 1));

    Query.Open;
    Result := Query.FieldByName('spf_caminho_arquivo').AsString;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarSpedPisCofins(var pEmpresa: Integer): String;
var
  vAno, vMes, vDia, vDiaTemp: Word;
  Query: TFDQuery;
begin
  DecodeDate(getDate, vAno, vMes, vDia);
  // Subtrair dia atual da data para pegar o Mês anterior
  DecodeDate((getDate - vDia - 1), vAno, vMes, vDiaTemp);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  first 1                                         ');
    Query.SQL.Add('     tb_sped_pis_cofins.sppc_caminho_arquivo             ');
    Query.SQL.Add(' from tb_sped_pis_cofins                                 ');
    Query.SQL.Add(' where                                                   ');
    Query.SQL.Add('       (tb_sped_pis_cofins.sppc_empresa = :empresa)      ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_sped_pis_cofins.sppc_dt_inicio = :dt_inicio)  ');
    Query.SQL.Add('       order by tb_sped_pis_cofins.sppc_dt_inicio desc   ');


    if pEmpresa = 0  then
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId
    else
    Query.ParamByName('empresa').AsInteger := pEmpresa;

    Query.ParamByName('dt_inicio').AsDate := StartOfTheMonth((getDate - vDia - 1));

    Query.Open;
    Result := Query.FieldByName('sppc_caminho_arquivo').AsString;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function EnviarEmail(var pEmpresa:Integer): Boolean;
var
  vDestinatarios, vDestinatariosWA, vAnexos, vRelatorios: TStringList;
  vSintegra, vSped, vSpedPisCofins, vXMLs: String;
  i, j: Integer;
begin
  Result := False;

  vDestinatarios := TStringList.Create;
  vDestinatariosWA := TStringList.Create;

  ConstruiSplash('Gerando Relatórios', 'V');

  try
    vAnexos := UClassAgendarEnvio.RetornarRelatoriosAnexo;
    vRelatorios := UClassAgendarEnvio.RetornarRelatorios;
  finally
    DestruirSplash();
  end;

  // se estiver destinatarios marcado para enviar os relatorios pelo whatsapp enviar
  if DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_DESTINATARIOS_WHATSAPP.asstring <> '' then
  begin
    try
      ConstruiSplash('Enviando Relatórios por WhatsAppp', 'V');
      vDestinatariosWA.Assign(TBlobField(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_DESTINATARIOS_WHATSAPP));
      for i:=0 to vAnexos.Count-1 do
        begin
            for j:=0 to vDestinatariosWA.Count-1 do
            begin
                EnviarArquivoWhats(vDestinatariosWA[j], DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ASSUNTO.asstring + '-' + DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_MENSAGEM.asstring,  TGlobal.getInstance.EmpcWhatsUpPasta + '\' + ExtractFileName(vAnexos[i]));
            end;
        end;
    finally
      DestruirSplash();
    end;
  end;

  // se for Diario e Estiver Marcado para Exportar XMLS do mes anterior eu salvo os
  // do dia anterior
  if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'D')
     and (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_XML_MES_ANTERIOR.AsString = 'S')
     and (trim(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString) <> '') then
    begin
      ConstruiSplash('Gerando XML''s do dia anterior', 'V');
      try
        if pEmpresa = 0 then
        pEmpresa := TGlobal.GetInstance.EmpId;
        vXMLs :=  UClassAgendarEnvio.RetornarZipXMLsMesAnterios(pEmpresa, 'S');
      finally
        DestruirSplash();
      end;
    end;


  // Se for mensal e estiver marcado para enviar XML
  if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'M') then
  begin
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_XML_MES_ANTERIOR.AsString = 'S') then
    begin
      ConstruiSplash('Anexando XML''s', 'V');
      try
        if pEmpresa = 0 then
        pEmpresa := TGlobal.GetInstance.EmpId;
        vXMLs :=  UClassAgendarEnvio.RetornarZipXMLsMesAnterios(pEmpresa);
        if trim(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString) = '' then
         vAnexos.Add(vXMLs);
      finally
        DestruirSplash();
      end;
    end;
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SINTEGRA.AsString = 'S') then
    begin
      ConstruiSplash('Anexando Sintegra''s', 'V');
      try
        vSintegra := UClassAgendarEnvio.RetornarSintegra(pEmpresa);
        if FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'Sintegra\' + vSintegra) then
        begin
          vSintegra := CompactarArquivo(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'Sintegra\' + vSintegra);
          vAnexos.Add(vSintegra);
        end;
      finally
        DestruirSplash();
      end;
    end;
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SPED.AsString = 'S') then
    begin
      ConstruiSplash('Anexando Sped Fiscal''s', 'V');
      try
        vSped := UClassAgendarEnvio.RetornarSpedFiscal(pEmpresa);
        if FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + vSped) then
        begin
          vSped := CompactarArquivo(TGlobal.GetInstance.EmpCaminhoDocFiscais + vSped);
          vAnexos.Add(vSped);
        end;
      finally
        DestruirSplash();
      end;
    end;
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SPED_PISCOFINS.AsString = 'S') then
    begin
      ConstruiSplash('Anexando Sped Pis Cofins''s', 'V');
      try
        vSpedPisCofins := UClassAgendarEnvio.RetornarSpedPisCofins(pEmpresa);
        if FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + vSpedPisCofins) then
        begin
          vSpedPisCofins := CompactarArquivo(TGlobal.GetInstance.EmpCaminhoDocFiscais + vSpedPisCofins);
          vAnexos.Add(vSpedPisCofins);
        end;
      finally
        DestruirSplash();
      end;
    end;

  end;

  try
    vDestinatarios.Assign(TBlobField(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_DESTINATARIOS));

    if (trim(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString) = '') then
    begin
        // Enviar Email
        ConstruiSplash('Enviando E-mail', 'V');
        try
          Result :=  TGlobal.GetInstance.EnviarEmail(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ASSUNTO.AsString,
                                                     DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_MENSAGEM.AsString,
                                                     vAnexos, vDestinatarios, DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_USUARIO.AsInteger, pEmpresa);

          UClassAgendarEnvio.IncluirEnvio(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsInteger, vDestinatarios, vRelatorios, pEmpresa);
        finally
          DestruirSplash();
        end;
    end
    else
    begin
      Result := true;
      UClassAgendarEnvio.IncluirEnvio(DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsInteger, vDestinatarios, vRelatorios, pEmpresa);
    end;

  finally
    FreeAndNil(vRelatorios);
    FreeAndNil(vAnexos);
    FreeAndNil(vDestinatarios);
  end;
end;

procedure AbrirListaEnvios(pAgendar: Integer);
begin
  DMAgendarEnvio.fdqryLISTA_ENVIO_RELATORIO.Close;
  DMAgendarEnvio.fdqryLISTA_ENVIO_RELATORIO.ParamByName('env_agendar_envio').AsInteger := pAgendar;
  DMAgendarEnvio.fdqryLISTA_ENVIO_RELATORIO.Open;
end;

procedure IncluirEnvio(pAgendar: Integer; pDestinatarios, pRelatorios: TStringList; pEmpresa:Integer = 0);
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_ENVIO_RELATORIO (ENV_ID,             ');
    Query.SQL.Add('                                 ENV_AGENDAR_ENVIO,  ');
    Query.SQL.Add('                                 ENV_EMPRESA,        ');
    Query.SQL.Add('                                 ENV_DT_LANCAMENTO,  ');
    Query.SQL.Add('                                 ENV_USUARIO,        ');
    Query.SQL.Add('                                 ENV_DESTINATARIOS,  ');
    Query.SQL.Add('                                 ENV_RELATORIOS)     ');
    Query.SQL.Add('                        values (:ENV_ID,             ');
    Query.SQL.Add('                                :ENV_AGENDAR_ENVIO,  ');
    Query.SQL.Add('                                :ENV_EMPRESA,        ');
    Query.SQL.Add('                                :ENV_DT_LANCAMENTO,  ');
    Query.SQL.Add('                                :ENV_USUARIO,        ');
    Query.SQL.Add('                                :ENV_DESTINATARIOS,  ');
    Query.SQL.Add('                                :ENV_RELATORIOS)     ');

    Query.ParamByName('ENV_ID').AsInteger             := Tglobal.GetInstance.proximoID('TB_ENVIO_RELATORIO', False);
    Query.ParamByName('ENV_AGENDAR_ENVIO').AsInteger  := pAgendar;
    if pEmpresa = 0 then
    Query.ParamByName('ENV_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId
    else
    Query.ParamByName('ENV_EMPRESA').AsInteger        := pEmpresa;

    Query.ParamByName('ENV_DT_LANCAMENTO').AsDateTime := getNow;
    Query.ParamByName('ENV_USUARIO').AsInteger        := TGlobal.GetInstance.UsuId;
    Query.ParamByName('ENV_DESTINATARIOS').AsString   := pDestinatarios.Text;
    Query.ParamByName('ENV_RELATORIOS').AsString      := pRelatorios.Text;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarEnvioPendenteMensal(var mensagem: string; pEmpresa: Integer = 0): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                                             ');
    Query.SQL.Add('     coalesce(tb_agendar_envio.agd_id, 0) as id,                                                                    ');
    Query.SQL.Add('     tb_agendar_envio.agd_descricao,                                                                                ');
    Query.SQL.Add('     tb_agendar_envio.agd_dia                                                                                       ');
    Query.SQL.Add(' from tb_agendar_envio                                                                                              ');
    Query.SQL.Add('   where                                                                                                            ');
    Query.SQL.Add('   (tb_agendar_envio.agd_status = ''A'')                                                                            ');
    Query.SQL.Add('   and                                                                                                              ');
    Query.SQL.Add('   (tb_agendar_envio.agd_tipo_envio = ''M'')                                                                        ');
    Query.SQL.Add('   and                                                                                                              ');
    Query.SQL.Add('   ((extract(day from current_date)) >= tb_agendar_envio.agd_dia)                                                   ');
    Query.SQL.Add('   and                                                                                                              ');
    Query.SQL.Add('   not exists (select                                                                                               ');
    Query.SQL.Add('                     tb_envio_relatorio.env_id                                                                      ');
    Query.SQL.Add('                 from tb_envio_relatorio                                                                            ');
    Query.SQL.Add('                 where                                                                                              ');
    Query.SQL.Add('                   (tb_envio_relatorio.env_empresa = :empresa)                                                      ');
    Query.SQL.Add('                   and                                                                                              ');
    Query.SQL.Add('                   (tb_envio_relatorio.env_agendar_envio = tb_agendar_envio.agd_id)                                 ');
    Query.SQL.Add('                   and                                                                                              ');
    Query.SQL.Add('                   ((extract(year from current_date)) = (extract(year from tb_envio_relatorio.env_dt_lancamento)))  ');
    Query.SQL.Add('                   and                                                                                              ');
    Query.SQL.Add('                   ((extract(month from current_date)) = (extract(month from tb_envio_relatorio.env_dt_lancamento))) ');
    Query.SQL.Add('                   and                                                                                              ');
    Query.SQL.Add('                   ((extract(day from tb_envio_relatorio.env_dt_lancamento)) >= tb_agendar_envio.agd_dia)           ');
    Query.SQL.Add('               )                                                                                                    ');

    if pEmpresa = 0  then
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('empresa').AsInteger := pEmpresa;

    Query.Open;
    if (Query.FieldByName('id').AsInteger > 0) then
    begin
      mensagem := 'Envio de Relatórios mensal pendente:' + sLineBreak +
                  'Agendamento: ' + Query.FieldByName('id').AsString + ' - ' + Query.FieldByName('agd_descricao').AsString;
    end;

    Result := Query.FieldByName('id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarEnvioPendenteSemanal(var mensagem: string; pEmpresa: Integer = 0): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('   select                                                                                                                                                                                ');
    Query.SQL.Add('     coalesce(tb_agendar_envio.agd_id, 0) as id,                                                                                                                                         ');
    Query.SQL.Add('     tb_agendar_envio.agd_descricao                                                                                                                                                      ');
    Query.SQL.Add('   from tb_agendar_envio                                                                                                                                                                 ');
    Query.SQL.Add('   where                                                                                                                                                                                 ');
    Query.SQL.Add('   (tb_agendar_envio.agd_status = ''A'')                                                                                                                                                   ');
    Query.SQL.Add('   and                                                                                                                                                                                   ');
    Query.SQL.Add('   (tb_agendar_envio.agd_tipo_envio = ''S'')                                                                                                                                               ');
    Query.SQL.Add('   and                                                                                                                                                                                   ');
    Query.SQL.Add('      not exists (select                                                                                                                                                                 ');
    Query.SQL.Add('                   tb_envio_relatorio.env_id                                                                                                                                             ');
    Query.SQL.Add('               from tb_envio_relatorio                                                                                                                                                   ');
    Query.SQL.Add('               where                                                                                                                                                                     ');
    Query.SQL.Add('                 (tb_envio_relatorio.env_empresa = :empresa)                                                                                                                             ');
    Query.SQL.Add('                 and                                                                                                                                                                     ');
    Query.SQL.Add('                 (tb_envio_relatorio.env_agendar_envio = tb_agendar_envio.agd_id)                                                                                                        ');
    Query.SQL.Add('                 and                                                                                                                                                                     ');
    Query.SQL.Add('                 ((cast(tb_envio_relatorio.env_dt_lancamento as date)) between (current_date - (case when (extract(weekday from current_date) + 1) >= tb_agendar_envio.agd_dia then      ');
    Query.SQL.Add('                                                                                   ((extract(weekday from current_date) + 1) - tb_agendar_envio.agd_id)                                  ');
    Query.SQL.Add('                                                                                 else                                                                                                    ');
    Query.SQL.Add('                                                                                  (7 - tb_agendar_envio.agd_dia) + (extract(weekday from current_date) + 1)                              ');
    Query.SQL.Add('                                                                                 end)) and current_date)                                                                                  ');
    Query.SQL.Add('             )                                                                                                                                                                           ');

    if pEmpresa = 0 then
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('empresa').AsInteger := pEmpresa;

    Query.Open;
    if (Query.FieldByName('id').AsInteger > 0) then
    begin
      mensagem := 'Envio de Relatórios semanal pendente:' + sLineBreak +
                  'Agendamento: ' + Query.FieldByName('id').AsString + ' - ' + Query.FieldByName('agd_descricao').AsString;
    end;

    Result := Query.FieldByName('id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarEnvioPendenteDiario(var mensagem: string; pEmpresa:Integer = 0): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                                     ');
    Query.SQL.Add('     coalesce(tb_agendar_envio.agd_id, 0) as id,                                                            ');
    Query.SQL.Add('     tb_agendar_envio.agd_descricao,                                                                        ');
    Query.SQL.Add('     tb_agendar_envio.agd_hora                                                                              ');
    Query.SQL.Add('   from tb_agendar_envio                                                                                    ');
    Query.SQL.Add('   where                                                                                                    ');
    Query.SQL.Add('   (tb_agendar_envio.agd_status = ''A'')                                                                    ');
    Query.SQL.Add('   and                                                                                                      ');
    Query.SQL.Add('   (tb_agendar_envio.agd_tipo_envio = ''D'')                                                                ');
    Query.SQL.Add('   and                                                                                                      ');
    Query.SQL.Add('   (current_time >= tb_agendar_envio.agd_hora)                                                              ');
    Query.SQL.Add('   and                                                                                                      ');
    Query.SQL.Add('   not exists (select                                                                                       ');
    Query.SQL.Add('                     tb_envio_relatorio.env_id                                                              ');
    Query.SQL.Add('                 from tb_envio_relatorio                                                                    ');
    Query.SQL.Add('                 where                                                                                      ');
    Query.SQL.Add('                   (tb_envio_relatorio.env_empresa = :empresa)                                              ');
    Query.SQL.Add('                   and                                                                                      ');
    Query.SQL.Add('                   (tb_envio_relatorio.env_agendar_envio = tb_agendar_envio.agd_id)                         ');
    Query.SQL.Add('                   and                                                                                      ');
    Query.SQL.Add('                   ((cast(tb_envio_relatorio.env_dt_lancamento as Date)) = current_date)                    ');
    Query.SQL.Add('                   and                                                                                      ');
    Query.SQL.Add('                   ((cast(tb_envio_relatorio.env_dt_lancamento as time)) >= tb_agendar_envio.agd_hora)      ');
    Query.SQL.Add('               )                                                                                            ');

    if pEmpresa = 0 then
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('empresa').AsInteger := pEmpresa;

    Query.Open;
    if (Query.FieldByName('id').AsInteger > 0) then
    begin
      mensagem := 'Envio de Relatórios diário pendente:' + sLineBreak +
                  'Agendamento: ' + Query.FieldByName('id').AsString + ' - ' + Query.FieldByName('agd_descricao').AsString;
    end;

    Result := Query.FieldByName('id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarEnvioPendenteAnual(var mensagem: string; pEmpresa: Integer = 0): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                                                ');
    Query.SQL.Add('     coalesce(tb_agendar_envio.agd_id, 0) as id,                                                                       ');
    Query.SQL.Add('     tb_agendar_envio.agd_descricao,                                                                                   ');
    Query.SQL.Add('     tb_agendar_envio.agd_dia                                                                                          ');
    Query.SQL.Add(' from tb_agendar_envio                                                                                                 ');
    Query.SQL.Add('   where                                                                                                               ');
    Query.SQL.Add('   (tb_agendar_envio.agd_status = ''A'')                                                                               ');
    Query.SQL.Add('   and                                                                                                                 ');
    Query.SQL.Add('   (tb_agendar_envio.agd_tipo_envio = ''A'')                                                                           ');
    Query.SQL.Add('   and                                                                                                                 ');
    Query.SQL.Add('   ((extract(day from current_date)) >= tb_agendar_envio.agd_dia)                                                      ');
    Query.SQL.Add('   and                                                                                                                 ');
    Query.SQL.Add('   ((extract(month from current_date)) >= tb_agendar_envio.agd_mes)                                                    ');
    Query.SQL.Add('   and                                                                                                                 ');
    Query.SQL.Add('   not exists (select                                                                                                  ');
    Query.SQL.Add('                     tb_envio_relatorio.env_id                                                                         ');
    Query.SQL.Add('                 from tb_envio_relatorio                                                                               ');
    Query.SQL.Add('                 where                                                                                                 ');
    Query.SQL.Add('                   (tb_envio_relatorio.env_empresa = :empresa)                                                         ');
    Query.SQL.Add('                   and                                                                                                 ');
    Query.SQL.Add('                   (tb_envio_relatorio.env_agendar_envio = tb_agendar_envio.agd_id)                                    ');
    Query.SQL.Add('                   and                                                                                                 ');
    Query.SQL.Add('                   ((extract(year from current_date)) = (extract(year from tb_envio_relatorio.env_dt_lancamento)))     ');
    Query.SQL.Add('                   and                                                                                                 ');
    Query.SQL.Add('                   ((extract(month from tb_envio_relatorio.env_dt_lancamento)) >= tb_agendar_envio.agd_mes)            ');
    Query.SQL.Add('                   and                                                                                                 ');
    Query.SQL.Add('                   ((extract(day from tb_envio_relatorio.env_dt_lancamento)) >= tb_agendar_envio.agd_dia)              ');
    Query.SQL.Add('               )                                                                                                       ');

    if pEmpresa = 0 then
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('empresa').AsInteger := pEmpresa;

    Query.Open;
    if (Query.FieldByName('id').AsInteger > 0) then
    begin
      mensagem := 'Envio de Relatórios anual pendente:' + sLineBreak +
                  'Agendamento: ' + Query.FieldByName('id').AsString + ' - ' + Query.FieldByName('agd_descricao').AsString;
    end;

    Result := Query.FieldByName('id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure EnviarArquivoWhats(pTelefone, pMsg, Arquivo: String);
var
  Funcoes: TFuncoesClient;
  vRetorno: String;
  vHint: THintWindow;
begin
  if TGlobal.GetInstance.EmpcWhatsUPTipo = 'N' then
    TWppManager.Request(hmPost, wrPDF, wpAceito, pTelefone, pMsg, Arquivo)
  else
  begin
    DMBase.conWhatsUp.Host := TGlobal.GetInstance.EmpcWhatsUpIp;
    DMBase.conWhatsUp.Port := StrToIntDef(TGlobal.GetInstance.EmpcWhatsUpPorta, 0);

    Funcoes := TFuncoesClient.Create(DMBase.conWhatsUp, False);
    try
      try
         vRetorno := Funcoes.waArquivo(pMsg, pTelefone, TGlobal.GetInstance.EmpId, Arquivo, '');
        if (vRetorno <> '0') then
        begin
          MessageDlg(vRetorno, mtWarning, [mbOK], 0);
        end
        else
        begin
          //Funcoes.waMensagem(pMsg, pTelefone, TGlobal.GetInstance.EmpId);
          vHint := TGlobal.GetInstance.MensagemAviso('WhatsApp com relatório enviado com sucesso!', 1000);
          try
          finally
            FreeAndNil(vHint);
          end;
        end;
      except
        on E: Exception do
        begin
          MessageDlg('Erro ao enviar mensagem Whatsapp. ' + sLineBreak + 'Verifique se WhatsUP foi iniciado.' + sLineBreak + 'Verifique se o celular ' +
            TGlobal.GetInstance.FormataTelefone(pTelefone) + ' está correto,', mtWarning, [mbOK], 0);
        end;
      end
    finally
      FreeAndNil(Funcoes);
    end;
  end;
end;

function VerificaSeTemNFePendentes(): boolean;
var
  Query: TFDQuery;
  vMes, vAno, vDia, vDiaTemp: Word;
begin

  DecodeDate(getDate, vAno, vMes, vDia);
  // Subtrair dia atual da data para pegar o Mês anterior
  DecodeDate((getDate - vDia - 1), vAno, vMes, vDiaTemp);

  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgendarEnvio.fdtrnsAgendarEnvio;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select count(*) as vQtdePendente                                                    ');
    Query.SQL.Add(' from tb_nota_fiscal                                                                 ');
    Query.SQL.Add(' where                                                                               ');
    Query.SQL.Add('    (tb_nota_fiscal.nf_empresa = :nf_empresa )                                       ');
    Query.SQL.Add(' and                                                                                 ');
    Query.SQL.Add('    (coalesce(tb_nota_fiscal.nf_emitir_receber, ''E'')  = ''E'')                     ');
    Query.SQL.Add(' and                                                                                 ');
    Query.SQL.Add('    ((tb_nota_fiscal.nf_status in (''A'', ''S'', ''E''))                             ');
    Query.SQL.Add('  or                                                                                 ');
    Query.SQL.Add('    ((tb_nota_fiscal.nf_status = ''T'')                                              ');
    Query.SQL.Add(' and                                                                                 ');
    Query.SQL.Add('    (tb_nota_fiscal.nf_substituida = ''S'')))                                        ');
    Query.SQL.Add(' and                                                                                 ');
    Query.SQL.Add('    (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)             ');
    Query.SQL.Add(' and                                                                                 ');
    Query.SQL.Add('    ((tb_nota_fiscal.nf_modelo = ''55'') or (tb_nota_fiscal.nf_modelo = ''65''))     ');
    Query.ParamByName('nf_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data_inicial').AsDateTime := StartOfTheMonth((getDate - vDia - 1));
    Query.ParamByName('data_final').AsDateTime   := EndOfTheMonth((getDate - vDia - 1));
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := (Query.FieldByName('vQtdePendente').AsInteger > 0);

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;


end.
