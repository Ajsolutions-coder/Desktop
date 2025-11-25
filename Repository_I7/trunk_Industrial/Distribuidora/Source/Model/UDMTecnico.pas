unit UDMTecnico;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDMTecnico = class(TDataModule)
    fdtrnsTecnico: TFDTransaction;
    fdqryLISTA_TECNICO: TFDQuery;
    fdqryTB_TECNICO: TFDQuery;
    dsLISTA_TECNICO: TDataSource;
    dsTB_TECNICO: TDataSource;
    fdqryLISTA_TECNICOTEC_EMPRESA: TIntegerField;
    fdqryLISTA_TECNICOTEC_ID: TIntegerField;
    fdqryLISTA_TECNICOTEC_NOME: TStringField;
    fdqryLISTA_TECNICOTEC_APELIDO: TStringField;
    fdqryLISTA_TECNICOTEC_CPF: TStringField;
    fdqryLISTA_TECNICOTEC_RG: TStringField;
    fdqryLISTA_TECNICOTEC_ENDERECO: TStringField;
    fdqryLISTA_TECNICOTEC_COMPLEMENTO: TStringField;
    fdqryLISTA_TECNICOTEC_NUMERO: TStringField;
    fdqryLISTA_TECNICOTEC_BAIRRO: TStringField;
    fdqryLISTA_TECNICOTEC_CIDADE: TIntegerField;
    fdqryLISTA_TECNICOTEC_CEP: TStringField;
    fdqryLISTA_TECNICOTEC_TELEFONE: TStringField;
    fdqryLISTA_TECNICOTEC_FAX: TStringField;
    fdqryLISTA_TECNICOTEC_CELULAR: TStringField;
    fdqryLISTA_TECNICOTEC_EMAIL: TStringField;
    fdqryLISTA_TECNICOTEC_CONTATO: TStringField;
    fdqryLISTA_TECNICOTEC_OBSERVACAO: TStringField;
    fdqryLISTA_TECNICOTEC_DT_CADASTRO: TDateField;
    fdqryLISTA_TECNICOTEC_DT_NASCIMENTO: TDateField;
    fdqryLISTA_TECNICOTEC_STATUS: TStringField;
    fdqryTB_TECNICOTEC_EMPRESA: TIntegerField;
    fdqryTB_TECNICOTEC_ID: TIntegerField;
    fdqryTB_TECNICOTEC_NOME: TStringField;
    fdqryTB_TECNICOTEC_APELIDO: TStringField;
    fdqryTB_TECNICOTEC_CPF: TStringField;
    fdqryTB_TECNICOTEC_RG: TStringField;
    fdqryTB_TECNICOTEC_ENDERECO: TStringField;
    fdqryTB_TECNICOTEC_COMPLEMENTO: TStringField;
    fdqryTB_TECNICOTEC_NUMERO: TStringField;
    fdqryTB_TECNICOTEC_BAIRRO: TStringField;
    fdqryTB_TECNICOTEC_CIDADE: TIntegerField;
    fdqryTB_TECNICOTEC_CEP: TStringField;
    fdqryTB_TECNICOTEC_TELEFONE: TStringField;
    fdqryTB_TECNICOTEC_FAX: TStringField;
    fdqryTB_TECNICOTEC_CELULAR: TStringField;
    fdqryTB_TECNICOTEC_EMAIL: TStringField;
    fdqryTB_TECNICOTEC_CONTATO: TStringField;
    fdqryTB_TECNICOTEC_OBSERVACAO: TStringField;
    fdqryTB_TECNICOTEC_DT_CADASTRO: TDateField;
    fdqryTB_TECNICOTEC_DT_NASCIMENTO: TDateField;
    fdqryTB_TECNICOTEC_STATUS: TStringField;
    fdqryPESQUISA_TECNICO: TFDQuery;
    dsPESQUISA_TECNICO: TDataSource;
    fdqryPESQUISA_TECNICOTEC_EMPRESA: TIntegerField;
    fdqryPESQUISA_TECNICOTEC_ID: TIntegerField;
    fdqryPESQUISA_TECNICOTEC_NOME: TStringField;
    fdqryPESQUISA_TECNICOTEC_APELIDO: TStringField;
    fdqryPESQUISA_TECNICOTEC_CPF: TStringField;
    fdqryTB_TECNICOTEC_COMISSAO_PERC: TBCDField;
    fdqryPESQUISA_TECNICOTEC_COMISSAO_PERC: TBCDField;
    fdqryRel_Comissao_Tecnico: TFDQuery;
    fdqryRel_Comissao_TecnicoOS_TECNICO: TIntegerField;
    fdqryRel_Comissao_TecnicoTEC_NOME: TStringField;
    fdqryRel_Comissao_TecnicoTEC_COMISSAO_PERC: TBCDField;
    fdqryRel_Comissao_TecnicoVALOR_OS: TBCDField;
    fdqryRel_Comissao_TecnicoVALOR_COMISSAO: TBCDField;
    fdqryRel_Comissao_TecnicoQTDE_OS: TIntegerField;
    fdqryRel_Comissao_Tecnico_OS: TFDQuery;
    fdqryRel_Comissao_Tecnico_OSOS_ID: TIntegerField;
    fdqryRel_Comissao_Tecnico_OSOS_DT_EMISSAO: TDateField;
    fdqryRel_Comissao_Tecnico_OSOS_DT_PREVISTA: TDateField;
    fdqryRel_Comissao_Tecnico_OSOS_HR_PREVISTA: TTimeField;
    fdqryRel_Comissao_Tecnico_OSOS_DT_ENTREGA: TDateField;
    fdqryRel_Comissao_Tecnico_OSOS_HR_ENTREGA: TTimeField;
    fdqryRel_Comissao_Tecnico_OSOS_VALOR_TOTAL: TBCDField;
    fdqryRel_Comissao_Tecnico_OSOS_VALOR_COMISSAO: TBCDField;
    frxdbREL_COMISSAO_SINTETICO: TfrxDBDataset;
    frxdbREL_COMISSAO_ANALITICO: TfrxDBDataset;
    frxREL_COMISSAO_TEC: TfrxReport;
    fdqryRel_Comissao_Sintetico: TFDQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    IntegerField2: TIntegerField;
    fdqryRel_Comissao_Analitico: TFDQuery;
    IntegerField3: TIntegerField;
    DateField1: TDateField;
    DateField2: TDateField;
    TimeField1: TTimeField;
    DateField3: TDateField;
    TimeField2: TTimeField;
    BCDField4: TBCDField;
    BCDField5: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTecnico: TDMTecnico;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
