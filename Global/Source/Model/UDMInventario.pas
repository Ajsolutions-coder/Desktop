unit UDMInventario;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMInventario = class(TDataModule)
    fdtrnsInventario: TFDTransaction;
    fdqryLISTA_INVENTARIO: TFDQuery;
    fdqryTB_INVENTARIO: TFDQuery;
    dsLISTA_INVENTARIO: TDataSource;
    dsTB_INVENTARIO: TDataSource;
    fdqryLISTA_INVENTARIOINV_EMPRESA: TIntegerField;
    fdqryLISTA_INVENTARIOINV_ID: TIntegerField;
    fdqryLISTA_INVENTARIOINV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_INVENTARIOINV_DATA: TDateField;
    fdqryLISTA_INVENTARIOINV_PERC_ESTOQUE: TBCDField;
    fdqryLISTA_INVENTARIOINV_PERC_PRECO: TBCDField;
    fdqryLISTA_INVENTARIOINV_USUARIO: TIntegerField;
    fdqryLISTA_INVENTARIOUSU_NOME: TStringField;
    fdqryLISTA_INVENTARIOINV_VALOR: TBCDField;
    fdqryTB_INVENTARIOINV_EMPRESA: TIntegerField;
    fdqryTB_INVENTARIOINV_ID: TIntegerField;
    fdqryTB_INVENTARIOINV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_INVENTARIOINV_DATA: TDateField;
    fdqryTB_INVENTARIOINV_PERC_ESTOQUE: TBCDField;
    fdqryTB_INVENTARIOINV_PERC_PRECO: TBCDField;
    fdqryTB_INVENTARIOINV_VALOR: TBCDField;
    fdqryTB_INVENTARIOINV_USUARIO: TIntegerField;
    fdqryLISTA_INVENTARIO_ITEM: TFDQuery;
    dsLISTA_INVENTARIO_ITEM: TDataSource;
    fdqryTB_INVENTARIO_ITEM: TFDQuery;
    fdqryTB_INVENTARIO_ITEM0: TIntegerField;
    fdqryTB_INVENTARIO_ITEM1: TIntegerField;
    fdqryTB_INVENTARIO_ITEM2: TSQLTimeStampField;
    fdqryTB_INVENTARIO_ITEM3: TStringField;
    fdqryTB_INVENTARIO_ITEM4: TDateField;
    fdqryTB_INVENTARIO_ITEM5: TBCDField;
    fdqryTB_INVENTARIO_ITEM6: TBCDField;
    fdqryTB_INVENTARIO_ITEM7: TBCDField;
    fdqryTB_INVENTARIO_ITEM8: TIntegerField;
    dsTB_INVENTARIO_ITEM: TDataSource;
    fdqryLISTA_INVENTARIO_ITEMINVI_EMPRESA: TIntegerField;
    fdqryLISTA_INVENTARIO_ITEMINVI_INVENTARIO: TIntegerField;
    fdqryLISTA_INVENTARIO_ITEMINVI_SEQUENCIA: TIntegerField;
    fdqryLISTA_INVENTARIO_ITEMINVI_PRODUTO: TIntegerField;
    fdqryLISTA_INVENTARIO_ITEMINVI_UNIDADE: TStringField;
    fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO: TBCDField;
    fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_INVENTARIO: TBCDField;
    fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO: TBCDField;
    fdqryLISTA_INVENTARIO_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_INVENTARIO_ITEMPRD_STATUS: TStringField;
    fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_INVENTARIO: TBCDField;
    fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_CALCULADO: TBCDField;
    fdqrySEL_PRODUTO: TFDQuery;
    dsSEL_PRODUTO: TDataSource;
    fdqrySEL_PRODUTOPRD_EMPRESA: TIntegerField;
    fdqrySEL_PRODUTOPRD_ID: TIntegerField;
    fdqrySEL_PRODUTOPRD_STATUS: TStringField;
    fdqrySEL_PRODUTOPRD_TIPO_PRODUTO: TStringField;
    fdqrySEL_PRODUTOPRD_COD_BARRAS: TStringField;
    fdqrySEL_PRODUTOPRD_DESCRICAO: TStringField;
    fdqrySEL_PRODUTOPRD_PRECO_CUSTO: TBCDField;
    fdqrySEL_PRODUTOPRD_PRECO_VENDA: TBCDField;
    fdqrySEL_PRODUTOPRD_SELECIONADO: TStringField;
    fdqrySEL_PRODUTOPRD_UN_VENDA: TStringField;
    fdqryTB_INVENTARIOINV_QUAL_PRECO: TStringField;
    fdqryTB_INVENTARIOINV_GERAR_ACERTO: TStringField;
    fdqryLISTA_INVENTARIOINV_GERAR_ACERTO: TStringField;
    fdqryLISTA_INVENTARIOINV_QUAL_PRECO: TStringField;
    fdqrySEL_PRODUTOPRD_ESTOQUE: TBCDField;
    fdqryLISTA_INVENTARIO_ITEMPRD_FRACIONADO: TStringField;
    fdqrySEL_PRODUTOPRD_FRACIONADO: TStringField;
    fdqryTB_INVENTARIOINV_QUAL_ESTOQUE: TStringField;
    fdqryLISTA_INVENTARIOINV_QUAL_ESTOQUE: TStringField;
    fdqrySEL_PRODUTOPRD_CUSTO_MEDIO: TBCDField;
    fdqryPESQUISA_INVENTARIO: TFDQuery;
    fdqryPESQUISA_INVENTARIOINV_ID: TIntegerField;
    fdqryPESQUISA_INVENTARIOINV_DATA: TDateField;
    fdqryPESQUISA_INVENTARIOINV_VALOR: TBCDField;
    fdqryPESQUISA_INVENTARIOINV_PERC_ESTOQUE: TBCDField;
    fdqryPESQUISA_INVENTARIOINV_QUAL_PRECO: TStringField;
    fdqryPESQUISA_INVENTARIOINV_PERC_PRECO: TBCDField;
    fdqryPESQUISA_INVENTARIOINV_GERAR_ACERTO: TStringField;
    dsPESQUISA_INVENTARIO: TDataSource;
    fdqryLIVRO_INVENTARIO: TFDQuery;
    frxdbdtstLIVRO_INVENTARIO: TfrxDBDataset;
    fdqryLIVRO_INVENTARIOPRD_ID: TIntegerField;
    fdqryLIVRO_INVENTARIOPRDT_ICMS_CST: TStringField;
    fdqryLIVRO_INVENTARIOPRD_DESCRICAO: TStringField;
    fdqryLIVRO_INVENTARIOINVI_UNIDADE: TStringField;
    fdqryLIVRO_INVENTARIOINVI_QTDE_CALCULADO: TBCDField;
    fdqryLIVRO_INVENTARIOINVI_UNITARIO: TBCDField;
    frxLIVRO_REGISTRO: TfrxReport;
    fdqryLIVRO_INVENTARIOINVI_VALOR_CALCULADO: TBCDField;
    fdqryLISTA_INVENTARIO_ITEMINVI_DIFERENCA: TBCDField;
    fdqryTB_INVENTARIOINV_IMPORTAR_ESTOQUE_ATUAL: TStringField;
    fdqryTB_INVENTARIOINV_STATUS: TStringField;
    fdqryLISTA_INVENTARIOINV_STATUS: TStringField;
    frxLIVRO_REGISTRO_RET: TfrxReport;
    fdqrySEL_PRODUTOPRD_CUSTO_PRATELEIRA: TBCDField;
    fdqrySEL_PRODUTOPRD_PRECO_CUSTO_SP: TBCDField;
    fdqryLISTA_INVENTARIO_ITEMPGRU_DESCRICAO: TStringField;
    fdqryLISTA_INVENTARIO_ITEMPSGR_DESCRICAO: TStringField;
    fdqrySEL_PRODUTOPSGR_DESCRICAO: TStringField;
    fdqryLISTA_INVENTARIO_ITEMPRD_COD_BARRAS: TStringField;
    fdqryTB_INVENTARIO_TXT: TFDQuery;
    dsTB_INVENTARIO_TXT: TDataSource;
    fdqryTB_INVENTARIO_TXTINVT_EMPRESA: TIntegerField;
    fdqryTB_INVENTARIO_TXTINVT_ID: TIntegerField;
    fdqryTB_INVENTARIO_TXTINVT_PRODUTO: TStringField;
    fdqryTB_INVENTARIO_TXTINVT_QTDE: TStringField;
    fdqryTB_INVENTARIOFC_VALOR_CALCULADO: TCurrencyField;
    fdqryTB_INVENTARIOFC_VALOR_ATUAL: TCurrencyField;
    fdqryTB_INVENTARIOFC_REG: TIntegerField;
    fdqryTB_INVENTARIOFC_VALOR_INTEIRO: TCurrencyField;
    fdqryTB_INVENTARIOFC_VALOR_FRACAO: TCurrencyField;
    fdqryLISTA_INVENTARIO_ITEMINVI_FRACIONADO: TStringField;
    fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO_PRODUTO: TBCDField;
    procedure fdqryTB_INVENTARIOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMInventario: TDMInventario;

implementation

uses
  UDMBase, UClassGlobal, UClassUnidadeMedida;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMInventario.fdqryTB_INVENTARIOCalcFields(DataSet: TDataSet);
var
  registro, RegistroCheque: TBookmark;
begin
  fdqryTB_INVENTARIOFC_VALOR_CALCULADO.AsCurrency := 0;
  fdqryTB_INVENTARIOFC_VALOR_ATUAL.AsCurrency := 0;
  fdqryTB_INVENTARIOFC_REG.AsInteger := 0;
  fdqryTB_INVENTARIOFC_VALOR_FRACAO.AsFloat := 0;
  fdqryTB_INVENTARIOFC_VALOR_INTEIRO.AsFloat := 0;

  fdqryLISTA_INVENTARIO_ITEM.DisableControls;
  registro := fdqryLISTA_INVENTARIO_ITEM.GetBookmark;
  try
    fdqryLISTA_INVENTARIO_ITEM.First;
    while not(fdqryLISTA_INVENTARIO_ITEM.Eof) do
    begin
      fdqryTB_INVENTARIOFC_VALOR_CALCULADO.AsCurrency := fdqryTB_INVENTARIOFC_VALOR_CALCULADO.AsCurrency +
                                                         fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO.AsCurrency;

      fdqryTB_INVENTARIOFC_VALOR_ATUAL.AsCurrency := fdqryTB_INVENTARIOFC_VALOR_ATUAL.AsCurrency +
                                                     fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_INVENTARIO.AsCurrency;

      fdqryTB_INVENTARIOFC_REG.AsInteger := fdqryTB_INVENTARIOFC_REG.AsInteger + 1;

      if (DMInventario.fdqryLISTA_INVENTARIO_ITEMINVI_FRACIONADO.AsString = 'S') then
      begin
        fdqryTB_INVENTARIOFC_VALOR_FRACAO.AsCurrency := fdqryTB_INVENTARIOFC_VALOR_FRACAO.AsCurrency +
                                                        fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO.AsCurrency;
      end
      else
      begin
        fdqryTB_INVENTARIOFC_VALOR_INTEIRO.AsCurrency := fdqryTB_INVENTARIOFC_VALOR_INTEIRO.AsCurrency +
                                                         fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO.AsCurrency;
      end;

      fdqryLISTA_INVENTARIO_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_INVENTARIO_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_INVENTARIO_ITEM.GotoBookmark(Registro);
      fdqryLISTA_INVENTARIO_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_INVENTARIO_ITEM.EnableControls;
  end;
end;

end.
