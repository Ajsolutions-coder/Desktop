unit UClassCotacaoConf;

interface

uses UClassGlobal, UDMBase, SysUtils, Classes, StrUtils, db, FireDAC.Comp.Client, Controls, ComObj, Clipbrd, Graphics, System.Variants, Excel2000, cxGridDBTableView, Forms;

type
  TCotacaoConf= Class
  Protected
  Published
   class procedure IniciarCadastro();
   class procedure FinalizarCadastro(Botao: string);
   class procedure AbrirQuery();
   class function AbrirManutencao(): Boolean;
  End;
var
  QryAnteriorConf, QryNovoConf: TFDQuery;

implementation

{ TCotacaoConf }

uses UDMCotacao, UClassAuditoria, UManCotacaoConf;

class function TCotacaoConf.AbrirManutencao: Boolean;
begin
  Application.CreateForm(TFrmManCotacaoConf, FrmManCotacaoConf);
  try
    result := (FrmManCotacaoConf.ShowModal = mrok);
  finally
    FreeAndNil(FrmManCotacaoConf);
  end;
end;

class procedure TCotacaoConf.AbrirQuery();
begin
  DMCotacao.fdqryTB_COTACAO_CONF.Close;
  DMCotacao.fdqryTB_COTACAO_CONF.ParamByName('cotc_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryTB_COTACAO_CONF.Open;
end;

class procedure TCotacaoConf.FinalizarCadastro(Botao: string);
var
  vAcao: String;
begin
  if (Botao = 'CON') then
  begin
    if (DMCotacao.fdqryTB_COTACAO_CONF.State = dsInsert) then
      vAcao := 'I'
    else
      vAcao := 'A';
    // Gravar Auditoria
    QryNovoConf := DMCotacao.fdqryTB_COTACAO_CONF;
    UClassAuditoria.AuditarQuery('TB_COTACAO_CONF',
                                 'COTACAO CONFIG',
                                 DMCotacao.fdqryTB_COTACAO_CONFCOTC_EMPRESA.AsString,
                                 'CONFIGURACAO COTAÇÃO',
                                 vAcao, getNow, QryAnteriorConf, QryNovoConf,
                                 DMCotacao.fdtrnsCotacao, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMCotacao.fdqryTB_COTACAO_CONF.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO_CONF.Post;

    // Comitar e fechar Transação
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.Commit;
  end
  else if (Botao = 'CAN') then
  begin
    if (DMCotacao.fdqryTB_COTACAO_CONF.State in [dsEdit]) then
      DMCotacao.fdqryTB_COTACAO_CONF.Cancel;
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.Rollback;
  end;
  DMCotacao.fdqryTB_COTACAO_CONF.Close;
end;

class procedure TCotacaoConf.IniciarCadastro();
var
  vDiretorioCotacao, vDiretorioPropostas, vDiretorioPlanilhas: String;
begin
  if (DMCotacao.fdtrnsCotacao.Active = True) then
    DMCotacao.fdtrnsCotacao.Commit;
  DMCotacao.fdtrnsCotacao.StartTransaction;
  // Abrir Query Configuração
  Self.AbrirQuery;
  // Se não encontrar registro inclui um registro de configuração
  if (DMCotacao.fdqryTB_COTACAO_CONF.RecordCount = 0) then
  begin
    DMCotacao.fdqryTB_COTACAO_CONF.Insert;
    DMCotacao.fdqryTB_COTACAO_CONFCOTC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCotacao.fdqryTB_COTACAO_CONFCOTC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COTACAO_CONF');

    vDiretorioCotacao := ExtractFilePath(Application.ExeName) + 'Cotações';
    vDiretorioPlanilhas := vDiretorioCotacao + '\Planilhas';
    vDiretorioPropostas := vDiretorioCotacao + '\Propostas';

    if (not(DirectoryExists(vDiretorioCotacao))) then
      CreateDir(vDiretorioCotacao);

    if (not(DirectoryExists(vDiretorioPlanilhas))) then
      CreateDir(vDiretorioPlanilhas);

    if (not(DirectoryExists(vDiretorioPropostas))) then
      CreateDir(vDiretorioPropostas);

    DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PLANILHAS.AsString := vDiretorioPlanilhas;
    DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PROPOSTAS.AsString := vDiretorioPropostas;
    DMCotacao.fdqryTB_COTACAO_CONFCOTC_OPCAO_PADRAO.AsInteger := 0;
  end
  else // Se encontrar coloca em edição
  begin
    DMCotacao.fdqryTB_COTACAO_CONF.Edit;
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMCotacao.fdtrnsCotacao;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMCotacao.fdqryTB_COTACAO_CONF.SQL.Text;
    QryAnteriorConf.ParamByName('cotc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

end.
