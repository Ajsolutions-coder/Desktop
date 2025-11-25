unit UDMNCMGrupo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Phys.Intf, FireDAC.DApt.Intf;

type
  TDMNCMGrupo = class(TDataModule)
    fdtrnsNCMGrupo: TFDTransaction;
    fdqryTB_NCM_GRUPO_TRIB: TFDQuery;
    dsTB_NCM_GRUPO_TRIB: TDataSource;
    fdqryPESQUISA_NCM_GRUPO: TFDQuery;
    fdqryTB_NCM_GRUPO_TRIBNCMG_ID: TIntegerField;
    fdqryTB_NCM_GRUPO_TRIBNCMG_DESCRICAO: TStringField;
    fdqryPESQUISA_NCM_GRUPONCMG_ID: TIntegerField;
    fdqryPESQUISA_NCM_GRUPONCMG_DESCRICAO: TStringField;
    fdqryTB_NCM_GRUPO_TRIBNCMG_NCM: TStringField;
    fdqryLISTA_NCM_GRUPO_TRIB: TFDQuery;
    dsLISTA_NCM_GRUPO_TRIB: TDataSource;
    fdqryLISTA_NCM_GRUPO_TRIBNCMG_ID: TIntegerField;
    fdqryLISTA_NCM_GRUPO_TRIBNCMG_DESCRICAO: TStringField;
    fdqryLISTA_NCM_GRUPO_TRIBNCMG_NCM: TStringField;
    fdqryTB_NCM_TRIBUTO: TFDQuery;
    fdqryTB_NCM_TRIBUTONCMT_NCM: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_ESTADO: TIntegerField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_CST: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_ALIQ: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_RED_BC: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_MVA: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_ALIQ: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_RED_BC: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_MOD_BC: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_MOD_BC: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_TIPO_PROD: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_TIPO_DEST: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_CFOP: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_ORIGEM: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_GRUPO_TRIB: TIntegerField;
    fdqryLISTA_NCM_TRIBUTO: TFDQuery;
    fdqryLISTA_NCM_TRIBUTONCMT_NCM: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_ESTADO: TIntegerField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ALIQ: TBCDField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_MOD_BC: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_RED_BC: TBCDField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_MVA: TBCDField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_ALIQ: TBCDField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_RED_BC: TBCDField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_MOD_BC: TStringField;
    fdqryLISTA_NCM_TRIBUTOEST_SIGLA: TStringField;
    fdqryLISTA_NCM_TRIBUTOEST_NOME: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_TIPO_PROD: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_TIPO_DEST: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_CFOP: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_CST: TStringField;
    fdqryLISTA_NCM_TRIBUTOCFOPG_DESCRICAO: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMG_DESCRICAO: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_GRUPO_TRIB: TIntegerField;
    dsLISTA_NCM_TRIBUTO: TDataSource;
    dsTB_NCM_TRIBUTO: TDataSource;
    fdqryTB_NCM_TRIBUTONCMT_MSG_FISCAL: TIntegerField;
    fdqryLISTA_NCM_TRIBUTONCMT_MSG_FISCAL: TIntegerField;
    fdqryLISTA_NCM_TRIBUTONMSG_MENSAGEM: TStringField;
    fdqryPESQUISA_NCM_GRUPONCMG_NCM: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_FCP_ALIQ: TBCDField;
    fdqryLISTA_NCM_TRIBUTONCMT_FCP_ALIQ: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_FCP_ST_ALIQ: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_ICMS_CSOSN: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_OBSERVACAO_NF: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_COD_BENEF: TStringField;
    fdqryTB_NCM_TRIBUTONCMT_MOT_DESON: TIntegerField;
    fdqryTB_NCM_TRIBUTONCMT_DIF_ALIQ: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_MVA_AJUSTADO: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERESTADUAL: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERNO: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_MVA_ORIGINAL: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_EMPRESA: TIntegerField;
    fdqryTB_NCM_TRIBUTONCMT_IPI_ALIQ: TBCDField;
    fdqryTB_NCM_TRIBUTONCMT_IPI_CST: TStringField;
    fdqryLISTA_NCM_TRIBUTONCMT_PRECO_BASE: TFMTBCDField;
    fdqryTB_NCM_TRIBUTONCMT_PRECO_BASE: TFMTBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNCMGrupo: TDMNCMGrupo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
