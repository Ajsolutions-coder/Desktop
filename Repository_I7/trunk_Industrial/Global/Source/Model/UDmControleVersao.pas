unit UDmControleVersao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.UI.Intf, FireDAC.Stan.Async, Forms,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Stan.Intf, Dialogs,
  FireDAC.Comp.Script, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.DApt, Data.DB, FireDAC.Comp.Client, FireDAC.Comp.DataSet,
  System.Actions, Vcl.ActnList, FireDAC.VCLUI.Script, FireDAC.Comp.UI,
  FireDAC.ConsoleUI.Script;

type
  TDMControleVersao = class(TDataModule)
    fdqryLISTA_CONTROLE_VERSAO: TFDQuery;
    fdtrnsControleVersao: TFDTransaction;
    fdqryLISTA_CONTROLE_VERSAOCTR_VERSAO: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_STATUS: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_SCRIPT: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CONTROLE_VERSAOCTR_DT_ATUALIZACAO: TSQLTimeStampField;
    dsLISTA_CONTROLE_VERSAO: TDataSource;
    fdscrptATUALIZAR: TFDScript;
    fdqryLISTA_CONTROLE_VERSAOCTR_ACAO: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_LOG: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_ERROS: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_ID: TIntegerField;
    actlstScripts: TActionList;
    FDGUIxScriptDialog1: TFDGUIxScriptDialog;
    actScript135: TAction;
    actScript136: TAction;
    dsConexoes: TDataSource;
    Conexoes: TFDQuery;
    qryExcluirSql: TFDQuery;
    fdqryLISTA_CONTROLE_VERSAOCTR_ID1: TIntegerField;
    fdqry: TStringField;
    fdqry1: TStringField;
    fdqry2: TBlobField;
    fdqry3: TSQLTimeStampField;
    fdqry4: TSQLTimeStampField;
    fdqry5: TStringField;
    fdqry6: TBlobField;
    fdqry7: TBlobField;
    actScript136a: TAction;
    actScript136b: TAction;
    actScript137: TAction;
    actScript137a: TAction;
    actScript137b: TAction;
    actScript137c: TAction;
    actScript138: TAction;
    actScript138b: TAction;
    actScript138c: TAction;
    actScript138d: TAction;
    actScript138e: TAction;
    actScript138f: TAction;
    actScript138g: TAction;
    actScript138h: TAction;
    actScript139: TAction;
    actScript139a: TAction;
    actScript139b: TAction;
    actScript139c: TAction;
    fdqryConexoesMONATTACHMENT_ID: TIntegerField;
    fdqryConexoesMONSERVER_PID: TIntegerField;
    fdqryConexoesMONSTATE: TSmallintField;
    fdqryConexoesMONATTACHMENT_NAME: TStringField;
    fdqryConexoesMONUSER: TStringField;
    fdqryConexoesMONROLE: TStringField;
    fdqryConexoesMONREMOTE_PROTOCOL: TStringField;
    fdqryConexoesMONREMOTE_ADDRESS: TStringField;
    fdqryConexoesMONREMOTE_PID: TIntegerField;
    fdqryConexoesMONCHARACTER_SET_ID: TSmallintField;
    fdqryConexoesMONTIMESTAMP: TSQLTimeStampField;
    fdqryConexoesMONGARBAGE_COLLECTION: TSmallintField;
    fdqryConexoesMONREMOTE_PROCESS: TStringField;
    fdqryConexoesMONSTAT_ID: TIntegerField;
    actScript139d: TAction;
    actScript140: TAction;
    actScript140a: TAction;
    actScript140b: TAction;
    actScript141: TAction;
    actScript141b: TAction;
    actScript141c: TAction;
    actScript142: TAction;
    actScript142a: TAction;
    actScript142b: TAction;
    actScript142d: TAction;
    actScript142e: TAction;
    actScript143: TAction;
    actScript144: TAction;
    actScript144a: TAction;
    actScript144b: TAction;
    actScript144c: TAction;
    actScript144d: TAction;
    actScript144e: TAction;
    actScript145: TAction;
    actScript145a: TAction;
    actScript145b: TAction;
    actScript145c: TAction;
    actScript145d: TAction;
    actScript145e: TAction;
    actScript145f: TAction;
    actScript145g: TAction;
    actScript146: TAction;
    actScript147: TAction;
    actScript147a: TAction;
    actScript147b: TAction;
    actScript147c: TAction;
    actScript147d: TAction;
    actScript149: TAction;
    actScript149a: TAction;
    actScript149b: TAction;
    actScript149c: TAction;
    actScript151: TAction;
    actScript151a: TAction;
    actScript152: TAction;
    actScript152a: TAction;
    actScript152b: TAction;
    actScript153: TAction;
    actScript154: TAction;
    actScript155: TAction;
    actScript155a: TAction;
    actScript155b: TAction;
    actScript156: TAction;
    actScript156a: TAction;
    actScript156b: TAction;
    actScript156c: TAction;
    actScript157: TAction;
    actScript157a: TAction;
    actScript157b: TAction;
    actScript157c: TAction;
    actScript158: TAction;
    actScript158a: TAction;
    actScript158b: TAction;
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure actScript135Execute(Sender: TObject);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actScript136Execute(Sender: TObject);
    procedure actScript136aExecute(Sender: TObject);
    procedure actScript136bExecute(Sender: TObject);
    procedure actScript137Execute(Sender: TObject);
    procedure actScript137aExecute(Sender: TObject);
    procedure actScript137bExecute(Sender: TObject);
    procedure actScript137cExecute(Sender: TObject);
    procedure actScript138Execute(Sender: TObject);
    procedure actScript138bExecute(Sender: TObject);
    procedure actScript138cExecute(Sender: TObject);
    procedure actScript138dExecute(Sender: TObject);
    procedure actScript138eExecute(Sender: TObject);
    procedure actScript138fExecute(Sender: TObject);
    procedure actScript138gExecute(Sender: TObject);
    procedure actScript138hExecute(Sender: TObject);
    procedure actScript139Execute(Sender: TObject);
    procedure actScript139aExecute(Sender: TObject);
    procedure actScript139bExecute(Sender: TObject);
    procedure actScript139cExecute(Sender: TObject);
    procedure actScript139dExecute(Sender: TObject);
    procedure actScript140Execute(Sender: TObject);
    procedure actScript140aExecute(Sender: TObject);
    procedure actScript140bExecute(Sender: TObject);
    procedure actScript141Execute(Sender: TObject);
    procedure actScript141bExecute(Sender: TObject);
    procedure actScript141cExecute(Sender: TObject);
    procedure actScript142Execute(Sender: TObject);
    procedure actScript142aExecute(Sender: TObject);
    procedure actScript142bExecute(Sender: TObject);
    procedure actScript142dExecute(Sender: TObject);
    procedure actScript142eExecute(Sender: TObject);
    procedure actScript143Execute(Sender: TObject);
    procedure actScript144Execute(Sender: TObject);
    procedure actScript144aExecute(Sender: TObject);
    procedure actScript144bExecute(Sender: TObject);
    procedure actScript144cExecute(Sender: TObject);
    procedure actScript144dExecute(Sender: TObject);
    procedure actScript144eExecute(Sender: TObject);
    procedure actScript145Execute(Sender: TObject);
    procedure actScript145aExecute(Sender: TObject);
    procedure actScript145bExecute(Sender: TObject);
    procedure actScript145cExecute(Sender: TObject);
    procedure actScript145dExecute(Sender: TObject);
    procedure actScript145eExecute(Sender: TObject);
    procedure actScript145fExecute(Sender: TObject);
    procedure actScript145gExecute(Sender: TObject);
    procedure actScript146Execute(Sender: TObject);
    procedure actScript147Execute(Sender: TObject);
    procedure actScript147aExecute(Sender: TObject);
    procedure actScript147bExecute(Sender: TObject);
    procedure actScript147cExecute(Sender: TObject);
    procedure actScript147dExecute(Sender: TObject);
    procedure actScript149Execute(Sender: TObject);
    procedure actScript149aExecute(Sender: TObject);
    procedure actScript149bExecute(Sender: TObject);
    procedure actScript149cExecute(Sender: TObject);
    procedure actScript151Execute(Sender: TObject);
    procedure actScript151aExecute(Sender: TObject);
    procedure actScript152Execute(Sender: TObject);
    procedure actScript152aExecute(Sender: TObject);
    procedure actScript152bExecute(Sender: TObject);
    procedure actScript153Execute(Sender: TObject);
    procedure actScript154Execute(Sender: TObject);
    procedure actScript155Execute(Sender: TObject);
    procedure actScript155aExecute(Sender: TObject);
    procedure actScript155bExecute(Sender: TObject);
    procedure actScript156Execute(Sender: TObject);
    procedure actScript156aExecute(Sender: TObject);
    procedure actScript156bExecute(Sender: TObject);
    procedure actScript156cExecute(Sender: TObject);
    procedure actScript157Execute(Sender: TObject);
    procedure actScript157aExecute(Sender: TObject);
    procedure actScript157bExecute(Sender: TObject);
    procedure actScript157cExecute(Sender: TObject);
    procedure actScript158Execute(Sender: TObject);
    procedure actScript158aExecute(Sender: TObject);
    procedure actScript158bExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vLog, vErro: TStringList;
  end;

var
  DMControleVersao: TDMControleVersao;


implementation

uses UDMBase, UControleVersao, UClassControleVersao;

{$R *.dfm}

procedure TDMControleVersao.actScript138bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' /****                           Altering tables                            ****/     ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' ALTER TABLE TB_PROD_GRUPO                                                            ');
    vSql.Add('   ADD PGRU_EXPORTAR_PEDIDO VARCHAR(1) /* COLLATE NONE - default */;                  ');
    vSql.Add(' DESCRIBE FIELD PGRU_EXPORTAR_PEDIDO TABLE TB_PROD_GRUPO                              ');
    vSql.Add(' ''SE MARCADO NÃO EXPORTA O GRUPO PARA EMPRESA DESEJADA NA RECEPÇAO'' ;               ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/     ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' CREATE TABLE TB_RECEPCAO_PEDIDO_CONF (                                               ');
    vSql.Add('     RPC_EMPRESA INTEGER,                                                             ');
    vSql.Add('     RPC_OUTRA_EMPRESA VARCHAR(1) /* COLLATE NONE - default */,                       ');
    vSql.Add('     RPC_EMPRESA_PADRAO INTEGER);                                                     ');
    UClassControleVersao.InserirScript(actScript138b.Caption, '1.1.0.38b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript138cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' CREATE TABLE TB_RECEBIMENTO_COBRANCA (                     ');
    vSql.Add('     RCC_EMPRESA INTEGER NOT NULL,                          ');
    vSql.Add('     RCC_RECEBIMENTO INTEGER NOT NULL,                      ');
    vSql.Add('     RCC_SEQUENCIA INTEGER NOT NULL,                        ');
    vSql.Add('     RCC_DT_COBRANCA TIMESTAMP,                             ');
    vSql.Add('     RCC_OBSERVACAO VARCHAR(2000));                         ');
    vSql.Add('                                                            ');
    vSql.Add(' ALTER TABLE TB_RECEBIMENTO_COBRANCA                        ');
    vSql.Add(' ADD CONSTRAINT PK_TB_RECEBIMENTO_COBRANCA                  ');
    vSql.Add(' PRIMARY KEY (RCC_EMPRESA,RCC_RECEBIMENTO,RCC_SEQUENCIA);   ');

    UClassControleVersao.InserirScript(actScript138c.Caption, '1.1.0.38c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript138dExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' /****                           Altering tables                            ****/                         ');
    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' ALTER TABLE TB_SEPARACAO                                                                                 ');
    vSql.Add('     ADD SEP_DESCRICAO VARCHAR(2000);                                                                     ');
    UClassControleVersao.InserirScript(actScript138d.Caption, '1.1.0.38d', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript138eExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' /****                           Altering tables                            ****/                         ');
    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                                       ');
    vSql.Add('     ADD ECF_HABILITAR_VENDA_AGRUPADA VARCHAR(1),                                                         ');
    vSql.Add('     ADD ECF_CODIGO_NFCE_VENDA_AGRUPADA INTEGER;                                                          ');
    UClassControleVersao.InserirScript(actScript138e.Caption, '1.1.0.38e', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript138Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;

    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' /****                           Altering tables                            ****/                         ');
    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' ALTER TABLE TB_PROD_GRUPO                                                                                ');
    vSql.Add('   ADD PGRU_EXPORTAR VARCHAR(1) /* COLLATE NONE - default */;                                             ');
    vSql.Add(' DESCRIBE FIELD PGRU_EXPORTAR TABLE TB_PROD_GRUPO                                                         ');
    vSql.Add(' ''SE MARCADO NÃO VAI PARA O F12 DA PRÉ_VENDA'';                                                          ');
    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' /****                      Altering stored procedures                      ****/                         ');
    vSql.Add(' /******************************************************************************/                         ');
    vSql.Add(' SET TERM ^ ;                                                                                             ');
    vSql.Add('                                                                                                          ');
    vSql.Add(' ALTER PROCEDURE SP_RECEBIMENTO_ABERTO(                                                                   ');
    vSql.Add('   EMPRESA INTEGER,                                                                                       ');
    vSql.Add('   RECEBIMENTO INTEGER,                                                                                   ');
    vSql.Add('   DATA DATE)                                                                                             ');
    vSql.Add(' RETURNS (                                                                                                ');
    vSql.Add('   VALOR_ABERTO NUMERIC(15,2))                                                                            ');
    vSql.Add(' AS                                                                                                       ');
    vSql.Add(' declare variable VALOR numeric(15,2);                                                                    ');
    vSql.Add(' declare variable COBRAR_JUROS varchar(1);                                                                ');
    vSql.Add(' declare variable DIAS_ATRASO integer;                                                                    ');
    vSql.Add(' declare variable JUROS numeric(15,2);                                                                    ');
    vSql.Add(' declare variable VALOR_JUROS numeric(15,2);                                                              ');
    vSql.Add(' declare variable VALOR_MULTA numeric(15,2);                                                              ');
    vSql.Add(' declare variable TIPO varchar(2);                                                                        ');
    vSql.Add(' declare variable ABERTO varchar(1);                                                                      ');
    vSql.Add(' declare variable DIA_SEMANA integer;                                                                     ');
    vSql.Add(' declare variable PROXIMO_DIA_UTIL date;                                                                  ');
    vSql.Add(' declare variable VENCIMENTO date;                                                                        ');
    vSql.Add(' declare variable DIAS_CARENCIA integer;                                                                  ');
    vSql.Add(' begin                                                                                                    ');
    vSql.Add('   valor_juros = 0;                                                                                       ');
    vSql.Add('   valor_multa = 0;                                                                                       ');
    vSql.Add('   select                                                                                                 ');
    vSql.Add('                                                                                                          ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''N'' then (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) + ');
    vSql.Add('                                                                              coalesce(tb_recebimento.rec_valor_desconto, 0)                                                                     ');
    vSql.Add('          when tb_bordero_recebimento_config.brc_tipo_recebimento = ''B'' then (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data))   ');
    vSql.Add('                                                                        else (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data))     ');
    vSql.Add('     end as valor_aberto,                                                                                                                                                                        ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''N'' then (select first 1                                                                                                   ');
    vSql.Add('                                                                              case when tb_recebimento_item.rit_acao = ''IN'' then tb_rec.rec_dt_vencimento                                      ');
    vSql.Add('                                                                                                                            else tb_recebimento_item.rit_dt_acao                                 ');
    vSql.Add('                                                                              end as rit_dt_acao                                                                                                 ');
    vSql.Add('                                                                              from tb_recebimento_item                                                                                           ');
    vSql.Add('                                                                              left outer join tb_recebimento tb_rec on (tb_recebimento_item.rit_empresa = tb_rec.rec_empresa) and                ');
    vSql.Add('                                                                                                                       (tb_recebimento_item.rit_recebimento = tb_rec.rec_id)                     ');
    vSql.Add('                                                                              where                                                                                                              ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_empresa = :empresa) and                                                                   ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_recebimento = :recebimento)                                                               ');
    vSql.Add('                                                                              order by  tb_recebimento_item.rit_dt_acao desc)                                                                    ');
    vSql.Add('                                                                        else tb_recebimento.rec_dt_vencimento                                                                                    ');
    vSql.Add('     end as rec_dt_vencimento,                                                                                                                                                                   ');
    vSql.Add('     tb_recebimento.rec_aberto,                                                                                                                                                                  ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''N'' then (select first 1                                                                                                   ');
    vSql.Add('                                                                              case when tb_recebimento_item.rit_acao = ''IN'' then (:data - tb_recebimento.rec_dt_vencimento)                    ');
    vSql.Add('                                                                                                                            else (:data - tb_recebimento_item.rit_dt_acao)                       ');
    vSql.Add('                                                                              end as rit_dt_acao                                                                                                 ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('                                                                              from tb_recebimento_item                                                                                           ');
    vSql.Add('                                                                              left outer join tb_recebimento tb_rec on (tb_recebimento_item.rit_empresa = tb_rec.rec_empresa) and                ');
    vSql.Add('                                                                                                                       (tb_recebimento_item.rit_recebimento = tb_rec.rec_id)                     ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('                                                                              where                                                                                                              ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_empresa = :empresa) and                                                                   ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_recebimento = :recebimento)                                                               ');
    vSql.Add('                                                                              order by  tb_recebimento_item.rit_dt_acao desc)                                                                    ');
    vSql.Add('                                                                        else (:data - tb_recebimento.rec_dt_vencimento)                                                                          ');
    vSql.Add('     end as rec_dias_atraso,                                                                                                                                                                     ');
    vSql.Add('     coalesce(tb_recebimento.rec_juros, 0),                                                                                                                                                      ');
    vSql.Add('     tb_recebimento.rec_cobrar_juros,                                                                                                                                                            ');
    vSql.Add('     coalesce(tb_recebimento.rec_dias_carencia, 0),                                                                                                                                              ');
    vSql.Add('     tb_recebimento.rec_tipo,                                                                                                                                                                    ');
    vSql.Add('     coalesce(tb_recebimento.rec_valor_multa, 0)                                                                                                                                                 ');
    vSql.Add('   from tb_recebimento                                                                                                                                                                           ');
    vSql.Add('     left outer join tb_bordero_recebimento_config on (tb_bordero_recebimento_config.brc_empresa = tb_recebimento.rec_empresa)                                                                   ');
    vSql.Add('   where                                                                                                                                                                                         ');
    vSql.Add('     (tb_recebimento.rec_empresa = :empresa) and (tb_recebimento.rec_id = :recebimento)                                                                                                          ');
    vSql.Add('   into                                                                                                                                                                                          ');
    vSql.Add('     :valor_aberto,                                                                                                                                                                              ');
    vSql.Add('     :vencimento,                                                                                                                                                                                ');
    vSql.Add('     :aberto,                                                                                                                                                                                    ');
    vSql.Add('     :dias_atraso,                                                                                                                                                                               ');
    vSql.Add('     :juros,                                                                                                                                                                                     ');
    vSql.Add('     :cobrar_juros,                                                                                                                                                                              ');
    vSql.Add('     :dias_carencia,                                                                                                                                                                             ');
    vSql.Add('     :tipo,                                                                                                                                                                                      ');
    vSql.Add('     :valor_multa;                                                                                                                                                                               ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('   if (dias_atraso > 0) then                                                                                                                                                                     ');
    vSql.Add('   begin                                                                                                                                                                                         ');
    vSql.Add('     select(DATA) from SP_PROXIMO_DIA_UTIL(:vencimento)                                                                                                                                          ');
    vSql.Add('     into                                                                                                                                                                                        ');
    vSql.Add('       :proximo_dia_util;                                                                                                                                                                        ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('     if (proximo_dia_util >= :data) then                                                                                                                                                         ');
    vSql.Add('       dias_atraso = 0;                                                                                                                                                                          ');
    vSql.Add('   end                                                                                                                                                                                           ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add(' if ((tipo = ''DP'') and (aberto = ''S'') and (cobrar_juros = ''S'') and (dias_atraso > dias_carencia))  then                                                                                    ');
    vSql.Add('   begin                                                                                                                                                                                         ');
    vSql.Add('     if (valor_aberto > 0) then                                                                                                                                                                  ');
    vSql.Add('     begin                                                                                                                                                                                       ');
    vSql.Add('       valor_juros = (round((valor_aberto * juros / 100), 2) * dias_atraso);                                                                                                                     ');
    vSql.Add('     end                                                                                                                                                                                         ');
    vSql.Add('     valor_aberto = valor_aberto + valor_juros + valor_multa;                                                                                                                                    ');
    vSql.Add('   end                                                                                                                                                                                           ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('   if (valor_juros < 0) then                                                                                                                                                                     ');
    vSql.Add('     valor_juros = 0;                                                                                                                                                                            ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('   /* Procedure Text */                                                                                                                                                                          ');
    vSql.Add('   suspend;                                                                                                                                                                                      ');
    vSql.Add(' end                                                                                                                                                                                             ');
    vSql.Add(' ^                                                                                                                                                                                               ');
    vSql.Add(' SET TERM ; ^                                                                                                                                                                                    ');
    UClassControleVersao.InserirScript(actScript138.Caption, '1.1.0.38', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript138fExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_LOCAL_PREPARO                                                          ');
    vSql.Add('     ADD LOC_MOSTRAR_IMPRESSORA VARCHAR(1);                                            ');
    UClassControleVersao.InserirScript(actScript138f.Caption, '1.1.0.38f', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript138gExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL                                                            ');
    vSql.Add('     ADD NF_GERADO_NFCE_NAO_EXPORTAR VARCHAR(1);                                       ');
    UClassControleVersao.InserirScript(actScript138g.Caption, '1.1.0.38g', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript138hExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_CAIXA_EMAIL                                                            ');
    vSql.Add('     ADD CXE_IMAGEM_ANEXO VARCHAR(5000);                                               ');
    UClassControleVersao.InserirScript(actScript138h.Caption, '1.1.0.38h', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript139aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL_CONFIG                                                     ');
    vSql.Add('    ADD NFC_PRODUTO_COM_IMPOSTO VARCHAR(1);                                            ');
    UClassControleVersao.InserirScript(actScript139a.Caption, '1.1.0.39a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript139bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                    ');
    vSql.Add('   ADD ECF_ARQUIVO_IMPRESSAO_COZINHA VARCHAR(255);                                     ');
    UClassControleVersao.InserirScript(actScript139b.Caption, '1.1.0.39b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript139cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_CADASTROS                                                     ');
    vSql.Add('   ADD EMPC_BUSCA_CEP INTEGER;                                                         ');
    UClassControleVersao.InserirScript(actScript139c.Caption, '1.1.0.39c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript139dExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' CREATE TABLE TB_DEVOLUCAO_PEDIDO (                                                    ');
    vSql.Add('     DVP_EMPRESA INTEGER NOT NULL,                                                     ');
    vSql.Add('     DVP_DEVOLUCAO INTEGER NOT NULL,                                                   ');
    vSql.Add('     DVP_PEDIDO INTEGER NOT NULL);                                                     ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                   Creating primary key constraints                   ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_DEVOLUCAO_PEDIDO ADD CONSTRAINT PK_TB_DEVOLUCAO_PEDIDO PRIMARY KEY (DVP_EMPRESA, DVP_DEVOLUCAO, DVP_PEDIDO); ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                     Granting missing privileges                      ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' SET TERM ; ^                                                                          ');
    vSql.Add('                                                                                       ');
    vSql.Add(' GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_DEVOLUCAO_PEDIDO TO SYSDBA WITH GRANT OPTION; ');
    UClassControleVersao.InserirScript(actScript139d.Caption, '1.1.0.39d', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript139Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' CREATE OR ALTER procedure SP_PRODUTO_COMPRADO_CLIENTE (      ');
    vSql.Add('     PEMPRESA integer,                                        ');
    vSql.Add('     PCODIGO integer,                                         ');
    vSql.Add('     PIDORIGEM integer,                                       ');
    vSql.Add('     PFILTRARCF varchar(1),                                   ');
    vSql.Add('     PFILTRAROR varchar(1),                                   ');
    vSql.Add('     PFILTRARPV varchar(1))                                   ');
    vSql.Add(' returns (                                                    ');
    vSql.Add('     PCC_ORIGEM varchar(2),                                   ');
    vSql.Add('     PCC_ID integer,                                          ');
    vSql.Add('     PCC_NUMERO varchar(20),                                  ');
    vSql.Add('     PCC_DT_EMISSAO date,                                     ');
    vSql.Add('     PCC_PRODUTO integer,                                     ');
    vSql.Add('     PCC_DESCRICAO varchar(100),                              ');
    vSql.Add('     PCC_QUANTIDADE numeric(15,6),                            ');
    vSql.Add('     PCC_VLR_UNITARIO numeric(15,4),                          ');
    vSql.Add('     PCC_VLR_ITEM numeric(15,2))                              ');
    vSql.Add(' as                                                           ');
    vSql.Add(' declare variable SQL varchar(5000);                          ');
    vSql.Add(' begin                                                        ');
    vSql.Add('   /* Procedure Text */                                       ');
    vSql.Add('   /* FILTRANDO CUPOM FISCAL */                               ');
    vSql.Add('   if (pfiltrarcf = ''S'') then                               ');
    vSql.Add('   begin                                                      ');
    vSql.Add('       sql = ''select                                         '' ||     ');
    vSql.Add('             ''    (''''CF'''') as cfi_origem,                '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal.cfi_id,                    '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal.cfi_coo,                   '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal.cfi_dt_emissao,            '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_produto,         '' ||     ');
    vSql.Add('             ''    tb_produto.prd_descricao,                  '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_quantidade,      '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_valor_unitario,  '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_valor_total      '' ||     ');
    vSql.Add('             '' from tb_cupom_fiscal_item                     '' ||     ');
    vSql.Add('             ''    left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_produto = tb_produto.prd_id)                     '' ||  ');
    vSql.Add('             ''    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id) '' ||  ');
    vSql.Add('             '' where                                                                                                                                                                         '' ||  ');
    vSql.Add('             ''   (                                                                                    '' || ');
    vSql.Add('             ''      (tb_cupom_fiscal_item.cfii_empresa = '' || cast(:pEmpresa as varchar(6)) || '')   '' || ');
    vSql.Add('             ''   and                                                                                  '' || ');
    vSql.Add('             ''      (tb_cupom_fiscal.cfi_situacao = ''''F'''')                                            '' || ');
    vSql.Add('             ''     and                                                                                '' || ');
    vSql.Add('             ''       (tb_cupom_fiscal.cfi_situacao <> ''''C'''')                                          '' || ');
    vSql.Add('             ''   and                                                                                  '' || ');
    vSql.Add('             ''      (tb_cupom_fiscal.cfi_cliente = ''''  || cast(:pcodigo as varchar(10)) || '''')    '';   ');
    vSql.Add('             if (pidorigem > 0) then                                                                         ');
    vSql.Add('             begin                                                                                           ');
    vSql.Add('               sql = sql || ''   and                                                                   '' || ');
    vSql.Add('                            ''      (tb_cupom_fiscal.cfi_id = ''''  || cast(:pidorigem as varchar(10)) || '''')     ''; ');
    vSql.Add('             end                                                                                             ');
    vSql.Add('             sql = sql || ''   )                                                                       '' || ');
    vSql.Add('                          '' order by tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal.cfi_id           '';   ');
    vSql.Add('       for execute statement sql                                  ');
    vSql.Add('         into :pcc_origem,                                        ');
    vSql.Add('              :pcc_id,                                            ');
    vSql.Add('              :pcc_numero,                                        ');
    vSql.Add('              :pcc_dt_emissao,                                    ');
    vSql.Add('              :pcc_produto,                                       ');
    vSql.Add('              :pcc_descricao,                                     ');
    vSql.Add('              :pcc_quantidade,                                    ');
    vSql.Add('              :pcc_vlr_unitario,                                  ');
    vSql.Add('              :pcc_vlr_item                                       ');
    vSql.Add('       do                                                         ');
    vSql.Add('      begin                                                       ');
    vSql.Add('       suspend;                                                   ');
    vSql.Add('      end                                                         ');
    vSql.Add('  end                                                             ');
    vSql.Add('  /* FILTRANDO ORÇAMENTO */                                       ');
    vSql.Add('  if (pfiltraror = ''S'') then                                    ');
    vSql.Add('  begin                                                           ');
    vSql.Add('      sql = ''select                                       '' ||  ');
    vSql.Add('            ''    (''''OR'''') as orc_origem,                  '' ||  ');
    vSql.Add('            ''    tb_orcamento.orc_id,                     '' ||  ');
    vSql.Add('            ''    tb_orcamento.orc_dt_emissao,             '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_produto,          '' ||  ');
    vSql.Add('            ''    tb_produto.prd_descricao,                '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_quantidade,       '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_valor_unitario,   '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_valor_total       '' ||  ');
    vSql.Add('            '' from tb_orcamento_item                      '' ||  ');
    vSql.Add('            ''    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)          '' || ');
    vSql.Add('            ''    left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id)  '' || ');
    vSql.Add('            '' where                                                                                '' || ');
    vSql.Add('            ''   (                                                                                  '' || ');
    vSql.Add('            ''      (tb_orcamento_item.orci_empresa = '' || cast(:pEmpresa as varchar(6)) || '')    '' || ');
    vSql.Add('            ''   and                                                                                '' || ');
    vSql.Add('            ''      ((tb_orcamento.orc_status = ''''F'''') or (tb_orcamento.orc_status = ''''I''''))        '' || ');
    vSql.Add('            ''   and                                                                                '' || ');
    vSql.Add('            ''      (tb_orcamento.orc_cliente = ''''  || cast(:pcodigo as varchar(10)) || '''')     '';   ');
    vSql.Add('            if (pidorigem > 0) then                                                                       ');
    vSql.Add('            begin                                                                                         ');
    vSql.Add('              sql = sql || ''   and                                                                         '' || ');
    vSql.Add('                           ''      (tb_orcamento.orc_id = ''''  || cast(:pidorigem as varchar(10)) || '''') '';   ');
    vSql.Add('            end                                                                                                   ');
    vSql.Add('            sql = sql || ''   )                                                                             '' || ');
    vSql.Add('                         '' order by tb_orcamento.orc_dt_emissao, tb_orcamento.orc_id                       '';   ');
    vSql.Add('      for execute statement sql                                                                                   ');
    vSql.Add('        into :pcc_origem,                                                                                         ');
    vSql.Add('             :pcc_id,                                                                                             ');
    vSql.Add('             :pcc_dt_emissao,                                                                                     ');
    vSql.Add('             :pcc_produto,                                                                                        ');
    vSql.Add('             :pcc_descricao,                                                                                      ');
    vSql.Add('             :pcc_quantidade,                                                                                     ');
    vSql.Add('             :pcc_vlr_unitario,                                                                                   ');
    vSql.Add('             :pcc_vlr_item                                                                                        ');
    vSql.Add('      do                                                                                                          ');
    vSql.Add('      begin                                                                                                       ');
    vSql.Add('       suspend;                                                                                                   ');
    vSql.Add('      end                                                                                                         ');
    vSql.Add('  end                                                                                                             ');
    vSql.Add('  /* FILTRANDO PEDIDO */                                                                                          ');
    vSql.Add('  if (pfiltrarpv = ''S'') then                                                                                    ');
    vSql.Add('  begin                                                                                                           ');
    vSql.Add('      sql = ''select                                              '' || ');
    vSql.Add('            ''    (''''PV'''') as pev_origem,                       '' || ');
    vSql.Add('            ''    tb_pedido_venda.pev_id,                         '' || ');
    vSql.Add('            ''    tb_pedido_venda.pev_dt_emissao,                 '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_produto,              '' || ');
    vSql.Add('            ''    tb_produto.prd_descricao,                       '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_quantidade,           '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_valor_unitario,       '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_valor_total           '' || ');
    vSql.Add('            '' from tb_pedido_venda_item                          '' || ');
    vSql.Add('            ''    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                     '' || ');
    vSql.Add('            ''    left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) '' ||');
    vSql.Add('            '' where                                                                                '' ||  ');
    vSql.Add('            ''   (                                                                                  '' ||  ');
    vSql.Add('            ''      (tb_pedido_venda_item.pevi_empresa = '' || cast(:pEmpresa as varchar(6)) || '') '' ||  ');
    vSql.Add('            ''   and                                                                                '' ||  ');
    vSql.Add('            ''      (tb_pedido_venda.pev_status = ''''F'''')                                            '' ||  ');
    vSql.Add('            ''   and                                                                                '' ||  ');
    vSql.Add('            ''      (tb_pedido_venda.pev_cliente = ''''  || cast(:pcodigo as varchar(10)) || '''')  '';    ');
    vSql.Add('            if (pidorigem > 0) then                                                                        ');
    vSql.Add('            begin                                                                                          ');
    vSql.Add('              sql = sql || ''   and                                                                  '' || ');
    vSql.Add('                           ''      (tb_pedido_venda.pev_id = ''''  || cast(:pidorigem as varchar(10)) || '''') ''; ');
    vSql.Add('            end                                                                                                    ');
    vSql.Add('            sql = sql || ''   )                                                                                 '' || ');
    vSql.Add('                         '' order by tb_pedido_venda.pev_dt_emissao, tb_pedido_venda.pev_id                     '';   ');
    vSql.Add('      for execute statement sql               ');
    vSql.Add('        into :pcc_origem,                     ');
    vSql.Add('             :pcc_id,                         ');
    vSql.Add('             :pcc_dt_emissao,                 ');
    vSql.Add('             :pcc_produto,                    ');
    vSql.Add('             :pcc_descricao,                  ');
    vSql.Add('             :pcc_quantidade,                 ');
    vSql.Add('             :pcc_vlr_unitario,               ');
    vSql.Add('             :pcc_vlr_item                    ');
    vSql.Add('      do                                      ');
    vSql.Add('      begin                                   ');
    vSql.Add('       suspend;                               ');
    vSql.Add('      end                                     ');
    vSql.Add('  end                                         ');
    vSql.Add(' end                                          ');
    UClassControleVersao.InserirScript(actScript139.Caption, '1.1.0.39', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript140aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                 ');
    vSql.Add('   ADD ECF_PERGUNTAR_LOCAL_VENDA VARCHAR(1);                                        ');
    UClassControleVersao.InserirScript(actScript140a.Caption, '1.1.0.40a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript140bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' CREATE OR ALTER procedure SP_PRODUTO_COMPRADO_CLIENTE (      ');
    vSql.Add('     PEMPRESA integer,                                        ');
    vSql.Add('     PCODIGO integer,                                         ');
    vSql.Add('     PIDORIGEM integer,                                       ');
    vSql.Add('     PFILTRARCF varchar(1),                                   ');
    vSql.Add('     PFILTRAROR varchar(1),                                   ');
    vSql.Add('     PFILTRARPV varchar(1))                                   ');
    vSql.Add(' returns (                                                    ');
    vSql.Add('     PCC_ORIGEM varchar(2),                                   ');
    vSql.Add('     PCC_ID integer,                                          ');
    vSql.Add('     PCC_NUMERO varchar(20),                                  ');
    vSql.Add('     PCC_DT_EMISSAO date,                                     ');
    vSql.Add('     PCC_PRODUTO integer,                                     ');
    vSql.Add('     PCC_DESCRICAO varchar(100),                              ');
    vSql.Add('     PCC_QUANTIDADE numeric(15,6),                            ');
    vSql.Add('     PCC_VLR_UNITARIO numeric(15,4),                          ');
    vSql.Add('     PCC_VLR_ITEM numeric(15,2))                              ');
    vSql.Add(' as                                                           ');
    vSql.Add(' declare variable SQL varchar(5000);                          ');
    vSql.Add(' begin                                                        ');
    vSql.Add('   /* Procedure Text */                                       ');
    vSql.Add('   /* FILTRANDO CUPOM FISCAL */                               ');
    vSql.Add('   if (pfiltrarcf = ''S'') then                               ');
    vSql.Add('   begin                                                      ');
    vSql.Add('       sql = ''select                                         '' ||     ');
    vSql.Add('             ''    (''''CF'''') as cfi_origem,                    '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal.cfi_id,                    '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal.cfi_coo,                   '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal.cfi_dt_emissao,            '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_produto,         '' ||     ');
    vSql.Add('             ''    tb_produto.prd_descricao,                  '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_quantidade,      '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_valor_unitario,  '' ||     ');
    vSql.Add('             ''    tb_cupom_fiscal_item.cfii_valor_total      '' ||     ');
    vSql.Add('             '' from tb_cupom_fiscal_item                     '' ||     ');
    vSql.Add('             ''    right outer join tb_produto on (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_produto = tb_produto.prd_id)                     '' ||  ');
    vSql.Add('             ''    right outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id) '' ||  ');
    vSql.Add('             '' where                                                                                                                                                                         '' ||  ');
    vSql.Add('             ''   (                                                                                    '' || ');
    vSql.Add('             ''      (tb_cupom_fiscal_item.cfii_empresa = '' || cast(:pEmpresa as varchar(6)) || '')   '' || ');
    vSql.Add('             ''   and                                                                                  '' || ');
    vSql.Add('             ''      (tb_cupom_fiscal.cfi_situacao = ''''F'''')                                            '' || ');
    vSql.Add('             ''     and                                                                                '' || ');
    vSql.Add('             ''       (tb_cupom_fiscal.cfi_situacao <> ''''C'''')                                          '' || ');
    vSql.Add('             ''   and                                                                                  '' || ');
    vSql.Add('             ''      (tb_cupom_fiscal.cfi_cliente = ''  || cast(:pcodigo as varchar(10)) || '')    '';   ');
    vSql.Add('             if (pidorigem > 0) then                                                                         ');
    vSql.Add('             begin                                                                                           ');
    vSql.Add('               sql = sql || ''   and                                                                   '' || ');
    vSql.Add('                            ''      (tb_cupom_fiscal.cfi_id = ''  || cast(:pidorigem as varchar(10)) || '')     ''; ');
    vSql.Add('             end                                                                                             ');
    vSql.Add('             sql = sql || ''   )                                                                       '' || ');
    vSql.Add('                          '' order by tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal.cfi_id           '';   ');
    vSql.Add('       for execute statement sql                                  ');
    vSql.Add('         into :pcc_origem,                                        ');
    vSql.Add('              :pcc_id,                                            ');
    vSql.Add('              :pcc_numero,                                        ');
    vSql.Add('              :pcc_dt_emissao,                                    ');
    vSql.Add('              :pcc_produto,                                       ');
    vSql.Add('              :pcc_descricao,                                     ');
    vSql.Add('              :pcc_quantidade,                                    ');
    vSql.Add('              :pcc_vlr_unitario,                                  ');
    vSql.Add('              :pcc_vlr_item                                       ');
    vSql.Add('       do                                                         ');
    vSql.Add('      begin                                                       ');
    vSql.Add('       suspend;                                                   ');
    vSql.Add('      end                                                         ');
    vSql.Add('  end                                                             ');
    vSql.Add('  /* FILTRANDO ORÇAMENTO */                                       ');
    vSql.Add('  if (pfiltraror = ''S'') then                                    ');
    vSql.Add('  begin                                                           ');
    vSql.Add('      sql = ''select                                       '' ||  ');
    vSql.Add('            ''    (''''OR'''') as orc_origem,                  '' ||  ');
    vSql.Add('            ''    tb_orcamento.orc_id,                     '' ||  ');
    vSql.Add('            ''    tb_orcamento.orc_dt_emissao,             '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_produto,          '' ||  ');
    vSql.Add('            ''    tb_produto.prd_descricao,                '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_quantidade,       '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_valor_unitario,   '' ||  ');
    vSql.Add('            ''    tb_orcamento_item.orci_valor_total       '' ||  ');
    vSql.Add('            '' from tb_orcamento_item                      '' ||  ');
    vSql.Add('            ''    right outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)          '' || ');
    vSql.Add('            ''    right outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id)  '' || ');
    vSql.Add('            '' where                                                                                '' || ');
    vSql.Add('            ''   (                                                                                  '' || ');
    vSql.Add('            ''      (tb_orcamento_item.orci_empresa = '' || cast(:pEmpresa as varchar(6)) || '')    '' || ');
    vSql.Add('            ''   and                                                                                '' || ');
    vSql.Add('            ''      ((tb_orcamento.orc_status = ''''F'''') or (tb_orcamento.orc_status = ''''I''''))        '' || ');
    vSql.Add('            ''   and                                                                                '' || ');
    vSql.Add('            ''      (tb_orcamento.orc_cliente = ''  || cast(:pcodigo as varchar(10)) || '')     '';   ');
    vSql.Add('            if (pidorigem > 0) then                                                                       ');
    vSql.Add('            begin                                                                                         ');
    vSql.Add('              sql = sql || ''   and                                                                         '' || ');
    vSql.Add('                           ''      (tb_orcamento.orc_id = ''  || cast(:pidorigem as varchar(10)) || '') '';   ');
    vSql.Add('            end                                                                                                   ');
    vSql.Add('            sql = sql || ''   )                                                                             '' || ');
    vSql.Add('                         '' order by tb_orcamento.orc_dt_emissao, tb_orcamento.orc_id                       '';   ');
    vSql.Add('      for execute statement sql                                                                                   ');
    vSql.Add('        into :pcc_origem,                                                                                         ');
    vSql.Add('             :pcc_id,                                                                                             ');
    vSql.Add('             :pcc_dt_emissao,                                                                                     ');
    vSql.Add('             :pcc_produto,                                                                                        ');
    vSql.Add('             :pcc_descricao,                                                                                      ');
    vSql.Add('             :pcc_quantidade,                                                                                     ');
    vSql.Add('             :pcc_vlr_unitario,                                                                                   ');
    vSql.Add('             :pcc_vlr_item                                                                                        ');
    vSql.Add('      do                                                                                                          ');
    vSql.Add('      begin                                                                                                       ');
    vSql.Add('       suspend;                                                                                                   ');
    vSql.Add('      end                                                                                                         ');
    vSql.Add('  end                                                                                                             ');
    vSql.Add('  /* FILTRANDO PEDIDO */                                                                                          ');
    vSql.Add('  if (pfiltrarpv = ''S'') then                                                                                    ');
    vSql.Add('  begin                                                                                                           ');
    vSql.Add('      sql = ''select                                              '' || ');
    vSql.Add('            ''    (''''PV'''') as pev_origem,                       '' || ');
    vSql.Add('            ''    tb_pedido_venda.pev_id,                         '' || ');
    vSql.Add('            ''    tb_pedido_venda.pev_dt_emissao,                 '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_produto,              '' || ');
    vSql.Add('            ''    tb_produto.prd_descricao,                       '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_quantidade,           '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_valor_unitario,       '' || ');
    vSql.Add('            ''    tb_pedido_venda_item.pevi_valor_total           '' || ');
    vSql.Add('            '' from tb_pedido_venda_item                          '' || ');
    vSql.Add('            ''    right outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                     '' || ');
    vSql.Add('            ''    right outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) '' ||');
    vSql.Add('            '' where                                                                                '' ||  ');
    vSql.Add('            ''   (                                                                                  '' ||  ');
    vSql.Add('            ''      (tb_pedido_venda_item.pevi_empresa = '' || cast(:pEmpresa as varchar(6)) || '') '' ||  ');
    vSql.Add('            ''   and                                                                                '' ||  ');
    vSql.Add('            ''      (tb_pedido_venda.pev_status = ''''F'''')                                            '' ||  ');
    vSql.Add('            ''   and                                                                                '' ||  ');
    vSql.Add('            ''      (tb_pedido_venda.pev_cliente = ''  || cast(:pcodigo as varchar(10)) || '')  '';    ');
    vSql.Add('            if (pidorigem > 0) then                                                                        ');
    vSql.Add('            begin                                                                                          ');
    vSql.Add('              sql = sql || ''   and                                                                  '' || ');
    vSql.Add('                           ''      (tb_pedido_venda.pev_id = ''  || cast(:pidorigem as varchar(10)) || '') ''; ');
    vSql.Add('            end                                                                                                    ');
    vSql.Add('            sql = sql || ''   )                                                                                 '' || ');
    vSql.Add('                         '' order by tb_pedido_venda.pev_dt_emissao, tb_pedido_venda.pev_id                     '';   ');
    vSql.Add('      for execute statement sql               ');
    vSql.Add('        into :pcc_origem,                     ');
    vSql.Add('             :pcc_id,                         ');
    vSql.Add('             :pcc_dt_emissao,                 ');
    vSql.Add('             :pcc_produto,                    ');
    vSql.Add('             :pcc_descricao,                  ');
    vSql.Add('             :pcc_quantidade,                 ');
    vSql.Add('             :pcc_vlr_unitario,               ');
    vSql.Add('             :pcc_vlr_item                    ');
    vSql.Add('      do                                      ');
    vSql.Add('      begin                                   ');
    vSql.Add('       suspend;                               ');
    vSql.Add('      end                                     ');
    vSql.Add('  end                                         ');
    vSql.Add(' end                                          ');
    UClassControleVersao.InserirScript(actScript140b.Caption, '1.1.0.40b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript141bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA                                                        ');
    vSql.Add('     ADD PEV_SEPARADOR_DEPOSITO INTEGER                                             ');
    UClassControleVersao.InserirScript(actScript141b.Caption, '1.1.0.41b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript141cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' CREATE INDEX TB_NOTA_FISCAL_REF                                                    ');
    vSql.Add(' ON TB_NOTA_FISCAL (NF_EMPRESA,NF_NFE_REFERENCIADA)                                 ');
    UClassControleVersao.InserirScript(actScript141c.Caption, '1.1.0.41c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript141Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                             ');
    vSql.Add('     ADD FCG_SOMAR_PRE_VENDA VARCHAR(1),                                            ');
    vSql.Add('     ADD FCG_SOMAR_OS VARCHAR(1);                                                   ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO                                                       ');
    vSql.Add('     ADD OS_FECHAMENTO INTEGER;                                                     ');
    vSql.Add(' update TB_FECHAMENTO_CAIXA_CONFIG                                                  ');
    vSql.Add(' set                                                                                ');
    vSql.Add('    FCG_SOMAR_PRE_VENDA = ''S'',                                                    ');
    vSql.Add('    FCG_SOMAR_OS = ''N'';                                                           ');
    UClassControleVersao.InserirScript(actScript141.Caption, '1.1.0.41', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript142aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_CLIENTE                                                             ');
    vSql.Add('     ADD CLI_REVENDA VARCHAR(1);                                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PDV                                                                 ');
    vSql.Add('     ADD PDV_REVENDA VARCHAR(1);	                                                  ');
    UClassControleVersao.InserirScript(actScript142a.Caption, '1.1.0.42a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript142bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Add(' CREATE OR ALTER procedure SP_RELATORIO_PRODUTOS_VENDIDOS ( ');
    vSql.Add('     PSISTEMA varchar(1), ');
    vSql.Add('     PSTATUS varchar(1), ');
    vSql.Add('     PTIPO varchar(10), ');
    vSql.Add('     PORDEM varchar(10), ');
    vSql.Add('     PEMPRESA integer, ');
    vSql.Add('     PGRUPO integer, ');
    vSql.Add('     PSUBGRUPO integer, ');
    vSql.Add('     PMARCA integer, ');
    vSql.Add('     PPRODUTO integer, ');
    vSql.Add('     PCLIENTE integer, ');
    vSql.Add('     PVENDEDOR integer, ');
    vSql.Add('     PCIDADE integer, ');
    vSql.Add('     PESTADO integer, ');
    vSql.Add('     PNATOP integer, ');
    vSql.Add('     PGRUPOCLIENTE integer, ');
    vSql.Add('     PREDECLIENTE integer, ');
    vSql.Add('     PBAIRROCLIENTE varchar(80), ');
    vSql.Add('     PPISCOFINS varchar(5000), ');
    vSql.Add('     PCUSTO varchar(1), ');
    vSql.Add('     PREGIAO integer, ');
    vSql.Add('     PFILPED varchar(1), ');
    vSql.Add('     PFILPRE varchar(1), ');
    vSql.Add('     PFILECF varchar(1), ');
    vSql.Add('     PFILNFC varchar(1), ');
    vSql.Add('     PDATA_INICIAL date, ');
    vSql.Add('     PDATA_FINAL date) ');
    vSql.Add(' returns ( ');
    vSql.Add('     EMPRESA integer, ');
    vSql.Add('     PRODUTO integer, ');
    vSql.Add('     PRODUTO_DESCRICAO varchar(1000), ');
    vSql.Add('     AGRUPAR_CODIGO integer, ');
    vSql.Add('     AGRUPAR_DESCRICAO varchar(1000), ');
    vSql.Add('     CUSTO_TOTAL numeric(15,2), ');
    vSql.Add('     QUANTIDADE numeric(15,4), ');
    vSql.Add('     VENDA_TOTAL numeric(15,2), ');
    vSql.Add('     PIS numeric(15,2), ');
    vSql.Add('     COFINS numeric(15,2), ');
    vSql.Add('     VLR_DEVOLVIDO numeric(15,2), ');
    vSql.Add('     QTD_DEVOLVIDO numeric(15,4), ');
    vSql.Add('     CUSTO_DEVOLVIDO numeric(15,2)) ');
    vSql.Add(' as ');
    vSql.Add(' declare variable SQL varchar(10000); ');
    vSql.Add(' begin ');
    vSql.Add('   /* Procedure Text */ ');
    vSql.Add('   if ((pfilped = ''S'') and (pStatus <> ''I'')) then ');
    vSql.Add('   begin ');
    vSql.Add('       sql = ''select  '' || ');
    vSql.Add('             ''        tb_pedido_venda_item.pevi_empresa, '' || ');
    vSql.Add('             ''        tb_pedido_venda_item.pevi_produto, '' || ');
    vSql.Add('             ''        coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') AS prd_descricao, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''        When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''        When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''        When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''        When ''''VENDEDOR'''' Then coalesce(tb_pedido_venda.pev_vendedor, 0) '' || ');
    vSql.Add('             ''        When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''        When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''        end as agrupar_codigo, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''')  '' || ');
    vSql.Add('             ''        When ''''SEM QUEBRA'''' Then '''''''' '' || ');
    vSql.Add('             ''        end as agrupar_descricao, '' || ');
    vSql.Add('             ''        (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total(tb_pedido_venda_item.pevi_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''', ');
    vSql.Add('                       tb_pedido_venda_item.pevi_pedido_venda, tb_pedido_venda_item.pevi_produto, ''''VENDA'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_pedido_venda_item.pevi_quantidade,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_pedido_venda_item.pevi_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_qtde,  '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''    from tb_pedido_venda_item '' || ');
    vSql.Add('             ''       left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)'' || ');
    vSql.Add('             ''       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa)'' || ');
    vSql.Add('             ''       left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'' || ');
    vSql.Add('             ''       left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)'' || ');
    vSql.Add('             ''       left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)'' || ');
    vSql.Add('             ''       left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)'' || ');
    vSql.Add('             ''       left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''       left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''       left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''    where '' || ');
    vSql.Add('             ''          (tb_pedido_venda_item.pevi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''       and  (tb_pedido_venda.pev_status <> ''''C'''') '' || ');
    vSql.Add('             ''       and  (tb_pedido_venda_item.pevi_produto > 0) '' || ');
    vSql.Add('             ''       and  (tb_pedido_venda_item.pevi_valor_total > 0) ''; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || ''  and ((tb_pedido_venda.pev_status = ''''A'''') or (tb_pedido_venda.pev_status = ''''G'''') or (tb_pedido_venda.pev_status = ''''B'''')) '' || ');
    vSql.Add('                     ''  and (tb_pedido_venda.pev_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pstatus = ''F'') then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_status = ''''F'''') and (tb_pedido_venda.pev_dt_faturamento between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      else ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_status <> ''''C'''') and (tb_pedido_venda.pev_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('       if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda_item.pevi_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda_item.pevi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pNatOp = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pNatOp > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao = '' || cast(:pnatop as varchar(10)) || '')''; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pSistema = ''S'') then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pSistema = ''N'') then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pregiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (pBairroCliente <> '''') then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins;   ');
    vSql.Add('      sql = sql || '' group by tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, ');
    vSql.Add('                      agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, tb_pedido_venda_item.pevi_pedido_venda ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'') then sql = sql || '' order by pevi_item_total DESC''; ');
    vSql.Add('      if (pOrdem = ''QTDE'') then sql = sql || '' order by pevi_quantidade DESC''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'') then sql = sql || '' order by pevi_custo_total DESC''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');

    vSql.Add('  if ((pfilnfc = ''S'') and (pStatus <> ''I'')) then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select  '' || ');
    vSql.Add('             ''        tb_nota_fiscal_item.nfi_empresa, '' || ');
    vSql.Add('             ''        tb_nota_fiscal_item.nfi_produto, '' || ');
    vSql.Add('             ''        coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') AS prd_descricao,  '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_nota_fiscal.nf_vendedor, 0) '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''        end as agrupar_codigo, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''''''  '' || ');
    vSql.Add('             ''        end as agrupar_descricao, '' || ');
    vSql.Add('             ''        (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total_nf(tb_nota_fiscal_item.nfi_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''',  ');
    vSql.Add('                       tb_nota_fiscal_item.nfi_nota_fiscal, tb_nota_fiscal_item.nfi_produto, ''''NOTA'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_nota_fiscal_item.nfi_quantidade,0)) as pevi_quantidade,  '' || ');
    vSql.Add('             ''        sum(coalesce(tb_nota_fiscal_item.nfi_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_qtde,  '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''    from tb_nota_fiscal_item '' || ');
    vSql.Add('             ''       left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)'' || ');
    vSql.Add('             ''       left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa)'' || ');
    vSql.Add('             ''       left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)'' || ');
    vSql.Add('             ''       left outer join tb_vendedor on (tb_nota_fiscal.nf_empresa = tb_vendedor.vdr_empresa) and (tb_nota_fiscal.nf_vendedor = tb_vendedor.vdr_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)'' || ');
    vSql.Add('             ''       left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)'' || ');
    vSql.Add('             ''       left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)'' || ');
    vSql.Add('             ''       left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''       left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''       left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''    where '' || ');
    vSql.Add('             ''          (tb_nota_fiscal_item.nfi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''       and (tb_nota_fiscal_item.nfi_produto > 0) '' || ');
    vSql.Add('             ''       and (tb_nota_fiscal_item.nfi_valor_total > 0) '' || ');
    vSql.Add('             ''       and (tb_nota_fiscal.nf_modelo = ''''65'''') ''; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || '' and  ((tb_nota_fiscal.nf_status <> ''''T'''') and (tb_nota_fiscal.nf_status <> ''''E'''') and (tb_nota_fiscal.nf_status <> ''''C'''')) '' || ');
    vSql.Add('                     '' and  (tb_nota_fiscal.nf_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pstatus = ''F'') then ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || '' and  (((tb_nota_fiscal.nf_status = ''''T'''') or (tb_nota_fiscal.nf_status <> ''''E'''')) and (tb_nota_fiscal.nf_status <> ''''C'''')) '' || ');
    vSql.Add('                     '' and  (tb_nota_fiscal.nf_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || '' and  (tb_nota_fiscal.nf_status <> ''''C'''') '' || ');
    vSql.Add('                     '' and  (tb_nota_fiscal.nf_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('       if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal_item.nfi_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal_item.nfi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pNatOp = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_natureza_operacao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pNatOp > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_natureza_operacao = '' || cast(:pnatop as varchar(10)) || '')''; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRegiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins; ');
    vSql.Add('      sql = sql || '' group by tb_nota_fiscal_item.nfi_empresa, tb_nota_fiscal_item.nfi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, ');
    vSql.Add('                      agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, tb_nota_fiscal_item.nfi_nota_fiscal ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'') then sql = sql || '' order by pevi_item_total DESC''; ');
    vSql.Add('      if (pOrdem = ''QTDE'') then sql = sql || '' order by pevi_quantidade DESC''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'') then sql = sql || '' order by pevi_custo_total DESC''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');
    vSql.Add('  if (pfilpre = ''S'') then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select '' || ');
    vSql.Add('             ''    tb_orcamento_item.orci_empresa, '' || ');
    vSql.Add('             ''    tb_orcamento_item.orci_produto, '' || ');
    vSql.Add('             ''    coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') as prd_descricao, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(tb_orcamento.orc_id, 0) '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''    end as agrupar_codigo, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then '''''''' '' || ');
    vSql.Add('             ''    end as agrupar_descricao, '' || ');
    vSql.Add('             ''    (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total(tb_orcamento_item.orci_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''', ');
    vSql.Add('                    tb_orcamento_item.orci_orcamento , tb_orcamento_item.orci_produto, ''''ORCAMENTO'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''    sum(coalesce(tb_orcamento_item.orci_quantidade,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''    sum(coalesce(tb_orcamento_item.orci_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''    coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_qtde, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''from tb_orcamento_item '' || ');
    vSql.Add('             ''   left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id) '' || ');
    vSql.Add('             ''   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa = tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcamento.orc_nota_fiscal) and (tb_nota_fiscal.nf_status <> ''''C'''') '' || ');
    vSql.Add('             ''   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_cliente.cli_empresa) and (tb_orcamento.ORC_cliente = tb_cliente.cli_id) '' || ');
    vSql.Add('             ''   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) '' || ');
    vSql.Add('             ''   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) '' || ');
    vSql.Add('             ''   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id) '' || ');
    vSql.Add('             ''   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''where '' || ');
    vSql.Add('             ''      (tb_orcamento_item.orci_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''   and (tb_orcamento_item.orci_produto > 0) '' || ');
    vSql.Add('             ''   and (tb_orcamento.orc_valor_total > 0) '' || ');
    vSql.Add('             ''   and ((tb_orcamento.orc_tipo_movimento = ''''V'''') or (tb_orcamento.orc_tipo_movimento = ''''O'''')) ''; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('        sql = sql || '' and  (tb_orcamento.orc_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')  ''; ');
    vSql.Add('      else ');
    vSql.Add('      if ((pstatus = ''F'') or (pstatus = ''I'')) then ');
    vSql.Add('        sql = sql || '' and  (tb_orcamento.orc_dt_faturamento between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      else ');
    vSql.Add('        sql = sql || '' and  (tb_orcamento.orc_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      if (pSistema = ''N'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and  ((tb_orcamento.orc_status = ''''F'''') or (tb_orcamento.orc_status = ''''I'''')) ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''I'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''I'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status <> ''''C'''') ''; ');
    vSql.Add('        sql = sql || ''  and not(coalesce(tb_nota_fiscal.nf_numero, 0) > 0) ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pSistema = ''S'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and  ((tb_orcamento.orc_status = ''''F'''') or (tb_orcamento.orc_status = ''''I'''')) ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''I'') then ');
    vSql.Add('          sql = sql || '' and   (tb_orcamento.orc_status = ''''I'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status <> ''''C'''') ''; ');
    vSql.Add('        sql = sql || '' and (coalesce(tb_nota_fiscal.nf_numero, 0) > 0) ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pSistema = ''T'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and  ((tb_orcamento.orc_status = ''''F'''') or (tb_orcamento.orc_status = ''''I'''')) ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''I'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''I'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status <> ''''C'''') ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || ''    and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento_item.orci_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento_item.orci_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || ''    and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRegiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || ''    and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (pBairroCliente <> '''') then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins; ');
    vSql.Add('      sql = sql || '' group by tb_orcamento_item.orci_empresa, tb_orcamento_item.orci_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, ');
    vSql.Add('                      agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, tb_orcamento_item.orci_orcamento ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'')  then sql = sql || '' order by pevi_item_total DESC''; ');
    vSql.Add('      if (pOrdem = ''QTDE'')   then sql = sql || '' order by pevi_quantidade DESC''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'')  then sql = sql || '' order by pevi_custo_total DESC''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');

    vSql.Add('  if ((pfilecf = ''S'') and (pStatus <> ''I'') and (pSistema <> ''S'')) then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select '' || ');
    vSql.Add('             ''    osi.osi_empresa, '' || ');
    vSql.Add('             ''    osi.osi_produto, '' || ');
    vSql.Add('             ''    coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') as prd_descricao, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(osi.osi_vendedor, 0) '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''    end as agrupar_codigo, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then '''''''' '' || ');
    vSql.Add('             ''    end as agrupar_descricao, '' || ');
    vSql.Add('             ''    (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total_nf(osi.osi_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''', osi.osi_ordem_servico, osi.osi_produto, ''''O.S'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''    sum(coalesce(osi.osi_quantidade,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''    sum(coalesce(osi.osi_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''    coalesce(prdt.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(prdt.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_qtde,  '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''from tb_ordem_servico_item osi '' || ');
    vSql.Add('             ''   left outer join tb_ordem_servico os on (osi.osi_empresa = os.os_empresa) and (osi.osi_ordem_servico = os.os_id) '' || ');
    vSql.Add('             ''   left outer join tb_cliente on (os.os_empresa = tb_cliente.cli_empresa) and (os.os_cliente = tb_cliente.cli_id) '' || ');
    vSql.Add('             ''   left outer join tb_vendedor on (osi.osi_empresa = tb_vendedor.vdr_empresa) and (osi.osi_vendedor = tb_vendedor.vdr_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto on (osi.osi_empresa = tb_produto.prd_empresa) and (osi.osi_produto = tb_produto.prd_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto_tributo prdt on (tb_produto.prd_empresa = prdt.prdt_empresa) and (tb_produto.prd_id = prdt.prdt_produto) '' || ');
    vSql.Add('             ''   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) '' || ');
    vSql.Add('             ''   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id) '' || ');
    vSql.Add('             ''   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)  '' || ');
    vSql.Add('             ''where '' || ');
    vSql.Add('             ''      (osi.osi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''   and (os.os_status <> ''''C'''') '' || ');
    vSql.Add('             ''   and (osi.osi_produto > 0) '' || ');
    vSql.Add('             ''   and (os.os_valor_total > 0) '' ; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('        sql = sql || '' and  (os.os_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')  ''; ');
    vSql.Add('      else ');
    vSql.Add('      if ((pstatus = ''F'') or (pstatus = ''E'')) then ');
    vSql.Add('        sql = sql || '' and (os.os_dt_faturamento between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      else ');
    vSql.Add('        sql = sql || '' and (os.os_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      if (pSistema = ''N'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and (os.os_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and ((os.os_status = ''''F'''') or (os.os_status = ''''E'''')) ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pSistema = ''T'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and (os.os_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and ((os.os_status = ''''F'''') or (os.os_status = ''''E'''')) ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (os.os_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (os.os_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pestado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRegiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (pBairroCliente <> '''') then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins; ');
    vSql.Add('      sql = sql || '' group by osi.osi_empresa, osi.osi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, osi.osi_ordem_servico ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'')  then sql = sql || '' order by pevi_item_total DESC  ''; ');
    vSql.Add('      if (pOrdem = ''QTDE'')   then sql = sql || '' order by pevi_quantidade DESC  ''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'')  then sql = sql || '' order by pevi_custo_total DESC ''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');

    vSql.Add('  if ((pfilped = ''S'') or (pfilpre = ''S'')) then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select '' || ');
    vSql.Add('             ''        tb_devolucao_item.devi_empresa, '' || ');
    vSql.Add('             ''        tb_devolucao_item.devi_produto, '' || ');
    vSql.Add('             ''        coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') as prd_descricao, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_devolucao.dev_vendedor, 0) '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''0''''  '' || ');
    vSql.Add('             ''        end as agrupar_codigo, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''''''  '' || ');
    vSql.Add('             ''        end as agrupar_descricao, '' || ');
    vSql.Add('             ''        sum(coalesce(0,0)) as devi_custo_total, '' || ');
    vSql.Add('             ''        sum(coalesce(0,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''        sum(coalesce(0,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_devolucao_item.devi_valor_total,0)) as devi_devolucao, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_devolucao_item.devi_quantidade,0)) as devi_qtde_devol, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_devolucao_item.devi_quantidade,0) * coalesce(tb_produto.prd_preco_custo,0)) as pevi_custo_devol  '' || ');
    vSql.Add('             ''    from tb_devolucao_item '' || ');
    vSql.Add('             ''       left outer join tb_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id) '' || ');
    vSql.Add('             ''       left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.cli_id) '' || ');
    vSql.Add('             ''       left outer join tb_vendedor on (tb_devolucao.dev_empresa = tb_vendedor.vdr_empresa) and (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id) '' || ');
    vSql.Add('             ''       left outer join tb_produto on (tb_devolucao_item.devi_empresa = tb_produto.prd_empresa) and (tb_devolucao_item.devi_produto = tb_produto.prd_id) '' || ');
    vSql.Add('             ''       left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) '' || ');
    vSql.Add('             ''       left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) '' || ');
    vSql.Add('             ''       left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id) '' || ');
    vSql.Add('             ''       left outer join tb_pedido_venda on (tb_devolucao.dev_empresa = tb_pedido_venda.pev_empresa) and (tb_devolucao.dev_pedido = tb_pedido_venda.pev_id) '' || ');
    vSql.Add('             ''       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) '' || ');
    vSql.Add('             ''       left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''       left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''       left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''    where '' || ');
    vSql.Add('             ''          (tb_devolucao_item.devi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''       and (tb_devolucao.dev_status <> ''''C'''') '' || ');
    vSql.Add('             ''       and (tb_devolucao_item.devi_produto > 0) '' || ');
    vSql.Add('             ''       and (tb_devolucao_item.devi_valor_total > 0) '' || ');
    vSql.Add('             ''       and (tb_devolucao.dev_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('             if ((pfilpre = ''S'') and (pfilpre = ''S'')) then ');
    vSql.Add('             begin ');
    vSql.Add('               sql = sql || '' and ((tb_devolucao.dev_origem = ''''P'''') or (tb_devolucao.dev_origem = ''''O'''')) ''; ');
    vSql.Add('               if (pSistema = ''S'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('               if (pSistema = ''N'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('             end ');
    vSql.Add('             else ');
    vSql.Add('             if (pfilped = ''S'') then ');
    vSql.Add('             begin ');
    vSql.Add('               sql = sql || ''       and (tb_devolucao.dev_origem = ''''P'''') ''; ');
    vSql.Add('               if (pSistema = ''S'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('               if (pSistema = ''N'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('             end ');
    vSql.Add('             else ');
    vSql.Add('             if (pfilpre = ''S'') then ');
    vSql.Add('             begin ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_origem = ''''O'''') ''; ');
    vSql.Add('               if (pSistema = ''S'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('               if (pSistema = ''N'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('             end ');
    vSql.Add('             if (pgrupo = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pgrupo > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('             if (psubgrupo = 0) then ');
    vSql.Add('                sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('              else ');
    vSql.Add('              if (psubgrupo > -1) then ');
    vSql.Add('                sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('             if (pMarca = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pMarca > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('              if (pproduto = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao_item.devi_produto is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pProduto > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao_item.devi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pCliente = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_cliente is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pCliente > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pVendedor = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_vendedor is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pVendedor > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pCidade = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pCidade > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pEstado = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pEstado > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pNatOp = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao is null) '' ; ');
    vSql.Add('             else ');
    vSql.Add('             if (pNatOp > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao = '' || cast(:pnatop as varchar(10)) || '')''; ');
    vSql.Add('             if (pGrupoCliente = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pGrupoCliente > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('             if (pRedeCliente = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pRedeCliente > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('             if (pRegiao = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pRegiao > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('             if (pBairroCliente <> '''') then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('             if (ppiscofins <> '''') then ');
    vSql.Add('               sql = sql || ppiscofins; ');
    vSql.Add('             sql = sql || '' group by tb_devolucao_item.devi_empresa, tb_devolucao_item.devi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai ''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');
    vSql.Add(' end ');

    UClassControleVersao.InserirScript(actScript142b.Caption, '1.1.0.42b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript142dExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL                                                            ');
    vSql.Add('     ADD NF_NFCE_NAO_EXPORTAR VARCHAR(1);                                       ');
    UClassControleVersao.InserirScript(actScript142d.Caption, '1.1.0.42d', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript142eExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' CREATE TABLE TB_CLIENTE_VEICULO (                                     ');
    vSql.Add('     CLIV_EMPRESA INTEGER NOT NULL,                                    ');
    vSql.Add('     CLIV_CLIENTE INTEGER NOT NULL,                                    ');
    vSql.Add('     CLIV_VEICULO INTEGER NOT NULL);                                   ');
    vSql.Add(' ALTER TABLE TB_CLIENTE_VEICULO                                        ');
    vSql.Add(' ADD CONSTRAINT PK_TB_CLIENTE_VEICULO                                  ');
    vSql.Add(' PRIMARY KEY (CLIV_EMPRESA,CLIV_CLIENTE,CLIV_VEICULO);                 ');
    vSql.Add(' ALTER TABLE TB_ORCAMENTO                                              ');
    vSql.Add('     ADD ORC_PLACA VARCHAR(8);                                         ');
    UClassControleVersao.InserirScript(actScript142e.Caption, '1.1.0.42e', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript142Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Add(' CREATE OR ALTER procedure SP_RELATORIO_PRODUTOS_VENDIDOS ( ');
    vSql.Add('     PSISTEMA varchar(1), ');
    vSql.Add('     PSTATUS varchar(1), ');
    vSql.Add('     PTIPO varchar(10), ');
    vSql.Add('     PORDEM varchar(10), ');
    vSql.Add('     PEMPRESA integer, ');
    vSql.Add('     PGRUPO integer, ');
    vSql.Add('     PSUBGRUPO integer, ');
    vSql.Add('     PMARCA integer, ');
    vSql.Add('     PPRODUTO integer, ');
    vSql.Add('     PCLIENTE integer, ');
    vSql.Add('     PVENDEDOR integer, ');
    vSql.Add('     PCIDADE integer, ');
    vSql.Add('     PESTADO integer, ');
    vSql.Add('     PNATOP integer, ');
    vSql.Add('     PGRUPOCLIENTE integer, ');
    vSql.Add('     PREDECLIENTE integer, ');
    vSql.Add('     PBAIRROCLIENTE varchar(80), ');
    vSql.Add('     PPISCOFINS varchar(5000), ');
    vSql.Add('     PCUSTO varchar(1), ');
    vSql.Add('     PREGIAO integer, ');
    vSql.Add('     PFILPED varchar(1), ');
    vSql.Add('     PFILPRE varchar(1), ');
    vSql.Add('     PFILECF varchar(1), ');
    vSql.Add('     PFILNFC varchar(1), ');
    vSql.Add('     PDATA_INICIAL date, ');
    vSql.Add('     PDATA_FINAL date) ');
    vSql.Add(' returns ( ');
    vSql.Add('     EMPRESA integer, ');
    vSql.Add('     PRODUTO integer, ');
    vSql.Add('     PRODUTO_DESCRICAO varchar(1000), ');
    vSql.Add('     AGRUPAR_CODIGO integer, ');
    vSql.Add('     AGRUPAR_DESCRICAO varchar(1000), ');
    vSql.Add('     CUSTO_TOTAL numeric(15,2), ');
    vSql.Add('     QUANTIDADE numeric(15,4), ');
    vSql.Add('     VENDA_TOTAL numeric(15,2), ');
    vSql.Add('     PIS numeric(15,2), ');
    vSql.Add('     COFINS numeric(15,2), ');
    vSql.Add('     VLR_DEVOLVIDO numeric(15,2), ');
    vSql.Add('     QTD_DEVOLVIDO numeric(15,4), ');
    vSql.Add('     CUSTO_DEVOLVIDO numeric(15,2)) ');
    vSql.Add(' as ');
    vSql.Add(' declare variable SQL varchar(10000); ');
    vSql.Add(' begin ');
    vSql.Add('   /* Procedure Text */ ');
    vSql.Add('   if ((pfilped = ''S'') and (pStatus <> ''I'')) then ');
    vSql.Add('   begin ');
    vSql.Add('       sql = ''select  '' || ');
    vSql.Add('             ''        tb_pedido_venda_item.pevi_empresa, '' || ');
    vSql.Add('             ''        tb_pedido_venda_item.pevi_produto, '' || ');
    vSql.Add('             ''        coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') AS prd_descricao, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''        When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''        When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''        When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''        When ''''VENDEDOR'''' Then coalesce(tb_pedido_venda.pev_vendedor, 0) '' || ');
    vSql.Add('             ''        When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''        When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''        end as agrupar_codigo, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''        When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''')  '' || ');
    vSql.Add('             ''        When ''''SEM QUEBRA'''' Then '''''''' '' || ');
    vSql.Add('             ''        end as agrupar_descricao, '' || ');
    vSql.Add('             ''        (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total(tb_pedido_venda_item.pevi_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''', ');
    vSql.Add('                       tb_pedido_venda_item.pevi_pedido_venda, tb_pedido_venda_item.pevi_produto, ''''VENDA'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_pedido_venda_item.pevi_quantidade,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_pedido_venda_item.pevi_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_qtde,  '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''    from tb_pedido_venda_item '' || ');
    vSql.Add('             ''       left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)'' || ');
    vSql.Add('             ''       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa)'' || ');
    vSql.Add('             ''       left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'' || ');
    vSql.Add('             ''       left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)'' || ');
    vSql.Add('             ''       left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)'' || ');
    vSql.Add('             ''       left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)'' || ');
    vSql.Add('             ''       left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''       left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''       left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''    where '' || ');
    vSql.Add('             ''          (tb_pedido_venda_item.pevi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''       and  (tb_pedido_venda.pev_status <> ''''C'''') '' || ');
    vSql.Add('             ''       and  (tb_pedido_venda_item.pevi_produto > 0) '' || ');
    vSql.Add('             ''       and  (tb_pedido_venda_item.pevi_valor_total > 0) ''; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || ''  and ((tb_pedido_venda.pev_status = ''''A'''') or (tb_pedido_venda.pev_status = ''''G'''') or (tb_pedido_venda.pev_status = ''''B'''')) '' || ');
    vSql.Add('                     ''  and (tb_pedido_venda.pev_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pstatus = ''F'') then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_status = ''''F'''') and (tb_pedido_venda.pev_dt_faturamento between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      else ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_status <> ''''C'''') and (tb_pedido_venda.pev_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('       if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda_item.pevi_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda_item.pevi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pNatOp = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pNatOp > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao = '' || cast(:pnatop as varchar(10)) || '')''; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pSistema = ''S'') then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pSistema = ''N'') then ');
    vSql.Add('        sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pregiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (pBairroCliente <> '''') then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins;   ');
    vSql.Add('      sql = sql || '' group by tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, ');
    vSql.Add('                      agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, tb_pedido_venda_item.pevi_pedido_venda ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'') then sql = sql || '' order by pevi_item_total DESC''; ');
    vSql.Add('      if (pOrdem = ''QTDE'') then sql = sql || '' order by pevi_quantidade DESC''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'') then sql = sql || '' order by pevi_custo_total DESC''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');

    vSql.Add('  if ((pfilnfc = ''S'') and (pStatus <> ''I'')) then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select  '' || ');
    vSql.Add('             ''        tb_nota_fiscal_item.nfi_empresa, '' || ');
    vSql.Add('             ''        tb_nota_fiscal_item.nfi_produto, '' || ');
    vSql.Add('             ''        coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') AS prd_descricao,  '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_nota_fiscal.nf_vendedor, 0) '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''        end as agrupar_codigo, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''''''  '' || ');
    vSql.Add('             ''        end as agrupar_descricao, '' || ');
    vSql.Add('             ''        (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total_nf(tb_nota_fiscal_item.nfi_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''',  ');
    vSql.Add('                       tb_nota_fiscal_item.nfi_nota_fiscal, tb_nota_fiscal_item.nfi_produto, ''''NOTA'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_nota_fiscal_item.nfi_quantidade,0)) as pevi_quantidade,  '' || ');
    vSql.Add('             ''        sum(coalesce(tb_nota_fiscal_item.nfi_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_qtde,  '' || ');
    vSql.Add('             ''        coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''    from tb_nota_fiscal_item '' || ');
    vSql.Add('             ''       left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)'' || ');
    vSql.Add('             ''       left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa)'' || ');
    vSql.Add('             ''       left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)'' || ');
    vSql.Add('             ''       left outer join tb_vendedor on (tb_nota_fiscal.nf_empresa = tb_vendedor.vdr_empresa) and (tb_nota_fiscal.nf_vendedor = tb_vendedor.vdr_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)'' || ');
    vSql.Add('             ''       left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)'' || ');
    vSql.Add('             ''       left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)'' || ');
    vSql.Add('             ''       left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)'' || ');
    vSql.Add('             ''       left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''       left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''       left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''    where '' || ');
    vSql.Add('             ''          (tb_nota_fiscal_item.nfi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''       and (tb_nota_fiscal_item.nfi_produto > 0) '' || ');
    vSql.Add('             ''       and (tb_nota_fiscal_item.nfi_valor_total > 0) '' || ');
    vSql.Add('             ''       and (tb_nota_fiscal.nf_modelo = ''''65'''') ''; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || '' and  ((tb_nota_fiscal.nf_status <> ''''T'''') and (tb_nota_fiscal.nf_status <> ''''E'''') and (tb_nota_fiscal.nf_status <> ''''C'''')) '' || ');
    vSql.Add('                     '' and  (tb_nota_fiscal.nf_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pstatus = ''F'') then ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || '' and  (((tb_nota_fiscal.nf_status = ''''T'''') or (tb_nota_fiscal.nf_status <> ''''E'''')) and (tb_nota_fiscal.nf_status <> ''''C'''')) '' || ');
    vSql.Add('                     '' and  (tb_nota_fiscal.nf_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      begin ');
    vSql.Add('        sql = sql || '' and  (tb_nota_fiscal.nf_status <> ''''C'''') '' || ');
    vSql.Add('                     '' and  (tb_nota_fiscal.nf_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('       if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal_item.nfi_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal_item.nfi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pNatOp = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_natureza_operacao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pNatOp > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_nota_fiscal.nf_natureza_operacao = '' || cast(:pnatop as varchar(10)) || '')''; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRegiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins; ');
    vSql.Add('      sql = sql || '' group by tb_nota_fiscal_item.nfi_empresa, tb_nota_fiscal_item.nfi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, ');
    vSql.Add('                      agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, tb_nota_fiscal_item.nfi_nota_fiscal ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'') then sql = sql || '' order by pevi_item_total DESC''; ');
    vSql.Add('      if (pOrdem = ''QTDE'') then sql = sql || '' order by pevi_quantidade DESC''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'') then sql = sql || '' order by pevi_custo_total DESC''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');
    vSql.Add('  if (pfilpre = ''S'') then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select '' || ');
    vSql.Add('             ''    tb_orcamento_item.orci_empresa, '' || ');
    vSql.Add('             ''    tb_orcamento_item.orci_produto, '' || ');
    vSql.Add('             ''    coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') as prd_descricao, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(tb_orcamento.orc_id, 0) '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''    end as agrupar_codigo, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then '''''''' '' || ');
    vSql.Add('             ''    end as agrupar_descricao, '' || ');
    vSql.Add('             ''    (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total(tb_orcamento_item.orci_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''', ');
    vSql.Add('                    tb_orcamento_item.orci_orcamento , tb_orcamento_item.orci_produto, ''''ORCAMENTO'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''    sum(coalesce(tb_orcamento_item.orci_quantidade,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''    sum(coalesce(tb_orcamento_item.orci_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''    coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_qtde, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''from tb_orcamento_item '' || ');
    vSql.Add('             ''   left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id) '' || ');
    vSql.Add('             ''   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa = tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcamento.orc_nota_fiscal) and (tb_nota_fiscal.nf_status <> ''''C'''') '' || ');
    vSql.Add('             ''   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_cliente.cli_empresa) and (tb_orcamento.ORC_cliente = tb_cliente.cli_id) '' || ');
    vSql.Add('             ''   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) '' || ');
    vSql.Add('             ''   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) '' || ');
    vSql.Add('             ''   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id) '' || ');
    vSql.Add('             ''   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''where '' || ');
    vSql.Add('             ''      (tb_orcamento_item.orci_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''   and (tb_orcamento_item.orci_produto > 0) '' || ');
    vSql.Add('             ''   and (tb_orcamento.orc_valor_total > 0) '' || ');
    vSql.Add('             ''   and ((tb_orcamento.orc_tipo_movimento = ''''V'''') or (tb_orcamento.orc_tipo_movimento = ''''O'''')) ''; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('        sql = sql || '' and  (tb_orcamento.orc_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')  ''; ');
    vSql.Add('      else ');
    vSql.Add('      if ((pstatus = ''F'') or (pstatus = ''I'')) then ');
    vSql.Add('        sql = sql || '' and  (tb_orcamento.orc_dt_faturamento between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      else ');
    vSql.Add('        sql = sql || '' and  (tb_orcamento.orc_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      if (pSistema = ''N'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''F'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''I'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''I'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status <> ''''C'''') ''; ');
    vSql.Add('        sql = sql || ''  and not(coalesce(tb_nota_fiscal.nf_numero, 0) > 0) ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pSistema = ''S'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''F'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''I'') then ');
    vSql.Add('          sql = sql || '' and   (tb_orcamento.orc_status = ''''I'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status <> ''''C'''') ''; ');
    vSql.Add('        sql = sql || '' and (coalesce(tb_nota_fiscal.nf_numero, 0) > 0) ''; ');
    vSql.Add('      end ');
    vSql.Add('      else ');
    vSql.Add('      if (pSistema = ''T'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and  (tb_orcamento.orc_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and  ((tb_orcamento.orc_status = ''''F'''') or (tb_orcamento.orc_status = ''''I'''')) ''; ');
    vSql.Add('        else ');
    vSql.Add('          sql = sql || '' and  ((tb_orcamento.orc_status <> ''''C'''') and (tb_orcamento.orc_status = ''''I'''')) ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || ''    and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento_item.orci_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento_item.orci_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_orcamento.orc_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || ''    and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRegiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || ''    and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (pBairroCliente <> '''') then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins; ');
    vSql.Add('      sql = sql || '' group by tb_orcamento_item.orci_empresa, tb_orcamento_item.orci_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, ');
    vSql.Add('                      agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, tb_orcamento_item.orci_orcamento ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'')  then sql = sql || '' order by pevi_item_total DESC''; ');
    vSql.Add('      if (pOrdem = ''QTDE'')   then sql = sql || '' order by pevi_quantidade DESC''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'')  then sql = sql || '' order by pevi_custo_total DESC''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');

    vSql.Add('  if ((pfilecf = ''S'') and (pStatus <> ''I'') and (pSistema <> ''S'')) then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select '' || ');
    vSql.Add('             ''    osi.osi_empresa, '' || ');
    vSql.Add('             ''    osi.osi_produto, '' || ');
    vSql.Add('             ''    coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') as prd_descricao, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(osi.osi_vendedor, 0) '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then ''''0'''' '' || ');
    vSql.Add('             ''    end as agrupar_codigo, '' || ');
    vSql.Add('             ''    case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                   When ''''SEM QUEBRA'''' Then '''''''' '' || ');
    vSql.Add('             ''    end as agrupar_descricao, '' || ');
    vSql.Add('             ''    (select Sum(coalesce(pvalor, 0)) from sp_retorna_custo_total_nf(osi.osi_empresa, '''''' || cast(:pcusto as varchar(1)) || '''''', osi.osi_ordem_servico, osi.osi_produto, ''''O.S'''')) as pevi_custo_total, '' || ');
    vSql.Add('             ''    sum(coalesce(osi.osi_quantidade,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''    sum(coalesce(osi.osi_valor_total,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''    coalesce(prdt.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(prdt.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_devolvido, '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_qtde,  '' || ');
    vSql.Add('             ''    coalesce(0, 0) as pevi_custo_devolvido  '' || ');
    vSql.Add('             ''from tb_ordem_servico_item osi '' || ');
    vSql.Add('             ''   left outer join tb_ordem_servico os on (osi.osi_empresa = os.os_empresa) and (osi.osi_ordem_servico = os.os_id) '' || ');
    vSql.Add('             ''   left outer join tb_cliente on (os.os_empresa = tb_cliente.cli_empresa) and (os.os_cliente = tb_cliente.cli_id) '' || ');
    vSql.Add('             ''   left outer join tb_vendedor on (osi.osi_empresa = tb_vendedor.vdr_empresa) and (osi.osi_vendedor = tb_vendedor.vdr_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto on (osi.osi_empresa = tb_produto.prd_empresa) and (osi.osi_produto = tb_produto.prd_id) '' || ');
    vSql.Add('             ''   left outer join tb_produto_tributo prdt on (tb_produto.prd_empresa = prdt.prdt_empresa) and (tb_produto.prd_id = prdt.prdt_produto) '' || ');
    vSql.Add('             ''   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) '' || ');
    vSql.Add('             ''   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id) '' || ');
    vSql.Add('             ''   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)  '' || ');
    vSql.Add('             ''where '' || ');
    vSql.Add('             ''      (osi.osi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''   and (os.os_status <> ''''C'''') '' || ');
    vSql.Add('             ''   and (osi.osi_produto > 0) '' || ');
    vSql.Add('             ''   and (os.os_valor_total > 0) '' ; ');
    vSql.Add('      if (pstatus = ''A'') then ');
    vSql.Add('        sql = sql || '' and  (os.os_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')  ''; ');
    vSql.Add('      else ');
    vSql.Add('      if ((pstatus = ''F'') or (pstatus = ''E'')) then ');
    vSql.Add('        sql = sql || '' and (os.os_dt_faturamento between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      else ');
    vSql.Add('        sql = sql || '' and (os.os_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''')   ''; ');
    vSql.Add('      if (pSistema = ''N'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and (os.os_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and ((os.os_status = ''''F'''') or (os.os_status = ''''E'''')) ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pSistema = ''T'') then ');
    vSql.Add('      begin ');
    vSql.Add('        if (pstatus = ''A'') then ');
    vSql.Add('          sql = sql || '' and (os.os_status = ''''D'''') ''; ');
    vSql.Add('        else ');
    vSql.Add('        if (pstatus = ''F'') then ');
    vSql.Add('          sql = sql || '' and ((os.os_status = ''''F'''') or (os.os_status = ''''E'''')) ''; ');
    vSql.Add('      end ');
    vSql.Add('      if (pgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (psubgrupo = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (psubgrupo > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('      if (pMarca = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pMarca > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pproduto = 0) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_produto is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pProduto > -1) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (os.os_cliente is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (os.os_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pVendedor = 0) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_vendedor is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pVendedor > -1) then ');
    vSql.Add('        sql = sql || '' and (osi.osi_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pCidade = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pCidade > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pEstado = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pEstado > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_estado.est_id = '' || cast(:pestado as varchar(10)) || '')'' ; ');
    vSql.Add('      if (pGrupoCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pGrupoCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRedeCliente = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRedeCliente > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('      if (pRegiao = 0) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('      else ');
    vSql.Add('      if (pRegiao > -1) then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRegiao as varchar(10)) || '')''; ');
    vSql.Add('      if (pBairroCliente <> '''') then ');
    vSql.Add('        sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('      if (ppiscofins <> '''') then ');
    vSql.Add('        sql = sql || ppiscofins; ');
    vSql.Add('      sql = sql || '' group by osi.osi_empresa, osi.osi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai, osi.osi_ordem_servico ''; ');
    vSql.Add('      if (pOrdem = ''VENDA'')  then sql = sql || '' order by pevi_item_total DESC  ''; ');
    vSql.Add('      if (pOrdem = ''QTDE'')   then sql = sql || '' order by pevi_quantidade DESC  ''; ');
    vSql.Add('      if (pOrdem = ''CUSTO'')  then sql = sql || '' order by pevi_custo_total DESC ''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');

    vSql.Add('  if ((pfilped = ''S'') or (pfilpre = ''S'')) then ');
    vSql.Add('  begin ');
    vSql.Add('      sql =  ''select '' || ');
    vSql.Add('             ''        tb_devolucao_item.devi_empresa, '' || ');
    vSql.Add('             ''        tb_devolucao_item.devi_produto, '' || ');
    vSql.Add('             ''        coalesce(tb_produto.prd_descricao, ''''NAO INFORMADO'''') as prd_descricao, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_produto.prd_grupo, 0) '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_produto.prd_marca, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cliente.cli_cidade, 0) '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_id, 0) '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_devolucao.dev_vendedor, 0) '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_cliente.cli_regiao, 0) '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''0''''  '' || ');
    vSql.Add('             ''        end as agrupar_codigo, '' || ');
    vSql.Add('             ''        case '''''' || cast(:pTipo as varchar(10)) || '''''' When ''''GRUPO'''' Then coalesce(tb_prod_grupo.pgru_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''MARCA'''' Then coalesce(tb_prod_marca.pmar_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CIDADE'''' Then coalesce(tb_cidade.cid_nome || '''' - '''' || tb_estado.est_sigla, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''CLIENTE'''' Then coalesce(tb_cliente.cli_rsocial_nome, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''VENDEDOR'''' Then coalesce(tb_vendedor.vdr_fantasia_apelido, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''REGIAO'''' Then coalesce(tb_regiao.reg_descricao, ''''NAO INFORMADO'''') '' || ');
    vSql.Add('             ''                                                       When ''''SEM QUEBRA'''' Then ''''''''  '' || ');
    vSql.Add('             ''        end as agrupar_descricao, '' || ');
    vSql.Add('             ''        sum(coalesce(0,0)) as devi_custo_total, '' || ');
    vSql.Add('             ''        sum(coalesce(0,0)) as pevi_quantidade, '' || ');
    vSql.Add('             ''        sum(coalesce(0,0)) as pevi_item_total, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) as prdt_pis_aliq_sai, '' || ');
    vSql.Add('             ''        coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0) as prdt_confins_aliq_sai, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_devolucao_item.devi_valor_total,0)) as devi_devolucao, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_devolucao_item.devi_quantidade,0)) as devi_qtde_devol, '' || ');
    vSql.Add('             ''        sum(coalesce(tb_devolucao_item.devi_quantidade,0) * coalesce(tb_produto.prd_preco_custo,0)) as pevi_custo_devol  '' || ');
    vSql.Add('             ''    from tb_devolucao_item '' || ');
    vSql.Add('             ''       left outer join tb_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id) '' || ');
    vSql.Add('             ''       left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.cli_id) '' || ');
    vSql.Add('             ''       left outer join tb_vendedor on (tb_devolucao.dev_empresa = tb_vendedor.vdr_empresa) and (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id) '' || ');
    vSql.Add('             ''       left outer join tb_produto on (tb_devolucao_item.devi_empresa = tb_produto.prd_empresa) and (tb_devolucao_item.devi_produto = tb_produto.prd_id) '' || ');
    vSql.Add('             ''       left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) '' || ');
    vSql.Add('             ''       left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) '' || ');
    vSql.Add('             ''       left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id) '' || ');
    vSql.Add('             ''       left outer join tb_pedido_venda on (tb_devolucao.dev_empresa = tb_pedido_venda.pev_empresa) and (tb_devolucao.dev_pedido = tb_pedido_venda.pev_id) '' || ');
    vSql.Add('             ''       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) '' || ');
    vSql.Add('             ''       left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id) '' || ');
    vSql.Add('             ''       left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id) '' || ');
    vSql.Add('             ''       left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) '' || ');
    vSql.Add('             ''    where '' || ');
    vSql.Add('             ''          (tb_devolucao_item.devi_empresa = '' || cast(:pempresa as varchar(6)) || '') '' || ');
    vSql.Add('             ''       and (tb_devolucao.dev_status <> ''''C'''') '' || ');
    vSql.Add('             ''       and (tb_devolucao_item.devi_produto > 0) '' || ');
    vSql.Add('             ''       and (tb_devolucao_item.devi_valor_total > 0) '' || ');
    vSql.Add('             ''       and (tb_devolucao.dev_dt_emissao between '''''' || cast(:pdata_inicial as varchar(10)) || '''''' and '''''' || cast(:pdata_final as varchar(10)) || '''''') ''; ');
    vSql.Add('             if ((pfilpre = ''S'') and (pfilpre = ''S'')) then ');
    vSql.Add('             begin ');
    vSql.Add('               sql = sql || '' and ((tb_devolucao.dev_origem = ''''P'''') or (tb_devolucao.dev_origem = ''''O'''')) ''; ');
    vSql.Add('               if (pSistema = ''S'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('               if (pSistema = ''N'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('             end ');
    vSql.Add('             else ');
    vSql.Add('             if (pfilped = ''S'') then ');
    vSql.Add('             begin ');
    vSql.Add('               sql = sql || ''       and (tb_devolucao.dev_origem = ''''P'''') ''; ');
    vSql.Add('               if (pSistema = ''S'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('               if (pSistema = ''N'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('             end ');
    vSql.Add('             else ');
    vSql.Add('             if (pfilpre = ''S'') then ');
    vSql.Add('             begin ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_origem = ''''O'''') ''; ');
    vSql.Add('               if (pSistema = ''S'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal > 0)''; ');
    vSql.Add('               if (pSistema = ''N'') then ');
    vSql.Add('                 sql = sql || '' and (tb_pedido_venda.pev_nota_fiscal is Null)''; ');
    vSql.Add('             end ');
    vSql.Add('             if (pgrupo = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_grupo is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pgrupo > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_grupo = '' || cast(:pgrupo as varchar(10)) || '')''; ');
    vSql.Add('             if (psubgrupo = 0) then ');
    vSql.Add('                sql = sql || '' and (tb_produto.prd_subgrupo is null)''; ');
    vSql.Add('              else ');
    vSql.Add('              if (psubgrupo > -1) then ');
    vSql.Add('                sql = sql || '' and (tb_produto.prd_subgrupo = '' || cast(:psubgrupo as varchar(10)) || '')''; ');
    vSql.Add('             if (pMarca = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_marca is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pMarca > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_produto.prd_marca = '' || cast(:pmarca as varchar(10)) || '')'' ; ');
    vSql.Add('              if (pproduto = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao_item.devi_produto is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pProduto > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao_item.devi_produto = '' || cast(:pproduto as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pCliente = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_cliente is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pCliente > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_cliente = '' || cast(:pcliente as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pVendedor = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_vendedor is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pVendedor > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_devolucao.dev_vendedor = '' || cast(:pvendedor as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pCidade = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_cidade is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pCidade > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_cidade = '' || cast(:pcidade as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pEstado = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_estado.est_id is null)''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pEstado > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_estado.est_id = '' || cast(:pEstado as varchar(10)) || '')'' ; ');
    vSql.Add('             if (pNatOp = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao is null) '' ; ');
    vSql.Add('             else ');
    vSql.Add('             if (pNatOp > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_pedido_venda.pev_natureza_operacao = '' || cast(:pnatop as varchar(10)) || '')''; ');
    vSql.Add('             if (pGrupoCliente = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_grupo is null) ''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pGrupoCliente > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_grupo = '' || cast(:pGrupoCliente as varchar(10)) || '')''; ');
    vSql.Add('             if (pRedeCliente = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_rede is null) ''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pRedeCliente > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_rede = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('             if (pRegiao = 0) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_regiao is null) ''; ');
    vSql.Add('             else ');
    vSql.Add('             if (pRegiao > -1) then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_regiao = '' || cast(:pRedeCliente as varchar(10)) || '')''; ');
    vSql.Add('             if (pBairroCliente <> '''') then ');
    vSql.Add('               sql = sql || '' and (tb_cliente.cli_bairro = '''''' || :pBairroCliente || '''''')''; ');
    vSql.Add('             if (ppiscofins <> '''') then ');
    vSql.Add('               sql = sql || ppiscofins; ');
    vSql.Add('             sql = sql || '' group by tb_devolucao_item.devi_empresa, tb_devolucao_item.devi_produto, tb_produto.prd_descricao, tb_produto.prd_preco_custo, agrupar_codigo, agrupar_descricao, prdt_pis_aliq_sai, prdt_confins_aliq_sai ''; ');
    vSql.Add('      for execute statement sql ');
    vSql.Add('        into :empresa, ');
    vSql.Add('             :produto, ');
    vSql.Add('             :produto_descricao, ');
    vSql.Add('             :agrupar_codigo, ');
    vSql.Add('             :agrupar_descricao, ');
    vSql.Add('             :custo_total, ');
    vSql.Add('             :quantidade, ');
    vSql.Add('             :venda_total, ');
    vSql.Add('             :pis, ');
    vSql.Add('             :cofins, ');
    vSql.Add('             :vlr_devolvido, ');
    vSql.Add('             :qtd_devolvido, ');
    vSql.Add('             :custo_devolvido ');
    vSql.Add('      do ');
    vSql.Add('      begin ');
    vSql.Add('       suspend; ');
    vSql.Add('      end ');
    vSql.Add('  end ');
    vSql.Add(' end ');

//    vSql.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    UClassControleVersao.InserirScript(actScript142.Caption, '1.1.0.42', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript143Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL_ITEM                                                    ');
    vSql.Add('   ADD NFI_ICMS_ST_MOD_BC INTEGER,                                                  ');
    vSql.Add('   ADD NFI_ICMS_ST_BC_FIXO NUMERIC(15,2);                                           ');
    vSql.Add(' ALTER TABLE TB_TROCA                                                               ');
    vSql.Add('   ADD TRC_MOVIMENTAR VARCHAR(1);                                                   ');
    UClassControleVersao.InserirScript(actScript143.Caption, '1.1.0.43', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript144aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_FORMA_PAGTO                                                         ');
    vSql.Add('   ADD FPG_USAR_AUTO VARCHAR(1);                                                    ');
    UClassControleVersao.InserirScript(actScript144a.Caption, '1.1.0.44a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript144bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_NCM_TRIBUTO                                                         ');
    vSql.Add('   ADD NCMT_IPI_CST VARCHAR(2),                                                     ');
    vSql.Add('   ADD NCMT_IPI_ALIQ NUMERIC(15,2);                                                 ');
    UClassControleVersao.InserirScript(actScript144b.Caption, '1.1.0.44b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript144cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_NUTRICIONAL                                                 ');
    vSql.Add('   ADD PRDN_INFORMACAO_EXTRA VARCHAR(2500);                                         ');
    UClassControleVersao.InserirScript(actScript144c.Caption, '1.1.0.44c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript144dExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PRODUTO                                                             ');
    vSql.Add('   ADD PRD_RET VARCHAR(1);                                                          ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL_ITEM                                                    ');
    vSql.Add('   ADD NFI_RET VARCHAR(1);                                                          ');
    UClassControleVersao.InserirScript(actScript144d.Caption, '1.1.0.44d', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript144eExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                        ');
    vSql.Add('   ADD EMPN_NFCE_IMPRIMIR_GRAVAR VARCHAR(1);                                        ');
    UClassControleVersao.InserirScript(actScript144e.Caption, '1.1.0.44e', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript144Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_COMISSAO_VEND_CONFIG                                                ');
    vSql.Add('   ADD CVC_MANUAL VARCHAR(1);                                                       ');
    UClassControleVersao.InserirScript(actScript144.Caption, '1.1.0.44', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PRODUTO                                                             ');
    vSql.Add('   ADD PRD_RET_BASE_CFINAL_FORA NUMERIC(15,2),                                      ');
    vSql.Add('   ADD PRD_RET_BASE_REVENDA_FORA NUMERIC(15,2),                                     ');
    vSql.Add('   ADD PRD_RET_BASE_CFINAL_DENTRO NUMERIC(15,2),                                    ');
    vSql.Add('   ADD PRD_RET_BASE_REVENDA_DENTRO NUMERIC(15,2);                                   ');
    UClassControleVersao.InserirScript(actScript145a.Caption, '1.1.0.45a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' CREATE TABLE TB_MOV_PRODUTO_CONF (                                                 ');
    vSql.Add('     MVPC_EMPRESA INTEGER,                                                          ');
    vSql.Add('     MVPC_VALIDAR_ESTOQUE VARCHAR(1),                                               ');
    vSql.Add('     MVPC_QUAL_PRECO VARCHAR(1))                                                    ');
    UClassControleVersao.InserirScript(actScript145b.Caption, '1.1.0.45b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PDV_ITEM                                                            ');
    vSql.Add('     ADD PDV_ITEM_RET VARCHAR(1);                                                   ');
    vSql.Add(' CREATE TABLE TB_VITRINE (                                                          ');
    vSql.Add('    VIT_EMPRESA INTEGER NOT NULL,                                                   ');
    vSql.Add('    VIT_ID INTEGER NOT NULL,                                                        ');
    vSql.Add('    VIT_DT_EMISSAO DATE,                                                            ');
    vSql.Add('    VIT_USUARIO INTEGER);                                                           ');
    vSql.Add(' CREATE TABLE TB_VITRINE_ITENS (                                                    ');
    vSql.Add('    VITI_EMPRESA INTEGER NOT NULL,                                                  ');
    vSql.Add('    VITI_VITRINE INTEGER NOT NULL,                                                  ');
    vSql.Add('    VITI_SEQUENCIAL INTEGER NOT NULL,                                               ');
    vSql.Add('    VITI_PRODUTO INTEGER,                                                           ');
    vSql.Add('    VITI_QTDE NUMERIC(15,2));                                                       ');
    vSql.Add(' ALTER TABLE TB_VITRINE                                                             ');
    vSql.Add('    ADD CONSTRAINT PK_TB_VITRINE                                                    ');
    vSql.Add('    PRIMARY KEY (VIT_EMPRESA,VIT_ID);                                               ');
    vSql.Add(' ALTER TABLE TB_VITRINE_ITENS                                                       ');
    vSql.Add('    ADD CONSTRAINT PK_TB_VITRINE_ITENS                                              ');
    vSql.Add('    PRIMARY KEY (VITI_EMPRESA,VITI_VITRINE,VITI_SEQUENCIAL);                        ');
    UClassControleVersao.InserirScript(actScript145c.Caption, '1.1.0.45c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145dExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PDV_ITEM                                                            ');
    vSql.Add('   ADD PDV_ITEM_BASE_FIN NUMERIC(15,6);                                             ');
    UClassControleVersao.InserirScript(actScript145d.Caption, '1.1.0.45d', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145eExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_VITRINE                                                             ');
    vSql.Add('   ADD VIT_STATUS VARCHAR(1);                                                       ');
    vSql.Add(' ALTER TABLE TB_VITRINE_ITENS                                                       ');
    vSql.Add('   ADD VITI_ORIGEM VARCHAR(30),                                                     ');
    vSql.Add('   ADD VITI_ID_ORIGEM INTEGER;                                                      ');
    UClassControleVersao.InserirScript(actScript145e.Caption, '1.1.0.45e', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PDV_ITEM                                                            ');
    vSql.Add('   ADD PDV_BASE_ITEM NUMERIC(15,4);                                                 ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL_ITEM                                                    ');
    vSql.Add('   ADD NFI_QTDE_TRIB NUMERIC(15,6),                                                 ');
    vSql.Add('   ADD NFI_QTDE_TRIB_UN NUMERIC(15,6),                                              ');
    vSql.Add('   ADD NFI_VALOR_UNIT_TRIB NUMERIC(15,10),                                          ');
    vSql.Add('   ADD NFI_UNIDADE_TRIB VARCHAR(6);                                                 ');

    UClassControleVersao.InserirScript(actScript145.Caption, '1.1.0.45', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145fExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                                         ');
    vSql.Add('   ADD HSPC_TEMPO_ATUALIZACAO INTEGER;                                              ');
    vSql.Add(' ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                             ');
    vSql.Add('   ADD FCG_POR_DATA VARCHAR(1);                                                     ');
    UClassControleVersao.InserirScript(actScript145f.Caption, '1.1.0.45f', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript145gExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                 ');
    vSql.Add('   ADD ECF_BAIXAR_COMPOSICAO VARCHAR(1);                                            ');
    UClassControleVersao.InserirScript(actScript145g.Caption, '1.1.0.45g', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript146Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE tb_pdv_item                                                            ');
    vSql.Add('   ADD PDV_ITEM_FATOR_CONVERSAO VARCHAR(1),                                         ');
    vSql.Add('   ADD PDV_ITEM_QTDE_CONVERSAO  NUMERIC(15,4),                                      ');
    vSql.Add('   ADD PDV_ITEM_QTDE_ESTOQUE NUMERIC(15,4);                                         ');
    UClassControleVersao.InserirScript(actScript146.Caption, '1.1.0.46', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript147aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add('    DROP PROCEDURE SP_REC_JUROS_ABERTO;                                                ');
    vSql.Add(' CREATE OR ALTER procedure SP_REC_JUROS_ABERTO (                                       ');
    vSql.Add('     EMPRESA integer,                                                                  ');
    vSql.Add('     RECEBIMENTO integer,                                                              ');
    vSql.Add('     data date)                                                                        ');
    vSql.Add(' returns (                                                                             ');
    vSql.Add('     VALOR_JUROS numeric(15,2))                                                        ');
    vSql.Add(' as                                                                                    ');
    vSql.Add(' declare variable VALOR_ABERTO numeric(15,2);                                          ');
    vSql.Add(' declare variable ABERTO varchar(1);                                                   ');
    vSql.Add(' declare variable DIAS_ATRASO integer;                                                 ');
    vSql.Add(' declare variable JUROS numeric(15,2);                                                 ');
    vSql.Add(' declare variable VENCIMENTO date;                                                     ');
    vSql.Add(' declare variable PROXIMO_DIA_UTIL date;                                               ');
    vSql.Add(' begin                                                                                 ');
    vSql.Add('   valor_juros = 0;                                                                    ');
    vSql.Add('   select                                                                              ');
    vSql.Add('     (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)),                                                                  ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''B'' then (select first 1                                                                                         ');
    vSql.Add('                                                                              case when tb_recebimento_item.rit_acao = ''IN'' then tb_rec.rec_dt_vencimento                            ');
    vSql.Add('                                                                                                                            else tb_recebimento_item.rit_dt_acao                       ');
    vSql.Add('                                                                              end as rit_dt_acao                                                                                       ');
    vSql.Add('                                                                              from tb_recebimento_item                                                                                 ');
    vSql.Add('                                                                              left outer join tb_recebimento tb_rec on (tb_recebimento_item.rit_empresa = tb_rec.rec_empresa) and      ');
    vSql.Add('                                                                                                                       (tb_recebimento_item.rit_recebimento = tb_rec.rec_id)           ');
    vSql.Add('                                                                              where                                                                                                    ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_empresa = :empresa) and                                                         ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_recebimento = :recebimento)                                                     ');
    vSql.Add('                                                                              order by  tb_recebimento_item.rit_dt_acao desc)                                                          ');
    vSql.Add('                                                                        else tb_recebimento.rec_dt_vencimento                                                                          ');
    vSql.Add('     end as rec_dt_vencimento,                                                                                                                                                         ');
    vSql.Add('     tb_recebimento.rec_aberto,                                                                                                                                                        ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''B'' then (select first 1                                                                                         ');
    vSql.Add('                                                                              case when tb_recebimento_item.rit_acao = ''IN'' then (:data - tb_recebimento.rec_dt_vencimento)          ');
    vSql.Add('                                                                                                                            else (:data - tb_recebimento_item.rit_dt_acao)             ');
    vSql.Add('                                                                              end as rit_dt_acao                                                                                       ');
    vSql.Add('                                                                                                                                                                                       ');
    vSql.Add('                                                                                                                                                                                       ');
    vSql.Add('                                                                              from tb_recebimento_item                                                                                 ');
    vSql.Add('                                                                              left outer join tb_recebimento tb_rec on (tb_recebimento_item.rit_empresa = tb_rec.rec_empresa) and      ');
    vSql.Add('                                                                                                                       (tb_recebimento_item.rit_recebimento = tb_rec.rec_id)           ');
    vSql.Add('                                                                                                                                                                                       ');
    vSql.Add('                                                                              where                                                                                                    ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_empresa = :empresa) and                                                         ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_recebimento = :recebimento)                                                     ');
    vSql.Add('                                                                              order by  tb_recebimento_item.rit_dt_acao desc)                                                          ');
    vSql.Add('                                                                        else (:data - tb_recebimento.rec_dt_vencimento)                                                                ');
    vSql.Add('     end as rec_dias_atraso,                                                                                                                                                           ');
    vSql.Add('     coalesce(tb_recebimento.rec_juros, 0)                                                                                                                                             ');
    vSql.Add('   from tb_recebimento                                                                                                                                                                 ');
    vSql.Add('     left outer join tb_bordero_recebimento_config on (tb_bordero_recebimento_config.brc_empresa = tb_recebimento.rec_empresa)                                                         ');
    vSql.Add('   where                                                                                                                                                                               ');
    vSql.Add('     (tb_recebimento.rec_empresa = :empresa) and (tb_recebimento.rec_id = :recebimento)                                                                                                ');
    vSql.Add('   into                                                                                ');
    vSql.Add('     :valor_aberto,                                                                    ');
    vSql.Add('     :vencimento,                                                                      ');
    vSql.Add('     :aberto,                                                                          ');
    vSql.Add('     :dias_atraso,                                                                     ');
    vSql.Add('     :juros;                                                                           ');
    vSql.Add('                                                                                       ');
    vSql.Add('   if (dias_atraso > 0) then                                                           ');
    vSql.Add('   begin                                                                               ');
    vSql.Add('     select(DATA) from SP_PROXIMO_DIA_UTIL(:vencimento)                                ');
    vSql.Add('     into                                                                              ');
    vSql.Add('       :proximo_dia_util;                                                              ');
    vSql.Add('                                                                                       ');
    vSql.Add('     if (proximo_dia_util >= :data) then                                               ');
    vSql.Add('       dias_atraso = 0;                                                                ');
    vSql.Add('   end                                                                                 ');
    vSql.Add('                                                                                       ');
    vSql.Add('   if ((aberto = ''S'') and (dias_atraso > 0)) then                                    ');
    vSql.Add('   begin                                                                               ');
    vSql.Add('     valor_juros = (round((valor_aberto * juros / 100), 2) * dias_atraso);             ');
    vSql.Add('   end                                                                                 ');
    vSql.Add('                                                                                       ');
    vSql.Add('   if (valor_juros < 0) then                                                           ');
    vSql.Add('     valor_juros = 0;                                                                  ');
    vSql.Add('                                                                                       ');
    vSql.Add('   /* Procedure Text */                                                                ');
    vSql.Add('   suspend;                                                                            ');
    vSql.Add(' end;                                                                                   ');

    UClassControleVersao.InserirScript(actScript147a.Caption, '1.1.0.47a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript147bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add('    DROP PROCEDURE SP_RECEBIMENTO_ABERTO;                                              ');
    vSql.Add('                                                                                       ');
    vSql.Add(' CREATE OR ALTER procedure SP_RECEBIMENTO_ABERTO (                                     ');
    vSql.Add('    EMPRESA integer,                                                                   ');
    vSql.Add('    RECEBIMENTO integer,                                                               ');
    vSql.Add('    data date)                                                                         ');
    vSql.Add( 'returns (                                                                             ');
    vSql.Add('    VALOR_ABERTO numeric(15,2))                                                        ');
    vSql.Add(' as                                                                                    ');
    vSql.Add(' declare variable VALOR numeric(15,2);                                                 ');
    vSql.Add(' declare variable COBRAR_JUROS varchar(1);                                             ');
    vSql.Add(' declare variable DIAS_ATRASO integer;                                                 ');
    vSql.Add(' declare variable JUROS numeric(15,2);                                                 ');
    vSql.Add(' declare variable VALOR_JUROS numeric(15,2);                                           ');
    vSql.Add(' declare variable VALOR_MULTA numeric(15,2);                                           ');
    vSql.Add(' declare variable TIPO varchar(2);                                                     ');
    vSql.Add(' declare variable ABERTO varchar(1);                                                   ');
    vSql.Add(' declare variable DIA_SEMANA integer;                                                  ');
    vSql.Add(' declare variable PROXIMO_DIA_UTIL date;                                               ');
    vSql.Add(' declare variable VENCIMENTO date;                                                     ');
    vSql.Add(' declare variable DIAS_CARENCIA integer;                                               ');
    vSql.Add(' begin                                                                                 ');
    vSql.Add('   valor_juros = 0;                                                                    ');
    vSql.Add('   valor_multa = 0;                                                                    ');
    vSql.Add('   select                                                                              ');
    vSql.Add('                                                                                       ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''N'' then (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data)) + ');
    vSql.Add('                                                                              coalesce(tb_recebimento.rec_valor_desconto, 0)                                                                     ');
    vSql.Add('          when tb_bordero_recebimento_config.brc_tipo_recebimento = ''B'' then (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data))   ');
    vSql.Add('                                                                        else (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :data))     ');
    vSql.Add('     end as valor_aberto,                                                                                                                                                                        ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''B'' then (select first 1                                                                                                   ');
    vSql.Add('                                                                              case when tb_recebimento_item.rit_acao = ''IN'' then tb_rec.rec_dt_vencimento                                      ');
    vSql.Add('                                                                                                                            else tb_recebimento_item.rit_dt_acao                                 ');
    vSql.Add('                                                                              end as rit_dt_acao                                                                                                 ');
    vSql.Add('                                                                              from tb_recebimento_item                                                                                           ');
    vSql.Add('                                                                              left outer join tb_recebimento tb_rec on (tb_recebimento_item.rit_empresa = tb_rec.rec_empresa) and                ');
    vSql.Add('                                                                                                                       (tb_recebimento_item.rit_recebimento = tb_rec.rec_id)                     ');
    vSql.Add('                                                                              where                                                                                                              ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_empresa = :empresa) and                                                                   ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_recebimento = :recebimento)                                                               ');
    vSql.Add('                                                                              order by  tb_recebimento_item.rit_dt_acao desc)                                                                    ');
    vSql.Add('                                                                        else tb_recebimento.rec_dt_vencimento                                                                                    ');
    vSql.Add('     end as rec_dt_vencimento,                                                                                                                                                                   ');
    vSql.Add('     tb_recebimento.rec_aberto,                                                                                                                                                                  ');
    vSql.Add('     case when tb_bordero_recebimento_config.brc_tipo_recebimento = ''B'' then (select first 1                                                                                                   ');
    vSql.Add('                                                                              case when tb_recebimento_item.rit_acao = ''IN'' then (:data - tb_recebimento.rec_dt_vencimento)                    ');
    vSql.Add('                                                                                                                            else (:data - tb_recebimento_item.rit_dt_acao)                       ');
    vSql.Add('                                                                              end as rit_dt_acao                                                                                                 ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('                                                                              from tb_recebimento_item                                                                                           ');
    vSql.Add('                                                                              left outer join tb_recebimento tb_rec on (tb_recebimento_item.rit_empresa = tb_rec.rec_empresa) and                ');
    vSql.Add('                                                                                                                       (tb_recebimento_item.rit_recebimento = tb_rec.rec_id)                     ');
    vSql.Add('                                                                                                                                                                                                 ');
    vSql.Add('                                                                              where                                                                                                              ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_empresa = :empresa) and                                                                   ');
    vSql.Add('                                                                              (tb_recebimento_item.rit_recebimento = :recebimento)                                                               ');
    vSql.Add('                                                                              order by  tb_recebimento_item.rit_dt_acao desc)                                                                    ');
    vSql.Add('                                                                        else (:data - tb_recebimento.rec_dt_vencimento)                                                                          ');
    vSql.Add('     end as rec_dias_atraso,                                                            ');
    vSql.Add('     coalesce(tb_recebimento.rec_juros, 0),                                             ');
    vSql.Add('     tb_recebimento.rec_cobrar_juros,                                                   ');
    vSql.Add('     coalesce(tb_recebimento.rec_dias_carencia, 0),                                     ');
    vSql.Add('     tb_recebimento.rec_tipo,                                                           ');
    vSql.Add('     coalesce(tb_recebimento.rec_valor_multa, 0)                                        ');
    vSql.Add('   from tb_recebimento                                                                  ');
    vSql.Add('     left outer join tb_bordero_recebimento_config on (tb_bordero_recebimento_config.brc_empresa = tb_recebimento.rec_empresa) ');
    vSql.Add('   where                                                                                ');
    vSql.Add('     (tb_recebimento.rec_empresa = :empresa) and (tb_recebimento.rec_id = :recebimento) ');
    vSql.Add('   into                                                                                 ');
    vSql.Add('     :valor_aberto,                                                                     ');
    vSql.Add('     :vencimento,                                                                       ');
    vSql.Add('     :aberto,                                                                           ');
    vSql.Add('     :dias_atraso,                                                                      ');
    vSql.Add('     :juros,                                                                            ');
    vSql.Add('     :cobrar_juros,                                                                     ');
    vSql.Add('     :dias_carencia,                                                                    ');
    vSql.Add('     :tipo,                                                                             ');
    vSql.Add('     :valor_multa;                                                                      ');
    vSql.Add('                                                                                        ');
    vSql.Add('   if (dias_atraso > 0) then                                                            ');
    vSql.Add('   begin                                                                                ');
    vSql.Add('     select(DATA) from SP_PROXIMO_DIA_UTIL(:vencimento)                                 ');
    vSql.Add('     into                                                                               ');
    vSql.Add('       :proximo_dia_util;                                                               ');
    vSql.Add('                                                                                        ');
    vSql.Add('     if (proximo_dia_util >= :data) then                                                ');
    vSql.Add('       dias_atraso = 0;                                                                 ');
    vSql.Add('   end                                                                                  ');
    vSql.Add('                                                                                        ');
    vSql.Add(' if ((tipo = ''DP'') and (aberto = ''S'') and (cobrar_juros = ''S'') and (dias_atraso > dias_carencia))  then ');
    vSql.Add('   begin                                                                                ');
    vSql.Add('     if (valor_aberto > 0) then                                                         ');
    vSql.Add('     begin                                                                              ');
    vSql.Add('       valor_juros = (round((valor_aberto * juros / 100), 2) * dias_atraso);            ');
    vSql.Add('     end                                                                                ');
    vSql.Add('     valor_aberto = valor_aberto + valor_juros + valor_multa;                           ');
    vSql.Add('   end                                                                                  ');
    vSql.Add('                                                                                        ');
    vSql.Add('   if (valor_juros < 0) then                                                            ');
    vSql.Add('     valor_juros = 0;                                                                   ');
    vSql.Add('                                                                                        ');
    vSql.Add('   /* Procedure Text */                                                                 ');
    vSql.Add('   suspend;                                                                             ');
    vSql.Add(' end;                                                                                    ');

    UClassControleVersao.InserirScript(actScript147b.Caption, '1.1.0.47b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript147Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' /****                           Altering tables                            ****/      ');
    vSql.Add(' /******************************************************************************/      ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL_ITEM_VEIC DROP CONSTRAINT FK_TB_NOTA_FISCAL_ITEM_VEIC_COR; ');
    UClassControleVersao.InserirScript(actScript147.Caption, '1.1.0.47', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript149aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                 ');
    vSql.Add('     ADD ECF_ITEM_KG INTEGER;                                                       ');
    UClassControleVersao.InserirScript(actScript149a.Caption, '1.1.0.49a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript149bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                 ');
    vSql.Add('     ADD ECF_COPIAS_COZINHA INTEGER,                                                ');
    vSql.Add('     ADD ECF_ARQUIVO_PAINEL_SENHA VARCHAR(255);                                     ');
    UClassControleVersao.InserirScript(actScript149b.Caption, '1.1.0.49b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript149cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                 ');
    vSql.Add('     ADD ECF_MOSTRAR_ABAIXO_MINIMO VARCHAR(1);                                      ');
    UClassControleVersao.InserirScript(actScript149c.Caption, '1.1.0.49c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript149Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL_CONFIG                                                  ');
    vSql.Add('     ADD NFC_PRODUTO_JOGAR_REFERENCIA VARCHAR(1);                                   ');
    UClassControleVersao.InserirScript(actScript149.Caption, '1.1.0.49', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript151aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                        ');
    vSql.Add('   ADD EMPN_NFCE_IMPRIMIR_GRAVAR VARCHAR(1);                                        ');
    UClassControleVersao.InserirScript(actScript151a.Caption, '1.1.0.51a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript151Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_SPED_FISCAL_CONFIG                                                  ');
    vSql.Add('   ADD SPFC_NATUREZA_OPERACAO VARCHAR(1);                                           ');
    UClassControleVersao.InserirScript(actScript151.Caption, '1.1.0.51', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript152aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_FORMA_PAGTO                                                         ');
    vSql.Add('    ADD FPG_USAR_IMPORTADOS VARCHAR(1);                                             ');
    UClassControleVersao.InserirScript(actScript152a.Caption, '1.1.0.52a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript152bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_RECEPCAO_PEDIDO                                                     ');
    vSql.Add('    ADD RECP_ORIGEM VARCHAR(20);                                                    ');
    UClassControleVersao.InserirScript(actScript152b.Caption, '1.1.0.52b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript152Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_SPED_FISCAL_CONFIG                                                  ');
    vSql.Add('    ADD SPFC_INFORMAR_DEVOLUCAO VARCHAR(1);                                         ');
    UClassControleVersao.InserirScript(actScript152.Caption, '1.1.0.52', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript153Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_BORDERO_RECEBIMENTO                                                 ');
    vSql.Add('   ADD BDR_VALOR_RECEBIDO_PIX NUMERIC(15,2);                                        ');
    UClassControleVersao.InserirScript(actScript153.Caption, '1.1.0.53', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript154Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                        ');
    vSql.Add('   ADD EMPN_LOTE_NFE INTEGER;                                                       ');
    UClassControleVersao.InserirScript(actScript154.Caption, '1.1.0.54', vSql);
  finally
    FreeAndNil(vSql);
  end;

end;

procedure TDMControleVersao.actScript155aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL                                                         ');
    vSql.Add('     ADD NF_AJUSTE NUMERIC(15,2),                                                   ');
    vSql.Add('     ADD NF_AJUSTE_NF NUMERIC(15,2);                                                ');
    UClassControleVersao.InserirScript(actScript155a.Caption, '1.1.0.55a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript155bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add('/******************************************************************************/  ');
    vSql.Add('/****              Creating tables (without computed fields)               ****/  ');
    vSql.Add('/******************************************************************************/  ');
    vSql.Add('CREATE TABLE TB_PROMOCAO_SEMANA (                                                 ');
    vSql.Add('    PROS_EMPRESA INTEGER NOT NULL,                                                ');
    vSql.Add('    PROS_PRODUTO INTEGER NOT NULL,                                                ');
    vSql.Add('    PROS_SEQUENCIA SMALLINT NOT NULL,                                             ');
    vSql.Add('    PROS_HR_INICIAL TIME,                                                         ');
    vSql.Add('    PROS_HR_FINAL TIME,                                                           ');
    vSql.Add('    PROS_DIA_SEMANA INTEGER,                                                      ');
    vSql.Add('    PROS_PRECO_VENDA NUMERIC(15,4),                                               ');
    vSql.Add('    PROS_TIPO_PRECO VARCHAR(1) /* COLLATE NONE - default */);                     ');
    vSql.Add('                                                                                  ');
    vSql.Add('ALTER TABLE TB_PRODUTO                                                            ');
    vSql.Add('    ADD PRD_QTDE_COMPRADA NUMERIC(15,2),                                          ');
    vSql.Add('    ADD PRD_QTDE_BRINDE NUMERIC(15,2);                                            ');
    vSql.Add('                                                                                  ');
    vSql.Add('ALTER TABLE TB_ORCAMENTO                                                          ');
    vSql.Add('    ADD ORC_TOTAL_BRINDE NUMERIC(15,2);                                           ');
    vSql.Add('                                                                                  ');
    vSql.Add('/******************************************************************************/  ');
    vSql.Add('/****                   Creating primary key constraints                   ****/  ');
    vSql.Add('/*****************************************************************************/   ');
    vSql.Add('RECONNECT;                                                                        ');
    vSql.Add('ALTER TABLE TB_PROMOCAO_SEMANA ADD CONSTRAINT PK_TB_PROMOCAO_SEMANA PRIMARY KEY (PROS_EMPRESA, PROS_PRODUTO, PROS_SEQUENCIA); ');
    vSql.Add('                                                                                  ');
    vSql.Add('/******************************************************************************/  ');
    vSql.Add('/****                   Creating foreign key constraints                   ****/  ');
    vSql.Add('/******************************************************************************/  ');
    vSql.Add('RECONNECT;                                                                        ');
    vSql.Add('ALTER TABLE TB_PROMOCAO_SEMANA ADD CONSTRAINT FK_TB_PROMOCAO_SEMANA FOREIGN KEY (PROS_EMPRESA, PROS_PRODUTO) REFERENCES TB_PRODUTO (PRD_EMPRESA, PRD_ID); ');

    UClassControleVersao.InserirScript(actScript155b.Caption, '1.1.0.55b', vSql);
  finally
    FreeAndNil(vSql);
  end;

end;

procedure TDMControleVersao.actScript155Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_FORMA_PAGTO                                                         ');
    vSql.Add('     ADD FPG_FOTO VARCHAR(255);                                                     ');
    UClassControleVersao.InserirScript(actScript155.Caption, '1.1.0.55', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript156aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO                                                     ');
    vSql.Add('     ADD PRDT_IPI_ENQ VARCHAR(3);                                   ');
    UClassControleVersao.InserirScript(actScript156a.Caption, '1.1.0.56a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript156bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                 ');
    vSql.Add('     ADD ECF_VENDER_CODIGO_BARRAS VARCHAR(1);                                       ');
    UClassControleVersao.InserirScript(actScript156b.Caption, '1.1.0.56b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript156cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                             ');
    vSql.Add('     ADD FCG_ABRIR_GAVETA VARCHAR(1);                                               ');
    UClassControleVersao.InserirScript(actScript156c.Caption, '1.1.0.56c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript156Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                        ');
    vSql.Add('     ADD EMPN_ASSINCRONO_SINCRONO_NFE VARCHAR(1);                                   ');
    vSql.Add('                                                  ');
    vSql.Add('  ALTER TABLE TB_EMP_CONF_NFE                     ');
    vSql.Add('    ADD EMPN_EMAIL_REPLAY VARCHAR(100);           ');
    vSql.Add('                                                  ');
    vSql.Add('  ALTER TABLE TB_EMP_CONF_NFE                     ');
    vSql.Add('    ADD EMPN_EMAIL_REPLAY_NOME VARCHAR(100);      ');
    UClassControleVersao.InserirScript(actScript156.Caption, '1.1.0.56', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript157aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_SPED_FISCAL_CONFIG                                                  ');
    vSql.Add('    ADD SPFC_COOPERATIVA VARCHAR(1);                                                ');
    UClassControleVersao.InserirScript(actScript157a.Caption, '1.1.0.57a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript157bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_SPED_PIS_COFINS                                                     ');
    vSql.Add('     ADD SPPC_IND_REG_CUM INTEGER;                                                  ');
    UClassControleVersao.InserirScript(actScript157b.Caption, '1.1.0.57b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript157cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_PDV                                                                 ');
    vSql.Add('    ADD PDV_FORMA_PAGAMENTO_GERENCIAL INTEGER;                                      ');
    vSql.Add(' ALTER TABLE TB_BOLETO_CONF                                                         ');
    vSql.Add('    ADD BOLC_PADRAO_GERENCIAL VARCHAR(1);                                           ');
    UClassControleVersao.InserirScript(actScript157c.Caption, '1.1.0.57c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript157Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_SPED_FISCAL_CONFIG                                                  ');
    vSql.Add('    ADD SPFC_NATUREZA_OPERACAO VARCHAR(1);                                          ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                 ');
    vSql.Add('     ADD ECF_VENDER_CODIGO_BARRAS VARCHAR(1);                                       ');
    UClassControleVersao.InserirScript(actScript157.Caption, '1.1.0.57', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript158aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_NCM_TRIBUTO                                                         ');
    vSql.Add('    ADD NCMT_PRECO_BASE NUMERIC(15,6);                                              ');
    UClassControleVersao.InserirScript(actScript158a.Caption, '1.1.0.58a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript158bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                             ');
    vSql.Add('    ADD FCG_CAIXA_FILIAL VARCHAR(1);                                                ');
    UClassControleVersao.InserirScript(actScript158b.Caption, '1.1.0.58b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript158Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/                                     ');
    vSql.Add('/****              Creating tables (without computed fields)               ****/                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('CREATE TABLE TB_PRODUTO_COMB_ORIGEM (                                                                                 ');
    vSql.Add('    PCBO_PRODUTO INTEGER NOT NULL,                                                                                    ');
    vSql.Add('    PCBO_COD_UF INTEGER NOT NULL,                                                                                     ');
    vSql.Add('    PCBO_ORIGEM INTEGER,                                                                                              ');
    vSql.Add('    PCBO_PERC_ORIGEM NUMERIC(15,6));                                                                                  ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('/****                           Altering tables                            ****/                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                                                                ');
    vSql.Add('  ADD FCG_CONTA_CAIXA INTEGER;                                                                                        ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('ALTER TABLE TB_NOTA_FISCAL                                                                                            ');
    vSql.Add('  ADD NF_AJUSTE NUMERIC(15,2);                                                                                        ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('ALTER TABLE TB_NOTA_FISCAL                                                                                            ');
    vSql.Add('  ADD NF_AJUSTE_NF NUMERIC(15,2);                                                                                     ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('ALTER TABLE TB_NOTA_FISCAL_DESTINADA ALTER COLUMN NFD_CHAVE_ACESSO                                                    ');
    vSql.Add('  TYPE VARCHAR(47);                                                                                                   ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('/****                   Creating primary key constraints                   ****/                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('RECONNECT;                                                                                                            ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('ALTER TABLE TB_PRODUTO_COMB_ORIGEM ADD CONSTRAINT PK_TB_PRODUTO_COMB_ORIGEM PRIMARY KEY (PCBO_PRODUTO, PCBO_COD_UF);  ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('/****                     Granting missing privileges                      ****/                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PRODUTO_COMB_ORIGEM TO SYSDBA WITH GRANT OPTION;               ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('/****              Creating tables (without computed fields)               ****/                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('CREATE TABLE TB_PRODUTO_COMB (                                                                                        ');
    vSql.Add('    PRDC_PRODUTO INTEGER NOT NULL,                                                                                    ');
    vSql.Add('    PRDC_EMPRESA INTEGER,                                                                                             ');
    vSql.Add('    PRDC_ANP INTEGER,                                                                                                 ');
    vSql.Add('    PRDC_DESC_ANP VARCHAR(100),                                                                                       ');
    vSql.Add('    PRDC_PGLP NUMERIC(15,4),                                                                                          ');
    vSql.Add('    PRDC_PGNN NUMERIC(15,4),                                                                                          ');
    vSql.Add('    PRDC_PGNI NUMERIC(15,4),                                                                                          ');
    vSql.Add('    PRDC_CFOP VARCHAR(4),                                                                                             ');
    vSql.Add('    PRDC_PESO_LIQ NUMERIC(15,4),                                                                                      ');
    vSql.Add('    PRDC_CFOP_INTER VARCHAR(4),                                                                                       ');
    vSql.Add('    PRDC_QTDE_TRIB NUMERIC(15,6),                                                                                     ');
    vSql.Add('    PRDC_UN_TRIB VARCHAR(6),                                                                                          ');
    vSql.Add('    PRDC_CFOP_ENT VARCHAR(4),                                                                                         ');
    vSql.Add('    PRDC_CFOP_INTER_ENT VARCHAR(4),                                                                                   ');
    vSql.Add('    PRDC_PERC_BIODISEL NUMERIC(15,4));                                                                                ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('/****                   Creating primary key constraints                   ****/                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('RECONNECT;                                                                                                            ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('ALTER TABLE TB_PRODUTO_COMB ADD CONSTRAINT PK_TB_PRODUTO_COMB PRIMARY KEY (PRDC_PRODUTO);                             ');
    vSql.Add('                                                                                                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('/****                     Granting missing privileges                      ****/                                      ');
    vSql.Add('/******************************************************************************/                                      ');
    vSql.Add('GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PRODUTO_COMB TO SYSDBA WITH GRANT OPTION;                      ');

    UClassControleVersao.InserirScript(actScript158.Caption, '1.1.0.58', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript140Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ORCAMENTO                                                           ');
    vSql.Add('   ADD ORC_PEDIDO_DIA INTEGER;                                                      ');
    UClassControleVersao.InserirScript(actScript140.Caption, '1.1.0.40', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript147cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add('   update RDB$FIELDS set                                                            ');
    vSql.Add('   RDB$FIELD_LENGTH = 50,                                                           ');
    vSql.Add('   RDB$CHARACTER_LENGTH = 50                                                        ');
    vSql.Add('   where RDB$FIELD_NAME = ''RDB$1757''                                              ');
    UClassControleVersao.InserirScript(actScript147c.Caption, '1.1.0.47c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript147dExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add('   ALTER TABLE TB_ECF                                                               ');
    vSql.Add('     ADD ECF_BUSCAR_VEND_CADASTRO VARCHAR(1)                                        ');
    UClassControleVersao.InserirScript(actScript147d.Caption, '1.1.0.47d', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript135Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /* Altering tables... */                                                           ');

    vSql.Add(' ALTER TABLE TB_ACERTO_ESTOQUE                                                      ');
    vSql.Add('   ADD ACE_PRECO_VENDA_NOVO NUMERIC(15,2);                                          ');

    vSql.Add(' ALTER TABLE TB_ACERTO_ESTOQUE                                                      ');
    vSql.Add('   ADD ACE_PRECO_VENDA_ANTIGO NUMERIC(15,2);                                        ');

    vSql.Add(' ALTER TABLE TB_EMP_CONF_CADASTROS                                                  ');
    vSql.Add('   ADD EMPC_USA_RET VARCHAR(1) /* COLLATE NONE - default */;                        ');

    vSql.Add(' ALTER TABLE TB_EMP_CONF_CADASTROS                                                  ');
    vSql.Add('   ADD EMPC_INICIO_RET DATE;                                                        ');

    vSql.Add(' ALTER TABLE TB_EMP_CONF_CADASTROS                                                  ');
    vSql.Add('   ADD EMPC_BASE_CUSTO_MEDIO_RET INTEGER;                                           ');

    vSql.Add(' ALTER TABLE TB_DEVOLUCAO_ITEM                                                      ');
    vSql.Add('   ADD DEVI_REFERENCIA VARCHAR(20) /* COLLATE NONE - default */;                    ');

    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                      Creating stored procedures                      ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' SET TERM ^ ;                                                                       ');
    vSql.Add(' CREATE PROCEDURE SP_PRODUTO_CUSTO_MEDIO_RET(                                       ');
    vSql.Add('   EMPRESA INTEGER,                                                                 ');
    vSql.Add('   PRODUTO INTEGER)                                                                 ');
    vSql.Add(' RETURNS (                                                                          ');
    vSql.Add('   CUSTO_MEDIO NUMERIC(15,4))                                                       ');
    vSql.Add(' AS                                                                                 ');
    vSql.Add(' BEGIN                                                                              ');
    vSql.Add('   SUSPEND;                                                                         ');
    vSql.Add(' END                                                                                ');
    vSql.Add(' ^                                                                                  ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' SET TERM ; ^                                                                       ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_BORDERO_PAGAMENTO ALTER COLUMN BDP_PAG_PLANO_CONTAS_DINHEIRO        ');
    vSql.Add('   TYPE NUMERIC(18,2);                                                              ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_BORDERO_PAGAMENTO ALTER COLUMN BDP_PAG_PLANO_CONTAS_TRANSF          ');
    vSql.Add('   TYPE NUMERIC(18,2);                                                              ');
    vSql.Add('                                                                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add('  /****            Altering stored procedures (with empty bodies)            ****/   ');
    vSql.Add('  /******************************************************************************/   ');
    vSql.Add('  SET TERM ^ ;                                                                       ');
    vSql.Add('                                                                                     ');
    vSql.Add('  ALTER PROCEDURE SP_PRODUTO_CUSTO_MEDIO_RET(                                        ');
    vSql.Add('    EMPRESA INTEGER,                                                                 ');
    vSql.Add('    PRODUTO INTEGER)                                                                 ');
    vSql.Add('  RETURNS (                                                                          ');
    vSql.Add('    CUSTO_MEDIO NUMERIC(15,4))                                                       ');
    vSql.Add('  AS                                                                                 ');
    vSql.Add('  BEGIN                                                                              ');
    vSql.Add('    SUSPEND;                                                                         ');
    vSql.Add('  END                                                                                ');
    vSql.Add('  ^                                                                                  ');
    vSql.Add('  /******************************************************************************/   ');
    vSql.Add('  /****                      Altering stored procedures                      ****/   ');
    vSql.Add('  /******************************************************************************/   ');
    vSql.Add('  ALTER PROCEDURE SP_PRODUTO_CUSTO_MEDIO_RET(                                        ');
    vSql.Add('    EMPRESA INTEGER,                                                                 ');
    vSql.Add('    PRODUTO INTEGER)                                                                 ');
    vSql.Add('  RETURNS (                                                                          ');
    vSql.Add('    CUSTO_MEDIO NUMERIC(15,4))                                                       ');
    vSql.Add('  AS                                                                                 ');
    vSql.Add('  declare variable SQL varchar(5000);                                                ');
    vSql.Add('  declare variable SEQUENCIA integer;                                                ');
    vSql.Add('  declare variable QUANTIDADE numeric(15,4);                                         ');
    vSql.Add('  declare variable DATA_MOV date;                                                    ');
    vSql.Add('  declare variable ESTOQUE numeric(15,4);                                            ');
    vSql.Add('  declare variable CUSTO numeric(15,4);                                              ');
    vSql.Add('  declare variable CUSTO_TOTAL numeric(15,4);                                        ');
    vSql.Add('  declare variable DATA_BASE date;                                                   ');
    vSql.Add('  begin                                                                              ');
    vSql.Add('    CUSTO_MEDIO = 0;                                                                 ');
    vSql.Add('    estoque = 0;                                                                     ');
    vSql.Add('    data_BASE = (current_date - 60);                                                 ');
    vSql.Add('                                                                                     ');
    vSql.Add('    while (estoque = 0) do                                                           ');
    vSql.Add('    begin                                                                            ');
    vSql.Add('                                                                                     ');
    vSql.Add('        select first 1 tb_produto_movimento_nf.pmnf_sequencia,                       ');
    vSql.Add('                       tb_produto_movimento_nf.pmnf_dt_movimento,                    ');
    vSql.Add('                       coalesce(tb_produto_movimento_nf.pmnf_quantidade, 0) as quantidade, ');
    vSql.Add('                       coalesce(tb_produto_movimento_nf.pmnf_custo, 0) as custo      ');
    vSql.Add('        from tb_produto_movimento_nf                                                 ');
    vSql.Add('        where                                                                        ');
    vSql.Add('          (tb_produto_movimento_nf.pmnf_empresa = :empresa)                          ');
    vSql.Add('         and                                                                         ');
    vSql.Add('          (tb_produto_movimento_nf.pmnf_produto = :produto)                          ');
    vSql.Add('         and                                                                         ');
    vSql.Add('          ((tb_produto_movimento_nf.pmnf_tipo = ''FEC'') or (tb_produto_movimento_nf.pmnf_tipo = ''ACE'')) ');
    vSql.Add('         and (tb_produto_movimento_nf.pmnf_dt_movimento >= :data_BASE)               ');
    vSql.Add('        order by tb_produto_movimento_nf.pmnf_dt_movimento descending, tb_produto_movimento_nf.pmnf_sequencia descending ');
    vSql.Add('        into                                                                         ');
    vSql.Add('          :sequencia,                                                                ');
    vSql.Add('          :data_mov,                                                                 ');
    vSql.Add('          :quantidade,                                                               ');
    vSql.Add('          :custo;                                                                    ');
    vSql.Add('                                                                                     ');
    vSql.Add('        sequencia = coalesce(sequencia, 0);                                          ');
    vSql.Add('        quantidade = coalesce(quantidade, 0);                                        ');
    vSql.Add('        custo = coalesce(custo, 0);                                                  ');
    vSql.Add('                                                                                     ');
    vSql.Add('        estoque = quantidade;                                                        ');
    vSql.Add('        custo_total = custo;                                                         ');
    vSql.Add('                                                                                     ');
    vSql.Add('        select                                                                       ');
    vSql.Add('             coalesce(sum(tb_nota_fiscal_item.nfi_qtde_estoque), 0) as pmnf_quantidade, ');
    vSql.Add('             coalesce(sum(tb_nota_fiscal_item.nfi_valor_total), 0) as pmnf_custo     ');
    vSql.Add('             from tb_produto_movimento_nf                                            ');
    vSql.Add('               left outer join tb_nota_fiscal_item on  (tb_produto_movimento_nf.pmnf_empresa = tb_nota_fiscal_item.nfi_empresa) and ');
    vSql.Add('                                                       (tb_produto_movimento_nf.pmnf_produto = tb_nota_fiscal_item.nfi_produto) and ');
    vSql.Add('                                                       (tb_produto_movimento_nf.pmnf_origem_numero = tb_nota_fiscal_item.nfi_nota_fiscal) ');
    vSql.Add('                                                                                     ');
    vSql.Add('               left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and ');
    vSql.Add('                                               (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)        ');
    vSql.Add('                                                                                                                   ');
    vSql.Add('               left outer join tb_emp_conf_cadastros on (tb_produto_movimento_nf.pmnf_empresa = tb_emp_conf_cadastros.empc_empresa) ');
    vSql.Add('             where                                                                                                 ');
    vSql.Add('                (tb_produto_movimento_nf.pmnf_empresa = :empresa) and                                              ');
    vSql.Add('                (tb_produto_movimento_nf.pmnf_produto = :produto) and                                              ');
    vSql.Add('                (tb_produto_movimento_nf.pmnf_tipo = ''ENT'') and                                                  ');
    vSql.Add('                ((tb_nota_fiscal_item.nfi_cfop = ''1102'') or                                                      ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''1152'') or                                                       ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''1403'') or                                                       ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''1409'') or                                                       ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''2102'') or                                                       ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''2152'') or                                                       ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''2403'') or                                                       ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''2409'') or                                                       ');
    vSql.Add('                (tb_nota_fiscal_item.nfi_cfop = ''3102''))                                                         ');
    vSql.Add('                and (tb_nota_fiscal_item.nfi_qtde_estoque > 0)                                                     ');
    vSql.Add('                and (tb_produto_movimento_nf.pmnf_dt_movimento >= :data_BASE)                                      ');
    vSql.Add('          into                                                                                                     ');
    vSql.Add('            :quantidade,                                                                                           ');
    vSql.Add('            :custo;                                                                                                ');
    vSql.Add('                                                                                                                   ');
    vSql.Add('          estoque = estoque + quantidade;                                                                          ');
    vSql.Add('          custo_total = custo_total + custo;                                                                       ');
    vSql.Add('                                                                                                                   ');
    vSql.Add('        if (estoque > 0) then                                                                                      ');
    vSql.Add('          custo_medio = (custo_total / estoque);                                                                   ');
    vSql.Add('                                                                                                                   ');
    vSql.Add('        data_BASE = (data_BASE - 30);                                                                              ');
    vSql.Add('    end                                                                                                            ');
    vSql.Add('                                                                                                                   ');
    vSql.Add('    suspend;                                                                                                       ');
    vSql.Add('  end                                                                                                              ');
    vSql.Add('  ^                                                                                                                ');
    vSql.Add('  SET TERM ; ^                                                                                                     ');
    vSql.Add('  GRANT EXECUTE ON PROCEDURE SP_PRODUTO_CUSTO_MEDIO_RET TO SYSDBA;                                                 ');

    UClassControleVersao.InserirScript(actScript135.Caption, '1.1.0.35', vSql);

//    vSql.Add(' /* Create Table... */                                             ');
//    vSql.Add(' CREATE TABLE TB_TESTE_ATT(TESTE_ID INTEGER,                       ');
//    vSql.Add(' TESTE_VARCHAR VARCHAR(10));                                       ');
//
//
//    vSql.Add(' COMMENT ON COLUMN TB_CONTROLE_VERSAO.CTR_STATUS IS                ');
//    vSql.Add(' ''P - PENDENTE                                                    ');
//    vSql.Add(' A - ATUALIZADO                                                    ');
//    vSql.Add(' E - ERROS'';                                                      ');
//
//    vSql.Add(' /* WARNING:                                                       ');
//    vSql.Add(' Cannot perform safe conversion of TB_PRODUTO_GRADE.PRDG_REFERENCIA datatype from VARCHAR(20) to INTEGER */ ');
//    vSql.Add(' update RDB$FIELDS set                                             ');
//    vSql.Add(' RDB$FIELD_TYPE = 8,                                               ');
//    vSql.Add(' RDB$FIELD_LENGTH = 4,                                             ');
//    vSql.Add(' RDB$CHARACTER_LENGTH = NULL,                                      ');
//    vSql.Add(' RDB$CHARACTER_SET_ID = NULL                                       ');
//    vSql.Add(' where RDB$FIELD_NAME = ''RDB$1752'';                                ');
//
//    vSql.Add(' update RDB$RELATION_FIELDS set                                    ');
//    vSql.Add(' RDB$COLLATION_ID = -1                                             ');
//    vSql.Add(' where (RDB$FIELD_NAME = ''PRDG_REFERENCIA'') and                    ');
//    vSql.Add(' (RDB$RELATION_NAME = ''TB_PRODUTO_GRADE'');                         ');
//

  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript136aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' CREATE TABLE TB_AGENDAMENTO_CONFIG (                                               ');
    vSql.Add('     AGC_EMPRESA INTEGER NOT NULL,                                                  ');
    vSql.Add('     AGC_USUARIO INTEGER NOT NULL,                                                  ');
    vSql.Add('     AGC_TIPO VARCHAR(10),                                                          ');
    vSql.Add('     AGC_HORA_INICIAL TIME,                                                         ');
    vSql.Add('     AGC_HORA_FINAL TIME,                                                           ');
    vSql.Add('     AGC_HORA_INTERVALO INTEGER);                                                   ');
    vSql.Add(' ******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_DEVOLUCAO                                                           ');
    vSql.Add('   ADD DEV_AVULSA VARCHAR(1) /* COLLATE NONE - default */;                          ');
    vSql.Add(' ALTER TABLE TB_DEVOLUCAO_ITEM                                                      ');
    vSql.Add('   ADD DEVI_REFERENCIA VARCHAR(20) /* COLLATE NONE - default */;                    ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_CADASTROS                                                  ');
    vSql.Add('   ADD EMPC_QUAL_PRECO_RET VARCHAR(1) /* COLLATE NONE - default */;                 ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA                                                        ');
    vSql.Add('   ADD PEV_CONSIGNADO VARCHAR(1) /* COLLATE NONE - default */;                      ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA_ITEM                                                   ');
    vSql.Add('    ADD PEVI_CONSGNADO_DEVOL NUMERIC(15,2) /* COLLATE NONE - default */;            ');
    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                                         ');
    vSql.Add('    ADD HSPC_SOMAR_PRE_VENDA VARCHAR(1) /* COLLATE NONE - default */;               ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                       Updating object comments                       ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' DESCRIBE FIELD EMPC_QUAL_PRECO_RET TABLE TB_EMP_CONF_CADASTROS                     ');
    vSql.Add(' ''M - CUSTO MEDIO                                                                  ');
    vSql.Add(' V - VENDA'';                                                                       ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_AGENDAMENTO                                                         ');
    vSql.Add('   ADD AGD_USUARIO INTEGER;                                                         ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                   Creating primary key constraints                   ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' RECONNECT;                                                                         ');
    vSql.Add(' ALTER TABLE TB_AGENDAMENTO_CONFIG ADD CONSTRAINT PK_TB_AGENDAMENTO_CONFIG PRIMARY KEY (AGC_EMPRESA, AGC_USUARIO); ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                     Granting missing privileges                      ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_AGENDAMENTO_CONFIG TO SYSDBA WITH GRANT OPTION; ');
    UClassControleVersao.InserirScript(actScript136a.Caption, '1.1.0.36a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript136bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/     ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' CREATE TABLE TB_DEVOLUCAO_CONSIGNADO (                                               ');
    vSql.Add('     DCO_EMPRESA INTEGER NOT NULL,                                                    ');
    vSql.Add('     DCO_PRODUTO INTEGER NOT NULL,                                                    ');
    vSql.Add('     DCO_DATA_DEVOLVIDO DATE NOT NULL,                                                ');
    vSql.Add('     DCO_QUANTIDADE NUMERIC(15,4));                                                   ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' /****                   Creating primary key constraints                   ****/     ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' RECONNECT;                                                                           ');
    vSql.Add(' ALTER TABLE TB_DEVOLUCAO_CONSIGNADO ADD CONSTRAINT PK_TB_DEVOLUCAO_CONSIGNADO PRIMARY KEY (DCO_EMPRESA, DCO_PRODUTO, DCO_DATA_DEVOLVIDO); ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' /****                     Granting missing privileges                      ****/     ');
    vSql.Add(' /******************************************************************************/     ');
    vSql.Add(' GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_DEVOLUCAO_CONSIGNADO TO SYSDBA WITH GRANT OPTION; ');

    UClassControleVersao.InserirScript(actScript136b.Caption, '1.1.0.36b', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript136Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' ALTER TABLE TB_BORDERO_PAGAMENTO ALTER COLUMN BDP_PAG_PLANO_CONTAS_DINHEIRO TYPE NUMERIC(18,2); ');
    vSql.Add(' ALTER TABLE TB_BORDERO_PAGAMENTO ALTER COLUMN BDP_PAG_PLANO_CONTAS_TRANSF TYPE NUMERIC(18,2);   ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO_CONF ADD OSC_DIAS1 INTEGER;                                        ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO_CONF ADD OSC_DIAS2 INTEGER;                                        ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO_CONF ADD OSC_DIAS3 INTEGER;                                        ');
    UClassControleVersao.InserirScript(actScript136.Caption, '1.1.0.36', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript137aExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_ECF_PERMISSOES                                                      ');
    vSql.Add('   ADD PER_ALTERAR_PRECO VARCHAR(1) /* COLLATE NONE - default */;                   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_ECF_PERMISSOES                                                      ');
    vSql.Add('   ADD PER_FILTRAR_VENDA VARCHAR(1) /* COLLATE NONE - default */;                   ');
    UClassControleVersao.InserirScript(actScript137a.Caption, '1.1.0.37a', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript137bExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/                        ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/                        ');
    vSql.Add(' /******************************************************************************/                        ');
    vSql.Add(' CREATE TABLE TB_ORDEM_PRODUCAO_CONF (                                                                   ');
    vSql.Add('     OPC_EMPRESA INTEGER,                                                                                ');
    vSql.Add('     OPC_FINALIZAR VARCHAR(1) /* COLLATE NONE - default */);                                             ');
    vSql.Add(' /******************************************************************************/                        ');
    vSql.Add(' /****                   Creating foreign key constraints                   ****/                        ');
    vSql.Add(' /******************************************************************************/                        ');
    vSql.Add(' RECONNECT;                                                                                              ');
    vSql.Add(' ALTER TABLE TB_CARGA ADD CONSTRAINT FK_TB_CARGA_TRANSP FOREIGN KEY (CARG_EMPRESA, CARG_TRANSPORTADOR) REFERENCES TB_TRANSPORTADOR (TRANSP_EMPRESA, TRANSP_ID); ');
    vSql.Add(' /******************************************************************************/                        ');
    vSql.Add(' /****                     Granting missing privileges                      ****/                        ');
    vSql.Add(' /******************************************************************************/                        ');
    vSql.Add(' GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_ORDEM_PRODUCAO_CONF TO SYSDBA WITH GRANT OPTION; ');
    UClassControleVersao.InserirScript(actScript137b.Caption, '1.1.0.37b', vSql);
  finally
    FreeAndNil(vSql);
  end;

end;

procedure TDMControleVersao.actScript137Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_GONDOLA                                                             ');
    vSql.Add('   ADD GDL_TAMANHO INTEGER;                                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_GONDOLA                                                             ');
    vSql.Add('   ADD GDL_ALGODAO INTEGER;                                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_GONDOLA                                                             ');
    vSql.Add('   ADD GDL_POLIESTER INTEGER;                                                       ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_GONDOLA                                                             ');
    vSql.Add('   ADD GDL_ELASTANO INTEGER;                                                        ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_ECF_PERMISSOES                                                      ');
    vSql.Add('   ADD PER_ALTERAR_PRECO VARCHAR(1) /* COLLATE NONE - default */;                   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_ECF_PERMISSOES                                                      ');
    vSql.Add('   ADD PER_FILTRAR_VENDA VARCHAR(1) /* COLLATE NONE - default */;                   ');
    UClassControleVersao.InserirScript(actScript137.Caption, '1.1.0.37', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.FDGUIxScriptDialog1Hide(Sender: TObject);
begin
//  MessageDlg('Fim da Atualização!', mtInformation, [mbOk], 0);
end;

procedure TDMControleVersao.fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
  const AMessage: string; AKind: TFDScriptOutputKind);
begin
//  FrmControleVersao.mmoSpoolPut.Lines.Add(AMessage);
//  FrmControleVersao.mmoLog.Lines.Add(AMessage);

end;

procedure TDMControleVersao.actScript137cExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/  ');
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' CREATE TABLE TB_BARRAS_INVALIDO (                                                 ');
    vSql.Add('     TB_BIN_EMPRESA INTEGER NOT NULL,                                              ');
    vSql.Add('     TB_BIN_PRODUTO INTEGER NOT NULL,                                              ');
    vSql.Add('     TB_BIN_BARRAS VARCHAR(20) NOT NULL /* COLLATE NONE - default */);             ');
    vSql.Add(' CREATE TABLE TB_ORDEM_PRODUCAO_CONF (                                             ');
    vSql.Add('     OPC_EMPRESA INTEGER,                                                          ');
    vSql.Add('     OPC_FINALIZAR VARCHAR(1) /* COLLATE NONE - default */);                       ');
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' /****                   Creating primary key constraints                   ****/  ');
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' RECONNECT;                                                                        ');
    vSql.Add(' ALTER TABLE TB_BARRAS_INVALIDO ADD CONSTRAINT PK_TB_BARRAS_INVALIDO PRIMARY KEY (TB_BIN_EMPRESA, TB_BIN_PRODUTO, TB_BIN_BARRAS); ');
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' /****                     Granting missing privileges                      ****/  ');
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_BARRAS_INVALIDO TO SYSDBA WITH GRANT OPTION; ');
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' /****                           Altering tables                            ****/  ');
    vSql.Add(' /******************************************************************************/  ');
    vSql.Add(' ALTER TABLE TB_PROD_CODIGO_BARRAS                                                 ');
    vSql.Add('   ADD PRDC_VALIDO VARCHAR(1) /* COLLATE NONE - default */;                        ');
    UClassControleVersao.InserirScript(actScript137c.Caption, '1.1.0.37c', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

end.
